; ModuleID = '/src/src/battle/btl_act_d.c'
source_filename = "/src/src/battle/btl_act_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KiBlastB2(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !29 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !137
    #dbg_assign(i1 poison, !127, !DIExpression(), !137, ptr %3, !DIExpression(), !138)
    #dbg_value(ptr %0, !125, !DIExpression(), !138)
    #dbg_value(i32 %1, !126, !DIExpression(), !138)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !139
  switch i32 %1, label %47 [
    i32 0, label %4
    i32 1, label %17
  ], !dbg !140

4:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 122, float noundef 0x3FC3333320000000) #5, !dbg !141
  %5 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef %0) #5, !dbg !142
    #dbg_value(i32 %5, !129, !DIExpression(), !143)
    #dbg_value(ptr %0, !133, !DIExpression(), !143)
  %6 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %5, i32 noundef 0) #5, !dbg !144
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 12) #5, !dbg !145
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !146
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 152, !dbg !147
  store float 0.000000e+00, ptr %8, align 4, !dbg !148
  %9 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !149
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 156, !dbg !150
  store float 0.000000e+00, ptr %10, align 4, !dbg !151
  %11 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !152
    #dbg_value(ptr %11, !134, !DIExpression(), !153)
  %12 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %11, i64 noundef 4, i32 noundef 0, i32 noundef 3) #5, !dbg !154
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !155
  %14 = load i32, ptr %13, align 4, !dbg !156
  %15 = add nsw i32 %14, %12, !dbg !157
  store i32 %15, ptr %13, align 4, !dbg !158
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !159
  store i32 30, ptr %16, align 4, !dbg !160
  br label %47, !dbg !161

17:                                               ; preds = %2
  %18 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !163
  %19 = icmp eq i32 %18, 0, !dbg !166
  br i1 %19, label %24, label %20, !dbg !167

20:                                               ; preds = %17
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !168
  %22 = icmp eq i32 %21, 0, !dbg !171
  %23 = select i1 %22, i32 17, i32 11
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %23) #5, !dbg !172
  br label %24, !dbg !173

24:                                               ; preds = %20, %17
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !173
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !174
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !175
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !176
  %26 = icmp eq i32 %25, 0, !dbg !178
  br i1 %26, label %32, label %27, !dbg !179

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !180
  %29 = load i32, ptr %28, align 4, !dbg !180
  call void @BtlCharApi_GetNodePos(i32 noundef %29, i32 noundef 17, ptr noundef nonnull %3) #5, !dbg !182
  %30 = load i32, ptr %28, align 4, !dbg !183
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !184
  call void @BtlCharApi_CalcAimDir(i32 noundef %30, i32 noundef 17, ptr noundef nonnull %3, ptr noundef nonnull %31, float noundef 0x3FD41B2F40000000, float noundef 0x3FE921FB40000000) #5, !dbg !185
  br label %47, !dbg !186

32:                                               ; preds = %24
    #dbg_value(float 0x3FE6A09020000000, !128, !DIExpression(), !138)
  %33 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !187
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 148, !dbg !189
  %35 = load float, ptr %34, align 4, !dbg !189
  %36 = tail call float @Mathf_Sin(float noundef %35) #5, !dbg !190
  %37 = fmul float %36, 0x3FE6A09020000000, !dbg !191
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !192
  store float %37, ptr %38, align 4, !dbg !193
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3540, !dbg !194
  store float 0x3FE6A09020000000, ptr %39, align 4, !dbg !195
  %40 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !196
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 148, !dbg !197
  %42 = load float, ptr %41, align 4, !dbg !197
  %43 = tail call float @Mathf_Cos(float noundef %42) #5, !dbg !198
  %44 = fmul float %43, 0x3FE6A09020000000, !dbg !199
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !200
  store float %44, ptr %45, align 4, !dbg !201
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 3548, !dbg !202
  store float 0.000000e+00, ptr %46, align 4, !dbg !203
  br label %47

47:                                               ; preds = %4, %2, %27, %32
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !204
  ret i32 undef, !dbg !205
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !206 dso_local void @BtlAnim_Play(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !209 dso_local i32 @BtlKiBlast_GetKiCost(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !212 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !215 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !218 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !255 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local i32 @BtlAnim_Advance(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !261 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !262 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local void @BtlMove_Step(ptr noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !266 dso_local void @BtlMove_BrakeVertical(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !269 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !270 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !274 dso_local void @BtlCharApi_CalcAimDir(i32 noundef, i32 noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !277 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !280 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KiBlastChargeB3(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !281 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !317
    #dbg_assign(i1 poison, !285, !DIExpression(), !317, ptr %3, !DIExpression(), !318)
    #dbg_value(ptr %0, !283, !DIExpression(), !318)
    #dbg_value(i32 %1, !284, !DIExpression(), !318)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !319
  switch i32 %1, label %75 [
    i32 0, label %4
    i32 1, label %11
    i32 2, label %66
  ], !dbg !320

4:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 141, float noundef 0x3FC3333320000000) #5, !dbg !322
  %5 = tail call i32 @BtlAct_PlaySubAnim(ptr noundef %0, i32 noundef 143) #5, !dbg !324
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3568, !dbg !325
  store i32 %5, ptr %6, align 4, !dbg !326
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 23) #5, !dbg !327
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 46) #5, !dbg !328
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 3552, !dbg !329
  %8 = load i32, ptr %7, align 4, !dbg !330
  %9 = add nsw i32 %8, 1, !dbg !331
  store i32 %9, ptr %7, align 4, !dbg !332
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 3556, !dbg !333
  store i32 30, ptr %10, align 4, !dbg !334
  br label %75, !dbg !335

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !336
  switch i32 %12, label %43 [
    i32 141, label %13
    i32 142, label %17
    i32 143, label %23
  ], !dbg !337

13:                                               ; preds = %11
    #dbg_value(float 0.000000e+00, !288, !DIExpression(), !338)
  %14 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !339
  %15 = add nsw i32 %14, 1, !dbg !340
    #dbg_value(i32 %15, !293, !DIExpression(), !338)
    #dbg_value(ptr %0, !294, !DIExpression(), !338)
  %16 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %15, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !341
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #5, !dbg !342
  br label %43, !dbg !343

17:                                               ; preds = %11
    #dbg_value(float 0.000000e+00, !295, !DIExpression(), !344)
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !345
  %19 = add nsw i32 %18, 1, !dbg !346
    #dbg_value(i32 %19, !297, !DIExpression(), !344)
    #dbg_value(ptr %0, !298, !DIExpression(), !344)
  %20 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %19, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !347
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #5, !dbg !348
  %21 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !349
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3564, !dbg !350
  store float %21, ptr %22, align 4, !dbg !351
  br label %43, !dbg !352

23:                                               ; preds = %11
  %24 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !353
  %25 = icmp eq i32 %24, 0, !dbg !355
  br i1 %25, label %30, label %26, !dbg !356

26:                                               ; preds = %23
  %27 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !357
  %28 = icmp eq i32 %27, 0, !dbg !360
  %29 = select i1 %28, i32 17, i32 11
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %29) #5, !dbg !361
  br label %30, !dbg !362

30:                                               ; preds = %26, %23
  %31 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !362
  %32 = icmp eq i32 %31, 0, !dbg !363
  br i1 %32, label %36, label %33, !dbg !364

33:                                               ; preds = %30
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 37) #5, !dbg !365
  %34 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef %0) #5, !dbg !366
    #dbg_value(i32 %34, !299, !DIExpression(), !367)
    #dbg_value(ptr %0, !303, !DIExpression(), !367)
  %35 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %34, i32 noundef 0) #5, !dbg !368
  br label %36, !dbg !369

36:                                               ; preds = %33, %30
  %37 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #5, !dbg !370
    #dbg_value(float %37, !287, !DIExpression(), !318)
  %38 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !371
    #dbg_value(ptr %38, !304, !DIExpression(), !372)
  %39 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %38, i64 noundef 4, i32 noundef 0, i32 noundef 0) #5, !dbg !373
  %40 = sitofp i32 %39 to float, !dbg !374
  %41 = fcmp olt float %37, %40, !dbg !375
  br i1 %41, label %42, label %43, !dbg !376

42:                                               ; preds = %36
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 142) #5, !dbg !377
  br label %43, !dbg !379

43:                                               ; preds = %36, %42, %11, %17, %13
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !380
  tail call void @BtlMove_BrakeVertical(ptr noundef %0) #5, !dbg !381
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 213) #5, !dbg !382
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !383
  %45 = icmp eq i32 %44, 0, !dbg !385
  br i1 %45, label %51, label %46, !dbg !386

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !387
  %48 = load i32, ptr %47, align 4, !dbg !387
  call void @BtlCharApi_GetNodePos(i32 noundef %48, i32 noundef 17, ptr noundef nonnull %3) #5, !dbg !389
  %49 = load i32, ptr %47, align 4, !dbg !390
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !391
  call void @BtlCharApi_CalcAimDir(i32 noundef %49, i32 noundef 17, ptr noundef nonnull %3, ptr noundef nonnull %50, float noundef 0x3FD41B2F40000000, float noundef 0x3FE921FB40000000) #5, !dbg !392
  br label %75, !dbg !393

51:                                               ; preds = %43
    #dbg_value(float 0x3FE6A09020000000, !286, !DIExpression(), !318)
  %52 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !394
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 148, !dbg !396
  %54 = load float, ptr %53, align 4, !dbg !396
  %55 = tail call float @Mathf_Sin(float noundef %54) #5, !dbg !397
  %56 = fmul float %55, 0x3FE6A09020000000, !dbg !398
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !399
  store float %56, ptr %57, align 4, !dbg !400
  %58 = getelementptr inbounds nuw i8, ptr %0, i64 3540, !dbg !401
  store float 0x3FE6A09020000000, ptr %58, align 4, !dbg !402
  %59 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !403
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 148, !dbg !404
  %61 = load float, ptr %60, align 4, !dbg !404
  %62 = tail call float @Mathf_Cos(float noundef %61) #5, !dbg !405
  %63 = fmul float %62, 0x3FE6A09020000000, !dbg !406
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !407
  store float %63, ptr %64, align 4, !dbg !408
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 3548, !dbg !409
  store float 0.000000e+00, ptr %65, align 4, !dbg !410
  br label %75

66:                                               ; preds = %2
  %67 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !411
  %68 = icmp eq i32 %67, 142, !dbg !412
  br i1 %68, label %69, label %75, !dbg !413

69:                                               ; preds = %66
  %70 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 91, i32 noundef 1) #5, !dbg !414
  %71 = icmp eq i32 %70, 0, !dbg !415
  br i1 %71, label %75, label %72, !dbg !416

72:                                               ; preds = %69
    #dbg_value(float 0.000000e+00, !307, !DIExpression(), !417)
  %73 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !418
  %74 = add nsw i32 %73, 1, !dbg !419
    #dbg_value(i32 %74, !315, !DIExpression(), !417)
    #dbg_value(ptr %0, !316, !DIExpression(), !417)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %74, float noundef 0.000000e+00) #5, !dbg !420
  br label %75, !dbg !421

75:                                               ; preds = %51, %46, %4, %2, %66, %72, %69
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !422
  ret i32 undef, !dbg !423
}

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local i32 @BtlAct_PlaySubAnim(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !425 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !426 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !427 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !428 dso_local i32 @BtlAnim_AdvanceThen(ptr noundef, i32 noundef, float noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !431 dso_local float @BtlAnim_GetProgress(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !434 dso_local i32 @BtlAnim_IsNew(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !436 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !437 dso_local void @BtlAnim_Request(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_KiVolley95(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !438 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !460
    #dbg_assign(i1 poison, !442, !DIExpression(), !460, ptr %3, !DIExpression(), !461)
    #dbg_value(ptr %0, !440, !DIExpression(), !461)
    #dbg_value(i32 %1, !441, !DIExpression(), !461)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !462
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !463
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !464
    #dbg_value(ptr addrspace(271) %5, !443, !DIExpression(), !461)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 3320, !dbg !465
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !466
    #dbg_value(ptr addrspace(271) %7, !445, !DIExpression(), !461)
  switch i32 %1, label %94 [
    i32 0, label %8
    i32 1, label %25
  ], !dbg !467

8:                                                ; preds = %2
  tail call void @BtlAct_LatchAttack(ptr noundef %0) #5, !dbg !469
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 113, float noundef 0x3FB9999980000000) #5, !dbg !471
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !472
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 20) #5, !dbg !473
  %9 = load i32, ptr addrspace(271) %7, align 4, !dbg !474
  %10 = and i32 %9, 128, !dbg !476
  %11 = icmp eq i32 %10, 0, !dbg !477
  br i1 %11, label %13, label %12, !dbg !478

12:                                               ; preds = %8
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 205) #5, !dbg !479
  br label %13, !dbg !481

13:                                               ; preds = %12, %8
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 10, !dbg !482
  %15 = load i8, ptr addrspace(271) %14, align 2, !dbg !482
  %16 = icmp sgt i8 %15, -1, !dbg !484
  br i1 %16, label %17, label %19, !dbg !485

17:                                               ; preds = %13
  %18 = zext nneg i8 %15 to i32, !dbg !486
  tail call void @ChrCam_RequestCut(ptr noundef %0, i32 noundef 1, i32 noundef %18) #5, !dbg !487
  br label %19, !dbg !489

19:                                               ; preds = %17, %13
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 9, !dbg !490
  %21 = load i8, ptr addrspace(271) %20, align 1, !dbg !490
  %22 = add i8 %21, -1, !dbg !492
  %23 = icmp ult i8 %22, 3, !dbg !492
  br i1 %23, label %24, label %94, !dbg !492

24:                                               ; preds = %19
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 13) #5, !dbg !493
  br label %94, !dbg !497

25:                                               ; preds = %2
  %26 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !498
  %27 = add i32 %26, -113, !dbg !499
  %28 = icmp ult i32 %27, 2, !dbg !499
  br i1 %28, label %29, label %62, !dbg !499

29:                                               ; preds = %25
  %30 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !500
  %31 = icmp eq i32 %30, 0, !dbg !501
  br i1 %31, label %37, label %32, !dbg !502

32:                                               ; preds = %29
  %33 = load i32, ptr addrspace(271) %5, align 4, !dbg !503
  %34 = add nsw i32 %33, 1, !dbg !504
  store i32 %34, ptr addrspace(271) %5, align 4, !dbg !505
  %35 = tail call i32 @BtlKiBlast_GetKiCost(ptr noundef %0) #5, !dbg !506
    #dbg_value(i32 %35, !448, !DIExpression(), !507)
    #dbg_value(ptr %0, !455, !DIExpression(), !507)
  %36 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %35, i32 noundef 0) #5, !dbg !508
  br label %37, !dbg !509

37:                                               ; preds = %32, %29
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FB9999980000000) #5, !dbg !510
  %38 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !511
  %39 = icmp eq i32 %38, 0, !dbg !513
  br i1 %39, label %57, label %40, !dbg !514

40:                                               ; preds = %37
  %41 = load i32, ptr addrspace(271) %5, align 4, !dbg !515
  %42 = icmp sgt i32 %41, 9, !dbg !518
  br i1 %42, label %43, label %44, !dbg !519

43:                                               ; preds = %40
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !520
  br label %57, !dbg !522

44:                                               ; preds = %40
  %45 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !523
  %46 = and i32 %45, 256, !dbg !526
  %47 = icmp eq i32 %46, 0, !dbg !527
  br i1 %47, label %48, label %55, !dbg !528

48:                                               ; preds = %44
  %49 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef %0) #5, !dbg !529
  %50 = icmp eq i32 %49, 0, !dbg !531
  br i1 %50, label %51, label %55, !dbg !532

51:                                               ; preds = %48
  %52 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !533
  %53 = icmp eq i32 %52, 113, !dbg !535
  %54 = select i1 %53, i32 114, i32 113
  br label %55

55:                                               ; preds = %51, %48, %44
  %56 = phi i32 [ 114, %48 ], [ 114, %44 ], [ %54, %51 ], !dbg !536
    #dbg_value(i32 %56, !447, !DIExpression(), !461)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %56, float noundef 0.000000e+00) #5, !dbg !537
  br label %57

57:                                               ; preds = %43, %55, %37
  %58 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !538
  %59 = add nsw i32 %58, 4, !dbg !539
    #dbg_value(i32 %59, !456, !DIExpression(), !540)
  %60 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !541
  %61 = add nsw i32 %60, 2, !dbg !542
    #dbg_value(i32 %61, !458, !DIExpression(), !540)
    #dbg_value(ptr %0, !459, !DIExpression(), !540)
  tail call void @BtlAct_SetPitchMotion(ptr noundef %0, i32 noundef %61, i32 noundef %59, i32 noundef 1) #5, !dbg !543
  br label %62, !dbg !544

62:                                               ; preds = %25, %57
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 5, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !545
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !546
  %63 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !547
  %64 = icmp eq i32 %63, 0, !dbg !549
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 3536, !dbg !550
  br i1 %64, label %70, label %66, !dbg !551

66:                                               ; preds = %62
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !552
  %68 = load i32, ptr %67, align 4, !dbg !552
  call void @BtlCharApi_GetNodePos(i32 noundef %68, i32 noundef 17, ptr noundef nonnull %3) #5, !dbg !554
  %69 = load i32, ptr %67, align 4, !dbg !555
  call void @BtlCharApi_CalcAimDir(i32 noundef %69, i32 noundef 17, ptr noundef nonnull %3, ptr noundef nonnull %65, float noundef 0xBFE41B2F40000000, float noundef 0x3FE41B2F40000000) #5, !dbg !556
  br label %82, !dbg !557

70:                                               ; preds = %62
  %71 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !558
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 148, !dbg !560
  %73 = load float, ptr %72, align 4, !dbg !560
  %74 = tail call float @Mathf_Sin(float noundef %73) #5, !dbg !561
  store float %74, ptr %65, align 4, !dbg !562
  %75 = getelementptr inbounds nuw i8, ptr %0, i64 3540, !dbg !563
  store float 0.000000e+00, ptr %75, align 4, !dbg !564
  %76 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !565
  %77 = getelementptr inbounds nuw i8, ptr %76, i64 148, !dbg !566
  %78 = load float, ptr %77, align 4, !dbg !566
  %79 = tail call float @Mathf_Cos(float noundef %78) #5, !dbg !567
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 3544, !dbg !568
  store float %79, ptr %80, align 4, !dbg !569
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 3548, !dbg !570
  store float 0.000000e+00, ptr %81, align 4, !dbg !571
  br label %82

82:                                               ; preds = %70, %66
  %83 = load i32, ptr addrspace(271) %7, align 4, !dbg !572
  %84 = and i32 %83, 64, !dbg !574
  %85 = icmp eq i32 %84, 0, !dbg !575
  br i1 %85, label %94, label %86, !dbg !576

86:                                               ; preds = %82
  %87 = call i32 @BtlChar_IsFlagRaised(ptr noundef nonnull %0, i32 noundef 91) #5, !dbg !577
  %88 = icmp eq i32 %87, 0, !dbg !580
  br i1 %88, label %94, label %89, !dbg !581

89:                                               ; preds = %86
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 10, !dbg !582
  %91 = load i8, ptr addrspace(271) %90, align 2, !dbg !582
  %92 = icmp sgt i8 %91, -1, !dbg !585
  br i1 %92, label %93, label %94, !dbg !586

93:                                               ; preds = %89
  call void @ChrCam_EndCut(ptr noundef nonnull %0) #5, !dbg !587
  br label %94, !dbg !589

94:                                               ; preds = %24, %19, %2, %82, %89, %93, %86
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !590
  ret i32 undef, !dbg !591
}

; Function Attrs: noimplicitfloat
declare !dbg !592 dso_local void @BtlAct_LatchAttack(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !593 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !594 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !597 dso_local void @BtlAnim_SetDuration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !600 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !601 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !602 dso_local void @BtlAct_SetPitchMotion(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local void @BtlMove_ApplyGravity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !607 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAct_PlayLandFx(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !608 {
    #dbg_value(ptr %0, !610, !DIExpression(), !627)
    #dbg_value(i32 %1, !611, !DIExpression(), !627)
  %3 = tail call i32 @BtlParam_GetUnk2(ptr noundef %0) #5, !dbg !628
  %4 = icmp eq i32 %3, 4, !dbg !629
  br i1 %4, label %5, label %8, !dbg !630

5:                                                ; preds = %2
    #dbg_value(float 0x3FB9999980000000, !613, !DIExpression(), !631)
    #dbg_value(float 0x3FE9999980000000, !617, !DIExpression(), !631)
    #dbg_value(float 1.000000e+03, !618, !DIExpression(), !631)
    #dbg_value(float 1.000000e+02, !619, !DIExpression(), !631)
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !632
    #dbg_value(ptr %6, !620, !DIExpression(), !631)
  tail call void @BtlCharApi_RumbleNear(ptr noundef %6, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 0x3FE9999980000000, float noundef 0x3FB9999980000000) #5, !dbg !633
    #dbg_value(float 0x3FD3333320000000, !621, !DIExpression(), !634)
    #dbg_value(float 3.000000e+00, !623, !DIExpression(), !634)
    #dbg_value(float 1.000000e+03, !624, !DIExpression(), !634)
    #dbg_value(float 1.000000e+02, !625, !DIExpression(), !634)
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !635
    #dbg_value(ptr %7, !626, !DIExpression(), !634)
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef %7, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 3.000000e+00, float noundef 0x3FD3333320000000) #5, !dbg !636
  br label %15, !dbg !637

8:                                                ; preds = %2
  %9 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !638
  %10 = and i32 %9, 32768, !dbg !640
  %11 = icmp eq i32 %10, 0, !dbg !641
  %12 = icmp eq i32 %1, 0, !dbg !642
  %13 = select i1 %12, i32 51, i32 48, !dbg !642
  %14 = select i1 %11, i32 %13, i32 11, !dbg !642
    #dbg_value(i32 %14, !612, !DIExpression(), !627)
  br label %15, !dbg !643

15:                                               ; preds = %8, %5
  %16 = phi i32 [ %14, %8 ], [ 37, %5 ]
  %17 = phi i32 [ 50, %8 ], [ 53, %5 ]
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %16) #5, !dbg !627
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef %17) #5, !dbg !627
  ret void, !dbg !644
}

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local i32 @BtlParam_GetUnk2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !646 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !649 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 396) i32 @BtlAct_GetIdleMotion(ptr noundef %0) local_unnamed_addr #0 !dbg !650 {
    #dbg_value(ptr %0, !652, !DIExpression(), !654)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !655
  %3 = icmp eq i32 %2, 0, !dbg !657
  br i1 %3, label %22, label %4, !dbg !658

4:                                                ; preds = %1
  %5 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !659
  %6 = icmp eq i32 %5, 0, !dbg !662
  br i1 %6, label %7, label %16, !dbg !663

7:                                                ; preds = %4
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !664
  %9 = icmp eq i32 %8, 0, !dbg !667
  br i1 %9, label %28, label %10, !dbg !668

10:                                               ; preds = %7
  %11 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !669
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !671
  %13 = load i32, ptr %12, align 4, !dbg !671
  %14 = icmp eq i32 %13, 0, !dbg !672
  %15 = select i1 %14, i32 38, i32 39, !dbg !673
    #dbg_value(i32 %15, !653, !DIExpression(), !654)
  br label %28

16:                                               ; preds = %4
  %17 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !674
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 40, !dbg !676
  %19 = load i32, ptr %18, align 4, !dbg !676
  %20 = icmp eq i32 %19, 0, !dbg !677
  %21 = select i1 %20, i32 38, i32 39, !dbg !678
    #dbg_value(i32 %21, !653, !DIExpression(), !654)
  br label %28

22:                                               ; preds = %1
  %23 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !679
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 40, !dbg !681
  %25 = load i32, ptr %24, align 4, !dbg !681
  %26 = icmp ne i32 %25, 0, !dbg !682
  %27 = zext i1 %26 to i32, !dbg !683
    #dbg_value(i32 %27, !653, !DIExpression(), !654)
  br label %28

28:                                               ; preds = %7, %16, %10, %22
  %29 = phi i32 [ %21, %16 ], [ %15, %10 ], [ %27, %22 ], [ 395, %7 ], !dbg !684
    #dbg_value(i32 %29, !653, !DIExpression(), !654)
  ret i32 %29, !dbg !685
}

; Function Attrs: noimplicitfloat
declare !dbg !686 dso_local i32 @BtlParam_CanFly(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_NeutralHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !704 {
    #dbg_value(ptr %0, !706, !DIExpression(), !723)
    #dbg_value(i32 %1, !707, !DIExpression(), !723)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !724
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !725
    #dbg_value(ptr addrspace(271) %4, !708, !DIExpression(), !723)
  switch i32 %1, label %77 [
    i32 0, label %5
    i32 1, label %11
    i32 2, label %52
  ], !dbg !726

5:                                                ; preds = %2
  %6 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !727
  %7 = fcmp olt float %6, 0x3FDDA12F20000000, !dbg !729
  br i1 %7, label %8, label %9, !dbg !730

8:                                                ; preds = %5
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !731
  br label %9, !dbg !733

9:                                                ; preds = %8, %5
    #dbg_value(float 0x3FC3333320000000, !712, !DIExpression(), !734)
  %10 = tail call i32 @BtlAct_GetIdleMotion(ptr noundef %0) #6, !dbg !735
    #dbg_value(i32 %10, !716, !DIExpression(), !734)
    #dbg_value(ptr %0, !717, !DIExpression(), !734)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %10, float noundef 0x3FC3333320000000) #5, !dbg !736
  br label %77, !dbg !737

11:                                               ; preds = %2
    #dbg_value(i32 1, !709, !DIExpression(), !723)
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !739
  %13 = icmp eq i32 %12, 0, !dbg !742
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !743
  %15 = icmp eq i32 %14, 0, !dbg !743
  br i1 %13, label %18, label %16, !dbg !744

16:                                               ; preds = %11
  br i1 %15, label %23, label %17, !dbg !745

17:                                               ; preds = %16
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !748
  br label %23, !dbg !750

18:                                               ; preds = %11
  br i1 %15, label %19, label %23, !dbg !751

19:                                               ; preds = %18
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !753
  %21 = icmp eq i32 %20, 0, !dbg !756
  br i1 %21, label %23, label %22, !dbg !757

22:                                               ; preds = %19
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !758
  br label %23, !dbg !760

23:                                               ; preds = %18, %22, %19, %16, %17
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !761
  %24 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !762
  %25 = icmp eq i32 %24, 0, !dbg !764
  br i1 %25, label %29, label %26, !dbg !765

26:                                               ; preds = %23
  %27 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !766
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 152, !dbg !768
  store float 0.000000e+00, ptr %28, align 4, !dbg !769
  br label %29, !dbg !770

29:                                               ; preds = %26, %23
    #dbg_value(float 0x3FEDA12F20000000, !711, !DIExpression(), !723)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !771
  %30 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !772
  %31 = icmp eq i32 %30, 395, !dbg !774
  br i1 %31, label %32, label %33, !dbg !775

32:                                               ; preds = %29
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0x3FEDA12F20000000, float noundef 0x3FEDA12F20000000) #5, !dbg !776
  br label %34, !dbg !778

33:                                               ; preds = %29
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !779
  br label %34

34:                                               ; preds = %33, %32
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #5, !dbg !781
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #5, !dbg !782
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 37) #5, !dbg !783
  %35 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !784
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 40, !dbg !786
  %37 = load i32, ptr %36, align 4, !dbg !786
  %38 = icmp eq i32 %37, 0, !dbg !787
  br i1 %38, label %44, label %39, !dbg !788

39:                                               ; preds = %34
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !789
  %40 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !791
  %41 = and i32 %40, 65536, !dbg !793
  %42 = icmp eq i32 %41, 0, !dbg !794
  br i1 %42, label %44, label %43, !dbg !795

43:                                               ; preds = %39
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 311) #5, !dbg !796
    #dbg_value(i32 0, !709, !DIExpression(), !723)
  br label %44, !dbg !798

44:                                               ; preds = %39, %43, %34
  %45 = phi i1 [ true, %43 ], [ false, %39 ], [ false, %34 ], !dbg !799
    #dbg_value(i32 poison, !709, !DIExpression(), !723)
  %46 = tail call i32 @BtlAct_GetIdleMotion(ptr noundef %0) #6, !dbg !800
    #dbg_value(i32 %46, !710, !DIExpression(), !723)
  %47 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !801
  %48 = icmp eq i32 %47, %46, !dbg !803
  br i1 %48, label %50, label %49, !dbg !804

49:                                               ; preds = %44
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %46, float noundef 0x3FC3333320000000) #5, !dbg !805
  br label %50, !dbg !807

50:                                               ; preds = %49, %44
  br i1 %45, label %77, label %51, !dbg !808

51:                                               ; preds = %50
  tail call void @BtlChar_SetLookEnabled(ptr noundef %0, i32 noundef 1) #5, !dbg !810
  br label %77, !dbg !812

52:                                               ; preds = %2
  %53 = tail call i32 @Battle_GetMode() #5, !dbg !813
  %54 = icmp eq i32 %53, 1, !dbg !815
  br i1 %54, label %72, label %55, !dbg !816

55:                                               ; preds = %52
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 3) #5, !dbg !817
  %57 = icmp eq i32 %56, 0, !dbg !820
  br i1 %57, label %72, label %58, !dbg !821

58:                                               ; preds = %55
  %59 = tail call ptr @BtlMember_GetActive(ptr noundef %0) #5, !dbg !822
  %60 = addrspacecast ptr %59 to ptr addrspace(271), !dbg !825
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 160, !dbg !826
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !826
  %63 = icmp slt i32 %62, 1, !dbg !827
  br i1 %63, label %64, label %72, !dbg !828

64:                                               ; preds = %58
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 177) #5, !dbg !829
  %66 = icmp eq i32 %65, 0, !dbg !832
  br i1 %66, label %67, label %72, !dbg !833

67:                                               ; preds = %64
  %68 = load i32, ptr addrspace(271) %4, align 4, !dbg !834
  %69 = add nsw i32 %68, 1, !dbg !837
  store i32 %69, ptr addrspace(271) %4, align 4, !dbg !838
  %70 = icmp sgt i32 %68, 89, !dbg !839
  br i1 %70, label %71, label %72, !dbg !840

71:                                               ; preds = %67
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 67) #5, !dbg !841
  br label %72, !dbg !843

72:                                               ; preds = %55, %64, %71, %67, %58, %52
  %73 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 586989547) #5, !dbg !844
  %74 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 134219087) #5, !dbg !845
  %75 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 15) #5, !dbg !846
  %76 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !847
    #dbg_value(i32 %76, !718, !DIExpression(), !848)
    #dbg_value(ptr %0, !722, !DIExpression(), !848)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %76) #5, !dbg !849
  br label %77, !dbg !850

77:                                               ; preds = %51, %50, %9, %2, %72
  ret i32 undef, !dbg !851
}

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local float @BtlAct_GetHeight(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !854 dso_local void @BtlAnim_AdvanceLoop(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !855 dso_local i32 @BtlMove_IsBlockedByOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local void @BtlMove_MoveVertical(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !859 dso_local void @BtlChar_SetLookEnabled(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !860 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !863 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !864 dso_local i32 @BtlDecide_Main(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !869 dso_local i32 @BtlDecide_Attack(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !870 dso_local i32 @BtlDecide_Common(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !871 dso_local i32 @BtlAct_GetQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_IdleOnceHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !872 {
    #dbg_value(ptr %0, !874, !DIExpression(), !882)
    #dbg_value(i32 %1, !875, !DIExpression(), !882)
  switch i32 %1, label %19 [
    i32 0, label %3
    i32 1, label %5
  ], !dbg !883

3:                                                ; preds = %2
    #dbg_value(float 0x3FC3333320000000, !876, !DIExpression(), !884)
  %4 = tail call i32 @BtlAct_GetIdleMotion(ptr noundef %0) #6, !dbg !885
    #dbg_value(i32 %4, !880, !DIExpression(), !884)
    #dbg_value(ptr %0, !881, !DIExpression(), !884)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %4, float noundef 0x3FC3333320000000) #5, !dbg !886
  br label %19, !dbg !887

5:                                                ; preds = %2
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 1.000000e+00) #5, !dbg !889
  %6 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !891
  %7 = icmp eq i32 %6, 0, !dbg !893
  br i1 %7, label %9, label %8, !dbg !894

8:                                                ; preds = %5
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !895
  br label %9, !dbg !897

9:                                                ; preds = %8, %5
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !898
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !899
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #5, !dbg !900
  %10 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !901
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 40, !dbg !903
  %12 = load i32, ptr %11, align 4, !dbg !903
  %13 = icmp eq i32 %12, 0, !dbg !904
  br i1 %13, label %19, label %14, !dbg !905

14:                                               ; preds = %9
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !906
  %15 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !908
  %16 = and i32 %15, 65536, !dbg !910
  %17 = icmp eq i32 %16, 0, !dbg !911
  br i1 %17, label %19, label %18, !dbg !912

18:                                               ; preds = %14
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 311) #5, !dbg !913
  br label %19, !dbg !915

19:                                               ; preds = %3, %2, %9, %18, %14
  ret i32 undef, !dbg !916
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_MoveHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !917 {
    #dbg_value(ptr %0, !919, !DIExpression(), !937)
    #dbg_value(i32 %1, !920, !DIExpression(), !937)
  switch i32 %1, label %82 [
    i32 0, label %3
    i32 1, label %18
    i32 2, label %73
  ], !dbg !938

3:                                                ; preds = %2
    #dbg_value(i32 2, !921, !DIExpression(), !937)
  %4 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !940
  %5 = icmp eq i32 %4, 0, !dbg !943
  br i1 %5, label %6, label %13, !dbg !944

6:                                                ; preds = %3
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !945
  %8 = icmp eq i32 %7, 0, !dbg !948
  br i1 %8, label %13, label %9, !dbg !949

9:                                                ; preds = %6
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !950
  %11 = icmp eq i32 %10, 0, !dbg !953
  %12 = select i1 %11, i32 395, i32 2, !dbg !954
  br label %13, !dbg !954

13:                                               ; preds = %9, %6, %3
  %14 = phi i32 [ 2, %3 ], [ %12, %9 ], [ 2, %6 ], !dbg !955
    #dbg_value(i32 %14, !921, !DIExpression(), !937)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %14, float noundef 0x3FC3333320000000) #5, !dbg !956
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !957
  %16 = icmp eq i32 %15, 0, !dbg !959
  br i1 %16, label %82, label %17, !dbg !960

17:                                               ; preds = %13
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 56) #5, !dbg !961
  br label %82, !dbg !963

18:                                               ; preds = %2
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !964
    #dbg_value(i32 %19, !927, !DIExpression(), !965)
    #dbg_value(ptr %0, !931, !DIExpression(), !965)
  %20 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %19) #5, !dbg !966
    #dbg_value(float %20, !925, !DIExpression(), !937)
    #dbg_value(i32 0, !922, !DIExpression(), !937)
    #dbg_value(i32 0, !923, !DIExpression(), !937)
  %21 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !967
  switch i32 %21, label %26 [
    i32 2, label %22
    i32 3, label %24
    i32 395, label %25
  ], !dbg !968

22:                                               ; preds = %18
  %23 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 3, float noundef 0.000000e+00, i32 noundef 0) #5, !dbg !969
    #dbg_value(i32 4, !922, !DIExpression(), !937)
    #dbg_value(i32 6, !923, !DIExpression(), !937)
  br label %26, !dbg !971

24:                                               ; preds = %18
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !972
    #dbg_value(i32 5, !922, !DIExpression(), !937)
    #dbg_value(i32 7, !923, !DIExpression(), !937)
  br label %26, !dbg !973

25:                                               ; preds = %18
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !974
    #dbg_value(i32 %28, !922, !DIExpression(), !937)
    #dbg_value(i32 %27, !923, !DIExpression(), !937)
  br label %35, !dbg !975

26:                                               ; preds = %22, %24, %18
  %27 = phi i32 [ 0, %18 ], [ 6, %22 ], [ 7, %24 ], !dbg !977
  %28 = phi i32 [ 0, %18 ], [ 4, %22 ], [ 5, %24 ], !dbg !977
    #dbg_value(i32 %28, !922, !DIExpression(), !937)
    #dbg_value(i32 %27, !923, !DIExpression(), !937)
  %29 = tail call float @BtlAct_GetRotYRelCam(ptr noundef %0) #5, !dbg !978
  %30 = tail call float @Mathf_Sin(float noundef %29) #5, !dbg !980
    #dbg_value(float %30, !926, !DIExpression(), !937)
  %31 = fcmp ogt float %30, 0.000000e+00, !dbg !981
  br i1 %31, label %32, label %33, !dbg !983

32:                                               ; preds = %26
  tail call void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef %30) #5, !dbg !984
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %27) #5, !dbg !986
  br label %35, !dbg !987

33:                                               ; preds = %26
  %34 = fneg float %30, !dbg !988
  tail call void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef %34) #5, !dbg !990
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %28) #5, !dbg !991
  br label %35

35:                                               ; preds = %25, %32, %33
    #dbg_value(i32 5, !924, !DIExpression(), !937)
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !992
  %37 = icmp eq i32 %36, 0, !dbg !994
  br i1 %37, label %42, label %38, !dbg !995

38:                                               ; preds = %35
  %39 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !996
  %40 = icmp eq i32 %39, 0, !dbg !999
  %41 = select i1 %40, i32 5, i32 2, !dbg !1000
  br label %42, !dbg !1000

42:                                               ; preds = %38, %35
  %43 = phi i32 [ 5, %35 ], [ %41, %38 ], !dbg !977
    #dbg_value(i32 %43, !924, !DIExpression(), !937)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 0, i32 noundef %43, i32 noundef 3, float noundef %20, float noundef 0x3FEDA12F20000000) #5, !dbg !1001
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1002
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #5, !dbg !1003
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #5, !dbg !1004
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 37) #5, !dbg !1005
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #5, !dbg !1006
  tail call void @BtlChar_SetLookEnabled(ptr noundef %0, i32 noundef 1) #5, !dbg !1007
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1008
  %45 = icmp eq i32 %44, 0, !dbg !1010
  br i1 %45, label %50, label %46, !dbg !1011

46:                                               ; preds = %42
  %47 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1012
  %48 = icmp eq i32 %47, 0, !dbg !1015
  br i1 %48, label %50, label %49, !dbg !1016

49:                                               ; preds = %46
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1017
  br label %50, !dbg !1019

50:                                               ; preds = %46, %49, %42
  %51 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !1020
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 40, !dbg !1022
  %53 = load i32, ptr %52, align 4, !dbg !1022
  %54 = icmp eq i32 %53, 0, !dbg !1023
  br i1 %54, label %56, label %55, !dbg !1024

55:                                               ; preds = %50
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !1025
  br label %56, !dbg !1027

56:                                               ; preds = %55, %50
  %57 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1028
  %58 = icmp eq i32 %57, 395, !dbg !1030
  br i1 %58, label %59, label %63, !dbg !1031

59:                                               ; preds = %56
  %60 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1032
  %61 = icmp eq i32 %60, 0, !dbg !1035
  br i1 %61, label %82, label %62, !dbg !1036

62:                                               ; preds = %59
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 3, float noundef 0x3FC3333320000000) #5, !dbg !1037
  br label %82, !dbg !1039

63:                                               ; preds = %56
  %64 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !1040
  %65 = icmp eq i32 %64, 0, !dbg !1042
  br i1 %65, label %66, label %82, !dbg !1043

66:                                               ; preds = %63
  %67 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1044
  %68 = icmp eq i32 %67, 0, !dbg !1047
  br i1 %68, label %69, label %82, !dbg !1048

69:                                               ; preds = %66
  %70 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1049
  %71 = icmp eq i32 %70, 0, !dbg !1052
  br i1 %71, label %72, label %82, !dbg !1053

72:                                               ; preds = %69
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 395, float noundef 0x3FC3333320000000) #5, !dbg !1054
  br label %82, !dbg !1056

73:                                               ; preds = %2
  %74 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 1, i32 noundef 0) #5, !dbg !1057
  %75 = icmp eq i32 %74, 0, !dbg !1059
  br i1 %75, label %77, label %76, !dbg !1060

76:                                               ; preds = %73
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1061
  br label %77, !dbg !1063

77:                                               ; preds = %76, %73
  %78 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 580394987) #5, !dbg !1064
  %79 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 134218767) #5, !dbg !1065
  %80 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 15) #5, !dbg !1066
  %81 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1067
    #dbg_value(i32 %81, !932, !DIExpression(), !1068)
    #dbg_value(ptr %0, !936, !DIExpression(), !1068)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %81) #5, !dbg !1069
  br label %82, !dbg !1070

82:                                               ; preds = %63, %69, %72, %66, %59, %62, %17, %13, %2, %77
  ret i32 undef, !dbg !1071
}

; Function Attrs: noimplicitfloat
declare !dbg !1072 dso_local float @BtlMoveParam_GetSpeed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1075 dso_local float @BtlAct_GetRotYRelCam(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1076 dso_local void @BtlAnim_SetUnkC8C(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1077 dso_local void @BtlAnim_PlaySub(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1078 dso_local void @BtlMove_RequestOrbit(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_CloseMoveHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1079 {
    #dbg_value(ptr %0, !1081, !DIExpression(), !1120)
    #dbg_value(i32 %1, !1082, !DIExpression(), !1120)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 1000, !dbg !1121
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1122
    #dbg_value(ptr addrspace(271) %4, !1083, !DIExpression(), !1120)
  switch i32 %1, label %98 [
    i32 0, label %5
    i32 1, label %22
    i32 2, label %84
    i32 3, label %93
  ], !dbg !1123

5:                                                ; preds = %2
    #dbg_value(i32 8, !1084, !DIExpression(), !1120)
  %6 = tail call float @BtlInput_GetStickY(ptr noundef %0) #5, !dbg !1125
  %7 = fcmp olt float %6, 0.000000e+00, !dbg !1128
  %8 = select i1 %7, i32 8, i32 9, !dbg !1129
    #dbg_value(i32 %8, !1084, !DIExpression(), !1120)
  %9 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !1130
  %10 = icmp eq i32 %9, 0, !dbg !1132
  br i1 %10, label %11, label %18, !dbg !1133

11:                                               ; preds = %5
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1134
  %13 = icmp eq i32 %12, 0, !dbg !1137
  br i1 %13, label %18, label %14, !dbg !1138

14:                                               ; preds = %11
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1139
  %16 = icmp eq i32 %15, 0, !dbg !1142
  %17 = select i1 %16, i32 395, i32 %8, !dbg !1143
  br label %18, !dbg !1143

18:                                               ; preds = %14, %11, %5
  %19 = phi i32 [ %8, %5 ], [ %17, %14 ], [ %8, %11 ], !dbg !1144
    #dbg_value(i32 %19, !1084, !DIExpression(), !1120)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %19, float noundef 0x3FC3333320000000) #5, !dbg !1145
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 0) #5, !dbg !1146
  %20 = tail call float @BtlAct_GetVelDirRelCam(ptr noundef %0) #5, !dbg !1147
  %21 = tail call float @Mathf_Sin(float noundef %20) #5, !dbg !1148
  store float %21, ptr addrspace(271) %4, align 4, !dbg !1149
  br label %98, !dbg !1150

22:                                               ; preds = %2
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1151
  %24 = icmp eq i32 %23, 0, !dbg !1153
  br i1 %24, label %29, label %25, !dbg !1154

25:                                               ; preds = %22
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1155
  %27 = icmp eq i32 %26, 0, !dbg !1158
  br i1 %27, label %29, label %28, !dbg !1159

28:                                               ; preds = %25
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1160
  br label %29, !dbg !1162

29:                                               ; preds = %25, %28, %22
  %30 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1163
  %31 = icmp eq i32 %30, 395, !dbg !1164
  br i1 %31, label %51, label %32, !dbg !1165

32:                                               ; preds = %29
  %33 = tail call float @BtlAct_GetVelDirRelCam(ptr noundef %0) #5, !dbg !1166
    #dbg_value(float %33, !1085, !DIExpression(), !1120)
  %34 = tail call float @llvm.fabs.f32(float %33), !dbg !1167
  %35 = fcmp olt float %34, 0x3FF921FB40000000, !dbg !1167
  %36 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1169
  br i1 %35, label %37, label %39, !dbg !1167

37:                                               ; preds = %32
  %38 = icmp eq i32 %36, 9, !dbg !1170
  br i1 %38, label %41, label %43, !dbg !1173

39:                                               ; preds = %32
  %40 = icmp eq i32 %36, 8, !dbg !1174
  br i1 %40, label %41, label %43, !dbg !1177

41:                                               ; preds = %39, %37
  %42 = phi i32 [ 8, %37 ], [ 9, %39 ]
  tail call void @BtlAnim_RequestKeep(ptr noundef %0, i32 noundef %42, float noundef 0x3FC3333320000000) #5, !dbg !1169
  br label %43, !dbg !1178

43:                                               ; preds = %41, %39, %37
    #dbg_value(float 0x3FD1111100000000, !1087, !DIExpression(), !1179)
  %44 = tail call float @Mathf_Sin(float noundef %33) #5, !dbg !1178
    #dbg_value(float %44, !1093, !DIExpression(), !1179)
  %45 = load float, ptr addrspace(271) %4, align 4, !dbg !1180
    #dbg_value(float %45, !1094, !DIExpression(), !1179)
  %46 = tail call float @BtlUtil_ApproachF(float noundef %45, float noundef %44, float noundef 0x3FD1111100000000) #5, !dbg !1181
  store float %46, ptr addrspace(271) %4, align 4, !dbg !1182
  %47 = fcmp ogt float %46, 0.000000e+00, !dbg !1183
  %48 = fneg float %46, !dbg !1185
  %49 = select i1 %47, float %46, float %48, !dbg !1185
  %50 = select i1 %47, i32 11, i32 10, !dbg !1185
  tail call void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef %49) #5, !dbg !1186
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %50) #5, !dbg !1186
  br label %51, !dbg !1187

51:                                               ; preds = %43, %29
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !1187
    #dbg_value(float 3.000000e+01, !1095, !DIExpression(), !1188)
  %52 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1189
  %53 = add nsw i32 %52, 2, !dbg !1190
    #dbg_value(i32 %53, !1098, !DIExpression(), !1191)
    #dbg_value(ptr %0, !1100, !DIExpression(), !1191)
  %54 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %53) #5, !dbg !1192
    #dbg_value(float %54, !1097, !DIExpression(), !1188)
    #dbg_value(ptr %0, !1101, !DIExpression(), !1188)
  %55 = tail call float @BtlAct_ScaleSpeedByApproach(ptr noundef %0, float noundef %54, float noundef 3.000000e+01) #5, !dbg !1193
    #dbg_value(float %55, !1086, !DIExpression(), !1120)
    #dbg_value(float 0x3FEDA12F20000000, !1102, !DIExpression(), !1194)
    #dbg_value(float %55, !1104, !DIExpression(), !1194)
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1195
  %57 = icmp ne i32 %56, 0, !dbg !1196
  %58 = zext i1 %57 to i32, !dbg !1197
    #dbg_value(i32 %58, !1105, !DIExpression(), !1194)
    #dbg_value(ptr %0, !1106, !DIExpression(), !1194)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 2, i32 noundef 2, i32 noundef %58, float noundef %55, float noundef 0x3FEDA12F20000000) #5, !dbg !1198
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1199
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 28) #5, !dbg !1200
  tail call void @BtlChar_SetLookEnabled(ptr noundef %0, i32 noundef 1) #5, !dbg !1201
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 1.000000e+01, float noundef 2.000000e+01) #5, !dbg !1202
  %59 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !1203
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 40, !dbg !1205
  %61 = load i32, ptr %60, align 4, !dbg !1205
  %62 = icmp eq i32 %61, 0, !dbg !1206
  br i1 %62, label %64, label %63, !dbg !1207

63:                                               ; preds = %51
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !1208
  br label %64, !dbg !1210

64:                                               ; preds = %63, %51
  %65 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1211
  %66 = icmp eq i32 %65, 395, !dbg !1212
  br i1 %66, label %67, label %74, !dbg !1213

67:                                               ; preds = %64
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1214
  %69 = icmp eq i32 %68, 0, !dbg !1215
  br i1 %69, label %98, label %70, !dbg !1216

70:                                               ; preds = %67
    #dbg_value(float 0x3FC3333320000000, !1107, !DIExpression(), !1217)
  %71 = tail call float @BtlInput_GetStickY(ptr noundef %0) #5, !dbg !1218
  %72 = fcmp olt float %71, 0.000000e+00, !dbg !1219
  %73 = select i1 %72, i32 8, i32 9, !dbg !1220
    #dbg_value(i32 %73, !1113, !DIExpression(), !1217)
    #dbg_value(ptr %0, !1114, !DIExpression(), !1217)
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef %73, float noundef 0x3FC3333320000000) #5, !dbg !1221
  br label %98, !dbg !1222

74:                                               ; preds = %64
  %75 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !1223
  %76 = icmp eq i32 %75, 0, !dbg !1225
  br i1 %76, label %77, label %98, !dbg !1226

77:                                               ; preds = %74
  %78 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1227
  %79 = icmp eq i32 %78, 0, !dbg !1230
  br i1 %79, label %80, label %98, !dbg !1231

80:                                               ; preds = %77
  %81 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1232
  %82 = icmp eq i32 %81, 0, !dbg !1235
  br i1 %82, label %83, label %98, !dbg !1236

83:                                               ; preds = %80
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 395, float noundef 0x3FC3333320000000) #5, !dbg !1237
  br label %98, !dbg !1239

84:                                               ; preds = %2
  %85 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 2, i32 noundef 1) #5, !dbg !1240
  %86 = icmp eq i32 %85, 0, !dbg !1242
  br i1 %86, label %88, label %87, !dbg !1243

87:                                               ; preds = %84
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1244
  br label %88, !dbg !1246

88:                                               ; preds = %87, %84
  %89 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 580698083) #5, !dbg !1247
  %90 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 134219087) #5, !dbg !1248
  %91 = tail call i32 @BtlDecide_Common(ptr noundef %0, i32 noundef 15) #5, !dbg !1249
  %92 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1250
    #dbg_value(i32 %92, !1115, !DIExpression(), !1251)
    #dbg_value(ptr %0, !1119, !DIExpression(), !1251)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %92) #5, !dbg !1252
  br label %98, !dbg !1253

93:                                               ; preds = %2
  %94 = tail call i32 @BtlAct_GetRequested(ptr noundef %0) #5, !dbg !1255
  %95 = icmp eq i32 %94, 17, !dbg !1258
  br i1 %95, label %96, label %98, !dbg !1259

96:                                               ; preds = %93
  %97 = tail call i32 @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef 0x400921FB40000000) #5, !dbg !1260
  br label %98, !dbg !1262

98:                                               ; preds = %88, %74, %80, %83, %77, %67, %70, %18, %93, %2, %96
  %99 = phi i32 [ %97, %96 ], [ undef, %2 ], [ undef, %18 ], [ undef, %88 ], [ undef, %93 ], [ undef, %70 ], [ undef, %67 ], [ undef, %77 ], [ undef, %83 ], [ undef, %80 ], [ undef, %74 ]
  ret i32 %99, !dbg !1263
}

; Function Attrs: noimplicitfloat
declare !dbg !1264 dso_local float @BtlInput_GetStickY(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1265 dso_local void @BtlMove_SetDirection(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1266 dso_local float @BtlAct_GetVelDirRelCam(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local void @BtlAnim_RequestKeep(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local float @BtlUtil_ApproachF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local float @BtlAct_ScaleSpeedByApproach(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1274 dso_local i32 @BtlAct_GetRequested(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1275 dso_local i32 @BtlMove_TurnYaw(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DashMoveHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1278 {
    #dbg_value(ptr %0, !1280, !DIExpression(), !1327)
    #dbg_value(i32 %1, !1281, !DIExpression(), !1327)
  switch i32 %1, label %200 [
    i32 0, label %3
    i32 1, label %15
    i32 2, label %118
  ], !dbg !1328

3:                                                ; preds = %2
    #dbg_value(i32 0, !1286, !DIExpression(), !1327)
  %4 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !1330
  switch i32 %4, label %6 [
    i32 62, label %5
    i32 176, label %5
    i32 177, label %5
  ], !dbg !1332

5:                                                ; preds = %3, %3, %3
    #dbg_value(i32 poison, !1286, !DIExpression(), !1327)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 13, float noundef 2.500000e-01) #5, !dbg !1333
  br label %200, !dbg !1336

6:                                                ; preds = %3
    #dbg_value(i32 poison, !1286, !DIExpression(), !1327)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 12, float noundef 0x3FC3333320000000) #5, !dbg !1337
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 208) #5, !dbg !1339
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef 0x400921FB40000000) #5, !dbg !1340
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 18) #5, !dbg !1341
  %8 = icmp eq i32 %7, 0, !dbg !1343
  br i1 %8, label %10, label %9, !dbg !1344

9:                                                ; preds = %6
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 35) #5, !dbg !1345
  br label %200, !dbg !1347

10:                                               ; preds = %6
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1348
  %12 = icmp eq i32 %11, 0, !dbg !1350
  br i1 %12, label %14, label %13, !dbg !1351

13:                                               ; preds = %10
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 57) #5, !dbg !1352
  br label %200, !dbg !1354

14:                                               ; preds = %10
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 30) #5, !dbg !1355
  br label %200

15:                                               ; preds = %2
    #dbg_value(i32 0, !1282, !DIExpression(), !1327)
    #dbg_value(i32 0, !1283, !DIExpression(), !1327)
    #dbg_value(float 0.000000e+00, !1288, !DIExpression(), !1327)
    #dbg_value(i32 1, !1284, !DIExpression(), !1327)
  %16 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1357
  switch i32 %16, label %47 [
    i32 12, label %17
    i32 13, label %20
    i32 14, label %21
    i32 21, label %29
  ], !dbg !1358

17:                                               ; preds = %15
  %18 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 13, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !1359
    #dbg_value(i32 15, !1282, !DIExpression(), !1327)
  %19 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1361
    #dbg_value(float %19, !1288, !DIExpression(), !1327)
    #dbg_value(i32 18, !1283, !DIExpression(), !1327)
  br label %47, !dbg !1362

20:                                               ; preds = %15
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !1363
    #dbg_value(i32 16, !1282, !DIExpression(), !1327)
    #dbg_value(float 1.000000e+00, !1288, !DIExpression(), !1327)
    #dbg_value(i32 19, !1283, !DIExpression(), !1327)
  br label %47, !dbg !1364

21:                                               ; preds = %15
  %22 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1365
  %23 = icmp eq i32 %22, 0, !dbg !1367
  br i1 %23, label %26, label %24, !dbg !1368

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1369
  store i32 1, ptr %25, align 4, !dbg !1371
  br label %26, !dbg !1372

26:                                               ; preds = %24, %21
    #dbg_value(i32 17, !1282, !DIExpression(), !1327)
  %27 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1373
  %28 = fsub float 1.000000e+00, %27, !dbg !1374
    #dbg_value(float %28, !1288, !DIExpression(), !1327)
    #dbg_value(i32 20, !1283, !DIExpression(), !1327)
    #dbg_value(i32 0, !1284, !DIExpression(), !1327)
  br label %47, !dbg !1375

29:                                               ; preds = %15
  %30 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !1376
  %31 = icmp eq i32 %30, 0, !dbg !1378
  br i1 %31, label %36, label %32, !dbg !1379

32:                                               ; preds = %29
  %33 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1380
  %34 = icmp eq i32 %33, 0, !dbg !1383
  br i1 %34, label %36, label %35, !dbg !1384

35:                                               ; preds = %32
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 49) #5, !dbg !1385
  br label %36, !dbg !1387

36:                                               ; preds = %32, %35, %29
  %37 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1388
  %38 = icmp eq i32 %37, 0, !dbg !1390
  br i1 %38, label %41, label %39, !dbg !1391

39:                                               ; preds = %36
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1392
  store i32 1, ptr %40, align 4, !dbg !1394
  br label %41, !dbg !1395

41:                                               ; preds = %39, %36
    #dbg_value(i32 22, !1282, !DIExpression(), !1327)
  %42 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !1396
  %43 = fsub float 1.000000e+00, %42, !dbg !1397
    #dbg_value(float %43, !1288, !DIExpression(), !1327)
    #dbg_value(i32 23, !1283, !DIExpression(), !1327)
    #dbg_value(i32 0, !1284, !DIExpression(), !1327)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1398
  %45 = load i32, ptr %44, align 4, !dbg !1399
  %46 = and i32 %45, -2, !dbg !1400
  store i32 %46, ptr %44, align 4, !dbg !1401
  br label %47, !dbg !1402

47:                                               ; preds = %15, %41, %26, %20, %17
  %48 = phi float [ 0.000000e+00, %15 ], [ %19, %17 ], [ 1.000000e+00, %20 ], [ %28, %26 ], [ %43, %41 ], !dbg !1403
  %49 = phi i1 [ true, %15 ], [ true, %17 ], [ true, %20 ], [ false, %26 ], [ false, %41 ], !dbg !1403
  %50 = phi i32 [ 0, %15 ], [ 18, %17 ], [ 19, %20 ], [ 20, %26 ], [ 23, %41 ], !dbg !1403
  %51 = phi i32 [ 0, %15 ], [ 15, %17 ], [ 16, %20 ], [ 17, %26 ], [ 22, %41 ], !dbg !1403
    #dbg_value(i32 %51, !1282, !DIExpression(), !1327)
    #dbg_value(i32 %50, !1283, !DIExpression(), !1327)
    #dbg_value(i32 poison, !1284, !DIExpression(), !1327)
    #dbg_value(float %48, !1288, !DIExpression(), !1327)
  %52 = tail call i32 @BtlParam_GetFlags(ptr noundef %0) #5, !dbg !1404
  %53 = and i32 %52, 131072, !dbg !1406
  %54 = icmp eq i32 %53, 0, !dbg !1407
  br i1 %54, label %55, label %62, !dbg !1408

55:                                               ; preds = %47
  %56 = tail call float @BtlAct_GetRotYRelCam(ptr noundef %0) #5, !dbg !1409
  %57 = tail call float @Mathf_Sin(float noundef %56) #5, !dbg !1411
    #dbg_value(float %57, !1290, !DIExpression(), !1327)
  %58 = fcmp ogt float %57, 0.000000e+00, !dbg !1412
  %59 = fneg float %57, !dbg !1414
  %60 = select i1 %58, float %57, float %59, !dbg !1414
  %61 = select i1 %58, i32 %50, i32 %51, !dbg !1414
  tail call void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef %60) #5, !dbg !1415
  tail call void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %61) #5, !dbg !1415
  br label %62, !dbg !1416

62:                                               ; preds = %55, %47
  %63 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !1416
  %64 = icmp ne i32 %63, 0, !dbg !1418
  %65 = and i1 %49, %64, !dbg !1419
  br i1 %65, label %66, label %73, !dbg !1419

66:                                               ; preds = %62
  %67 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1420
  %68 = icmp eq i32 %67, 0, !dbg !1425
  br i1 %68, label %72, label %69, !dbg !1426

69:                                               ; preds = %66
  %70 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #5, !dbg !1427
  %71 = icmp eq i32 %70, 0, !dbg !1428
  br i1 %71, label %72, label %73, !dbg !1429

72:                                               ; preds = %69, %66
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !1430
  br label %73, !dbg !1432

73:                                               ; preds = %72, %69, %62
    #dbg_value(i32 5, !1285, !DIExpression(), !1327)
  %74 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1433
  %75 = icmp eq i32 %74, 0, !dbg !1435
  br i1 %75, label %80, label %76, !dbg !1436

76:                                               ; preds = %73
  %77 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !1437
  %78 = icmp eq i32 %77, 0, !dbg !1440
  %79 = select i1 %78, i32 5, i32 2, !dbg !1441
  br label %80, !dbg !1441

80:                                               ; preds = %76, %73
  %81 = phi i32 [ 5, %73 ], [ %79, %76 ], !dbg !1403
    #dbg_value(i32 %81, !1285, !DIExpression(), !1327)
  br i1 %49, label %82, label %90, !dbg !1442

82:                                               ; preds = %80
  %83 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1443
  %84 = add nsw i32 %83, 4, !dbg !1444
    #dbg_value(i32 %84, !1292, !DIExpression(), !1445)
    #dbg_value(ptr %0, !1298, !DIExpression(), !1445)
  %85 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %84) #5, !dbg !1446
    #dbg_value(float %85, !1289, !DIExpression(), !1327)
  %86 = tail call float @BtlMoveParam_GetTurnRate(ptr noundef %0, i32 noundef 0) #5, !dbg !1447
    #dbg_value(float %86, !1299, !DIExpression(), !1448)
    #dbg_value(ptr %0, !1301, !DIExpression(), !1448)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef %86) #5, !dbg !1449
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef %81, float noundef 0x3FC41B2F40000000) #5, !dbg !1450
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #5, !dbg !1451
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !1452
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %85, float noundef 1.000000e+04) #5, !dbg !1453
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1454
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 11) #5, !dbg !1455
  %87 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #5, !dbg !1456
  %88 = icmp eq i32 %87, 0, !dbg !1458
  br i1 %88, label %91, label %89, !dbg !1459

89:                                               ; preds = %82
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 48) #5, !dbg !1460
  br label %91, !dbg !1462

90:                                               ; preds = %80
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !1463
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1465
  br label %91

91:                                               ; preds = %82, %89, %90
  %92 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #5, !dbg !1466
  %93 = tail call float @Mathf_Cos(float noundef %92) #5, !dbg !1467
    #dbg_value(float %93, !1291, !DIExpression(), !1327)
  %94 = fcmp ogt float %93, 0.000000e+00, !dbg !1468
  br i1 %94, label %95, label %101, !dbg !1469

95:                                               ; preds = %91
  %96 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1470
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 144, !dbg !1471
  %98 = load float, ptr %97, align 4, !dbg !1471
  %99 = fmul float %93, %98, !dbg !1472
  %100 = fmul float %48, %99, !dbg !1473
    #dbg_value(float %100, !1302, !DIExpression(), !1474)
    #dbg_value(ptr %0, !1306, !DIExpression(), !1474)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %100) #5, !dbg !1475
  br label %101, !dbg !1476

101:                                              ; preds = %95, %91
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 202) #5, !dbg !1477
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 37) #5, !dbg !1478
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 5.000000e+01, float noundef 1.000000e+02) #5, !dbg !1479
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !1480
  %102 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !1481
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 40, !dbg !1483
  %104 = load i32, ptr %103, align 4, !dbg !1483
  %105 = icmp eq i32 %104, 0, !dbg !1484
  br i1 %105, label %107, label %106, !dbg !1485

106:                                              ; preds = %101
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !1486
  br label %107, !dbg !1488

107:                                              ; preds = %106, %101
  %108 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1489
  %109 = icmp eq i32 %108, 0, !dbg !1491
  br i1 %109, label %111, label %110, !dbg !1492

110:                                              ; preds = %107
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1493
  br label %111, !dbg !1495

111:                                              ; preds = %110, %107
  %112 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !1496
  %113 = icmp eq i32 %112, 0, !dbg !1498
  br i1 %113, label %200, label %114, !dbg !1499

114:                                              ; preds = %111
  %115 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !1500
  %116 = icmp eq i32 %115, 0, !dbg !1503
  br i1 %116, label %200, label %117, !dbg !1504

117:                                              ; preds = %114
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1505
  br label %200, !dbg !1507

118:                                              ; preds = %2
  %119 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1508
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !1509
  %121 = load i32, ptr %120, align 4, !dbg !1509
  %122 = icmp eq i32 %121, 0, !dbg !1510
  br i1 %122, label %131, label %123, !dbg !1511

123:                                              ; preds = %118
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !1512
  %124 = tail call i32 @BtlAct_HasQueued(ptr noundef nonnull %0) #5, !dbg !1513
  %125 = icmp eq i32 %124, 0, !dbg !1515
  br i1 %125, label %126, label %129, !dbg !1516

126:                                              ; preds = %123
  %127 = tail call i32 @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1517
  %128 = tail call i32 @BtlDecide_Common(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1519
  br label %129, !dbg !1520

129:                                              ; preds = %126, %123
  %130 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !1521
    #dbg_value(i32 %130, !1307, !DIExpression(), !1522)
    #dbg_value(ptr %0, !1313, !DIExpression(), !1522)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %130) #5, !dbg !1523
  br label %131, !dbg !1524

131:                                              ; preds = %129, %118
  %132 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1525
  switch i32 %132, label %179 [
    i32 12, label %133
    i32 13, label %139
    i32 14, label %157
    i32 21, label %165
  ], !dbg !1526

133:                                              ; preds = %131
  %134 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 4, i32 noundef 1) #5, !dbg !1527
  %135 = icmp eq i32 %134, 0, !dbg !1529
  br i1 %135, label %179, label %136, !dbg !1530

136:                                              ; preds = %133
  %137 = load i32, ptr %119, align 4, !dbg !1531
  %138 = or i32 %137, 1, !dbg !1533
  store i32 %138, ptr %119, align 4, !dbg !1534
  br label %179, !dbg !1535

139:                                              ; preds = %131
  %140 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 6, i32 noundef 1) #5, !dbg !1536
  %141 = icmp eq i32 %140, 0, !dbg !1538
  br i1 %141, label %143, label %142, !dbg !1539

142:                                              ; preds = %139
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 14, float noundef 0x3FC3333320000000) #5, !dbg !1540
  br label %143, !dbg !1542

143:                                              ; preds = %142, %139
  %144 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef nonnull %0) #5, !dbg !1543
  %145 = icmp eq i32 %144, 0, !dbg !1545
  br i1 %145, label %149, label %146, !dbg !1546

146:                                              ; preds = %143
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 14, float noundef 0x3FC3333320000000) #5, !dbg !1547
  %147 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1549
  %148 = getelementptr inbounds nuw i8, ptr %147, i64 152, !dbg !1550
  store float 0.000000e+00, ptr %148, align 4, !dbg !1551
  br label %149, !dbg !1552

149:                                              ; preds = %146, %143
  %150 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 4, i32 noundef 1) #5, !dbg !1553
  %151 = icmp eq i32 %150, 0, !dbg !1555
  br i1 %151, label %152, label %156, !dbg !1556

152:                                              ; preds = %149
  %153 = load i32, ptr %119, align 4, !dbg !1557
  %154 = and i32 %153, 1, !dbg !1558
  %155 = icmp eq i32 %154, 0, !dbg !1559
  br i1 %155, label %179, label %156, !dbg !1560

156:                                              ; preds = %152, %149
  tail call void @BtlAnim_Request(ptr noundef nonnull %0, i32 noundef 21, float noundef 0x3FC3333320000000) #5, !dbg !1561
  br label %179, !dbg !1563

157:                                              ; preds = %131
  %158 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef nonnull %0) #5, !dbg !1564
  %159 = icmp eq i32 %158, 0, !dbg !1566
  br i1 %159, label %163, label %160, !dbg !1567

160:                                              ; preds = %157
  %161 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1568
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 152, !dbg !1570
  store float 0.000000e+00, ptr %162, align 4, !dbg !1571
  br label %163, !dbg !1572

163:                                              ; preds = %160, %157
  %164 = tail call i32 @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 768) #5, !dbg !1573
  br label %179, !dbg !1574

165:                                              ; preds = %131
  %166 = tail call i32 @BtlAnim_PassedRatio(ptr noundef nonnull %0, float noundef 5.000000e-01) #5, !dbg !1575
  %167 = icmp eq i32 %166, 0, !dbg !1576
  br i1 %167, label %179, label %168, !dbg !1577

168:                                              ; preds = %165
  %169 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 5, i32 noundef 1) #5, !dbg !1578
  %170 = icmp eq i32 %169, 0, !dbg !1579
  br i1 %170, label %179, label %171, !dbg !1580

171:                                              ; preds = %168
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 15) #5, !dbg !1581
    #dbg_value(float 1.500000e+00, !1314, !DIExpression(), !1582)
  %172 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1583
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 172, !dbg !1584
  %174 = load float, ptr %173, align 4, !dbg !1584
  %175 = fadd float %174, 0x3FB9999980000000, !dbg !1585
    #dbg_value(float %175, !1321, !DIExpression(), !1582)
  %176 = tail call float @BtlUtil_MinF(float noundef %175, float noundef 1.500000e+00) #5, !dbg !1586
  %177 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #5, !dbg !1587
  %178 = getelementptr inbounds nuw i8, ptr %177, i64 172, !dbg !1588
  store float %176, ptr %178, align 4, !dbg !1589
  br label %179, !dbg !1590

179:                                              ; preds = %165, %171, %168, %152, %156, %133, %136, %131, %163
  %180 = tail call i32 @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 536878180) #5, !dbg !1591
    #dbg_value(i32 %180, !1287, !DIExpression(), !1327)
  %181 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #5, !dbg !1592
  %182 = icmp eq i32 %181, 14, !dbg !1594
  br i1 %182, label %193, label %183, !dbg !1595

183:                                              ; preds = %179
  %184 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 64, i32 noundef 1) #5, !dbg !1596
  %185 = icmp eq i32 %184, 0, !dbg !1599
  br i1 %185, label %187, label %186, !dbg !1600

186:                                              ; preds = %183
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 88) #5, !dbg !1601
  br label %187, !dbg !1603

187:                                              ; preds = %186, %183
  %188 = tail call i32 @BtlDecide_Attack(ptr noundef nonnull %0, i32 noundef 49152) #5, !dbg !1604
  %189 = or i32 %188, %180, !dbg !1605
    #dbg_value(i32 %189, !1287, !DIExpression(), !1327)
  %190 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 44, i32 noundef 1) #5, !dbg !1606
  %191 = icmp eq i32 %190, 0, !dbg !1608
  br i1 %191, label %193, label %192, !dbg !1609

192:                                              ; preds = %187
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 62) #5, !dbg !1610
  br label %193, !dbg !1612

193:                                              ; preds = %187, %192, %179
  %194 = phi i32 [ %189, %192 ], [ %189, %187 ], [ %180, %179 ], !dbg !1613
    #dbg_value(i32 %194, !1287, !DIExpression(), !1327)
  %195 = tail call i32 @BtlDecide_Common(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !1614
  %196 = or i32 %195, %194, !dbg !1615
    #dbg_value(i32 %196, !1287, !DIExpression(), !1327)
  %197 = icmp eq i32 %196, 0, !dbg !1616
  br i1 %197, label %200, label %198, !dbg !1617

198:                                              ; preds = %193
  %199 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !1618
    #dbg_value(i32 %199, !1322, !DIExpression(), !1619)
    #dbg_value(ptr %0, !1326, !DIExpression(), !1619)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %199) #5, !dbg !1620
  br label %200, !dbg !1621

200:                                              ; preds = %114, %117, %111, %9, %14, %13, %5, %2, %193, %198
  ret i32 undef, !dbg !1622
}

; Function Attrs: noimplicitfloat
declare !dbg !1623 dso_local i32 @BtlAct_GetPrev(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1624 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1625 dso_local float @BtlMoveParam_GetTurnRate(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1626 dso_local void @BtlMove_TurnPitch(ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1627 dso_local void @BtlMove_TurnModelYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1628 dso_local void @BtlMove_Advance(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1629 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1630 dso_local void @BtlMove_SetLeanX(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1631 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1632 dso_local i32 @BtlAct_HasQueued(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local i32 @BtlAnim_PassedRatio(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1636 dso_local float @BtlUtil_MinF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_JumpStartHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1639 {
    #dbg_value(ptr %0, !1641, !DIExpression(), !1675)
    #dbg_value(i32 %1, !1642, !DIExpression(), !1675)
  switch i32 %1, label %74 [
    i32 0, label %3
    i32 1, label %11
    i32 2, label %46
  ], !dbg !1676

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 31, float noundef 0x3FB9999980000000) #5, !dbg !1678
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1680
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 49) #5, !dbg !1681
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !1682
  store i32 0, ptr %4, align 4, !dbg !1683
  %5 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !1684
  %6 = icmp eq i32 %5, 18, !dbg !1686
  br i1 %6, label %7, label %74, !dbg !1687

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1688
  %9 = load i32, ptr %8, align 4, !dbg !1690
  %10 = or i32 %9, 1, !dbg !1691
  store i32 %10, ptr %8, align 4, !dbg !1692
  br label %74, !dbg !1693

11:                                               ; preds = %2
  %12 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 1) #5, !dbg !1694
  %13 = icmp eq i32 %12, 0, !dbg !1696
  br i1 %13, label %20, label %14, !dbg !1697

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1698
  %16 = load i32, ptr %15, align 4, !dbg !1700
  %17 = and i32 %16, 1, !dbg !1701
  %18 = icmp eq i32 %17, 0, !dbg !1702
  %19 = select i1 %18, i32 17, i32 19, !dbg !1702
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %19) #5, !dbg !1703
  br label %20, !dbg !1704

20:                                               ; preds = %14, %11
  %21 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 0x3FD3333320000000) #5, !dbg !1705
  %22 = icmp eq i32 %21, 0, !dbg !1707
  br i1 %22, label %32, label %23, !dbg !1708

23:                                               ; preds = %20
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1709
  %25 = load i32, ptr %24, align 4, !dbg !1711
  %26 = and i32 %25, 1, !dbg !1712
  %27 = tail call float @BtlMoveParam_GetHeight(ptr noundef %0, i32 noundef %26) #5, !dbg !1713
    #dbg_value(float %27, !1643, !DIExpression(), !1675)
  %28 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1714
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !1715
    #dbg_value(ptr addrspace(271) %29, !1645, !DIExpression(), !1675)
  %30 = tail call float @BtlMove_CalcJumpSpeed(float noundef %27) #5, !dbg !1716
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 156, !dbg !1717
  store float %30, ptr addrspace(271) %31, align 4, !dbg !1718
  br label %32, !dbg !1719

32:                                               ; preds = %23, %20
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !1720
  %34 = load i32, ptr %33, align 4, !dbg !1721
  %35 = and i32 %34, 1, !dbg !1722
  %36 = icmp eq i32 %35, 0, !dbg !1723
  %37 = select i1 %36, i32 13, i32 4, !dbg !1723
  %38 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %37) #5, !dbg !1724
    #dbg_value(float %38, !1644, !DIExpression(), !1675)
    #dbg_value(float 0x3FEDA12F20000000, !1647, !DIExpression(), !1725)
  %39 = tail call float @BtlInput_GetStickLength(ptr noundef %0) #5, !dbg !1726
  %40 = fmul float %38, %39, !dbg !1727
    #dbg_value(float %40, !1651, !DIExpression(), !1725)
    #dbg_value(ptr %0, !1652, !DIExpression(), !1725)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 0, i32 noundef 5, i32 noundef 3, float noundef %40, float noundef 0x3FEDA12F20000000) #5, !dbg !1728
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1729
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #5, !dbg !1730
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #5, !dbg !1731
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !1732
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !1733
  %41 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !1734
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 40, !dbg !1736
  %43 = load i32, ptr %42, align 4, !dbg !1736
  %44 = icmp eq i32 %43, 0, !dbg !1737
  br i1 %44, label %74, label %45, !dbg !1738

45:                                               ; preds = %32
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 150) #5, !dbg !1739
  br label %74, !dbg !1741

46:                                               ; preds = %2
  %47 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 9, i32 noundef 1) #5, !dbg !1742
  %48 = icmp eq i32 %47, 0, !dbg !1743
  br i1 %48, label %51, label %49, !dbg !1744

49:                                               ; preds = %46
  %50 = tail call i32 @BtlAct_GetAction14or16(ptr noundef %0) #5, !dbg !1745
    #dbg_value(i32 %50, !1653, !DIExpression(), !1746)
    #dbg_value(ptr %0, !1659, !DIExpression(), !1746)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %50) #5, !dbg !1747
  br label %51, !dbg !1748

51:                                               ; preds = %49, %46
  %52 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !1749
  %53 = icmp eq i32 %52, 0, !dbg !1750
  br i1 %53, label %59, label %54, !dbg !1751

54:                                               ; preds = %51
  %55 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 12, i32 noundef 1) #5, !dbg !1752
  %56 = icmp eq i32 %55, 0, !dbg !1753
  br i1 %56, label %59, label %57, !dbg !1754

57:                                               ; preds = %54
  %58 = tail call i32 @BtlAct_GetAction11or15(ptr noundef %0) #5, !dbg !1755
    #dbg_value(i32 %58, !1660, !DIExpression(), !1756)
    #dbg_value(ptr %0, !1666, !DIExpression(), !1756)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %58) #5, !dbg !1757
  br label %59, !dbg !1758

59:                                               ; preds = %54, %57, %51
  %60 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 7, i32 noundef 1) #5, !dbg !1759
  %61 = icmp eq i32 %60, 0, !dbg !1761
  br i1 %61, label %63, label %62, !dbg !1762

62:                                               ; preds = %59
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 15) #5, !dbg !1763
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1765
  br label %63, !dbg !1766

63:                                               ; preds = %62, %59
  %64 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 7168) #5, !dbg !1767
  %65 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1768
    #dbg_value(i32 %65, !1667, !DIExpression(), !1769)
    #dbg_value(ptr %0, !1669, !DIExpression(), !1769)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %65) #5, !dbg !1770
  %66 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 44, i32 noundef 1) #5, !dbg !1771
  %67 = icmp eq i32 %66, 0, !dbg !1773
  br i1 %67, label %69, label %68, !dbg !1774

68:                                               ; preds = %63
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 63) #5, !dbg !1775
  br label %69, !dbg !1777

69:                                               ; preds = %68, %63
  %70 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 458752) #5, !dbg !1778
  %71 = icmp eq i32 %70, 0, !dbg !1779
  br i1 %71, label %74, label %72, !dbg !1780

72:                                               ; preds = %69
  %73 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1781
    #dbg_value(i32 %73, !1670, !DIExpression(), !1782)
    #dbg_value(ptr %0, !1674, !DIExpression(), !1782)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %73) #5, !dbg !1783
  br label %74, !dbg !1784

74:                                               ; preds = %45, %32, %7, %3, %2, %69, %72
  ret i32 undef, !dbg !1785
}

; Function Attrs: noimplicitfloat
declare !dbg !1786 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1787 dso_local float @BtlMoveParam_GetHeight(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1788 dso_local float @BtlMove_CalcJumpSpeed(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1789 dso_local float @BtlInput_GetStickLength(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1790 dso_local i32 @BtlAct_GetAction14or16(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1791 dso_local i32 @BtlAct_GetAction11or15(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_JumpAirHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1792 {
    #dbg_value(ptr %0, !1794, !DIExpression(), !1826)
    #dbg_value(i32 %1, !1795, !DIExpression(), !1826)
  switch i32 %1, label %105 [
    i32 0, label %3
    i32 1, label %9
    i32 2, label %56
  ], !dbg !1827

3:                                                ; preds = %2
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1829
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 156, !dbg !1832
  %6 = load float, ptr %5, align 4, !dbg !1832
  %7 = fcmp ult float %6, 0.000000e+00, !dbg !1833
  %8 = select i1 %7, i32 32, i32 33
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %8, float noundef 0x3FC3333320000000) #5, !dbg !1834
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1835
  br label %105, !dbg !1836

9:                                                ; preds = %2
    #dbg_value(float 0.000000e+00, !1797, !DIExpression(), !1826)
    #dbg_value(float 0x3FDDA12F20000000, !1798, !DIExpression(), !1826)
  %10 = tail call float @BtlMoveParam_GetTurnRate(ptr noundef %0, i32 noundef 1) #5, !dbg !1838
    #dbg_value(float %10, !1796, !DIExpression(), !1826)
  %11 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #5, !dbg !1840
  switch i32 %11, label %16 [
    i32 17, label %13
    i32 19, label %12
  ], !dbg !1841

12:                                               ; preds = %9
    #dbg_value(float %15, !1797, !DIExpression(), !1826)
  br label %13, !dbg !1842

13:                                               ; preds = %9, %12
  %14 = phi i32 [ 4, %12 ], [ 13, %9 ]
  %15 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %14) #5, !dbg !1844
  br label %16, !dbg !1845

16:                                               ; preds = %13, %9
  %17 = phi float [ 0.000000e+00, %9 ], [ %15, %13 ], !dbg !1846
    #dbg_value(float %17, !1797, !DIExpression(), !1826)
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1845
  switch i32 %18, label %46 [
    i32 32, label %19
    i32 33, label %25
    i32 34, label %38
  ], !dbg !1847

19:                                               ; preds = %16
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !1848
  %20 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !1850
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 156, !dbg !1852
  %22 = load float, ptr %21, align 4, !dbg !1852
  %23 = fcmp ult float %22, 0.000000e+00, !dbg !1853
  br i1 %23, label %46, label %24, !dbg !1854

24:                                               ; preds = %19
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 33, float noundef 0x3FC3333320000000) #5, !dbg !1855
  br label %46, !dbg !1857

25:                                               ; preds = %16
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !1858
  %26 = tail call float @BtlAct_GetFramesToGround(ptr noundef %0) #5, !dbg !1859
  %27 = fcmp olt float %26, 3.000000e+00, !dbg !1861
  br i1 %27, label %28, label %46, !dbg !1862

28:                                               ; preds = %25
  %29 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !1863
  %30 = icmp eq i32 %29, 0, !dbg !1866
  br i1 %30, label %37, label %31, !dbg !1867

31:                                               ; preds = %28
  %32 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 7) #5, !dbg !1868
  %33 = icmp eq i32 %32, 0, !dbg !1869
  br i1 %33, label %34, label %37, !dbg !1870

34:                                               ; preds = %31
  %35 = tail call float @BtlAct_GetGroundY(ptr noundef %0) #5, !dbg !1871
  %36 = fcmp olt float %35, -1.000000e+01, !dbg !1872
  br i1 %36, label %37, label %46, !dbg !1873

37:                                               ; preds = %34, %31, %28
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 34, float noundef 0x3FB9999980000000) #5, !dbg !1874
  br label %46, !dbg !1876

38:                                               ; preds = %16
  %39 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !1877
  %40 = icmp eq i32 %39, 0, !dbg !1879
  br i1 %40, label %42, label %41, !dbg !1880

41:                                               ; preds = %38
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1881
  br label %42, !dbg !1883

42:                                               ; preds = %41, %38
    #dbg_value(float 0.000000e+00, !1797, !DIExpression(), !1826)
    #dbg_value(float 0x3FEDA12F20000000, !1798, !DIExpression(), !1826)
  %43 = tail call i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef 0x3FB9999980000000) #5, !dbg !1884
  %44 = icmp eq i32 %43, 0, !dbg !1886
  br i1 %44, label %46, label %45, !dbg !1887

45:                                               ; preds = %42
  tail call void @BtlAct_PlayLandFx(ptr noundef %0, i32 noundef 0) #6, !dbg !1888
  br label %46, !dbg !1890

46:                                               ; preds = %42, %45, %25, %37, %34, %19, %24, %16
  %47 = phi float [ 0x3FDDA12F20000000, %16 ], [ 0x3FDDA12F20000000, %24 ], [ 0x3FDDA12F20000000, %19 ], [ 0x3FDDA12F20000000, %37 ], [ 0x3FDDA12F20000000, %34 ], [ 0x3FDDA12F20000000, %25 ], [ 0x3FEDA12F20000000, %45 ], [ 0x3FEDA12F20000000, %42 ], !dbg !1846
  %48 = phi float [ %17, %16 ], [ %17, %24 ], [ %17, %19 ], [ %17, %37 ], [ %17, %34 ], [ %17, %25 ], [ 0.000000e+00, %45 ], [ 0.000000e+00, %42 ], !dbg !1846
    #dbg_value(float %48, !1797, !DIExpression(), !1826)
    #dbg_value(float %47, !1798, !DIExpression(), !1826)
  %49 = tail call float @BtlInput_GetStickLength(ptr noundef %0) #5, !dbg !1891
  %50 = fmul float %48, %49, !dbg !1892
    #dbg_value(float %50, !1797, !DIExpression(), !1826)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 0, float noundef %10) #5, !dbg !1893
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef 5, float noundef 0x400921FB40000000) #5, !dbg !1894
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #5, !dbg !1895
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !1896
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %50, float noundef %47) #5, !dbg !1897
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !1898
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #5, !dbg !1899
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 26) #5, !dbg !1900
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !1901
  %51 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !1902
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 40, !dbg !1904
  %53 = load i32, ptr %52, align 4, !dbg !1904
  %54 = icmp eq i32 %53, 0, !dbg !1905
  br i1 %54, label %105, label %55, !dbg !1906

55:                                               ; preds = %46
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !1907
  br label %105, !dbg !1909

56:                                               ; preds = %2
  %57 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !1910
  %58 = icmp eq i32 %57, 0, !dbg !1912
  br i1 %58, label %60, label %59, !dbg !1913

59:                                               ; preds = %56
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1914
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1916
  br label %60, !dbg !1917

60:                                               ; preds = %59, %56
  %61 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !1918
  %62 = icmp eq i32 %61, 0, !dbg !1920
  br i1 %62, label %67, label %63, !dbg !1921

63:                                               ; preds = %60
  %64 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 23) #5, !dbg !1922
  %65 = icmp eq i32 %64, 0, !dbg !1925
  br i1 %65, label %67, label %66, !dbg !1926

66:                                               ; preds = %63
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1927
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1929
  br label %67, !dbg !1930

67:                                               ; preds = %63, %66, %60
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !1931
  %69 = icmp eq i32 %68, 0, !dbg !1933
  br i1 %69, label %71, label %70, !dbg !1934

70:                                               ; preds = %67
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1935
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !1937
  br label %71, !dbg !1938

71:                                               ; preds = %70, %67
  %72 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 10, i32 noundef 1) #5, !dbg !1939
  %73 = icmp eq i32 %72, 0, !dbg !1940
  br i1 %73, label %76, label %74, !dbg !1941

74:                                               ; preds = %71
  %75 = tail call i32 @BtlAct_GetAction14or16(ptr noundef %0) #5, !dbg !1942
    #dbg_value(i32 %75, !1799, !DIExpression(), !1943)
    #dbg_value(ptr %0, !1805, !DIExpression(), !1943)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %75) #5, !dbg !1944
  br label %76, !dbg !1945

76:                                               ; preds = %74, %71
  %77 = tail call i32 @BtlParam_CanFly(ptr noundef %0) #5, !dbg !1946
  %78 = icmp eq i32 %77, 0, !dbg !1947
  br i1 %78, label %84, label %79, !dbg !1948

79:                                               ; preds = %76
  %80 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 12, i32 noundef 1) #5, !dbg !1949
  %81 = icmp eq i32 %80, 0, !dbg !1950
  br i1 %81, label %84, label %82, !dbg !1951

82:                                               ; preds = %79
  %83 = tail call i32 @BtlAct_GetAction11or15(ptr noundef %0) #5, !dbg !1952
    #dbg_value(i32 %83, !1806, !DIExpression(), !1953)
    #dbg_value(ptr %0, !1812, !DIExpression(), !1953)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %83) #5, !dbg !1954
  br label %84, !dbg !1955

84:                                               ; preds = %79, %82, %76
  %85 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1956
  %86 = icmp eq i32 %85, 34, !dbg !1957
  %87 = select i1 %86, i32 7170, i32 7168, !dbg !1958
    #dbg_value(i32 %87, !1813, !DIExpression(), !1959)
    #dbg_value(ptr %0, !1815, !DIExpression(), !1959)
  %88 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef %87) #5, !dbg !1960
  %89 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1961
    #dbg_value(i32 %89, !1816, !DIExpression(), !1962)
    #dbg_value(ptr %0, !1818, !DIExpression(), !1962)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %89) #5, !dbg !1963
  %90 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 7, i32 noundef 1) #5, !dbg !1964
  %91 = icmp eq i32 %90, 0, !dbg !1966
  br i1 %91, label %93, label %92, !dbg !1967

92:                                               ; preds = %84
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 15) #5, !dbg !1968
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !1970
  br label %93, !dbg !1971

93:                                               ; preds = %92, %84
  %94 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !1972
  %95 = icmp eq i32 %94, 34, !dbg !1973
  br i1 %95, label %105, label %96, !dbg !1974

96:                                               ; preds = %93
  %97 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 44, i32 noundef 1) #5, !dbg !1975
  %98 = icmp eq i32 %97, 0, !dbg !1977
  br i1 %98, label %100, label %99, !dbg !1978

99:                                               ; preds = %96
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 63) #5, !dbg !1979
  br label %100, !dbg !1981

100:                                              ; preds = %99, %96
  %101 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 458752) #5, !dbg !1982
  %102 = icmp eq i32 %101, 0, !dbg !1983
  br i1 %102, label %105, label %103, !dbg !1984

103:                                              ; preds = %100
  %104 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !1985
    #dbg_value(i32 %104, !1819, !DIExpression(), !1986)
    #dbg_value(ptr %0, !1825, !DIExpression(), !1986)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %104) #5, !dbg !1987
  br label %105, !dbg !1988

105:                                              ; preds = %55, %46, %3, %2, %93, %103, %100
  ret i32 undef, !dbg !1989
}

; Function Attrs: noimplicitfloat
declare !dbg !1990 dso_local float @BtlAct_GetFramesToGround(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1991 dso_local float @BtlAct_GetGroundY(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_AscendHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1992 {
    #dbg_value(ptr %0, !1994, !DIExpression(), !2011)
    #dbg_value(i32 %1, !1995, !DIExpression(), !2011)
  switch i32 %1, label %42 [
    i32 0, label %3
    i32 1, label %10
    i32 2, label %33
  ], !dbg !2012

3:                                                ; preds = %2
    #dbg_value(i32 43, !1996, !DIExpression(), !2011)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !2014
  %5 = load i32, ptr %4, align 4, !dbg !2014
  %6 = icmp sgt i32 %5, 0, !dbg !2017
  br i1 %6, label %7, label %8, !dbg !2018

7:                                                ; preds = %3
    #dbg_value(i32 46, !1996, !DIExpression(), !2011)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 31) #5, !dbg !2019
  br label %8, !dbg !2021

8:                                                ; preds = %7, %3
  %9 = phi i32 [ 46, %7 ], [ 43, %3 ], !dbg !2022
    #dbg_value(i32 %9, !1996, !DIExpression(), !2011)
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %9, float noundef 0x3FC3333320000000) #5, !dbg !2023
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !2024
  br label %42, !dbg !2025

10:                                               ; preds = %2
  %11 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2026
  switch i32 %11, label %26 [
    i32 46, label %12
    i32 43, label %14
  ], !dbg !2027

12:                                               ; preds = %10
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FD6666660000000) #5, !dbg !2028
  %13 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 43, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !2029
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FDDA12F20000000) #5, !dbg !2030
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !2031
  br label %26, !dbg !2032

14:                                               ; preds = %10
  %15 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2033
  %16 = icmp eq i32 %15, 0, !dbg !2035
  br i1 %16, label %18, label %17, !dbg !2036

17:                                               ; preds = %14
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 24) #5, !dbg !2037
  br label %18, !dbg !2039

18:                                               ; preds = %17, %14
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !2040
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !2041
    #dbg_value(i32 %19, !2000, !DIExpression(), !2042)
    #dbg_value(ptr %0, !2005, !DIExpression(), !2042)
  %20 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %19) #5, !dbg !2043
  %21 = tail call float @BtlInput_GetStickLength(ptr noundef %0) #5, !dbg !2044
  %22 = fmul float %20, %21, !dbg !2045
    #dbg_value(float %22, !1997, !DIExpression(), !2011)
  %23 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 16) #5, !dbg !2046
  %24 = fneg float %23, !dbg !2047
    #dbg_value(float %24, !1998, !DIExpression(), !2011)
  %25 = tail call float @BtlMoveParam_GetAccel(ptr noundef %0, i32 noundef 0) #5, !dbg !2048
    #dbg_value(float %25, !1999, !DIExpression(), !2011)
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 0, i32 noundef 5, i32 noundef 3, float noundef %22, float noundef 0x3FDDA12F20000000) #5, !dbg !2049
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %24, float noundef %25) #5, !dbg !2050
  br label %26, !dbg !2051

26:                                               ; preds = %10, %18, %12
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #5, !dbg !2052
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #5, !dbg !2053
  %27 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !2054
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 40, !dbg !2056
  %29 = load i32, ptr %28, align 4, !dbg !2056
  %30 = icmp eq i32 %29, 0, !dbg !2057
  br i1 %30, label %32, label %31, !dbg !2058

31:                                               ; preds = %26
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !2059
  br label %32, !dbg !2061

32:                                               ; preds = %31, %26
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2062
  br label %42, !dbg !2063

33:                                               ; preds = %2
  %34 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 11, i32 noundef 1) #5, !dbg !2064
  %35 = icmp eq i32 %34, 0, !dbg !2066
  br i1 %35, label %38, label %36, !dbg !2067

36:                                               ; preds = %33
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2068
  %37 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 65) #5, !dbg !2070
  br label %38, !dbg !2071

38:                                               ; preds = %36, %33
  %39 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 6144) #5, !dbg !2072
  %40 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 458752) #5, !dbg !2073
  %41 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2074
    #dbg_value(i32 %41, !2006, !DIExpression(), !2075)
    #dbg_value(ptr %0, !2010, !DIExpression(), !2075)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %41) #5, !dbg !2076
  br label %42, !dbg !2077

42:                                               ; preds = %32, %8, %2, %38
  ret i32 undef, !dbg !2078
}

; Function Attrs: noimplicitfloat
declare !dbg !2079 dso_local float @BtlMoveParam_GetAccel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_DescendHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2080 {
    #dbg_value(ptr %0, !2082, !DIExpression(), !2104)
    #dbg_value(i32 %1, !2083, !DIExpression(), !2104)
  switch i32 %1, label %78 [
    i32 0, label %3
    i32 1, label %10
    i32 2, label %57
  ], !dbg !2105

3:                                                ; preds = %2
    #dbg_value(i32 44, !2084, !DIExpression(), !2104)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !2107
  %5 = load i32, ptr %4, align 4, !dbg !2107
  %6 = icmp sgt i32 %5, 0, !dbg !2110
  br i1 %6, label %7, label %8, !dbg !2111

7:                                                ; preds = %3
    #dbg_value(i32 31, !2084, !DIExpression(), !2104)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef 31) #5, !dbg !2112
  br label %8, !dbg !2114

8:                                                ; preds = %7, %3
  %9 = phi i32 [ 31, %7 ], [ 44, %3 ], !dbg !2115
    #dbg_value(i32 %9, !2084, !DIExpression(), !2104)
  tail call void @BtlAnim_Play(ptr noundef nonnull %0, i32 noundef %9, float noundef 0x3FC3333320000000) #5, !dbg !2116
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 14) #5, !dbg !2117
  br label %78, !dbg !2118

10:                                               ; preds = %2
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !2119
    #dbg_value(i32 %11, !2088, !DIExpression(), !2120)
    #dbg_value(ptr %0, !2092, !DIExpression(), !2120)
  %12 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %11) #5, !dbg !2121
  %13 = tail call float @BtlInput_GetStickLength(ptr noundef %0) #5, !dbg !2122
  %14 = fmul float %12, %13, !dbg !2123
    #dbg_value(float %14, !2085, !DIExpression(), !2104)
  %15 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 17) #5, !dbg !2124
    #dbg_value(float %15, !2086, !DIExpression(), !2104)
  %16 = tail call float @BtlMoveParam_GetAccel(ptr noundef %0, i32 noundef 1) #5, !dbg !2125
    #dbg_value(float %16, !2087, !DIExpression(), !2104)
  %17 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2126
  switch i32 %17, label %50 [
    i32 31, label %18
    i32 44, label %20
    i32 45, label %44
  ], !dbg !2127

18:                                               ; preds = %10
  tail call void @BtlAnim_SetDuration(ptr noundef %0, float noundef 0x3FD6666660000000) #5, !dbg !2128
  %19 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 44, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !2130
  br label %50, !dbg !2131

20:                                               ; preds = %10
  %21 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2132
  %22 = icmp eq i32 %21, 0, !dbg !2134
  br i1 %22, label %24, label %23, !dbg !2135

23:                                               ; preds = %20
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 26) #5, !dbg !2136
  br label %24, !dbg !2138

24:                                               ; preds = %23, %20
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !2139
  %25 = tail call float @BtlAct_GetFramesToGround(ptr noundef %0) #5, !dbg !2140
  %26 = fcmp olt float %25, 1.000000e+00, !dbg !2142
  br i1 %26, label %27, label %43, !dbg !2143

27:                                               ; preds = %24
  %28 = tail call i32 @BtlChar_IsStage4Or27() #5, !dbg !2144
  %29 = icmp eq i32 %28, 0, !dbg !2147
  br i1 %29, label %36, label %30, !dbg !2148

30:                                               ; preds = %27
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 7) #5, !dbg !2149
  %32 = icmp eq i32 %31, 0, !dbg !2150
  br i1 %32, label %33, label %36, !dbg !2151

33:                                               ; preds = %30
  %34 = tail call float @BtlAct_GetGroundY(ptr noundef %0) #5, !dbg !2152
  %35 = fcmp olt float %34, -1.000000e+01, !dbg !2153
  br i1 %35, label %36, label %43, !dbg !2154

36:                                               ; preds = %33, %30, %27
  %37 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2155
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 208, !dbg !2158
  %39 = load i32, ptr %38, align 4, !dbg !2158
  %40 = and i32 %39, 64, !dbg !2159
  %41 = icmp eq i32 %40, 0, !dbg !2160
  br i1 %41, label %42, label %43, !dbg !2161

42:                                               ; preds = %36
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 45, float noundef 0.000000e+00) #5, !dbg !2162
  tail call void @BtlAct_PlayLandFx(ptr noundef %0, i32 noundef 1) #6, !dbg !2164
  br label %43, !dbg !2165

43:                                               ; preds = %33, %42, %36, %24
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 0, i32 noundef 5, i32 noundef 3, float noundef %14, float noundef 0x3FDDA12F20000000) #5, !dbg !2166
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %15, float noundef %16) #5, !dbg !2167
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #5, !dbg !2168
  br label %50, !dbg !2169

44:                                               ; preds = %10
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2170
  %45 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2171
  %46 = icmp eq i32 %45, 0, !dbg !2173
  br i1 %46, label %49, label %47, !dbg !2174

47:                                               ; preds = %44
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2175
  store i32 1, ptr %48, align 4, !dbg !2177
  br label %49, !dbg !2178

49:                                               ; preds = %47, %44
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 0, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2179
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !2180
  br label %50, !dbg !2181

50:                                               ; preds = %10, %49, %43, %18
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #5, !dbg !2182
  %51 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %0) #5, !dbg !2183
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 40, !dbg !2185
  %53 = load i32, ptr %52, align 4, !dbg !2185
  %54 = icmp eq i32 %53, 0, !dbg !2186
  br i1 %54, label %56, label %55, !dbg !2187

55:                                               ; preds = %50
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 150) #5, !dbg !2188
  br label %56, !dbg !2190

56:                                               ; preds = %55, %50
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2191
  br label %78, !dbg !2192

57:                                               ; preds = %2
  %58 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2193
  switch i32 %58, label %75 [
    i32 31, label %59
    i32 44, label %59
    i32 45, label %65
  ], !dbg !2194

59:                                               ; preds = %57, %57
  %60 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 13, i32 noundef 1) #5, !dbg !2195
  %61 = icmp eq i32 %60, 0, !dbg !2196
  br i1 %61, label %75, label %62, !dbg !2197

62:                                               ; preds = %59
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2198
  %63 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 33) #5, !dbg !2199
  %64 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2200
    #dbg_value(i32 %64, !2093, !DIExpression(), !2201)
    #dbg_value(ptr %0, !2100, !DIExpression(), !2201)
  br label %73, !dbg !2202

65:                                               ; preds = %57
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2203
  %67 = load i32, ptr %66, align 4, !dbg !2203
  %68 = icmp eq i32 %67, 0, !dbg !2205
  br i1 %68, label %75, label %69, !dbg !2206

69:                                               ; preds = %65
  %70 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 1) #5, !dbg !2207
  %71 = icmp eq i32 %70, 0, !dbg !2210
  %72 = select i1 %71, i32 11, i32 13
  br label %73

73:                                               ; preds = %69, %62
  %74 = phi i32 [ %64, %62 ], [ %72, %69 ]
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %74) #5, !dbg !2211
  br label %75, !dbg !2212

75:                                               ; preds = %73, %65, %59, %57
  %76 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 6144) #5, !dbg !2212
  %77 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2213
    #dbg_value(i32 %77, !2101, !DIExpression(), !2214)
    #dbg_value(ptr %0, !2103, !DIExpression(), !2214)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %77) #5, !dbg !2215
  br label %78, !dbg !2216

78:                                               ; preds = %56, %8, %2, %75
  ret i32 undef, !dbg !2217
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_HopHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2218 {
    #dbg_value(ptr %0, !2220, !DIExpression(), !2236)
    #dbg_value(i32 %1, !2221, !DIExpression(), !2236)
  switch i32 %1, label %27 [
    i32 0, label %3
    i32 1, label %6
    i32 2, label %23
  ], !dbg !2237

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 396, float noundef 0x3FC3333320000000) #5, !dbg !2239
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2241
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 31) #5, !dbg !2242
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2243
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 156, !dbg !2244
  store float 0.000000e+00, ptr %5, align 4, !dbg !2245
  br label %27, !dbg !2246

6:                                                ; preds = %2
    #dbg_value(float 1.000000e+00, !2222, !DIExpression(), !2236)
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 17) #5, !dbg !2247
    #dbg_value(i32 %7, !2226, !DIExpression(), !2248)
    #dbg_value(ptr %0, !2230, !DIExpression(), !2248)
  %8 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef %7) #5, !dbg !2249
    #dbg_value(float %8, !2223, !DIExpression(), !2236)
  %9 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 16) #5, !dbg !2250
    #dbg_value(float %9, !2224, !DIExpression(), !2236)
  %10 = tail call float @BtlMoveParam_GetAccel(ptr noundef %0, i32 noundef 0) #5, !dbg !2251
    #dbg_value(float %10, !2225, !DIExpression(), !2236)
  %11 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2252
  %12 = fsub float 1.000000e+00, %11, !dbg !2253
    #dbg_value(float %12, !2222, !DIExpression(), !2236)
  %13 = tail call float @BtlInput_GetStickLength(ptr noundef %0) #5, !dbg !2254
  %14 = fmul float %13, %12, !dbg !2255
  %15 = fmul float %8, %14, !dbg !2256
    #dbg_value(float %15, !2223, !DIExpression(), !2236)
    #dbg_value(float poison, !2224, !DIExpression(), !2236)
  %16 = fmul float %10, 5.000000e-01, !dbg !2257
    #dbg_value(float %16, !2225, !DIExpression(), !2236)
  %17 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2258
  %18 = icmp eq i32 %17, 0, !dbg !2260
  br i1 %18, label %20, label %19, !dbg !2261

19:                                               ; preds = %6
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2262
  br label %20, !dbg !2264

20:                                               ; preds = %19, %6
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 0, i32 noundef 5, i32 noundef 2, float noundef %15, float noundef 0x3FDDA12F20000000) #5, !dbg !2265
  %21 = fneg float %12, !dbg !2266
  %22 = fmul float %9, %21, !dbg !2266
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %22, float noundef %16) #5, !dbg !2267
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 201) #5, !dbg !2268
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 2.000000e+01, float noundef 5.000000e+01) #5, !dbg !2269
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2270
  br label %27, !dbg !2271

23:                                               ; preds = %2
  %24 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 6144) #5, !dbg !2272
  %25 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef 458752) #5, !dbg !2273
  %26 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2274
    #dbg_value(i32 %26, !2231, !DIExpression(), !2275)
    #dbg_value(ptr %0, !2235, !DIExpression(), !2275)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %26) #5, !dbg !2276
  br label %27, !dbg !2277

27:                                               ; preds = %20, %3, %2, %23
  ret i32 undef, !dbg !2278
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_FastAscendHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2279 {
    #dbg_value(ptr %0, !2281, !DIExpression(), !2309)
    #dbg_value(i32 %1, !2282, !DIExpression(), !2309)
  switch i32 %1, label %58 [
    i32 0, label %3
    i32 1, label %11
    i32 2, label %35
  ], !dbg !2310

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 46, float noundef 0x3FC3333320000000) #5, !dbg !2312
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2314
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !2315
  %5 = load i32, ptr %4, align 4, !dbg !2315
  %6 = icmp sgt i32 %5, 0, !dbg !2317
  br i1 %6, label %7, label %58, !dbg !2318

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2319
  %9 = load i32, ptr %8, align 4, !dbg !2321
  %10 = or i32 %9, 1, !dbg !2322
  store i32 %10, ptr %8, align 4, !dbg !2323
  br label %58, !dbg !2324

11:                                               ; preds = %2
  %12 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 9) #5, !dbg !2325
    #dbg_value(float poison, !2283, !DIExpression(), !2309)
  %13 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2326
  switch i32 %13, label %34 [
    i32 46, label %14
    i32 47, label %26
    i32 48, label %28
  ], !dbg !2327

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2328
  %16 = load i32, ptr %15, align 4, !dbg !2330
  %17 = and i32 %16, 1, !dbg !2331
  %18 = icmp eq i32 %17, 0, !dbg !2332
  br i1 %18, label %20, label %19, !dbg !2333

19:                                               ; preds = %14
  tail call void @BtlAnim_SetDuration(ptr noundef nonnull %0, float noundef 5.000000e-01) #5, !dbg !2334
  br label %20, !dbg !2336

20:                                               ; preds = %19, %14
  %21 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 47, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !2337
  %22 = icmp eq i32 %21, 0, !dbg !2338
  br i1 %22, label %25, label %23, !dbg !2339

23:                                               ; preds = %20
  %24 = tail call i32 @BtlParam_GetDashSound(ptr noundef nonnull %0) #5, !dbg !2340
    #dbg_value(i32 %24, !2284, !DIExpression(), !2341)
    #dbg_value(ptr %0, !2291, !DIExpression(), !2341)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %24) #5, !dbg !2342
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #5, !dbg !2343
  br label %25, !dbg !2344

25:                                               ; preds = %23, %20
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2345
  br label %34, !dbg !2346

26:                                               ; preds = %11
  %27 = fneg float %12, !dbg !2347
    #dbg_value(float %27, !2283, !DIExpression(), !2309)
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !2348
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %27, float noundef 1.000000e+04) #5, !dbg !2349
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !2350
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #5, !dbg !2351
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #5, !dbg !2352
  br label %34, !dbg !2353

28:                                               ; preds = %11
  %29 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2354
  %30 = icmp eq i32 %29, 0, !dbg !2356
  br i1 %30, label %33, label %31, !dbg !2357

31:                                               ; preds = %28
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2358
  store i32 1, ptr %32, align 4, !dbg !2360
  br label %33, !dbg !2361

33:                                               ; preds = %31, %28
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2362
  br label %34, !dbg !2363

34:                                               ; preds = %11, %33, %26, %25
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2364
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2365
  br label %58, !dbg !2366

35:                                               ; preds = %2
  %36 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2367
  switch i32 %36, label %55 [
    i32 48, label %48
    i32 47, label %37
  ], !dbg !2368

37:                                               ; preds = %35
    #dbg_value(i32 0, !2292, !DIExpression(), !2369)
  %38 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 16, i32 noundef 1) #5, !dbg !2370
  %39 = icmp eq i32 %38, 0, !dbg !2372
    #dbg_value(i1 %39, !2292, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2369)
  %40 = tail call i32 @BtlMoveParam_GetKiCost(ptr noundef %0, i32 noundef 2) #5, !dbg !2373
    #dbg_value(i32 %40, !2297, !DIExpression(), !2374)
    #dbg_value(ptr %0, !2300, !DIExpression(), !2374)
  %41 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %40, i32 noundef 0) #5, !dbg !2375
  %42 = icmp eq i32 %41, 0, !dbg !2376
    #dbg_value(i1 poison, !2292, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2369)
  %43 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 21) #5, !dbg !2377
  %44 = icmp eq i32 %43, 0, !dbg !2379
  %45 = select i1 %44, i1 %42, i1 false, !dbg !2380
  %46 = select i1 %45, i1 %39, i1 false, !dbg !2381
    #dbg_value(i1 %46, !2292, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2369)
  br i1 %46, label %55, label %47, !dbg !2383

47:                                               ; preds = %37
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 48, float noundef 0x3FC3333320000000) #5, !dbg !2384
  br label %55, !dbg !2386

48:                                               ; preds = %35
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2387
  %50 = load i32, ptr %49, align 4, !dbg !2387
  %51 = icmp eq i32 %50, 0, !dbg !2388
  br i1 %51, label %55, label %52, !dbg !2389

52:                                               ; preds = %48
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2390
  %53 = tail call i32 @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2391
  %54 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2392
    #dbg_value(i32 %54, !2301, !DIExpression(), !2393)
    #dbg_value(ptr %0, !2305, !DIExpression(), !2393)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %54) #5, !dbg !2394
  br label %55, !dbg !2395

55:                                               ; preds = %37, %47, %48, %52, %35
  %56 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 5120) #5, !dbg !2396
  %57 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2397
    #dbg_value(i32 %57, !2306, !DIExpression(), !2398)
    #dbg_value(ptr %0, !2308, !DIExpression(), !2398)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %57) #5, !dbg !2399
  br label %58, !dbg !2400

58:                                               ; preds = %34, %7, %3, %2, %55
  ret i32 undef, !dbg !2401
}

; Function Attrs: noimplicitfloat
declare !dbg !2402 dso_local i32 @BtlParam_GetDashSound(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2403 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2404 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2405 dso_local i32 @BtlMoveParam_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_FastDescendHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2406 {
    #dbg_value(ptr %0, !2408, !DIExpression(), !2436)
    #dbg_value(i32 %1, !2409, !DIExpression(), !2436)
  switch i32 %1, label %74 [
    i32 0, label %3
    i32 1, label %11
    i32 2, label %34
  ], !dbg !2437

3:                                                ; preds = %2
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 49, float noundef 0x3FC3333320000000) #5, !dbg !2439
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2441
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4080, !dbg !2442
  %5 = load i32, ptr %4, align 4, !dbg !2442
  %6 = icmp sgt i32 %5, 0, !dbg !2444
  br i1 %6, label %7, label %74, !dbg !2445

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2446
  %9 = load i32, ptr %8, align 4, !dbg !2448
  %10 = or i32 %9, 1, !dbg !2449
  store i32 %10, ptr %8, align 4, !dbg !2450
  br label %74, !dbg !2451

11:                                               ; preds = %2
  %12 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 9) #5, !dbg !2452
    #dbg_value(float %12, !2410, !DIExpression(), !2436)
  %13 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2453
  switch i32 %13, label %33 [
    i32 49, label %14
    i32 50, label %26
    i32 51, label %27
  ], !dbg !2454

14:                                               ; preds = %11
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2455
  %16 = load i32, ptr %15, align 4, !dbg !2457
  %17 = and i32 %16, 1, !dbg !2458
  %18 = icmp eq i32 %17, 0, !dbg !2459
  br i1 %18, label %20, label %19, !dbg !2460

19:                                               ; preds = %14
  tail call void @BtlAnim_SetDuration(ptr noundef nonnull %0, float noundef 5.000000e-01) #5, !dbg !2461
  br label %20, !dbg !2463

20:                                               ; preds = %19, %14
  %21 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef nonnull %0, i32 noundef 50, float noundef 0x3FC3333320000000, i32 noundef 0) #5, !dbg !2464
  %22 = icmp eq i32 %21, 0, !dbg !2465
  br i1 %22, label %25, label %23, !dbg !2466

23:                                               ; preds = %20
  %24 = tail call i32 @BtlParam_GetDashSound(ptr noundef nonnull %0) #5, !dbg !2467
    #dbg_value(i32 %24, !2411, !DIExpression(), !2468)
    #dbg_value(ptr %0, !2418, !DIExpression(), !2468)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %24) #5, !dbg !2469
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #5, !dbg !2470
  br label %25, !dbg !2471

25:                                               ; preds = %23, %20
  tail call void @BtlMove_MoveVertical(ptr noundef nonnull %0, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2472
  br label %33, !dbg !2473

26:                                               ; preds = %11
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !2474
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef %12, float noundef 1.000000e+04) #5, !dbg !2475
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !2476
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #5, !dbg !2477
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #5, !dbg !2478
  br label %33, !dbg !2479

27:                                               ; preds = %11
  %28 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2480
  %29 = icmp eq i32 %28, 0, !dbg !2482
  br i1 %29, label %32, label %30, !dbg !2483

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2484
  store i32 1, ptr %31, align 4, !dbg !2486
  br label %32, !dbg !2487

32:                                               ; preds = %30, %27
  tail call void @BtlMove_MoveVertical(ptr noundef %0, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2488
  br label %33, !dbg !2489

33:                                               ; preds = %11, %32, %26, %25
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef 6, i32 noundef 5, i32 noundef 3, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2490
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2491
  br label %74, !dbg !2492

34:                                               ; preds = %2
  %35 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2493
  switch i32 %35, label %71 [
    i32 51, label %64
    i32 50, label %36
  ], !dbg !2494

36:                                               ; preds = %34
    #dbg_value(i32 0, !2419, !DIExpression(), !2495)
  %37 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 18, i32 noundef 1) #5, !dbg !2496
  %38 = icmp ne i32 %37, 0, !dbg !2498
    #dbg_value(i1 %38, !2419, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2495)
  %39 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2499
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 208, !dbg !2501
  %41 = load i32, ptr %40, align 4, !dbg !2501
  %42 = and i32 %41, 1073741824, !dbg !2502
  %43 = icmp eq i32 %42, 0, !dbg !2503
  br i1 %43, label %50, label %44, !dbg !2504

44:                                               ; preds = %36
  %45 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2505
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 208, !dbg !2506
  %47 = load i32, ptr %46, align 4, !dbg !2506
  %48 = and i32 %47, 16777216, !dbg !2507
  %49 = icmp eq i32 %48, 0, !dbg !2508
  br i1 %49, label %54, label %50, !dbg !2509

50:                                               ; preds = %44, %36
  %51 = tail call float @BtlAct_GetFramesToGround(ptr noundef %0) #5, !dbg !2510
  %52 = fcmp olt float %51, 0x4021FFFFE0000000, !dbg !2513
  br i1 %52, label %53, label %54, !dbg !2514

53:                                               ; preds = %50
    #dbg_value(i32 1, !2419, !DIExpression(), !2495)
  br label %54, !dbg !2515

54:                                               ; preds = %50, %53, %44
  %55 = phi i1 [ true, %53 ], [ %38, %50 ], [ %38, %44 ]
    #dbg_value(i1 %55, !2419, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2495)
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #5, !dbg !2517
  %57 = icmp ne i32 %56, 0, !dbg !2519
    #dbg_value(i1 poison, !2419, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2495)
  %58 = tail call i32 @BtlMoveParam_GetKiCost(ptr noundef %0, i32 noundef 2) #5, !dbg !2520
    #dbg_value(i32 %58, !2424, !DIExpression(), !2521)
    #dbg_value(ptr %0, !2427, !DIExpression(), !2521)
  %59 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %58, i32 noundef 0) #5, !dbg !2522
  %60 = icmp ne i32 %59, 0, !dbg !2523
  %61 = select i1 %60, i1 true, i1 %57, !dbg !2524
  %62 = select i1 %61, i1 true, i1 %55, !dbg !2524
    #dbg_value(i1 %62, !2419, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2495)
  br i1 %62, label %63, label %71, !dbg !2525

63:                                               ; preds = %54
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 51, float noundef 0x3FC3333320000000) #5, !dbg !2527
  br label %71, !dbg !2529

64:                                               ; preds = %34
  %65 = getelementptr inbounds nuw i8, ptr %0, i64 980, !dbg !2530
  %66 = load i32, ptr %65, align 4, !dbg !2530
  %67 = icmp eq i32 %66, 0, !dbg !2531
  br i1 %67, label %71, label %68, !dbg !2532

68:                                               ; preds = %64
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 11) #5, !dbg !2533
  %69 = tail call i32 @BtlDecide_Main(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !2534
  %70 = tail call i32 @BtlAct_GetQueued(ptr noundef nonnull %0) #5, !dbg !2535
    #dbg_value(i32 %70, !2428, !DIExpression(), !2536)
    #dbg_value(ptr %0, !2432, !DIExpression(), !2536)
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef %70) #5, !dbg !2537
  br label %71, !dbg !2538

71:                                               ; preds = %54, %63, %64, %68, %34
  %72 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 3072) #5, !dbg !2539
  %73 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2540
    #dbg_value(i32 %73, !2433, !DIExpression(), !2541)
    #dbg_value(ptr %0, !2435, !DIExpression(), !2541)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %73) #5, !dbg !2542
  br label %74, !dbg !2543

74:                                               ; preds = %33, %7, %3, %2, %71
  ret i32 undef, !dbg !2544
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAct_HomingDashHandler(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2545 {
    #dbg_value(ptr %0, !2547, !DIExpression(), !2604)
    #dbg_value(i32 %1, !2548, !DIExpression(), !2604)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 976, !dbg !2605
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 984, !dbg !2606
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2607
    #dbg_value(ptr addrspace(271) %5, !2549, !DIExpression(), !2604)
  switch i32 %1, label %173 [
    i32 0, label %6
    i32 1, label %30
    i32 2, label %87
  ], !dbg !2608

6:                                                ; preds = %2
    #dbg_value(i32 -1, !2552, !DIExpression(), !2604)
  %7 = tail call i32 @BtlAct_GetPrev(ptr noundef %0) #5, !dbg !2610
    #dbg_value(i32 %7, !2550, !DIExpression(), !2604)
  %8 = tail call i32 @BtlAct_IsAttackId(i32 noundef %7) #5, !dbg !2612
  %9 = icmp eq i32 %8, 0, !dbg !2614
  br i1 %9, label %14, label %10, !dbg !2615

10:                                               ; preds = %6
    #dbg_value(i32 25, !2551, !DIExpression(), !2604)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !2616
  %12 = load i32, ptr %11, align 4, !dbg !2618
  %13 = add nsw i32 %12, 1, !dbg !2619
  store i32 %13, ptr %11, align 4, !dbg !2620
  br label %20, !dbg !2621

14:                                               ; preds = %6
  switch i32 %7, label %22 [
    i32 71, label %15
    i32 72, label %15
    i32 73, label %15
    i32 74, label %15
    i32 75, label %15
    i32 76, label %15
    i32 77, label %15
    i32 78, label %15
    i32 79, label %15
    i32 80, label %15
    i32 81, label %15
    i32 82, label %15
    i32 107, label %25
    i32 108, label %25
    i32 109, label %25
    i32 110, label %25
    i32 111, label %25
    i32 90, label %25
    i32 91, label %25
    i32 92, label %25
    i32 93, label %25
    i32 83, label %25
    i32 84, label %25
    i32 85, label %25
    i32 86, label %25
    i32 87, label %25
    i32 26, label %20
    i32 40, label %20
    i32 42, label %20
    i32 215, label %20
    i32 23, label %19
    i32 24, label %19
  ], !dbg !2622

15:                                               ; preds = %14, %14, %14, %14, %14, %14, %14, %14, %14, %14, %14, %14
    #dbg_value(i32 28, !2552, !DIExpression(), !2604)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !2624
  %17 = load i32, ptr %16, align 4, !dbg !2626
  %18 = add nsw i32 %17, 1, !dbg !2627
  store i32 %18, ptr %16, align 4, !dbg !2628
    #dbg_value(i32 25, !2551, !DIExpression(), !2604)
  br label %22, !dbg !2629

19:                                               ; preds = %14, %14
    #dbg_value(i32 45, !2551, !DIExpression(), !2604)
  br label %20, !dbg !2631

20:                                               ; preds = %10, %19, %14, %14, %14, %14
  %21 = phi i32 [ 25, %14 ], [ 25, %14 ], [ 25, %14 ], [ 25, %14 ], [ 45, %19 ], [ 25, %10 ]
    #dbg_value(i32 %21, !2551, !DIExpression(), !2604)
    #dbg_value(i32 -1, !2552, !DIExpression(), !2604)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %21, float noundef 0x3FC3333320000000) #5, !dbg !2632
  br label %29, !dbg !2633

22:                                               ; preds = %14, %15
  %23 = phi i32 [ 25, %15 ], [ 24, %14 ]
  %24 = phi i32 [ 28, %15 ], [ 36, %14 ]
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %23, float noundef 0x3FC3333320000000) #5, !dbg !2632
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %24) #5, !dbg !2634
  br label %29, !dbg !2636

25:                                               ; preds = %14, %14, %14, %14, %14, %14, %14, %14, %14, %14, %14, %14, %14, %14
    #dbg_value(i32 28, !2552, !DIExpression(), !2604)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3432, !dbg !2624
  %27 = load i32, ptr %26, align 4, !dbg !2626
  %28 = add nsw i32 %27, 1, !dbg !2637
  store i32 %28, ptr %26, align 4, !dbg !2638
    #dbg_value(i32 25, !2551, !DIExpression(), !2604)
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef 25, float noundef 0x3FC3333320000000) #5, !dbg !2632
  br label %29, !dbg !2629

29:                                               ; preds = %25, %20, %22
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #5, !dbg !2639
  br label %173, !dbg !2640

30:                                               ; preds = %2
    #dbg_value(float 0.000000e+00, !2557, !DIExpression(), !2604)
    #dbg_value(i32 1, !2553, !DIExpression(), !2604)
    #dbg_value(i32 1, !2554, !DIExpression(), !2604)
    #dbg_value(i32 0, !2555, !DIExpression(), !2604)
  %31 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2641
  switch i32 %31, label %56 [
    i32 24, label %32
    i32 45, label %32
    i32 25, label %38
    i32 21, label %47
    i32 26, label %47
  ], !dbg !2642

32:                                               ; preds = %30, %30
  %33 = tail call i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef 25, float noundef 0x3FC9999980000000, i32 noundef 0) #5, !dbg !2643
  %34 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2644
    #dbg_value(float %34, !2557, !DIExpression(), !2604)
    #dbg_value(i32 0, !2553, !DIExpression(), !2604)
  %35 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2645
  %36 = fcmp ogt float %35, 5.000000e-01, !dbg !2647
  br i1 %36, label %37, label %72, !dbg !2648

37:                                               ; preds = %32
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 71) #5, !dbg !2649
  br label %72, !dbg !2651

38:                                               ; preds = %30
  tail call void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef 0) #5, !dbg !2652
  %39 = tail call i32 @BtlAnim_IsNew(ptr noundef %0) #5, !dbg !2653
  %40 = icmp eq i32 %39, 0, !dbg !2654
  br i1 %40, label %46, label %41, !dbg !2655

41:                                               ; preds = %38
    #dbg_value(i32 1, !2555, !DIExpression(), !2604)
  %42 = tail call i32 @BtlParam_GetDashSound(ptr noundef %0) #5, !dbg !2656
    #dbg_value(i32 %42, !2566, !DIExpression(), !2657)
    #dbg_value(ptr %0, !2573, !DIExpression(), !2657)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %42) #5, !dbg !2658
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 209) #5, !dbg !2659
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 0x3FE9999980000000, float noundef 0x3FD3333320000000) #5, !dbg !2660
  %43 = tail call float @BtlAct_GetHeight(ptr noundef %0) #5, !dbg !2661
  %44 = fcmp olt float %43, 2.000000e+01, !dbg !2663
  br i1 %44, label %45, label %46, !dbg !2664

45:                                               ; preds = %41
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 53) #5, !dbg !2665
  br label %46, !dbg !2667

46:                                               ; preds = %41, %45, %38
    #dbg_value(i32 poison, !2555, !DIExpression(), !2604)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 71) #5, !dbg !2668
    #dbg_value(float 1.000000e+00, !2557, !DIExpression(), !2604)
    #dbg_value(i32 1, !2553, !DIExpression(), !2604)
  tail call void @BtlChar_SetVibration(ptr noundef %0, float noundef 0x3FE6666660000000, float noundef 0x3FB9999980000000) #5, !dbg !2669
  br label %56, !dbg !2670

47:                                               ; preds = %30, %30
  %48 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef 0) #5, !dbg !2671
  %49 = icmp eq i32 %48, 0, !dbg !2673
  br i1 %49, label %53, label %50, !dbg !2674

50:                                               ; preds = %47
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef 11) #5, !dbg !2675
  %51 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2677
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 152, !dbg !2678
  store float 0.000000e+00, ptr %52, align 4, !dbg !2679
  br label %53, !dbg !2680

53:                                               ; preds = %50, %47
    #dbg_value(i32 0, !2553, !DIExpression(), !2604)
    #dbg_value(i32 0, !2554, !DIExpression(), !2604)
  %54 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2681
  %55 = fsub float 1.000000e+00, %54, !dbg !2682
    #dbg_value(float %55, !2557, !DIExpression(), !2604)
  br label %72, !dbg !2683

56:                                               ; preds = %46, %30
  %57 = phi float [ 0.000000e+00, %30 ], [ 1.000000e+00, %46 ], !dbg !2684
  %58 = phi i1 [ true, %30 ], [ %40, %46 ], !dbg !2684
    #dbg_value(i32 poison, !2553, !DIExpression(), !2604)
    #dbg_value(i32 poison, !2554, !DIExpression(), !2604)
    #dbg_value(i32 poison, !2555, !DIExpression(), !2604)
    #dbg_value(float %57, !2557, !DIExpression(), !2604)
  %59 = tail call float @BtlMoveParam_GetSpeed(ptr noundef %0, i32 noundef 6) #5, !dbg !2685
    #dbg_value(float %59, !2558, !DIExpression(), !2604)
  %60 = tail call float @BtlMoveParam_GetTurnAccel(ptr noundef %0, i32 noundef 0) #5, !dbg !2686
    #dbg_value(float %60, !2559, !DIExpression(), !2604)
  %61 = tail call float @BtlMoveParam_GetTurnAccel(ptr noundef %0, i32 noundef 1) #5, !dbg !2687
    #dbg_value(float %61, !2560, !DIExpression(), !2604)
  %62 = tail call float @BtlMoveParam_GetTurnMax(ptr noundef %0, i32 noundef 0) #5, !dbg !2688
    #dbg_value(float %62, !2561, !DIExpression(), !2604)
  %63 = tail call float @BtlMoveParam_GetTurnMax(ptr noundef %0, i32 noundef 1) #5, !dbg !2689
    #dbg_value(float %63, !2562, !DIExpression(), !2604)
    #dbg_value(float 0x3FE41B2F40000000, !2563, !DIExpression(), !2604)
  %64 = select i1 %58, float 0x3FE41B2F40000000, float 0x400921FB40000000, !dbg !2690
  %65 = select i1 %58, float %61, float 0x400921FB40000000, !dbg !2690
  %66 = select i1 %58, float %60, float 0x400921FB40000000, !dbg !2690
    #dbg_value(float %66, !2559, !DIExpression(), !2604)
    #dbg_value(float %65, !2560, !DIExpression(), !2604)
    #dbg_value(float %64, !2563, !DIExpression(), !2604)
    #dbg_value(float 1.000000e+00, !2574, !DIExpression(), !2692)
  %67 = tail call float @BtlOpp_GetGapXZ(ptr noundef %0) #5, !dbg !2693
  %68 = fmul float %67, 0x3F847AE140000000, !dbg !2694
    #dbg_value(float %68, !2578, !DIExpression(), !2692)
  %69 = tail call float @BtlUtil_MinF(float noundef %68, float noundef 1.000000e+00) #5, !dbg !2695
    #dbg_value(float %69, !2564, !DIExpression(), !2604)
  %70 = fmul float %62, %69, !dbg !2696
  %71 = fmul float %63, %69, !dbg !2697
  tail call void @BtlMove_SteerAtOpponent(ptr noundef %0, float noundef %59, float noundef %66, float noundef %65, float noundef %70, float noundef %71, float noundef 0x400921FB40000000) #5, !dbg !2698
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef %64, float noundef 5.000000e-01) #5, !dbg !2699
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #5, !dbg !2700
  tail call void @BtlMove_Advance(ptr noundef %0, float noundef %59, float noundef 1.000000e+04) #5, !dbg !2701
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !2702
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 9) #5, !dbg !2703
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 80) #5, !dbg !2704
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 81) #5, !dbg !2705
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 4) #5, !dbg !2706
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 9) #5, !dbg !2707
  br label %81, !dbg !2708

72:                                               ; preds = %37, %32, %53
  %73 = phi float [ %55, %53 ], [ %34, %32 ], [ %34, %37 ]
  %74 = phi i32 [ 6, %53 ], [ 2, %32 ], [ 2, %37 ]
    #dbg_value(i32 poison, !2553, !DIExpression(), !2604)
    #dbg_value(i32 poison, !2554, !DIExpression(), !2604)
    #dbg_value(i32 poison, !2555, !DIExpression(), !2604)
    #dbg_value(float %73, !2557, !DIExpression(), !2604)
    #dbg_value(i32 %74, !2556, !DIExpression(), !2604)
  %75 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !2709
  %76 = icmp eq i32 %75, 0, !dbg !2712
  br i1 %76, label %80, label %77, !dbg !2713

77:                                               ; preds = %72
  %78 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2714
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 152, !dbg !2716
  store float 0.000000e+00, ptr %79, align 4, !dbg !2717
  br label %80, !dbg !2718

80:                                               ; preds = %77, %72
  tail call void @BtlMove_Step(ptr noundef %0, i32 noundef %74, i32 noundef 6, i32 noundef 7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #5, !dbg !2719
  tail call void @BtlMove_ApplyGravity(ptr noundef %0) #5, !dbg !2720
  br label %81

81:                                               ; preds = %80, %56
  %82 = phi float [ %73, %80 ], [ %57, %56 ]
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 137) #5, !dbg !2721
  %83 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2722
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 144, !dbg !2723
  %85 = load float, ptr %84, align 4, !dbg !2723
  %86 = fmul float %82, %85, !dbg !2724
    #dbg_value(float %86, !2579, !DIExpression(), !2725)
    #dbg_value(ptr %0, !2581, !DIExpression(), !2725)
  tail call void @BtlMove_SetLeanX(ptr noundef %0, float noundef %86) #5, !dbg !2726
  tail call void @BtlMove_RequestOrbit(ptr noundef %0, float noundef 5.000000e+01, float noundef 1.000000e+02) #5, !dbg !2727
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 58) #5, !dbg !2728
  br label %173, !dbg !2729

87:                                               ; preds = %2
  %88 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2730
  switch i32 %88, label %164 [
    i32 21, label %145
    i32 26, label %139
    i32 25, label %89
  ], !dbg !2731

89:                                               ; preds = %87
    #dbg_value(i32 0, !2582, !DIExpression(), !2732)
  %90 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !2733
  %91 = icmp eq i32 %90, 0, !dbg !2735
  br i1 %91, label %96, label %92, !dbg !2736

92:                                               ; preds = %89
  %93 = tail call i32 @BtlOpp_GetSeenAction(ptr noundef %0) #5, !dbg !2737
  %94 = icmp ne i32 %93, 213, !dbg !2740
  %95 = zext i1 %94 to i32, !dbg !2741
  br label %96, !dbg !2741

96:                                               ; preds = %92, %89
  %97 = phi i32 [ 0, %89 ], [ %95, %92 ], !dbg !2732
    #dbg_value(i32 %97, !2582, !DIExpression(), !2732)
  %98 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2742
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 64, !dbg !2744
  %100 = tail call float @Vec3_Length(ptr noundef nonnull %99) #5, !dbg !2745
  %101 = fcmp olt float %100, 0x3FEDA12F20000000, !dbg !2746
  br i1 %101, label %102, label %107, !dbg !2747

102:                                              ; preds = %96
  %103 = load i32, ptr addrspace(271) %5, align 4, !dbg !2748
  %104 = add nsw i32 %103, 1, !dbg !2751
  %105 = icmp sgt i32 %103, 14, !dbg !2752
  %106 = select i1 %105, i32 1, i32 %97, !dbg !2753
  br label %107, !dbg !2753

107:                                              ; preds = %96, %102
  %108 = phi i32 [ %104, %102 ], [ 0, %96 ], !dbg !2754
  %109 = phi i32 [ %106, %102 ], [ %97, %96 ], !dbg !2732
  store i32 %108, ptr addrspace(271) %5, align 4, !dbg !2754
    #dbg_value(i32 %109, !2582, !DIExpression(), !2732)
  %110 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #5, !dbg !2755
  %111 = icmp ne i32 %110, 0, !dbg !2757
    #dbg_value(i32 poison, !2582, !DIExpression(), !2732)
  %112 = tail call i32 @BtlMoveParam_GetKiCost(ptr noundef %0, i32 noundef 0) #5, !dbg !2758
    #dbg_value(i32 %112, !2587, !DIExpression(), !2759)
    #dbg_value(ptr %0, !2590, !DIExpression(), !2759)
  %113 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef %112, i32 noundef 0) #5, !dbg !2760
  %114 = icmp eq i32 %113, 0, !dbg !2761
  %115 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 22, i32 noundef 1) #5, !dbg !2762
  %116 = icmp eq i32 %115, 0, !dbg !2764
  br i1 %116, label %118, label %117, !dbg !2765

117:                                              ; preds = %107
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 21, float noundef 0.000000e+00) #5, !dbg !2766
  br label %118, !dbg !2768

118:                                              ; preds = %117, %107
  %119 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 21, i32 noundef 1) #5, !dbg !2769
  %120 = icmp eq i32 %119, 0, !dbg !2771
  br i1 %120, label %124, label %121, !dbg !2772

121:                                              ; preds = %118
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 21, float noundef 0.000000e+00) #5, !dbg !2773
  %122 = load i32, ptr %3, align 4, !dbg !2775
  %123 = or i32 %122, 1, !dbg !2776
  store i32 %123, ptr %3, align 4, !dbg !2777
  br label %124, !dbg !2778

124:                                              ; preds = %121, %118
  %125 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 134217728) #5, !dbg !2779
  %126 = icmp eq i32 %125, 0, !dbg !2780
  br i1 %126, label %129, label %127, !dbg !2781

127:                                              ; preds = %124
  %128 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2782
    #dbg_value(i32 %128, !2591, !DIExpression(), !2783)
    #dbg_value(ptr %0, !2595, !DIExpression(), !2783)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %128) #5, !dbg !2784
  br label %129, !dbg !2785

129:                                              ; preds = %127, %124
  %130 = icmp eq i32 %109, 0, !dbg !2786
  %131 = select i1 %114, i1 %111, i1 false, !dbg !2786
  %132 = select i1 %131, i1 %130, i1 false, !dbg !2786
  br i1 %132, label %164, label %133, !dbg !2788

133:                                              ; preds = %129
  tail call void @BtlAnim_Request(ptr noundef %0, i32 noundef 26, float noundef 0.000000e+00) #5, !dbg !2789
  %134 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2791
  %135 = addrspacecast ptr %134 to ptr addrspace(271), !dbg !2792
    #dbg_value(ptr addrspace(271) %135, !2565, !DIExpression(), !2604)
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 152, !dbg !2793
  %137 = load float, ptr addrspace(271) %136, align 4, !dbg !2794
  %138 = fmul float %137, 5.000000e-01, !dbg !2795
  store float %138, ptr addrspace(271) %136, align 4, !dbg !2796
  br label %164, !dbg !2797

139:                                              ; preds = %87
  %140 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #5, !dbg !2798
  %141 = icmp eq i32 %140, 0, !dbg !2800
  br i1 %141, label %164, label %142, !dbg !2801

142:                                              ; preds = %139
  %143 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #5, !dbg !2802
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 152, !dbg !2804
  store float 0.000000e+00, ptr %144, align 4, !dbg !2805
  br label %164, !dbg !2806

145:                                              ; preds = %87
  %146 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 24, i32 noundef 1) #5, !dbg !2807
  %147 = icmp eq i32 %146, 0, !dbg !2809
  br i1 %147, label %151, label %148, !dbg !2810

148:                                              ; preds = %145
  %149 = load i32, ptr %3, align 4, !dbg !2811
  %150 = or i32 %149, 1, !dbg !2813
  store i32 %150, ptr %3, align 4, !dbg !2814
  br label %151, !dbg !2815

151:                                              ; preds = %148, %145
  %152 = tail call float @BtlAnim_GetProgress(ptr noundef %0) #5, !dbg !2816
  %153 = fcmp ogt float %152, 5.000000e-01, !dbg !2818
  br i1 %153, label %154, label %159, !dbg !2819

154:                                              ; preds = %151
  %155 = load i32, ptr %3, align 4, !dbg !2820
  %156 = and i32 %155, 1, !dbg !2823
  %157 = icmp eq i32 %156, 0, !dbg !2824
  br i1 %157, label %159, label %158, !dbg !2825

158:                                              ; preds = %154
  tail call void @BtlAct_Request(ptr noundef nonnull %0, i32 noundef 26) #5, !dbg !2826
  br label %159, !dbg !2828

159:                                              ; preds = %154, %158, %151
  %160 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 134217728) #5, !dbg !2829
  %161 = icmp eq i32 %160, 0, !dbg !2830
  br i1 %161, label %164, label %162, !dbg !2831

162:                                              ; preds = %159
  %163 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2832
    #dbg_value(i32 %163, !2596, !DIExpression(), !2833)
    #dbg_value(ptr %0, !2600, !DIExpression(), !2833)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %163) #5, !dbg !2834
  br label %164, !dbg !2835

164:                                              ; preds = %129, %133, %159, %162, %139, %142, %87
  %165 = tail call i32 @BtlDecide_Main(ptr noundef %0, i32 noundef 6144) #5, !dbg !2836
  %166 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #5, !dbg !2837
  switch i32 %166, label %171 [
    i32 25, label %168
    i32 26, label %167
  ], !dbg !2838

167:                                              ; preds = %164
  br label %168, !dbg !2839

168:                                              ; preds = %164, %167
  %169 = phi i32 [ 3, %167 ], [ 8192, %164 ]
  %170 = tail call i32 @BtlDecide_Attack(ptr noundef %0, i32 noundef %169) #5, !dbg !2841
  br label %171, !dbg !2842

171:                                              ; preds = %168, %164
  %172 = tail call i32 @BtlAct_GetQueued(ptr noundef %0) #5, !dbg !2842
    #dbg_value(i32 %172, !2601, !DIExpression(), !2843)
    #dbg_value(ptr %0, !2603, !DIExpression(), !2843)
  tail call void @BtlAct_Request(ptr noundef %0, i32 noundef %172) #5, !dbg !2844
  br label %173, !dbg !2845

173:                                              ; preds = %81, %29, %2, %171
  ret i32 undef, !dbg !2846
}

; Function Attrs: noimplicitfloat
declare !dbg !2847 dso_local i32 @BtlAct_IsAttackId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2850 dso_local float @BtlMoveParam_GetTurnAccel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2851 dso_local float @BtlMoveParam_GetTurnMax(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2852 dso_local float @BtlOpp_GetGapXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2853 dso_local void @BtlMove_SteerAtOpponent(ptr noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2856 dso_local i32 @BtlOpp_GetSeenAction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2857 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!21, !22, !23, !24, !25, !26, !27}
!llvm.ident = !{!28}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_act_d.c", directory: "/src")
!2 = !{!3, !18}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActDMember", file: !5, line: 69, baseType: !6)
!5 = !DIFile(filename: "include/battle/btl_act_d.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActDMember", file: !5, line: 66, size: 1312, elements: !7)
!7 = !{!8, !15}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 67, baseType: !9, size: 1280)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1280, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !{!14}
!14 = !DISubrange(count: 160)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !6, file: !5, line: 68, baseType: !16, size: 32, offset: 1280)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !17)
!17 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !20)
!20 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!21 = !{i32 7, !"Dwarf Version", i32 4}
!22 = !{i32 2, !"Debug Info Version", i32 3}
!23 = !{i32 1, !"wchar_size", i32 2}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"uwtable", i32 2}
!26 = !{i32 1, !"MaxTLSAlign", i32 65536}
!27 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!28 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!29 = distinct !DISubprogram(name: "BtlAct_KiBlastB2", scope: !30, file: !30, line: 134, type: !31, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !124, keyInstructions: true)
!30 = !DIFile(filename: "src/battle/btl_act_d.c", directory: "/src")
!31 = !DISubroutineType(types: !32)
!32 = !{!16, !33, !16}
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActDChr", file: !5, line: 99, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActDChr", file: !5, line: 72, size: 45056, elements: !36)
!36 = !{!37, !38, !39, !40, !41, !45, !49, !53, !54, !55, !56, !60, !61, !65, !92, !96, !97, !101, !110, !111, !112, !113, !114, !115, !119, !120}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !35, file: !5, line: 73, baseType: !16, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !35, file: !5, line: 74, baseType: !16, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !35, file: !5, line: 75, baseType: !16, size: 32, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !35, file: !5, line: 76, baseType: !16, size: 32, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !35, file: !5, line: 77, baseType: !42, size: 7680, offset: 128)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 7680, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 960)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !35, file: !5, line: 78, baseType: !46, size: 640, offset: 7808)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 640, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 20)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "unk420", scope: !35, file: !5, line: 79, baseType: !50, size: 10560, offset: 8448)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 10560, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 1320)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !35, file: !5, line: 80, baseType: !16, size: 32, offset: 19008)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "request", scope: !35, file: !5, line: 81, baseType: !16, size: 32, offset: 19040)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !35, file: !5, line: 82, baseType: !16, size: 32, offset: 19072)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "queue", scope: !35, file: !5, line: 83, baseType: !57, size: 128, offset: 19104)
!57 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !58)
!58 = !{!59}
!59 = !DISubrange(count: 4)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "actionFrame", scope: !35, file: !5, line: 84, baseType: !16, size: 32, offset: 19232)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !35, file: !5, line: 85, baseType: !62, size: 7296, offset: 19264)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 7296, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 912)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !35, file: !5, line: 86, baseType: !66, size: 288, offset: 26560)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActDAttack", file: !5, line: 50, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActDAttack", file: !5, line: 36, size: 288, elements: !68)
!68 = !{!69, !70, !73, !74, !77, !78, !79, !83, !87, !88, !89, !90, !91}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !67, file: !5, line: 37, baseType: !16, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "motion", scope: !67, file: !5, line: 38, baseType: !71, size: 16, offset: 32)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !72)
!72 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "motion2", scope: !67, file: !5, line: 39, baseType: !71, size: 16, offset: 48)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "parts", scope: !67, file: !5, line: 40, baseType: !75, size: 8, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !11, line: 13, baseType: !76)
!76 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !67, file: !5, line: 41, baseType: !75, size: 8, offset: 72)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "cut", scope: !67, file: !5, line: 42, baseType: !75, size: 8, offset: 80)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "follow", scope: !67, file: !5, line: 43, baseType: !80, size: 16, offset: 88)
!80 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 16, elements: !81)
!81 = !{!82}
!82 = !DISubrange(count: 2)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "padD", scope: !67, file: !5, line: 44, baseType: !84, size: 24, offset: 104)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 24, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 3)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !67, file: !5, line: 45, baseType: !19, size: 32, offset: 128)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !67, file: !5, line: 46, baseType: !19, size: 32, offset: 160)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !67, file: !5, line: 47, baseType: !19, size: 32, offset: 192)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !67, file: !5, line: 48, baseType: !19, size: 32, offset: 224)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !67, file: !5, line: 49, baseType: !16, size: 32, offset: 256)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unkD1C", scope: !35, file: !5, line: 87, baseType: !93, size: 608, offset: 26848)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 608, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 76)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unkD68", scope: !35, file: !5, line: 88, baseType: !16, size: 32, offset: 27456)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "unkD6C", scope: !35, file: !5, line: 89, baseType: !98, size: 800, offset: 27488)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 800, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 100)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "aimDir", scope: !35, file: !5, line: 90, baseType: !102, size: 128, offset: 28288)
!102 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !103, line: 13, baseType: !104)
!103 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !103, line: 8, size: 128, elements: !105)
!105 = !{!106, !107, !108, !109}
!106 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !104, file: !103, line: 9, baseType: !20, size: 32)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !104, file: !103, line: 10, baseType: !20, size: 32, offset: 32)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !104, file: !103, line: 11, baseType: !20, size: 32, offset: 64)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !104, file: !103, line: 12, baseType: !20, size: 32, offset: 96)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE0", scope: !35, file: !5, line: 91, baseType: !16, size: 32, offset: 28416)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE4", scope: !35, file: !5, line: 92, baseType: !16, size: 32, offset: 28448)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE8", scope: !35, file: !5, line: 93, baseType: !16, size: 32, offset: 28480)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unkDEC", scope: !35, file: !5, line: 94, baseType: !19, size: 32, offset: 28512)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF0", scope: !35, file: !5, line: 95, baseType: !16, size: 32, offset: 28544)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF4", scope: !35, file: !5, line: 96, baseType: !116, size: 4064, offset: 28576)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 4064, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 508)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF0", scope: !35, file: !5, line: 97, baseType: !16, size: 32, offset: 32640)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF4", scope: !35, file: !5, line: 98, baseType: !121, size: 12384, offset: 32672)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 12384, elements: !122)
!122 = !{!123}
!123 = !DISubrange(count: 1548)
!124 = !{!125, !126, !127, !128, !129, !133, !134}
!125 = !DILocalVariable(name: "chr", arg: 1, scope: !29, file: !30, line: 134, type: !33)
!126 = !DILocalVariable(name: "phase", arg: 2, scope: !29, file: !30, line: 134, type: !16)
!127 = !DILocalVariable(name: "pos", scope: !29, file: !30, line: 135, type: !102)
!128 = !DILocalVariable(name: "r", scope: !29, file: !30, line: 136, type: !19)
!129 = !DILocalVariable(name: "__r2l1", scope: !130, file: !30, line: 140, type: !16)
!130 = distinct !DILexicalBlock(scope: !131, file: !30, line: 140, column: 10)
!131 = distinct !DILexicalBlock(scope: !132, file: !30, line: 138, column: 21)
!132 = distinct !DILexicalBlock(scope: !29, file: !30, line: 138, column: 9)
!133 = !DILocalVariable(name: "__r2l2", scope: !130, file: !30, line: 140, type: !33)
!134 = !DILocalVariable(name: "__r2l3", scope: !135, file: !30, line: 144, type: !136)
!135 = distinct !DILexicalBlock(scope: !131, file: !30, line: 144, column: 25)
!136 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!137 = distinct !DIAssignID()
!138 = !DILocation(line: 0, scope: !29)
!139 = !DILocation(line: 135, column: 5, scope: !29)
!140 = !DILocation(line: 138, column: 15, scope: !132, atomGroup: 1, atomRank: 1)
!141 = !DILocation(line: 139, column: 9, scope: !131)
!142 = !DILocation(line: 140, column: 34, scope: !130, atomGroup: 2, atomRank: 2)
!143 = !DILocation(line: 0, scope: !130)
!144 = !DILocation(line: 140, column: 90, scope: !130)
!145 = !DILocation(line: 141, column: 9, scope: !131)
!146 = !DILocation(line: 142, column: 9, scope: !131)
!147 = !DILocation(line: 142, column: 30, scope: !131)
!148 = !DILocation(line: 142, column: 36, scope: !131, atomGroup: 4, atomRank: 1)
!149 = !DILocation(line: 143, column: 9, scope: !131)
!150 = !DILocation(line: 143, column: 30, scope: !131)
!151 = !DILocation(line: 143, column: 40, scope: !131, atomGroup: 5, atomRank: 1)
!152 = !DILocation(line: 144, column: 49, scope: !135, atomGroup: 7, atomRank: 2)
!153 = !DILocation(line: 0, scope: !135)
!154 = !DILocation(line: 144, column: 71, scope: !135, atomGroup: 6, atomRank: 2)
!155 = !DILocation(line: 144, column: 14, scope: !131)
!156 = !DILocation(line: 144, column: 21, scope: !131)
!157 = !DILocation(line: 144, column: 21, scope: !131, atomGroup: 6, atomRank: 2)
!158 = !DILocation(line: 144, column: 21, scope: !131, atomGroup: 6, atomRank: 1)
!159 = !DILocation(line: 145, column: 14, scope: !131)
!160 = !DILocation(line: 145, column: 21, scope: !131, atomGroup: 8, atomRank: 1)
!161 = !DILocation(line: 147, column: 15, scope: !162, atomGroup: 9, atomRank: 1)
!162 = distinct !DILexicalBlock(scope: !29, file: !30, line: 147, column: 9)
!163 = !DILocation(line: 148, column: 13, scope: !164)
!164 = distinct !DILexicalBlock(scope: !165, file: !30, line: 148, column: 13)
!165 = distinct !DILexicalBlock(scope: !162, file: !30, line: 147, column: 21)
!166 = !DILocation(line: 148, column: 13, scope: !164, atomGroup: 10, atomRank: 2)
!167 = !DILocation(line: 148, column: 13, scope: !164, atomGroup: 10, atomRank: 1)
!168 = !DILocation(line: 149, column: 17, scope: !169)
!169 = distinct !DILexicalBlock(scope: !170, file: !30, line: 149, column: 17)
!170 = distinct !DILexicalBlock(scope: !164, file: !30, line: 148, column: 38)
!171 = !DILocation(line: 149, column: 17, scope: !169, atomGroup: 11, atomRank: 2)
!172 = !DILocation(line: 0, scope: !169)
!173 = !DILocation(line: 155, column: 9, scope: !165)
!174 = !DILocation(line: 156, column: 9, scope: !165)
!175 = !DILocation(line: 157, column: 9, scope: !165)
!176 = !DILocation(line: 158, column: 13, scope: !177)
!177 = distinct !DILexicalBlock(scope: !165, file: !30, line: 158, column: 13)
!178 = !DILocation(line: 158, column: 13, scope: !177, atomGroup: 12, atomRank: 2)
!179 = !DILocation(line: 158, column: 13, scope: !177, atomGroup: 12, atomRank: 1)
!180 = !DILocation(line: 159, column: 40, scope: !181)
!181 = distinct !DILexicalBlock(scope: !177, file: !30, line: 158, column: 39)
!182 = !DILocation(line: 159, column: 13, scope: !181)
!183 = !DILocation(line: 160, column: 40, scope: !181)
!184 = !DILocation(line: 160, column: 65, scope: !181)
!185 = !DILocation(line: 160, column: 13, scope: !181)
!186 = !DILocation(line: 161, column: 9, scope: !181)
!187 = !DILocation(line: 163, column: 39, scope: !188)
!188 = distinct !DILexicalBlock(scope: !177, file: !30, line: 161, column: 16)
!189 = !DILocation(line: 163, column: 60, scope: !188)
!190 = !DILocation(line: 163, column: 29, scope: !188)
!191 = !DILocation(line: 163, column: 65, scope: !188, atomGroup: 14, atomRank: 2)
!192 = !DILocation(line: 163, column: 18, scope: !188)
!193 = !DILocation(line: 163, column: 27, scope: !188, atomGroup: 14, atomRank: 1)
!194 = !DILocation(line: 164, column: 25, scope: !188)
!195 = !DILocation(line: 164, column: 27, scope: !188, atomGroup: 15, atomRank: 1)
!196 = !DILocation(line: 165, column: 39, scope: !188)
!197 = !DILocation(line: 165, column: 60, scope: !188)
!198 = !DILocation(line: 165, column: 29, scope: !188)
!199 = !DILocation(line: 165, column: 65, scope: !188, atomGroup: 16, atomRank: 2)
!200 = !DILocation(line: 165, column: 25, scope: !188)
!201 = !DILocation(line: 165, column: 27, scope: !188, atomGroup: 16, atomRank: 1)
!202 = !DILocation(line: 166, column: 25, scope: !188)
!203 = !DILocation(line: 166, column: 27, scope: !188, atomGroup: 17, atomRank: 1)
!204 = !DILocation(line: 169, column: 1, scope: !29)
!205 = !DILocation(line: 169, column: 1, scope: !29, atomGroup: 18, atomRank: 1)
!206 = !DISubprogram(name: "BtlAnim_Play", scope: !30, file: !30, line: 85, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !33, !16, !19}
!209 = !DISubprogram(name: "BtlKiBlast_GetKiCost", scope: !30, file: !30, line: 125, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!210 = !DISubroutineType(types: !211)
!211 = !{!16, !33}
!212 = !DISubprogram(name: "BtlMember_SpendKi", scope: !30, file: !30, line: 67, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!213 = !DISubroutineType(types: !214)
!214 = !{!16, !33, !16, !16}
!215 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !30, file: !30, line: 44, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!216 = !DISubroutineType(types: !217)
!217 = !{null, !33, !16}
!218 = !DISubprogram(name: "BtlChar_GetPos", scope: !30, file: !30, line: 41, type: !219, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!219 = !DISubroutineType(types: !220)
!220 = !{!221, !33}
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 64)
!222 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActDPose", file: !5, line: 33, baseType: !223)
!223 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActDPose", file: !5, line: 13, size: 1696, elements: !224)
!224 = !{!225, !226, !227, !231, !232, !236, !237, !238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !251}
!225 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !223, file: !5, line: 14, baseType: !102, size: 128)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !223, file: !5, line: 15, baseType: !102, size: 128, offset: 128)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !223, file: !5, line: 16, baseType: !228, size: 256, offset: 256)
!228 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 256, elements: !229)
!229 = !{!230}
!230 = !DISubrange(count: 32)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !223, file: !5, line: 17, baseType: !102, size: 128, offset: 512)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !223, file: !5, line: 18, baseType: !233, size: 384, offset: 640)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 384, elements: !234)
!234 = !{!235}
!235 = !DISubrange(count: 48)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !223, file: !5, line: 19, baseType: !102, size: 128, offset: 1024)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !223, file: !5, line: 20, baseType: !19, size: 32, offset: 1152)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !223, file: !5, line: 21, baseType: !19, size: 32, offset: 1184)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !223, file: !5, line: 22, baseType: !19, size: 32, offset: 1216)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "fallSpeed", scope: !223, file: !5, line: 23, baseType: !19, size: 32, offset: 1248)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "leanX", scope: !223, file: !5, line: 24, baseType: !19, size: 32, offset: 1280)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !223, file: !5, line: 25, baseType: !19, size: 32, offset: 1312)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !223, file: !5, line: 26, baseType: !19, size: 32, offset: 1344)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "unkAC", scope: !223, file: !5, line: 27, baseType: !19, size: 32, offset: 1376)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !223, file: !5, line: 28, baseType: !19, size: 32, offset: 1408)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "groundY", scope: !223, file: !5, line: 29, baseType: !19, size: 32, offset: 1440)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8", scope: !223, file: !5, line: 30, baseType: !248, size: 192, offset: 1472)
!248 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 192, elements: !249)
!249 = !{!250}
!250 = !DISubrange(count: 24)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !223, file: !5, line: 31, baseType: !16, size: 32, offset: 1664)
!252 = !DISubprogram(name: "BtlChar_GetObj", scope: !30, file: !30, line: 40, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = !DISubroutineType(types: !254)
!254 = !{!136, !33}
!255 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !30, file: !30, line: 128, type: !256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!256 = !DISubroutineType(types: !257)
!257 = !{!16, !136, !258, !16, !16}
!258 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !259)
!259 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!260 = !DISubprogram(name: "BtlAnim_Advance", scope: !30, file: !30, line: 94, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubprogram(name: "BtlChar_TestFlag", scope: !30, file: !30, line: 47, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!262 = !DISubprogram(name: "BtlAct_Request", scope: !30, file: !30, line: 69, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!263 = !DISubprogram(name: "BtlMove_Step", scope: !30, file: !30, line: 106, type: !264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = !DISubroutineType(types: !265)
!265 = !{null, !33, !16, !16, !16, !19, !19}
!266 = !DISubprogram(name: "BtlMove_BrakeVertical", scope: !30, file: !30, line: 108, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DISubroutineType(types: !268)
!268 = !{null, !33}
!269 = !DISubprogram(name: "BtlChar_SetFlag", scope: !30, file: !30, line: 49, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!270 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !30, file: !30, line: 126, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !16, !16, !273}
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!274 = !DISubprogram(name: "BtlCharApi_CalcAimDir", scope: !30, file: !30, line: 127, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !16, !16, !273, !273, !19, !19}
!277 = !DISubprogram(name: "Mathf_Sin", scope: !30, file: !30, line: 35, type: !278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!278 = !DISubroutineType(types: !279)
!279 = !{!19, !19}
!280 = !DISubprogram(name: "Mathf_Cos", scope: !30, file: !30, line: 36, type: !278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!281 = distinct !DISubprogram(name: "BtlAct_KiBlastChargeB3", scope: !30, file: !30, line: 176, type: !31, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !282, keyInstructions: true)
!282 = !{!283, !284, !285, !286, !287, !288, !293, !294, !295, !297, !298, !299, !303, !304, !307, !315, !316}
!283 = !DILocalVariable(name: "chr", arg: 1, scope: !281, file: !30, line: 176, type: !33)
!284 = !DILocalVariable(name: "phase", arg: 2, scope: !281, file: !30, line: 176, type: !16)
!285 = !DILocalVariable(name: "pos", scope: !281, file: !30, line: 177, type: !102)
!286 = !DILocalVariable(name: "r", scope: !281, file: !30, line: 178, type: !19)
!287 = !DILocalVariable(name: "frame", scope: !281, file: !30, line: 179, type: !19)
!288 = !DILocalVariable(name: "__r2l4", scope: !289, file: !30, line: 192, type: !20)
!289 = distinct !DILexicalBlock(scope: !290, file: !30, line: 192, column: 18)
!290 = distinct !DILexicalBlock(scope: !291, file: !30, line: 190, column: 37)
!291 = distinct !DILexicalBlock(scope: !292, file: !30, line: 189, column: 21)
!292 = distinct !DILexicalBlock(scope: !281, file: !30, line: 189, column: 9)
!293 = !DILocalVariable(name: "__r2l5", scope: !289, file: !30, line: 192, type: !17)
!294 = !DILocalVariable(name: "__r2l6", scope: !289, file: !30, line: 192, type: !33)
!295 = !DILocalVariable(name: "__r2l7", scope: !296, file: !30, line: 196, type: !20)
!296 = distinct !DILexicalBlock(scope: !290, file: !30, line: 196, column: 18)
!297 = !DILocalVariable(name: "__r2l8", scope: !296, file: !30, line: 196, type: !17)
!298 = !DILocalVariable(name: "__r2l9", scope: !296, file: !30, line: 196, type: !33)
!299 = !DILocalVariable(name: "__r2l10", scope: !300, file: !30, line: 210, type: !16)
!300 = distinct !DILexicalBlock(scope: !301, file: !30, line: 210, column: 22)
!301 = distinct !DILexicalBlock(scope: !302, file: !30, line: 208, column: 41)
!302 = distinct !DILexicalBlock(scope: !290, file: !30, line: 208, column: 21)
!303 = !DILocalVariable(name: "__r2l11", scope: !300, file: !30, line: 210, type: !33)
!304 = !DILocalVariable(name: "__r2l12", scope: !305, file: !30, line: 213, type: !136)
!305 = distinct !DILexicalBlock(scope: !306, file: !30, line: 213, column: 30)
!306 = distinct !DILexicalBlock(scope: !290, file: !30, line: 213, column: 21)
!307 = !DILocalVariable(name: "__r2l13", scope: !308, file: !30, line: 235, type: !20)
!308 = distinct !DILexicalBlock(scope: !309, file: !30, line: 235, column: 18)
!309 = distinct !DILexicalBlock(scope: !310, file: !30, line: 234, column: 52)
!310 = distinct !DILexicalBlock(scope: !311, file: !30, line: 234, column: 17)
!311 = distinct !DILexicalBlock(scope: !312, file: !30, line: 233, column: 41)
!312 = distinct !DILexicalBlock(scope: !313, file: !30, line: 233, column: 13)
!313 = distinct !DILexicalBlock(scope: !314, file: !30, line: 232, column: 21)
!314 = distinct !DILexicalBlock(scope: !281, file: !30, line: 232, column: 9)
!315 = !DILocalVariable(name: "__r2l14", scope: !308, file: !30, line: 235, type: !17)
!316 = !DILocalVariable(name: "__r2l15", scope: !308, file: !30, line: 235, type: !33)
!317 = distinct !DIAssignID()
!318 = !DILocation(line: 0, scope: !281)
!319 = !DILocation(line: 177, column: 5, scope: !281)
!320 = !DILocation(line: 181, column: 15, scope: !321, atomGroup: 1, atomRank: 1)
!321 = distinct !DILexicalBlock(scope: !281, file: !30, line: 181, column: 9)
!322 = !DILocation(line: 182, column: 9, scope: !323)
!323 = distinct !DILexicalBlock(scope: !321, file: !30, line: 181, column: 21)
!324 = !DILocation(line: 183, column: 23, scope: !323, atomGroup: 2, atomRank: 2)
!325 = !DILocation(line: 183, column: 14, scope: !323)
!326 = !DILocation(line: 183, column: 21, scope: !323, atomGroup: 2, atomRank: 1)
!327 = !DILocation(line: 184, column: 9, scope: !323)
!328 = !DILocation(line: 185, column: 9, scope: !323)
!329 = !DILocation(line: 186, column: 14, scope: !323)
!330 = !DILocation(line: 186, column: 20, scope: !323)
!331 = !DILocation(line: 186, column: 20, scope: !323, atomGroup: 3, atomRank: 2)
!332 = !DILocation(line: 186, column: 20, scope: !323, atomGroup: 3, atomRank: 1)
!333 = !DILocation(line: 187, column: 14, scope: !323)
!334 = !DILocation(line: 187, column: 21, scope: !323, atomGroup: 4, atomRank: 1)
!335 = !DILocation(line: 189, column: 15, scope: !292, atomGroup: 5, atomRank: 1)
!336 = !DILocation(line: 190, column: 17, scope: !291, atomGroup: 6, atomRank: 2)
!337 = !DILocation(line: 190, column: 9, scope: !291, atomGroup: 6, atomRank: 1)
!338 = !DILocation(line: 0, scope: !289)
!339 = !DILocation(line: 192, column: 73, scope: !289)
!340 = !DILocation(line: 192, column: 92, scope: !289, atomGroup: 8, atomRank: 2)
!341 = !DILocation(line: 192, column: 126, scope: !289)
!342 = !DILocation(line: 193, column: 17, scope: !290)
!343 = !DILocation(line: 194, column: 17, scope: !290, atomGroup: 10, atomRank: 1)
!344 = !DILocation(line: 0, scope: !296)
!345 = !DILocation(line: 196, column: 73, scope: !296)
!346 = !DILocation(line: 196, column: 92, scope: !296, atomGroup: 12, atomRank: 2)
!347 = !DILocation(line: 196, column: 126, scope: !296)
!348 = !DILocation(line: 197, column: 17, scope: !290)
!349 = !DILocation(line: 198, column: 31, scope: !290, atomGroup: 14, atomRank: 2)
!350 = !DILocation(line: 198, column: 22, scope: !290)
!351 = !DILocation(line: 198, column: 29, scope: !290, atomGroup: 14, atomRank: 1)
!352 = !DILocation(line: 199, column: 17, scope: !290, atomGroup: 15, atomRank: 1)
!353 = !DILocation(line: 201, column: 21, scope: !354)
!354 = distinct !DILexicalBlock(scope: !290, file: !30, line: 201, column: 21)
!355 = !DILocation(line: 201, column: 21, scope: !354, atomGroup: 16, atomRank: 2)
!356 = !DILocation(line: 201, column: 21, scope: !354, atomGroup: 16, atomRank: 1)
!357 = !DILocation(line: 202, column: 25, scope: !358)
!358 = distinct !DILexicalBlock(scope: !359, file: !30, line: 202, column: 25)
!359 = distinct !DILexicalBlock(scope: !354, file: !30, line: 201, column: 46)
!360 = !DILocation(line: 202, column: 25, scope: !358, atomGroup: 17, atomRank: 2)
!361 = !DILocation(line: 0, scope: !358)
!362 = !DILocation(line: 208, column: 21, scope: !302)
!363 = !DILocation(line: 208, column: 21, scope: !302, atomGroup: 18, atomRank: 2)
!364 = !DILocation(line: 208, column: 21, scope: !302, atomGroup: 18, atomRank: 1)
!365 = !DILocation(line: 209, column: 21, scope: !301)
!366 = !DILocation(line: 210, column: 47, scope: !300, atomGroup: 19, atomRank: 2)
!367 = !DILocation(line: 0, scope: !300)
!368 = !DILocation(line: 210, column: 104, scope: !300)
!369 = !DILocation(line: 211, column: 17, scope: !301)
!370 = !DILocation(line: 212, column: 25, scope: !290, atomGroup: 21, atomRank: 2)
!371 = !DILocation(line: 213, column: 55, scope: !305, atomGroup: 22, atomRank: 2)
!372 = !DILocation(line: 0, scope: !305)
!373 = !DILocation(line: 213, column: 77, scope: !305)
!374 = !DILocation(line: 213, column: 29, scope: !306)
!375 = !DILocation(line: 213, column: 27, scope: !306, atomGroup: 23, atomRank: 2)
!376 = !DILocation(line: 213, column: 27, scope: !306, atomGroup: 23, atomRank: 1)
!377 = !DILocation(line: 214, column: 21, scope: !378)
!378 = distinct !DILexicalBlock(scope: !306, file: !30, line: 213, column: 122)
!379 = !DILocation(line: 215, column: 17, scope: !378)
!380 = !DILocation(line: 218, column: 9, scope: !291)
!381 = !DILocation(line: 219, column: 9, scope: !291)
!382 = !DILocation(line: 220, column: 9, scope: !291)
!383 = !DILocation(line: 221, column: 13, scope: !384)
!384 = distinct !DILexicalBlock(scope: !291, file: !30, line: 221, column: 13)
!385 = !DILocation(line: 221, column: 13, scope: !384, atomGroup: 25, atomRank: 2)
!386 = !DILocation(line: 221, column: 13, scope: !384, atomGroup: 25, atomRank: 1)
!387 = !DILocation(line: 222, column: 40, scope: !388)
!388 = distinct !DILexicalBlock(scope: !384, file: !30, line: 221, column: 39)
!389 = !DILocation(line: 222, column: 13, scope: !388)
!390 = !DILocation(line: 223, column: 40, scope: !388)
!391 = !DILocation(line: 223, column: 65, scope: !388)
!392 = !DILocation(line: 223, column: 13, scope: !388)
!393 = !DILocation(line: 224, column: 9, scope: !388)
!394 = !DILocation(line: 226, column: 39, scope: !395)
!395 = distinct !DILexicalBlock(scope: !384, file: !30, line: 224, column: 16)
!396 = !DILocation(line: 226, column: 60, scope: !395)
!397 = !DILocation(line: 226, column: 29, scope: !395)
!398 = !DILocation(line: 226, column: 65, scope: !395, atomGroup: 27, atomRank: 2)
!399 = !DILocation(line: 226, column: 18, scope: !395)
!400 = !DILocation(line: 226, column: 27, scope: !395, atomGroup: 27, atomRank: 1)
!401 = !DILocation(line: 227, column: 25, scope: !395)
!402 = !DILocation(line: 227, column: 27, scope: !395, atomGroup: 28, atomRank: 1)
!403 = !DILocation(line: 228, column: 39, scope: !395)
!404 = !DILocation(line: 228, column: 60, scope: !395)
!405 = !DILocation(line: 228, column: 29, scope: !395)
!406 = !DILocation(line: 228, column: 65, scope: !395, atomGroup: 29, atomRank: 2)
!407 = !DILocation(line: 228, column: 25, scope: !395)
!408 = !DILocation(line: 228, column: 27, scope: !395, atomGroup: 29, atomRank: 1)
!409 = !DILocation(line: 229, column: 25, scope: !395)
!410 = !DILocation(line: 229, column: 27, scope: !395, atomGroup: 30, atomRank: 1)
!411 = !DILocation(line: 233, column: 13, scope: !312)
!412 = !DILocation(line: 233, column: 32, scope: !312, atomGroup: 32, atomRank: 2)
!413 = !DILocation(line: 233, column: 32, scope: !312, atomGroup: 32, atomRank: 1)
!414 = !DILocation(line: 234, column: 17, scope: !310)
!415 = !DILocation(line: 234, column: 17, scope: !310, atomGroup: 33, atomRank: 2)
!416 = !DILocation(line: 234, column: 17, scope: !310, atomGroup: 33, atomRank: 1)
!417 = !DILocation(line: 0, scope: !308)
!418 = !DILocation(line: 235, column: 75, scope: !308)
!419 = !DILocation(line: 235, column: 94, scope: !308, atomGroup: 35, atomRank: 2)
!420 = !DILocation(line: 235, column: 129, scope: !308)
!421 = !DILocation(line: 236, column: 13, scope: !309)
!422 = !DILocation(line: 239, column: 1, scope: !281)
!423 = !DILocation(line: 239, column: 1, scope: !281, atomGroup: 37, atomRank: 1)
!424 = !DISubprogram(name: "BtlAct_PlaySubAnim", scope: !30, file: !30, line: 121, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !30, file: !30, line: 52, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!426 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !30, file: !30, line: 54, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!427 = !DISubprogram(name: "BtlAnim_GetId", scope: !30, file: !30, line: 91, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !30, file: !30, line: 95, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!429 = !DISubroutineType(types: !430)
!430 = !{!16, !33, !16, !19, !16}
!431 = !DISubprogram(name: "BtlAnim_GetProgress", scope: !30, file: !30, line: 93, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!432 = !DISubroutineType(types: !433)
!433 = !{!19, !33}
!434 = !DISubprogram(name: "BtlAnim_IsNew", scope: !30, file: !30, line: 98, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!435 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !30, file: !30, line: 92, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubprogram(name: "BtlInput_TestAction", scope: !30, file: !30, line: 60, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!437 = !DISubprogram(name: "BtlAnim_Request", scope: !30, file: !30, line: 86, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!438 = distinct !DISubprogram(name: "BtlAct_KiVolley95", scope: !30, file: !30, line: 245, type: !31, scopeLine: 245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !439, keyInstructions: true)
!439 = !{!440, !441, !442, !443, !445, !447, !448, !455, !456, !458, !459}
!440 = !DILocalVariable(name: "chr", arg: 1, scope: !438, file: !30, line: 245, type: !33)
!441 = !DILocalVariable(name: "phase", arg: 2, scope: !438, file: !30, line: 245, type: !16)
!442 = !DILocalVariable(name: "pos", scope: !438, file: !30, line: 246, type: !102)
!443 = !DILocalVariable(name: "count", scope: !438, file: !30, line: 247, type: !444)
!444 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!445 = !DILocalVariable(name: "atk", scope: !438, file: !30, line: 248, type: !446)
!446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!447 = !DILocalVariable(name: "next", scope: !438, file: !30, line: 249, type: !16)
!448 = !DILocalVariable(name: "__r2l16", scope: !449, file: !30, line: 274, type: !16)
!449 = distinct !DILexicalBlock(scope: !450, file: !30, line: 274, column: 22)
!450 = distinct !DILexicalBlock(scope: !451, file: !30, line: 272, column: 41)
!451 = distinct !DILexicalBlock(scope: !452, file: !30, line: 272, column: 21)
!452 = distinct !DILexicalBlock(scope: !453, file: !30, line: 269, column: 37)
!453 = distinct !DILexicalBlock(scope: !454, file: !30, line: 268, column: 21)
!454 = distinct !DILexicalBlock(scope: !438, file: !30, line: 268, column: 9)
!455 = !DILocalVariable(name: "__r2l17", scope: !449, file: !30, line: 274, type: !33)
!456 = !DILocalVariable(name: "__r2l18", scope: !457, file: !30, line: 293, type: !17)
!457 = distinct !DILexicalBlock(scope: !452, file: !30, line: 293, column: 18)
!458 = !DILocalVariable(name: "__r2l19", scope: !457, file: !30, line: 293, type: !17)
!459 = !DILocalVariable(name: "__r2l20", scope: !457, file: !30, line: 293, type: !33)
!460 = distinct !DIAssignID()
!461 = !DILocation(line: 0, scope: !438)
!462 = !DILocation(line: 246, column: 5, scope: !438)
!463 = !DILocation(line: 247, column: 35, scope: !438, atomGroup: 1, atomRank: 3)
!464 = !DILocation(line: 247, column: 34, scope: !438, atomGroup: 1, atomRank: 2)
!465 = !DILocation(line: 248, column: 48, scope: !438, atomGroup: 2, atomRank: 3)
!466 = !DILocation(line: 248, column: 42, scope: !438, atomGroup: 2, atomRank: 2)
!467 = !DILocation(line: 251, column: 15, scope: !468, atomGroup: 3, atomRank: 1)
!468 = distinct !DILexicalBlock(scope: !438, file: !30, line: 251, column: 9)
!469 = !DILocation(line: 252, column: 9, scope: !470)
!470 = distinct !DILexicalBlock(scope: !468, file: !30, line: 251, column: 21)
!471 = !DILocation(line: 253, column: 9, scope: !470)
!472 = !DILocation(line: 254, column: 9, scope: !470)
!473 = !DILocation(line: 255, column: 9, scope: !470)
!474 = !DILocation(line: 256, column: 18, scope: !475)
!475 = distinct !DILexicalBlock(scope: !470, file: !30, line: 256, column: 13)
!476 = !DILocation(line: 256, column: 24, scope: !475)
!477 = !DILocation(line: 256, column: 24, scope: !475, atomGroup: 4, atomRank: 2)
!478 = !DILocation(line: 256, column: 24, scope: !475, atomGroup: 4, atomRank: 1)
!479 = !DILocation(line: 257, column: 13, scope: !480)
!480 = distinct !DILexicalBlock(scope: !475, file: !30, line: 256, column: 32)
!481 = !DILocation(line: 258, column: 9, scope: !480)
!482 = !DILocation(line: 259, column: 18, scope: !483)
!483 = distinct !DILexicalBlock(scope: !470, file: !30, line: 259, column: 13)
!484 = !DILocation(line: 259, column: 22, scope: !483, atomGroup: 5, atomRank: 2)
!485 = !DILocation(line: 259, column: 22, scope: !483, atomGroup: 5, atomRank: 1)
!486 = !DILocation(line: 259, column: 13, scope: !483)
!487 = !DILocation(line: 260, column: 13, scope: !488)
!488 = distinct !DILexicalBlock(scope: !483, file: !30, line: 259, column: 28)
!489 = !DILocation(line: 261, column: 9, scope: !488)
!490 = !DILocation(line: 262, column: 18, scope: !491)
!491 = distinct !DILexicalBlock(scope: !470, file: !30, line: 262, column: 13)
!492 = !DILocation(line: 262, column: 23, scope: !491, atomGroup: 6, atomRank: 1)
!493 = !DILocation(line: 264, column: 17, scope: !494)
!494 = distinct !DILexicalBlock(scope: !495, file: !30, line: 263, column: 32)
!495 = distinct !DILexicalBlock(scope: !496, file: !30, line: 263, column: 17)
!496 = distinct !DILexicalBlock(scope: !491, file: !30, line: 262, column: 28)
!497 = !DILocation(line: 265, column: 13, scope: !494)
!498 = !DILocation(line: 269, column: 17, scope: !453, atomGroup: 9, atomRank: 2)
!499 = !DILocation(line: 269, column: 9, scope: !453, atomGroup: 9, atomRank: 1)
!500 = !DILocation(line: 272, column: 21, scope: !451)
!501 = !DILocation(line: 272, column: 21, scope: !451, atomGroup: 10, atomRank: 2)
!502 = !DILocation(line: 272, column: 21, scope: !451, atomGroup: 10, atomRank: 1)
!503 = !DILocation(line: 273, column: 29, scope: !450)
!504 = !DILocation(line: 273, column: 29, scope: !450, atomGroup: 11, atomRank: 2)
!505 = !DILocation(line: 273, column: 29, scope: !450, atomGroup: 11, atomRank: 1)
!506 = !DILocation(line: 274, column: 47, scope: !449, atomGroup: 12, atomRank: 2)
!507 = !DILocation(line: 0, scope: !449)
!508 = !DILocation(line: 274, column: 104, scope: !449)
!509 = !DILocation(line: 275, column: 17, scope: !450)
!510 = !DILocation(line: 276, column: 17, scope: !452)
!511 = !DILocation(line: 277, column: 21, scope: !512)
!512 = distinct !DILexicalBlock(scope: !452, file: !30, line: 277, column: 21)
!513 = !DILocation(line: 277, column: 21, scope: !512, atomGroup: 14, atomRank: 2)
!514 = !DILocation(line: 277, column: 21, scope: !512, atomGroup: 14, atomRank: 1)
!515 = !DILocation(line: 278, column: 25, scope: !516)
!516 = distinct !DILexicalBlock(scope: !517, file: !30, line: 278, column: 25)
!517 = distinct !DILexicalBlock(scope: !512, file: !30, line: 277, column: 46)
!518 = !DILocation(line: 278, column: 32, scope: !516, atomGroup: 15, atomRank: 2)
!519 = !DILocation(line: 278, column: 32, scope: !516, atomGroup: 15, atomRank: 1)
!520 = !DILocation(line: 279, column: 25, scope: !521)
!521 = distinct !DILexicalBlock(scope: !516, file: !30, line: 278, column: 39)
!522 = !DILocation(line: 280, column: 21, scope: !521)
!523 = !DILocation(line: 281, column: 29, scope: !524)
!524 = distinct !DILexicalBlock(scope: !525, file: !30, line: 281, column: 29)
!525 = distinct !DILexicalBlock(scope: !516, file: !30, line: 280, column: 28)
!526 = !DILocation(line: 281, column: 52, scope: !524)
!527 = !DILocation(line: 281, column: 52, scope: !524, atomGroup: 16, atomRank: 2)
!528 = !DILocation(line: 281, column: 52, scope: !524, atomGroup: 16, atomRank: 1)
!529 = !DILocation(line: 283, column: 36, scope: !530)
!530 = distinct !DILexicalBlock(scope: !524, file: !30, line: 283, column: 36)
!531 = !DILocation(line: 283, column: 36, scope: !530, atomGroup: 18, atomRank: 2)
!532 = !DILocation(line: 283, column: 36, scope: !530, atomGroup: 18, atomRank: 1)
!533 = !DILocation(line: 285, column: 36, scope: !534)
!534 = distinct !DILexicalBlock(scope: !530, file: !30, line: 285, column: 36)
!535 = !DILocation(line: 285, column: 55, scope: !534, atomGroup: 20, atomRank: 2)
!536 = !DILocation(line: 0, scope: !524)
!537 = !DILocation(line: 290, column: 25, scope: !525)
!538 = !DILocation(line: 293, column: 43, scope: !457)
!539 = !DILocation(line: 293, column: 62, scope: !457, atomGroup: 23, atomRank: 2)
!540 = !DILocation(line: 0, scope: !457)
!541 = !DILocation(line: 293, column: 91, scope: !457)
!542 = !DILocation(line: 293, column: 110, scope: !457, atomGroup: 24, atomRank: 2)
!543 = !DILocation(line: 293, column: 145, scope: !457)
!544 = !DILocation(line: 294, column: 17, scope: !452, atomGroup: 26, atomRank: 1)
!545 = !DILocation(line: 296, column: 9, scope: !453)
!546 = !DILocation(line: 297, column: 9, scope: !453)
!547 = !DILocation(line: 298, column: 13, scope: !548)
!548 = distinct !DILexicalBlock(scope: !453, file: !30, line: 298, column: 13)
!549 = !DILocation(line: 298, column: 13, scope: !548, atomGroup: 27, atomRank: 2)
!550 = !DILocation(line: 0, scope: !548)
!551 = !DILocation(line: 298, column: 13, scope: !548, atomGroup: 27, atomRank: 1)
!552 = !DILocation(line: 299, column: 40, scope: !553)
!553 = distinct !DILexicalBlock(scope: !548, file: !30, line: 298, column: 39)
!554 = !DILocation(line: 299, column: 13, scope: !553)
!555 = !DILocation(line: 300, column: 40, scope: !553)
!556 = !DILocation(line: 300, column: 13, scope: !553)
!557 = !DILocation(line: 301, column: 9, scope: !553)
!558 = !DILocation(line: 302, column: 39, scope: !559)
!559 = distinct !DILexicalBlock(scope: !548, file: !30, line: 301, column: 16)
!560 = !DILocation(line: 302, column: 60, scope: !559)
!561 = !DILocation(line: 302, column: 29, scope: !559, atomGroup: 28, atomRank: 2)
!562 = !DILocation(line: 302, column: 27, scope: !559, atomGroup: 28, atomRank: 1)
!563 = !DILocation(line: 303, column: 25, scope: !559)
!564 = !DILocation(line: 303, column: 27, scope: !559, atomGroup: 29, atomRank: 1)
!565 = !DILocation(line: 304, column: 39, scope: !559)
!566 = !DILocation(line: 304, column: 60, scope: !559)
!567 = !DILocation(line: 304, column: 29, scope: !559, atomGroup: 30, atomRank: 2)
!568 = !DILocation(line: 304, column: 25, scope: !559)
!569 = !DILocation(line: 304, column: 27, scope: !559, atomGroup: 30, atomRank: 1)
!570 = !DILocation(line: 305, column: 25, scope: !559)
!571 = !DILocation(line: 305, column: 27, scope: !559, atomGroup: 31, atomRank: 1)
!572 = !DILocation(line: 307, column: 18, scope: !573)
!573 = distinct !DILexicalBlock(scope: !453, file: !30, line: 307, column: 13)
!574 = !DILocation(line: 307, column: 24, scope: !573)
!575 = !DILocation(line: 307, column: 24, scope: !573, atomGroup: 32, atomRank: 2)
!576 = !DILocation(line: 307, column: 24, scope: !573, atomGroup: 32, atomRank: 1)
!577 = !DILocation(line: 308, column: 17, scope: !578)
!578 = distinct !DILexicalBlock(scope: !579, file: !30, line: 308, column: 17)
!579 = distinct !DILexicalBlock(scope: !573, file: !30, line: 307, column: 32)
!580 = !DILocation(line: 308, column: 17, scope: !578, atomGroup: 33, atomRank: 2)
!581 = !DILocation(line: 308, column: 17, scope: !578, atomGroup: 33, atomRank: 1)
!582 = !DILocation(line: 309, column: 26, scope: !583)
!583 = distinct !DILexicalBlock(scope: !584, file: !30, line: 309, column: 21)
!584 = distinct !DILexicalBlock(scope: !578, file: !30, line: 308, column: 50)
!585 = !DILocation(line: 309, column: 30, scope: !583, atomGroup: 34, atomRank: 2)
!586 = !DILocation(line: 309, column: 30, scope: !583, atomGroup: 34, atomRank: 1)
!587 = !DILocation(line: 310, column: 21, scope: !588)
!588 = distinct !DILexicalBlock(scope: !583, file: !30, line: 309, column: 36)
!589 = !DILocation(line: 311, column: 17, scope: !588)
!590 = !DILocation(line: 315, column: 1, scope: !438)
!591 = !DILocation(line: 315, column: 1, scope: !438, atomGroup: 35, atomRank: 1)
!592 = !DISubprogram(name: "BtlAct_LatchAttack", scope: !30, file: !30, line: 76, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!593 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !30, file: !30, line: 50, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!594 = !DISubprogram(name: "ChrCam_RequestCut", scope: !30, file: !30, line: 57, type: !595, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!595 = !DISubroutineType(types: !596)
!596 = !{null, !33, !16, !16}
!597 = !DISubprogram(name: "BtlAnim_SetDuration", scope: !30, file: !30, line: 90, type: !598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!598 = !DISubroutineType(types: !599)
!599 = !{null, !33, !19}
!600 = !DISubprogram(name: "BtlParam_GetFlags", scope: !30, file: !30, line: 122, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!601 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !30, file: !30, line: 42, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!602 = !DISubprogram(name: "BtlAct_SetPitchMotion", scope: !30, file: !30, line: 83, type: !603, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!603 = !DISubroutineType(types: !604)
!604 = !{null, !33, !16, !16, !16}
!605 = !DISubprogram(name: "BtlMove_ApplyGravity", scope: !30, file: !30, line: 109, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !30, file: !30, line: 48, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubprogram(name: "ChrCam_EndCut", scope: !30, file: !30, line: 58, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!608 = distinct !DISubprogram(name: "BtlAct_PlayLandFx", scope: !30, file: !30, line: 321, type: !216, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !609, keyInstructions: true)
!609 = !{!610, !611, !612, !613, !617, !618, !619, !620, !621, !623, !624, !625, !626}
!610 = !DILocalVariable(name: "chr", arg: 1, scope: !608, file: !30, line: 321, type: !33)
!611 = !DILocalVariable(name: "hard", arg: 2, scope: !608, file: !30, line: 321, type: !16)
!612 = !DILocalVariable(name: "snd", scope: !608, file: !30, line: 322, type: !16)
!613 = !DILocalVariable(name: "__r2l21", scope: !614, file: !30, line: 325, type: !20)
!614 = distinct !DILexicalBlock(scope: !615, file: !30, line: 325, column: 10)
!615 = distinct !DILexicalBlock(scope: !616, file: !30, line: 324, column: 37)
!616 = distinct !DILexicalBlock(scope: !608, file: !30, line: 324, column: 9)
!617 = !DILocalVariable(name: "__r2l22", scope: !614, file: !30, line: 325, type: !20)
!618 = !DILocalVariable(name: "__r2l23", scope: !614, file: !30, line: 325, type: !20)
!619 = !DILocalVariable(name: "__r2l24", scope: !614, file: !30, line: 325, type: !20)
!620 = !DILocalVariable(name: "__r2l25", scope: !614, file: !30, line: 325, type: !273)
!621 = !DILocalVariable(name: "__r2l26", scope: !622, file: !30, line: 326, type: !20)
!622 = distinct !DILexicalBlock(scope: !615, file: !30, line: 326, column: 10)
!623 = !DILocalVariable(name: "__r2l27", scope: !622, file: !30, line: 326, type: !20)
!624 = !DILocalVariable(name: "__r2l28", scope: !622, file: !30, line: 326, type: !20)
!625 = !DILocalVariable(name: "__r2l29", scope: !622, file: !30, line: 326, type: !20)
!626 = !DILocalVariable(name: "__r2l30", scope: !622, file: !30, line: 326, type: !273)
!627 = !DILocation(line: 0, scope: !608)
!628 = !DILocation(line: 324, column: 9, scope: !616)
!629 = !DILocation(line: 324, column: 31, scope: !616, atomGroup: 1, atomRank: 2)
!630 = !DILocation(line: 324, column: 31, scope: !616, atomGroup: 1, atomRank: 1)
!631 = !DILocation(line: 0, scope: !614)
!632 = !DILocation(line: 325, column: 192, scope: !614)
!633 = !DILocation(line: 325, column: 219, scope: !614)
!634 = !DILocation(line: 0, scope: !622)
!635 = !DILocation(line: 326, column: 192, scope: !622)
!636 = !DILocation(line: 326, column: 219, scope: !622)
!637 = !DILocation(line: 329, column: 9, scope: !615, atomGroup: 12, atomRank: 1)
!638 = !DILocation(line: 331, column: 9, scope: !639)
!639 = distinct !DILexicalBlock(scope: !608, file: !30, line: 331, column: 9)
!640 = !DILocation(line: 331, column: 32, scope: !639)
!641 = !DILocation(line: 331, column: 32, scope: !639, atomGroup: 13, atomRank: 2)
!642 = !DILocation(line: 331, column: 32, scope: !639, atomGroup: 13, atomRank: 1)
!643 = !DILocation(line: 338, column: 1, scope: !608)
!644 = !DILocation(line: 338, column: 1, scope: !608, atomGroup: 16, atomRank: 1)
!645 = !DISubprogram(name: "BtlParam_GetUnk2", scope: !30, file: !30, line: 123, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !30, file: !30, line: 55, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!647 = !DISubroutineType(types: !648)
!648 = !{null, !273, !19, !19, !19, !19}
!649 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !30, file: !30, line: 56, type: !647, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!650 = distinct !DISubprogram(name: "BtlAct_GetIdleMotion", scope: !30, file: !30, line: 344, type: !210, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !651, keyInstructions: true)
!651 = !{!652, !653}
!652 = !DILocalVariable(name: "chr", arg: 1, scope: !650, file: !30, line: 344, type: !33)
!653 = !DILocalVariable(name: "motion", scope: !650, file: !30, line: 345, type: !16)
!654 = !DILocation(line: 0, scope: !650)
!655 = !DILocation(line: 347, column: 9, scope: !656)
!656 = distinct !DILexicalBlock(scope: !650, file: !30, line: 347, column: 9)
!657 = !DILocation(line: 347, column: 9, scope: !656, atomGroup: 1, atomRank: 2)
!658 = !DILocation(line: 347, column: 9, scope: !656, atomGroup: 1, atomRank: 1)
!659 = !DILocation(line: 348, column: 14, scope: !660)
!660 = distinct !DILexicalBlock(scope: !661, file: !30, line: 348, column: 13)
!661 = distinct !DILexicalBlock(scope: !656, file: !30, line: 347, column: 37)
!662 = !DILocation(line: 348, column: 14, scope: !660, atomGroup: 2, atomRank: 2)
!663 = !DILocation(line: 348, column: 13, scope: !660, atomGroup: 2, atomRank: 1)
!664 = !DILocation(line: 349, column: 18, scope: !665)
!665 = distinct !DILexicalBlock(scope: !666, file: !30, line: 349, column: 17)
!666 = distinct !DILexicalBlock(scope: !660, file: !30, line: 348, column: 36)
!667 = !DILocation(line: 349, column: 18, scope: !665, atomGroup: 3, atomRank: 2)
!668 = !DILocation(line: 349, column: 17, scope: !665, atomGroup: 3, atomRank: 1)
!669 = !DILocation(line: 352, column: 27, scope: !670)
!670 = distinct !DILexicalBlock(scope: !665, file: !30, line: 351, column: 20)
!671 = !DILocation(line: 352, column: 58, scope: !670)
!672 = !DILocation(line: 352, column: 64, scope: !670)
!673 = !DILocation(line: 352, column: 26, scope: !670, atomGroup: 5, atomRank: 2)
!674 = !DILocation(line: 355, column: 23, scope: !675)
!675 = distinct !DILexicalBlock(scope: !660, file: !30, line: 354, column: 16)
!676 = !DILocation(line: 355, column: 54, scope: !675)
!677 = !DILocation(line: 355, column: 60, scope: !675)
!678 = !DILocation(line: 355, column: 22, scope: !675, atomGroup: 6, atomRank: 2)
!679 = !DILocation(line: 358, column: 18, scope: !680)
!680 = distinct !DILexicalBlock(scope: !656, file: !30, line: 357, column: 12)
!681 = !DILocation(line: 358, column: 49, scope: !680)
!682 = !DILocation(line: 358, column: 55, scope: !680, atomGroup: 7, atomRank: 3)
!683 = !DILocation(line: 358, column: 55, scope: !680, atomGroup: 7, atomRank: 2)
!684 = !DILocation(line: 0, scope: !656)
!685 = !DILocation(line: 360, column: 5, scope: !650, atomGroup: 9, atomRank: 1)
!686 = !DISubprogram(name: "BtlParam_CanFly", scope: !30, file: !30, line: 124, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!687 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !30, file: !30, line: 65, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubroutineType(types: !689)
!689 = !{!690, !33}
!690 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !691, size: 64)
!691 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlActDGauge", file: !5, line: 63, baseType: !692)
!692 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlActDGauge", file: !5, line: 53, size: 416, elements: !693)
!693 = !{!694, !695, !696, !697, !698, !699, !701, !702, !703}
!694 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !692, file: !5, line: 54, baseType: !16, size: 32)
!695 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !692, file: !5, line: 55, baseType: !16, size: 32, offset: 32)
!696 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !692, file: !5, line: 56, baseType: !16, size: 32, offset: 64)
!697 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !692, file: !5, line: 57, baseType: !16, size: 32, offset: 96)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !692, file: !5, line: 58, baseType: !16, size: 32, offset: 128)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !692, file: !5, line: 59, baseType: !700, size: 160, offset: 160)
!700 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 160, elements: !47)
!701 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !692, file: !5, line: 60, baseType: !16, size: 32, offset: 320)
!702 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !692, file: !5, line: 61, baseType: !16, size: 32, offset: 352)
!703 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !692, file: !5, line: 62, baseType: !16, size: 32, offset: 384)
!704 = distinct !DISubprogram(name: "BtlAct_NeutralHandler", scope: !30, file: !30, line: 377, type: !31, scopeLine: 377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !705, keyInstructions: true)
!705 = !{!706, !707, !708, !709, !710, !711, !712, !716, !717, !718, !722}
!706 = !DILocalVariable(name: "chr", arg: 1, scope: !704, file: !30, line: 377, type: !33)
!707 = !DILocalVariable(name: "phase", arg: 2, scope: !704, file: !30, line: 377, type: !16)
!708 = !DILocalVariable(name: "timer", scope: !704, file: !30, line: 378, type: !444)
!709 = !DILocalVariable(name: "look", scope: !704, file: !30, line: 379, type: !16)
!710 = !DILocalVariable(name: "motion", scope: !704, file: !30, line: 380, type: !16)
!711 = !DILocalVariable(name: "speed", scope: !704, file: !30, line: 381, type: !19)
!712 = !DILocalVariable(name: "__r2l31", scope: !713, file: !30, line: 387, type: !20)
!713 = distinct !DILexicalBlock(scope: !714, file: !30, line: 387, column: 10)
!714 = distinct !DILexicalBlock(scope: !715, file: !30, line: 383, column: 21)
!715 = distinct !DILexicalBlock(scope: !704, file: !30, line: 383, column: 9)
!716 = !DILocalVariable(name: "__r2l32", scope: !713, file: !30, line: 387, type: !16)
!717 = !DILocalVariable(name: "__r2l33", scope: !713, file: !30, line: 387, type: !33)
!718 = !DILocalVariable(name: "__r2l34", scope: !719, file: !30, line: 444, type: !16)
!719 = distinct !DILexicalBlock(scope: !720, file: !30, line: 444, column: 10)
!720 = distinct !DILexicalBlock(scope: !721, file: !30, line: 429, column: 21)
!721 = distinct !DILexicalBlock(scope: !704, file: !30, line: 429, column: 9)
!722 = !DILocalVariable(name: "__r2l35", scope: !719, file: !30, line: 444, type: !33)
!723 = !DILocation(line: 0, scope: !704)
!724 = !DILocation(line: 378, column: 35, scope: !704, atomGroup: 1, atomRank: 3)
!725 = !DILocation(line: 378, column: 34, scope: !704, atomGroup: 1, atomRank: 2)
!726 = !DILocation(line: 383, column: 15, scope: !715, atomGroup: 2, atomRank: 1)
!727 = !DILocation(line: 384, column: 13, scope: !728)
!728 = distinct !DILexicalBlock(scope: !714, file: !30, line: 384, column: 13)
!729 = !DILocation(line: 384, column: 35, scope: !728, atomGroup: 3, atomRank: 2)
!730 = !DILocation(line: 384, column: 35, scope: !728, atomGroup: 3, atomRank: 1)
!731 = !DILocation(line: 385, column: 13, scope: !732)
!732 = distinct !DILexicalBlock(scope: !728, file: !30, line: 384, column: 52)
!733 = !DILocation(line: 386, column: 9, scope: !732)
!734 = !DILocation(line: 0, scope: !713)
!735 = !DILocation(line: 387, column: 74, scope: !713, atomGroup: 5, atomRank: 2)
!736 = !DILocation(line: 387, column: 131, scope: !713)
!737 = !DILocation(line: 389, column: 15, scope: !738, atomGroup: 7, atomRank: 1)
!738 = distinct !DILexicalBlock(scope: !704, file: !30, line: 389, column: 9)
!739 = !DILocation(line: 391, column: 13, scope: !740)
!740 = distinct !DILexicalBlock(scope: !741, file: !30, line: 391, column: 13)
!741 = distinct !DILexicalBlock(scope: !738, file: !30, line: 389, column: 21)
!742 = !DILocation(line: 391, column: 13, scope: !740, atomGroup: 9, atomRank: 2)
!743 = !DILocation(line: 0, scope: !740)
!744 = !DILocation(line: 391, column: 13, scope: !740, atomGroup: 9, atomRank: 1)
!745 = !DILocation(line: 392, column: 17, scope: !746, atomGroup: 10, atomRank: 1)
!746 = distinct !DILexicalBlock(scope: !747, file: !30, line: 392, column: 17)
!747 = distinct !DILexicalBlock(scope: !740, file: !30, line: 391, column: 41)
!748 = !DILocation(line: 393, column: 17, scope: !749)
!749 = distinct !DILexicalBlock(scope: !746, file: !30, line: 392, column: 45)
!750 = !DILocation(line: 394, column: 13, scope: !749)
!751 = !DILocation(line: 395, column: 20, scope: !752, atomGroup: 11, atomRank: 1)
!752 = distinct !DILexicalBlock(scope: !740, file: !30, line: 395, column: 20)
!753 = !DILocation(line: 396, column: 17, scope: !754)
!754 = distinct !DILexicalBlock(scope: !755, file: !30, line: 396, column: 17)
!755 = distinct !DILexicalBlock(scope: !752, file: !30, line: 395, column: 49)
!756 = !DILocation(line: 396, column: 17, scope: !754, atomGroup: 12, atomRank: 2)
!757 = !DILocation(line: 396, column: 17, scope: !754, atomGroup: 12, atomRank: 1)
!758 = !DILocation(line: 397, column: 17, scope: !759)
!759 = distinct !DILexicalBlock(scope: !754, file: !30, line: 396, column: 46)
!760 = !DILocation(line: 398, column: 13, scope: !759)
!761 = !DILocation(line: 400, column: 9, scope: !741)
!762 = !DILocation(line: 401, column: 13, scope: !763)
!763 = distinct !DILexicalBlock(scope: !741, file: !30, line: 401, column: 13)
!764 = !DILocation(line: 401, column: 13, scope: !763, atomGroup: 13, atomRank: 2)
!765 = !DILocation(line: 401, column: 13, scope: !763, atomGroup: 13, atomRank: 1)
!766 = !DILocation(line: 402, column: 13, scope: !767)
!767 = distinct !DILexicalBlock(scope: !763, file: !30, line: 401, column: 47)
!768 = !DILocation(line: 402, column: 34, scope: !767)
!769 = !DILocation(line: 402, column: 40, scope: !767, atomGroup: 14, atomRank: 1)
!770 = !DILocation(line: 403, column: 9, scope: !767)
!771 = !DILocation(line: 405, column: 9, scope: !741)
!772 = !DILocation(line: 406, column: 13, scope: !773)
!773 = distinct !DILexicalBlock(scope: !741, file: !30, line: 406, column: 13)
!774 = !DILocation(line: 406, column: 32, scope: !773, atomGroup: 16, atomRank: 2)
!775 = !DILocation(line: 406, column: 32, scope: !773, atomGroup: 16, atomRank: 1)
!776 = !DILocation(line: 407, column: 13, scope: !777)
!777 = distinct !DILexicalBlock(scope: !773, file: !30, line: 406, column: 42)
!778 = !DILocation(line: 408, column: 9, scope: !777)
!779 = !DILocation(line: 409, column: 13, scope: !780)
!780 = distinct !DILexicalBlock(scope: !773, file: !30, line: 408, column: 16)
!781 = !DILocation(line: 411, column: 9, scope: !741)
!782 = !DILocation(line: 412, column: 9, scope: !741)
!783 = !DILocation(line: 413, column: 9, scope: !741)
!784 = !DILocation(line: 414, column: 13, scope: !785)
!785 = distinct !DILexicalBlock(scope: !741, file: !30, line: 414, column: 13)
!786 = !DILocation(line: 414, column: 44, scope: !785)
!787 = !DILocation(line: 414, column: 50, scope: !785, atomGroup: 17, atomRank: 2)
!788 = !DILocation(line: 414, column: 50, scope: !785, atomGroup: 17, atomRank: 1)
!789 = !DILocation(line: 415, column: 13, scope: !790)
!790 = distinct !DILexicalBlock(scope: !785, file: !30, line: 414, column: 56)
!791 = !DILocation(line: 416, column: 17, scope: !792)
!792 = distinct !DILexicalBlock(scope: !790, file: !30, line: 416, column: 17)
!793 = !DILocation(line: 416, column: 40, scope: !792)
!794 = !DILocation(line: 416, column: 40, scope: !792, atomGroup: 18, atomRank: 2)
!795 = !DILocation(line: 416, column: 40, scope: !792, atomGroup: 18, atomRank: 1)
!796 = !DILocation(line: 417, column: 17, scope: !797)
!797 = distinct !DILexicalBlock(scope: !792, file: !30, line: 416, column: 51)
!798 = !DILocation(line: 419, column: 13, scope: !797)
!799 = !DILocation(line: 0, scope: !741)
!800 = !DILocation(line: 421, column: 18, scope: !741, atomGroup: 20, atomRank: 2)
!801 = !DILocation(line: 422, column: 13, scope: !802)
!802 = distinct !DILexicalBlock(scope: !741, file: !30, line: 422, column: 13)
!803 = !DILocation(line: 422, column: 32, scope: !802, atomGroup: 21, atomRank: 2)
!804 = !DILocation(line: 422, column: 32, scope: !802, atomGroup: 21, atomRank: 1)
!805 = !DILocation(line: 423, column: 13, scope: !806)
!806 = distinct !DILexicalBlock(scope: !802, file: !30, line: 422, column: 43)
!807 = !DILocation(line: 424, column: 9, scope: !806)
!808 = !DILocation(line: 425, column: 13, scope: !809, atomGroup: 22, atomRank: 1)
!809 = distinct !DILexicalBlock(scope: !741, file: !30, line: 425, column: 13)
!810 = !DILocation(line: 426, column: 13, scope: !811)
!811 = distinct !DILexicalBlock(scope: !809, file: !30, line: 425, column: 19)
!812 = !DILocation(line: 427, column: 9, scope: !811)
!813 = !DILocation(line: 430, column: 13, scope: !814)
!814 = distinct !DILexicalBlock(scope: !720, file: !30, line: 430, column: 13)
!815 = !DILocation(line: 430, column: 30, scope: !814, atomGroup: 24, atomRank: 2)
!816 = !DILocation(line: 430, column: 30, scope: !814, atomGroup: 24, atomRank: 1)
!817 = !DILocation(line: 431, column: 17, scope: !818)
!818 = distinct !DILexicalBlock(scope: !819, file: !30, line: 431, column: 17)
!819 = distinct !DILexicalBlock(scope: !814, file: !30, line: 430, column: 36)
!820 = !DILocation(line: 431, column: 17, scope: !818, atomGroup: 25, atomRank: 2)
!821 = !DILocation(line: 431, column: 17, scope: !818, atomGroup: 25, atomRank: 1)
!822 = !DILocation(line: 432, column: 55, scope: !823)
!823 = distinct !DILexicalBlock(scope: !824, file: !30, line: 432, column: 21)
!824 = distinct !DILexicalBlock(scope: !818, file: !30, line: 431, column: 43)
!825 = !DILocation(line: 432, column: 22, scope: !823)
!826 = !DILocation(line: 432, column: 82, scope: !823)
!827 = !DILocation(line: 432, column: 88, scope: !823, atomGroup: 26, atomRank: 2)
!828 = !DILocation(line: 432, column: 88, scope: !823, atomGroup: 26, atomRank: 1)
!829 = !DILocation(line: 433, column: 26, scope: !830)
!830 = distinct !DILexicalBlock(scope: !831, file: !30, line: 433, column: 25)
!831 = distinct !DILexicalBlock(scope: !823, file: !30, line: 432, column: 94)
!832 = !DILocation(line: 433, column: 26, scope: !830, atomGroup: 27, atomRank: 2)
!833 = !DILocation(line: 433, column: 25, scope: !830, atomGroup: 27, atomRank: 1)
!834 = !DILocation(line: 434, column: 29, scope: !835)
!835 = distinct !DILexicalBlock(scope: !836, file: !30, line: 434, column: 29)
!836 = distinct !DILexicalBlock(scope: !830, file: !30, line: 433, column: 55)
!837 = !DILocation(line: 434, column: 29, scope: !835, atomGroup: 28, atomRank: 2)
!838 = !DILocation(line: 434, column: 29, scope: !835, atomGroup: 28, atomRank: 1)
!839 = !DILocation(line: 434, column: 40, scope: !835, atomGroup: 29, atomRank: 2)
!840 = !DILocation(line: 434, column: 40, scope: !835, atomGroup: 29, atomRank: 1)
!841 = !DILocation(line: 435, column: 29, scope: !842)
!842 = distinct !DILexicalBlock(scope: !835, file: !30, line: 434, column: 46)
!843 = !DILocation(line: 436, column: 25, scope: !842)
!844 = !DILocation(line: 441, column: 9, scope: !720)
!845 = !DILocation(line: 442, column: 9, scope: !720)
!846 = !DILocation(line: 443, column: 9, scope: !720)
!847 = !DILocation(line: 444, column: 35, scope: !719, atomGroup: 30, atomRank: 2)
!848 = !DILocation(line: 0, scope: !719)
!849 = !DILocation(line: 444, column: 88, scope: !719)
!850 = !DILocation(line: 445, column: 5, scope: !720)
!851 = !DILocation(line: 446, column: 1, scope: !704, atomGroup: 32, atomRank: 1)
!852 = !DISubprogram(name: "BtlAct_GetHeight", scope: !30, file: !30, line: 78, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !30, file: !30, line: 51, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !30, file: !30, line: 96, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!855 = !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !30, file: !30, line: 111, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!856 = !DISubprogram(name: "BtlMove_MoveVertical", scope: !30, file: !30, line: 107, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubroutineType(types: !858)
!858 = !{null, !33, !19, !19}
!859 = !DISubprogram(name: "BtlChar_SetLookEnabled", scope: !30, file: !30, line: 53, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!860 = !DISubprogram(name: "Battle_GetMode", scope: !30, file: !30, line: 38, type: !861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!861 = !DISubroutineType(types: !862)
!862 = !{!16}
!863 = !DISubprogram(name: "BtlMember_GetActive", scope: !30, file: !30, line: 66, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!864 = !DISubprogram(name: "BtlDecide_Main", scope: !30, file: !30, line: 365, type: !865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!865 = !DISubroutineType(types: !866)
!866 = !{!16, !33, !867}
!867 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !868)
!868 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!869 = !DISubprogram(name: "BtlDecide_Attack", scope: !30, file: !30, line: 366, type: !865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!870 = !DISubprogram(name: "BtlDecide_Common", scope: !30, file: !30, line: 364, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = !DISubprogram(name: "BtlAct_GetQueued", scope: !30, file: !30, line: 74, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = distinct !DISubprogram(name: "BtlAct_IdleOnceHandler", scope: !30, file: !30, line: 449, type: !31, scopeLine: 449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !873, keyInstructions: true)
!873 = !{!874, !875, !876, !880, !881}
!874 = !DILocalVariable(name: "chr", arg: 1, scope: !872, file: !30, line: 449, type: !33)
!875 = !DILocalVariable(name: "phase", arg: 2, scope: !872, file: !30, line: 449, type: !16)
!876 = !DILocalVariable(name: "__r2l36", scope: !877, file: !30, line: 451, type: !20)
!877 = distinct !DILexicalBlock(scope: !878, file: !30, line: 451, column: 10)
!878 = distinct !DILexicalBlock(scope: !879, file: !30, line: 450, column: 21)
!879 = distinct !DILexicalBlock(scope: !872, file: !30, line: 450, column: 9)
!880 = !DILocalVariable(name: "__r2l37", scope: !877, file: !30, line: 451, type: !16)
!881 = !DILocalVariable(name: "__r2l38", scope: !877, file: !30, line: 451, type: !33)
!882 = !DILocation(line: 0, scope: !872)
!883 = !DILocation(line: 450, column: 15, scope: !879, atomGroup: 1, atomRank: 1)
!884 = !DILocation(line: 0, scope: !877)
!885 = !DILocation(line: 451, column: 74, scope: !877, atomGroup: 3, atomRank: 2)
!886 = !DILocation(line: 451, column: 131, scope: !877)
!887 = !DILocation(line: 453, column: 15, scope: !888, atomGroup: 5, atomRank: 1)
!888 = distinct !DILexicalBlock(scope: !872, file: !30, line: 453, column: 9)
!889 = !DILocation(line: 454, column: 9, scope: !890)
!890 = distinct !DILexicalBlock(scope: !888, file: !30, line: 453, column: 21)
!891 = !DILocation(line: 455, column: 13, scope: !892)
!892 = distinct !DILexicalBlock(scope: !890, file: !30, line: 455, column: 13)
!893 = !DILocation(line: 455, column: 13, scope: !892, atomGroup: 6, atomRank: 2)
!894 = !DILocation(line: 455, column: 13, scope: !892, atomGroup: 6, atomRank: 1)
!895 = !DILocation(line: 456, column: 13, scope: !896)
!896 = distinct !DILexicalBlock(scope: !892, file: !30, line: 455, column: 38)
!897 = !DILocation(line: 457, column: 9, scope: !896)
!898 = !DILocation(line: 458, column: 9, scope: !890)
!899 = !DILocation(line: 459, column: 9, scope: !890)
!900 = !DILocation(line: 460, column: 9, scope: !890)
!901 = !DILocation(line: 461, column: 13, scope: !902)
!902 = distinct !DILexicalBlock(scope: !890, file: !30, line: 461, column: 13)
!903 = !DILocation(line: 461, column: 44, scope: !902)
!904 = !DILocation(line: 461, column: 50, scope: !902, atomGroup: 7, atomRank: 2)
!905 = !DILocation(line: 461, column: 50, scope: !902, atomGroup: 7, atomRank: 1)
!906 = !DILocation(line: 462, column: 13, scope: !907)
!907 = distinct !DILexicalBlock(scope: !902, file: !30, line: 461, column: 56)
!908 = !DILocation(line: 463, column: 17, scope: !909)
!909 = distinct !DILexicalBlock(scope: !907, file: !30, line: 463, column: 17)
!910 = !DILocation(line: 463, column: 40, scope: !909)
!911 = !DILocation(line: 463, column: 40, scope: !909, atomGroup: 8, atomRank: 2)
!912 = !DILocation(line: 463, column: 40, scope: !909, atomGroup: 8, atomRank: 1)
!913 = !DILocation(line: 464, column: 17, scope: !914)
!914 = distinct !DILexicalBlock(scope: !909, file: !30, line: 463, column: 51)
!915 = !DILocation(line: 465, column: 13, scope: !914)
!916 = !DILocation(line: 468, column: 1, scope: !872, atomGroup: 9, atomRank: 1)
!917 = distinct !DISubprogram(name: "BtlAct_MoveHandler", scope: !30, file: !30, line: 478, type: !31, scopeLine: 478, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !918, keyInstructions: true)
!918 = !{!919, !920, !921, !922, !923, !924, !925, !926, !927, !931, !932, !936}
!919 = !DILocalVariable(name: "chr", arg: 1, scope: !917, file: !30, line: 478, type: !33)
!920 = !DILocalVariable(name: "phase", arg: 2, scope: !917, file: !30, line: 478, type: !16)
!921 = !DILocalVariable(name: "motion", scope: !917, file: !30, line: 479, type: !16)
!922 = !DILocalVariable(name: "subNeg", scope: !917, file: !30, line: 480, type: !16)
!923 = !DILocalVariable(name: "subPos", scope: !917, file: !30, line: 481, type: !16)
!924 = !DILocalVariable(name: "pitchMode", scope: !917, file: !30, line: 482, type: !16)
!925 = !DILocalVariable(name: "speed", scope: !917, file: !30, line: 483, type: !19)
!926 = !DILocalVariable(name: "side", scope: !917, file: !30, line: 484, type: !19)
!927 = !DILocalVariable(name: "__r2l39", scope: !928, file: !30, line: 501, type: !16)
!928 = distinct !DILexicalBlock(scope: !929, file: !30, line: 501, column: 18)
!929 = distinct !DILexicalBlock(scope: !930, file: !30, line: 500, column: 21)
!930 = distinct !DILexicalBlock(scope: !917, file: !30, line: 500, column: 9)
!931 = !DILocalVariable(name: "__r2l40", scope: !928, file: !30, line: 501, type: !33)
!932 = !DILocalVariable(name: "__r2l41", scope: !933, file: !30, line: 571, type: !16)
!933 = distinct !DILexicalBlock(scope: !934, file: !30, line: 571, column: 10)
!934 = distinct !DILexicalBlock(scope: !935, file: !30, line: 564, column: 21)
!935 = distinct !DILexicalBlock(scope: !917, file: !30, line: 564, column: 9)
!936 = !DILocalVariable(name: "__r2l42", scope: !933, file: !30, line: 571, type: !33)
!937 = !DILocation(line: 0, scope: !917)
!938 = !DILocation(line: 486, column: 15, scope: !939, atomGroup: 1, atomRank: 1)
!939 = distinct !DILexicalBlock(scope: !917, file: !30, line: 486, column: 9)
!940 = !DILocation(line: 488, column: 14, scope: !941)
!941 = distinct !DILexicalBlock(scope: !942, file: !30, line: 488, column: 13)
!942 = distinct !DILexicalBlock(scope: !939, file: !30, line: 486, column: 21)
!943 = !DILocation(line: 488, column: 14, scope: !941, atomGroup: 3, atomRank: 2)
!944 = !DILocation(line: 488, column: 13, scope: !941, atomGroup: 3, atomRank: 1)
!945 = !DILocation(line: 489, column: 17, scope: !946)
!946 = distinct !DILexicalBlock(scope: !947, file: !30, line: 489, column: 17)
!947 = distinct !DILexicalBlock(scope: !941, file: !30, line: 488, column: 36)
!948 = !DILocation(line: 489, column: 17, scope: !946, atomGroup: 4, atomRank: 2)
!949 = !DILocation(line: 489, column: 17, scope: !946, atomGroup: 4, atomRank: 1)
!950 = !DILocation(line: 490, column: 22, scope: !951)
!951 = distinct !DILexicalBlock(scope: !952, file: !30, line: 490, column: 21)
!952 = distinct !DILexicalBlock(scope: !946, file: !30, line: 489, column: 45)
!953 = !DILocation(line: 490, column: 22, scope: !951, atomGroup: 5, atomRank: 2)
!954 = !DILocation(line: 490, column: 21, scope: !951, atomGroup: 5, atomRank: 1)
!955 = !DILocation(line: 0, scope: !942)
!956 = !DILocation(line: 495, column: 9, scope: !942)
!957 = !DILocation(line: 496, column: 13, scope: !958)
!958 = distinct !DILexicalBlock(scope: !942, file: !30, line: 496, column: 13)
!959 = !DILocation(line: 496, column: 13, scope: !958, atomGroup: 7, atomRank: 2)
!960 = !DILocation(line: 496, column: 13, scope: !958, atomGroup: 7, atomRank: 1)
!961 = !DILocation(line: 497, column: 13, scope: !962)
!962 = distinct !DILexicalBlock(scope: !958, file: !30, line: 496, column: 42)
!963 = !DILocation(line: 498, column: 9, scope: !962)
!964 = !DILocation(line: 501, column: 43, scope: !928, atomGroup: 10, atomRank: 2)
!965 = !DILocation(line: 0, scope: !928)
!966 = !DILocation(line: 501, column: 102, scope: !928, atomGroup: 9, atomRank: 2)
!967 = !DILocation(line: 504, column: 17, scope: !929, atomGroup: 14, atomRank: 2)
!968 = !DILocation(line: 504, column: 9, scope: !929, atomGroup: 14, atomRank: 1)
!969 = !DILocation(line: 506, column: 17, scope: !970)
!970 = distinct !DILexicalBlock(scope: !929, file: !30, line: 504, column: 37)
!971 = !DILocation(line: 509, column: 17, scope: !970, atomGroup: 17, atomRank: 1)
!972 = !DILocation(line: 511, column: 17, scope: !970)
!973 = !DILocation(line: 514, column: 17, scope: !970, atomGroup: 20, atomRank: 1)
!974 = !DILocation(line: 516, column: 17, scope: !970)
!975 = !DILocation(line: 521, column: 25, scope: !976, atomGroup: 24, atomRank: 1)
!976 = distinct !DILexicalBlock(scope: !929, file: !30, line: 521, column: 13)
!977 = !DILocation(line: 0, scope: !929)
!978 = !DILocation(line: 522, column: 30, scope: !979)
!979 = distinct !DILexicalBlock(scope: !976, file: !30, line: 521, column: 41)
!980 = !DILocation(line: 522, column: 20, scope: !979, atomGroup: 26, atomRank: 2)
!981 = !DILocation(line: 523, column: 24, scope: !982, atomGroup: 27, atomRank: 2)
!982 = distinct !DILexicalBlock(scope: !979, file: !30, line: 523, column: 17)
!983 = !DILocation(line: 523, column: 24, scope: !982, atomGroup: 27, atomRank: 1)
!984 = !DILocation(line: 524, column: 17, scope: !985)
!985 = distinct !DILexicalBlock(scope: !982, file: !30, line: 523, column: 32)
!986 = !DILocation(line: 525, column: 17, scope: !985)
!987 = !DILocation(line: 526, column: 13, scope: !985)
!988 = !DILocation(line: 527, column: 40, scope: !989)
!989 = distinct !DILexicalBlock(scope: !982, file: !30, line: 526, column: 20)
!990 = !DILocation(line: 527, column: 17, scope: !989)
!991 = !DILocation(line: 528, column: 17, scope: !989)
!992 = !DILocation(line: 532, column: 13, scope: !993)
!993 = distinct !DILexicalBlock(scope: !929, file: !30, line: 532, column: 13)
!994 = !DILocation(line: 532, column: 13, scope: !993, atomGroup: 29, atomRank: 2)
!995 = !DILocation(line: 532, column: 13, scope: !993, atomGroup: 29, atomRank: 1)
!996 = !DILocation(line: 533, column: 17, scope: !997)
!997 = distinct !DILexicalBlock(scope: !998, file: !30, line: 533, column: 17)
!998 = distinct !DILexicalBlock(scope: !993, file: !30, line: 532, column: 41)
!999 = !DILocation(line: 533, column: 17, scope: !997, atomGroup: 30, atomRank: 2)
!1000 = !DILocation(line: 533, column: 17, scope: !997, atomGroup: 30, atomRank: 1)
!1001 = !DILocation(line: 537, column: 9, scope: !929)
!1002 = !DILocation(line: 538, column: 9, scope: !929)
!1003 = !DILocation(line: 539, column: 9, scope: !929)
!1004 = !DILocation(line: 540, column: 9, scope: !929)
!1005 = !DILocation(line: 541, column: 9, scope: !929)
!1006 = !DILocation(line: 542, column: 9, scope: !929)
!1007 = !DILocation(line: 543, column: 9, scope: !929)
!1008 = !DILocation(line: 544, column: 13, scope: !1009)
!1009 = distinct !DILexicalBlock(scope: !929, file: !30, line: 544, column: 13)
!1010 = !DILocation(line: 544, column: 13, scope: !1009, atomGroup: 32, atomRank: 2)
!1011 = !DILocation(line: 544, column: 13, scope: !1009, atomGroup: 32, atomRank: 1)
!1012 = !DILocation(line: 545, column: 17, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !1014, file: !30, line: 545, column: 17)
!1014 = distinct !DILexicalBlock(scope: !1009, file: !30, line: 544, column: 41)
!1015 = !DILocation(line: 545, column: 17, scope: !1013, atomGroup: 33, atomRank: 2)
!1016 = !DILocation(line: 545, column: 17, scope: !1013, atomGroup: 33, atomRank: 1)
!1017 = !DILocation(line: 546, column: 17, scope: !1018)
!1018 = distinct !DILexicalBlock(scope: !1013, file: !30, line: 545, column: 45)
!1019 = !DILocation(line: 547, column: 13, scope: !1018)
!1020 = !DILocation(line: 549, column: 13, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !929, file: !30, line: 549, column: 13)
!1022 = !DILocation(line: 549, column: 44, scope: !1021)
!1023 = !DILocation(line: 549, column: 50, scope: !1021, atomGroup: 34, atomRank: 2)
!1024 = !DILocation(line: 549, column: 50, scope: !1021, atomGroup: 34, atomRank: 1)
!1025 = !DILocation(line: 550, column: 13, scope: !1026)
!1026 = distinct !DILexicalBlock(scope: !1021, file: !30, line: 549, column: 56)
!1027 = !DILocation(line: 551, column: 9, scope: !1026)
!1028 = !DILocation(line: 552, column: 13, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !929, file: !30, line: 552, column: 13)
!1030 = !DILocation(line: 552, column: 32, scope: !1029, atomGroup: 35, atomRank: 2)
!1031 = !DILocation(line: 552, column: 32, scope: !1029, atomGroup: 35, atomRank: 1)
!1032 = !DILocation(line: 553, column: 17, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !30, line: 553, column: 17)
!1034 = distinct !DILexicalBlock(scope: !1029, file: !30, line: 552, column: 42)
!1035 = !DILocation(line: 553, column: 17, scope: !1033, atomGroup: 36, atomRank: 2)
!1036 = !DILocation(line: 553, column: 17, scope: !1033, atomGroup: 36, atomRank: 1)
!1037 = !DILocation(line: 554, column: 17, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1033, file: !30, line: 553, column: 46)
!1039 = !DILocation(line: 555, column: 13, scope: !1038)
!1040 = !DILocation(line: 556, column: 21, scope: !1041)
!1041 = distinct !DILexicalBlock(scope: !1029, file: !30, line: 556, column: 20)
!1042 = !DILocation(line: 556, column: 21, scope: !1041, atomGroup: 37, atomRank: 2)
!1043 = !DILocation(line: 556, column: 20, scope: !1041, atomGroup: 37, atomRank: 1)
!1044 = !DILocation(line: 557, column: 18, scope: !1045)
!1045 = distinct !DILexicalBlock(scope: !1046, file: !30, line: 557, column: 17)
!1046 = distinct !DILexicalBlock(scope: !1041, file: !30, line: 556, column: 43)
!1047 = !DILocation(line: 557, column: 18, scope: !1045, atomGroup: 38, atomRank: 2)
!1048 = !DILocation(line: 557, column: 17, scope: !1045, atomGroup: 38, atomRank: 1)
!1049 = !DILocation(line: 558, column: 22, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1051, file: !30, line: 558, column: 21)
!1051 = distinct !DILexicalBlock(scope: !1045, file: !30, line: 557, column: 47)
!1052 = !DILocation(line: 558, column: 22, scope: !1050, atomGroup: 39, atomRank: 2)
!1053 = !DILocation(line: 558, column: 21, scope: !1050, atomGroup: 39, atomRank: 1)
!1054 = !DILocation(line: 559, column: 21, scope: !1055)
!1055 = distinct !DILexicalBlock(scope: !1050, file: !30, line: 558, column: 50)
!1056 = !DILocation(line: 560, column: 17, scope: !1055)
!1057 = !DILocation(line: 565, column: 13, scope: !1058)
!1058 = distinct !DILexicalBlock(scope: !934, file: !30, line: 565, column: 13)
!1059 = !DILocation(line: 565, column: 13, scope: !1058, atomGroup: 41, atomRank: 2)
!1060 = !DILocation(line: 565, column: 13, scope: !1058, atomGroup: 41, atomRank: 1)
!1061 = !DILocation(line: 566, column: 13, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1058, file: !30, line: 565, column: 45)
!1063 = !DILocation(line: 567, column: 9, scope: !1062)
!1064 = !DILocation(line: 568, column: 9, scope: !934)
!1065 = !DILocation(line: 569, column: 9, scope: !934)
!1066 = !DILocation(line: 570, column: 9, scope: !934)
!1067 = !DILocation(line: 571, column: 35, scope: !933, atomGroup: 42, atomRank: 2)
!1068 = !DILocation(line: 0, scope: !933)
!1069 = !DILocation(line: 571, column: 88, scope: !933)
!1070 = !DILocation(line: 572, column: 5, scope: !934)
!1071 = !DILocation(line: 573, column: 1, scope: !917, atomGroup: 44, atomRank: 1)
!1072 = !DISubprogram(name: "BtlMoveParam_GetSpeed", scope: !30, file: !30, line: 470, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1073 = !DISubroutineType(types: !1074)
!1074 = !{!19, !33, !16}
!1075 = !DISubprogram(name: "BtlAct_GetRotYRelCam", scope: !30, file: !30, line: 80, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1076 = !DISubprogram(name: "BtlAnim_SetUnkC8C", scope: !30, file: !30, line: 89, type: !598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1077 = !DISubprogram(name: "BtlAnim_PlaySub", scope: !30, file: !30, line: 88, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1078 = !DISubprogram(name: "BtlMove_RequestOrbit", scope: !30, file: !30, line: 112, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1079 = distinct !DISubprogram(name: "BtlAct_CloseMoveHandler", scope: !30, file: !30, line: 580, type: !31, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1080, keyInstructions: true)
!1080 = !{!1081, !1082, !1083, !1084, !1085, !1086, !1087, !1093, !1094, !1095, !1097, !1098, !1100, !1101, !1102, !1104, !1105, !1106, !1107, !1113, !1114, !1115, !1119}
!1081 = !DILocalVariable(name: "chr", arg: 1, scope: !1079, file: !30, line: 580, type: !33)
!1082 = !DILocalVariable(name: "phase", arg: 2, scope: !1079, file: !30, line: 580, type: !16)
!1083 = !DILocalVariable(name: "lean", scope: !1079, file: !30, line: 581, type: !18)
!1084 = !DILocalVariable(name: "motion", scope: !1079, file: !30, line: 582, type: !16)
!1085 = !DILocalVariable(name: "dir", scope: !1079, file: !30, line: 583, type: !19)
!1086 = !DILocalVariable(name: "speed", scope: !1079, file: !30, line: 584, type: !19)
!1087 = !DILocalVariable(name: "__r2l43", scope: !1088, file: !30, line: 619, type: !20)
!1088 = distinct !DILexicalBlock(scope: !1089, file: !30, line: 619, column: 22)
!1089 = distinct !DILexicalBlock(scope: !1090, file: !30, line: 608, column: 42)
!1090 = distinct !DILexicalBlock(scope: !1091, file: !30, line: 608, column: 13)
!1091 = distinct !DILexicalBlock(scope: !1092, file: !30, line: 602, column: 21)
!1092 = distinct !DILexicalBlock(scope: !1079, file: !30, line: 602, column: 9)
!1093 = !DILocalVariable(name: "__r2l44", scope: !1088, file: !30, line: 619, type: !19)
!1094 = !DILocalVariable(name: "__r2l45", scope: !1088, file: !30, line: 619, type: !19)
!1095 = !DILocalVariable(name: "__r2l134", scope: !1096, file: !30, line: 629, type: !20)
!1096 = distinct !DILexicalBlock(scope: !1091, file: !30, line: 629, column: 18)
!1097 = !DILocalVariable(name: "__r2l135", scope: !1096, file: !30, line: 629, type: !19)
!1098 = !DILocalVariable(name: "__r2l46", scope: !1099, file: !30, line: 629, type: !17)
!1099 = distinct !DILexicalBlock(scope: !1096, file: !30, line: 629, column: 85)
!1100 = !DILocalVariable(name: "__r2l47", scope: !1099, file: !30, line: 629, type: !33)
!1101 = !DILocalVariable(name: "__r2l136", scope: !1096, file: !30, line: 629, type: !33)
!1102 = !DILocalVariable(name: "__r2l48", scope: !1103, file: !30, line: 630, type: !20)
!1103 = distinct !DILexicalBlock(scope: !1091, file: !30, line: 630, column: 10)
!1104 = !DILocalVariable(name: "__r2l49", scope: !1103, file: !30, line: 630, type: !19)
!1105 = !DILocalVariable(name: "__r2l50", scope: !1103, file: !30, line: 630, type: !17)
!1106 = !DILocalVariable(name: "__r2l51", scope: !1103, file: !30, line: 630, type: !33)
!1107 = !DILocalVariable(name: "__r2l52", scope: !1108, file: !30, line: 640, type: !20)
!1108 = distinct !DILexicalBlock(scope: !1109, file: !30, line: 640, column: 18)
!1109 = distinct !DILexicalBlock(scope: !1110, file: !30, line: 639, column: 46)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !30, line: 639, column: 17)
!1111 = distinct !DILexicalBlock(scope: !1112, file: !30, line: 638, column: 42)
!1112 = distinct !DILexicalBlock(scope: !1091, file: !30, line: 638, column: 13)
!1113 = !DILocalVariable(name: "__r2l53", scope: !1108, file: !30, line: 640, type: !17)
!1114 = !DILocalVariable(name: "__r2l54", scope: !1108, file: !30, line: 640, type: !33)
!1115 = !DILocalVariable(name: "__r2l55", scope: !1116, file: !30, line: 657, type: !16)
!1116 = distinct !DILexicalBlock(scope: !1117, file: !30, line: 657, column: 10)
!1117 = distinct !DILexicalBlock(scope: !1118, file: !30, line: 650, column: 21)
!1118 = distinct !DILexicalBlock(scope: !1079, file: !30, line: 650, column: 9)
!1119 = !DILocalVariable(name: "__r2l56", scope: !1116, file: !30, line: 657, type: !33)
!1120 = !DILocation(line: 0, scope: !1079)
!1121 = !DILocation(line: 581, column: 57, scope: !1079, atomGroup: 1, atomRank: 3)
!1122 = !DILocation(line: 581, column: 33, scope: !1079, atomGroup: 1, atomRank: 2)
!1123 = !DILocation(line: 586, column: 15, scope: !1124, atomGroup: 2, atomRank: 1)
!1124 = distinct !DILexicalBlock(scope: !1079, file: !30, line: 586, column: 9)
!1125 = !DILocation(line: 588, column: 15, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1127, file: !30, line: 588, column: 13)
!1127 = distinct !DILexicalBlock(scope: !1124, file: !30, line: 586, column: 21)
!1128 = !DILocation(line: 588, column: 39, scope: !1126, atomGroup: 4, atomRank: 2)
!1129 = !DILocation(line: 588, column: 13, scope: !1126, atomGroup: 4, atomRank: 1)
!1130 = !DILocation(line: 591, column: 14, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1127, file: !30, line: 591, column: 13)
!1132 = !DILocation(line: 591, column: 14, scope: !1131, atomGroup: 6, atomRank: 2)
!1133 = !DILocation(line: 591, column: 13, scope: !1131, atomGroup: 6, atomRank: 1)
!1134 = !DILocation(line: 592, column: 17, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1136, file: !30, line: 592, column: 17)
!1136 = distinct !DILexicalBlock(scope: !1131, file: !30, line: 591, column: 36)
!1137 = !DILocation(line: 592, column: 17, scope: !1135, atomGroup: 7, atomRank: 2)
!1138 = !DILocation(line: 592, column: 17, scope: !1135, atomGroup: 7, atomRank: 1)
!1139 = !DILocation(line: 593, column: 22, scope: !1140)
!1140 = distinct !DILexicalBlock(scope: !1141, file: !30, line: 593, column: 21)
!1141 = distinct !DILexicalBlock(scope: !1135, file: !30, line: 592, column: 45)
!1142 = !DILocation(line: 593, column: 22, scope: !1140, atomGroup: 8, atomRank: 2)
!1143 = !DILocation(line: 593, column: 21, scope: !1140, atomGroup: 8, atomRank: 1)
!1144 = !DILocation(line: 0, scope: !1127)
!1145 = !DILocation(line: 598, column: 9, scope: !1127)
!1146 = !DILocation(line: 599, column: 9, scope: !1127)
!1147 = !DILocation(line: 600, column: 27, scope: !1127)
!1148 = !DILocation(line: 600, column: 17, scope: !1127, atomGroup: 10, atomRank: 2)
!1149 = !DILocation(line: 600, column: 15, scope: !1127, atomGroup: 10, atomRank: 1)
!1150 = !DILocation(line: 602, column: 15, scope: !1092, atomGroup: 11, atomRank: 1)
!1151 = !DILocation(line: 603, column: 13, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1091, file: !30, line: 603, column: 13)
!1153 = !DILocation(line: 603, column: 13, scope: !1152, atomGroup: 12, atomRank: 2)
!1154 = !DILocation(line: 603, column: 13, scope: !1152, atomGroup: 12, atomRank: 1)
!1155 = !DILocation(line: 604, column: 17, scope: !1156)
!1156 = distinct !DILexicalBlock(scope: !1157, file: !30, line: 604, column: 17)
!1157 = distinct !DILexicalBlock(scope: !1152, file: !30, line: 603, column: 41)
!1158 = !DILocation(line: 604, column: 17, scope: !1156, atomGroup: 13, atomRank: 2)
!1159 = !DILocation(line: 604, column: 17, scope: !1156, atomGroup: 13, atomRank: 1)
!1160 = !DILocation(line: 605, column: 17, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1156, file: !30, line: 604, column: 45)
!1162 = !DILocation(line: 606, column: 13, scope: !1161)
!1163 = !DILocation(line: 608, column: 13, scope: !1090)
!1164 = !DILocation(line: 608, column: 32, scope: !1090, atomGroup: 14, atomRank: 2)
!1165 = !DILocation(line: 608, column: 32, scope: !1090, atomGroup: 14, atomRank: 1)
!1166 = !DILocation(line: 609, column: 19, scope: !1089, atomGroup: 15, atomRank: 2)
!1167 = !DILocation(line: 610, column: 40, scope: !1168, atomGroup: 16, atomRank: 1)
!1168 = distinct !DILexicalBlock(scope: !1089, file: !30, line: 610, column: 17)
!1169 = !DILocation(line: 0, scope: !1168)
!1170 = !DILocation(line: 611, column: 40, scope: !1171, atomGroup: 18, atomRank: 2)
!1171 = distinct !DILexicalBlock(scope: !1172, file: !30, line: 611, column: 21)
!1172 = distinct !DILexicalBlock(scope: !1168, file: !30, line: 610, column: 64)
!1173 = !DILocation(line: 611, column: 40, scope: !1171, atomGroup: 18, atomRank: 1)
!1174 = !DILocation(line: 615, column: 40, scope: !1175, atomGroup: 19, atomRank: 2)
!1175 = distinct !DILexicalBlock(scope: !1176, file: !30, line: 615, column: 21)
!1176 = distinct !DILexicalBlock(scope: !1168, file: !30, line: 614, column: 20)
!1177 = !DILocation(line: 615, column: 40, scope: !1175, atomGroup: 19, atomRank: 1)
!1178 = !DILocation(line: 619, column: 86, scope: !1088, atomGroup: 22, atomRank: 2)
!1179 = !DILocation(line: 0, scope: !1088)
!1180 = !DILocation(line: 619, column: 126, scope: !1088, atomGroup: 23, atomRank: 2)
!1181 = !DILocation(line: 619, column: 134, scope: !1088, atomGroup: 20, atomRank: 2)
!1182 = !DILocation(line: 619, column: 19, scope: !1089, atomGroup: 20, atomRank: 1)
!1183 = !DILocation(line: 620, column: 24, scope: !1184, atomGroup: 24, atomRank: 2)
!1184 = distinct !DILexicalBlock(scope: !1089, file: !30, line: 620, column: 17)
!1185 = !DILocation(line: 620, column: 24, scope: !1184, atomGroup: 24, atomRank: 1)
!1186 = !DILocation(line: 0, scope: !1184)
!1187 = !DILocation(line: 628, column: 9, scope: !1091)
!1188 = !DILocation(line: 0, scope: !1096)
!1189 = !DILocation(line: 629, column: 110, scope: !1099)
!1190 = !DILocation(line: 629, column: 138, scope: !1099, atomGroup: 28, atomRank: 2)
!1191 = !DILocation(line: 0, scope: !1099)
!1192 = !DILocation(line: 629, column: 173, scope: !1099, atomGroup: 27, atomRank: 2)
!1193 = !DILocation(line: 629, column: 249, scope: !1096, atomGroup: 25, atomRank: 2)
!1194 = !DILocation(line: 0, scope: !1103)
!1195 = !DILocation(line: 630, column: 105, scope: !1103)
!1196 = !DILocation(line: 630, column: 132, scope: !1103, atomGroup: 33, atomRank: 3)
!1197 = !DILocation(line: 630, column: 132, scope: !1103, atomGroup: 33, atomRank: 2)
!1198 = !DILocation(line: 630, column: 168, scope: !1103)
!1199 = !DILocation(line: 631, column: 9, scope: !1091)
!1200 = !DILocation(line: 632, column: 9, scope: !1091)
!1201 = !DILocation(line: 633, column: 9, scope: !1091)
!1202 = !DILocation(line: 634, column: 9, scope: !1091)
!1203 = !DILocation(line: 635, column: 13, scope: !1204)
!1204 = distinct !DILexicalBlock(scope: !1091, file: !30, line: 635, column: 13)
!1205 = !DILocation(line: 635, column: 44, scope: !1204)
!1206 = !DILocation(line: 635, column: 50, scope: !1204, atomGroup: 35, atomRank: 2)
!1207 = !DILocation(line: 635, column: 50, scope: !1204, atomGroup: 35, atomRank: 1)
!1208 = !DILocation(line: 636, column: 13, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1204, file: !30, line: 635, column: 56)
!1210 = !DILocation(line: 637, column: 9, scope: !1209)
!1211 = !DILocation(line: 638, column: 13, scope: !1112)
!1212 = !DILocation(line: 638, column: 32, scope: !1112, atomGroup: 36, atomRank: 2)
!1213 = !DILocation(line: 638, column: 32, scope: !1112, atomGroup: 36, atomRank: 1)
!1214 = !DILocation(line: 639, column: 17, scope: !1110)
!1215 = !DILocation(line: 639, column: 17, scope: !1110, atomGroup: 37, atomRank: 2)
!1216 = !DILocation(line: 639, column: 17, scope: !1110, atomGroup: 37, atomRank: 1)
!1217 = !DILocation(line: 0, scope: !1108)
!1218 = !DILocation(line: 640, column: 83, scope: !1108)
!1219 = !DILocation(line: 640, column: 107, scope: !1108)
!1220 = !DILocation(line: 640, column: 82, scope: !1108, atomGroup: 39, atomRank: 2)
!1221 = !DILocation(line: 640, column: 156, scope: !1108)
!1222 = !DILocation(line: 641, column: 13, scope: !1109)
!1223 = !DILocation(line: 642, column: 21, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !1112, file: !30, line: 642, column: 20)
!1225 = !DILocation(line: 642, column: 21, scope: !1224, atomGroup: 41, atomRank: 2)
!1226 = !DILocation(line: 642, column: 20, scope: !1224, atomGroup: 41, atomRank: 1)
!1227 = !DILocation(line: 643, column: 18, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1229, file: !30, line: 643, column: 17)
!1229 = distinct !DILexicalBlock(scope: !1224, file: !30, line: 642, column: 43)
!1230 = !DILocation(line: 643, column: 18, scope: !1228, atomGroup: 42, atomRank: 2)
!1231 = !DILocation(line: 643, column: 17, scope: !1228, atomGroup: 42, atomRank: 1)
!1232 = !DILocation(line: 644, column: 22, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1234, file: !30, line: 644, column: 21)
!1234 = distinct !DILexicalBlock(scope: !1228, file: !30, line: 643, column: 47)
!1235 = !DILocation(line: 644, column: 22, scope: !1233, atomGroup: 43, atomRank: 2)
!1236 = !DILocation(line: 644, column: 21, scope: !1233, atomGroup: 43, atomRank: 1)
!1237 = !DILocation(line: 645, column: 21, scope: !1238)
!1238 = distinct !DILexicalBlock(scope: !1233, file: !30, line: 644, column: 50)
!1239 = !DILocation(line: 646, column: 17, scope: !1238)
!1240 = !DILocation(line: 651, column: 13, scope: !1241)
!1241 = distinct !DILexicalBlock(scope: !1117, file: !30, line: 651, column: 13)
!1242 = !DILocation(line: 651, column: 13, scope: !1241, atomGroup: 45, atomRank: 2)
!1243 = !DILocation(line: 651, column: 13, scope: !1241, atomGroup: 45, atomRank: 1)
!1244 = !DILocation(line: 652, column: 13, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1241, file: !30, line: 651, column: 45)
!1246 = !DILocation(line: 653, column: 9, scope: !1245)
!1247 = !DILocation(line: 654, column: 9, scope: !1117)
!1248 = !DILocation(line: 655, column: 9, scope: !1117)
!1249 = !DILocation(line: 656, column: 9, scope: !1117)
!1250 = !DILocation(line: 657, column: 35, scope: !1116, atomGroup: 46, atomRank: 2)
!1251 = !DILocation(line: 0, scope: !1116)
!1252 = !DILocation(line: 657, column: 88, scope: !1116)
!1253 = !DILocation(line: 659, column: 15, scope: !1254, atomGroup: 48, atomRank: 1)
!1254 = distinct !DILexicalBlock(scope: !1079, file: !30, line: 659, column: 9)
!1255 = !DILocation(line: 660, column: 13, scope: !1256)
!1256 = distinct !DILexicalBlock(scope: !1257, file: !30, line: 660, column: 13)
!1257 = distinct !DILexicalBlock(scope: !1254, file: !30, line: 659, column: 21)
!1258 = !DILocation(line: 660, column: 38, scope: !1256, atomGroup: 49, atomRank: 2)
!1259 = !DILocation(line: 660, column: 38, scope: !1256, atomGroup: 49, atomRank: 1)
!1260 = !DILocation(line: 661, column: 20, scope: !1261, atomGroup: 50, atomRank: 2)
!1261 = distinct !DILexicalBlock(scope: !1256, file: !30, line: 660, column: 47)
!1262 = !DILocation(line: 661, column: 13, scope: !1261, atomGroup: 50, atomRank: 1)
!1263 = !DILocation(line: 664, column: 1, scope: !1079, atomGroup: 51, atomRank: 1)
!1264 = !DISubprogram(name: "BtlInput_GetStickY", scope: !30, file: !30, line: 62, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1265 = !DISubprogram(name: "BtlMove_SetDirection", scope: !30, file: !30, line: 104, type: !216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1266 = !DISubprogram(name: "BtlAct_GetVelDirRelCam", scope: !30, file: !30, line: 81, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1267 = !DISubprogram(name: "BtlAnim_RequestKeep", scope: !30, file: !30, line: 87, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubprogram(name: "BtlUtil_ApproachF", scope: !30, file: !30, line: 118, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubroutineType(types: !1270)
!1270 = !{!19, !19, !19, !19}
!1271 = !DISubprogram(name: "BtlAct_ScaleSpeedByApproach", scope: !30, file: !30, line: 82, type: !1272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{!19, !33, !19, !19}
!1274 = !DISubprogram(name: "BtlAct_GetRequested", scope: !30, file: !30, line: 72, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1275 = !DISubprogram(name: "BtlMove_TurnYawRet", linkageName: "BtlMove_TurnYaw", scope: !30, file: !30, line: 471, type: !1276, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1276 = !DISubroutineType(types: !1277)
!1277 = !{!16, !33, !16, !19}
!1278 = distinct !DISubprogram(name: "BtlAct_DashMoveHandler", scope: !30, file: !30, line: 673, type: !31, scopeLine: 673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1279, keyInstructions: true)
!1279 = !{!1280, !1281, !1282, !1283, !1284, !1285, !1286, !1287, !1288, !1289, !1290, !1291, !1292, !1298, !1299, !1301, !1302, !1306, !1307, !1313, !1314, !1321, !1322, !1326}
!1280 = !DILocalVariable(name: "chr", arg: 1, scope: !1278, file: !30, line: 673, type: !33)
!1281 = !DILocalVariable(name: "phase", arg: 2, scope: !1278, file: !30, line: 673, type: !16)
!1282 = !DILocalVariable(name: "subNeg", scope: !1278, file: !30, line: 674, type: !16)
!1283 = !DILocalVariable(name: "subPos", scope: !1278, file: !30, line: 675, type: !16)
!1284 = !DILocalVariable(name: "moving", scope: !1278, file: !30, line: 676, type: !16)
!1285 = !DILocalVariable(name: "pitchMode", scope: !1278, file: !30, line: 677, type: !16)
!1286 = !DILocalVariable(name: "resume", scope: !1278, file: !30, line: 678, type: !16)
!1287 = !DILocalVariable(name: "queued", scope: !1278, file: !30, line: 679, type: !16)
!1288 = !DILocalVariable(name: "ratio", scope: !1278, file: !30, line: 680, type: !19)
!1289 = !DILocalVariable(name: "speed", scope: !1278, file: !30, line: 681, type: !19)
!1290 = !DILocalVariable(name: "side", scope: !1278, file: !30, line: 682, type: !19)
!1291 = !DILocalVariable(name: "toward", scope: !1278, file: !30, line: 683, type: !19)
!1292 = !DILocalVariable(name: "__r2l57", scope: !1293, file: !30, line: 776, type: !17)
!1293 = distinct !DILexicalBlock(scope: !1294, file: !30, line: 776, column: 22)
!1294 = distinct !DILexicalBlock(scope: !1295, file: !30, line: 775, column: 21)
!1295 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 775, column: 13)
!1296 = distinct !DILexicalBlock(scope: !1297, file: !30, line: 709, column: 21)
!1297 = distinct !DILexicalBlock(scope: !1278, file: !30, line: 709, column: 9)
!1298 = !DILocalVariable(name: "__r2l58", scope: !1293, file: !30, line: 776, type: !33)
!1299 = !DILocalVariable(name: "__r2l59", scope: !1300, file: !30, line: 777, type: !19)
!1300 = distinct !DILexicalBlock(scope: !1294, file: !30, line: 777, column: 14)
!1301 = !DILocalVariable(name: "__r2l60", scope: !1300, file: !30, line: 777, type: !33)
!1302 = !DILocalVariable(name: "__r2l61", scope: !1303, file: !30, line: 793, type: !19)
!1303 = distinct !DILexicalBlock(scope: !1304, file: !30, line: 793, column: 14)
!1304 = distinct !DILexicalBlock(scope: !1305, file: !30, line: 792, column: 30)
!1305 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 792, column: 13)
!1306 = !DILocalVariable(name: "__r2l62", scope: !1303, file: !30, line: 793, type: !33)
!1307 = !DILocalVariable(name: "__r2l63", scope: !1308, file: !30, line: 818, type: !16)
!1308 = distinct !DILexicalBlock(scope: !1309, file: !30, line: 818, column: 14)
!1309 = distinct !DILexicalBlock(scope: !1310, file: !30, line: 812, column: 32)
!1310 = distinct !DILexicalBlock(scope: !1311, file: !30, line: 812, column: 13)
!1311 = distinct !DILexicalBlock(scope: !1312, file: !30, line: 811, column: 21)
!1312 = distinct !DILexicalBlock(scope: !1278, file: !30, line: 811, column: 9)
!1313 = !DILocalVariable(name: "__r2l64", scope: !1308, file: !30, line: 818, type: !33)
!1314 = !DILocalVariable(name: "__r2l65", scope: !1315, file: !30, line: 848, type: !20)
!1315 = distinct !DILexicalBlock(scope: !1316, file: !30, line: 848, column: 55)
!1316 = distinct !DILexicalBlock(scope: !1317, file: !30, line: 846, column: 57)
!1317 = distinct !DILexicalBlock(scope: !1318, file: !30, line: 846, column: 25)
!1318 = distinct !DILexicalBlock(scope: !1319, file: !30, line: 845, column: 62)
!1319 = distinct !DILexicalBlock(scope: !1320, file: !30, line: 845, column: 21)
!1320 = distinct !DILexicalBlock(scope: !1311, file: !30, line: 820, column: 37)
!1321 = !DILocalVariable(name: "__r2l66", scope: !1315, file: !30, line: 848, type: !20)
!1322 = !DILocalVariable(name: "__r2l67", scope: !1323, file: !30, line: 865, type: !16)
!1323 = distinct !DILexicalBlock(scope: !1324, file: !30, line: 865, column: 14)
!1324 = distinct !DILexicalBlock(scope: !1325, file: !30, line: 864, column: 21)
!1325 = distinct !DILexicalBlock(scope: !1311, file: !30, line: 864, column: 13)
!1326 = !DILocalVariable(name: "__r2l68", scope: !1323, file: !30, line: 865, type: !33)
!1327 = !DILocation(line: 0, scope: !1278)
!1328 = !DILocation(line: 685, column: 15, scope: !1329, atomGroup: 1, atomRank: 1)
!1329 = distinct !DILexicalBlock(scope: !1278, file: !30, line: 685, column: 9)
!1330 = !DILocation(line: 687, column: 17, scope: !1331, atomGroup: 3, atomRank: 2)
!1331 = distinct !DILexicalBlock(scope: !1329, file: !30, line: 685, column: 21)
!1332 = !DILocation(line: 687, column: 9, scope: !1331, atomGroup: 3, atomRank: 1)
!1333 = !DILocation(line: 695, column: 13, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1335, file: !30, line: 694, column: 21)
!1335 = distinct !DILexicalBlock(scope: !1331, file: !30, line: 694, column: 13)
!1336 = !DILocation(line: 696, column: 9, scope: !1334)
!1337 = !DILocation(line: 697, column: 13, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1335, file: !30, line: 696, column: 16)
!1339 = !DILocation(line: 698, column: 13, scope: !1338)
!1340 = !DILocation(line: 699, column: 13, scope: !1338)
!1341 = !DILocation(line: 700, column: 17, scope: !1342)
!1342 = distinct !DILexicalBlock(scope: !1338, file: !30, line: 700, column: 17)
!1343 = !DILocation(line: 700, column: 17, scope: !1342, atomGroup: 7, atomRank: 2)
!1344 = !DILocation(line: 700, column: 17, scope: !1342, atomGroup: 7, atomRank: 1)
!1345 = !DILocation(line: 701, column: 17, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1342, file: !30, line: 700, column: 46)
!1347 = !DILocation(line: 702, column: 13, scope: !1346)
!1348 = !DILocation(line: 702, column: 24, scope: !1349)
!1349 = distinct !DILexicalBlock(scope: !1342, file: !30, line: 702, column: 24)
!1350 = !DILocation(line: 702, column: 24, scope: !1349, atomGroup: 8, atomRank: 2)
!1351 = !DILocation(line: 702, column: 24, scope: !1349, atomGroup: 8, atomRank: 1)
!1352 = !DILocation(line: 703, column: 17, scope: !1353)
!1353 = distinct !DILexicalBlock(scope: !1349, file: !30, line: 702, column: 53)
!1354 = !DILocation(line: 704, column: 13, scope: !1353)
!1355 = !DILocation(line: 705, column: 17, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1349, file: !30, line: 704, column: 20)
!1357 = !DILocation(line: 714, column: 17, scope: !1296, atomGroup: 14, atomRank: 2)
!1358 = !DILocation(line: 714, column: 9, scope: !1296, atomGroup: 14, atomRank: 1)
!1359 = !DILocation(line: 716, column: 17, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 714, column: 37)
!1361 = !DILocation(line: 718, column: 25, scope: !1360, atomGroup: 16, atomRank: 2)
!1362 = !DILocation(line: 720, column: 17, scope: !1360, atomGroup: 18, atomRank: 1)
!1363 = !DILocation(line: 722, column: 17, scope: !1360)
!1364 = !DILocation(line: 726, column: 17, scope: !1360, atomGroup: 22, atomRank: 1)
!1365 = !DILocation(line: 728, column: 21, scope: !1366)
!1366 = distinct !DILexicalBlock(scope: !1360, file: !30, line: 728, column: 21)
!1367 = !DILocation(line: 728, column: 21, scope: !1366, atomGroup: 23, atomRank: 2)
!1368 = !DILocation(line: 728, column: 21, scope: !1366, atomGroup: 23, atomRank: 1)
!1369 = !DILocation(line: 729, column: 21, scope: !1370)
!1370 = distinct !DILexicalBlock(scope: !1366, file: !30, line: 728, column: 46)
!1371 = !DILocation(line: 729, column: 34, scope: !1370, atomGroup: 24, atomRank: 1)
!1372 = !DILocation(line: 730, column: 17, scope: !1370)
!1373 = !DILocation(line: 732, column: 41, scope: !1360)
!1374 = !DILocation(line: 732, column: 39, scope: !1360, atomGroup: 26, atomRank: 2)
!1375 = !DILocation(line: 735, column: 17, scope: !1360, atomGroup: 29, atomRank: 1)
!1376 = !DILocation(line: 737, column: 21, scope: !1377)
!1377 = distinct !DILexicalBlock(scope: !1360, file: !30, line: 737, column: 21)
!1378 = !DILocation(line: 737, column: 21, scope: !1377, atomGroup: 30, atomRank: 2)
!1379 = !DILocation(line: 737, column: 21, scope: !1377, atomGroup: 30, atomRank: 1)
!1380 = !DILocation(line: 738, column: 25, scope: !1381)
!1381 = distinct !DILexicalBlock(scope: !1382, file: !30, line: 738, column: 25)
!1382 = distinct !DILexicalBlock(scope: !1377, file: !30, line: 737, column: 41)
!1383 = !DILocation(line: 738, column: 25, scope: !1381, atomGroup: 31, atomRank: 2)
!1384 = !DILocation(line: 738, column: 25, scope: !1381, atomGroup: 31, atomRank: 1)
!1385 = !DILocation(line: 739, column: 25, scope: !1386)
!1386 = distinct !DILexicalBlock(scope: !1381, file: !30, line: 738, column: 53)
!1387 = !DILocation(line: 740, column: 21, scope: !1386)
!1388 = !DILocation(line: 742, column: 21, scope: !1389)
!1389 = distinct !DILexicalBlock(scope: !1360, file: !30, line: 742, column: 21)
!1390 = !DILocation(line: 742, column: 21, scope: !1389, atomGroup: 32, atomRank: 2)
!1391 = !DILocation(line: 742, column: 21, scope: !1389, atomGroup: 32, atomRank: 1)
!1392 = !DILocation(line: 743, column: 21, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1389, file: !30, line: 742, column: 46)
!1394 = !DILocation(line: 743, column: 34, scope: !1393, atomGroup: 33, atomRank: 1)
!1395 = !DILocation(line: 744, column: 17, scope: !1393)
!1396 = !DILocation(line: 746, column: 41, scope: !1360)
!1397 = !DILocation(line: 746, column: 39, scope: !1360, atomGroup: 35, atomRank: 2)
!1398 = !DILocation(line: 749, column: 22, scope: !1360)
!1399 = !DILocation(line: 749, column: 30, scope: !1360)
!1400 = !DILocation(line: 749, column: 30, scope: !1360, atomGroup: 38, atomRank: 2)
!1401 = !DILocation(line: 749, column: 30, scope: !1360, atomGroup: 38, atomRank: 1)
!1402 = !DILocation(line: 750, column: 17, scope: !1360, atomGroup: 39, atomRank: 1)
!1403 = !DILocation(line: 0, scope: !1296)
!1404 = !DILocation(line: 752, column: 15, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 752, column: 13)
!1406 = !DILocation(line: 752, column: 38, scope: !1405)
!1407 = !DILocation(line: 752, column: 38, scope: !1405, atomGroup: 40, atomRank: 2)
!1408 = !DILocation(line: 752, column: 13, scope: !1405, atomGroup: 40, atomRank: 1)
!1409 = !DILocation(line: 753, column: 30, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1405, file: !30, line: 752, column: 50)
!1411 = !DILocation(line: 753, column: 20, scope: !1410, atomGroup: 41, atomRank: 2)
!1412 = !DILocation(line: 754, column: 24, scope: !1413, atomGroup: 42, atomRank: 2)
!1413 = distinct !DILexicalBlock(scope: !1410, file: !30, line: 754, column: 17)
!1414 = !DILocation(line: 754, column: 24, scope: !1413, atomGroup: 42, atomRank: 1)
!1415 = !DILocation(line: 0, scope: !1413)
!1416 = !DILocation(line: 762, column: 13, scope: !1417)
!1417 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 762, column: 13)
!1418 = !DILocation(line: 762, column: 13, scope: !1417, atomGroup: 43, atomRank: 2)
!1419 = !DILocation(line: 762, column: 13, scope: !1417, atomGroup: 43, atomRank: 1)
!1420 = !DILocation(line: 764, column: 22, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1422, file: !30, line: 764, column: 21)
!1422 = distinct !DILexicalBlock(scope: !1423, file: !30, line: 763, column: 25)
!1423 = distinct !DILexicalBlock(scope: !1424, file: !30, line: 763, column: 17)
!1424 = distinct !DILexicalBlock(scope: !1417, file: !30, line: 762, column: 39)
!1425 = !DILocation(line: 764, column: 22, scope: !1421, atomGroup: 45, atomRank: 2)
!1426 = !DILocation(line: 764, column: 49, scope: !1421, atomGroup: 45, atomRank: 1)
!1427 = !DILocation(line: 764, column: 53, scope: !1421)
!1428 = !DILocation(line: 764, column: 53, scope: !1421, atomGroup: 46, atomRank: 2)
!1429 = !DILocation(line: 764, column: 49, scope: !1421, atomGroup: 46, atomRank: 1)
!1430 = !DILocation(line: 765, column: 21, scope: !1431)
!1431 = distinct !DILexicalBlock(scope: !1421, file: !30, line: 764, column: 81)
!1432 = !DILocation(line: 766, column: 17, scope: !1431)
!1433 = !DILocation(line: 770, column: 13, scope: !1434)
!1434 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 770, column: 13)
!1435 = !DILocation(line: 770, column: 13, scope: !1434, atomGroup: 48, atomRank: 2)
!1436 = !DILocation(line: 770, column: 13, scope: !1434, atomGroup: 48, atomRank: 1)
!1437 = !DILocation(line: 771, column: 17, scope: !1438)
!1438 = distinct !DILexicalBlock(scope: !1439, file: !30, line: 771, column: 17)
!1439 = distinct !DILexicalBlock(scope: !1434, file: !30, line: 770, column: 41)
!1440 = !DILocation(line: 771, column: 17, scope: !1438, atomGroup: 49, atomRank: 2)
!1441 = !DILocation(line: 771, column: 17, scope: !1438, atomGroup: 49, atomRank: 1)
!1442 = !DILocation(line: 775, column: 13, scope: !1295, atomGroup: 51, atomRank: 1)
!1443 = !DILocation(line: 776, column: 47, scope: !1293)
!1444 = !DILocation(line: 776, column: 75, scope: !1293, atomGroup: 53, atomRank: 2)
!1445 = !DILocation(line: 0, scope: !1293)
!1446 = !DILocation(line: 776, column: 110, scope: !1293, atomGroup: 52, atomRank: 2)
!1447 = !DILocation(line: 777, column: 39, scope: !1300, atomGroup: 55, atomRank: 2)
!1448 = !DILocation(line: 0, scope: !1300)
!1449 = !DILocation(line: 777, column: 103, scope: !1300)
!1450 = !DILocation(line: 778, column: 13, scope: !1294)
!1451 = !DILocation(line: 779, column: 13, scope: !1294)
!1452 = !DILocation(line: 780, column: 13, scope: !1294)
!1453 = !DILocation(line: 781, column: 13, scope: !1294)
!1454 = !DILocation(line: 782, column: 13, scope: !1294)
!1455 = !DILocation(line: 783, column: 13, scope: !1294)
!1456 = !DILocation(line: 784, column: 17, scope: !1457)
!1457 = distinct !DILexicalBlock(scope: !1294, file: !30, line: 784, column: 17)
!1458 = !DILocation(line: 784, column: 17, scope: !1457, atomGroup: 57, atomRank: 2)
!1459 = !DILocation(line: 784, column: 17, scope: !1457, atomGroup: 57, atomRank: 1)
!1460 = !DILocation(line: 785, column: 17, scope: !1461)
!1461 = distinct !DILexicalBlock(scope: !1457, file: !30, line: 784, column: 45)
!1462 = !DILocation(line: 786, column: 13, scope: !1461)
!1463 = !DILocation(line: 788, column: 13, scope: !1464)
!1464 = distinct !DILexicalBlock(scope: !1295, file: !30, line: 787, column: 16)
!1465 = !DILocation(line: 789, column: 13, scope: !1464)
!1466 = !DILocation(line: 791, column: 28, scope: !1296)
!1467 = !DILocation(line: 791, column: 18, scope: !1296, atomGroup: 58, atomRank: 2)
!1468 = !DILocation(line: 792, column: 20, scope: !1305, atomGroup: 59, atomRank: 2)
!1469 = !DILocation(line: 792, column: 20, scope: !1305, atomGroup: 59, atomRank: 1)
!1470 = !DILocation(line: 793, column: 39, scope: !1303)
!1471 = !DILocation(line: 793, column: 60, scope: !1303)
!1472 = !DILocation(line: 793, column: 66, scope: !1303)
!1473 = !DILocation(line: 793, column: 75, scope: !1303, atomGroup: 60, atomRank: 2)
!1474 = !DILocation(line: 0, scope: !1303)
!1475 = !DILocation(line: 793, column: 114, scope: !1303)
!1476 = !DILocation(line: 794, column: 9, scope: !1304)
!1477 = !DILocation(line: 795, column: 9, scope: !1296)
!1478 = !DILocation(line: 796, column: 9, scope: !1296)
!1479 = !DILocation(line: 797, column: 9, scope: !1296)
!1480 = !DILocation(line: 798, column: 9, scope: !1296)
!1481 = !DILocation(line: 799, column: 13, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 799, column: 13)
!1483 = !DILocation(line: 799, column: 44, scope: !1482)
!1484 = !DILocation(line: 799, column: 50, scope: !1482, atomGroup: 62, atomRank: 2)
!1485 = !DILocation(line: 799, column: 50, scope: !1482, atomGroup: 62, atomRank: 1)
!1486 = !DILocation(line: 800, column: 13, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1482, file: !30, line: 799, column: 56)
!1488 = !DILocation(line: 801, column: 9, scope: !1487)
!1489 = !DILocation(line: 802, column: 13, scope: !1490)
!1490 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 802, column: 13)
!1491 = !DILocation(line: 802, column: 13, scope: !1490, atomGroup: 63, atomRank: 2)
!1492 = !DILocation(line: 802, column: 13, scope: !1490, atomGroup: 63, atomRank: 1)
!1493 = !DILocation(line: 803, column: 13, scope: !1494)
!1494 = distinct !DILexicalBlock(scope: !1490, file: !30, line: 802, column: 42)
!1495 = !DILocation(line: 804, column: 9, scope: !1494)
!1496 = !DILocation(line: 805, column: 13, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1296, file: !30, line: 805, column: 13)
!1498 = !DILocation(line: 805, column: 13, scope: !1497, atomGroup: 64, atomRank: 2)
!1499 = !DILocation(line: 805, column: 13, scope: !1497, atomGroup: 64, atomRank: 1)
!1500 = !DILocation(line: 806, column: 17, scope: !1501)
!1501 = distinct !DILexicalBlock(scope: !1502, file: !30, line: 806, column: 17)
!1502 = distinct !DILexicalBlock(scope: !1497, file: !30, line: 805, column: 37)
!1503 = !DILocation(line: 806, column: 17, scope: !1501, atomGroup: 65, atomRank: 2)
!1504 = !DILocation(line: 806, column: 17, scope: !1501, atomGroup: 65, atomRank: 1)
!1505 = !DILocation(line: 807, column: 17, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1501, file: !30, line: 806, column: 46)
!1507 = !DILocation(line: 808, column: 13, scope: !1506)
!1508 = !DILocation(line: 812, column: 18, scope: !1310)
!1509 = !DILocation(line: 812, column: 13, scope: !1310)
!1510 = !DILocation(line: 812, column: 26, scope: !1310, atomGroup: 67, atomRank: 2)
!1511 = !DILocation(line: 812, column: 26, scope: !1310, atomGroup: 67, atomRank: 1)
!1512 = !DILocation(line: 813, column: 13, scope: !1309)
!1513 = !DILocation(line: 814, column: 18, scope: !1514)
!1514 = distinct !DILexicalBlock(scope: !1309, file: !30, line: 814, column: 17)
!1515 = !DILocation(line: 814, column: 18, scope: !1514, atomGroup: 68, atomRank: 2)
!1516 = !DILocation(line: 814, column: 17, scope: !1514, atomGroup: 68, atomRank: 1)
!1517 = !DILocation(line: 815, column: 17, scope: !1518)
!1518 = distinct !DILexicalBlock(scope: !1514, file: !30, line: 814, column: 41)
!1519 = !DILocation(line: 816, column: 17, scope: !1518)
!1520 = !DILocation(line: 817, column: 13, scope: !1518)
!1521 = !DILocation(line: 818, column: 39, scope: !1308, atomGroup: 69, atomRank: 2)
!1522 = !DILocation(line: 0, scope: !1308)
!1523 = !DILocation(line: 818, column: 92, scope: !1308)
!1524 = !DILocation(line: 819, column: 9, scope: !1309)
!1525 = !DILocation(line: 820, column: 17, scope: !1311, atomGroup: 71, atomRank: 2)
!1526 = !DILocation(line: 820, column: 9, scope: !1311, atomGroup: 71, atomRank: 1)
!1527 = !DILocation(line: 822, column: 21, scope: !1528)
!1528 = distinct !DILexicalBlock(scope: !1320, file: !30, line: 822, column: 21)
!1529 = !DILocation(line: 822, column: 21, scope: !1528, atomGroup: 72, atomRank: 2)
!1530 = !DILocation(line: 822, column: 21, scope: !1528, atomGroup: 72, atomRank: 1)
!1531 = !DILocation(line: 823, column: 34, scope: !1532)
!1532 = distinct !DILexicalBlock(scope: !1528, file: !30, line: 822, column: 53)
!1533 = !DILocation(line: 823, column: 34, scope: !1532, atomGroup: 73, atomRank: 2)
!1534 = !DILocation(line: 823, column: 34, scope: !1532, atomGroup: 73, atomRank: 1)
!1535 = !DILocation(line: 824, column: 17, scope: !1532)
!1536 = !DILocation(line: 827, column: 21, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1320, file: !30, line: 827, column: 21)
!1538 = !DILocation(line: 827, column: 21, scope: !1537, atomGroup: 75, atomRank: 2)
!1539 = !DILocation(line: 827, column: 21, scope: !1537, atomGroup: 75, atomRank: 1)
!1540 = !DILocation(line: 828, column: 21, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1537, file: !30, line: 827, column: 53)
!1542 = !DILocation(line: 829, column: 17, scope: !1541)
!1543 = !DILocation(line: 830, column: 21, scope: !1544)
!1544 = distinct !DILexicalBlock(scope: !1320, file: !30, line: 830, column: 21)
!1545 = !DILocation(line: 830, column: 21, scope: !1544, atomGroup: 76, atomRank: 2)
!1546 = !DILocation(line: 830, column: 21, scope: !1544, atomGroup: 76, atomRank: 1)
!1547 = !DILocation(line: 831, column: 21, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1544, file: !30, line: 830, column: 55)
!1549 = !DILocation(line: 832, column: 21, scope: !1548)
!1550 = !DILocation(line: 832, column: 42, scope: !1548)
!1551 = !DILocation(line: 832, column: 48, scope: !1548, atomGroup: 77, atomRank: 1)
!1552 = !DILocation(line: 833, column: 17, scope: !1548)
!1553 = !DILocation(line: 834, column: 21, scope: !1554)
!1554 = distinct !DILexicalBlock(scope: !1320, file: !30, line: 834, column: 21)
!1555 = !DILocation(line: 834, column: 21, scope: !1554, atomGroup: 78, atomRank: 2)
!1556 = !DILocation(line: 834, column: 52, scope: !1554, atomGroup: 78, atomRank: 1)
!1557 = !DILocation(line: 834, column: 56, scope: !1554)
!1558 = !DILocation(line: 834, column: 69, scope: !1554)
!1559 = !DILocation(line: 834, column: 69, scope: !1554, atomGroup: 79, atomRank: 2)
!1560 = !DILocation(line: 834, column: 52, scope: !1554, atomGroup: 79, atomRank: 1)
!1561 = !DILocation(line: 835, column: 21, scope: !1562)
!1562 = distinct !DILexicalBlock(scope: !1554, file: !30, line: 834, column: 75)
!1563 = !DILocation(line: 836, column: 17, scope: !1562)
!1564 = !DILocation(line: 839, column: 21, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1320, file: !30, line: 839, column: 21)
!1566 = !DILocation(line: 839, column: 21, scope: !1565, atomGroup: 81, atomRank: 2)
!1567 = !DILocation(line: 839, column: 21, scope: !1565, atomGroup: 81, atomRank: 1)
!1568 = !DILocation(line: 840, column: 21, scope: !1569)
!1569 = distinct !DILexicalBlock(scope: !1565, file: !30, line: 839, column: 55)
!1570 = !DILocation(line: 840, column: 42, scope: !1569)
!1571 = !DILocation(line: 840, column: 48, scope: !1569, atomGroup: 82, atomRank: 1)
!1572 = !DILocation(line: 841, column: 17, scope: !1569)
!1573 = !DILocation(line: 842, column: 17, scope: !1320)
!1574 = !DILocation(line: 843, column: 17, scope: !1320, atomGroup: 83, atomRank: 1)
!1575 = !DILocation(line: 845, column: 21, scope: !1319)
!1576 = !DILocation(line: 845, column: 21, scope: !1319, atomGroup: 84, atomRank: 2)
!1577 = !DILocation(line: 845, column: 21, scope: !1319, atomGroup: 84, atomRank: 1)
!1578 = !DILocation(line: 846, column: 25, scope: !1317)
!1579 = !DILocation(line: 846, column: 25, scope: !1317, atomGroup: 85, atomRank: 2)
!1580 = !DILocation(line: 846, column: 25, scope: !1317, atomGroup: 85, atomRank: 1)
!1581 = !DILocation(line: 847, column: 25, scope: !1316)
!1582 = !DILocation(line: 0, scope: !1315)
!1583 = !DILocation(line: 848, column: 119, scope: !1315)
!1584 = !DILocation(line: 848, column: 140, scope: !1315)
!1585 = !DILocation(line: 848, column: 146, scope: !1315, atomGroup: 88, atomRank: 2)
!1586 = !DILocation(line: 848, column: 164, scope: !1315, atomGroup: 86, atomRank: 2)
!1587 = !DILocation(line: 848, column: 25, scope: !1316)
!1588 = !DILocation(line: 848, column: 46, scope: !1316)
!1589 = !DILocation(line: 848, column: 52, scope: !1316, atomGroup: 86, atomRank: 1)
!1590 = !DILocation(line: 849, column: 21, scope: !1316)
!1591 = !DILocation(line: 853, column: 18, scope: !1311, atomGroup: 90, atomRank: 2)
!1592 = !DILocation(line: 854, column: 13, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1311, file: !30, line: 854, column: 13)
!1594 = !DILocation(line: 854, column: 32, scope: !1593, atomGroup: 91, atomRank: 2)
!1595 = !DILocation(line: 854, column: 32, scope: !1593, atomGroup: 91, atomRank: 1)
!1596 = !DILocation(line: 855, column: 17, scope: !1597)
!1597 = distinct !DILexicalBlock(scope: !1598, file: !30, line: 855, column: 17)
!1598 = distinct !DILexicalBlock(scope: !1593, file: !30, line: 854, column: 40)
!1599 = !DILocation(line: 855, column: 17, scope: !1597, atomGroup: 92, atomRank: 2)
!1600 = !DILocation(line: 855, column: 17, scope: !1597, atomGroup: 92, atomRank: 1)
!1601 = !DILocation(line: 856, column: 17, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1597, file: !30, line: 855, column: 52)
!1603 = !DILocation(line: 857, column: 13, scope: !1602)
!1604 = !DILocation(line: 858, column: 23, scope: !1598)
!1605 = !DILocation(line: 858, column: 20, scope: !1598, atomGroup: 93, atomRank: 2)
!1606 = !DILocation(line: 859, column: 17, scope: !1607)
!1607 = distinct !DILexicalBlock(scope: !1598, file: !30, line: 859, column: 17)
!1608 = !DILocation(line: 859, column: 17, scope: !1607, atomGroup: 94, atomRank: 2)
!1609 = !DILocation(line: 859, column: 17, scope: !1607, atomGroup: 94, atomRank: 1)
!1610 = !DILocation(line: 860, column: 17, scope: !1611)
!1611 = distinct !DILexicalBlock(scope: !1607, file: !30, line: 859, column: 52)
!1612 = !DILocation(line: 861, column: 13, scope: !1611)
!1613 = !DILocation(line: 0, scope: !1311)
!1614 = !DILocation(line: 863, column: 19, scope: !1311)
!1615 = !DILocation(line: 863, column: 16, scope: !1311, atomGroup: 95, atomRank: 2)
!1616 = !DILocation(line: 864, column: 13, scope: !1325, atomGroup: 96, atomRank: 2)
!1617 = !DILocation(line: 864, column: 13, scope: !1325, atomGroup: 96, atomRank: 1)
!1618 = !DILocation(line: 865, column: 39, scope: !1323, atomGroup: 97, atomRank: 2)
!1619 = !DILocation(line: 0, scope: !1323)
!1620 = !DILocation(line: 865, column: 92, scope: !1323)
!1621 = !DILocation(line: 866, column: 9, scope: !1324)
!1622 = !DILocation(line: 868, column: 1, scope: !1278, atomGroup: 99, atomRank: 1)
!1623 = !DISubprogram(name: "BtlAct_GetPrev", scope: !30, file: !30, line: 73, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1624 = !DISubprogram(name: "BtlInput_IsHeld", scope: !30, file: !30, line: 61, type: !865, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1625 = !DISubprogram(name: "BtlMoveParam_GetTurnRate", scope: !30, file: !30, line: 666, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1626 = !DISubprogram(name: "BtlMove_TurnPitch", scope: !30, file: !30, line: 101, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1627 = !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !30, file: !30, line: 103, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1628 = !DISubprogram(name: "BtlMove_Advance", scope: !30, file: !30, line: 105, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1629 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !30, file: !30, line: 116, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1630 = !DISubprogram(name: "BtlMove_SetLeanX", scope: !30, file: !30, line: 110, type: !598, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1631 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !30, file: !30, line: 43, type: !861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1632 = !DISubprogram(name: "BtlAct_HasQueued", scope: !30, file: !30, line: 70, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1633 = !DISubprogram(name: "BtlAnim_PassedRatio", scope: !30, file: !30, line: 97, type: !1634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubroutineType(types: !1635)
!1635 = !{!16, !33, !19}
!1636 = !DISubprogram(name: "BtlUtil_MinF", scope: !30, file: !30, line: 119, type: !1637, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1637 = !DISubroutineType(types: !1638)
!1638 = !{!19, !19, !19}
!1639 = distinct !DISubprogram(name: "BtlAct_JumpStartHandler", scope: !30, file: !30, line: 875, type: !31, scopeLine: 875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1640, keyInstructions: true)
!1640 = !{!1641, !1642, !1643, !1644, !1645, !1647, !1651, !1652, !1653, !1659, !1660, !1666, !1667, !1669, !1670, !1674}
!1641 = !DILocalVariable(name: "chr", arg: 1, scope: !1639, file: !30, line: 875, type: !33)
!1642 = !DILocalVariable(name: "phase", arg: 2, scope: !1639, file: !30, line: 875, type: !16)
!1643 = !DILocalVariable(name: "height", scope: !1639, file: !30, line: 876, type: !19)
!1644 = !DILocalVariable(name: "speed", scope: !1639, file: !30, line: 877, type: !19)
!1645 = !DILocalVariable(name: "pose", scope: !1639, file: !30, line: 878, type: !1646)
!1646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !222, size: 32)
!1647 = !DILocalVariable(name: "__r2l69", scope: !1648, file: !30, line: 899, type: !20)
!1648 = distinct !DILexicalBlock(scope: !1649, file: !30, line: 899, column: 10)
!1649 = distinct !DILexicalBlock(scope: !1650, file: !30, line: 889, column: 21)
!1650 = distinct !DILexicalBlock(scope: !1639, file: !30, line: 889, column: 9)
!1651 = !DILocalVariable(name: "__r2l70", scope: !1648, file: !30, line: 899, type: !19)
!1652 = !DILocalVariable(name: "__r2l71", scope: !1648, file: !30, line: 899, type: !33)
!1653 = !DILocalVariable(name: "__r2l72", scope: !1654, file: !30, line: 911, type: !16)
!1654 = distinct !DILexicalBlock(scope: !1655, file: !30, line: 911, column: 14)
!1655 = distinct !DILexicalBlock(scope: !1656, file: !30, line: 910, column: 45)
!1656 = distinct !DILexicalBlock(scope: !1657, file: !30, line: 910, column: 13)
!1657 = distinct !DILexicalBlock(scope: !1658, file: !30, line: 909, column: 21)
!1658 = distinct !DILexicalBlock(scope: !1639, file: !30, line: 909, column: 9)
!1659 = !DILocalVariable(name: "__r2l73", scope: !1654, file: !30, line: 911, type: !33)
!1660 = !DILocalVariable(name: "__r2l74", scope: !1661, file: !30, line: 915, type: !16)
!1661 = distinct !DILexicalBlock(scope: !1662, file: !30, line: 915, column: 18)
!1662 = distinct !DILexicalBlock(scope: !1663, file: !30, line: 914, column: 51)
!1663 = distinct !DILexicalBlock(scope: !1664, file: !30, line: 914, column: 17)
!1664 = distinct !DILexicalBlock(scope: !1665, file: !30, line: 913, column: 35)
!1665 = distinct !DILexicalBlock(scope: !1657, file: !30, line: 913, column: 13)
!1666 = !DILocalVariable(name: "__r2l75", scope: !1661, file: !30, line: 915, type: !33)
!1667 = !DILocalVariable(name: "__r2l76", scope: !1668, file: !30, line: 923, type: !16)
!1668 = distinct !DILexicalBlock(scope: !1657, file: !30, line: 923, column: 10)
!1669 = !DILocalVariable(name: "__r2l77", scope: !1668, file: !30, line: 923, type: !33)
!1670 = !DILocalVariable(name: "__r2l78", scope: !1671, file: !30, line: 928, type: !16)
!1671 = distinct !DILexicalBlock(scope: !1672, file: !30, line: 928, column: 14)
!1672 = distinct !DILexicalBlock(scope: !1673, file: !30, line: 927, column: 45)
!1673 = distinct !DILexicalBlock(scope: !1657, file: !30, line: 927, column: 13)
!1674 = !DILocalVariable(name: "__r2l79", scope: !1671, file: !30, line: 928, type: !33)
!1675 = !DILocation(line: 0, scope: !1639)
!1676 = !DILocation(line: 880, column: 15, scope: !1677, atomGroup: 1, atomRank: 1)
!1677 = distinct !DILexicalBlock(scope: !1639, file: !30, line: 880, column: 9)
!1678 = !DILocation(line: 881, column: 9, scope: !1679)
!1679 = distinct !DILexicalBlock(scope: !1677, file: !30, line: 880, column: 21)
!1680 = !DILocation(line: 882, column: 9, scope: !1679)
!1681 = !DILocation(line: 883, column: 9, scope: !1679)
!1682 = !DILocation(line: 884, column: 14, scope: !1679)
!1683 = !DILocation(line: 884, column: 21, scope: !1679, atomGroup: 2, atomRank: 1)
!1684 = !DILocation(line: 885, column: 13, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1679, file: !30, line: 885, column: 13)
!1686 = !DILocation(line: 885, column: 36, scope: !1685, atomGroup: 3, atomRank: 2)
!1687 = !DILocation(line: 885, column: 36, scope: !1685, atomGroup: 3, atomRank: 1)
!1688 = !DILocation(line: 886, column: 18, scope: !1689)
!1689 = distinct !DILexicalBlock(scope: !1685, file: !30, line: 885, column: 45)
!1690 = !DILocation(line: 886, column: 26, scope: !1689)
!1691 = !DILocation(line: 886, column: 26, scope: !1689, atomGroup: 4, atomRank: 2)
!1692 = !DILocation(line: 886, column: 26, scope: !1689, atomGroup: 4, atomRank: 1)
!1693 = !DILocation(line: 887, column: 9, scope: !1689)
!1694 = !DILocation(line: 890, column: 13, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1649, file: !30, line: 890, column: 13)
!1696 = !DILocation(line: 890, column: 13, scope: !1695, atomGroup: 6, atomRank: 2)
!1697 = !DILocation(line: 890, column: 13, scope: !1695, atomGroup: 6, atomRank: 1)
!1698 = !DILocation(line: 891, column: 39, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1695, file: !30, line: 890, column: 38)
!1700 = !DILocation(line: 891, column: 34, scope: !1699)
!1701 = !DILocation(line: 891, column: 47, scope: !1699)
!1702 = !DILocation(line: 891, column: 33, scope: !1699)
!1703 = !DILocation(line: 891, column: 13, scope: !1699)
!1704 = !DILocation(line: 892, column: 9, scope: !1699)
!1705 = !DILocation(line: 893, column: 13, scope: !1706)
!1706 = distinct !DILexicalBlock(scope: !1649, file: !30, line: 893, column: 13)
!1707 = !DILocation(line: 893, column: 13, scope: !1706, atomGroup: 7, atomRank: 2)
!1708 = !DILocation(line: 893, column: 13, scope: !1706, atomGroup: 7, atomRank: 1)
!1709 = !DILocation(line: 894, column: 55, scope: !1710)
!1710 = distinct !DILexicalBlock(scope: !1706, file: !30, line: 893, column: 54)
!1711 = !DILocation(line: 894, column: 50, scope: !1710)
!1712 = !DILocation(line: 894, column: 63, scope: !1710)
!1713 = !DILocation(line: 894, column: 22, scope: !1710, atomGroup: 8, atomRank: 2)
!1714 = !DILocation(line: 895, column: 20, scope: !1710, atomGroup: 9, atomRank: 3)
!1715 = !DILocation(line: 895, column: 20, scope: !1710, atomGroup: 9, atomRank: 2)
!1716 = !DILocation(line: 896, column: 31, scope: !1710, atomGroup: 10, atomRank: 2)
!1717 = !DILocation(line: 896, column: 19, scope: !1710)
!1718 = !DILocation(line: 896, column: 29, scope: !1710, atomGroup: 10, atomRank: 1)
!1719 = !DILocation(line: 897, column: 9, scope: !1710)
!1720 = !DILocation(line: 898, column: 50, scope: !1649)
!1721 = !DILocation(line: 898, column: 45, scope: !1649)
!1722 = !DILocation(line: 898, column: 58, scope: !1649)
!1723 = !DILocation(line: 898, column: 44, scope: !1649)
!1724 = !DILocation(line: 898, column: 17, scope: !1649, atomGroup: 11, atomRank: 2)
!1725 = !DILocation(line: 0, scope: !1648)
!1726 = !DILocation(line: 899, column: 82, scope: !1648)
!1727 = !DILocation(line: 899, column: 80, scope: !1648, atomGroup: 13, atomRank: 2)
!1728 = !DILocation(line: 899, column: 142, scope: !1648)
!1729 = !DILocation(line: 900, column: 9, scope: !1649)
!1730 = !DILocation(line: 901, column: 9, scope: !1649)
!1731 = !DILocation(line: 902, column: 9, scope: !1649)
!1732 = !DILocation(line: 903, column: 9, scope: !1649)
!1733 = !DILocation(line: 904, column: 9, scope: !1649)
!1734 = !DILocation(line: 905, column: 13, scope: !1735)
!1735 = distinct !DILexicalBlock(scope: !1649, file: !30, line: 905, column: 13)
!1736 = !DILocation(line: 905, column: 44, scope: !1735)
!1737 = !DILocation(line: 905, column: 50, scope: !1735, atomGroup: 15, atomRank: 2)
!1738 = !DILocation(line: 905, column: 50, scope: !1735, atomGroup: 15, atomRank: 1)
!1739 = !DILocation(line: 906, column: 13, scope: !1740)
!1740 = distinct !DILexicalBlock(scope: !1735, file: !30, line: 905, column: 56)
!1741 = !DILocation(line: 907, column: 9, scope: !1740)
!1742 = !DILocation(line: 910, column: 13, scope: !1656)
!1743 = !DILocation(line: 910, column: 13, scope: !1656, atomGroup: 17, atomRank: 2)
!1744 = !DILocation(line: 910, column: 13, scope: !1656, atomGroup: 17, atomRank: 1)
!1745 = !DILocation(line: 911, column: 39, scope: !1654, atomGroup: 18, atomRank: 2)
!1746 = !DILocation(line: 0, scope: !1654)
!1747 = !DILocation(line: 911, column: 98, scope: !1654)
!1748 = !DILocation(line: 912, column: 9, scope: !1655)
!1749 = !DILocation(line: 913, column: 13, scope: !1665)
!1750 = !DILocation(line: 913, column: 13, scope: !1665, atomGroup: 20, atomRank: 2)
!1751 = !DILocation(line: 913, column: 13, scope: !1665, atomGroup: 20, atomRank: 1)
!1752 = !DILocation(line: 914, column: 17, scope: !1663)
!1753 = !DILocation(line: 914, column: 17, scope: !1663, atomGroup: 21, atomRank: 2)
!1754 = !DILocation(line: 914, column: 17, scope: !1663, atomGroup: 21, atomRank: 1)
!1755 = !DILocation(line: 915, column: 43, scope: !1661, atomGroup: 22, atomRank: 2)
!1756 = !DILocation(line: 0, scope: !1661)
!1757 = !DILocation(line: 915, column: 102, scope: !1661)
!1758 = !DILocation(line: 916, column: 13, scope: !1662)
!1759 = !DILocation(line: 918, column: 13, scope: !1760)
!1760 = distinct !DILexicalBlock(scope: !1657, file: !30, line: 918, column: 13)
!1761 = !DILocation(line: 918, column: 13, scope: !1760, atomGroup: 24, atomRank: 2)
!1762 = !DILocation(line: 918, column: 13, scope: !1760, atomGroup: 24, atomRank: 1)
!1763 = !DILocation(line: 919, column: 13, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1760, file: !30, line: 918, column: 45)
!1765 = !DILocation(line: 920, column: 13, scope: !1764)
!1766 = !DILocation(line: 921, column: 9, scope: !1764)
!1767 = !DILocation(line: 922, column: 9, scope: !1657)
!1768 = !DILocation(line: 923, column: 35, scope: !1668, atomGroup: 25, atomRank: 2)
!1769 = !DILocation(line: 0, scope: !1668)
!1770 = !DILocation(line: 923, column: 88, scope: !1668)
!1771 = !DILocation(line: 924, column: 13, scope: !1772)
!1772 = distinct !DILexicalBlock(scope: !1657, file: !30, line: 924, column: 13)
!1773 = !DILocation(line: 924, column: 13, scope: !1772, atomGroup: 27, atomRank: 2)
!1774 = !DILocation(line: 924, column: 13, scope: !1772, atomGroup: 27, atomRank: 1)
!1775 = !DILocation(line: 925, column: 13, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1772, file: !30, line: 924, column: 48)
!1777 = !DILocation(line: 926, column: 9, scope: !1776)
!1778 = !DILocation(line: 927, column: 13, scope: !1673)
!1779 = !DILocation(line: 927, column: 13, scope: !1673, atomGroup: 28, atomRank: 2)
!1780 = !DILocation(line: 927, column: 13, scope: !1673, atomGroup: 28, atomRank: 1)
!1781 = !DILocation(line: 928, column: 39, scope: !1671, atomGroup: 29, atomRank: 2)
!1782 = !DILocation(line: 0, scope: !1671)
!1783 = !DILocation(line: 928, column: 92, scope: !1671)
!1784 = !DILocation(line: 929, column: 9, scope: !1672)
!1785 = !DILocation(line: 931, column: 1, scope: !1639, atomGroup: 31, atomRank: 1)
!1786 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !30, file: !30, line: 71, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1787 = !DISubprogram(name: "BtlMoveParam_GetHeight", scope: !30, file: !30, line: 870, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1788 = !DISubprogram(name: "BtlMove_CalcJumpSpeed", scope: !30, file: !30, line: 113, type: !278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1789 = !DISubprogram(name: "BtlInput_GetStickLength", scope: !30, file: !30, line: 63, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1790 = !DISubprogram(name: "BtlAct_GetAction14or16", scope: !30, file: !30, line: 871, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1791 = !DISubprogram(name: "BtlAct_GetAction11or15", scope: !30, file: !30, line: 872, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1792 = distinct !DISubprogram(name: "BtlAct_JumpAirHandler", scope: !30, file: !30, line: 934, type: !31, scopeLine: 934, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1793, keyInstructions: true)
!1793 = !{!1794, !1795, !1796, !1797, !1798, !1799, !1805, !1806, !1812, !1813, !1815, !1816, !1818, !1819, !1825}
!1794 = !DILocalVariable(name: "chr", arg: 1, scope: !1792, file: !30, line: 934, type: !33)
!1795 = !DILocalVariable(name: "phase", arg: 2, scope: !1792, file: !30, line: 934, type: !16)
!1796 = !DILocalVariable(name: "turn", scope: !1792, file: !30, line: 935, type: !19)
!1797 = !DILocalVariable(name: "speed", scope: !1792, file: !30, line: 936, type: !19)
!1798 = !DILocalVariable(name: "accel", scope: !1792, file: !30, line: 937, type: !19)
!1799 = !DILocalVariable(name: "__r2l80", scope: !1800, file: !30, line: 1015, type: !16)
!1800 = distinct !DILexicalBlock(scope: !1801, file: !30, line: 1015, column: 14)
!1801 = distinct !DILexicalBlock(scope: !1802, file: !30, line: 1014, column: 47)
!1802 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1014, column: 13)
!1803 = distinct !DILexicalBlock(scope: !1804, file: !30, line: 999, column: 21)
!1804 = distinct !DILexicalBlock(scope: !1792, file: !30, line: 999, column: 9)
!1805 = !DILocalVariable(name: "__r2l81", scope: !1800, file: !30, line: 1015, type: !33)
!1806 = !DILocalVariable(name: "__r2l82", scope: !1807, file: !30, line: 1019, type: !16)
!1807 = distinct !DILexicalBlock(scope: !1808, file: !30, line: 1019, column: 18)
!1808 = distinct !DILexicalBlock(scope: !1809, file: !30, line: 1018, column: 51)
!1809 = distinct !DILexicalBlock(scope: !1810, file: !30, line: 1018, column: 17)
!1810 = distinct !DILexicalBlock(scope: !1811, file: !30, line: 1017, column: 35)
!1811 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1017, column: 13)
!1812 = !DILocalVariable(name: "__r2l83", scope: !1807, file: !30, line: 1019, type: !33)
!1813 = !DILocalVariable(name: "__r2l84", scope: !1814, file: !30, line: 1022, type: !17)
!1814 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1022, column: 10)
!1815 = !DILocalVariable(name: "__r2l85", scope: !1814, file: !30, line: 1022, type: !33)
!1816 = !DILocalVariable(name: "__r2l86", scope: !1817, file: !30, line: 1023, type: !16)
!1817 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1023, column: 10)
!1818 = !DILocalVariable(name: "__r2l87", scope: !1817, file: !30, line: 1023, type: !33)
!1819 = !DILocalVariable(name: "__r2l88", scope: !1820, file: !30, line: 1033, type: !16)
!1820 = distinct !DILexicalBlock(scope: !1821, file: !30, line: 1033, column: 18)
!1821 = distinct !DILexicalBlock(scope: !1822, file: !30, line: 1032, column: 49)
!1822 = distinct !DILexicalBlock(scope: !1823, file: !30, line: 1032, column: 17)
!1823 = distinct !DILexicalBlock(scope: !1824, file: !30, line: 1028, column: 41)
!1824 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1028, column: 13)
!1825 = !DILocalVariable(name: "__r2l89", scope: !1820, file: !30, line: 1033, type: !33)
!1826 = !DILocation(line: 0, scope: !1792)
!1827 = !DILocation(line: 939, column: 15, scope: !1828, atomGroup: 1, atomRank: 1)
!1828 = distinct !DILexicalBlock(scope: !1792, file: !30, line: 939, column: 9)
!1829 = !DILocation(line: 940, column: 23, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1831, file: !30, line: 940, column: 13)
!1831 = distinct !DILexicalBlock(scope: !1828, file: !30, line: 939, column: 21)
!1832 = !DILocation(line: 940, column: 44, scope: !1830)
!1833 = !DILocation(line: 940, column: 20, scope: !1830, atomGroup: 2, atomRank: 2)
!1834 = !DILocation(line: 0, scope: !1830)
!1835 = !DILocation(line: 945, column: 9, scope: !1831)
!1836 = !DILocation(line: 947, column: 15, scope: !1837, atomGroup: 3, atomRank: 1)
!1837 = distinct !DILexicalBlock(scope: !1792, file: !30, line: 947, column: 9)
!1838 = !DILocation(line: 950, column: 16, scope: !1839, atomGroup: 6, atomRank: 2)
!1839 = distinct !DILexicalBlock(scope: !1837, file: !30, line: 947, column: 21)
!1840 = !DILocation(line: 951, column: 17, scope: !1839, atomGroup: 7, atomRank: 2)
!1841 = !DILocation(line: 951, column: 9, scope: !1839, atomGroup: 7, atomRank: 1)
!1842 = !DILocation(line: 957, column: 17, scope: !1843, atomGroup: 11, atomRank: 1)
!1843 = distinct !DILexicalBlock(scope: !1839, file: !30, line: 951, column: 41)
!1844 = !DILocation(line: 0, scope: !1843)
!1845 = !DILocation(line: 959, column: 17, scope: !1839, atomGroup: 12, atomRank: 2)
!1846 = !DILocation(line: 0, scope: !1839)
!1847 = !DILocation(line: 959, column: 9, scope: !1839, atomGroup: 12, atomRank: 1)
!1848 = !DILocation(line: 961, column: 17, scope: !1849)
!1849 = distinct !DILexicalBlock(scope: !1839, file: !30, line: 959, column: 37)
!1850 = !DILocation(line: 962, column: 31, scope: !1851)
!1851 = distinct !DILexicalBlock(scope: !1849, file: !30, line: 962, column: 21)
!1852 = !DILocation(line: 962, column: 52, scope: !1851)
!1853 = !DILocation(line: 962, column: 28, scope: !1851, atomGroup: 13, atomRank: 2)
!1854 = !DILocation(line: 962, column: 28, scope: !1851, atomGroup: 13, atomRank: 1)
!1855 = !DILocation(line: 963, column: 21, scope: !1856)
!1856 = distinct !DILexicalBlock(scope: !1851, file: !30, line: 962, column: 63)
!1857 = !DILocation(line: 964, column: 17, scope: !1856)
!1858 = !DILocation(line: 967, column: 17, scope: !1849)
!1859 = !DILocation(line: 968, column: 21, scope: !1860)
!1860 = distinct !DILexicalBlock(scope: !1849, file: !30, line: 968, column: 21)
!1861 = !DILocation(line: 968, column: 51, scope: !1860, atomGroup: 15, atomRank: 2)
!1862 = !DILocation(line: 968, column: 51, scope: !1860, atomGroup: 15, atomRank: 1)
!1863 = !DILocation(line: 969, column: 26, scope: !1864)
!1864 = distinct !DILexicalBlock(scope: !1865, file: !30, line: 969, column: 25)
!1865 = distinct !DILexicalBlock(scope: !1860, file: !30, line: 968, column: 68)
!1866 = !DILocation(line: 969, column: 26, scope: !1864, atomGroup: 16, atomRank: 2)
!1867 = !DILocation(line: 969, column: 49, scope: !1864, atomGroup: 16, atomRank: 1)
!1868 = !DILocation(line: 969, column: 52, scope: !1864)
!1869 = !DILocation(line: 969, column: 52, scope: !1864, atomGroup: 17, atomRank: 2)
!1870 = !DILocation(line: 969, column: 77, scope: !1864, atomGroup: 17, atomRank: 1)
!1871 = !DILocation(line: 969, column: 80, scope: !1864)
!1872 = !DILocation(line: 969, column: 103, scope: !1864, atomGroup: 18, atomRank: 2)
!1873 = !DILocation(line: 969, column: 77, scope: !1864, atomGroup: 18, atomRank: 1)
!1874 = !DILocation(line: 970, column: 25, scope: !1875)
!1875 = distinct !DILexicalBlock(scope: !1864, file: !30, line: 969, column: 123)
!1876 = !DILocation(line: 971, column: 21, scope: !1875)
!1877 = !DILocation(line: 975, column: 21, scope: !1878)
!1878 = distinct !DILexicalBlock(scope: !1849, file: !30, line: 975, column: 21)
!1879 = !DILocation(line: 975, column: 21, scope: !1878, atomGroup: 20, atomRank: 2)
!1880 = !DILocation(line: 975, column: 21, scope: !1878, atomGroup: 20, atomRank: 1)
!1881 = !DILocation(line: 976, column: 21, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1878, file: !30, line: 975, column: 46)
!1883 = !DILocation(line: 977, column: 17, scope: !1882)
!1884 = !DILocation(line: 980, column: 21, scope: !1885)
!1885 = distinct !DILexicalBlock(scope: !1849, file: !30, line: 980, column: 21)
!1886 = !DILocation(line: 980, column: 21, scope: !1885, atomGroup: 23, atomRank: 2)
!1887 = !DILocation(line: 980, column: 21, scope: !1885, atomGroup: 23, atomRank: 1)
!1888 = !DILocation(line: 981, column: 21, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1885, file: !30, line: 980, column: 62)
!1890 = !DILocation(line: 982, column: 17, scope: !1889)
!1891 = !DILocation(line: 985, column: 18, scope: !1839)
!1892 = !DILocation(line: 985, column: 15, scope: !1839, atomGroup: 25, atomRank: 2)
!1893 = !DILocation(line: 986, column: 9, scope: !1839)
!1894 = !DILocation(line: 987, column: 9, scope: !1839)
!1895 = !DILocation(line: 988, column: 9, scope: !1839)
!1896 = !DILocation(line: 989, column: 9, scope: !1839)
!1897 = !DILocation(line: 990, column: 9, scope: !1839)
!1898 = !DILocation(line: 991, column: 9, scope: !1839)
!1899 = !DILocation(line: 992, column: 9, scope: !1839)
!1900 = !DILocation(line: 993, column: 9, scope: !1839)
!1901 = !DILocation(line: 994, column: 9, scope: !1839)
!1902 = !DILocation(line: 995, column: 13, scope: !1903)
!1903 = distinct !DILexicalBlock(scope: !1839, file: !30, line: 995, column: 13)
!1904 = !DILocation(line: 995, column: 44, scope: !1903)
!1905 = !DILocation(line: 995, column: 50, scope: !1903, atomGroup: 26, atomRank: 2)
!1906 = !DILocation(line: 995, column: 50, scope: !1903, atomGroup: 26, atomRank: 1)
!1907 = !DILocation(line: 996, column: 13, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1903, file: !30, line: 995, column: 56)
!1909 = !DILocation(line: 997, column: 9, scope: !1908)
!1910 = !DILocation(line: 1000, column: 13, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1000, column: 13)
!1912 = !DILocation(line: 1000, column: 13, scope: !1911, atomGroup: 28, atomRank: 2)
!1913 = !DILocation(line: 1000, column: 13, scope: !1911, atomGroup: 28, atomRank: 1)
!1914 = !DILocation(line: 1001, column: 13, scope: !1915)
!1915 = distinct !DILexicalBlock(scope: !1911, file: !30, line: 1000, column: 42)
!1916 = !DILocation(line: 1002, column: 13, scope: !1915)
!1917 = !DILocation(line: 1003, column: 9, scope: !1915)
!1918 = !DILocation(line: 1004, column: 13, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1004, column: 13)
!1920 = !DILocation(line: 1004, column: 13, scope: !1919, atomGroup: 29, atomRank: 2)
!1921 = !DILocation(line: 1004, column: 13, scope: !1919, atomGroup: 29, atomRank: 1)
!1922 = !DILocation(line: 1005, column: 17, scope: !1923)
!1923 = distinct !DILexicalBlock(scope: !1924, file: !30, line: 1005, column: 17)
!1924 = distinct !DILexicalBlock(scope: !1919, file: !30, line: 1004, column: 37)
!1925 = !DILocation(line: 1005, column: 17, scope: !1923, atomGroup: 30, atomRank: 2)
!1926 = !DILocation(line: 1005, column: 17, scope: !1923, atomGroup: 30, atomRank: 1)
!1927 = !DILocation(line: 1006, column: 17, scope: !1928)
!1928 = distinct !DILexicalBlock(scope: !1923, file: !30, line: 1005, column: 46)
!1929 = !DILocation(line: 1007, column: 17, scope: !1928)
!1930 = !DILocation(line: 1008, column: 13, scope: !1928)
!1931 = !DILocation(line: 1010, column: 13, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1010, column: 13)
!1933 = !DILocation(line: 1010, column: 13, scope: !1932, atomGroup: 31, atomRank: 2)
!1934 = !DILocation(line: 1010, column: 13, scope: !1932, atomGroup: 31, atomRank: 1)
!1935 = !DILocation(line: 1011, column: 13, scope: !1936)
!1936 = distinct !DILexicalBlock(scope: !1932, file: !30, line: 1010, column: 42)
!1937 = !DILocation(line: 1012, column: 13, scope: !1936)
!1938 = !DILocation(line: 1013, column: 9, scope: !1936)
!1939 = !DILocation(line: 1014, column: 13, scope: !1802)
!1940 = !DILocation(line: 1014, column: 13, scope: !1802, atomGroup: 32, atomRank: 2)
!1941 = !DILocation(line: 1014, column: 13, scope: !1802, atomGroup: 32, atomRank: 1)
!1942 = !DILocation(line: 1015, column: 39, scope: !1800, atomGroup: 33, atomRank: 2)
!1943 = !DILocation(line: 0, scope: !1800)
!1944 = !DILocation(line: 1015, column: 98, scope: !1800)
!1945 = !DILocation(line: 1016, column: 9, scope: !1801)
!1946 = !DILocation(line: 1017, column: 13, scope: !1811)
!1947 = !DILocation(line: 1017, column: 13, scope: !1811, atomGroup: 35, atomRank: 2)
!1948 = !DILocation(line: 1017, column: 13, scope: !1811, atomGroup: 35, atomRank: 1)
!1949 = !DILocation(line: 1018, column: 17, scope: !1809)
!1950 = !DILocation(line: 1018, column: 17, scope: !1809, atomGroup: 36, atomRank: 2)
!1951 = !DILocation(line: 1018, column: 17, scope: !1809, atomGroup: 36, atomRank: 1)
!1952 = !DILocation(line: 1019, column: 43, scope: !1807, atomGroup: 37, atomRank: 2)
!1953 = !DILocation(line: 0, scope: !1807)
!1954 = !DILocation(line: 1019, column: 102, scope: !1807)
!1955 = !DILocation(line: 1020, column: 13, scope: !1808)
!1956 = !DILocation(line: 1022, column: 36, scope: !1814)
!1957 = !DILocation(line: 1022, column: 55, scope: !1814)
!1958 = !DILocation(line: 1022, column: 35, scope: !1814, atomGroup: 39, atomRank: 2)
!1959 = !DILocation(line: 0, scope: !1814)
!1960 = !DILocation(line: 1022, column: 113, scope: !1814)
!1961 = !DILocation(line: 1023, column: 35, scope: !1817, atomGroup: 41, atomRank: 2)
!1962 = !DILocation(line: 0, scope: !1817)
!1963 = !DILocation(line: 1023, column: 88, scope: !1817)
!1964 = !DILocation(line: 1024, column: 13, scope: !1965)
!1965 = distinct !DILexicalBlock(scope: !1803, file: !30, line: 1024, column: 13)
!1966 = !DILocation(line: 1024, column: 13, scope: !1965, atomGroup: 43, atomRank: 2)
!1967 = !DILocation(line: 1024, column: 13, scope: !1965, atomGroup: 43, atomRank: 1)
!1968 = !DILocation(line: 1025, column: 13, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1965, file: !30, line: 1024, column: 45)
!1970 = !DILocation(line: 1026, column: 13, scope: !1969)
!1971 = !DILocation(line: 1027, column: 9, scope: !1969)
!1972 = !DILocation(line: 1028, column: 13, scope: !1824)
!1973 = !DILocation(line: 1028, column: 32, scope: !1824, atomGroup: 44, atomRank: 2)
!1974 = !DILocation(line: 1028, column: 32, scope: !1824, atomGroup: 44, atomRank: 1)
!1975 = !DILocation(line: 1029, column: 17, scope: !1976)
!1976 = distinct !DILexicalBlock(scope: !1823, file: !30, line: 1029, column: 17)
!1977 = !DILocation(line: 1029, column: 17, scope: !1976, atomGroup: 45, atomRank: 2)
!1978 = !DILocation(line: 1029, column: 17, scope: !1976, atomGroup: 45, atomRank: 1)
!1979 = !DILocation(line: 1030, column: 17, scope: !1980)
!1980 = distinct !DILexicalBlock(scope: !1976, file: !30, line: 1029, column: 52)
!1981 = !DILocation(line: 1031, column: 13, scope: !1980)
!1982 = !DILocation(line: 1032, column: 17, scope: !1822)
!1983 = !DILocation(line: 1032, column: 17, scope: !1822, atomGroup: 46, atomRank: 2)
!1984 = !DILocation(line: 1032, column: 17, scope: !1822, atomGroup: 46, atomRank: 1)
!1985 = !DILocation(line: 1033, column: 43, scope: !1820, atomGroup: 47, atomRank: 2)
!1986 = !DILocation(line: 0, scope: !1820)
!1987 = !DILocation(line: 1033, column: 96, scope: !1820)
!1988 = !DILocation(line: 1034, column: 13, scope: !1821)
!1989 = !DILocation(line: 1037, column: 1, scope: !1792, atomGroup: 49, atomRank: 1)
!1990 = !DISubprogram(name: "BtlAct_GetFramesToGround", scope: !30, file: !30, line: 79, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1991 = !DISubprogram(name: "BtlAct_GetGroundY", scope: !30, file: !30, line: 77, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1992 = distinct !DISubprogram(name: "BtlAct_AscendHandler", scope: !30, file: !30, line: 1042, type: !31, scopeLine: 1042, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1993, keyInstructions: true)
!1993 = !{!1994, !1995, !1996, !1997, !1998, !1999, !2000, !2005, !2006, !2010}
!1994 = !DILocalVariable(name: "chr", arg: 1, scope: !1992, file: !30, line: 1042, type: !33)
!1995 = !DILocalVariable(name: "phase", arg: 2, scope: !1992, file: !30, line: 1042, type: !16)
!1996 = !DILocalVariable(name: "motion", scope: !1992, file: !30, line: 1043, type: !16)
!1997 = !DILocalVariable(name: "speed", scope: !1992, file: !30, line: 1044, type: !19)
!1998 = !DILocalVariable(name: "vspeed", scope: !1992, file: !30, line: 1045, type: !19)
!1999 = !DILocalVariable(name: "vaccel", scope: !1992, file: !30, line: 1046, type: !19)
!2000 = !DILocalVariable(name: "__r2l90", scope: !2001, file: !30, line: 1070, type: !16)
!2001 = distinct !DILexicalBlock(scope: !2002, file: !30, line: 1070, column: 26)
!2002 = distinct !DILexicalBlock(scope: !2003, file: !30, line: 1058, column: 37)
!2003 = distinct !DILexicalBlock(scope: !2004, file: !30, line: 1057, column: 21)
!2004 = distinct !DILexicalBlock(scope: !1992, file: !30, line: 1057, column: 9)
!2005 = !DILocalVariable(name: "__r2l91", scope: !2001, file: !30, line: 1070, type: !33)
!2006 = !DILocalVariable(name: "__r2l92", scope: !2007, file: !30, line: 1091, type: !16)
!2007 = distinct !DILexicalBlock(scope: !2008, file: !30, line: 1091, column: 10)
!2008 = distinct !DILexicalBlock(scope: !2009, file: !30, line: 1084, column: 21)
!2009 = distinct !DILexicalBlock(scope: !1992, file: !30, line: 1084, column: 9)
!2010 = !DILocalVariable(name: "__r2l93", scope: !2007, file: !30, line: 1091, type: !33)
!2011 = !DILocation(line: 0, scope: !1992)
!2012 = !DILocation(line: 1048, column: 15, scope: !2013, atomGroup: 1, atomRank: 1)
!2013 = distinct !DILexicalBlock(scope: !1992, file: !30, line: 1048, column: 9)
!2014 = !DILocation(line: 1050, column: 18, scope: !2015)
!2015 = distinct !DILexicalBlock(scope: !2016, file: !30, line: 1050, column: 13)
!2016 = distinct !DILexicalBlock(scope: !2013, file: !30, line: 1048, column: 21)
!2017 = !DILocation(line: 1050, column: 25, scope: !2015, atomGroup: 3, atomRank: 2)
!2018 = !DILocation(line: 1050, column: 25, scope: !2015, atomGroup: 3, atomRank: 1)
!2019 = !DILocation(line: 1052, column: 13, scope: !2020)
!2020 = distinct !DILexicalBlock(scope: !2015, file: !30, line: 1050, column: 30)
!2021 = !DILocation(line: 1053, column: 9, scope: !2020)
!2022 = !DILocation(line: 0, scope: !2016)
!2023 = !DILocation(line: 1054, column: 9, scope: !2016)
!2024 = !DILocation(line: 1055, column: 9, scope: !2016)
!2025 = !DILocation(line: 1057, column: 15, scope: !2004, atomGroup: 5, atomRank: 1)
!2026 = !DILocation(line: 1058, column: 17, scope: !2003, atomGroup: 6, atomRank: 2)
!2027 = !DILocation(line: 1058, column: 9, scope: !2003, atomGroup: 6, atomRank: 1)
!2028 = !DILocation(line: 1060, column: 17, scope: !2002)
!2029 = !DILocation(line: 1061, column: 17, scope: !2002)
!2030 = !DILocation(line: 1062, column: 17, scope: !2002)
!2031 = !DILocation(line: 1063, column: 17, scope: !2002)
!2032 = !DILocation(line: 1064, column: 17, scope: !2002, atomGroup: 7, atomRank: 1)
!2033 = !DILocation(line: 1066, column: 21, scope: !2034)
!2034 = distinct !DILexicalBlock(scope: !2002, file: !30, line: 1066, column: 21)
!2035 = !DILocation(line: 1066, column: 21, scope: !2034, atomGroup: 8, atomRank: 2)
!2036 = !DILocation(line: 1066, column: 21, scope: !2034, atomGroup: 8, atomRank: 1)
!2037 = !DILocation(line: 1067, column: 21, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !2034, file: !30, line: 1066, column: 41)
!2039 = !DILocation(line: 1068, column: 17, scope: !2038)
!2040 = !DILocation(line: 1069, column: 17, scope: !2002)
!2041 = !DILocation(line: 1070, column: 51, scope: !2001, atomGroup: 10, atomRank: 2)
!2042 = !DILocation(line: 0, scope: !2001)
!2043 = !DILocation(line: 1070, column: 110, scope: !2001, atomGroup: 9, atomRank: 2)
!2044 = !DILocation(line: 1070, column: 156, scope: !2002)
!2045 = !DILocation(line: 1070, column: 154, scope: !2002, atomGroup: 9, atomRank: 2)
!2046 = !DILocation(line: 1071, column: 27, scope: !2002)
!2047 = !DILocation(line: 1071, column: 26, scope: !2002, atomGroup: 12, atomRank: 2)
!2048 = !DILocation(line: 1072, column: 26, scope: !2002, atomGroup: 13, atomRank: 2)
!2049 = !DILocation(line: 1073, column: 17, scope: !2002)
!2050 = !DILocation(line: 1074, column: 17, scope: !2002)
!2051 = !DILocation(line: 1075, column: 17, scope: !2002, atomGroup: 14, atomRank: 1)
!2052 = !DILocation(line: 1077, column: 9, scope: !2003)
!2053 = !DILocation(line: 1078, column: 9, scope: !2003)
!2054 = !DILocation(line: 1079, column: 13, scope: !2055)
!2055 = distinct !DILexicalBlock(scope: !2003, file: !30, line: 1079, column: 13)
!2056 = !DILocation(line: 1079, column: 44, scope: !2055)
!2057 = !DILocation(line: 1079, column: 50, scope: !2055, atomGroup: 15, atomRank: 2)
!2058 = !DILocation(line: 1079, column: 50, scope: !2055, atomGroup: 15, atomRank: 1)
!2059 = !DILocation(line: 1080, column: 13, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !2055, file: !30, line: 1079, column: 56)
!2061 = !DILocation(line: 1081, column: 9, scope: !2060)
!2062 = !DILocation(line: 1082, column: 9, scope: !2003)
!2063 = !DILocation(line: 1084, column: 15, scope: !2009, atomGroup: 16, atomRank: 1)
!2064 = !DILocation(line: 1085, column: 13, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !2008, file: !30, line: 1085, column: 13)
!2066 = !DILocation(line: 1085, column: 13, scope: !2065, atomGroup: 17, atomRank: 2)
!2067 = !DILocation(line: 1085, column: 13, scope: !2065, atomGroup: 17, atomRank: 1)
!2068 = !DILocation(line: 1086, column: 13, scope: !2069)
!2069 = distinct !DILexicalBlock(scope: !2065, file: !30, line: 1085, column: 47)
!2070 = !DILocation(line: 1087, column: 13, scope: !2069)
!2071 = !DILocation(line: 1088, column: 9, scope: !2069)
!2072 = !DILocation(line: 1089, column: 9, scope: !2008)
!2073 = !DILocation(line: 1090, column: 9, scope: !2008)
!2074 = !DILocation(line: 1091, column: 35, scope: !2007, atomGroup: 18, atomRank: 2)
!2075 = !DILocation(line: 0, scope: !2007)
!2076 = !DILocation(line: 1091, column: 88, scope: !2007)
!2077 = !DILocation(line: 1092, column: 5, scope: !2008)
!2078 = !DILocation(line: 1093, column: 1, scope: !1992, atomGroup: 20, atomRank: 1)
!2079 = !DISubprogram(name: "BtlMoveParam_GetAccel", scope: !30, file: !30, line: 1039, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2080 = distinct !DISubprogram(name: "BtlAct_DescendHandler", scope: !30, file: !30, line: 1096, type: !31, scopeLine: 1096, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2081, keyInstructions: true)
!2081 = !{!2082, !2083, !2084, !2085, !2086, !2087, !2088, !2092, !2093, !2100, !2101, !2103}
!2082 = !DILocalVariable(name: "chr", arg: 1, scope: !2080, file: !30, line: 1096, type: !33)
!2083 = !DILocalVariable(name: "phase", arg: 2, scope: !2080, file: !30, line: 1096, type: !16)
!2084 = !DILocalVariable(name: "motion", scope: !2080, file: !30, line: 1097, type: !16)
!2085 = !DILocalVariable(name: "speed", scope: !2080, file: !30, line: 1098, type: !19)
!2086 = !DILocalVariable(name: "vspeed", scope: !2080, file: !30, line: 1099, type: !19)
!2087 = !DILocalVariable(name: "vaccel", scope: !2080, file: !30, line: 1100, type: !19)
!2088 = !DILocalVariable(name: "__r2l94", scope: !2089, file: !30, line: 1112, type: !16)
!2089 = distinct !DILexicalBlock(scope: !2090, file: !30, line: 1112, column: 18)
!2090 = distinct !DILexicalBlock(scope: !2091, file: !30, line: 1111, column: 21)
!2091 = distinct !DILexicalBlock(scope: !2080, file: !30, line: 1111, column: 9)
!2092 = !DILocalVariable(name: "__r2l95", scope: !2089, file: !30, line: 1112, type: !33)
!2093 = !DILocalVariable(name: "__r2l96", scope: !2094, file: !30, line: 1159, type: !16)
!2094 = distinct !DILexicalBlock(scope: !2095, file: !30, line: 1159, column: 22)
!2095 = distinct !DILexicalBlock(scope: !2096, file: !30, line: 1156, column: 55)
!2096 = distinct !DILexicalBlock(scope: !2097, file: !30, line: 1156, column: 21)
!2097 = distinct !DILexicalBlock(scope: !2098, file: !30, line: 1153, column: 37)
!2098 = distinct !DILexicalBlock(scope: !2099, file: !30, line: 1152, column: 21)
!2099 = distinct !DILexicalBlock(scope: !2080, file: !30, line: 1152, column: 9)
!2100 = !DILocalVariable(name: "__r2l97", scope: !2094, file: !30, line: 1159, type: !33)
!2101 = !DILocalVariable(name: "__r2l98", scope: !2102, file: !30, line: 1173, type: !16)
!2102 = distinct !DILexicalBlock(scope: !2098, file: !30, line: 1173, column: 10)
!2103 = !DILocalVariable(name: "__r2l99", scope: !2102, file: !30, line: 1173, type: !33)
!2104 = !DILocation(line: 0, scope: !2080)
!2105 = !DILocation(line: 1102, column: 15, scope: !2106, atomGroup: 1, atomRank: 1)
!2106 = distinct !DILexicalBlock(scope: !2080, file: !30, line: 1102, column: 9)
!2107 = !DILocation(line: 1104, column: 18, scope: !2108)
!2108 = distinct !DILexicalBlock(scope: !2109, file: !30, line: 1104, column: 13)
!2109 = distinct !DILexicalBlock(scope: !2106, file: !30, line: 1102, column: 21)
!2110 = !DILocation(line: 1104, column: 25, scope: !2108, atomGroup: 3, atomRank: 2)
!2111 = !DILocation(line: 1104, column: 25, scope: !2108, atomGroup: 3, atomRank: 1)
!2112 = !DILocation(line: 1106, column: 13, scope: !2113)
!2113 = distinct !DILexicalBlock(scope: !2108, file: !30, line: 1104, column: 30)
!2114 = !DILocation(line: 1107, column: 9, scope: !2113)
!2115 = !DILocation(line: 0, scope: !2109)
!2116 = !DILocation(line: 1108, column: 9, scope: !2109)
!2117 = !DILocation(line: 1109, column: 9, scope: !2109)
!2118 = !DILocation(line: 1111, column: 15, scope: !2091, atomGroup: 5, atomRank: 1)
!2119 = !DILocation(line: 1112, column: 43, scope: !2089, atomGroup: 7, atomRank: 2)
!2120 = !DILocation(line: 0, scope: !2089)
!2121 = !DILocation(line: 1112, column: 102, scope: !2089, atomGroup: 6, atomRank: 2)
!2122 = !DILocation(line: 1112, column: 148, scope: !2090)
!2123 = !DILocation(line: 1112, column: 146, scope: !2090, atomGroup: 6, atomRank: 2)
!2124 = !DILocation(line: 1113, column: 18, scope: !2090, atomGroup: 9, atomRank: 2)
!2125 = !DILocation(line: 1114, column: 18, scope: !2090, atomGroup: 10, atomRank: 2)
!2126 = !DILocation(line: 1115, column: 17, scope: !2090, atomGroup: 11, atomRank: 2)
!2127 = !DILocation(line: 1115, column: 9, scope: !2090, atomGroup: 11, atomRank: 1)
!2128 = !DILocation(line: 1117, column: 17, scope: !2129)
!2129 = distinct !DILexicalBlock(scope: !2090, file: !30, line: 1115, column: 37)
!2130 = !DILocation(line: 1118, column: 17, scope: !2129)
!2131 = !DILocation(line: 1119, column: 17, scope: !2129, atomGroup: 12, atomRank: 1)
!2132 = !DILocation(line: 1121, column: 21, scope: !2133)
!2133 = distinct !DILexicalBlock(scope: !2129, file: !30, line: 1121, column: 21)
!2134 = !DILocation(line: 1121, column: 21, scope: !2133, atomGroup: 13, atomRank: 2)
!2135 = !DILocation(line: 1121, column: 21, scope: !2133, atomGroup: 13, atomRank: 1)
!2136 = !DILocation(line: 1122, column: 21, scope: !2137)
!2137 = distinct !DILexicalBlock(scope: !2133, file: !30, line: 1121, column: 41)
!2138 = !DILocation(line: 1123, column: 17, scope: !2137)
!2139 = !DILocation(line: 1124, column: 17, scope: !2129)
!2140 = !DILocation(line: 1125, column: 21, scope: !2141)
!2141 = distinct !DILexicalBlock(scope: !2129, file: !30, line: 1125, column: 21)
!2142 = !DILocation(line: 1125, column: 51, scope: !2141, atomGroup: 14, atomRank: 2)
!2143 = !DILocation(line: 1125, column: 51, scope: !2141, atomGroup: 14, atomRank: 1)
!2144 = !DILocation(line: 1126, column: 26, scope: !2145)
!2145 = distinct !DILexicalBlock(scope: !2146, file: !30, line: 1126, column: 25)
!2146 = distinct !DILexicalBlock(scope: !2141, file: !30, line: 1125, column: 68)
!2147 = !DILocation(line: 1126, column: 26, scope: !2145, atomGroup: 15, atomRank: 2)
!2148 = !DILocation(line: 1126, column: 49, scope: !2145, atomGroup: 15, atomRank: 1)
!2149 = !DILocation(line: 1126, column: 52, scope: !2145)
!2150 = !DILocation(line: 1126, column: 52, scope: !2145, atomGroup: 16, atomRank: 2)
!2151 = !DILocation(line: 1126, column: 77, scope: !2145, atomGroup: 16, atomRank: 1)
!2152 = !DILocation(line: 1126, column: 80, scope: !2145)
!2153 = !DILocation(line: 1126, column: 103, scope: !2145, atomGroup: 17, atomRank: 2)
!2154 = !DILocation(line: 1126, column: 77, scope: !2145, atomGroup: 17, atomRank: 1)
!2155 = !DILocation(line: 1127, column: 31, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !2157, file: !30, line: 1127, column: 29)
!2157 = distinct !DILexicalBlock(scope: !2145, file: !30, line: 1126, column: 123)
!2158 = !DILocation(line: 1127, column: 52, scope: !2156)
!2159 = !DILocation(line: 1127, column: 58, scope: !2156)
!2160 = !DILocation(line: 1127, column: 58, scope: !2156, atomGroup: 18, atomRank: 2)
!2161 = !DILocation(line: 1127, column: 29, scope: !2156, atomGroup: 18, atomRank: 1)
!2162 = !DILocation(line: 1128, column: 29, scope: !2163)
!2163 = distinct !DILexicalBlock(scope: !2156, file: !30, line: 1127, column: 67)
!2164 = !DILocation(line: 1129, column: 29, scope: !2163)
!2165 = !DILocation(line: 1130, column: 25, scope: !2163)
!2166 = !DILocation(line: 1133, column: 17, scope: !2129)
!2167 = !DILocation(line: 1134, column: 17, scope: !2129)
!2168 = !DILocation(line: 1135, column: 17, scope: !2129)
!2169 = !DILocation(line: 1136, column: 17, scope: !2129, atomGroup: 19, atomRank: 1)
!2170 = !DILocation(line: 1138, column: 17, scope: !2129)
!2171 = !DILocation(line: 1139, column: 21, scope: !2172)
!2172 = distinct !DILexicalBlock(scope: !2129, file: !30, line: 1139, column: 21)
!2173 = !DILocation(line: 1139, column: 21, scope: !2172, atomGroup: 20, atomRank: 2)
!2174 = !DILocation(line: 1139, column: 21, scope: !2172, atomGroup: 20, atomRank: 1)
!2175 = !DILocation(line: 1140, column: 21, scope: !2176)
!2176 = distinct !DILexicalBlock(scope: !2172, file: !30, line: 1139, column: 46)
!2177 = !DILocation(line: 1140, column: 34, scope: !2176, atomGroup: 21, atomRank: 1)
!2178 = !DILocation(line: 1141, column: 17, scope: !2176)
!2179 = !DILocation(line: 1142, column: 17, scope: !2129)
!2180 = !DILocation(line: 1143, column: 17, scope: !2129)
!2181 = !DILocation(line: 1144, column: 17, scope: !2129, atomGroup: 22, atomRank: 1)
!2182 = !DILocation(line: 1146, column: 9, scope: !2090)
!2183 = !DILocation(line: 1147, column: 13, scope: !2184)
!2184 = distinct !DILexicalBlock(scope: !2090, file: !30, line: 1147, column: 13)
!2185 = !DILocation(line: 1147, column: 44, scope: !2184)
!2186 = !DILocation(line: 1147, column: 50, scope: !2184, atomGroup: 23, atomRank: 2)
!2187 = !DILocation(line: 1147, column: 50, scope: !2184, atomGroup: 23, atomRank: 1)
!2188 = !DILocation(line: 1148, column: 13, scope: !2189)
!2189 = distinct !DILexicalBlock(scope: !2184, file: !30, line: 1147, column: 56)
!2190 = !DILocation(line: 1149, column: 9, scope: !2189)
!2191 = !DILocation(line: 1150, column: 9, scope: !2090)
!2192 = !DILocation(line: 1152, column: 15, scope: !2099, atomGroup: 24, atomRank: 1)
!2193 = !DILocation(line: 1153, column: 17, scope: !2098, atomGroup: 25, atomRank: 2)
!2194 = !DILocation(line: 1153, column: 9, scope: !2098, atomGroup: 25, atomRank: 1)
!2195 = !DILocation(line: 1156, column: 21, scope: !2096)
!2196 = !DILocation(line: 1156, column: 21, scope: !2096, atomGroup: 26, atomRank: 2)
!2197 = !DILocation(line: 1156, column: 21, scope: !2096, atomGroup: 26, atomRank: 1)
!2198 = !DILocation(line: 1157, column: 21, scope: !2095)
!2199 = !DILocation(line: 1158, column: 21, scope: !2095)
!2200 = !DILocation(line: 1159, column: 47, scope: !2094, atomGroup: 27, atomRank: 2)
!2201 = !DILocation(line: 0, scope: !2094)
!2202 = !DILocation(line: 1160, column: 17, scope: !2095)
!2203 = !DILocation(line: 1163, column: 21, scope: !2204)
!2204 = distinct !DILexicalBlock(scope: !2097, file: !30, line: 1163, column: 21)
!2205 = !DILocation(line: 1163, column: 34, scope: !2204, atomGroup: 30, atomRank: 2)
!2206 = !DILocation(line: 1163, column: 34, scope: !2204, atomGroup: 30, atomRank: 1)
!2207 = !DILocation(line: 1164, column: 25, scope: !2208)
!2208 = distinct !DILexicalBlock(scope: !2209, file: !30, line: 1164, column: 25)
!2209 = distinct !DILexicalBlock(scope: !2204, file: !30, line: 1163, column: 40)
!2210 = !DILocation(line: 1164, column: 25, scope: !2208, atomGroup: 31, atomRank: 2)
!2211 = !DILocation(line: 0, scope: !2097)
!2212 = !DILocation(line: 1172, column: 9, scope: !2098)
!2213 = !DILocation(line: 1173, column: 35, scope: !2102, atomGroup: 33, atomRank: 2)
!2214 = !DILocation(line: 0, scope: !2102)
!2215 = !DILocation(line: 1173, column: 88, scope: !2102)
!2216 = !DILocation(line: 1174, column: 5, scope: !2098)
!2217 = !DILocation(line: 1175, column: 1, scope: !2080, atomGroup: 35, atomRank: 1)
!2218 = distinct !DISubprogram(name: "BtlAct_HopHandler", scope: !30, file: !30, line: 1181, type: !31, scopeLine: 1181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2219, keyInstructions: true)
!2219 = !{!2220, !2221, !2222, !2223, !2224, !2225, !2226, !2230, !2231, !2235}
!2220 = !DILocalVariable(name: "chr", arg: 1, scope: !2218, file: !30, line: 1181, type: !33)
!2221 = !DILocalVariable(name: "phase", arg: 2, scope: !2218, file: !30, line: 1181, type: !16)
!2222 = !DILocalVariable(name: "fade", scope: !2218, file: !30, line: 1182, type: !19)
!2223 = !DILocalVariable(name: "speed", scope: !2218, file: !30, line: 1183, type: !19)
!2224 = !DILocalVariable(name: "vspeed", scope: !2218, file: !30, line: 1184, type: !19)
!2225 = !DILocalVariable(name: "vaccel", scope: !2218, file: !30, line: 1185, type: !19)
!2226 = !DILocalVariable(name: "__r2l100", scope: !2227, file: !30, line: 1195, type: !16)
!2227 = distinct !DILexicalBlock(scope: !2228, file: !30, line: 1195, column: 18)
!2228 = distinct !DILexicalBlock(scope: !2229, file: !30, line: 1193, column: 21)
!2229 = distinct !DILexicalBlock(scope: !2218, file: !30, line: 1193, column: 9)
!2230 = !DILocalVariable(name: "__r2l101", scope: !2227, file: !30, line: 1195, type: !33)
!2231 = !DILocalVariable(name: "__r2l102", scope: !2232, file: !30, line: 1214, type: !16)
!2232 = distinct !DILexicalBlock(scope: !2233, file: !30, line: 1214, column: 10)
!2233 = distinct !DILexicalBlock(scope: !2234, file: !30, line: 1211, column: 21)
!2234 = distinct !DILexicalBlock(scope: !2218, file: !30, line: 1211, column: 9)
!2235 = !DILocalVariable(name: "__r2l103", scope: !2232, file: !30, line: 1214, type: !33)
!2236 = !DILocation(line: 0, scope: !2218)
!2237 = !DILocation(line: 1187, column: 15, scope: !2238, atomGroup: 1, atomRank: 1)
!2238 = distinct !DILexicalBlock(scope: !2218, file: !30, line: 1187, column: 9)
!2239 = !DILocation(line: 1188, column: 9, scope: !2240)
!2240 = distinct !DILexicalBlock(scope: !2238, file: !30, line: 1187, column: 21)
!2241 = !DILocation(line: 1189, column: 9, scope: !2240)
!2242 = !DILocation(line: 1190, column: 9, scope: !2240)
!2243 = !DILocation(line: 1191, column: 9, scope: !2240)
!2244 = !DILocation(line: 1191, column: 30, scope: !2240)
!2245 = !DILocation(line: 1191, column: 40, scope: !2240, atomGroup: 2, atomRank: 1)
!2246 = !DILocation(line: 1193, column: 15, scope: !2229, atomGroup: 3, atomRank: 1)
!2247 = !DILocation(line: 1195, column: 44, scope: !2227, atomGroup: 6, atomRank: 2)
!2248 = !DILocation(line: 0, scope: !2227)
!2249 = !DILocation(line: 1195, column: 104, scope: !2227, atomGroup: 5, atomRank: 2)
!2250 = !DILocation(line: 1196, column: 18, scope: !2228, atomGroup: 8, atomRank: 2)
!2251 = !DILocation(line: 1197, column: 18, scope: !2228, atomGroup: 9, atomRank: 2)
!2252 = !DILocation(line: 1198, column: 17, scope: !2228)
!2253 = !DILocation(line: 1198, column: 14, scope: !2228, atomGroup: 10, atomRank: 2)
!2254 = !DILocation(line: 1199, column: 18, scope: !2228)
!2255 = !DILocation(line: 1199, column: 47, scope: !2228)
!2256 = !DILocation(line: 1199, column: 15, scope: !2228, atomGroup: 11, atomRank: 2)
!2257 = !DILocation(line: 1201, column: 16, scope: !2228, atomGroup: 13, atomRank: 2)
!2258 = !DILocation(line: 1202, column: 13, scope: !2259)
!2259 = distinct !DILexicalBlock(scope: !2228, file: !30, line: 1202, column: 13)
!2260 = !DILocation(line: 1202, column: 13, scope: !2259, atomGroup: 14, atomRank: 2)
!2261 = !DILocation(line: 1202, column: 13, scope: !2259, atomGroup: 14, atomRank: 1)
!2262 = !DILocation(line: 1203, column: 13, scope: !2263)
!2263 = distinct !DILexicalBlock(scope: !2259, file: !30, line: 1202, column: 38)
!2264 = !DILocation(line: 1204, column: 9, scope: !2263)
!2265 = !DILocation(line: 1205, column: 9, scope: !2228)
!2266 = !DILocation(line: 1206, column: 35, scope: !2228)
!2267 = !DILocation(line: 1206, column: 9, scope: !2228)
!2268 = !DILocation(line: 1207, column: 9, scope: !2228)
!2269 = !DILocation(line: 1208, column: 9, scope: !2228)
!2270 = !DILocation(line: 1209, column: 9, scope: !2228)
!2271 = !DILocation(line: 1211, column: 15, scope: !2234, atomGroup: 15, atomRank: 1)
!2272 = !DILocation(line: 1212, column: 9, scope: !2233)
!2273 = !DILocation(line: 1213, column: 9, scope: !2233)
!2274 = !DILocation(line: 1214, column: 36, scope: !2232, atomGroup: 16, atomRank: 2)
!2275 = !DILocation(line: 0, scope: !2232)
!2276 = !DILocation(line: 1214, column: 90, scope: !2232)
!2277 = !DILocation(line: 1215, column: 5, scope: !2233)
!2278 = !DILocation(line: 1216, column: 1, scope: !2218, atomGroup: 18, atomRank: 1)
!2279 = distinct !DISubprogram(name: "BtlAct_FastAscendHandler", scope: !30, file: !30, line: 1219, type: !31, scopeLine: 1219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2280, keyInstructions: true)
!2280 = !{!2281, !2282, !2283, !2284, !2291, !2292, !2297, !2300, !2301, !2305, !2306, !2308}
!2281 = !DILocalVariable(name: "chr", arg: 1, scope: !2279, file: !30, line: 1219, type: !33)
!2282 = !DILocalVariable(name: "phase", arg: 2, scope: !2279, file: !30, line: 1219, type: !16)
!2283 = !DILocalVariable(name: "vspeed", scope: !2279, file: !30, line: 1220, type: !19)
!2284 = !DILocalVariable(name: "__r2l104", scope: !2285, file: !30, line: 1237, type: !16)
!2285 = distinct !DILexicalBlock(scope: !2286, file: !30, line: 1237, column: 22)
!2286 = distinct !DILexicalBlock(scope: !2287, file: !30, line: 1236, column: 71)
!2287 = distinct !DILexicalBlock(scope: !2288, file: !30, line: 1236, column: 21)
!2288 = distinct !DILexicalBlock(scope: !2289, file: !30, line: 1231, column: 37)
!2289 = distinct !DILexicalBlock(scope: !2290, file: !30, line: 1229, column: 21)
!2290 = distinct !DILexicalBlock(scope: !2279, file: !30, line: 1229, column: 9)
!2291 = !DILocalVariable(name: "__r2l105", scope: !2285, file: !30, line: 1237, type: !33)
!2292 = !DILocalVariable(name: "stop", scope: !2293, file: !30, line: 1264, type: !16)
!2293 = distinct !DILexicalBlock(scope: !2294, file: !30, line: 1263, column: 24)
!2294 = distinct !DILexicalBlock(scope: !2295, file: !30, line: 1260, column: 37)
!2295 = distinct !DILexicalBlock(scope: !2296, file: !30, line: 1259, column: 21)
!2296 = distinct !DILexicalBlock(scope: !2279, file: !30, line: 1259, column: 9)
!2297 = !DILocalVariable(name: "__r2l106", scope: !2298, file: !30, line: 1269, type: !16)
!2298 = distinct !DILexicalBlock(scope: !2299, file: !30, line: 1269, column: 22)
!2299 = distinct !DILexicalBlock(scope: !2293, file: !30, line: 1269, column: 21)
!2300 = !DILocalVariable(name: "__r2l107", scope: !2298, file: !30, line: 1269, type: !33)
!2301 = !DILocalVariable(name: "__r2l108", scope: !2302, file: !30, line: 1284, type: !16)
!2302 = distinct !DILexicalBlock(scope: !2303, file: !30, line: 1284, column: 22)
!2303 = distinct !DILexicalBlock(scope: !2304, file: !30, line: 1281, column: 40)
!2304 = distinct !DILexicalBlock(scope: !2294, file: !30, line: 1281, column: 21)
!2305 = !DILocalVariable(name: "__r2l109", scope: !2302, file: !30, line: 1284, type: !33)
!2306 = !DILocalVariable(name: "__r2l110", scope: !2307, file: !30, line: 1289, type: !16)
!2307 = distinct !DILexicalBlock(scope: !2295, file: !30, line: 1289, column: 10)
!2308 = !DILocalVariable(name: "__r2l111", scope: !2307, file: !30, line: 1289, type: !33)
!2309 = !DILocation(line: 0, scope: !2279)
!2310 = !DILocation(line: 1222, column: 15, scope: !2311, atomGroup: 1, atomRank: 1)
!2311 = distinct !DILexicalBlock(scope: !2279, file: !30, line: 1222, column: 9)
!2312 = !DILocation(line: 1223, column: 9, scope: !2313)
!2313 = distinct !DILexicalBlock(scope: !2311, file: !30, line: 1222, column: 21)
!2314 = !DILocation(line: 1224, column: 9, scope: !2313)
!2315 = !DILocation(line: 1225, column: 18, scope: !2316)
!2316 = distinct !DILexicalBlock(scope: !2313, file: !30, line: 1225, column: 13)
!2317 = !DILocation(line: 1225, column: 25, scope: !2316, atomGroup: 2, atomRank: 2)
!2318 = !DILocation(line: 1225, column: 25, scope: !2316, atomGroup: 2, atomRank: 1)
!2319 = !DILocation(line: 1226, column: 18, scope: !2320)
!2320 = distinct !DILexicalBlock(scope: !2316, file: !30, line: 1225, column: 30)
!2321 = !DILocation(line: 1226, column: 26, scope: !2320)
!2322 = !DILocation(line: 1226, column: 26, scope: !2320, atomGroup: 3, atomRank: 2)
!2323 = !DILocation(line: 1226, column: 26, scope: !2320, atomGroup: 3, atomRank: 1)
!2324 = !DILocation(line: 1227, column: 9, scope: !2320)
!2325 = !DILocation(line: 1230, column: 19, scope: !2289)
!2326 = !DILocation(line: 1231, column: 17, scope: !2289, atomGroup: 6, atomRank: 2)
!2327 = !DILocation(line: 1231, column: 9, scope: !2289, atomGroup: 6, atomRank: 1)
!2328 = !DILocation(line: 1233, column: 26, scope: !2329)
!2329 = distinct !DILexicalBlock(scope: !2288, file: !30, line: 1233, column: 21)
!2330 = !DILocation(line: 1233, column: 21, scope: !2329)
!2331 = !DILocation(line: 1233, column: 34, scope: !2329)
!2332 = !DILocation(line: 1233, column: 34, scope: !2329, atomGroup: 7, atomRank: 2)
!2333 = !DILocation(line: 1233, column: 34, scope: !2329, atomGroup: 7, atomRank: 1)
!2334 = !DILocation(line: 1234, column: 21, scope: !2335)
!2335 = distinct !DILexicalBlock(scope: !2329, file: !30, line: 1233, column: 39)
!2336 = !DILocation(line: 1235, column: 17, scope: !2335)
!2337 = !DILocation(line: 1236, column: 21, scope: !2287)
!2338 = !DILocation(line: 1236, column: 21, scope: !2287, atomGroup: 8, atomRank: 2)
!2339 = !DILocation(line: 1236, column: 21, scope: !2287, atomGroup: 8, atomRank: 1)
!2340 = !DILocation(line: 1237, column: 48, scope: !2285, atomGroup: 9, atomRank: 2)
!2341 = !DILocation(line: 0, scope: !2285)
!2342 = !DILocation(line: 1237, column: 107, scope: !2285)
!2343 = !DILocation(line: 1238, column: 21, scope: !2286)
!2344 = !DILocation(line: 1239, column: 17, scope: !2286)
!2345 = !DILocation(line: 1240, column: 17, scope: !2288)
!2346 = !DILocation(line: 1241, column: 17, scope: !2288, atomGroup: 11, atomRank: 1)
!2347 = !DILocation(line: 1230, column: 18, scope: !2289, atomGroup: 5, atomRank: 2)
!2348 = !DILocation(line: 1243, column: 17, scope: !2288)
!2349 = !DILocation(line: 1244, column: 17, scope: !2288)
!2350 = !DILocation(line: 1245, column: 17, scope: !2288)
!2351 = !DILocation(line: 1246, column: 17, scope: !2288)
!2352 = !DILocation(line: 1247, column: 17, scope: !2288)
!2353 = !DILocation(line: 1248, column: 17, scope: !2288, atomGroup: 12, atomRank: 1)
!2354 = !DILocation(line: 1250, column: 21, scope: !2355)
!2355 = distinct !DILexicalBlock(scope: !2288, file: !30, line: 1250, column: 21)
!2356 = !DILocation(line: 1250, column: 21, scope: !2355, atomGroup: 13, atomRank: 2)
!2357 = !DILocation(line: 1250, column: 21, scope: !2355, atomGroup: 13, atomRank: 1)
!2358 = !DILocation(line: 1251, column: 21, scope: !2359)
!2359 = distinct !DILexicalBlock(scope: !2355, file: !30, line: 1250, column: 46)
!2360 = !DILocation(line: 1251, column: 34, scope: !2359, atomGroup: 14, atomRank: 1)
!2361 = !DILocation(line: 1252, column: 17, scope: !2359)
!2362 = !DILocation(line: 1253, column: 17, scope: !2288)
!2363 = !DILocation(line: 1254, column: 17, scope: !2288, atomGroup: 15, atomRank: 1)
!2364 = !DILocation(line: 1256, column: 9, scope: !2289)
!2365 = !DILocation(line: 1257, column: 9, scope: !2289)
!2366 = !DILocation(line: 1259, column: 15, scope: !2296, atomGroup: 16, atomRank: 1)
!2367 = !DILocation(line: 1260, column: 17, scope: !2295, atomGroup: 17, atomRank: 2)
!2368 = !DILocation(line: 1260, column: 9, scope: !2295, atomGroup: 17, atomRank: 1)
!2369 = !DILocation(line: 0, scope: !2293)
!2370 = !DILocation(line: 1266, column: 21, scope: !2371)
!2371 = distinct !DILexicalBlock(scope: !2293, file: !30, line: 1266, column: 21)
!2372 = !DILocation(line: 1266, column: 21, scope: !2371, atomGroup: 19, atomRank: 2)
!2373 = !DILocation(line: 1269, column: 48, scope: !2298, atomGroup: 21, atomRank: 2)
!2374 = !DILocation(line: 0, scope: !2298)
!2375 = !DILocation(line: 1269, column: 111, scope: !2298)
!2376 = !DILocation(line: 1269, column: 21, scope: !2299, atomGroup: 23, atomRank: 2)
!2377 = !DILocation(line: 1272, column: 21, scope: !2378)
!2378 = distinct !DILexicalBlock(scope: !2293, file: !30, line: 1272, column: 21)
!2379 = !DILocation(line: 1272, column: 21, scope: !2378, atomGroup: 25, atomRank: 2)
!2380 = !DILocation(line: 1272, column: 21, scope: !2378, atomGroup: 25, atomRank: 1)
!2381 = !DILocation(line: 1275, column: 21, scope: !2382, atomGroup: 27, atomRank: 2)
!2382 = distinct !DILexicalBlock(scope: !2293, file: !30, line: 1275, column: 21)
!2383 = !DILocation(line: 1275, column: 21, scope: !2382, atomGroup: 27, atomRank: 1)
!2384 = !DILocation(line: 1276, column: 21, scope: !2385)
!2385 = distinct !DILexicalBlock(scope: !2382, file: !30, line: 1275, column: 27)
!2386 = !DILocation(line: 1277, column: 17, scope: !2385)
!2387 = !DILocation(line: 1281, column: 21, scope: !2304)
!2388 = !DILocation(line: 1281, column: 34, scope: !2304, atomGroup: 29, atomRank: 2)
!2389 = !DILocation(line: 1281, column: 34, scope: !2304, atomGroup: 29, atomRank: 1)
!2390 = !DILocation(line: 1282, column: 21, scope: !2303)
!2391 = !DILocation(line: 1283, column: 21, scope: !2303)
!2392 = !DILocation(line: 1284, column: 48, scope: !2302, atomGroup: 30, atomRank: 2)
!2393 = !DILocation(line: 0, scope: !2302)
!2394 = !DILocation(line: 1284, column: 102, scope: !2302)
!2395 = !DILocation(line: 1285, column: 17, scope: !2303)
!2396 = !DILocation(line: 1288, column: 9, scope: !2295)
!2397 = !DILocation(line: 1289, column: 36, scope: !2307, atomGroup: 33, atomRank: 2)
!2398 = !DILocation(line: 0, scope: !2307)
!2399 = !DILocation(line: 1289, column: 90, scope: !2307)
!2400 = !DILocation(line: 1290, column: 5, scope: !2295)
!2401 = !DILocation(line: 1291, column: 1, scope: !2279, atomGroup: 35, atomRank: 1)
!2402 = !DISubprogram(name: "BtlParam_GetDashSound", scope: !30, file: !30, line: 1177, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2403 = !DISubprogram(name: "BtlChar_Vibrate", scope: !30, file: !30, line: 46, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2404 = !DISubprogram(name: "BtlChar_SetVibration", scope: !30, file: !30, line: 45, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2405 = !DISubprogram(name: "BtlMoveParam_GetKiCost", scope: !30, file: !30, line: 1178, type: !31, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2406 = distinct !DISubprogram(name: "BtlAct_FastDescendHandler", scope: !30, file: !30, line: 1294, type: !31, scopeLine: 1294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2407, keyInstructions: true)
!2407 = !{!2408, !2409, !2410, !2411, !2418, !2419, !2424, !2427, !2428, !2432, !2433, !2435}
!2408 = !DILocalVariable(name: "chr", arg: 1, scope: !2406, file: !30, line: 1294, type: !33)
!2409 = !DILocalVariable(name: "phase", arg: 2, scope: !2406, file: !30, line: 1294, type: !16)
!2410 = !DILocalVariable(name: "vspeed", scope: !2406, file: !30, line: 1295, type: !19)
!2411 = !DILocalVariable(name: "__r2l112", scope: !2412, file: !30, line: 1312, type: !16)
!2412 = distinct !DILexicalBlock(scope: !2413, file: !30, line: 1312, column: 22)
!2413 = distinct !DILexicalBlock(scope: !2414, file: !30, line: 1311, column: 71)
!2414 = distinct !DILexicalBlock(scope: !2415, file: !30, line: 1311, column: 21)
!2415 = distinct !DILexicalBlock(scope: !2416, file: !30, line: 1306, column: 37)
!2416 = distinct !DILexicalBlock(scope: !2417, file: !30, line: 1304, column: 21)
!2417 = distinct !DILexicalBlock(scope: !2406, file: !30, line: 1304, column: 9)
!2418 = !DILocalVariable(name: "__r2l113", scope: !2412, file: !30, line: 1312, type: !33)
!2419 = !DILocalVariable(name: "stop", scope: !2420, file: !30, line: 1339, type: !16)
!2420 = distinct !DILexicalBlock(scope: !2421, file: !30, line: 1338, column: 24)
!2421 = distinct !DILexicalBlock(scope: !2422, file: !30, line: 1335, column: 37)
!2422 = distinct !DILexicalBlock(scope: !2423, file: !30, line: 1334, column: 21)
!2423 = distinct !DILexicalBlock(scope: !2406, file: !30, line: 1334, column: 9)
!2424 = !DILocalVariable(name: "__r2l114", scope: !2425, file: !30, line: 1352, type: !16)
!2425 = distinct !DILexicalBlock(scope: !2426, file: !30, line: 1352, column: 22)
!2426 = distinct !DILexicalBlock(scope: !2420, file: !30, line: 1352, column: 21)
!2427 = !DILocalVariable(name: "__r2l115", scope: !2425, file: !30, line: 1352, type: !33)
!2428 = !DILocalVariable(name: "__r2l116", scope: !2429, file: !30, line: 1364, type: !16)
!2429 = distinct !DILexicalBlock(scope: !2430, file: !30, line: 1364, column: 22)
!2430 = distinct !DILexicalBlock(scope: !2431, file: !30, line: 1361, column: 40)
!2431 = distinct !DILexicalBlock(scope: !2421, file: !30, line: 1361, column: 21)
!2432 = !DILocalVariable(name: "__r2l117", scope: !2429, file: !30, line: 1364, type: !33)
!2433 = !DILocalVariable(name: "__r2l118", scope: !2434, file: !30, line: 1369, type: !16)
!2434 = distinct !DILexicalBlock(scope: !2422, file: !30, line: 1369, column: 10)
!2435 = !DILocalVariable(name: "__r2l119", scope: !2434, file: !30, line: 1369, type: !33)
!2436 = !DILocation(line: 0, scope: !2406)
!2437 = !DILocation(line: 1297, column: 15, scope: !2438, atomGroup: 1, atomRank: 1)
!2438 = distinct !DILexicalBlock(scope: !2406, file: !30, line: 1297, column: 9)
!2439 = !DILocation(line: 1298, column: 9, scope: !2440)
!2440 = distinct !DILexicalBlock(scope: !2438, file: !30, line: 1297, column: 21)
!2441 = !DILocation(line: 1299, column: 9, scope: !2440)
!2442 = !DILocation(line: 1300, column: 18, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2440, file: !30, line: 1300, column: 13)
!2444 = !DILocation(line: 1300, column: 25, scope: !2443, atomGroup: 2, atomRank: 2)
!2445 = !DILocation(line: 1300, column: 25, scope: !2443, atomGroup: 2, atomRank: 1)
!2446 = !DILocation(line: 1301, column: 18, scope: !2447)
!2447 = distinct !DILexicalBlock(scope: !2443, file: !30, line: 1300, column: 30)
!2448 = !DILocation(line: 1301, column: 26, scope: !2447)
!2449 = !DILocation(line: 1301, column: 26, scope: !2447, atomGroup: 3, atomRank: 2)
!2450 = !DILocation(line: 1301, column: 26, scope: !2447, atomGroup: 3, atomRank: 1)
!2451 = !DILocation(line: 1302, column: 9, scope: !2447)
!2452 = !DILocation(line: 1305, column: 18, scope: !2416, atomGroup: 5, atomRank: 2)
!2453 = !DILocation(line: 1306, column: 17, scope: !2416, atomGroup: 6, atomRank: 2)
!2454 = !DILocation(line: 1306, column: 9, scope: !2416, atomGroup: 6, atomRank: 1)
!2455 = !DILocation(line: 1308, column: 26, scope: !2456)
!2456 = distinct !DILexicalBlock(scope: !2415, file: !30, line: 1308, column: 21)
!2457 = !DILocation(line: 1308, column: 21, scope: !2456)
!2458 = !DILocation(line: 1308, column: 34, scope: !2456)
!2459 = !DILocation(line: 1308, column: 34, scope: !2456, atomGroup: 7, atomRank: 2)
!2460 = !DILocation(line: 1308, column: 34, scope: !2456, atomGroup: 7, atomRank: 1)
!2461 = !DILocation(line: 1309, column: 21, scope: !2462)
!2462 = distinct !DILexicalBlock(scope: !2456, file: !30, line: 1308, column: 39)
!2463 = !DILocation(line: 1310, column: 17, scope: !2462)
!2464 = !DILocation(line: 1311, column: 21, scope: !2414)
!2465 = !DILocation(line: 1311, column: 21, scope: !2414, atomGroup: 8, atomRank: 2)
!2466 = !DILocation(line: 1311, column: 21, scope: !2414, atomGroup: 8, atomRank: 1)
!2467 = !DILocation(line: 1312, column: 48, scope: !2412, atomGroup: 9, atomRank: 2)
!2468 = !DILocation(line: 0, scope: !2412)
!2469 = !DILocation(line: 1312, column: 107, scope: !2412)
!2470 = !DILocation(line: 1313, column: 21, scope: !2413)
!2471 = !DILocation(line: 1314, column: 17, scope: !2413)
!2472 = !DILocation(line: 1315, column: 17, scope: !2415)
!2473 = !DILocation(line: 1316, column: 17, scope: !2415, atomGroup: 11, atomRank: 1)
!2474 = !DILocation(line: 1318, column: 17, scope: !2415)
!2475 = !DILocation(line: 1319, column: 17, scope: !2415)
!2476 = !DILocation(line: 1320, column: 17, scope: !2415)
!2477 = !DILocation(line: 1321, column: 17, scope: !2415)
!2478 = !DILocation(line: 1322, column: 17, scope: !2415)
!2479 = !DILocation(line: 1323, column: 17, scope: !2415, atomGroup: 12, atomRank: 1)
!2480 = !DILocation(line: 1325, column: 21, scope: !2481)
!2481 = distinct !DILexicalBlock(scope: !2415, file: !30, line: 1325, column: 21)
!2482 = !DILocation(line: 1325, column: 21, scope: !2481, atomGroup: 13, atomRank: 2)
!2483 = !DILocation(line: 1325, column: 21, scope: !2481, atomGroup: 13, atomRank: 1)
!2484 = !DILocation(line: 1326, column: 21, scope: !2485)
!2485 = distinct !DILexicalBlock(scope: !2481, file: !30, line: 1325, column: 46)
!2486 = !DILocation(line: 1326, column: 34, scope: !2485, atomGroup: 14, atomRank: 1)
!2487 = !DILocation(line: 1327, column: 17, scope: !2485)
!2488 = !DILocation(line: 1328, column: 17, scope: !2415)
!2489 = !DILocation(line: 1329, column: 17, scope: !2415, atomGroup: 15, atomRank: 1)
!2490 = !DILocation(line: 1331, column: 9, scope: !2416)
!2491 = !DILocation(line: 1332, column: 9, scope: !2416)
!2492 = !DILocation(line: 1334, column: 15, scope: !2423, atomGroup: 16, atomRank: 1)
!2493 = !DILocation(line: 1335, column: 17, scope: !2422, atomGroup: 17, atomRank: 2)
!2494 = !DILocation(line: 1335, column: 9, scope: !2422, atomGroup: 17, atomRank: 1)
!2495 = !DILocation(line: 0, scope: !2420)
!2496 = !DILocation(line: 1341, column: 21, scope: !2497)
!2497 = distinct !DILexicalBlock(scope: !2420, file: !30, line: 1341, column: 21)
!2498 = !DILocation(line: 1341, column: 21, scope: !2497, atomGroup: 19, atomRank: 2)
!2499 = !DILocation(line: 1344, column: 23, scope: !2500)
!2500 = distinct !DILexicalBlock(scope: !2420, file: !30, line: 1344, column: 21)
!2501 = !DILocation(line: 1344, column: 44, scope: !2500)
!2502 = !DILocation(line: 1344, column: 50, scope: !2500)
!2503 = !DILocation(line: 1344, column: 50, scope: !2500, atomGroup: 21, atomRank: 2)
!2504 = !DILocation(line: 1344, column: 64, scope: !2500, atomGroup: 21, atomRank: 1)
!2505 = !DILocation(line: 1344, column: 68, scope: !2500)
!2506 = !DILocation(line: 1344, column: 89, scope: !2500)
!2507 = !DILocation(line: 1344, column: 95, scope: !2500)
!2508 = !DILocation(line: 1344, column: 95, scope: !2500, atomGroup: 22, atomRank: 2)
!2509 = !DILocation(line: 1344, column: 64, scope: !2500, atomGroup: 22, atomRank: 1)
!2510 = !DILocation(line: 1345, column: 25, scope: !2511)
!2511 = distinct !DILexicalBlock(scope: !2512, file: !30, line: 1345, column: 25)
!2512 = distinct !DILexicalBlock(scope: !2500, file: !30, line: 1344, column: 110)
!2513 = !DILocation(line: 1345, column: 55, scope: !2511, atomGroup: 23, atomRank: 2)
!2514 = !DILocation(line: 1345, column: 55, scope: !2511, atomGroup: 23, atomRank: 1)
!2515 = !DILocation(line: 1347, column: 21, scope: !2516)
!2516 = distinct !DILexicalBlock(scope: !2511, file: !30, line: 1345, column: 72)
!2517 = !DILocation(line: 1349, column: 21, scope: !2518)
!2518 = distinct !DILexicalBlock(scope: !2420, file: !30, line: 1349, column: 21)
!2519 = !DILocation(line: 1349, column: 21, scope: !2518, atomGroup: 25, atomRank: 2)
!2520 = !DILocation(line: 1352, column: 48, scope: !2425, atomGroup: 27, atomRank: 2)
!2521 = !DILocation(line: 0, scope: !2425)
!2522 = !DILocation(line: 1352, column: 111, scope: !2425)
!2523 = !DILocation(line: 1352, column: 21, scope: !2426, atomGroup: 29, atomRank: 2)
!2524 = !DILocation(line: 1352, column: 21, scope: !2426, atomGroup: 29, atomRank: 1)
!2525 = !DILocation(line: 1355, column: 21, scope: !2526, atomGroup: 31, atomRank: 1)
!2526 = distinct !DILexicalBlock(scope: !2420, file: !30, line: 1355, column: 21)
!2527 = !DILocation(line: 1356, column: 21, scope: !2528)
!2528 = distinct !DILexicalBlock(scope: !2526, file: !30, line: 1355, column: 27)
!2529 = !DILocation(line: 1357, column: 17, scope: !2528)
!2530 = !DILocation(line: 1361, column: 21, scope: !2431)
!2531 = !DILocation(line: 1361, column: 34, scope: !2431, atomGroup: 33, atomRank: 2)
!2532 = !DILocation(line: 1361, column: 34, scope: !2431, atomGroup: 33, atomRank: 1)
!2533 = !DILocation(line: 1362, column: 21, scope: !2430)
!2534 = !DILocation(line: 1363, column: 21, scope: !2430)
!2535 = !DILocation(line: 1364, column: 48, scope: !2429, atomGroup: 34, atomRank: 2)
!2536 = !DILocation(line: 0, scope: !2429)
!2537 = !DILocation(line: 1364, column: 102, scope: !2429)
!2538 = !DILocation(line: 1365, column: 17, scope: !2430)
!2539 = !DILocation(line: 1368, column: 9, scope: !2422)
!2540 = !DILocation(line: 1369, column: 36, scope: !2434, atomGroup: 37, atomRank: 2)
!2541 = !DILocation(line: 0, scope: !2434)
!2542 = !DILocation(line: 1369, column: 90, scope: !2434)
!2543 = !DILocation(line: 1370, column: 5, scope: !2422)
!2544 = !DILocation(line: 1371, column: 1, scope: !2406, atomGroup: 39, atomRank: 1)
!2545 = distinct !DISubprogram(name: "BtlAct_HomingDashHandler", scope: !30, file: !30, line: 1377, type: !31, scopeLine: 1377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !2546, keyInstructions: true)
!2546 = !{!2547, !2548, !2549, !2550, !2551, !2552, !2553, !2554, !2555, !2556, !2557, !2558, !2559, !2560, !2561, !2562, !2563, !2564, !2565, !2566, !2573, !2574, !2578, !2579, !2581, !2582, !2587, !2590, !2591, !2595, !2596, !2600, !2601, !2603}
!2547 = !DILocalVariable(name: "chr", arg: 1, scope: !2545, file: !30, line: 1377, type: !33)
!2548 = !DILocalVariable(name: "phase", arg: 2, scope: !2545, file: !30, line: 1377, type: !16)
!2549 = !DILocalVariable(name: "slowFrames", scope: !2545, file: !30, line: 1378, type: !444)
!2550 = !DILocalVariable(name: "prev", scope: !2545, file: !30, line: 1379, type: !16)
!2551 = !DILocalVariable(name: "motion", scope: !2545, file: !30, line: 1380, type: !16)
!2552 = !DILocalVariable(name: "voice", scope: !2545, file: !30, line: 1381, type: !16)
!2553 = !DILocalVariable(name: "moving", scope: !2545, file: !30, line: 1382, type: !16)
!2554 = !DILocalVariable(name: "faceOpp", scope: !2545, file: !30, line: 1383, type: !16)
!2555 = !DILocalVariable(name: "first", scope: !2545, file: !30, line: 1384, type: !16)
!2556 = !DILocalVariable(name: "yawMode", scope: !2545, file: !30, line: 1385, type: !16)
!2557 = !DILocalVariable(name: "lean", scope: !2545, file: !30, line: 1386, type: !19)
!2558 = !DILocalVariable(name: "speed", scope: !2545, file: !30, line: 1387, type: !19)
!2559 = !DILocalVariable(name: "yawAccel", scope: !2545, file: !30, line: 1388, type: !19)
!2560 = !DILocalVariable(name: "pitchAccel", scope: !2545, file: !30, line: 1389, type: !19)
!2561 = !DILocalVariable(name: "yawMax", scope: !2545, file: !30, line: 1390, type: !19)
!2562 = !DILocalVariable(name: "pitchMax", scope: !2545, file: !30, line: 1391, type: !19)
!2563 = !DILocalVariable(name: "modelTurn", scope: !2545, file: !30, line: 1392, type: !19)
!2564 = !DILocalVariable(name: "near", scope: !2545, file: !30, line: 1393, type: !19)
!2565 = !DILocalVariable(name: "pose", scope: !2545, file: !30, line: 1394, type: !1646)
!2566 = !DILocalVariable(name: "__r2l120", scope: !2567, file: !30, line: 1453, type: !16)
!2567 = distinct !DILexicalBlock(scope: !2568, file: !30, line: 1453, column: 22)
!2568 = distinct !DILexicalBlock(scope: !2569, file: !30, line: 1451, column: 41)
!2569 = distinct !DILexicalBlock(scope: !2570, file: !30, line: 1451, column: 21)
!2570 = distinct !DILexicalBlock(scope: !2571, file: !30, line: 1439, column: 37)
!2571 = distinct !DILexicalBlock(scope: !2572, file: !30, line: 1434, column: 21)
!2572 = distinct !DILexicalBlock(scope: !2545, file: !30, line: 1434, column: 9)
!2573 = !DILocalVariable(name: "__r2l121", scope: !2567, file: !30, line: 1453, type: !33)
!2574 = !DILocalVariable(name: "__r2l122", scope: !2575, file: !30, line: 1488, type: !20)
!2575 = distinct !DILexicalBlock(scope: !2576, file: !30, line: 1488, column: 21)
!2576 = distinct !DILexicalBlock(scope: !2577, file: !30, line: 1476, column: 21)
!2577 = distinct !DILexicalBlock(scope: !2571, file: !30, line: 1476, column: 13)
!2578 = !DILocalVariable(name: "__r2l123", scope: !2575, file: !30, line: 1488, type: !20)
!2579 = !DILocalVariable(name: "__r2l124", scope: !2580, file: !30, line: 1508, type: !19)
!2580 = distinct !DILexicalBlock(scope: !2571, file: !30, line: 1508, column: 10)
!2581 = !DILocalVariable(name: "__r2l125", scope: !2580, file: !30, line: 1508, type: !33)
!2582 = !DILocalVariable(name: "stop", scope: !2583, file: !30, line: 1518, type: !16)
!2583 = distinct !DILexicalBlock(scope: !2584, file: !30, line: 1517, column: 24)
!2584 = distinct !DILexicalBlock(scope: !2585, file: !30, line: 1513, column: 37)
!2585 = distinct !DILexicalBlock(scope: !2586, file: !30, line: 1512, column: 21)
!2586 = distinct !DILexicalBlock(scope: !2545, file: !30, line: 1512, column: 9)
!2587 = !DILocalVariable(name: "__r2l126", scope: !2588, file: !30, line: 1535, type: !16)
!2588 = distinct !DILexicalBlock(scope: !2589, file: !30, line: 1535, column: 22)
!2589 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1535, column: 21)
!2590 = !DILocalVariable(name: "__r2l127", scope: !2588, file: !30, line: 1535, type: !33)
!2591 = !DILocalVariable(name: "__r2l128", scope: !2592, file: !30, line: 1546, type: !16)
!2592 = distinct !DILexicalBlock(scope: !2593, file: !30, line: 1546, column: 22)
!2593 = distinct !DILexicalBlock(scope: !2594, file: !30, line: 1545, column: 54)
!2594 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1545, column: 21)
!2595 = !DILocalVariable(name: "__r2l129", scope: !2592, file: !30, line: 1546, type: !33)
!2596 = !DILocalVariable(name: "__r2l130", scope: !2597, file: !30, line: 1570, type: !16)
!2597 = distinct !DILexicalBlock(scope: !2598, file: !30, line: 1570, column: 22)
!2598 = distinct !DILexicalBlock(scope: !2599, file: !30, line: 1569, column: 54)
!2599 = distinct !DILexicalBlock(scope: !2584, file: !30, line: 1569, column: 21)
!2600 = !DILocalVariable(name: "__r2l131", scope: !2597, file: !30, line: 1570, type: !33)
!2601 = !DILocalVariable(name: "__r2l132", scope: !2602, file: !30, line: 1583, type: !16)
!2602 = distinct !DILexicalBlock(scope: !2585, file: !30, line: 1583, column: 10)
!2603 = !DILocalVariable(name: "__r2l133", scope: !2602, file: !30, line: 1583, type: !33)
!2604 = !DILocation(line: 0, scope: !2545)
!2605 = !DILocation(line: 1378, column: 45, scope: !2545)
!2606 = !DILocation(line: 1378, column: 40, scope: !2545, atomGroup: 1, atomRank: 3)
!2607 = !DILocation(line: 1378, column: 39, scope: !2545, atomGroup: 1, atomRank: 2)
!2608 = !DILocation(line: 1396, column: 15, scope: !2609, atomGroup: 2, atomRank: 1)
!2609 = distinct !DILexicalBlock(scope: !2545, file: !30, line: 1396, column: 9)
!2610 = !DILocation(line: 1398, column: 16, scope: !2611, atomGroup: 4, atomRank: 2)
!2611 = distinct !DILexicalBlock(scope: !2609, file: !30, line: 1396, column: 21)
!2612 = !DILocation(line: 1399, column: 13, scope: !2613)
!2613 = distinct !DILexicalBlock(scope: !2611, file: !30, line: 1399, column: 13)
!2614 = !DILocation(line: 1399, column: 13, scope: !2613, atomGroup: 5, atomRank: 2)
!2615 = !DILocation(line: 1399, column: 13, scope: !2613, atomGroup: 5, atomRank: 1)
!2616 = !DILocation(line: 1401, column: 18, scope: !2617)
!2617 = distinct !DILexicalBlock(scope: !2613, file: !30, line: 1399, column: 38)
!2618 = !DILocation(line: 1401, column: 24, scope: !2617)
!2619 = !DILocation(line: 1401, column: 24, scope: !2617, atomGroup: 7, atomRank: 2)
!2620 = !DILocation(line: 1401, column: 24, scope: !2617, atomGroup: 7, atomRank: 1)
!2621 = !DILocation(line: 1402, column: 9, scope: !2617)
!2622 = !DILocation(line: 1403, column: 13, scope: !2623, atomGroup: 8, atomRank: 1)
!2623 = distinct !DILexicalBlock(scope: !2613, file: !30, line: 1402, column: 16)
!2624 = !DILocation(line: 1409, column: 26, scope: !2625)
!2625 = distinct !DILexicalBlock(scope: !2623, file: !30, line: 1403, column: 27)
!2626 = !DILocation(line: 1409, column: 32, scope: !2625)
!2627 = !DILocation(line: 1409, column: 32, scope: !2625, atomGroup: 10, atomRank: 2)
!2628 = !DILocation(line: 1409, column: 32, scope: !2625, atomGroup: 10, atomRank: 1)
!2629 = !DILocation(line: 1429, column: 19, scope: !2630, atomGroup: 20, atomRank: 1)
!2630 = distinct !DILexicalBlock(scope: !2611, file: !30, line: 1429, column: 13)
!2631 = !DILocation(line: 1421, column: 21, scope: !2625, atomGroup: 16, atomRank: 1)
!2632 = !DILocation(line: 1428, column: 9, scope: !2611)
!2633 = !DILocation(line: 1429, column: 19, scope: !2630, atomGroup: 109, atomRank: 1)
!2634 = !DILocation(line: 1430, column: 13, scope: !2635)
!2635 = distinct !DILexicalBlock(scope: !2630, file: !30, line: 1429, column: 25)
!2636 = !DILocation(line: 1431, column: 9, scope: !2635)
!2637 = !DILocation(line: 1409, column: 32, scope: !2625, atomGroup: 113, atomRank: 2)
!2638 = !DILocation(line: 1409, column: 32, scope: !2625, atomGroup: 113, atomRank: 1)
!2639 = !DILocation(line: 1432, column: 9, scope: !2611)
!2640 = !DILocation(line: 1434, column: 15, scope: !2572, atomGroup: 21, atomRank: 1)
!2641 = !DILocation(line: 1439, column: 17, scope: !2571, atomGroup: 26, atomRank: 2)
!2642 = !DILocation(line: 1439, column: 9, scope: !2571, atomGroup: 26, atomRank: 1)
!2643 = !DILocation(line: 1442, column: 17, scope: !2570)
!2644 = !DILocation(line: 1443, column: 24, scope: !2570, atomGroup: 27, atomRank: 2)
!2645 = !DILocation(line: 1445, column: 37, scope: !2646)
!2646 = distinct !DILexicalBlock(scope: !2570, file: !30, line: 1445, column: 21)
!2647 = !DILocation(line: 1445, column: 35, scope: !2646, atomGroup: 29, atomRank: 2)
!2648 = !DILocation(line: 1445, column: 35, scope: !2646, atomGroup: 29, atomRank: 1)
!2649 = !DILocation(line: 1446, column: 21, scope: !2650)
!2650 = distinct !DILexicalBlock(scope: !2646, file: !30, line: 1445, column: 63)
!2651 = !DILocation(line: 1447, column: 17, scope: !2650)
!2652 = !DILocation(line: 1450, column: 17, scope: !2570)
!2653 = !DILocation(line: 1451, column: 21, scope: !2569)
!2654 = !DILocation(line: 1451, column: 21, scope: !2569, atomGroup: 31, atomRank: 2)
!2655 = !DILocation(line: 1451, column: 21, scope: !2569, atomGroup: 31, atomRank: 1)
!2656 = !DILocation(line: 1453, column: 48, scope: !2567, atomGroup: 33, atomRank: 2)
!2657 = !DILocation(line: 0, scope: !2567)
!2658 = !DILocation(line: 1453, column: 107, scope: !2567)
!2659 = !DILocation(line: 1454, column: 21, scope: !2568)
!2660 = !DILocation(line: 1455, column: 21, scope: !2568)
!2661 = !DILocation(line: 1456, column: 25, scope: !2662)
!2662 = distinct !DILexicalBlock(scope: !2568, file: !30, line: 1456, column: 25)
!2663 = !DILocation(line: 1456, column: 47, scope: !2662, atomGroup: 35, atomRank: 2)
!2664 = !DILocation(line: 1456, column: 47, scope: !2662, atomGroup: 35, atomRank: 1)
!2665 = !DILocation(line: 1457, column: 25, scope: !2666)
!2666 = distinct !DILexicalBlock(scope: !2662, file: !30, line: 1456, column: 64)
!2667 = !DILocation(line: 1458, column: 21, scope: !2666)
!2668 = !DILocation(line: 1460, column: 17, scope: !2570)
!2669 = !DILocation(line: 1463, column: 17, scope: !2570)
!2670 = !DILocation(line: 1464, column: 17, scope: !2570, atomGroup: 38, atomRank: 1)
!2671 = !DILocation(line: 1467, column: 21, scope: !2672)
!2672 = distinct !DILexicalBlock(scope: !2570, file: !30, line: 1467, column: 21)
!2673 = !DILocation(line: 1467, column: 21, scope: !2672, atomGroup: 39, atomRank: 2)
!2674 = !DILocation(line: 1467, column: 21, scope: !2672, atomGroup: 39, atomRank: 1)
!2675 = !DILocation(line: 1468, column: 21, scope: !2676)
!2676 = distinct !DILexicalBlock(scope: !2672, file: !30, line: 1467, column: 46)
!2677 = !DILocation(line: 1469, column: 21, scope: !2676)
!2678 = !DILocation(line: 1469, column: 42, scope: !2676)
!2679 = !DILocation(line: 1469, column: 48, scope: !2676, atomGroup: 40, atomRank: 1)
!2680 = !DILocation(line: 1470, column: 17, scope: !2676)
!2681 = !DILocation(line: 1473, column: 40, scope: !2570)
!2682 = !DILocation(line: 1473, column: 38, scope: !2570, atomGroup: 43, atomRank: 2)
!2683 = !DILocation(line: 1474, column: 17, scope: !2570, atomGroup: 44, atomRank: 1)
!2684 = !DILocation(line: 0, scope: !2571)
!2685 = !DILocation(line: 1477, column: 21, scope: !2576, atomGroup: 46, atomRank: 2)
!2686 = !DILocation(line: 1478, column: 24, scope: !2576, atomGroup: 47, atomRank: 2)
!2687 = !DILocation(line: 1479, column: 26, scope: !2576, atomGroup: 48, atomRank: 2)
!2688 = !DILocation(line: 1480, column: 22, scope: !2576, atomGroup: 49, atomRank: 2)
!2689 = !DILocation(line: 1481, column: 24, scope: !2576, atomGroup: 50, atomRank: 2)
!2690 = !DILocation(line: 1483, column: 17, scope: !2691)
!2691 = distinct !DILexicalBlock(scope: !2576, file: !30, line: 1483, column: 17)
!2692 = !DILocation(line: 0, scope: !2575)
!2693 = !DILocation(line: 1488, column: 87, scope: !2575)
!2694 = !DILocation(line: 1488, column: 108, scope: !2575, atomGroup: 58, atomRank: 2)
!2695 = !DILocation(line: 1488, column: 126, scope: !2575, atomGroup: 56, atomRank: 2)
!2696 = !DILocation(line: 1489, column: 78, scope: !2576)
!2697 = !DILocation(line: 1489, column: 95, scope: !2576)
!2698 = !DILocation(line: 1489, column: 13, scope: !2576)
!2699 = !DILocation(line: 1490, column: 13, scope: !2576)
!2700 = !DILocation(line: 1491, column: 13, scope: !2576)
!2701 = !DILocation(line: 1492, column: 13, scope: !2576)
!2702 = !DILocation(line: 1493, column: 13, scope: !2576)
!2703 = !DILocation(line: 1494, column: 13, scope: !2576)
!2704 = !DILocation(line: 1495, column: 13, scope: !2576)
!2705 = !DILocation(line: 1496, column: 13, scope: !2576)
!2706 = !DILocation(line: 1497, column: 13, scope: !2576)
!2707 = !DILocation(line: 1498, column: 13, scope: !2576)
!2708 = !DILocation(line: 1499, column: 9, scope: !2576)
!2709 = !DILocation(line: 1501, column: 17, scope: !2710)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !30, line: 1501, column: 17)
!2711 = distinct !DILexicalBlock(scope: !2577, file: !30, line: 1499, column: 16)
!2712 = !DILocation(line: 1501, column: 17, scope: !2710, atomGroup: 60, atomRank: 2)
!2713 = !DILocation(line: 1501, column: 17, scope: !2710, atomGroup: 60, atomRank: 1)
!2714 = !DILocation(line: 1502, column: 17, scope: !2715)
!2715 = distinct !DILexicalBlock(scope: !2710, file: !30, line: 1501, column: 51)
!2716 = !DILocation(line: 1502, column: 38, scope: !2715)
!2717 = !DILocation(line: 1502, column: 44, scope: !2715, atomGroup: 61, atomRank: 1)
!2718 = !DILocation(line: 1503, column: 13, scope: !2715)
!2719 = !DILocation(line: 1504, column: 13, scope: !2711)
!2720 = !DILocation(line: 1505, column: 13, scope: !2711)
!2721 = !DILocation(line: 1507, column: 9, scope: !2571)
!2722 = !DILocation(line: 1508, column: 36, scope: !2580)
!2723 = !DILocation(line: 1508, column: 57, scope: !2580)
!2724 = !DILocation(line: 1508, column: 63, scope: !2580, atomGroup: 62, atomRank: 2)
!2725 = !DILocation(line: 0, scope: !2580)
!2726 = !DILocation(line: 1508, column: 102, scope: !2580)
!2727 = !DILocation(line: 1509, column: 9, scope: !2571)
!2728 = !DILocation(line: 1510, column: 9, scope: !2571)
!2729 = !DILocation(line: 1512, column: 15, scope: !2586, atomGroup: 64, atomRank: 1)
!2730 = !DILocation(line: 1513, column: 17, scope: !2585, atomGroup: 65, atomRank: 2)
!2731 = !DILocation(line: 1513, column: 9, scope: !2585, atomGroup: 65, atomRank: 1)
!2732 = !DILocation(line: 0, scope: !2583)
!2733 = !DILocation(line: 1520, column: 21, scope: !2734)
!2734 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1520, column: 21)
!2735 = !DILocation(line: 1520, column: 21, scope: !2734, atomGroup: 68, atomRank: 2)
!2736 = !DILocation(line: 1520, column: 21, scope: !2734, atomGroup: 68, atomRank: 1)
!2737 = !DILocation(line: 1521, column: 25, scope: !2738)
!2738 = distinct !DILexicalBlock(scope: !2739, file: !30, line: 1521, column: 25)
!2739 = distinct !DILexicalBlock(scope: !2734, file: !30, line: 1520, column: 55)
!2740 = !DILocation(line: 1521, column: 51, scope: !2738, atomGroup: 69, atomRank: 2)
!2741 = !DILocation(line: 1521, column: 51, scope: !2738, atomGroup: 69, atomRank: 1)
!2742 = !DILocation(line: 1525, column: 34, scope: !2743)
!2743 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1525, column: 21)
!2744 = !DILocation(line: 1525, column: 55, scope: !2743)
!2745 = !DILocation(line: 1525, column: 21, scope: !2743)
!2746 = !DILocation(line: 1525, column: 62, scope: !2743, atomGroup: 71, atomRank: 2)
!2747 = !DILocation(line: 1525, column: 62, scope: !2743, atomGroup: 71, atomRank: 1)
!2748 = !DILocation(line: 1526, column: 25, scope: !2749)
!2749 = distinct !DILexicalBlock(scope: !2750, file: !30, line: 1526, column: 25)
!2750 = distinct !DILexicalBlock(scope: !2743, file: !30, line: 1525, column: 79)
!2751 = !DILocation(line: 1526, column: 25, scope: !2749, atomGroup: 72, atomRank: 2)
!2752 = !DILocation(line: 1526, column: 41, scope: !2749, atomGroup: 73, atomRank: 2)
!2753 = !DILocation(line: 1526, column: 41, scope: !2749, atomGroup: 73, atomRank: 1)
!2754 = !DILocation(line: 0, scope: !2743)
!2755 = !DILocation(line: 1532, column: 22, scope: !2756)
!2756 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1532, column: 21)
!2757 = !DILocation(line: 1532, column: 22, scope: !2756, atomGroup: 76, atomRank: 2)
!2758 = !DILocation(line: 1535, column: 48, scope: !2588, atomGroup: 78, atomRank: 2)
!2759 = !DILocation(line: 0, scope: !2588)
!2760 = !DILocation(line: 1535, column: 111, scope: !2588)
!2761 = !DILocation(line: 1535, column: 21, scope: !2589, atomGroup: 80, atomRank: 2)
!2762 = !DILocation(line: 1538, column: 21, scope: !2763)
!2763 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1538, column: 21)
!2764 = !DILocation(line: 1538, column: 21, scope: !2763, atomGroup: 82, atomRank: 2)
!2765 = !DILocation(line: 1538, column: 21, scope: !2763, atomGroup: 82, atomRank: 1)
!2766 = !DILocation(line: 1539, column: 21, scope: !2767)
!2767 = distinct !DILexicalBlock(scope: !2763, file: !30, line: 1538, column: 56)
!2768 = !DILocation(line: 1540, column: 17, scope: !2767)
!2769 = !DILocation(line: 1541, column: 21, scope: !2770)
!2770 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1541, column: 21)
!2771 = !DILocation(line: 1541, column: 21, scope: !2770, atomGroup: 83, atomRank: 2)
!2772 = !DILocation(line: 1541, column: 21, scope: !2770, atomGroup: 83, atomRank: 1)
!2773 = !DILocation(line: 1542, column: 21, scope: !2774)
!2774 = distinct !DILexicalBlock(scope: !2770, file: !30, line: 1541, column: 56)
!2775 = !DILocation(line: 1543, column: 34, scope: !2774)
!2776 = !DILocation(line: 1543, column: 34, scope: !2774, atomGroup: 84, atomRank: 2)
!2777 = !DILocation(line: 1543, column: 34, scope: !2774, atomGroup: 84, atomRank: 1)
!2778 = !DILocation(line: 1544, column: 17, scope: !2774)
!2779 = !DILocation(line: 1545, column: 21, scope: !2594)
!2780 = !DILocation(line: 1545, column: 21, scope: !2594, atomGroup: 85, atomRank: 2)
!2781 = !DILocation(line: 1545, column: 21, scope: !2594, atomGroup: 85, atomRank: 1)
!2782 = !DILocation(line: 1546, column: 48, scope: !2592, atomGroup: 86, atomRank: 2)
!2783 = !DILocation(line: 0, scope: !2592)
!2784 = !DILocation(line: 1546, column: 102, scope: !2592)
!2785 = !DILocation(line: 1547, column: 17, scope: !2593)
!2786 = !DILocation(line: 1548, column: 21, scope: !2787, atomGroup: 88, atomRank: 2)
!2787 = distinct !DILexicalBlock(scope: !2583, file: !30, line: 1548, column: 21)
!2788 = !DILocation(line: 1548, column: 21, scope: !2787, atomGroup: 88, atomRank: 1)
!2789 = !DILocation(line: 1549, column: 21, scope: !2790)
!2790 = distinct !DILexicalBlock(scope: !2787, file: !30, line: 1548, column: 27)
!2791 = !DILocation(line: 1550, column: 28, scope: !2790, atomGroup: 89, atomRank: 3)
!2792 = !DILocation(line: 1550, column: 28, scope: !2790, atomGroup: 89, atomRank: 2)
!2793 = !DILocation(line: 1551, column: 27, scope: !2790)
!2794 = !DILocation(line: 1551, column: 33, scope: !2790)
!2795 = !DILocation(line: 1551, column: 33, scope: !2790, atomGroup: 90, atomRank: 2)
!2796 = !DILocation(line: 1551, column: 33, scope: !2790, atomGroup: 90, atomRank: 1)
!2797 = !DILocation(line: 1552, column: 17, scope: !2790)
!2798 = !DILocation(line: 1556, column: 21, scope: !2799)
!2799 = distinct !DILexicalBlock(scope: !2584, file: !30, line: 1556, column: 21)
!2800 = !DILocation(line: 1556, column: 21, scope: !2799, atomGroup: 92, atomRank: 2)
!2801 = !DILocation(line: 1556, column: 21, scope: !2799, atomGroup: 92, atomRank: 1)
!2802 = !DILocation(line: 1557, column: 21, scope: !2803)
!2803 = distinct !DILexicalBlock(scope: !2799, file: !30, line: 1556, column: 55)
!2804 = !DILocation(line: 1557, column: 42, scope: !2803)
!2805 = !DILocation(line: 1557, column: 48, scope: !2803, atomGroup: 93, atomRank: 1)
!2806 = !DILocation(line: 1558, column: 17, scope: !2803)
!2807 = !DILocation(line: 1561, column: 21, scope: !2808)
!2808 = distinct !DILexicalBlock(scope: !2584, file: !30, line: 1561, column: 21)
!2809 = !DILocation(line: 1561, column: 21, scope: !2808, atomGroup: 95, atomRank: 2)
!2810 = !DILocation(line: 1561, column: 21, scope: !2808, atomGroup: 95, atomRank: 1)
!2811 = !DILocation(line: 1562, column: 34, scope: !2812)
!2812 = distinct !DILexicalBlock(scope: !2808, file: !30, line: 1561, column: 56)
!2813 = !DILocation(line: 1562, column: 34, scope: !2812, atomGroup: 96, atomRank: 2)
!2814 = !DILocation(line: 1562, column: 34, scope: !2812, atomGroup: 96, atomRank: 1)
!2815 = !DILocation(line: 1563, column: 17, scope: !2812)
!2816 = !DILocation(line: 1564, column: 37, scope: !2817)
!2817 = distinct !DILexicalBlock(scope: !2584, file: !30, line: 1564, column: 21)
!2818 = !DILocation(line: 1564, column: 35, scope: !2817, atomGroup: 97, atomRank: 2)
!2819 = !DILocation(line: 1564, column: 35, scope: !2817, atomGroup: 97, atomRank: 1)
!2820 = !DILocation(line: 1565, column: 25, scope: !2821)
!2821 = distinct !DILexicalBlock(scope: !2822, file: !30, line: 1565, column: 25)
!2822 = distinct !DILexicalBlock(scope: !2817, file: !30, line: 1564, column: 63)
!2823 = !DILocation(line: 1565, column: 38, scope: !2821)
!2824 = !DILocation(line: 1565, column: 38, scope: !2821, atomGroup: 98, atomRank: 2)
!2825 = !DILocation(line: 1565, column: 38, scope: !2821, atomGroup: 98, atomRank: 1)
!2826 = !DILocation(line: 1566, column: 25, scope: !2827)
!2827 = distinct !DILexicalBlock(scope: !2821, file: !30, line: 1565, column: 43)
!2828 = !DILocation(line: 1567, column: 21, scope: !2827)
!2829 = !DILocation(line: 1569, column: 21, scope: !2599)
!2830 = !DILocation(line: 1569, column: 21, scope: !2599, atomGroup: 99, atomRank: 2)
!2831 = !DILocation(line: 1569, column: 21, scope: !2599, atomGroup: 99, atomRank: 1)
!2832 = !DILocation(line: 1570, column: 48, scope: !2597, atomGroup: 100, atomRank: 2)
!2833 = !DILocation(line: 0, scope: !2597)
!2834 = !DILocation(line: 1570, column: 102, scope: !2597)
!2835 = !DILocation(line: 1571, column: 17, scope: !2598)
!2836 = !DILocation(line: 1574, column: 9, scope: !2585)
!2837 = !DILocation(line: 1575, column: 17, scope: !2585, atomGroup: 103, atomRank: 2)
!2838 = !DILocation(line: 1575, column: 9, scope: !2585, atomGroup: 103, atomRank: 1)
!2839 = !DILocation(line: 1581, column: 17, scope: !2840, atomGroup: 105, atomRank: 1)
!2840 = distinct !DILexicalBlock(scope: !2585, file: !30, line: 1575, column: 37)
!2841 = !DILocation(line: 0, scope: !2840)
!2842 = !DILocation(line: 1583, column: 36, scope: !2602, atomGroup: 106, atomRank: 2)
!2843 = !DILocation(line: 0, scope: !2602)
!2844 = !DILocation(line: 1583, column: 90, scope: !2602)
!2845 = !DILocation(line: 1584, column: 5, scope: !2585)
!2846 = !DILocation(line: 1585, column: 1, scope: !2545, atomGroup: 108, atomRank: 1)
!2847 = !DISubprogram(name: "BtlAct_IsAttackId", scope: !30, file: !30, line: 75, type: !2848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2848 = !DISubroutineType(types: !2849)
!2849 = !{!16, !16}
!2850 = !DISubprogram(name: "BtlMoveParam_GetTurnAccel", scope: !30, file: !30, line: 1373, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2851 = !DISubprogram(name: "BtlMoveParam_GetTurnMax", scope: !30, file: !30, line: 1374, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2852 = !DISubprogram(name: "BtlOpp_GetGapXZ", scope: !30, file: !30, line: 115, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2853 = !DISubprogram(name: "BtlMove_SteerAtOpponent", scope: !30, file: !30, line: 102, type: !2854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2854 = !DISubroutineType(types: !2855)
!2855 = !{null, !33, !19, !19, !19, !19, !19, !19}
!2856 = !DISubprogram(name: "BtlOpp_GetSeenAction", scope: !30, file: !30, line: 117, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2857 = !DISubprogram(name: "Vec3_Length", scope: !30, file: !30, line: 37, type: !2858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2858 = !DISubroutineType(types: !2859)
!2859 = !{!19, !273}
