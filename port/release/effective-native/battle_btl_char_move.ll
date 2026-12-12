; ModuleID = '/src/src/battle/btl_char_move.c'
source_filename = "/src/src/battle/btl_char_move.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.BtlMoveBlastRec = type { [12 x i8], i32, [16 x i8], %struct.Vec4, %struct.Vec4, [20 x i8], i32, [8 x i8], i32, i32, i32, [292 x i8] }
%struct.BtlMoveSeg = type { %struct.Vec4, %struct.Vec4 }

@port_big_valid = internal unnamed_addr global i32 0, align 4, !dbg !0
@port_big_owner = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !27

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BigDeflectReset() local_unnamed_addr #0 !dbg !42 {
  store i32 0, ptr @port_big_valid, align 4, !dbg !45
  ret void, !dbg !46
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_BigDeflectClear(i32 noundef %0) local_unnamed_addr #1 !dbg !47 {
    #dbg_value(i32 %0, !51, !DIExpression(), !52)
  %2 = icmp ult i32 %0, 16, !dbg !53
  br i1 %2, label %3, label %8, !dbg !53

3:                                                ; preds = %1
  %4 = shl nuw nsw i32 1, %0, !dbg !55
  %5 = xor i32 %4, -1, !dbg !56
  %6 = load i32, ptr @port_big_valid, align 4, !dbg !57
  %7 = and i32 %6, %5, !dbg !58
  store i32 %7, ptr @port_big_valid, align 4, !dbg !59
  br label %8, !dbg !60

8:                                                ; preds = %3, %1
  ret void, !dbg !61
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_BigDeflectMatch(i32 noundef %0, i32 noundef %1) local_unnamed_addr #2 !dbg !62 {
    #dbg_value(i32 %0, !66, !DIExpression(), !68)
    #dbg_value(i32 %1, !67, !DIExpression(), !68)
  %3 = icmp ugt i32 %0, 15, !dbg !69
  br i1 %3, label %15, label %4, !dbg !69

4:                                                ; preds = %2
  %5 = load i32, ptr @port_big_valid, align 4, !dbg !71
  %6 = shl nuw nsw i32 1, %0, !dbg !72
  %7 = and i32 %5, %6, !dbg !73
  %8 = icmp eq i32 %7, 0, !dbg !74
  br i1 %8, label %15, label %9, !dbg !75

9:                                                ; preds = %4
  %10 = zext nneg i32 %0 to i64, !dbg !76
  %11 = getelementptr inbounds nuw i32, ptr @port_big_owner, i64 %10, !dbg !76
  %12 = load i32, ptr %11, align 4, !dbg !76
  %13 = icmp eq i32 %12, %1, !dbg !77
  %14 = zext i1 %13 to i32, !dbg !78
  br label %15, !dbg !79

15:                                               ; preds = %2, %4, %9
  %16 = phi i32 [ %14, %9 ], [ 0, %4 ], [ 0, %2 ], !dbg !68
  ret i32 %16, !dbg !80
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_UpdateAnimVoice(ptr noundef %0) local_unnamed_addr #3 !dbg !81 {
    #dbg_value(ptr %0, !158, !DIExpression(), !160)
    #dbg_value(i32 -1, !159, !DIExpression(), !160)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 303) #9, !dbg !161
  %3 = icmp eq i32 %2, 0, !dbg !163
  br i1 %3, label %8, label %4, !dbg !164

4:                                                ; preds = %1
  %5 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 32768) #9, !dbg !165
  %6 = icmp eq i32 %5, 0, !dbg !168
  %7 = select i1 %6, i32 -1, i32 14, !dbg !169
  br label %8, !dbg !169

8:                                                ; preds = %4, %1
  %9 = phi i32 [ -1, %1 ], [ %7, %4 ], !dbg !160
    #dbg_value(i32 %9, !159, !DIExpression(), !160)
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 304) #9, !dbg !170
  %11 = icmp eq i32 %10, 0, !dbg !172
  br i1 %11, label %25, label %12, !dbg !173

12:                                               ; preds = %8
  %13 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 32768) #9, !dbg !174
  %14 = icmp eq i32 %13, 0, !dbg !177
  %15 = select i1 %14, i32 %9, i32 52, !dbg !178
    #dbg_value(i32 %15, !159, !DIExpression(), !160)
  %16 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 549755813888) #9, !dbg !179
  %17 = icmp eq i32 %16, 0, !dbg !181
  %18 = select i1 %17, i32 %15, i32 53, !dbg !182
    #dbg_value(i32 %18, !159, !DIExpression(), !160)
  %19 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 131072) #9, !dbg !183
  %20 = icmp eq i32 %19, 0, !dbg !185
  %21 = select i1 %20, i32 %18, i32 54, !dbg !186
    #dbg_value(i32 %21, !159, !DIExpression(), !160)
  %22 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 262144) #9, !dbg !187
  %23 = icmp eq i32 %22, 0, !dbg !189
  br i1 %23, label %25, label %24, !dbg !190

24:                                               ; preds = %12
  tail call void @BtlCharSnd_PlayStream(ptr noundef %0, i32 noundef 36149) #9, !dbg !191
  br label %25, !dbg !193

25:                                               ; preds = %12, %24, %8
  %26 = phi i32 [ %21, %24 ], [ %21, %12 ], [ %9, %8 ], !dbg !160
    #dbg_value(i32 %26, !159, !DIExpression(), !160)
  %27 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 305) #9, !dbg !194
  %28 = icmp eq i32 %27, 0, !dbg !196
  br i1 %28, label %36, label %29, !dbg !197

29:                                               ; preds = %25
  %30 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 549755846656) #9, !dbg !198
  %31 = icmp eq i32 %30, 0, !dbg !201
  %32 = select i1 %31, i32 %26, i32 55, !dbg !202
    #dbg_value(i32 %32, !159, !DIExpression(), !160)
  %33 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 262144) #9, !dbg !203
  %34 = icmp eq i32 %33, 0, !dbg !205
  br i1 %34, label %36, label %35, !dbg !206

35:                                               ; preds = %29
  tail call void @BtlCharSnd_PlayStream(ptr noundef %0, i32 noundef 36151) #9, !dbg !207
  br label %36, !dbg !209

36:                                               ; preds = %29, %35, %25
  %37 = phi i32 [ %32, %35 ], [ %32, %29 ], [ %26, %25 ], !dbg !160
    #dbg_value(i32 %37, !159, !DIExpression(), !160)
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 306) #9, !dbg !210
  %39 = icmp eq i32 %38, 0, !dbg !212
  br i1 %39, label %44, label %40, !dbg !213

40:                                               ; preds = %36
  %41 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 65536) #9, !dbg !214
  %42 = icmp eq i32 %41, 0, !dbg !217
  br i1 %42, label %44, label %43, !dbg !218

43:                                               ; preds = %40
  tail call void @BtlCharSnd_PlayStream(ptr noundef %0, i32 noundef 36162) #9, !dbg !219
  br label %44, !dbg !221

44:                                               ; preds = %40, %43, %36
  %45 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 307) #9, !dbg !222
  %46 = icmp eq i32 %45, 0, !dbg !224
  br i1 %46, label %51, label %47, !dbg !225

47:                                               ; preds = %44
  %48 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 65536) #9, !dbg !226
  %49 = icmp eq i32 %48, 0, !dbg !229
  br i1 %49, label %51, label %50, !dbg !230

50:                                               ; preds = %47
  tail call void @BtlCharSnd_PlayStream(ptr noundef %0, i32 noundef 36161) #9, !dbg !231
  br label %51, !dbg !233

51:                                               ; preds = %47, %50, %44
  %52 = icmp sgt i32 %37, -1, !dbg !234
  br i1 %52, label %53, label %54, !dbg !236

53:                                               ; preds = %51
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef %37) #9, !dbg !237
  br label %54, !dbg !239

54:                                               ; preds = %53, %51
  ret void, !dbg !240
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !249 dso_local void @BtlCharSnd_PlayStream(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_ResetAnimStep(ptr noundef %0) local_unnamed_addr #3 !dbg !253 {
    #dbg_value(ptr %0, !255, !DIExpression(), !256)
  tail call void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef 0.000000e+00) #9, !dbg !257
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef 2.000000e+00) #9, !dbg !258
  ret void, !dbg !259
}

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local void @BtlAnim_SetUnkC8C(ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !263 dso_local void @BtlAnim_SetStep(ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_UpdateAction(ptr noundef %0) local_unnamed_addr #3 !dbg !264 {
    #dbg_value(ptr %0, !266, !DIExpression(), !267)
    #dbg_value(ptr %0, !255, !DIExpression(), !268)
  tail call void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef 0.000000e+00) #9, !dbg !270
  tail call void @BtlAnim_SetStep(ptr noundef %0, float noundef 2.000000e+00) #9, !dbg !271
  tail call void @BtlAct_Update(ptr noundef %0) #9, !dbg !272
  tail call void @BtlAnim_ApplyBlend(ptr noundef %0) #9, !dbg !273
  ret void, !dbg !274
}

; Function Attrs: noimplicitfloat
declare !dbg !275 dso_local void @BtlAct_Update(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !276 dso_local void @BtlAnim_ApplyBlend(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_TestContact(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !277 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !322
    #dbg_assign(i1 poison, !284, !DIExpression(), !322, ptr %4, !DIExpression(), !323)
    #dbg_value(ptr %0, !281, !DIExpression(), !323)
    #dbg_value(i32 %1, !282, !DIExpression(), !323)
    #dbg_value(float %2, !283, !DIExpression(), !323)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !324
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #9, !dbg !325
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !326
    #dbg_value(ptr addrspace(271) %6, !285, !DIExpression(), !323)
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !327
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !328
    #dbg_value(ptr addrspace(271) %8, !307, !DIExpression(), !323)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5728, !dbg !329
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !329
    #dbg_value(ptr addrspace(271) %10, !309, !DIExpression(DW_OP_plus_uconst, 98400, DW_OP_stack_value), !323)
    #dbg_value(i32 0, !310, !DIExpression(), !323)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 128, !dbg !330
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !333
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 98416
  %14 = addrspacecast ptr addrspace(271) %13 to ptr
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %16 = icmp eq i32 %1, 0
  %17 = icmp eq i32 %1, 1
  %18 = fcmp oeq float %2, 0xC01921FB40000000
    #dbg_value(i32 0, !311, !DIExpression(), !334)
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #9, !dbg !335
  %20 = icmp eq i32 %19, 0, !dbg !336
  br i1 %20, label %34, label %21, !dbg !337

21:                                               ; preds = %3
    #dbg_value(i32 1, !311, !DIExpression(), !334)
  %22 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !338
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 192, !dbg !339
    #dbg_value(ptr %23, !315, !DIExpression(), !340)
    #dbg_value(ptr %4, !321, !DIExpression(), !340)
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %23) #9, !dbg !341
  %24 = load float, ptr %15, align 4, !dbg !342
    #dbg_value(i32 poison, !311, !DIExpression(), !334)
  %25 = fcmp ogt float %24, 0xBFE69FBE60000000, !dbg !344
  br i1 %25, label %26, label %27, !dbg !345

26:                                               ; preds = %21
  br i1 %17, label %34, label %28, !dbg !346

27:                                               ; preds = %21
  br i1 %16, label %34, label %28, !dbg !349

28:                                               ; preds = %27, %26
  br i1 %18, label %52, label %29, !dbg !352

29:                                               ; preds = %28
  %30 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef %12) #9, !dbg !354
  %31 = fneg float %30, !dbg !355
    #dbg_value(float %31, !314, !DIExpression(), !334)
  %32 = call float @Mathf_Cos(float noundef %2) #9, !dbg !356
  %33 = fcmp olt float %32, %31, !dbg !358
  br i1 %33, label %52, label %34, !dbg !359

34:                                               ; preds = %27, %26, %3, %29
    #dbg_value(i32 1, !310, !DIExpression(), !323)
    #dbg_value(i32 0, !311, !DIExpression(), !334)
  %35 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 31) #9, !dbg !360
  %36 = icmp eq i32 %35, 0, !dbg !362
  br i1 %36, label %51, label %37, !dbg !363

37:                                               ; preds = %34
  %38 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 32) #9, !dbg !364
  %39 = icmp eq i32 %38, 0, !dbg !365
  br i1 %39, label %40, label %51, !dbg !366

40:                                               ; preds = %37
    #dbg_value(i32 1, !311, !DIExpression(), !334)
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %14) #9, !dbg !367
  %41 = load float, ptr %15, align 4, !dbg !342
    #dbg_value(i32 poison, !311, !DIExpression(), !334)
  %42 = fcmp ogt float %41, 0xBFE69FBE60000000, !dbg !369
  br i1 %42, label %44, label %43, !dbg !370

43:                                               ; preds = %40
  br i1 %16, label %51, label %45, !dbg !371

44:                                               ; preds = %40
  br i1 %17, label %51, label %45, !dbg !372

45:                                               ; preds = %44, %43
  br i1 %18, label %52, label %46, !dbg !373

46:                                               ; preds = %45
  %47 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef %12) #9, !dbg !354
  %48 = fneg float %47, !dbg !374
    #dbg_value(float %48, !314, !DIExpression(), !334)
  %49 = call float @Mathf_Cos(float noundef %2) #9, !dbg !356
  %50 = fcmp olt float %49, %48, !dbg !375
  br i1 %50, label %52, label %51, !dbg !376

51:                                               ; preds = %46, %44, %43, %37, %34
    #dbg_value(i32 2, !310, !DIExpression(), !323)
  br label %52, !dbg !377

52:                                               ; preds = %51, %46, %45, %28, %29
  %53 = phi i32 [ 0, %51 ], [ 1, %29 ], [ 1, %28 ], [ 1, %45 ], [ 1, %46 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !378
  ret i32 %53, !dbg !379
}

; Function Attrs: noimplicitfloat
declare !dbg !380 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !384 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !388 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_IsHeadingIntoFloor(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !397 {
    #dbg_value(ptr %0, !401, !DIExpression(), !403)
    #dbg_value(float %1, !402, !DIExpression(), !403)
  %3 = tail call i32 @BtlMove_TestContact(ptr noundef %0, i32 noundef 1, float noundef %1) #11, !dbg !404
  ret i32 %3, !dbg !405
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_IsHeadingIntoWall(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !406 {
    #dbg_value(ptr %0, !408, !DIExpression(), !410)
    #dbg_value(float %1, !409, !DIExpression(), !410)
  %3 = tail call i32 @BtlMove_TestContact(ptr noundef %0, i32 noundef 0, float noundef %1) #11, !dbg !411
  ret i32 %3, !dbg !412
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_CanFireBlast(ptr noundef %0, i32 noundef %1, ptr noundef writeonly captures(address_is_null) %2) local_unnamed_addr #3 !dbg !413 {
    #dbg_value(ptr %0, !417, !DIExpression(), !482)
    #dbg_value(i32 %1, !418, !DIExpression(), !482)
    #dbg_value(ptr %2, !419, !DIExpression(), !482)
    #dbg_value(i32 0, !420, !DIExpression(), !482)
  %4 = tail call ptr @EftHit_GetList() #9, !dbg !483
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !484
    #dbg_value(ptr addrspace(271) %5, !421, !DIExpression(), !482)
    #dbg_value(i32 0, !476, !DIExpression(), !482)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 25600
  %7 = load i32, ptr addrspace(271) %6, align 4
  %8 = icmp sgt i32 %7, 0, !dbg !485
  br i1 %8, label %9, label %47, !dbg !486

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %11 = icmp eq i32 %1, 0
  %12 = zext i1 %11 to i32
  %13 = icmp eq i32 %1, 1
  %14 = zext i1 %13 to i32
  br label %15, !dbg !486

15:                                               ; preds = %9, %43
  %16 = phi i32 [ 0, %9 ], [ %44, %43 ]
  %17 = phi i32 [ 0, %9 ], [ %45, %43 ]
    #dbg_value(i32 %16, !420, !DIExpression(), !482)
    #dbg_value(i32 %17, !476, !DIExpression(), !482)
  %18 = getelementptr inbounds nuw %struct.BtlMoveBlastRec, ptr addrspace(271) %5, i32 %17, !dbg !487
    #dbg_value(ptr addrspace(271) %18, !477, !DIExpression(), !488)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !489
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !489
  %21 = icmp eq i32 %20, 0, !dbg !491
  br i1 %21, label %22, label %43, !dbg !492

22:                                               ; preds = %15
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 104, !dbg !493
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !494
    #dbg_value(ptr addrspace(271) %24, !481, !DIExpression(), !488)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !495
  br i1 %25, label %43, label %26, !dbg !497

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !498
  %28 = load i16, ptr addrspace(271) %27, align 2, !dbg !498
  %29 = sext i16 %28 to i32, !dbg !500
  %30 = load i32, ptr %10, align 4, !dbg !501
  %31 = icmp eq i32 %30, %29, !dbg !502
  br i1 %31, label %32, label %43, !dbg !503

32:                                               ; preds = %26
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 84, !dbg !504
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !504
  %35 = icmp eq i32 %34, 1, !dbg !506
  br i1 %35, label %43, label %36, !dbg !507

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 24, !dbg !508
  %38 = load i16, ptr addrspace(271) %37, align 2, !dbg !509
  switch i16 %38, label %41 [
    i16 0, label %39
    i16 4, label %39
    i16 8, label %39
  ], !dbg !510

39:                                               ; preds = %36, %36, %36
  %40 = add nsw i32 %16, %12, !dbg !511
  br label %43, !dbg !511

41:                                               ; preds = %36
  %42 = add nsw i32 %16, %14, !dbg !514
  br label %43, !dbg !514

43:                                               ; preds = %41, %39, %32, %26, %22, %15
  %44 = phi i32 [ %16, %32 ], [ %16, %15 ], [ %16, %22 ], [ %16, %26 ], [ %40, %39 ], [ %42, %41 ], !dbg !482
    #dbg_value(i32 %44, !420, !DIExpression(), !482)
  %45 = add nuw nsw i32 %17, 1, !dbg !516
    #dbg_value(i32 %45, !476, !DIExpression(), !482)
  %46 = icmp eq i32 %45, %7, !dbg !517
  br i1 %46, label %47, label %15, !dbg !518, !llvm.loop !519

47:                                               ; preds = %43, %3
  %48 = phi i32 [ 0, %3 ], [ %44, %43 ], !dbg !522
  %49 = icmp eq ptr %2, null, !dbg !523
  br i1 %49, label %51, label %50, !dbg !525

50:                                               ; preds = %47
  store i32 %48, ptr %2, align 4, !dbg !526
  br label %51, !dbg !528

51:                                               ; preds = %50, %47
  switch i32 %1, label %58 [
    i32 0, label %52
    i32 1, label %55
  ], !dbg !529

52:                                               ; preds = %51
  %53 = tail call i32 @BtlParam_GetCount80(ptr noundef %0) #9, !dbg !530
  %54 = icmp slt i32 %48, %53, !dbg !533
  br i1 %54, label %59, label %58, !dbg !534

55:                                               ; preds = %51
  %56 = tail call i32 @BtlParam_GetUnk82(ptr noundef %0) #9, !dbg !535
  %57 = icmp slt i32 %48, %56, !dbg !537
  br i1 %57, label %59, label %58, !dbg !538

58:                                               ; preds = %55, %52, %51
  br label %59, !dbg !539

59:                                               ; preds = %55, %52, %58
  %60 = phi i32 [ 0, %58 ], [ 1, %52 ], [ 1, %55 ], !dbg !482
  ret i32 %60, !dbg !540
}

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local ptr @EftHit_GetList() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !545 dso_local i32 @BtlParam_GetCount80(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !548 dso_local i32 @BtlParam_GetUnk82(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_IsBlastIncoming(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4) local_unnamed_addr #3 !dbg !549 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !572
    #dbg_assign(i1 poison, !558, !DIExpression(), !572, ptr %6, !DIExpression(), !573)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !574
    #dbg_assign(i1 poison, !559, !DIExpression(), !574, ptr %7, !DIExpression(), !573)
    #dbg_value(ptr %0, !553, !DIExpression(), !573)
    #dbg_value(i32 %1, !554, !DIExpression(), !573)
    #dbg_value(i32 %2, !555, !DIExpression(), !573)
    #dbg_value(i32 %3, !556, !DIExpression(), !573)
    #dbg_value(float %4, !557, !DIExpression(), !573)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !575
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !576
  %8 = tail call ptr @EftHit_GetList() #9, !dbg !577
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !578
    #dbg_value(ptr addrspace(271) %9, !560, !DIExpression(), !573)
    #dbg_value(i32 0, !561, !DIExpression(), !573)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 25600
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !579
  %12 = icmp sgt i32 %11, 0, !dbg !580
  br i1 %12, label %13, label %64, !dbg !581

13:                                               ; preds = %5
  %14 = icmp eq i32 %3, 0
  %15 = icmp eq i32 %1, 0
  %16 = icmp eq i32 %2, 0
  br label %17, !dbg !581

17:                                               ; preds = %13, %60
  %18 = phi i32 [ 0, %13 ], [ %61, %60 ]
    #dbg_value(i32 %18, !561, !DIExpression(), !573)
  %19 = getelementptr inbounds nuw %struct.BtlMoveBlastRec, ptr addrspace(271) %9, i32 %18, !dbg !582
    #dbg_value(ptr addrspace(271) %19, !562, !DIExpression(), !583)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 84, !dbg !584
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !584
  %22 = icmp eq i32 %21, 1, !dbg !586
  br i1 %22, label %60, label %23, !dbg !587

23:                                               ; preds = %17
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 12, !dbg !588
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !588
  %26 = icmp eq i32 %25, 0, !dbg !590
  br i1 %26, label %27, label %36, !dbg !591

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 104, !dbg !592
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !592
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !595
  br i1 %30, label %60, label %31, !dbg !596

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !597
  %33 = load i16, ptr addrspace(271) %32, align 2, !dbg !598
  switch i16 %33, label %35 [
    i16 0, label %34
    i16 4, label %34
    i16 8, label %34
  ], !dbg !599

34:                                               ; preds = %31, %31, %31
  br i1 %15, label %60, label %45, !dbg !600

35:                                               ; preds = %31
  br i1 %16, label %60, label %45, !dbg !603

36:                                               ; preds = %23
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 100, !dbg !605
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !605
  %39 = icmp eq ptr addrspace(271) %38, null, !dbg !608
  br i1 %39, label %60, label %40, !dbg !609

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 4, !dbg !610
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !611
  %43 = icmp ult i32 %42, 2, !dbg !612
  %44 = or i1 %14, %43, !dbg !612
  br i1 %44, label %60, label %45, !dbg !612

45:                                               ; preds = %40, %34, %35
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 32, !dbg !613
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !614
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 48, !dbg !615
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !616
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %47, ptr noundef %49) #9, !dbg !617
    #dbg_value(ptr addrspace(271) %46, !567, !DIExpression(), !618)
  %50 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !619
    #dbg_value(ptr %50, !570, !DIExpression(), !618)
    #dbg_value(ptr %7, !571, !DIExpression(), !618)
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef %50, ptr noundef %47) #9, !dbg !620
  %51 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %6) #9, !dbg !621
  %52 = fcmp olt float %51, 0.000000e+00, !dbg !623
  br i1 %52, label %60, label %53, !dbg !624

53:                                               ; preds = %45
  %54 = call float @Vec3_Length(ptr noundef nonnull %7) #9, !dbg !625
    #dbg_value(float %54, !565, !DIExpression(), !583)
  %55 = call float @Vec3_Length(ptr noundef nonnull %6) #9, !dbg !626
    #dbg_value(float %55, !566, !DIExpression(), !583)
  %56 = fcmp olt float %55, 0x3F50624DC0000000, !dbg !627
  %57 = fdiv float %54, %55
  %58 = fcmp olt float %4, %57
  %59 = select i1 %56, i1 true, i1 %58, !dbg !629
  br i1 %59, label %60, label %64, !dbg !629

60:                                               ; preds = %36, %17, %45, %53, %34, %27, %35, %40
  %61 = add nuw nsw i32 %18, 1, !dbg !630
    #dbg_value(i32 %61, !561, !DIExpression(), !573)
  %62 = load i32, ptr addrspace(271) %10, align 4, !dbg !579
  %63 = icmp slt i32 %61, %62, !dbg !631
  br i1 %63, label %17, label %64, !dbg !632, !llvm.loop !633

64:                                               ; preds = %60, %53, %5
  %65 = phi i32 [ 0, %5 ], [ 1, %53 ], [ 0, %60 ]
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !636
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !636
  ret i32 %65, !dbg !637
}

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !641 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, -2147483648) i32 @Port_BigDeflectScan(i32 noundef %0) local_unnamed_addr #3 !dbg !644 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !666
    #dbg_assign(i1 poison, !656, !DIExpression(), !666, ptr %2, !DIExpression(), !667)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !668
    #dbg_assign(i1 poison, !657, !DIExpression(), !668, ptr %3, !DIExpression(), !667)
    #dbg_value(i32 %0, !648, !DIExpression(), !669)
  %4 = icmp ugt i32 %0, 15, !dbg !670
  br i1 %4, label %86, label %5, !dbg !670

5:                                                ; preds = %1
  %6 = tail call i32 @Port_BloodReviewEnabled(i32 noundef 1) #9, !dbg !672
  %7 = icmp eq i32 %6, 0, !dbg !673
  br i1 %7, label %86, label %8, !dbg !674

8:                                                ; preds = %5
  %9 = shl nuw nsw i32 1, %0, !dbg !675
  %10 = xor i32 %9, -1, !dbg !676
  %11 = load i32, ptr @port_big_valid, align 4, !dbg !677
  %12 = and i32 %11, %10, !dbg !678
  store i32 %12, ptr @port_big_valid, align 4, !dbg !679
  %13 = tail call ptr @BtlChar_Get(i32 noundef %0) #9, !dbg !680
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !681
    #dbg_value(ptr addrspace(271) %14, !649, !DIExpression(), !669)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !682
  br i1 %15, label %86, label %16, !dbg !684

16:                                               ; preds = %8
  %17 = tail call i32 @BtlMember_HasBlast(ptr noundef %13, i32 noundef 300000) #9, !dbg !685
  %18 = icmp eq i32 %17, 0, !dbg !686
  br i1 %18, label %86, label %19, !dbg !687

19:                                               ; preds = %16
  %20 = tail call ptr @EftHit_GetList() #9, !dbg !688
  %21 = addrspacecast ptr %20 to ptr addrspace(271), !dbg !689
    #dbg_value(ptr addrspace(271) %21, !651, !DIExpression(), !669)
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !690
  br i1 %22, label %86, label %23, !dbg !692

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 25600
    #dbg_value(i32 0, !652, !DIExpression(), !669)
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !693
  %26 = icmp sgt i32 %25, 0, !dbg !694
  br i1 %26, label %27, label %86, !dbg !695

27:                                               ; preds = %23, %80
  %28 = phi i32 [ %81, %80 ], [ 0, %23 ]
    #dbg_value(i32 %28, !652, !DIExpression(), !669)
  %29 = getelementptr inbounds nuw %struct.BtlMoveBlastRec, ptr addrspace(271) %21, i32 %28, !dbg !696
    #dbg_value(ptr addrspace(271) %29, !653, !DIExpression(), !667)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !697
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !697
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !698
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !698
  %32 = icmp eq i32 %31, 1, !dbg !700
  br i1 %32, label %33, label %80, !dbg !701

33:                                               ; preds = %27
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 100, !dbg !702
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !702
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !703
  br i1 %36, label %80, label %37, !dbg !704

37:                                               ; preds = %33
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !705
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !705
  %40 = add i32 %39, -5, !dbg !706
  %41 = icmp ult i32 %40, -3, !dbg !706
  br i1 %41, label %80, label %42, !dbg !706

42:                                               ; preds = %37
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 96, !dbg !707
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !707
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !708
  %46 = call i32 @Port_BigBeamReady(ptr noundef %45) #9, !dbg !709
  %47 = icmp eq i32 %46, 0, !dbg !710
  br i1 %47, label %80, label %48, !dbg !711

48:                                               ; preds = %42
  %49 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !712
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !713
    #dbg_value(i32 %50, !660, !DIExpression(), !667)
  %51 = icmp ugt i32 %50, 15, !dbg !714
  %52 = icmp eq i32 %50, %0
  %53 = or i1 %51, %52, !dbg !714
  br i1 %53, label %80, label %54, !dbg !714

54:                                               ; preds = %48
  %55 = call i32 @Port_IsEnemy(i32 noundef %50, i32 noundef %0) #9, !dbg !716
  %56 = icmp eq i32 %55, 0, !dbg !717
  br i1 %56, label %80, label %57, !dbg !718

57:                                               ; preds = %54
  %58 = call i32 @Port_PowerArmorTier(i32 noundef %50, i32 noundef %0) #9, !dbg !719
    #dbg_value(i32 %58, !661, !DIExpression(), !667)
  %59 = icmp slt i32 %58, 1, !dbg !720
  br i1 %59, label %80, label %60, !dbg !722

60:                                               ; preds = %57
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !723
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !724
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 48, !dbg !725
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !726
  call void @Vec4_Sub(ptr noundef nonnull %2, ptr noundef %62, ptr noundef %64) #9, !dbg !727
    #dbg_value(ptr addrspace(271) %61, !662, !DIExpression(), !728)
  %65 = call ptr @BtlChar_GetPos(ptr noundef %13) #9, !dbg !729
    #dbg_value(ptr %65, !664, !DIExpression(), !728)
    #dbg_value(ptr %3, !665, !DIExpression(), !728)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %65, ptr noundef %62) #9, !dbg !730
  %66 = call float @Vec3_Length(ptr noundef nonnull %2) #9, !dbg !731
    #dbg_value(float %66, !658, !DIExpression(), !667)
  %67 = call float @Vec3_Length(ptr noundef nonnull %3) #9, !dbg !732
    #dbg_value(float %67, !659, !DIExpression(), !667)
  %68 = fcmp olt float %66, 0x3F50624DC0000000, !dbg !733
  br i1 %68, label %80, label %69, !dbg !735

69:                                               ; preds = %60
  %70 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !736
  %71 = fcmp ole float %70, 0.000000e+00, !dbg !737
  %72 = fdiv float %67, %66
  %73 = fcmp ogt float %72, 3.000000e+01
  %74 = select i1 %71, i1 true, i1 %73, !dbg !738
  br i1 %74, label %80, label %75, !dbg !738

75:                                               ; preds = %69
  %76 = zext nneg i32 %0 to i64, !dbg !739
  %77 = getelementptr inbounds nuw i32, ptr @port_big_owner, i64 %76, !dbg !739
  store i32 %50, ptr %77, align 4, !dbg !740
  %78 = load i32, ptr @port_big_valid, align 4, !dbg !741
  %79 = or i32 %78, %9, !dbg !742
  store i32 %79, ptr @port_big_valid, align 4, !dbg !743
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !744
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !744
  br label %86

80:                                               ; preds = %27, %48, %57, %42, %37, %33, %54, %69, %60
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !744
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !744
  %81 = add nuw nsw i32 %28, 1, !dbg !745
    #dbg_value(i32 %81, !652, !DIExpression(), !669)
  %82 = load i32, ptr addrspace(271) %24, align 4, !dbg !693
  %83 = icmp slt i32 %81, %82, !dbg !746
  %84 = icmp samesign ult i32 %28, 63, !dbg !747
  %85 = select i1 %83, i1 %84, i1 false, !dbg !747
  br i1 %85, label %27, label %86, !dbg !748, !llvm.loop !749

86:                                               ; preds = %80, %23, %75, %19, %8, %16, %1, %5
  %87 = phi i32 [ 0, %1 ], [ %58, %75 ], [ 0, %19 ], [ 0, %8 ], [ 0, %5 ], [ 0, %16 ], [ 0, %23 ], [ 0, %80 ]
  ret i32 %87, !dbg !752
}

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local i32 @Port_BloodReviewEnabled(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !754 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !757 dso_local i32 @BtlMember_HasBlast(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !760 dso_local i32 @Port_BigBeamReady(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !764 dso_local i32 @Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !765 dso_local i32 @Port_PowerArmorTier(i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlMove_CountOwnBeams(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !766 {
    #dbg_value(ptr %0, !768, !DIExpression(), !775)
  %2 = tail call ptr @EftHit_GetList() #9, !dbg !776
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !777
    #dbg_value(ptr addrspace(271) %3, !769, !DIExpression(), !775)
    #dbg_value(i32 0, !770, !DIExpression(), !775)
    #dbg_value(i32 0, !771, !DIExpression(), !775)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 25600
  %5 = load i32, ptr addrspace(271) %4, align 4
  %6 = icmp sgt i32 %5, 0, !dbg !778
  br i1 %6, label %7, label %30, !dbg !779

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  br label %9, !dbg !779

9:                                                ; preds = %7, %26
  %10 = phi i32 [ 0, %7 ], [ %27, %26 ]
  %11 = phi i32 [ 0, %7 ], [ %28, %26 ]
    #dbg_value(i32 %10, !770, !DIExpression(), !775)
    #dbg_value(i32 %11, !771, !DIExpression(), !775)
  %12 = getelementptr inbounds nuw %struct.BtlMoveBlastRec, ptr addrspace(271) %3, i32 %11, !dbg !780
    #dbg_value(ptr addrspace(271) %12, !772, !DIExpression(), !781)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !782
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !782
  %15 = icmp eq i32 %14, 1, !dbg !784
  br i1 %15, label %16, label %26, !dbg !785

16:                                               ; preds = %9
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 100, !dbg !786
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !786
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !787
  br i1 %19, label %26, label %20, !dbg !788

20:                                               ; preds = %16
  %21 = load i32, ptr addrspace(271) %18, align 4, !dbg !789
  %22 = load i32, ptr %8, align 4, !dbg !790
  %23 = icmp eq i32 %21, %22, !dbg !791
  %24 = zext i1 %23 to i32, !dbg !792
  %25 = add nsw i32 %10, %24, !dbg !792
  br label %26, !dbg !792

26:                                               ; preds = %20, %16, %9
  %27 = phi i32 [ %10, %9 ], [ %25, %20 ], [ %10, %16 ], !dbg !775
    #dbg_value(i32 %27, !770, !DIExpression(), !775)
  %28 = add nuw nsw i32 %11, 1, !dbg !793
    #dbg_value(i32 %28, !771, !DIExpression(), !775)
  %29 = icmp eq i32 %28, %5, !dbg !794
  br i1 %29, label %30, label %9, !dbg !795, !llvm.loop !796

30:                                               ; preds = %26, %1
  %31 = phi i32 [ 0, %1 ], [ %27, %26 ], !dbg !775
  ret i32 %31, !dbg !799
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_ClipToRadius(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3) local_unnamed_addr #3 !dbg !800 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !816
    #dbg_assign(i1 poison, !808, !DIExpression(), !816, ptr %5, !DIExpression(), !817)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !818
    #dbg_assign(i1 poison, !809, !DIExpression(), !818, ptr %6, !DIExpression(), !817)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !819
    #dbg_assign(i1 poison, !810, !DIExpression(), !819, ptr %7, !DIExpression(), !817)
    #dbg_value(ptr %0, !804, !DIExpression(), !817)
    #dbg_value(ptr %1, !805, !DIExpression(), !817)
    #dbg_value(ptr %2, !806, !DIExpression(), !817)
    #dbg_value(float %3, !807, !DIExpression(), !817)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !820
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !821
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !822
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %1) #9, !dbg !823
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %2) #9, !dbg !824
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !825
  store float 0.000000e+00, ptr %8, align 4, !dbg !826, !DIAssignID !827
    #dbg_assign(float 0.000000e+00, !809, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !827, ptr %8, !DIExpression(), !817)
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !828
  store float 0.000000e+00, ptr %9, align 4, !dbg !829, !DIAssignID !830
    #dbg_assign(float 0.000000e+00, !808, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !830, ptr %9, !DIExpression(), !817)
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %5) #9, !dbg !831
  %10 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %7) #9, !dbg !832
    #dbg_value(float %10, !811, !DIExpression(), !817)
  %11 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %7) #9, !dbg !833
  %12 = fmul float %11, 2.000000e+00, !dbg !834
    #dbg_value(float %12, !812, !DIExpression(), !817)
  %13 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !835
  %14 = fmul float %3, %3, !dbg !836
  %15 = fsub float %13, %14, !dbg !837
    #dbg_value(float %15, !813, !DIExpression(), !817)
  %16 = fmul float %12, %12, !dbg !838
  %17 = fmul float %10, 4.000000e+00, !dbg !839
  %18 = fmul float %17, %15, !dbg !840
  %19 = fsub float %16, %18, !dbg !841
    #dbg_value(float %19, !814, !DIExpression(), !817)
  %20 = fcmp olt float %19, 0.000000e+00, !dbg !842
  %21 = fcmp olt float %10, 0x3F50624DC0000000
  %22 = select i1 %20, i1 true, i1 %21, !dbg !844
  br i1 %22, label %32, label %23, !dbg !844

23:                                               ; preds = %4
  %24 = call float @Port_sqrtf(float noundef %19) #9, !dbg !845
  %25 = fsub float %24, %12, !dbg !846
  %26 = fadd float %10, %10, !dbg !847
  %27 = fdiv float %25, %26, !dbg !848
    #dbg_value(float %27, !815, !DIExpression(), !817)
  %28 = fcmp olt float %27, 0.000000e+00, !dbg !849
  %29 = fcmp ogt float %27, 1.000000e+00
  %30 = or i1 %28, %29, !dbg !851
  br i1 %30, label %32, label %31, !dbg !851

31:                                               ; preds = %23
  call void @Vec4_Lerp(ptr noundef %0, ptr noundef %2, ptr noundef %1, float noundef %27) #9, !dbg !852
  br label %32, !dbg !853

32:                                               ; preds = %23, %4, %31
  %33 = phi i32 [ 1, %31 ], [ 0, %4 ], [ 0, %23 ], !dbg !817
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !854
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !854
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !854
  ret i32 %33, !dbg !855
}

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !859 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !862 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !879
    #dbg_assign(i1 poison, !869, !DIExpression(), !879, ptr %4, !DIExpression(), !880)
    #dbg_value(ptr %0, !866, !DIExpression(), !880)
    #dbg_value(i32 %1, !867, !DIExpression(), !880)
    #dbg_value(float %2, !868, !DIExpression(), !880)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !881
  %5 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !882
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !883
    #dbg_value(ptr addrspace(271) %6, !870, !DIExpression(), !880)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 148, !dbg !884
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !885
    #dbg_value(float %8, !871, !DIExpression(), !880)
  switch i32 %1, label %53 [
    i32 0, label %9
    i32 1, label %21
    i32 2, label %26
    i32 4, label %26
    i32 3, label %31
    i32 9, label %38
    i32 7, label %41
    i32 8, label %48
  ], !dbg !886

9:                                                ; preds = %3
  %10 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #9, !dbg !887
  %11 = icmp eq i32 %10, 0, !dbg !888
  br i1 %11, label %53, label %12, !dbg !889

12:                                               ; preds = %9
  %13 = tail call float @BtlInput_GetStickX(ptr noundef %0) #9, !dbg !890
    #dbg_value(float %13, !873, !DIExpression(), !891)
  %14 = tail call float @BtlInput_GetStickY(ptr noundef %0) #9, !dbg !892
    #dbg_value(float %14, !877, !DIExpression(), !891)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !893
  %16 = load float, ptr %15, align 4, !dbg !894
    #dbg_value(float %16, !878, !DIExpression(), !891)
  %17 = fneg float %14, !dbg !895
  %18 = tail call float @Port_atan2f(float noundef %13, float noundef %17) #9, !dbg !896
  %19 = fadd float %16, %18, !dbg !897
  %20 = tail call float @BtlUtil_WrapAngle(float noundef %19) #9, !dbg !898
    #dbg_value(float %20, !871, !DIExpression(), !880)
  br label %53, !dbg !899

21:                                               ; preds = %3
  %22 = tail call float @BtlInput_GetStickX(ptr noundef %0) #9, !dbg !900
  %23 = fmul float %2, %22, !dbg !901
  %24 = fadd float %8, %23, !dbg !902
  %25 = tail call float @BtlUtil_WrapAngle(float noundef %24) #9, !dbg !903
    #dbg_value(float %25, !871, !DIExpression(), !880)
  br label %53, !dbg !904

26:                                               ; preds = %3, %3
  %27 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !905
  %28 = icmp eq i32 %27, 0, !dbg !907
  br i1 %28, label %53, label %29, !dbg !908

29:                                               ; preds = %26
  %30 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #9, !dbg !909
    #dbg_value(float %30, !871, !DIExpression(), !880)
  br label %53, !dbg !911

31:                                               ; preds = %3
  %32 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !912
  %33 = icmp eq i32 %32, 0, !dbg !914
  br i1 %33, label %53, label %34, !dbg !915

34:                                               ; preds = %31
  %35 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #9, !dbg !916
  %36 = fadd float %35, 0x400921FB40000000, !dbg !918
  %37 = tail call float @BtlUtil_WrapAngle(float noundef %36) #9, !dbg !919
    #dbg_value(float %37, !871, !DIExpression(), !880)
  br label %53, !dbg !920

38:                                               ; preds = %3
  call void @BtlOpp_GetTargetRot(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !921
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !922
  %40 = load float, ptr %39, align 4, !dbg !923
    #dbg_value(float %40, !871, !DIExpression(), !880)
  br label %53, !dbg !924

41:                                               ; preds = %3
  %42 = load float, ptr addrspace(271) %6, align 4, !dbg !925
  %43 = fneg float %42, !dbg !926
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !927
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !927
  %46 = fneg float %45, !dbg !928
  %47 = tail call float @Port_atan2f(float noundef %43, float noundef %46) #9, !dbg !929
    #dbg_value(float %47, !871, !DIExpression(), !880)
  br label %53, !dbg !930

48:                                               ; preds = %3
  %49 = load float, ptr addrspace(271) %6, align 4, !dbg !931
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !932
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !932
  %52 = tail call float @Port_atan2f(float noundef %49, float noundef %51) #9, !dbg !933
    #dbg_value(float %52, !871, !DIExpression(), !880)
  br label %53, !dbg !934

53:                                               ; preds = %31, %34, %26, %29, %9, %12, %3, %48, %41, %38, %21
  %54 = phi float [ %8, %3 ], [ %20, %12 ], [ %8, %9 ], [ %25, %21 ], [ %30, %29 ], [ %8, %26 ], [ %37, %34 ], [ %8, %31 ], [ %40, %38 ], [ %47, %41 ], [ %52, %48 ], !dbg !880
    #dbg_value(float %54, !871, !DIExpression(), !880)
  %55 = load float, ptr addrspace(271) %7, align 4, !dbg !935
  %56 = fsub float %54, %55, !dbg !936
  %57 = call float @BtlUtil_WrapAngle(float noundef %56) #9, !dbg !937
    #dbg_value(float %57, !872, !DIExpression(), !880)
  %58 = fneg float %2, !dbg !938
  %59 = fcmp olt float %57, %58, !dbg !940
  %60 = select i1 %59, float %58, float %57, !dbg !941
    #dbg_value(float %60, !872, !DIExpression(), !880)
  %61 = fcmp ogt float %60, %2, !dbg !942
  %62 = select i1 %61, float %2, float %60, !dbg !944
    #dbg_value(float %62, !872, !DIExpression(), !880)
  %63 = load float, ptr addrspace(271) %7, align 4, !dbg !945
  %64 = fadd float %63, %62, !dbg !946
  %65 = call float @BtlUtil_WrapAngle(float noundef %64) #9, !dbg !947
  store float %65, ptr addrspace(271) %7, align 4, !dbg !948
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 212, !dbg !949
  store float 0.000000e+00, ptr addrspace(271) %66, align 4, !dbg !950
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !951
  ret void, !dbg !952
}

; Function Attrs: noimplicitfloat
declare !dbg !953 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !957 dso_local float @BtlInput_GetStickX(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !960 dso_local float @BtlInput_GetStickY(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !961 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !965 dso_local float @BtlOpp_GetYaw(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !966 dso_local void @BtlOpp_GetTargetRot(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !969 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1009
    #dbg_assign(i1 poison, !974, !DIExpression(), !1009, ptr %4, !DIExpression(), !1010)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1011
    #dbg_assign(i1 poison, !975, !DIExpression(), !1011, ptr %5, !DIExpression(), !1010)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1012
    #dbg_assign(i1 poison, !976, !DIExpression(), !1012, ptr %6, !DIExpression(), !1010)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1013
    #dbg_assign(i1 poison, !977, !DIExpression(), !1013, ptr %7, !DIExpression(), !1010)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1014
    #dbg_assign(i1 poison, !978, !DIExpression(), !1014, ptr %8, !DIExpression(), !1010)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1015
    #dbg_assign(i1 poison, !979, !DIExpression(), !1015, ptr %9, !DIExpression(), !1010)
    #dbg_value(ptr %0, !971, !DIExpression(), !1010)
    #dbg_value(i32 %1, !972, !DIExpression(), !1010)
    #dbg_value(float %2, !973, !DIExpression(), !1010)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1016
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1017
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1018
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1019
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1020
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1021
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1022
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1023
    #dbg_value(ptr addrspace(271) %11, !980, !DIExpression(), !1010)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 144, !dbg !1024
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !1025
    #dbg_value(float %13, !981, !DIExpression(), !1010)
  switch i32 %1, label %95 [
    i32 0, label %14
    i32 5, label %19
    i32 1, label %20
    i32 2, label %20
    i32 3, label %20
    i32 4, label %20
  ], !dbg !1026

14:                                               ; preds = %3
    #dbg_value(float 0x3FF8F90560000000, !983, !DIExpression(), !1027)
    #dbg_value(float 0xBFF8F90560000000, !986, !DIExpression(), !1027)
  %15 = tail call float @BtlInput_GetStickY(ptr noundef %0) #9, !dbg !1028
  %16 = fmul float %2, %15, !dbg !1029
  %17 = fsub float %13, %16, !dbg !1030
    #dbg_value(float %17, !987, !DIExpression(), !1027)
  %18 = tail call float @BtlUtil_ClampF(float noundef %17, float noundef 0xBFF8F90560000000, float noundef 0x3FF8F90560000000) #9, !dbg !1031
    #dbg_value(float %18, !981, !DIExpression(), !1010)
  br label %95, !dbg !1032

19:                                               ; preds = %3
    #dbg_value(float 0.000000e+00, !981, !DIExpression(), !1010)
  br label %95, !dbg !1033

20:                                               ; preds = %3, %3, %3, %3
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !1034
  %22 = icmp eq i32 %21, 0, !dbg !1035
  br i1 %22, label %95, label %23, !dbg !1036

23:                                               ; preds = %20
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !1037
  %24 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !1038
  %25 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1039
  %26 = load float, ptr %25, align 4, !dbg !1040
  %27 = fadd float %24, %26, !dbg !1041
  store float %27, ptr %25, align 4, !dbg !1042, !DIAssignID !1043
    #dbg_assign(float %27, !974, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1043, ptr %25, !DIExpression(), !1010)
  switch i32 %1, label %39 [
    i32 4, label %28
    i32 3, label %35
  ], !dbg !1044

28:                                               ; preds = %23
  %29 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !1045
    #dbg_value(float %29, !993, !DIExpression(), !1046)
  %30 = fcmp olt float %29, 5.000000e+01, !dbg !1047
  br i1 %30, label %31, label %39, !dbg !1049

31:                                               ; preds = %28
  %32 = fdiv float %29, 5.000000e+01, !dbg !1050
  %33 = load float, ptr %25, align 4, !dbg !1052
  %34 = fmul float %32, %33, !dbg !1053
    #dbg_assign(float %34, !974, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1054, ptr %25, !DIExpression(), !1010)
  br label %37, !dbg !1055

35:                                               ; preds = %23
  %36 = fadd float %27, %27, !dbg !1056
    #dbg_assign(float %36, !974, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1054, ptr %25, !DIExpression(), !1010)
  br label %37, !dbg !1059

37:                                               ; preds = %35, %31
  %38 = phi float [ %34, %31 ], [ %36, %35 ]
  store float %38, ptr %25, align 4, !dbg !1060, !DIAssignID !1054
  br label %39, !dbg !1061

39:                                               ; preds = %37, %28, %23
    #dbg_value(float 0x3F847AE140000000, !988, !DIExpression(), !1060)
  %40 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1061
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 48, !dbg !1062
    #dbg_value(ptr %41, !996, !DIExpression(), !1063)
    #dbg_value(ptr %5, !998, !DIExpression(), !1063)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %41) #9, !dbg !1064
  call void @BtlOpp_GetPoseVec30(ptr noundef %0, ptr noundef nonnull %6) #9, !dbg !1065
  %42 = call float @Vec3_Length(ptr noundef nonnull %5) #9, !dbg !1066
    #dbg_value(float %42, !991, !DIExpression(), !1060)
  %43 = call float @Vec3_Length(ptr noundef nonnull %6) #9, !dbg !1067
    #dbg_value(float %43, !992, !DIExpression(), !1060)
  %44 = fcmp ogt float %42, 0x3F847AE140000000, !dbg !1068
  %45 = fcmp ogt float %43, 0x3F847AE140000000
  %46 = select i1 %44, i1 %45, i1 false, !dbg !1069
  br i1 %46, label %47, label %76, !dbg !1069

47:                                               ; preds = %39
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %5) #9, !dbg !1070
  call void @Vec3_Normalize(ptr noundef nonnull %8, ptr noundef nonnull %6) #9, !dbg !1071
  call void @Vec3_Normalize(ptr noundef nonnull %9, ptr noundef nonnull %4) #9, !dbg !1072
  %48 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !1073
    #dbg_value(float %48, !999, !DIExpression(), !1074)
  %49 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !1075
  %50 = load float, ptr %49, align 4, !dbg !1075
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1076
  %52 = load i32, ptr %51, align 4, !dbg !1076
  %53 = call float @BtlCharApi_GetRadius(i32 noundef %52) #9, !dbg !1077
    #dbg_value(float poison, !999, !DIExpression(), !1074)
  %54 = load float, ptr %49, align 4, !dbg !1078
  %55 = call float @BtlOpp_GetRadius(ptr noundef %0) #9, !dbg !1079
    #dbg_value(float poison, !999, !DIExpression(), !1074)
    #dbg_value(float poison, !999, !DIExpression(), !1074)
  %56 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef nonnull %8) #9, !dbg !1080
  %57 = fmul float %43, %56, !dbg !1081
  %58 = fsub float %42, %57, !dbg !1082
    #dbg_value(float %58, !1002, !DIExpression(), !1074)
  %59 = fcmp ogt float %58, 0x3F847AE140000000, !dbg !1083
  br i1 %59, label %60, label %76, !dbg !1084

60:                                               ; preds = %47
  %61 = call float @llvm.fabs.f32(float %50), !dbg !1085
  %62 = fsub float 1.000000e+00, %61, !dbg !1086
  %63 = fmul float %62, %53, !dbg !1087
  %64 = fsub float %48, %63, !dbg !1088
    #dbg_value(float %64, !999, !DIExpression(), !1074)
  %65 = call float @llvm.fabs.f32(float %54), !dbg !1089
  %66 = fsub float 1.000000e+00, %65, !dbg !1090
  %67 = fmul float %55, %66, !dbg !1091
  %68 = fsub float %64, %67, !dbg !1092
    #dbg_value(float %68, !999, !DIExpression(), !1074)
  %69 = fcmp olt float %68, 0.000000e+00, !dbg !1093
  %70 = select i1 %69, float 0.000000e+00, float %68, !dbg !1095
    #dbg_value(float %70, !999, !DIExpression(), !1074)
  %71 = fdiv float %70, %58, !dbg !1096
    #dbg_value(float %71, !1003, !DIExpression(), !1097)
  %72 = fcmp olt float %71, 1.000000e+00, !dbg !1098
  br i1 %72, label %73, label %76, !dbg !1100

73:                                               ; preds = %60
  %74 = load float, ptr %25, align 4, !dbg !1101
  %75 = fmul float %71, %74, !dbg !1103
  store float %75, ptr %25, align 4, !dbg !1104, !DIAssignID !1105
    #dbg_assign(float %75, !974, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1105, ptr %25, !DIExpression(), !1010)
  br label %76, !dbg !1106

76:                                               ; preds = %47, %73, %60, %39
  call void @Vec3_Normalize(ptr noundef nonnull %7, ptr noundef nonnull %4) #9, !dbg !1107
  %77 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1108
  %78 = load float, ptr %77, align 4, !dbg !1108
  %79 = fcmp olt float %78, -1.000000e+00, !dbg !1110
  br i1 %79, label %82, label %80, !dbg !1111

80:                                               ; preds = %76
  %81 = fcmp ogt float %78, 1.000000e+00, !dbg !1112
  br i1 %81, label %82, label %84, !dbg !1114

82:                                               ; preds = %80, %76
  %83 = phi float [ -1.000000e+00, %76 ], [ 1.000000e+00, %80 ]
  store float %83, ptr %77, align 4, !dbg !1060, !DIAssignID !1115
  br label %84, !dbg !1116

84:                                               ; preds = %82, %80
  %85 = phi float [ %78, %80 ], [ %83, %82 ], !dbg !1117
  %86 = call float @Mathf_Asin(float noundef %85) #9, !dbg !1116
  %87 = fneg float %86, !dbg !1118
    #dbg_value(float %87, !981, !DIExpression(), !1010)
  %88 = icmp eq i32 %1, 2, !dbg !1119
  br i1 %88, label %89, label %95, !dbg !1120

89:                                               ; preds = %84
  %90 = call float @BtlInput_GetStickY(ptr noundef %0) #9, !dbg !1121
  %91 = fneg float %90, !dbg !1122
    #dbg_value(float %91, !1006, !DIExpression(), !1123)
  %92 = fcmp ogt float %90, 0.000000e+00, !dbg !1124
  %93 = select i1 %92, float 0.000000e+00, float %91, !dbg !1126
    #dbg_value(float %93, !1006, !DIExpression(), !1123)
  %94 = fmul float %93, %87, !dbg !1127
    #dbg_value(float %94, !981, !DIExpression(), !1010)
  br label %95, !dbg !1128

95:                                               ; preds = %84, %89, %20, %3, %19, %14
  %96 = phi float [ %13, %3 ], [ %18, %14 ], [ 0.000000e+00, %19 ], [ %13, %20 ], [ %94, %89 ], [ %87, %84 ], !dbg !1010
    #dbg_value(float %96, !981, !DIExpression(), !1010)
  %97 = load float, ptr addrspace(271) %12, align 4, !dbg !1129
  %98 = fsub float %96, %97, !dbg !1130
  %99 = call float @BtlUtil_WrapAngle(float noundef %98) #9, !dbg !1131
    #dbg_value(float %99, !982, !DIExpression(), !1010)
  %100 = fneg float %2, !dbg !1132
  %101 = fcmp olt float %99, %100, !dbg !1134
  %102 = select i1 %101, float %100, float %99, !dbg !1135
    #dbg_value(float %102, !982, !DIExpression(), !1010)
  %103 = fcmp ogt float %102, %2, !dbg !1136
  %104 = select i1 %103, float %2, float %102, !dbg !1138
    #dbg_value(float %104, !982, !DIExpression(), !1010)
  %105 = load float, ptr addrspace(271) %12, align 4, !dbg !1139
  %106 = fadd float %105, %104, !dbg !1140
  %107 = call float @BtlUtil_WrapAngle(float noundef %106) #9, !dbg !1141
  store float %107, ptr addrspace(271) %12, align 4, !dbg !1142
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 216, !dbg !1143
  store float 0.000000e+00, ptr addrspace(271) %108, align 4, !dbg !1144
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1145
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1145
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1145
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1145
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1145
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1145
  ret void, !dbg !1146
}

; Function Attrs: noimplicitfloat
declare !dbg !1147 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1150 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1151 dso_local float @BtlOpp_GetHalfHeightDiff(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1152 dso_local void @BtlOpp_GetPoseVec30(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1153 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #6

; Function Attrs: noimplicitfloat
declare !dbg !1154 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1157 dso_local float @BtlOpp_GetRadius(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1158 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SteerAtOpponent(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #3 !dbg !1159 {
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1210
    #dbg_assign(i1 poison, !1170, !DIExpression(), !1210, ptr %8, !DIExpression(), !1211)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1212
    #dbg_assign(i1 poison, !1171, !DIExpression(), !1212, ptr %9, !DIExpression(), !1211)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !1213
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1213, ptr %10, !DIExpression(), !1211)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !1214
    #dbg_assign(i1 poison, !1173, !DIExpression(), !1214, ptr %11, !DIExpression(), !1211)
    #dbg_value(ptr %0, !1163, !DIExpression(), !1211)
    #dbg_value(float %1, !1164, !DIExpression(), !1211)
    #dbg_value(float %2, !1165, !DIExpression(), !1211)
    #dbg_value(float %3, !1166, !DIExpression(), !1211)
    #dbg_value(float %4, !1167, !DIExpression(), !1211)
    #dbg_value(float %5, !1168, !DIExpression(), !1211)
    #dbg_value(float %6, !1169, !DIExpression(), !1211)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !1215
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !1216
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !1217
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !1218
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1219
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1220
    #dbg_value(ptr addrspace(271) %13, !1174, !DIExpression(), !1211)
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !1221
  %15 = icmp eq i32 %14, 0, !dbg !1223
  br i1 %15, label %16, label %46, !dbg !1224

16:                                               ; preds = %7
    #dbg_assign(i1 poison, !869, !DIExpression(), !1225, ptr poison, !DIExpression(), !1226)
    #dbg_value(ptr %0, !866, !DIExpression(), !1226)
    #dbg_value(i32 6, !867, !DIExpression(), !1226)
    #dbg_value(float %6, !868, !DIExpression(), !1226)
  %17 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1229
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1230
    #dbg_value(ptr addrspace(271) %18, !870, !DIExpression(), !1226)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 148, !dbg !1231
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !1232
    #dbg_value(float %20, !871, !DIExpression(), !1226)
  %21 = fsub float %20, %20, !dbg !1233
  %22 = tail call float @BtlUtil_WrapAngle(float noundef %21) #9, !dbg !1234
    #dbg_value(float %22, !872, !DIExpression(), !1226)
  %23 = fneg float %6, !dbg !1235
  %24 = fcmp olt float %22, %23, !dbg !1236
  %25 = select i1 %24, float %23, float %22, !dbg !1237
    #dbg_value(float %25, !872, !DIExpression(), !1226)
  %26 = fcmp ogt float %25, %6, !dbg !1238
  %27 = select i1 %26, float %6, float %25, !dbg !1239
    #dbg_value(float %27, !872, !DIExpression(), !1226)
  %28 = load float, ptr addrspace(271) %19, align 4, !dbg !1240
  %29 = fadd float %28, %27, !dbg !1241
  %30 = tail call float @BtlUtil_WrapAngle(float noundef %29) #9, !dbg !1242
  store float %30, ptr addrspace(271) %19, align 4, !dbg !1243
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 212, !dbg !1244
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !1245
    #dbg_assign(i1 poison, !979, !DIExpression(), !1246, ptr poison, !DIExpression(), !1247)
    #dbg_value(ptr %0, !971, !DIExpression(), !1247)
    #dbg_value(i32 6, !972, !DIExpression(), !1247)
    #dbg_value(float %6, !973, !DIExpression(), !1247)
  %32 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1249
  %33 = addrspacecast ptr %32 to ptr addrspace(271), !dbg !1250
    #dbg_value(ptr addrspace(271) %33, !980, !DIExpression(), !1247)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 144, !dbg !1251
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1252
    #dbg_value(float %35, !981, !DIExpression(), !1247)
  %36 = fsub float %35, %35, !dbg !1253
  %37 = tail call float @BtlUtil_WrapAngle(float noundef %36) #9, !dbg !1254
    #dbg_value(float %37, !982, !DIExpression(), !1247)
  %38 = fcmp olt float %37, %23, !dbg !1255
  %39 = select i1 %38, float %23, float %37, !dbg !1256
    #dbg_value(float %39, !982, !DIExpression(), !1247)
  %40 = fcmp ogt float %39, %6, !dbg !1257
  %41 = select i1 %40, float %6, float %39, !dbg !1258
    #dbg_value(float %41, !982, !DIExpression(), !1247)
  %42 = load float, ptr addrspace(271) %34, align 4, !dbg !1259
  %43 = fadd float %42, %41, !dbg !1260
  %44 = tail call float @BtlUtil_WrapAngle(float noundef %43) #9, !dbg !1261
  store float %44, ptr addrspace(271) %34, align 4, !dbg !1262
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 216, !dbg !1263
  store float 0.000000e+00, ptr addrspace(271) %45, align 4, !dbg !1264
  br label %139, !dbg !1265

46:                                               ; preds = %7
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %8) #9, !dbg !1266
  %47 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !1267
  %48 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1268
  %49 = load float, ptr %48, align 4, !dbg !1269
  %50 = fadd float %47, %49, !dbg !1270
  store float %50, ptr %48, align 4, !dbg !1271, !DIAssignID !1272
    #dbg_assign(float %50, !1170, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1272, ptr %48, !DIExpression(), !1211)
  %51 = call float @Vec3_Length(ptr noundef nonnull %8) #9, !dbg !1273
    #dbg_value(float %51, !1175, !DIExpression(), !1211)
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1274
  %53 = load i32, ptr %52, align 4, !dbg !1274
  %54 = call float @BtlCharApi_GetRadius(i32 noundef %53) #9, !dbg !1275
  %55 = fmul float %54, 5.000000e-01, !dbg !1276
  %56 = fsub float %51, %55, !dbg !1277
    #dbg_value(float %56, !1175, !DIExpression(), !1211)
  %57 = call float @BtlOpp_GetRadius(ptr noundef %0) #9, !dbg !1278
  %58 = fmul float %57, 5.000000e-01, !dbg !1279
  %59 = fsub float %56, %58, !dbg !1280
    #dbg_value(float %59, !1175, !DIExpression(), !1211)
  %60 = fcmp olt float %59, 0.000000e+00, !dbg !1281
  %61 = select i1 %60, float 0.000000e+00, float %59, !dbg !1283
    #dbg_value(float %61, !1175, !DIExpression(), !1211)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !1284
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1285
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef %63) #9, !dbg !1286
  call void @BtlOpp_GetPoseVec30(ptr noundef %0, ptr noundef nonnull %10) #9, !dbg !1287
  %64 = call float @Vec3_Length(ptr noundef nonnull %9) #9, !dbg !1288
    #dbg_value(float %64, !1176, !DIExpression(), !1211)
  %65 = call float @Vec3_Length(ptr noundef nonnull %10) #9, !dbg !1289
    #dbg_value(float %65, !1177, !DIExpression(), !1211)
  %66 = fcmp ogt float %64, 0x3F50624DC0000000, !dbg !1290
  %67 = fcmp ogt float %65, 0x3F50624DC0000000
  %68 = select i1 %66, i1 %67, i1 false, !dbg !1292
  br i1 %68, label %69, label %75, !dbg !1292

69:                                               ; preds = %46
  %70 = call float @Vec3_Dot(ptr noundef nonnull %9, ptr noundef nonnull %10) #9, !dbg !1293
  %71 = fmul float %64, %65, !dbg !1295
  %72 = fdiv float %70, %71, !dbg !1296
  %73 = fmul float %65, %72, !dbg !1297
  %74 = fsub float %1, %73, !dbg !1298
    #dbg_value(float %74, !1164, !DIExpression(), !1211)
  br label %75, !dbg !1299

75:                                               ; preds = %69, %46
  %76 = phi float [ %74, %69 ], [ %1, %46 ]
    #dbg_value(float %76, !1164, !DIExpression(), !1211)
    #dbg_value(float 1.000000e+06, !1178, !DIExpression(), !1211)
  %77 = fcmp ogt float %76, 0x3F50624DC0000000, !dbg !1300
  %78 = fdiv float %61, %76, !dbg !1302
  %79 = select i1 %77, float %78, float 1.000000e+06, !dbg !1302
    #dbg_value(float %79, !1178, !DIExpression(), !1211)
  %80 = fcmp ogt float %79, 2.000000e+00, !dbg !1303
  %81 = fmul float %79, 5.000000e-01, !dbg !1305
  %82 = fmul float %81, 0x3FF921FB40000000, !dbg !1305
  %83 = select i1 %80, float 0x3FF921FB40000000, float %82, !dbg !1305
    #dbg_value(float %83, !1179, !DIExpression(), !1211)
    #dbg_value(float %4, !1187, !DIExpression(), !1306)
  %84 = fneg float %4, !dbg !1307
    #dbg_value(float %84, !1189, !DIExpression(), !1306)
  %85 = call float @BtlInput_GetStickX(ptr noundef nonnull %0) #9, !dbg !1308
  %86 = fmul float %85, %83, !dbg !1309
    #dbg_value(float %86, !1190, !DIExpression(), !1306)
  %87 = call float @BtlUtil_ClampF(float noundef %86, float noundef %84, float noundef %4) #9, !dbg !1310
    #dbg_value(float %87, !1184, !DIExpression(), !1211)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 212, !dbg !1311
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !1311
  %90 = fsub float %87, %89, !dbg !1312
    #dbg_value(float %90, !1183, !DIExpression(), !1211)
    #dbg_value(float %2, !1193, !DIExpression(), !1313)
  %91 = call float @llvm.fabs.f32(float %90), !dbg !1314
    #dbg_value(float %91, !1195, !DIExpression(), !1313)
  %92 = call float @BtlUtil_MinF(float noundef %91, float noundef %2) #9, !dbg !1315
    #dbg_value(float %92, !1191, !DIExpression(), !1316)
    #dbg_value(float %87, !1196, !DIExpression(), !1316)
  %93 = load float, ptr addrspace(271) %88, align 4, !dbg !1317
    #dbg_value(float %93, !1197, !DIExpression(), !1316)
  %94 = call float @BtlUtil_ApproachF(float noundef %93, float noundef %87, float noundef %92) #9, !dbg !1318
  store float %94, ptr addrspace(271) %88, align 4, !dbg !1319
  %95 = load float, ptr %8, align 4, !dbg !1320
  %96 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1321
  %97 = load float, ptr %96, align 4, !dbg !1321
  %98 = call float @Port_atan2f(float noundef %95, float noundef %97) #9, !dbg !1322
  %99 = load float, ptr addrspace(271) %88, align 4, !dbg !1323
  %100 = fadd float %98, %99, !dbg !1324
  %101 = call float @BtlUtil_WrapAngle(float noundef %100) #9, !dbg !1325
    #dbg_value(float %101, !1184, !DIExpression(), !1211)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 148, !dbg !1326
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !1326
    #dbg_value(float %6, !1198, !DIExpression(), !1327)
  %104 = fneg float %6, !dbg !1328
    #dbg_value(float %104, !1200, !DIExpression(), !1327)
  %105 = fsub float %101, %103, !dbg !1329
  %106 = call float @BtlUtil_WrapAngle(float noundef %105) #9, !dbg !1330
    #dbg_value(float %106, !1201, !DIExpression(), !1327)
  %107 = call float @BtlUtil_ClampF(float noundef %106, float noundef %104, float noundef %6) #9, !dbg !1331
  %108 = fadd float %103, %107, !dbg !1332
  %109 = call float @BtlUtil_WrapAngle(float noundef %108) #9, !dbg !1333
  store float %109, ptr addrspace(271) %102, align 4, !dbg !1334
  %110 = fmul float %81, 0xBFF921FB40000000, !dbg !1335
  %111 = select i1 %80, float 0xBFF921FB40000000, float %110, !dbg !1335
    #dbg_value(float %111, !1180, !DIExpression(), !1211)
  call void @Vec4_Copy(ptr noundef nonnull %11, ptr noundef nonnull %8) #9, !dbg !1337
  call void @Vec3_Normalize(ptr noundef nonnull %11, ptr noundef nonnull %11) #9, !dbg !1338
  %112 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1339
  %113 = load float, ptr %112, align 4, !dbg !1339
  %114 = call float @BtlUtil_ClampF(float noundef %113, float noundef -1.000000e+00, float noundef 1.000000e+00) #9, !dbg !1340
  store float %114, ptr %112, align 4, !dbg !1341, !DIAssignID !1342
    #dbg_assign(float %114, !1173, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1342, ptr %112, !DIExpression(), !1211)
  %115 = call float @Mathf_Asin(float noundef %114) #9, !dbg !1343
    #dbg_value(float poison, !1185, !DIExpression(), !1211)
    #dbg_value(float %5, !1202, !DIExpression(), !1344)
  %116 = fneg float %5, !dbg !1345
    #dbg_value(float %116, !1204, !DIExpression(), !1344)
  %117 = call float @BtlInput_GetStickY(ptr noundef nonnull %0) #9, !dbg !1346
  %118 = fmul float %111, %117, !dbg !1347
    #dbg_value(float %118, !1205, !DIExpression(), !1344)
  %119 = call float @BtlUtil_ClampF(float noundef %118, float noundef %116, float noundef %5) #9, !dbg !1348
    #dbg_value(float %119, !1181, !DIExpression(), !1211)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 216, !dbg !1349
  %121 = load float, ptr addrspace(271) %120, align 4, !dbg !1350
    #dbg_value(float %121, !1182, !DIExpression(), !1211)
  %122 = fsub float %119, %121, !dbg !1351
    #dbg_value(float %122, !1183, !DIExpression(), !1211)
  %123 = call float @llvm.fabs.f32(float %122), !dbg !1352
    #dbg_value(float %123, !1186, !DIExpression(), !1211)
  %124 = fcmp olt float %3, %123, !dbg !1353
  %125 = select i1 %124, float %3, float %123, !dbg !1355
    #dbg_value(float %125, !1186, !DIExpression(), !1211)
  %126 = call float @BtlUtil_ApproachF(float noundef %121, float noundef %119, float noundef %125) #9, !dbg !1356
  store float %126, ptr addrspace(271) %120, align 4, !dbg !1357
  %127 = fsub float %126, %115, !dbg !1358
  %128 = call float @BtlUtil_WrapAngle(float noundef %127) #9, !dbg !1359
    #dbg_value(float %128, !1181, !DIExpression(), !1211)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 144, !dbg !1360
  %130 = load float, ptr addrspace(271) %129, align 4, !dbg !1360
    #dbg_value(float %6, !1206, !DIExpression(), !1361)
    #dbg_value(float %104, !1208, !DIExpression(), !1361)
  %131 = fsub float %128, %130, !dbg !1362
  %132 = call float @BtlUtil_WrapAngle(float noundef %131) #9, !dbg !1363
    #dbg_value(float %132, !1209, !DIExpression(), !1361)
  %133 = call float @BtlUtil_ClampF(float noundef %132, float noundef %104, float noundef %6) #9, !dbg !1364
  %134 = fadd float %130, %133, !dbg !1365
  %135 = call float @BtlUtil_WrapAngle(float noundef %134) #9, !dbg !1366
  %136 = fcmp olt float %79, 1.000000e+00, !dbg !1367
  %137 = fmul float %79, %135, !dbg !1369
  %138 = select i1 %136, float %137, float %135, !dbg !1369
  store float %138, ptr addrspace(271) %129, align 4, !dbg !1211
  br label %139, !dbg !1370

139:                                              ; preds = %75, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !1370
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !1370
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !1370
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !1370
  ret void, !dbg !1371
}

; Function Attrs: noimplicitfloat
declare !dbg !1372 dso_local float @BtlUtil_MinF(float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1375 dso_local float @BtlUtil_ApproachF(float noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !1376 {
    #dbg_value(ptr %0, !1380, !DIExpression(), !1386)
    #dbg_value(float %1, !1381, !DIExpression(), !1386)
    #dbg_value(float %2, !1382, !DIExpression(), !1386)
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1387
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1388
    #dbg_value(ptr addrspace(271) %5, !1383, !DIExpression(), !1386)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1389
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1389
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1390
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !1390
  %10 = fsub float %7, %9, !dbg !1391
  %11 = tail call float @BtlUtil_WrapAngle(float noundef %10) #9, !dbg !1392
    #dbg_value(float %11, !1384, !DIExpression(), !1386)
  %12 = tail call float @llvm.fabs.f32(float %11), !dbg !1393
  %13 = fmul float %2, %12, !dbg !1394
    #dbg_value(float %13, !1385, !DIExpression(), !1386)
  %14 = fcmp olt float %13, 0x3FA015BF60000000, !dbg !1395
  %15 = select i1 %14, float 0x3FA015BF60000000, float %13, !dbg !1397
    #dbg_value(float %15, !1385, !DIExpression(), !1386)
  %16 = fcmp olt float %1, %15, !dbg !1398
  %17 = select i1 %16, float %1, float %15, !dbg !1400
    #dbg_value(float %17, !1385, !DIExpression(), !1386)
  %18 = fneg float %17, !dbg !1401
  %19 = fcmp olt float %11, %18, !dbg !1403
  br i1 %19, label %20, label %24, !dbg !1404

20:                                               ; preds = %3
  %21 = load float, ptr addrspace(271) %8, align 4, !dbg !1405
  %22 = fsub float %21, %17, !dbg !1407
  %23 = tail call float @BtlUtil_WrapAngle(float noundef %22) #9, !dbg !1408
  br label %32, !dbg !1409

24:                                               ; preds = %3
  %25 = fcmp olt float %17, %11, !dbg !1410
  br i1 %25, label %26, label %30, !dbg !1412

26:                                               ; preds = %24
  %27 = load float, ptr addrspace(271) %8, align 4, !dbg !1413
  %28 = fadd float %17, %27, !dbg !1415
  %29 = tail call float @BtlUtil_WrapAngle(float noundef %28) #9, !dbg !1416
  br label %32, !dbg !1417

30:                                               ; preds = %24
  %31 = load float, ptr addrspace(271) %6, align 4, !dbg !1418
  br label %32

32:                                               ; preds = %26, %30, %20
  %33 = phi float [ %29, %26 ], [ %31, %30 ], [ %23, %20 ]
  store float %33, ptr addrspace(271) %8, align 4, !dbg !1420
  ret void, !dbg !1421
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetHeading(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !1422 {
    #dbg_value(ptr %0, !1424, !DIExpression(), !1428)
    #dbg_value(float %1, !1425, !DIExpression(), !1428)
    #dbg_value(float %2, !1426, !DIExpression(), !1428)
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1429
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1430
    #dbg_value(ptr addrspace(271) %5, !1427, !DIExpression(), !1428)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1431
  store float %1, ptr addrspace(271) %6, align 4, !dbg !1432
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 20, !dbg !1433
  store float %1, ptr addrspace(271) %7, align 4, !dbg !1434
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1435
  store float %2, ptr addrspace(271) %8, align 4, !dbg !1436
  ret void, !dbg !1437
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_TurnToPoint(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #3 !dbg !1438 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1459
    #dbg_assign(i1 poison, !1446, !DIExpression(), !1459, ptr %5, !DIExpression(), !1460)
    #dbg_value(ptr %0, !1442, !DIExpression(), !1460)
    #dbg_value(ptr %1, !1443, !DIExpression(), !1460)
    #dbg_value(float %2, !1444, !DIExpression(), !1460)
    #dbg_value(float %3, !1445, !DIExpression(), !1460)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1461
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1462
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1463
    #dbg_value(ptr addrspace(271) %7, !1447, !DIExpression(), !1460)
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %1, ptr noundef %6) #9, !dbg !1464
    #dbg_value(float 0x3F50624DC0000000, !1448, !DIExpression(), !1460)
  %8 = call float @Vec3_Length(ptr noundef nonnull %5) #9, !dbg !1465
  %9 = fcmp ogt float %8, 0x3F50624DC0000000, !dbg !1467
  br i1 %9, label %10, label %11, !dbg !1468

10:                                               ; preds = %4
  call void @Vec3_Normalize(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !1469
  br label %11, !dbg !1471

11:                                               ; preds = %10, %4
    #dbg_value(float 0.000000e+00, !1449, !DIExpression(), !1460)
  %12 = load float, ptr %5, align 4, !dbg !1472
  %13 = call float @llvm.fabs.f32(float %12), !dbg !1474
  %14 = fcmp ogt float %13, 0x3F50624DC0000000, !dbg !1475
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %16 = load float, ptr %15, align 4, !dbg !1476
  %17 = call float @llvm.fabs.f32(float %16)
  %18 = fcmp ogt float %17, 0x3F50624DC0000000
  %19 = select i1 %14, i1 true, i1 %18, !dbg !1477
  br i1 %19, label %20, label %22, !dbg !1477

20:                                               ; preds = %11
  %21 = call float @Port_atan2f(float noundef %12, float noundef %16) #9, !dbg !1478
    #dbg_value(float %21, !1449, !DIExpression(), !1460)
  br label %22, !dbg !1480

22:                                               ; preds = %11, %20
  %23 = phi float [ %21, %20 ], [ 0.000000e+00, %11 ], !dbg !1460
    #dbg_value(float %23, !1449, !DIExpression(), !1460)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 148, !dbg !1481
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !1481
    #dbg_value(float %2, !1451, !DIExpression(), !1482)
  %26 = fneg float %2, !dbg !1483
    #dbg_value(float %26, !1453, !DIExpression(), !1482)
  %27 = fsub float %23, %25, !dbg !1484
  %28 = call float @BtlUtil_WrapAngle(float noundef %27) #9, !dbg !1485
    #dbg_value(float %28, !1454, !DIExpression(), !1482)
  %29 = call float @BtlUtil_ClampF(float noundef %28, float noundef %26, float noundef %2) #9, !dbg !1486
  %30 = fadd float %25, %29, !dbg !1487
  %31 = call float @BtlUtil_WrapAngle(float noundef %30) #9, !dbg !1488
  store float %31, ptr addrspace(271) %24, align 4, !dbg !1489
  %32 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !1490
  %33 = load float, ptr %32, align 4, !dbg !1490
  %34 = fcmp olt float %33, -1.000000e+00, !dbg !1492
  br i1 %34, label %37, label %35, !dbg !1493

35:                                               ; preds = %22
  %36 = fcmp ogt float %33, 1.000000e+00, !dbg !1494
  br i1 %36, label %37, label %39, !dbg !1496

37:                                               ; preds = %35, %22
  %38 = phi float [ -1.000000e+00, %22 ], [ 1.000000e+00, %35 ]
  store float %38, ptr %32, align 4, !dbg !1460, !DIAssignID !1497
  br label %39, !dbg !1498

39:                                               ; preds = %37, %35
  %40 = phi float [ %33, %35 ], [ %38, %37 ], !dbg !1499
  %41 = call float @Mathf_Asin(float noundef %40) #9, !dbg !1498
  %42 = fneg float %41, !dbg !1500
    #dbg_value(float %42, !1450, !DIExpression(), !1460)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 144, !dbg !1501
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !1501
    #dbg_value(float %3, !1455, !DIExpression(), !1502)
  %45 = fneg float %3, !dbg !1503
    #dbg_value(float %45, !1457, !DIExpression(), !1502)
  %46 = fsub float %42, %44, !dbg !1504
  %47 = call float @BtlUtil_WrapAngle(float noundef %46) #9, !dbg !1505
    #dbg_value(float %47, !1458, !DIExpression(), !1502)
  %48 = call float @BtlUtil_ClampF(float noundef %47, float noundef %45, float noundef %3) #9, !dbg !1506
  %49 = fadd float %44, %48, !dbg !1507
  %50 = call float @BtlUtil_WrapAngle(float noundef %49) #9, !dbg !1508
  store float %50, ptr addrspace(271) %43, align 4, !dbg !1509
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 212, !dbg !1510
  store float 0.000000e+00, ptr addrspace(271) %51, align 4, !dbg !1511
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 216, !dbg !1512
  store float 0.000000e+00, ptr addrspace(271) %52, align 4, !dbg !1513
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1514
  ret void, !dbg !1515
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetDirection(ptr noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1516 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1533
    #dbg_assign(i1 poison, !1520, !DIExpression(), !1533, ptr %3, !DIExpression(), !1534)
    #dbg_value(ptr %0, !1518, !DIExpression(), !1534)
    #dbg_value(i32 %1, !1519, !DIExpression(), !1534)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1535
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1536
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1537
    #dbg_value(ptr addrspace(271) %5, !1521, !DIExpression(), !1534)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !1538
    #dbg_value(ptr addrspace(271) %6, !1522, !DIExpression(), !1534)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1539
  %8 = tail call float @Vec3_Length(ptr noundef %7) #9, !dbg !1541
  %9 = fcmp olt float %8, 0x3F50624DC0000000, !dbg !1542
  br i1 %9, label %10, label %18, !dbg !1543

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1544
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1544
  %13 = tail call float @Mathf_Sin(float noundef %12) #9, !dbg !1546
  store float %13, ptr addrspace(271) %6, align 4, !dbg !1547
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !1548
  store float 0.000000e+00, ptr addrspace(271) %14, align 4, !dbg !1549
  %15 = load float, ptr addrspace(271) %11, align 4, !dbg !1550
  %16 = tail call float @Mathf_Cos(float noundef %15) #9, !dbg !1551
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !1552
  store float %16, ptr addrspace(271) %17, align 4, !dbg !1553
  br label %18, !dbg !1554

18:                                               ; preds = %10, %2
  switch i32 %1, label %116 [
    i32 0, label %19
    i32 1, label %19
    i32 2, label %52
    i32 3, label %60
    i32 4, label %76
    i32 5, label %86
    i32 6, label %102
    i32 7, label %108
  ], !dbg !1555

19:                                               ; preds = %18, %18
  %20 = tail call i32 @BtlInput_IsHeld(ptr noundef %0, i32 noundef 240) #9, !dbg !1556
  %21 = icmp eq i32 %20, 0, !dbg !1557
  br i1 %21, label %51, label %22, !dbg !1558

22:                                               ; preds = %19
  %23 = tail call float @BtlInput_GetStickX(ptr noundef %0) #9, !dbg !1559
    #dbg_value(float %23, !1527, !DIExpression(), !1560)
  %24 = tail call float @BtlInput_GetStickY(ptr noundef %0) #9, !dbg !1561
    #dbg_value(float poison, !1531, !DIExpression(), !1560)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 1184, !dbg !1562
  %26 = load float, ptr %25, align 4, !dbg !1562
  %27 = fneg float %26, !dbg !1563
    #dbg_value(float %27, !1532, !DIExpression(), !1560)
  %28 = tail call float @Mathf_Cos(float noundef %27) #9, !dbg !1564
    #dbg_value(float %28, !1523, !DIExpression(), !1534)
  %29 = tail call float @Mathf_Sin(float noundef %27) #9, !dbg !1565
    #dbg_value(float %29, !1524, !DIExpression(), !1534)
  %30 = icmp eq i32 %1, 1, !dbg !1566
  br i1 %30, label %31, label %37, !dbg !1568

31:                                               ; preds = %22
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1569
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !1569
  %34 = tail call float @Mathf_Cos(float noundef %33) #9, !dbg !1571
    #dbg_value(float %34, !1525, !DIExpression(), !1534)
  %35 = load float, ptr addrspace(271) %32, align 4, !dbg !1572
  %36 = tail call float @Mathf_Sin(float noundef %35) #9, !dbg !1573
    #dbg_value(float %36, !1526, !DIExpression(), !1534)
  br label %37, !dbg !1574

37:                                               ; preds = %22, %31
  %38 = phi float [ %36, %31 ], [ 0.000000e+00, %22 ], !dbg !1575
  %39 = phi float [ %34, %31 ], [ 1.000000e+00, %22 ], !dbg !1575
    #dbg_value(float %39, !1525, !DIExpression(), !1534)
    #dbg_value(float %38, !1526, !DIExpression(), !1534)
  %40 = fmul float %23, %28, !dbg !1576
  %41 = fmul float %24, %29, !dbg !1577
  %42 = fadd float %40, %41, !dbg !1577
  %43 = fmul float %42, %39, !dbg !1578
  store float %43, ptr %3, align 4, !dbg !1579, !DIAssignID !1580
    #dbg_assign(float %43, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1580, ptr %3, !DIExpression(), !1534)
  %44 = fneg float %38, !dbg !1581
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1582
  store float %44, ptr %45, align 4, !dbg !1583, !DIAssignID !1584
    #dbg_assign(float %44, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1584, ptr %45, !DIExpression(), !1534)
  %46 = fmul float %23, %29, !dbg !1585
  %47 = fmul float %24, %28, !dbg !1586
  %48 = fsub float %46, %47, !dbg !1586
  %49 = fmul float %48, %39, !dbg !1587
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1588
  store float %49, ptr %50, align 4, !dbg !1589, !DIAssignID !1590
    #dbg_assign(float %49, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1590, ptr %50, !DIExpression(), !1534)
  br label %116, !dbg !1591

51:                                               ; preds = %19
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %7) #9, !dbg !1592
  br label %116

52:                                               ; preds = %18
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1594
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !1594
  %55 = tail call float @Mathf_Cos(float noundef %54) #9, !dbg !1595
    #dbg_value(float %55, !1523, !DIExpression(), !1534)
  %56 = load float, ptr addrspace(271) %53, align 4, !dbg !1596
  %57 = tail call float @Mathf_Sin(float noundef %56) #9, !dbg !1597
    #dbg_value(float %57, !1524, !DIExpression(), !1534)
  store float %57, ptr %3, align 4, !dbg !1598, !DIAssignID !1599
    #dbg_assign(float %57, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1599, ptr %3, !DIExpression(), !1534)
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1600
  store float %55, ptr %58, align 4, !dbg !1601, !DIAssignID !1602
    #dbg_assign(float %55, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1602, ptr %58, !DIExpression(), !1534)
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1603
  store float 0.000000e+00, ptr %59, align 4, !dbg !1604, !DIAssignID !1605
    #dbg_assign(float 0.000000e+00, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1605, ptr %59, !DIExpression(), !1534)
  br label %116, !dbg !1606

60:                                               ; preds = %18
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1607
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !1607
  %63 = tail call float @Mathf_Cos(float noundef %62) #9, !dbg !1608
    #dbg_value(float %63, !1525, !DIExpression(), !1534)
  %64 = load float, ptr addrspace(271) %61, align 4, !dbg !1609
  %65 = tail call float @Mathf_Sin(float noundef %64) #9, !dbg !1610
    #dbg_value(float %65, !1526, !DIExpression(), !1534)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1611
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !1611
  %68 = tail call float @Mathf_Cos(float noundef %67) #9, !dbg !1612
    #dbg_value(float %68, !1523, !DIExpression(), !1534)
  %69 = load float, ptr addrspace(271) %66, align 4, !dbg !1613
  %70 = tail call float @Mathf_Sin(float noundef %69) #9, !dbg !1614
    #dbg_value(float %70, !1524, !DIExpression(), !1534)
  %71 = fmul float %63, %70, !dbg !1615
  store float %71, ptr %3, align 4, !dbg !1616, !DIAssignID !1617
    #dbg_assign(float %71, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1617, ptr %3, !DIExpression(), !1534)
  %72 = fneg float %65, !dbg !1618
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1619
  store float %72, ptr %73, align 4, !dbg !1620, !DIAssignID !1621
    #dbg_assign(float %72, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1621, ptr %73, !DIExpression(), !1534)
  %74 = fmul float %63, %68, !dbg !1622
  %75 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1623
  store float %74, ptr %75, align 4, !dbg !1624, !DIAssignID !1625
    #dbg_assign(float %74, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1625, ptr %75, !DIExpression(), !1534)
  br label %116, !dbg !1626

76:                                               ; preds = %18
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1627
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !1627
  %79 = tail call float @Mathf_Cos(float noundef %78) #9, !dbg !1628
    #dbg_value(float %79, !1523, !DIExpression(), !1534)
  %80 = load float, ptr addrspace(271) %77, align 4, !dbg !1629
  %81 = tail call float @Mathf_Sin(float noundef %80) #9, !dbg !1630
    #dbg_value(float %81, !1524, !DIExpression(), !1534)
  %82 = fneg float %81, !dbg !1631
  store float %82, ptr %3, align 4, !dbg !1632, !DIAssignID !1633
    #dbg_assign(float %82, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1633, ptr %3, !DIExpression(), !1534)
  %83 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1634
  store float 0.000000e+00, ptr %83, align 4, !dbg !1635, !DIAssignID !1636
    #dbg_assign(float 0.000000e+00, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1636, ptr %83, !DIExpression(), !1534)
  %84 = fneg float %79, !dbg !1637
  %85 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1638
  store float %84, ptr %85, align 4, !dbg !1639, !DIAssignID !1640
    #dbg_assign(float %84, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1640, ptr %85, !DIExpression(), !1534)
  br label %116, !dbg !1641

86:                                               ; preds = %18
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 144, !dbg !1642
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !1642
  %89 = tail call float @Mathf_Cos(float noundef %88) #9, !dbg !1643
    #dbg_value(float %89, !1525, !DIExpression(), !1534)
  %90 = load float, ptr addrspace(271) %87, align 4, !dbg !1644
  %91 = tail call float @Mathf_Sin(float noundef %90) #9, !dbg !1645
    #dbg_value(float %91, !1526, !DIExpression(), !1534)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 148, !dbg !1646
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !1646
  %94 = tail call float @Mathf_Cos(float noundef %93) #9, !dbg !1647
    #dbg_value(float %94, !1523, !DIExpression(), !1534)
  %95 = load float, ptr addrspace(271) %92, align 4, !dbg !1648
  %96 = tail call float @Mathf_Sin(float noundef %95) #9, !dbg !1649
    #dbg_value(float %96, !1524, !DIExpression(), !1534)
  %97 = fneg float %89, !dbg !1650
  %98 = fmul float %96, %97, !dbg !1651
  store float %98, ptr %3, align 4, !dbg !1652, !DIAssignID !1653
    #dbg_assign(float %98, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1653, ptr %3, !DIExpression(), !1534)
  %99 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1654
  store float %91, ptr %99, align 4, !dbg !1655, !DIAssignID !1656
    #dbg_assign(float %91, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1656, ptr %99, !DIExpression(), !1534)
  %100 = fmul float %94, %97, !dbg !1657
  %101 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1658
  store float %100, ptr %101, align 4, !dbg !1659, !DIAssignID !1660
    #dbg_assign(float %100, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1660, ptr %101, !DIExpression(), !1534)
  br label %116, !dbg !1661

102:                                              ; preds = %18
  %103 = load float, ptr addrspace(271) %6, align 4, !dbg !1662
  store float %103, ptr %3, align 4, !dbg !1663, !DIAssignID !1664
    #dbg_assign(float %103, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1664, ptr %3, !DIExpression(), !1534)
  %104 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1665
  store float 0.000000e+00, ptr %104, align 4, !dbg !1666, !DIAssignID !1667
    #dbg_assign(float 0.000000e+00, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1667, ptr %104, !DIExpression(), !1534)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !1668
  %106 = load float, ptr addrspace(271) %105, align 4, !dbg !1669
  %107 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1670
  store float %106, ptr %107, align 4, !dbg !1671, !DIAssignID !1672
    #dbg_assign(float %106, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1672, ptr %107, !DIExpression(), !1534)
  br label %116, !dbg !1673

108:                                              ; preds = %18
  %109 = load float, ptr addrspace(271) %6, align 4, !dbg !1674
  store float %109, ptr %3, align 4, !dbg !1675, !DIAssignID !1676
    #dbg_assign(float %109, !1520, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1676, ptr %3, !DIExpression(), !1534)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 132, !dbg !1677
  %111 = load float, ptr addrspace(271) %110, align 4, !dbg !1678
  %112 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1679
  store float %111, ptr %112, align 4, !dbg !1680, !DIAssignID !1681
    #dbg_assign(float %111, !1520, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1681, ptr %112, !DIExpression(), !1534)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 136, !dbg !1682
  %114 = load float, ptr addrspace(271) %113, align 4, !dbg !1683
  %115 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1684
  store float %114, ptr %115, align 4, !dbg !1685, !DIAssignID !1686
    #dbg_assign(float %114, !1520, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1686, ptr %115, !DIExpression(), !1534)
  br label %116, !dbg !1687

116:                                              ; preds = %37, %51, %18, %108, %102, %86, %76, %60, %52
  call void @Vec3_Normalize(ptr noundef %7, ptr noundef nonnull %3) #9, !dbg !1688
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 140, !dbg !1689
  store float 0.000000e+00, ptr addrspace(271) %117, align 4, !dbg !1690
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1691
  ret void, !dbg !1692
}

; Function Attrs: noimplicitfloat
declare !dbg !1693 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_Advance(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !1694 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1701
    #dbg_assign(i1 poison, !1699, !DIExpression(), !1701, ptr %4, !DIExpression(), !1702)
    #dbg_value(ptr %0, !1696, !DIExpression(), !1702)
    #dbg_value(float %1, !1697, !DIExpression(), !1702)
    #dbg_value(float %2, !1698, !DIExpression(), !1702)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1703
  %5 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1704
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1705
    #dbg_value(ptr addrspace(271) %6, !1700, !DIExpression(), !1702)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !1706
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1706
  %9 = tail call float @BtlUtil_ApproachF(float noundef %8, float noundef %1, float noundef %2) #9, !dbg !1707
  store float %9, ptr addrspace(271) %7, align 4, !dbg !1708
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 128, !dbg !1709
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1710
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef %11, float noundef %9) #9, !dbg !1711
  call void @Vec4_Add(ptr noundef %5, ptr noundef %5, ptr noundef nonnull %4) #9, !dbg !1712
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1713
  store float 1.000000e+00, ptr addrspace(271) %12, align 4, !dbg !1714
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1715
  ret void, !dbg !1716
}

; Function Attrs: noimplicitfloat
declare !dbg !1717 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1720 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_Step(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5) local_unnamed_addr #3 !dbg !1721 {
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1731
    #dbg_value(ptr %0, !1725, !DIExpression(), !1732)
    #dbg_value(i32 %1, !1726, !DIExpression(), !1732)
    #dbg_value(i32 %2, !1727, !DIExpression(), !1732)
    #dbg_value(i32 %3, !1728, !DIExpression(), !1732)
    #dbg_value(float %4, !1729, !DIExpression(), !1732)
    #dbg_value(float %5, !1730, !DIExpression(), !1732)
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef %1, float noundef 0x400921FB40000000) #11, !dbg !1733
  tail call void @BtlMove_TurnPitch(ptr noundef %0, i32 noundef %2, float noundef 0x400921FB40000000) #11, !dbg !1734
  tail call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FE41B2F40000000, float noundef 0x3FD3333320000000) #11, !dbg !1735
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef %3) #11, !dbg !1736
    #dbg_assign(i1 poison, !1699, !DIExpression(), !1731, ptr %7, !DIExpression(), !1737)
    #dbg_value(ptr %0, !1696, !DIExpression(), !1737)
    #dbg_value(float %4, !1697, !DIExpression(), !1737)
    #dbg_value(float %5, !1698, !DIExpression(), !1737)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1739
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1740
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1741
    #dbg_value(ptr addrspace(271) %9, !1700, !DIExpression(), !1737)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 152, !dbg !1742
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !1742
  %12 = tail call float @BtlUtil_ApproachF(float noundef %11, float noundef %4, float noundef %5) #9, !dbg !1743
  store float %12, ptr addrspace(271) %10, align 4, !dbg !1744
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 128, !dbg !1745
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1746
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef %14, float noundef %12) #9, !dbg !1747
  call void @Vec4_Add(ptr noundef %8, ptr noundef %8, ptr noundef nonnull %7) #9, !dbg !1748
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1749
  store float 1.000000e+00, ptr addrspace(271) %15, align 4, !dbg !1750
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1751
  ret void, !dbg !1752
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_WarpAheadOfOpponent(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !1753 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1769
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1769, ptr %3, !DIExpression(), !1770)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1771
    #dbg_assign(i1 poison, !1758, !DIExpression(), !1771, ptr %4, !DIExpression(), !1770)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1772
    #dbg_assign(i1 poison, !1759, !DIExpression(), !1772, ptr %5, !DIExpression(), !1770)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1773
    #dbg_assign(i1 poison, !1760, !DIExpression(), !1773, ptr %6, !DIExpression(), !1770)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1774
    #dbg_assign(i1 poison, !1761, !DIExpression(), !1774, ptr %7, !DIExpression(), !1770)
    #dbg_value(ptr %0, !1755, !DIExpression(), !1770)
    #dbg_value(float %1, !1756, !DIExpression(), !1770)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1775
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1776
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1777
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1778
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !1779
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1780
    #dbg_value(ptr addrspace(271) poison, !1762, !DIExpression(), !1770)
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !1781
  %10 = icmp eq i32 %9, 0, !dbg !1782
  br i1 %10, label %56, label %11, !dbg !1783

11:                                               ; preds = %2
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %8) #9, !dbg !1784
    #dbg_value(float 0x401284BD80000000, !1763, !DIExpression(), !1785)
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !1786
  %12 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !1787
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1788
  %14 = load float, ptr %13, align 4, !dbg !1789
  %15 = fadd float %12, %14, !dbg !1790
  store float %15, ptr %13, align 4, !dbg !1791, !DIAssignID !1792
    #dbg_assign(float %15, !1757, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1792, ptr %13, !DIExpression(), !1770)
  call void @BtlOpp_GetPoseVec30(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !1793
  %16 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !1794
  %17 = fcmp olt float %16, 0x401284BD80000000, !dbg !1796
  br i1 %17, label %18, label %29, !dbg !1797

18:                                               ; preds = %11
  call void @BtlOpp_GetTargetRot(ptr noundef %0, ptr noundef nonnull %7) #9, !dbg !1798
  %19 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1800
  %20 = load float, ptr %19, align 4, !dbg !1800
  %21 = call float @Mathf_Sin(float noundef %20) #9, !dbg !1801
  %22 = fmul float %21, 0xC01284BD80000000, !dbg !1802
  store float %22, ptr %4, align 4, !dbg !1803, !DIAssignID !1804
    #dbg_assign(float %22, !1758, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1804, ptr %4, !DIExpression(), !1770)
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1805
  store float 0.000000e+00, ptr %23, align 4, !dbg !1806, !DIAssignID !1807
    #dbg_assign(float 0.000000e+00, !1758, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1807, ptr %23, !DIExpression(), !1770)
  %24 = load float, ptr %19, align 4, !dbg !1808
  %25 = call float @Mathf_Cos(float noundef %24) #9, !dbg !1809
  %26 = fmul float %25, 0xC01284BD80000000, !dbg !1810
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1811
  store float %26, ptr %27, align 4, !dbg !1812, !DIAssignID !1813
    #dbg_assign(float %26, !1758, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1813, ptr %27, !DIExpression(), !1770)
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1814
  store float 0.000000e+00, ptr %28, align 4, !dbg !1815, !DIAssignID !1816
    #dbg_assign(float 0.000000e+00, !1758, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1816, ptr %28, !DIExpression(), !1770)
  br label %29, !dbg !1817

29:                                               ; preds = %18, %11
  call void @Vec4_Scale(ptr noundef nonnull %6, ptr noundef nonnull %4, float noundef %1) #9, !dbg !1818
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !1819
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %4) #9, !dbg !1820
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1821
  %31 = load i32, ptr %30, align 4, !dbg !1821
  %32 = call float @BtlCharApi_GetRadius(i32 noundef %31) #9, !dbg !1822
  %33 = call float @BtlOpp_GetRadius(ptr noundef %0) #9, !dbg !1823
    #dbg_value(float poison, !1766, !DIExpression(), !1785)
  %34 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %6) #9, !dbg !1824
    #dbg_value(float %34, !1767, !DIExpression(), !1785)
  %35 = fcmp ogt float %34, 0x3F1A36E2E0000000, !dbg !1825
  br i1 %35, label %36, label %44, !dbg !1827

36:                                               ; preds = %29
  %37 = fadd float %32, %33, !dbg !1828
    #dbg_value(float %37, !1766, !DIExpression(), !1785)
  %38 = fdiv float %37, %34, !dbg !1829
    #dbg_value(float %38, !1767, !DIExpression(), !1785)
  %39 = load float, ptr %6, align 4, !dbg !1831
  %40 = fmul float %38, %39, !dbg !1832
  store float %40, ptr %6, align 4, !dbg !1833, !DIAssignID !1834
    #dbg_assign(float %40, !1760, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1834, ptr %6, !DIExpression(), !1770)
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1835
  %42 = load float, ptr %41, align 4, !dbg !1836
  %43 = fmul float %38, %42, !dbg !1837
  store float %43, ptr %41, align 4, !dbg !1838, !DIAssignID !1839
    #dbg_assign(float %43, !1760, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1839, ptr %41, !DIExpression(), !1770)
  br label %44, !dbg !1840

44:                                               ; preds = %36, %29
  call void @Vec4_Add(ptr noundef %8, ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !1841
  %45 = call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #9, !dbg !1842
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 4000, !dbg !1843
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !1843
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 16, !dbg !1844
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !1845
    #dbg_value(float %49, !1766, !DIExpression(), !1785)
  %50 = call float @BtlStage_GetInnerRadius() #9, !dbg !1846
  %51 = fsub float %50, %49, !dbg !1847
    #dbg_value(float %51, !1766, !DIExpression(), !1785)
  %52 = call float @BtlUtil_LengthXZ(ptr noundef %8) #9, !dbg !1848
    #dbg_value(float %52, !1768, !DIExpression(), !1785)
  %53 = fcmp olt float %51, %52, !dbg !1849
  br i1 %53, label %54, label %56, !dbg !1851

54:                                               ; preds = %44
  %55 = fdiv float %51, %52, !dbg !1852
  call void @Vec4_Scale(ptr noundef %8, ptr noundef %8, float noundef %55) #9, !dbg !1854
  br label %56, !dbg !1855

56:                                               ; preds = %44, %54, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !1856
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1856
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1856
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1856
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1856
  ret void, !dbg !1857
}

; Function Attrs: noimplicitfloat
declare !dbg !1858 dso_local void @BtlOpp_GetTargetPos(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1859 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !1860 dso_local float @BtlStage_GetInnerRadius() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_WarpBehindOpponent(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !1863 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1878
    #dbg_assign(i1 poison, !1867, !DIExpression(), !1878, ptr %3, !DIExpression(), !1879)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1880
    #dbg_assign(i1 poison, !1868, !DIExpression(), !1880, ptr %4, !DIExpression(), !1879)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1881
    #dbg_assign(i1 poison, !1869, !DIExpression(), !1881, ptr %5, !DIExpression(), !1879)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1882
    #dbg_assign(i1 poison, !1870, !DIExpression(), !1882, ptr %6, !DIExpression(), !1879)
    #dbg_value(ptr %0, !1865, !DIExpression(), !1879)
    #dbg_value(float %1, !1866, !DIExpression(), !1879)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1883
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1884
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1885
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1886
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !1887
  %8 = icmp eq i32 %7, 0, !dbg !1888
  br i1 %8, label %29, label %9, !dbg !1889

9:                                                ; preds = %2
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !1890
  call void @BtlOpp_GetTargetRot(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !1891
  call void @BtlOpp_GetPoseVec30(ptr noundef %0, ptr noundef nonnull %5) #9, !dbg !1892
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %5) #9, !dbg !1893
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1894
  %11 = load i32, ptr %10, align 4, !dbg !1894
  %12 = call float @BtlCharApi_GetRadius(i32 noundef %11) #9, !dbg !1895
  %13 = call float @BtlOpp_GetRadius(ptr noundef %0) #9, !dbg !1896
  %14 = fadd float %12, %13, !dbg !1897
    #dbg_value(float %14, !1871, !DIExpression(), !1898)
  %15 = fadd float %1, %14, !dbg !1899
    #dbg_value(float %15, !1871, !DIExpression(), !1898)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1900
  %17 = load float, ptr %16, align 4, !dbg !1900
  %18 = call float @Mathf_Sin(float noundef %17) #9, !dbg !1901
  %19 = fneg float %18, !dbg !1902
  %20 = fmul float %15, %19, !dbg !1903
  store float %20, ptr %6, align 4, !dbg !1904, !DIAssignID !1905
    #dbg_assign(float %20, !1870, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1905, ptr %6, !DIExpression(), !1879)
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1906
  store float 0.000000e+00, ptr %21, align 4, !dbg !1907, !DIAssignID !1908
    #dbg_assign(float 0.000000e+00, !1870, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1908, ptr %21, !DIExpression(), !1879)
  %22 = load float, ptr %16, align 4, !dbg !1909
  %23 = call float @Mathf_Cos(float noundef %22) #9, !dbg !1910
  %24 = fneg float %23, !dbg !1911
  %25 = fmul float %15, %24, !dbg !1912
  %26 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1913
  store float %25, ptr %26, align 4, !dbg !1914, !DIAssignID !1915
    #dbg_assign(float %25, !1870, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1915, ptr %26, !DIExpression(), !1879)
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1916
  store float 0.000000e+00, ptr %27, align 4, !dbg !1917, !DIAssignID !1918
    #dbg_assign(float 0.000000e+00, !1870, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1918, ptr %27, !DIExpression(), !1879)
    #dbg_value(ptr %6, !1874, !DIExpression(), !1919)
    #dbg_value(ptr %3, !1876, !DIExpression(), !1919)
  %28 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1920
    #dbg_value(ptr %28, !1877, !DIExpression(), !1919)
  call void @Vec4_Add(ptr noundef %28, ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !1921
  br label %29, !dbg !1922

29:                                               ; preds = %9, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1923
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1923
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1923
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1923
  ret void, !dbg !1924
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_WarpInFrontOfOpponent(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !1925 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1940
    #dbg_assign(i1 poison, !1929, !DIExpression(), !1940, ptr %3, !DIExpression(), !1941)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1942
    #dbg_assign(i1 poison, !1930, !DIExpression(), !1942, ptr %4, !DIExpression(), !1941)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1943
    #dbg_assign(i1 poison, !1931, !DIExpression(), !1943, ptr %5, !DIExpression(), !1941)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1944
    #dbg_assign(i1 poison, !1932, !DIExpression(), !1944, ptr %6, !DIExpression(), !1941)
    #dbg_value(ptr %0, !1927, !DIExpression(), !1941)
    #dbg_value(float %1, !1928, !DIExpression(), !1941)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1945
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1946
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1947
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !1948
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !1949
  %8 = icmp eq i32 %7, 0, !dbg !1950
  br i1 %8, label %27, label %9, !dbg !1951

9:                                                ; preds = %2
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !1952
  call void @BtlOpp_GetTargetRot(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !1953
  call void @BtlOpp_GetPoseVec30(ptr noundef %0, ptr noundef nonnull %5) #9, !dbg !1954
  call void @Vec4_Add(ptr noundef nonnull %3, ptr noundef nonnull %3, ptr noundef nonnull %5) #9, !dbg !1955
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1956
  %11 = load i32, ptr %10, align 4, !dbg !1956
  %12 = call float @BtlCharApi_GetRadius(i32 noundef %11) #9, !dbg !1957
  %13 = call float @BtlOpp_GetRadius(ptr noundef %0) #9, !dbg !1958
  %14 = fadd float %12, %13, !dbg !1959
    #dbg_value(float %14, !1933, !DIExpression(), !1960)
  %15 = fadd float %1, %14, !dbg !1961
    #dbg_value(float %15, !1933, !DIExpression(), !1960)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1962
  %17 = load float, ptr %16, align 4, !dbg !1962
  %18 = call float @Mathf_Sin(float noundef %17) #9, !dbg !1963
  %19 = fmul float %18, %15, !dbg !1964
  store float %19, ptr %6, align 4, !dbg !1965, !DIAssignID !1966
    #dbg_assign(float %19, !1932, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1966, ptr %6, !DIExpression(), !1941)
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1967
  store float 0.000000e+00, ptr %20, align 4, !dbg !1968, !DIAssignID !1969
    #dbg_assign(float 0.000000e+00, !1932, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1969, ptr %20, !DIExpression(), !1941)
  %21 = load float, ptr %16, align 4, !dbg !1970
  %22 = call float @Mathf_Cos(float noundef %21) #9, !dbg !1971
  %23 = fmul float %15, %22, !dbg !1972
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !1973
  store float %23, ptr %24, align 4, !dbg !1974, !DIAssignID !1975
    #dbg_assign(float %23, !1932, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1975, ptr %24, !DIExpression(), !1941)
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1976
  store float 0.000000e+00, ptr %25, align 4, !dbg !1977, !DIAssignID !1978
    #dbg_assign(float 0.000000e+00, !1932, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1978, ptr %25, !DIExpression(), !1941)
    #dbg_value(ptr %6, !1936, !DIExpression(), !1979)
    #dbg_value(ptr %3, !1938, !DIExpression(), !1979)
  %26 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1980
    #dbg_value(ptr %26, !1939, !DIExpression(), !1979)
  call void @Vec4_Add(ptr noundef %26, ptr noundef nonnull %3, ptr noundef nonnull %6) #9, !dbg !1981
  br label %27, !dbg !1982

27:                                               ; preds = %9, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1983
  ret void, !dbg !1984
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SnapToOpponent(ptr noundef %0) local_unnamed_addr #3 !dbg !1985 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1992
    #dbg_assign(i1 poison, !1988, !DIExpression(), !1992, ptr %2, !DIExpression(), !1993)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1994
    #dbg_assign(i1 poison, !1989, !DIExpression(), !1994, ptr %3, !DIExpression(), !1993)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1995
    #dbg_assign(i1 poison, !1990, !DIExpression(), !1995, ptr %4, !DIExpression(), !1993)
    #dbg_value(ptr %0, !1987, !DIExpression(), !1993)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !1996
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1997
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1998
  %5 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !1999
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2000
    #dbg_value(ptr addrspace(271) %6, !1991, !DIExpression(), !1993)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2001
  %8 = load i32, ptr %7, align 4, !dbg !2001
  call void @BtlCharApi_GetBodyPos(i32 noundef %8, ptr noundef nonnull %2) #9, !dbg !2002
  call void @BtlOpp_GetObjVecFA0(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !2003
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %3, ptr noundef nonnull %2) #9, !dbg !2004
  call void @Vec4_Add(ptr noundef %5, ptr noundef %5, ptr noundef nonnull %4) #9, !dbg !2005
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 152, !dbg !2006
  store float 0.000000e+00, ptr addrspace(271) %9, align 4, !dbg !2007
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 156, !dbg !2008
  store float 0.000000e+00, ptr addrspace(271) %10, align 4, !dbg !2009
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !2010
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2011
  call void @Vec4_SetZero(ptr noundef %12) #9, !dbg !2012
  call void @BtlChar_SetUnk1310(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !2013
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 63) #9, !dbg !2014
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 36) #9, !dbg !2015
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2016
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2016
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2016
  ret void, !dbg !2017
}

; Function Attrs: noimplicitfloat
declare !dbg !2018 dso_local void @BtlCharApi_GetBodyPos(i32 noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2021 dso_local void @BtlOpp_GetObjVecFA0(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2022 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2025 dso_local void @BtlChar_SetUnk1310(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2026 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_CircleOpponent(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #3 !dbg !2027 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2063
    #dbg_assign(i1 poison, !2036, !DIExpression(), !2063, ptr %6, !DIExpression(), !2064)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !2065
    #dbg_assign(i1 poison, !2037, !DIExpression(), !2065, ptr %7, !DIExpression(), !2064)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !2066
    #dbg_assign(i1 poison, !2038, !DIExpression(), !2066, ptr %8, !DIExpression(), !2064)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !2067
    #dbg_assign(i1 poison, !2039, !DIExpression(), !2067, ptr %9, !DIExpression(), !2064)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !2068
    #dbg_assign(i1 poison, !2040, !DIExpression(), !2068, ptr %10, !DIExpression(), !2064)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !2069
    #dbg_assign(i1 poison, !2041, !DIExpression(), !2069, ptr %11, !DIExpression(), !2064)
    #dbg_value(ptr %0, !2031, !DIExpression(), !2064)
    #dbg_value(i32 %1, !2032, !DIExpression(), !2064)
    #dbg_value(i32 %2, !2033, !DIExpression(), !2064)
    #dbg_value(float %3, !2034, !DIExpression(), !2064)
    #dbg_value(float %4, !2035, !DIExpression(), !2064)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2070
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2071
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !2072
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !2073
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !2074
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !2075
    #dbg_value(i32 0, !2042, !DIExpression(), !2064)
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2076
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2077
    #dbg_value(ptr addrspace(271) %13, !2043, !DIExpression(), !2064)
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %7) #9, !dbg !2078
  %14 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !2079
  %15 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2080
  %16 = load float, ptr %15, align 4, !dbg !2081
  %17 = fadd float %14, %16, !dbg !2082
  store float %17, ptr %15, align 4, !dbg !2083, !DIAssignID !2084
    #dbg_assign(float %17, !2037, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2084, ptr %15, !DIExpression(), !2064)
    #dbg_value(float 2.000000e+02, !2044, !DIExpression(), !2064)
    #dbg_value(float 0.000000e+00, !2045, !DIExpression(), !2064)
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %7, ptr noundef %12) #9, !dbg !2085
  %18 = load float, ptr %8, align 4, !dbg !2086
  %19 = call float @llvm.fabs.f32(float %18), !dbg !2088
  %20 = fcmp ogt float %19, 0x3F847AE140000000, !dbg !2089
  %21 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %22 = load float, ptr %21, align 4, !dbg !2090
  %23 = call float @llvm.fabs.f32(float %22)
  %24 = fcmp ogt float %23, 0x3F847AE140000000
  %25 = select i1 %20, i1 true, i1 %24, !dbg !2091
  br i1 %25, label %26, label %37, !dbg !2091

26:                                               ; preds = %5
  %27 = call float @Port_atan2f(float noundef %18, float noundef %22) #9, !dbg !2092
  %28 = fsub float %3, %27, !dbg !2094
  %29 = call float @BtlUtil_WrapAngle(float noundef %28) #9, !dbg !2095
    #dbg_value(float %29, !2045, !DIExpression(), !2064)
  %30 = call float @llvm.fabs.f32(float %29), !dbg !2096
    #dbg_value(float %30, !2045, !DIExpression(), !2064)
    #dbg_value(float 1.000000e+00, !2046, !DIExpression(), !2064)
  %31 = fcmp olt float %30, 0x3FF921FB40000000, !dbg !2097
  br i1 %31, label %32, label %37, !dbg !2099

32:                                               ; preds = %26
    #dbg_value(float 0.000000e+00, !2046, !DIExpression(), !2064)
  %33 = fcmp ogt float %30, 0x3FD41B2F40000000, !dbg !2100
  br i1 %33, label %34, label %37, !dbg !2103

34:                                               ; preds = %32
  %35 = fadd float %30, 0xBFD41B2F40000000, !dbg !2104
  %36 = call float @Mathf_Sin(float noundef %35) #9, !dbg !2106
    #dbg_value(float %36, !2046, !DIExpression(), !2064)
  br label %37, !dbg !2107

37:                                               ; preds = %5, %32, %34, %26
  %38 = phi float [ %30, %34 ], [ %30, %32 ], [ %30, %26 ], [ 0.000000e+00, %5 ]
  %39 = phi float [ %36, %34 ], [ 0.000000e+00, %32 ], [ 1.000000e+00, %26 ], [ 0.000000e+00, %5 ], !dbg !2064
    #dbg_value(float %39, !2046, !DIExpression(), !2064)
  %40 = fmul float %38, 2.000000e+02, !dbg !2108
  %41 = fdiv float %40, %4, !dbg !2109
    #dbg_value(float %41, !2047, !DIExpression(), !2064)
  %42 = icmp eq i32 %2, 0, !dbg !2110
  br i1 %42, label %59, label %43, !dbg !2111

43:                                               ; preds = %37
  call void @BtlOpp_GetVelocity(ptr noundef %0, ptr noundef nonnull %9) #9, !dbg !2112
  %44 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %9) #9, !dbg !2113
  %45 = fcmp ogt float %44, 0x3FB7B425C0000000, !dbg !2114
  br i1 %45, label %46, label %59, !dbg !2115

46:                                               ; preds = %43
  %47 = load float, ptr %9, align 4, !dbg !2116
  %48 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2117
  %49 = load float, ptr %48, align 4, !dbg !2117
  %50 = call float @Port_atan2f(float noundef %47, float noundef %49) #9, !dbg !2118
  %51 = fsub float %3, %50, !dbg !2119
  %52 = call float @BtlUtil_WrapAngle(float noundef %51) #9, !dbg !2120
  %53 = call float @llvm.fabs.f32(float %52), !dbg !2121
  %54 = fadd float %53, 0xBFF921FB40000000, !dbg !2122
  %55 = fdiv float %54, 0x3FF921FB40000000, !dbg !2123
    #dbg_value(float %55, !2049, !DIExpression(), !2124)
  %56 = fcmp ogt float %55, 0.000000e+00, !dbg !2125
  br i1 %56, label %57, label %59, !dbg !2127

57:                                               ; preds = %46
  %58 = fmul float %41, %55, !dbg !2128
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %9, float noundef %58) #9, !dbg !2130
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %7, ptr noundef nonnull %9) #9, !dbg !2131
  br label %59, !dbg !2132

59:                                               ; preds = %46, %57, %43, %37
  %60 = icmp eq i32 %1, 0, !dbg !2133
  %61 = fneg float %38
  %62 = select i1 %60, float %61, float %38, !dbg !2135
    #dbg_value(float %62, !2045, !DIExpression(), !2064)
  %63 = fmul float %62, 5.000000e-01, !dbg !2136
  %64 = fadd float %3, 0x400921FB40000000, !dbg !2137
  %65 = call float @BtlUtil_WrapAngle(float noundef %64) #9, !dbg !2138
  %66 = fadd float %63, %65, !dbg !2139
  %67 = call float @BtlUtil_WrapAngle(float noundef %66) #9, !dbg !2140
    #dbg_value(float %67, !2048, !DIExpression(), !2064)
  %68 = call float @Mathf_Sin(float noundef %67) #9, !dbg !2141
  %69 = fmul float %68, 2.000000e+02, !dbg !2142
  %70 = fmul float %39, %69, !dbg !2143
  store float %70, ptr %6, align 4, !dbg !2144, !DIAssignID !2145
    #dbg_assign(float %70, !2036, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2145, ptr %6, !DIExpression(), !2064)
  %71 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2146
  store float 0.000000e+00, ptr %71, align 4, !dbg !2147, !DIAssignID !2148
    #dbg_assign(float 0.000000e+00, !2036, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2148, ptr %71, !DIExpression(), !2064)
  %72 = call float @Mathf_Cos(float noundef %67) #9, !dbg !2149
  %73 = fmul float %72, 2.000000e+02, !dbg !2150
  %74 = fmul float %39, %73, !dbg !2151
  %75 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !2152
  store float %74, ptr %75, align 4, !dbg !2153, !DIAssignID !2154
    #dbg_assign(float %74, !2036, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2154, ptr %75, !DIExpression(), !2064)
  call void @Vec4_Add(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !2155
  %76 = call float @BtlStage_GetInnerRadius() #9, !dbg !2156
    #dbg_value(float %76, !2054, !DIExpression(), !2157)
    #dbg_value(ptr %6, !2057, !DIExpression(), !2157)
    #dbg_value(ptr %7, !2058, !DIExpression(), !2157)
    #dbg_value(ptr %10, !2059, !DIExpression(), !2157)
  %77 = call i32 @BtlMove_ClipToRadius(ptr noundef nonnull %10, ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %76) #11, !dbg !2158
  %78 = icmp eq i32 %77, 0, !dbg !2159
  br i1 %78, label %80, label %79, !dbg !2160

79:                                               ; preds = %59
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %10) #9, !dbg !2161
  br label %80, !dbg !2163

80:                                               ; preds = %79, %59
  call void @BtlMove_TurnToPoint(ptr noundef %0, ptr noundef nonnull %6, float noundef 0x400921FB40000000, float noundef 0x400921FB40000000) #11, !dbg !2164
  call void @BtlMove_TurnModelYaw(ptr noundef %0, float noundef 0x3FF921FB40000000, float noundef 5.000000e-01) #11, !dbg !2165
  call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 3) #11, !dbg !2166
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 152, !dbg !2167
  store float %4, ptr addrspace(271) %81, align 4, !dbg !2168
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef nonnull %6, ptr noundef %12) #9, !dbg !2169
    #dbg_value(float 0.000000e+00, !2060, !DIExpression(), !2170)
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !2171
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2172
  %84 = call float @Vec3_Dot(ptr noundef nonnull %10, ptr noundef %83) #9, !dbg !2173
    #dbg_value(float %84, !2062, !DIExpression(), !2170)
  %85 = call float @BtlUtil_MaxF(float noundef %84, float noundef 0.000000e+00) #9, !dbg !2174
    #dbg_value(float %85, !2048, !DIExpression(), !2064)
  %86 = load float, ptr addrspace(271) %81, align 4, !dbg !2175
  %87 = fcmp olt float %85, %86, !dbg !2177
  br i1 %87, label %88, label %89, !dbg !2178

88:                                               ; preds = %80
  store float %85, ptr addrspace(271) %81, align 4, !dbg !2179
    #dbg_value(i32 1, !2042, !DIExpression(), !2064)
  br label %89, !dbg !2181

89:                                               ; preds = %88, %80
  %90 = phi float [ %85, %88 ], [ %86, %80 ], !dbg !2182
  %91 = phi i32 [ 1, %88 ], [ 0, %80 ], !dbg !2064
    #dbg_value(i32 %91, !2042, !DIExpression(), !2064)
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef %83, float noundef %90) #9, !dbg !2183
  call void @Vec4_Add(ptr noundef %12, ptr noundef %12, ptr noundef nonnull %11) #9, !dbg !2184
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !2185
  store float 1.000000e+00, ptr addrspace(271) %92, align 4, !dbg !2186
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2187
  ret i32 %91, !dbg !2188
}

; Function Attrs: noimplicitfloat
declare !dbg !2189 dso_local void @BtlOpp_GetVelocity(ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2190 dso_local float @BtlUtil_MaxF(float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_CalcApproachPoint(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6) local_unnamed_addr #3 !dbg !2191 {
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !2263
    #dbg_assign(i1 poison, !2202, !DIExpression(), !2263, ptr %8, !DIExpression(), !2264)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !2265
    #dbg_assign(i1 poison, !2203, !DIExpression(), !2265, ptr %9, !DIExpression(), !2264)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !2266
    #dbg_assign(i1 poison, !2204, !DIExpression(), !2266, ptr %10, !DIExpression(), !2264)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !2267
    #dbg_assign(i1 poison, !2205, !DIExpression(), !2267, ptr %11, !DIExpression(), !2264)
  %12 = alloca %struct.BtlMoveSeg, align 4, !DIAssignID !2268
    #dbg_assign(i1 poison, !2206, !DIExpression(), !2268, ptr %12, !DIExpression(), !2264)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !2269
    #dbg_assign(i1 poison, !2212, !DIExpression(), !2269, ptr %13, !DIExpression(), !2264)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !2270
    #dbg_assign(i1 poison, !2213, !DIExpression(), !2270, ptr %14, !DIExpression(), !2264)
    #dbg_value(ptr %0, !2195, !DIExpression(), !2264)
    #dbg_value(ptr %1, !2196, !DIExpression(), !2264)
    #dbg_value(ptr %2, !2197, !DIExpression(), !2264)
    #dbg_value(float %3, !2198, !DIExpression(), !2264)
    #dbg_value(float %4, !2199, !DIExpression(), !2264)
    #dbg_value(float %5, !2200, !DIExpression(), !2264)
    #dbg_value(float %6, !2201, !DIExpression(), !2264)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !2271
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !2272
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !2273
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !2274
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !2275
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !2276
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !2277
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %8) #9, !dbg !2278
  call void @BtlOpp_GetVelocity(ptr noundef %0, ptr noundef nonnull %10) #9, !dbg !2279
  call void @Vec4_Scale(ptr noundef nonnull %10, ptr noundef nonnull %10, float noundef %6) #9, !dbg !2280
  call void @Vec4_Add(ptr noundef nonnull %9, ptr noundef nonnull %8, ptr noundef nonnull %10) #9, !dbg !2281
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2282
  %16 = load i32, ptr %15, align 4, !dbg !2282
  %17 = call float @BtlCharApi_GetHeight(i32 noundef %16) #9, !dbg !2283
    #dbg_value(float %17, !2214, !DIExpression(), !2264)
  %18 = call float @BtlOpp_GetHeight(ptr noundef %0) #9, !dbg !2284
    #dbg_value(float %18, !2215, !DIExpression(), !2264)
  %19 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !2285
  %20 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2286
  %21 = load float, ptr %20, align 4, !dbg !2287
  %22 = fadd float %19, %21, !dbg !2288
  store float %22, ptr %20, align 4, !dbg !2289, !DIAssignID !2290
    #dbg_assign(float %22, !2203, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2290, ptr %20, !DIExpression(), !2264)
  call void @ColSeg_Set(ptr noundef nonnull %12, ptr noundef nonnull %8, ptr noundef nonnull %9) #9, !dbg !2291
  %23 = call i32 @StgCol_TraceSegment(ptr noundef nonnull %12) #9, !dbg !2292
  %24 = icmp eq i32 %23, 0, !dbg !2293
  br i1 %24, label %45, label %25, !dbg !2294

25:                                               ; preds = %7
  call void @StgCol_GetHitPos(ptr noundef nonnull %13) #9, !dbg !2295
  call void @Vec4_Sub(ptr noundef nonnull %14, ptr noundef nonnull %9, ptr noundef nonnull %13) #9, !dbg !2296
  %26 = call float @Vec3_Length(ptr noundef nonnull %14) #9, !dbg !2297
    #dbg_value(float %26, !2219, !DIExpression(), !2298)
  %27 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %14) #9, !dbg !2299
    #dbg_value(float %27, !2222, !DIExpression(), !2298)
  %28 = fcmp ogt float %27, 0x3F50624DC0000000, !dbg !2300
  br i1 %28, label %29, label %42, !dbg !2302

29:                                               ; preds = %25
  %30 = fdiv float %26, %27, !dbg !2303
    #dbg_value(float %30, !2222, !DIExpression(), !2298)
  %31 = load float, ptr %13, align 4, !dbg !2305
  %32 = load float, ptr %14, align 4, !dbg !2306
  %33 = fmul float %30, %32, !dbg !2307
  %34 = fadd float %31, %33, !dbg !2308
  store float %34, ptr %9, align 4, !dbg !2309, !DIAssignID !2310
    #dbg_assign(float %34, !2203, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2310, ptr %9, !DIExpression(), !2264)
  %35 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !2311
  %36 = load float, ptr %35, align 4, !dbg !2311
  %37 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !2312
  %38 = load float, ptr %37, align 4, !dbg !2312
  %39 = fmul float %30, %38, !dbg !2313
  %40 = fadd float %36, %39, !dbg !2314
  %41 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2315
  store float %40, ptr %41, align 4, !dbg !2316, !DIAssignID !2317
    #dbg_assign(float %40, !2203, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2317, ptr %41, !DIExpression(), !2264)
  br label %42, !dbg !2318

42:                                               ; preds = %29, %25
  %43 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !2319
  %44 = load float, ptr %43, align 4, !dbg !2320
  store float %44, ptr %20, align 4, !dbg !2321, !DIAssignID !2322
    #dbg_assign(float %44, !2203, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2322, ptr %20, !DIExpression(), !2264)
  br label %45, !dbg !2323

45:                                               ; preds = %42, %7
  %46 = call float @BtlStage_GetTop() #9, !dbg !2324
  %47 = fmul float %18, 5.000000e-01, !dbg !2325
  %48 = fadd float %47, %46, !dbg !2326
    #dbg_value(float %48, !2216, !DIExpression(), !2264)
  %49 = load float, ptr %20, align 4, !dbg !2327
  %50 = fcmp olt float %49, %48, !dbg !2329
  br i1 %50, label %51, label %52, !dbg !2330

51:                                               ; preds = %45
  store float %48, ptr %20, align 4, !dbg !2331, !DIAssignID !2333
    #dbg_assign(float %48, !2203, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2333, ptr %20, !DIExpression(), !2264)
  br label %52, !dbg !2334

52:                                               ; preds = %51, %45
  %53 = call float @BtlStage_GetBottom() #9, !dbg !2335
  %54 = fadd float %47, %53, !dbg !2336
    #dbg_value(float %54, !2217, !DIExpression(), !2264)
  %55 = load float, ptr %20, align 4, !dbg !2337
  %56 = fcmp olt float %54, %55, !dbg !2338
  br i1 %56, label %57, label %89, !dbg !2339

57:                                               ; preds = %52
  call void @Vec4_Sub(ptr noundef nonnull %13, ptr noundef nonnull %9, ptr noundef nonnull %8) #9, !dbg !2340
  %58 = call float @Vec3_Length(ptr noundef nonnull %13) #9, !dbg !2341
    #dbg_value(float %58, !2223, !DIExpression(), !2342)
  %59 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %13) #9, !dbg !2343
    #dbg_value(float %59, !2226, !DIExpression(), !2342)
  %60 = fcmp ogt float %59, 0x3F50624DC0000000, !dbg !2344
  br i1 %60, label %61, label %88, !dbg !2345

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !2346
  %63 = load float, ptr %62, align 4, !dbg !2347
    #dbg_value(float %63, !2227, !DIExpression(), !2348)
  %64 = call float @llvm.fabs.f32(float %63), !dbg !2349
  %65 = fcmp ogt float %64, 0x3F50624DC0000000, !dbg !2350
  br i1 %65, label %66, label %88, !dbg !2351

66:                                               ; preds = %61
  %67 = load float, ptr %20, align 4, !dbg !2352
  %68 = fsub float %67, %54, !dbg !2353
  %69 = fdiv float %68, %63, !dbg !2354
    #dbg_value(float %69, !2227, !DIExpression(), !2348)
  %70 = fcmp ogt float %69, 0.000000e+00, !dbg !2355
  br i1 %70, label %71, label %88, !dbg !2356

71:                                               ; preds = %66
  %72 = fsub float 1.000000e+00, %69, !dbg !2357
  %73 = fmul float %59, %72, !dbg !2358
  %74 = fmul float %58, %69, !dbg !2359
  %75 = fadd float %74, %73, !dbg !2360
  %76 = fdiv float %75, %59, !dbg !2361
    #dbg_value(float %76, !2230, !DIExpression(), !2362)
  %77 = load float, ptr %13, align 4, !dbg !2363
  %78 = fmul float %76, %77, !dbg !2364
  store float %78, ptr %13, align 4, !dbg !2365, !DIAssignID !2366
    #dbg_assign(float %78, !2212, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2366, ptr %13, !DIExpression(), !2264)
  %79 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !2367
  %80 = load float, ptr %79, align 4, !dbg !2368
  %81 = fmul float %76, %80, !dbg !2369
  store float %81, ptr %79, align 4, !dbg !2370, !DIAssignID !2371
    #dbg_assign(float %81, !2212, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2371, ptr %79, !DIExpression(), !2264)
  %82 = load float, ptr %8, align 4, !dbg !2372
  %83 = fadd float %78, %82, !dbg !2373
  store float %83, ptr %9, align 4, !dbg !2374, !DIAssignID !2375
    #dbg_assign(float %83, !2203, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2375, ptr %9, !DIExpression(), !2264)
  %84 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2376
  %85 = load float, ptr %84, align 4, !dbg !2376
  %86 = fadd float %81, %85, !dbg !2377
  %87 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2378
  store float %86, ptr %87, align 4, !dbg !2379, !DIAssignID !2380
    #dbg_assign(float %86, !2203, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2380, ptr %87, !DIExpression(), !2264)
  br label %88, !dbg !2381

88:                                               ; preds = %61, %71, %66, %57
  store float %54, ptr %20, align 4, !dbg !2382, !DIAssignID !2383
    #dbg_assign(float %54, !2203, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2383, ptr %20, !DIExpression(), !2264)
  br label %89, !dbg !2384

89:                                               ; preds = %88, %52
  %90 = icmp eq ptr %2, null, !dbg !2385
  br i1 %90, label %92, label %91, !dbg !2387

91:                                               ; preds = %89
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %9) #9, !dbg !2388
  br label %92, !dbg !2390

92:                                               ; preds = %91, %89
  %93 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #9, !dbg !2391
    #dbg_value(ptr %93, !2235, !DIExpression(), !2392)
    #dbg_value(ptr %9, !2237, !DIExpression(), !2392)
    #dbg_value(ptr %11, !2238, !DIExpression(), !2392)
  call void @Vec4_Sub(ptr noundef nonnull %11, ptr noundef nonnull %9, ptr noundef %93) #9, !dbg !2393
  %94 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !2394
  store float 0.000000e+00, ptr %94, align 4, !dbg !2395, !DIAssignID !2396
    #dbg_assign(float 0.000000e+00, !2205, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2396, ptr %94, !DIExpression(), !2264)
  %95 = call float @Vec3_Length(ptr noundef nonnull %11) #9, !dbg !2397
    #dbg_value(float %95, !2218, !DIExpression(), !2264)
  %96 = fcmp ogt float %95, 0x3F847AE140000000, !dbg !2398
  %97 = call float @Mathf_Cos(float noundef %4) #9, !dbg !2399
  br i1 %96, label %98, label %107, !dbg !2400

98:                                               ; preds = %92
  %99 = fdiv float %97, %95, !dbg !2401
    #dbg_value(float %99, !2218, !DIExpression(), !2264)
    #dbg_value(float 0.000000e+00, !2239, !DIExpression(), !2402)
  %100 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !2403
  %101 = load float, ptr %100, align 4, !dbg !2403
  %102 = fmul float %101, %99, !dbg !2404
    #dbg_value(float %102, !2243, !DIExpression(), !2402)
  %103 = call float @Mathf_Sin(float noundef %4) #9, !dbg !2405
  %104 = fneg float %103, !dbg !2406
    #dbg_value(float %104, !2244, !DIExpression(), !2402)
  %105 = load float, ptr %11, align 4, !dbg !2407
  %106 = fmul float %99, %105, !dbg !2408
    #dbg_value(float %106, !2245, !DIExpression(), !2402)
    #dbg_value(ptr %11, !2246, !DIExpression(), !2402)
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef %106, float noundef %104, float noundef %102, float noundef 0.000000e+00) #9, !dbg !2409
  br label %110, !dbg !2410

107:                                              ; preds = %92
    #dbg_value(float 0.000000e+00, !2247, !DIExpression(), !2411)
    #dbg_value(float %97, !2250, !DIExpression(), !2411)
  %108 = call float @Mathf_Sin(float noundef %4) #9, !dbg !2412
  %109 = fneg float %108, !dbg !2413
    #dbg_value(float %109, !2251, !DIExpression(), !2411)
    #dbg_value(float 0.000000e+00, !2252, !DIExpression(), !2411)
    #dbg_value(ptr %11, !2253, !DIExpression(), !2411)
  call void @Vec4_Set(ptr noundef nonnull %11, float noundef 0.000000e+00, float noundef %109, float noundef %97, float noundef 0.000000e+00) #9, !dbg !2414
  br label %110

110:                                              ; preds = %107, %98
  %111 = icmp eq ptr %1, null, !dbg !2415
  br i1 %111, label %155, label %112, !dbg !2416

112:                                              ; preds = %110
  %113 = fmul float %3, %5, !dbg !2417
    #dbg_value(float %113, !2218, !DIExpression(), !2264)
  %114 = load i32, ptr %15, align 4, !dbg !2418
  %115 = call float @BtlCharApi_GetRadius(i32 noundef %114) #9, !dbg !2419
  %116 = fadd float %113, %115, !dbg !2420
    #dbg_value(float %116, !2218, !DIExpression(), !2264)
  %117 = call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #9, !dbg !2421
  %118 = fadd float %116, %117, !dbg !2422
    #dbg_value(float %118, !2254, !DIExpression(), !2423)
    #dbg_value(ptr %11, !2258, !DIExpression(), !2423)
    #dbg_value(ptr %11, !2259, !DIExpression(), !2423)
  call void @Vec4_Scale(ptr noundef nonnull %11, ptr noundef nonnull %11, float noundef %118) #9, !dbg !2424
  call void @Vec4_Sub(ptr noundef nonnull %1, ptr noundef nonnull %9, ptr noundef nonnull %11) #9, !dbg !2425
  %119 = call float @BtlStage_GetTop() #9, !dbg !2426
  %120 = fmul float %17, 5.000000e-01, !dbg !2427
  %121 = fadd float %120, %119, !dbg !2428
    #dbg_value(float %121, !2216, !DIExpression(), !2264)
  %122 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2429
  %123 = load float, ptr %122, align 4, !dbg !2429
  %124 = fcmp olt float %123, %121, !dbg !2430
  br i1 %124, label %125, label %155, !dbg !2431

125:                                              ; preds = %112
  %126 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %11) #9, !dbg !2432
    #dbg_value(float %126, !2199, !DIExpression(), !2264)
  %127 = load float, ptr %20, align 4, !dbg !2433
    #dbg_value(float %127, !2218, !DIExpression(), !2264)
  %128 = call float @Vec3_Length(ptr noundef nonnull %11) #9, !dbg !2434
    #dbg_value(float %128, !2260, !DIExpression(), !2435)
  %129 = fsub float %121, %127, !dbg !2436
    #dbg_value(float %129, !2218, !DIExpression(), !2264)
  %130 = fmul float %129, %129, !dbg !2437
    #dbg_value(float %130, !2218, !DIExpression(), !2264)
  %131 = fmul float %128, %128, !dbg !2438
  %132 = fsub float %131, %130, !dbg !2439
  %133 = call float @Port_sqrtf(float noundef %132) #9, !dbg !2440
    #dbg_value(float %133, !2260, !DIExpression(), !2435)
  %134 = fcmp ogt float %126, 0x3F847AE140000000, !dbg !2441
  br i1 %134, label %135, label %147, !dbg !2443

135:                                              ; preds = %125
  %136 = fdiv float %133, %126, !dbg !2444
    #dbg_value(float %136, !2218, !DIExpression(), !2264)
  %137 = load float, ptr %9, align 4, !dbg !2446
  %138 = load float, ptr %11, align 4, !dbg !2447
  %139 = fmul float %136, %138, !dbg !2448
  %140 = fsub float %137, %139, !dbg !2449
  store float %140, ptr %1, align 4, !dbg !2450
  store float %121, ptr %122, align 4, !dbg !2451
  %141 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2452
  %142 = load float, ptr %141, align 4, !dbg !2452
  %143 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !2453
  %144 = load float, ptr %143, align 4, !dbg !2453
  %145 = fmul float %136, %144, !dbg !2454
  %146 = fsub float %142, %145, !dbg !2455
  br label %152, !dbg !2456

147:                                              ; preds = %125
  %148 = load float, ptr %9, align 4, !dbg !2457
  store float %148, ptr %1, align 4, !dbg !2459
  store float %121, ptr %122, align 4, !dbg !2460
  %149 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2461
  %150 = load float, ptr %149, align 4, !dbg !2461
  %151 = fsub float %150, %133, !dbg !2462
  br label %152

152:                                              ; preds = %147, %135
  %153 = phi float [ %146, %135 ], [ %151, %147 ]
  %154 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2463
  store float %153, ptr %154, align 4, !dbg !2463
  br label %155, !dbg !2464

155:                                              ; preds = %152, %112, %110
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !2464
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !2464
  ret void, !dbg !2465
}

; Function Attrs: noimplicitfloat
declare !dbg !2466 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2467 dso_local float @BtlOpp_GetHeight(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2468 dso_local void @ColSeg_Set(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2472 dso_local i32 @StgCol_TraceSegment(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2475 dso_local void @StgCol_GetHitPos(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2476 dso_local float @BtlStage_GetTop() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2477 dso_local float @BtlStage_GetBottom() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2478 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_Fall(ptr noundef %0) local_unnamed_addr #3 !dbg !2481 {
    #dbg_value(ptr %0, !2483, !DIExpression(), !2485)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2486
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2487
    #dbg_value(ptr addrspace(271) %3, !2484, !DIExpression(), !2485)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !2488
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !2489
  %6 = fadd float %5, 0x3FDDA12F20000000, !dbg !2490
  %7 = fcmp ogt float %6, 0x403BC71C40000000, !dbg !2491
  %8 = select i1 %7, float 0x403BC71C40000000, float %6, !dbg !2493
  store float %8, ptr addrspace(271) %4, align 4, !dbg !2485
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2494
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !2495
  %11 = fadd float %10, %8, !dbg !2496
  store float %11, ptr addrspace(271) %9, align 4, !dbg !2497
  ret void, !dbg !2498
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_MoveVertical(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !2499 {
    #dbg_value(ptr %0, !2501, !DIExpression(), !2505)
    #dbg_value(float %1, !2502, !DIExpression(), !2505)
    #dbg_value(float %2, !2503, !DIExpression(), !2505)
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2506
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2507
    #dbg_value(ptr addrspace(271) %5, !2504, !DIExpression(), !2505)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 156, !dbg !2508
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !2508
  %8 = tail call float @BtlUtil_ApproachF(float noundef %7, float noundef %1, float noundef %2) #9, !dbg !2509
  store float %8, ptr addrspace(271) %6, align 4, !dbg !2510
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2511
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !2512
  %11 = fadd float %8, %10, !dbg !2513
  store float %11, ptr addrspace(271) %9, align 4, !dbg !2514
  ret void, !dbg !2515
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_BrakeVertical(ptr noundef %0) local_unnamed_addr #3 !dbg !2516 {
    #dbg_value(ptr %0, !2518, !DIExpression(), !2519)
    #dbg_value(ptr %0, !2501, !DIExpression(), !2520)
    #dbg_value(float 0.000000e+00, !2502, !DIExpression(), !2520)
    #dbg_value(float 0x3FEDA12F20000000, !2503, !DIExpression(), !2520)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2522
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2523
    #dbg_value(ptr addrspace(271) %3, !2504, !DIExpression(), !2520)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 156, !dbg !2524
  %5 = load float, ptr addrspace(271) %4, align 4, !dbg !2524
  %6 = tail call float @BtlUtil_ApproachF(float noundef %5, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #9, !dbg !2525
  store float %6, ptr addrspace(271) %4, align 4, !dbg !2526
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2527
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !2528
  %9 = fadd float %6, %8, !dbg !2529
  store float %9, ptr addrspace(271) %7, align 4, !dbg !2530
  ret void, !dbg !2531
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_ApplyGravity(ptr noundef %0) local_unnamed_addr #3 !dbg !2532 {
    #dbg_value(ptr %0, !2534, !DIExpression(), !2535)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #9, !dbg !2536
  %3 = icmp eq i32 %2, 0, !dbg !2538
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2539
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2539
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 156, !dbg !2539
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !2539
  br i1 %3, label %13, label %8, !dbg !2540

8:                                                ; preds = %1
    #dbg_value(ptr %0, !2518, !DIExpression(), !2541)
    #dbg_value(ptr %0, !2501, !DIExpression(), !2544)
    #dbg_value(float 0.000000e+00, !2502, !DIExpression(), !2544)
    #dbg_value(float 0x3FEDA12F20000000, !2503, !DIExpression(), !2544)
    #dbg_value(ptr addrspace(271) %5, !2504, !DIExpression(), !2544)
  %9 = tail call float @BtlUtil_ApproachF(float noundef %7, float noundef 0.000000e+00, float noundef 0x3FEDA12F20000000) #9, !dbg !2546
  store float %9, ptr addrspace(271) %6, align 4, !dbg !2547
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2548
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !2549
  %12 = fadd float %9, %11, !dbg !2550
  store float %12, ptr addrspace(271) %10, align 4, !dbg !2551
  br label %20, !dbg !2552

13:                                               ; preds = %1
    #dbg_value(ptr %0, !2483, !DIExpression(), !2553)
    #dbg_value(ptr addrspace(271) %5, !2484, !DIExpression(), !2553)
  %14 = fadd float %7, 0x3FDDA12F20000000, !dbg !2556
  %15 = fcmp ogt float %14, 0x403BC71C40000000, !dbg !2557
  %16 = select i1 %15, float 0x403BC71C40000000, float %14, !dbg !2558
  store float %16, ptr addrspace(271) %6, align 4, !dbg !2553
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !2559
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2560
  %19 = fadd float %18, %16, !dbg !2561
  store float %19, ptr addrspace(271) %17, align 4, !dbg !2562
  br label %20

20:                                               ; preds = %13, %8
  ret void, !dbg !2563
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetLeanX(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !2564 {
    #dbg_value(ptr %0, !2566, !DIExpression(), !2569)
    #dbg_value(float %1, !2567, !DIExpression(), !2569)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2570
    #dbg_value(ptr addrspace(271) poison, !2568, !DIExpression(), !2569)
  %4 = fcmp olt float %1, 0xBFF8F90560000000, !dbg !2571
  %5 = select i1 %4, float 0xBFF8F90560000000, float %1, !dbg !2573
    #dbg_value(float %5, !2567, !DIExpression(), !2569)
  %6 = fcmp ogt float %5, 0x3FF8F90560000000, !dbg !2574
  %7 = select i1 %6, float 0x3FF8F90560000000, float %5, !dbg !2576
  %8 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2577
    #dbg_value(ptr addrspace(271) %8, !2568, !DIExpression(), !2569)
    #dbg_value(float %7, !2567, !DIExpression(), !2569)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 160, !dbg !2578
  store float %7, ptr addrspace(271) %9, align 4, !dbg !2579
  ret void, !dbg !2580
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetLeanZ(ptr noundef %0, float noundef %1) local_unnamed_addr #3 !dbg !2581 {
    #dbg_value(ptr %0, !2583, !DIExpression(), !2585)
    #dbg_value(float %1, !2584, !DIExpression(), !2585)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2586
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 164, !dbg !2587
  store float %1, ptr %4, align 4, !dbg !2588
  ret void, !dbg !2589
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) local_unnamed_addr #3 !dbg !2590 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2603
    #dbg_assign(i1 poison, !2593, !DIExpression(), !2603, ptr %2, !DIExpression(), !2604)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2605
    #dbg_assign(i1 poison, !2597, !DIExpression(), !2605, ptr %3, !DIExpression(), !2606)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2607
    #dbg_assign(i1 poison, !2600, !DIExpression(), !2607, ptr %4, !DIExpression(), !2606)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2608
    #dbg_assign(i1 poison, !2601, !DIExpression(), !2608, ptr %5, !DIExpression(), !2606)
    #dbg_value(ptr %0, !2592, !DIExpression(), !2604)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2609
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %0) #9, !dbg !2610
    #dbg_value(i32 %6, !2594, !DIExpression(), !2611)
  %7 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #9, !dbg !2612
    #dbg_value(i32 %7, !2596, !DIExpression(), !2611)
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 73) #9, !dbg !2613
  %9 = icmp eq i32 %8, 0, !dbg !2614
  br i1 %9, label %31, label %10, !dbg !2615

10:                                               ; preds = %1
  %11 = tail call i32 @Port_StoryHeld(i32 noundef %6) #9, !dbg !2616
  %12 = icmp eq i32 %11, 0, !dbg !2617
  br i1 %12, label %31, label %13, !dbg !2618

13:                                               ; preds = %10
  %14 = load i32, ptr %0, align 4, !dbg !2619
  %15 = tail call i32 @Port_StoryAuthoredVictim(i32 noundef %14, i32 noundef %6, i32 noundef %7) #9, !dbg !2620
  %16 = icmp eq i32 %15, 0, !dbg !2621
  br i1 %16, label %31, label %17, !dbg !2622

17:                                               ; preds = %13
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2623
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2623
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2623
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2624
  %19 = load i32, ptr %18, align 4, !dbg !2624
  %20 = tail call float @BtlCharApi_GetRadius(i32 noundef %19) #9, !dbg !2625
  %21 = tail call float @BtlOpp_GetRadius(ptr noundef nonnull %0) #9, !dbg !2626
  %22 = fadd float %20, %21, !dbg !2627
    #dbg_value(float %22, !2602, !DIExpression(), !2606)
  %23 = load i32, ptr %18, align 4, !dbg !2628
  call void @BtlCharApi_GetBodyPos(i32 noundef %23, ptr noundef nonnull %3) #9, !dbg !2629
  call void @BtlOpp_GetObjVecFA0(ptr noundef nonnull %0, ptr noundef nonnull %4) #9, !dbg !2630
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !2631
  %24 = fcmp ogt float %22, 0.000000e+00, !dbg !2632
  br i1 %24, label %25, label %29, !dbg !2634

25:                                               ; preds = %17
  %26 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %5) #9, !dbg !2635
  %27 = fmul float %22, %22, !dbg !2636
  %28 = fcmp ugt float %26, %27, !dbg !2637
  br i1 %28, label %29, label %30, !dbg !2638

29:                                               ; preds = %25, %17
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2639
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2639
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2639
  br label %31

30:                                               ; preds = %25
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2639
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2639
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2639
  br label %53

31:                                               ; preds = %29, %13, %10, %1
  %32 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 94) #9, !dbg !2640
  %33 = icmp eq i32 %32, 0, !dbg !2642
  br i1 %33, label %52, label %34, !dbg !2643

34:                                               ; preds = %31
  %35 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 95) #9, !dbg !2644
  %36 = icmp eq i32 %35, 0, !dbg !2647
  br i1 %36, label %37, label %53, !dbg !2648

37:                                               ; preds = %34
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %2) #9, !dbg !2649
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2650
  %39 = load float, ptr %38, align 4, !dbg !2650
  %40 = fcmp ogt float %39, 0.000000e+00, !dbg !2652
  br i1 %40, label %41, label %45, !dbg !2653

41:                                               ; preds = %37
  %42 = call float @BtlOpp_GetHeight(ptr noundef %0) #9, !dbg !2654
  %43 = fmul float %42, 5.000000e-01, !dbg !2657
  %44 = fcmp olt float %39, %43, !dbg !2658
  br i1 %44, label %53, label %52, !dbg !2659

45:                                               ; preds = %37
  %46 = fneg float %39, !dbg !2660
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2663
  %48 = load i32, ptr %47, align 4, !dbg !2663
  %49 = call float @BtlCharApi_GetHeight(i32 noundef %48) #9, !dbg !2664
  %50 = fmul float %49, 5.000000e-01, !dbg !2665
  %51 = fcmp ogt float %50, %46, !dbg !2666
  br i1 %51, label %53, label %52, !dbg !2667

52:                                               ; preds = %41, %45, %31
  br label %53, !dbg !2668

53:                                               ; preds = %45, %41, %34, %30, %52
  %54 = phi i32 [ 1, %30 ], [ 1, %34 ], [ 0, %52 ], [ 1, %41 ], [ 1, %45 ], !dbg !2604
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2669
  ret i32 %54, !dbg !2670
}

; Function Attrs: noimplicitfloat
declare !dbg !2671 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2674 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2675 dso_local i32 @Port_StoryHeld(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2676 dso_local i32 @Port_StoryAuthoredVictim(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_ClampToStage(ptr noundef %0) local_unnamed_addr #3 !dbg !2679 {
    #dbg_value(ptr %0, !2681, !DIExpression(), !2701)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2702
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2703
    #dbg_value(ptr addrspace(271) %3, !2682, !DIExpression(), !2701)
  %4 = tail call float @BtlUtil_LengthXZ(ptr noundef %2) #9, !dbg !2704
    #dbg_value(float %4, !2683, !DIExpression(), !2701)
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #9, !dbg !2705
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 4000, !dbg !2706
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !2706
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2707
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !2708
    #dbg_value(float %9, !2684, !DIExpression(), !2701)
  %10 = tail call float @BtlStage_GetInnerRadius() #9, !dbg !2709
  %11 = fsub float %10, %9, !dbg !2710
    #dbg_value(float %11, !2685, !DIExpression(), !2701)
  %12 = fcmp olt float %11, %4, !dbg !2711
  br i1 %12, label %13, label %20, !dbg !2712

13:                                               ; preds = %1
  %14 = fdiv float %11, %4, !dbg !2713
    #dbg_value(float %14, !2686, !DIExpression(), !2714)
  %15 = load float, ptr addrspace(271) %3, align 4, !dbg !2715
  %16 = fmul float %14, %15, !dbg !2716
  store float %16, ptr addrspace(271) %3, align 4, !dbg !2717
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2718
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !2719
  %19 = fmul float %14, %18, !dbg !2720
  store float %19, ptr addrspace(271) %17, align 4, !dbg !2721
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 20) #9, !dbg !2722
  br label %21, !dbg !2723

20:                                               ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 20) #9, !dbg !2724
  br label %21

21:                                               ; preds = %20, %13
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 24) #9, !dbg !2726
  %23 = icmp eq i32 %22, 0, !dbg !2727
  br i1 %23, label %24, label %36, !dbg !2728

24:                                               ; preds = %21
  %25 = tail call float @BtlStage_GetTop() #9, !dbg !2729
    #dbg_value(float %25, !2689, !DIExpression(), !2730)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2731
  %27 = load i32, ptr %26, align 4, !dbg !2731
  %28 = tail call float @BtlCharApi_GetHeight(i32 noundef %27) #9, !dbg !2732
  %29 = fmul float %28, 5.000000e-01, !dbg !2733
  %30 = fadd float %25, %29, !dbg !2734
    #dbg_value(float %30, !2689, !DIExpression(), !2730)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2735
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !2735
  %33 = fcmp olt float %32, %30, !dbg !2737
  br i1 %33, label %34, label %35, !dbg !2738

34:                                               ; preds = %24
  store float %30, ptr addrspace(271) %31, align 4, !dbg !2739
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 21) #9, !dbg !2741
  br label %36, !dbg !2742

35:                                               ; preds = %24
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 21) #9, !dbg !2743
  br label %36

36:                                               ; preds = %34, %35, %21
  %37 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #9, !dbg !2745
  %38 = icmp eq i32 %37, 0, !dbg !2746
  br i1 %38, label %39, label %51, !dbg !2747

39:                                               ; preds = %36
  %40 = tail call float @BtlStage_GetBottom() #9, !dbg !2748
    #dbg_value(float %40, !2692, !DIExpression(), !2749)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2750
  %42 = load i32, ptr %41, align 4, !dbg !2750
  %43 = tail call float @BtlCharApi_GetHeight(i32 noundef %42) #9, !dbg !2751
  %44 = fmul float %43, 5.000000e-01, !dbg !2752
  %45 = fadd float %40, %44, !dbg !2753
    #dbg_value(float %45, !2692, !DIExpression(), !2749)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2754
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !2754
  %48 = fcmp olt float %45, %47, !dbg !2756
  br i1 %48, label %49, label %50, !dbg !2757

49:                                               ; preds = %39
  store float %45, ptr addrspace(271) %46, align 4, !dbg !2758
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 22) #9, !dbg !2760
  br label %51, !dbg !2761

50:                                               ; preds = %39
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 22) #9, !dbg !2762
  br label %51

51:                                               ; preds = %49, %50, %36
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 23) #9, !dbg !2764
  %52 = tail call i32 @BtlChar_IsStage4Or27() #9, !dbg !2765
  %53 = icmp eq i32 %52, 0, !dbg !2766
  br i1 %53, label %88, label %54, !dbg !2767

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 180, !dbg !2768
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !2768
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !2769
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !2769
  %59 = fsub float %56, %58, !dbg !2770
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !2771
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !2772
  %62 = load i32, ptr %61, align 4, !dbg !2772
  %63 = tail call float @BtlChar_RingOutFallLimit(float noundef %59, i32 noundef %62) #9, !dbg !2773
    #dbg_value(float %63, !2695, !DIExpression(), !2774)
  %64 = tail call i32 @BtlChar_IsFree(ptr noundef %0) #9, !dbg !2775
  %65 = icmp eq i32 %64, 0, !dbg !2777
  br i1 %65, label %77, label %66, !dbg !2778

66:                                               ; preds = %54
  %67 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 42) #9, !dbg !2779
  %68 = icmp eq i32 %67, 0, !dbg !2780
  br i1 %68, label %69, label %77, !dbg !2781

69:                                               ; preds = %66
  %70 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 7) #9, !dbg !2782
  %71 = icmp eq i32 %70, 0, !dbg !2783
  br i1 %71, label %72, label %77, !dbg !2784

72:                                               ; preds = %69
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !2785
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !2785
  %75 = fcmp olt float %63, %74, !dbg !2786
  br i1 %75, label %76, label %77, !dbg !2787

76:                                               ; preds = %72
  store float %63, ptr addrspace(271) %73, align 4, !dbg !2788
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 23) #9, !dbg !2790
  br label %77, !dbg !2791

77:                                               ; preds = %76, %72, %69, %66, %54
  %78 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 2) #9, !dbg !2792
  %79 = icmp eq i32 %78, 0, !dbg !2793
  br i1 %79, label %88, label %80, !dbg !2794

80:                                               ; preds = %77
  %81 = tail call float @BtlChar_RingOutIntroHalfWidth() #9, !dbg !2795
    #dbg_value(float %81, !2698, !DIExpression(), !2796)
  %82 = load float, ptr addrspace(271) %3, align 4, !dbg !2797
  %83 = fneg float %81, !dbg !2798
  %84 = tail call float @BtlUtil_ClampF(float noundef %82, float noundef %83, float noundef %81) #9, !dbg !2799
  store float %84, ptr addrspace(271) %3, align 4, !dbg !2800
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2801
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !2801
  %87 = tail call float @BtlUtil_ClampF(float noundef %86, float noundef %83, float noundef %81) #9, !dbg !2802
  store float %87, ptr addrspace(271) %85, align 4, !dbg !2803
  br label %88, !dbg !2804

88:                                               ; preds = %77, %80, %51
  ret void, !dbg !2805
}

; Function Attrs: noimplicitfloat
declare !dbg !2806 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2807 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2808 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2809 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2812 dso_local float @BtlChar_RingOutFallLimit(float noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2815 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2816 dso_local float @BtlChar_RingOutIntroHalfWidth() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_RequestOrbit(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !2817 {
    #dbg_value(ptr %0, !2819, !DIExpression(), !2823)
    #dbg_value(float %1, !2820, !DIExpression(), !2823)
    #dbg_value(float %2, !2821, !DIExpression(), !2823)
  %4 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2824
    #dbg_value(ptr addrspace(271) poison, !2822, !DIExpression(), !2823)
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !2825
  %6 = icmp eq i32 %5, 0, !dbg !2827
  br i1 %6, label %11, label %7, !dbg !2828

7:                                                ; preds = %3
  %8 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2829
    #dbg_value(ptr addrspace(271) %8, !2822, !DIExpression(), !2823)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 25) #9, !dbg !2830
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 220, !dbg !2832
  store float %1, ptr addrspace(271) %9, align 4, !dbg !2833
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 224, !dbg !2834
  store float %2, ptr addrspace(271) %10, align 4, !dbg !2835
  br label %11, !dbg !2836

11:                                               ; preds = %7, %3
  ret void, !dbg !2837
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_ApplyOrbit(ptr noundef %0) local_unnamed_addr #3 !dbg !2838 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2865
    #dbg_assign(i1 poison, !2841, !DIExpression(), !2865, ptr %2, !DIExpression(), !2866)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2867
    #dbg_assign(i1 poison, !2842, !DIExpression(), !2867, ptr %3, !DIExpression(), !2866)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2868
    #dbg_assign(i1 poison, !2843, !DIExpression(), !2868, ptr %4, !DIExpression(), !2866)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2869
    #dbg_assign(i1 poison, !2844, !DIExpression(), !2869, ptr %5, !DIExpression(), !2866)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !2870
    #dbg_assign(i1 poison, !2845, !DIExpression(), !2870, ptr %6, !DIExpression(), !2866)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !2871
    #dbg_assign(i1 poison, !2846, !DIExpression(), !2871, ptr %7, !DIExpression(), !2866)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !2872
    #dbg_assign(i1 poison, !2847, !DIExpression(), !2872, ptr %8, !DIExpression(), !2866)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !2873
    #dbg_assign(i1 poison, !2848, !DIExpression(), !2873, ptr %9, !DIExpression(), !2866)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !2874
    #dbg_assign(i1 poison, !2849, !DIExpression(), !2874, ptr %10, !DIExpression(), !2866)
    #dbg_value(ptr %0, !2840, !DIExpression(), !2866)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2875
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !2876
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !2877
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !2878
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !2879
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !2880
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !2881
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !2882
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !2883
  %11 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !2884
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2885
    #dbg_value(ptr addrspace(271) %12, !2850, !DIExpression(), !2866)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 220, !dbg !2886
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !2887
    #dbg_value(float %14, !2851, !DIExpression(), !2866)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 224, !dbg !2888
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !2889
    #dbg_value(float %16, !2852, !DIExpression(), !2866)
  %17 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !2890
  %18 = icmp eq i32 %17, 0, !dbg !2891
  br i1 %18, label %81, label %19, !dbg !2892

19:                                               ; preds = %1
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 25) #9, !dbg !2893
  %21 = icmp eq i32 %20, 0, !dbg !2894
  br i1 %21, label %81, label %22, !dbg !2895

22:                                               ; preds = %19
  call void @BtlChar_GetSnapPos(ptr noundef %0, ptr noundef nonnull %3, i32 noundef 0) #9, !dbg !2896
    #dbg_value(float 1.000000e+00, !2853, !DIExpression(), !2897)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %11) #9, !dbg !2898
  call void @BtlOpp_GetTargetPos(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !2899
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !2900
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2901
  store float 0.000000e+00, ptr %23, align 4, !dbg !2902, !DIAssignID !2903
    #dbg_assign(float 0.000000e+00, !2844, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2903, ptr %23, !DIExpression(), !2866)
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %2) #9, !dbg !2904
  %24 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !2905
  store float 0.000000e+00, ptr %24, align 4, !dbg !2906, !DIAssignID !2907
    #dbg_assign(float 0.000000e+00, !2845, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2907, ptr %24, !DIExpression(), !2866)
  %25 = call float @Vec3_Length(ptr noundef nonnull %5) #9, !dbg !2908
    #dbg_value(float %25, !2856, !DIExpression(), !2897)
  %26 = call float @Vec3_Length(ptr noundef nonnull %6) #9, !dbg !2909
    #dbg_value(float %26, !2857, !DIExpression(), !2897)
  %27 = fcmp olt float %16, %26, !dbg !2910
  br i1 %27, label %34, label %28, !dbg !2912

28:                                               ; preds = %22
  %29 = fcmp olt float %14, %26, !dbg !2913
  br i1 %29, label %30, label %81, !dbg !2916

30:                                               ; preds = %28
  %31 = fsub float %26, %14, !dbg !2917
  %32 = fsub float %16, %14, !dbg !2918
  %33 = fdiv float %31, %32, !dbg !2919
    #dbg_value(float %33, !2853, !DIExpression(), !2897)
  br label %34, !dbg !2920

34:                                               ; preds = %30, %22
  %35 = phi float [ 1.000000e+00, %22 ], [ %33, %30 ], !dbg !2897
    #dbg_value(float %35, !2853, !DIExpression(), !2897)
  %36 = fcmp olt float %25, %14, !dbg !2921
  br i1 %36, label %81, label %37, !dbg !2923

37:                                               ; preds = %34
  %38 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %6) #9, !dbg !2924
  %39 = fmul float %25, %25, !dbg !2925
  %40 = fdiv float %38, %39, !dbg !2926
  %41 = fsub float 1.000000e+00, %40, !dbg !2927
    #dbg_value(float %41, !2861, !DIExpression(), !2928)
    #dbg_value(ptr %5, !2863, !DIExpression(), !2928)
    #dbg_value(ptr %8, !2864, !DIExpression(), !2928)
  call void @Vec4_Scale(ptr noundef nonnull %8, ptr noundef nonnull %5, float noundef %41) #9, !dbg !2929
  call void @Vec4_Add(ptr noundef nonnull %7, ptr noundef nonnull %6, ptr noundef nonnull %8) #9, !dbg !2930
  %42 = call float @Vec3_Length(ptr noundef nonnull %7) #9, !dbg !2931
    #dbg_value(float %42, !2858, !DIExpression(), !2897)
  %43 = fcmp olt float %42, 0x3F50624DC0000000, !dbg !2932
  br i1 %43, label %81, label %44, !dbg !2934

44:                                               ; preds = %37
  %45 = fsub float %42, %25, !dbg !2935
  %46 = fdiv float %45, %42, !dbg !2936
  %47 = fmul float %35, %46, !dbg !2937
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %7, float noundef %47) #9, !dbg !2938
  call void @Vec4_Add(ptr noundef %11, ptr noundef %11, ptr noundef nonnull %9) #9, !dbg !2939
  %48 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %7) #9, !dbg !2940
  %49 = fmul float %25, %42, !dbg !2941
  %50 = fdiv float %48, %49, !dbg !2942
    #dbg_value(float %50, !2859, !DIExpression(), !2897)
  %51 = fcmp ogt float %50, 1.000000e+00, !dbg !2943
  %52 = select i1 %51, float 1.000000e+00, float %50, !dbg !2945
    #dbg_value(float %52, !2859, !DIExpression(), !2897)
  %53 = call float @Mathf_Acos(float noundef %52) #9, !dbg !2946
    #dbg_value(float %53, !2860, !DIExpression(), !2897)
  %54 = fcmp olt float %35, 1.000000e+00, !dbg !2947
  br i1 %54, label %55, label %58, !dbg !2949

55:                                               ; preds = %44
  %56 = fmul float %35, %53, !dbg !2950
    #dbg_value(float %56, !2860, !DIExpression(), !2897)
  %57 = call float @Mathf_Cos(float noundef %56) #9, !dbg !2952
  br label %58, !dbg !2953

58:                                               ; preds = %55, %44
  %59 = phi float [ %56, %55 ], [ %53, %44 ], !dbg !2897
    #dbg_value(float %59, !2860, !DIExpression(), !2897)
  %60 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2954
  %61 = load float, ptr %60, align 4, !dbg !2954
  %62 = load float, ptr %7, align 4, !dbg !2956
  %63 = fmul float %61, %62, !dbg !2957
  %64 = load float, ptr %5, align 4, !dbg !2958
  %65 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2959
  %66 = load float, ptr %65, align 4, !dbg !2959
  %67 = fmul float %64, %66, !dbg !2960
  %68 = fcmp olt float %63, %67, !dbg !2961
  %69 = fneg float %59, !dbg !2962
  %70 = select i1 %68, float %69, float %59, !dbg !2962
    #dbg_value(float %70, !2860, !DIExpression(), !2897)
  call void @Vec4_Set(ptr noundef nonnull %10, float noundef 0.000000e+00, float noundef %70, float noundef 0.000000e+00, float noundef 0.000000e+00) #9, !dbg !2963
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 128, !dbg !2964
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2965
  call void @Vec4_RotateEuler(ptr noundef %72, ptr noundef nonnull %10, ptr noundef %72) #9, !dbg !2966
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 20, !dbg !2967
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !2967
  %75 = fadd float %74, %70, !dbg !2968
  %76 = call float @BtlUtil_WrapAngle(float noundef %75) #9, !dbg !2969
  store float %76, ptr addrspace(271) %73, align 4, !dbg !2970
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 148, !dbg !2971
  %78 = load float, ptr addrspace(271) %77, align 4, !dbg !2971
  %79 = fadd float %70, %78, !dbg !2972
  %80 = call float @BtlUtil_WrapAngle(float noundef %79) #9, !dbg !2973
  store float %80, ptr addrspace(271) %77, align 4, !dbg !2974
  br label %81

81:                                               ; preds = %28, %34, %37, %1, %19, %58
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !2975
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2975
  ret void, !dbg !2976
}

; Function Attrs: noimplicitfloat
declare !dbg !2977 dso_local void @BtlChar_GetSnapPos(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2980 dso_local float @Mathf_Acos(float noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !2981 dso_local void @Vec4_RotateEuler(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlMove_PushOut(ptr noundef %0) local_unnamed_addr #3 !dbg !2982 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3000
    #dbg_assign(i1 poison, !3001, !DIExpression(), !3000, ptr %2, !DIExpression(), !3028)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3030
    #dbg_assign(i1 poison, !3005, !DIExpression(), !3030, ptr %3, !DIExpression(), !3028)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3031
    #dbg_assign(i1 poison, !3006, !DIExpression(), !3031, ptr %4, !DIExpression(), !3028)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3032
    #dbg_assign(i1 poison, !3007, !DIExpression(), !3032, ptr %5, !DIExpression(), !3028)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3033
    #dbg_assign(i1 poison, !3008, !DIExpression(), !3033, ptr %6, !DIExpression(), !3028)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3034
    #dbg_assign(i1 poison, !3009, !DIExpression(), !3034, ptr %7, !DIExpression(), !3028)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !3035
    #dbg_assign(i1 poison, !3014, !DIExpression(), !3035, ptr %8, !DIExpression(), !3028)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !3036
    #dbg_assign(i1 poison, !3015, !DIExpression(), !3036, ptr %9, !DIExpression(), !3028)
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !3037
    #dbg_assign(i1 poison, !3016, !DIExpression(), !3037, ptr %10, !DIExpression(), !3028)
  %11 = alloca %struct.Vec4, align 4, !DIAssignID !3038
    #dbg_assign(i1 poison, !3017, !DIExpression(), !3038, ptr %11, !DIExpression(), !3028)
  %12 = alloca %struct.Vec4, align 4, !DIAssignID !3039
    #dbg_assign(i1 poison, !3018, !DIExpression(), !3039, ptr %12, !DIExpression(), !3028)
  %13 = alloca %struct.Vec4, align 4, !DIAssignID !3040
    #dbg_assign(i1 poison, !3019, !DIExpression(), !3040, ptr %13, !DIExpression(), !3028)
  %14 = alloca %struct.Vec4, align 4, !DIAssignID !3041
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !3042
    #dbg_assign(i1 poison, !2993, !DIExpression(), !3042, ptr %15, !DIExpression(), !3043)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !3044
    #dbg_assign(i1 poison, !2994, !DIExpression(), !3044, ptr %16, !DIExpression(), !3043)
  %17 = alloca float, align 4, !DIAssignID !3045
    #dbg_assign(i1 poison, !2995, !DIExpression(), !3045, ptr %17, !DIExpression(), !3043)
  %18 = alloca float, align 4, !DIAssignID !3046
    #dbg_assign(i1 poison, !2996, !DIExpression(), !3046, ptr %18, !DIExpression(), !3043)
    #dbg_value(ptr %0, !2984, !DIExpression(), !3047)
    #dbg_assign(i1 poison, !3020, !DIExpression(), !3041, ptr %14, !DIExpression(), !3028)
    #dbg_value(ptr %0, !3004, !DIExpression(), !3028)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3048
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3049
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3050
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !3051
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !3052
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !3053
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #10, !dbg !3054
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #10, !dbg !3055
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #10, !dbg !3056
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #10, !dbg !3057
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #10, !dbg !3058
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #10, !dbg !3059
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #10, !dbg !3060
  %19 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3061
    #dbg_value(ptr addrspace(271) poison, !3021, !DIExpression(), !3028)
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 63) #9, !dbg !3062
  %21 = icmp eq i32 %20, 0, !dbg !3064
  br i1 %21, label %22, label %99, !dbg !3065

22:                                               ; preds = %1
  %23 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 174) #9, !dbg !3066
  %24 = icmp eq i32 %23, 0, !dbg !3068
  br i1 %24, label %25, label %99, !dbg !3069

25:                                               ; preds = %22
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !3070
  %27 = icmp ne i32 %26, 0, !dbg !3071
    #dbg_value(i1 %27, !3022, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3028)
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 26) #9, !dbg !3072
  %29 = icmp eq i32 %28, 0, !dbg !3074
    #dbg_value(i1 poison, !3022, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3028)
  %30 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 173) #9, !dbg !3075
  %31 = icmp eq i32 %30, 0, !dbg !3077
  %32 = select i1 %31, i1 %29, i1 false, !dbg !3078
  %33 = select i1 %32, i1 %27, i1 false, !dbg !3079
    #dbg_value(i1 %33, !3022, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3028)
  call void @BtlChar_GetSnapPos(ptr noundef %0, ptr noundef nonnull %6, i32 noundef 0) #9, !dbg !3079
  call void @BtlOpp_GetSnapPos(ptr noundef %0, ptr noundef nonnull %7, i32 noundef 0) #9, !dbg !3080
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %7, ptr noundef nonnull %6) #9, !dbg !3081
  br i1 %33, label %45, label %34, !dbg !3082

34:                                               ; preds = %25
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3084
  %36 = load i32, ptr %35, align 4, !dbg !3084
  %37 = call float @BtlCharApi_GetHeight(i32 noundef %36) #9, !dbg !3086
    #dbg_value(float %37, !3010, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3028)
  %38 = call float @BtlOpp_GetHeight(ptr noundef %0) #9, !dbg !3087
    #dbg_value(float %38, !3010, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3028)
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3088
  %40 = load float, ptr %39, align 4, !dbg !3088
  %41 = fneg float %37, !dbg !3090
  %42 = fcmp olt float %40, %41, !dbg !3091
  %43 = fcmp olt float %38, %40
  %44 = select i1 %42, i1 true, i1 %43, !dbg !3092
  br i1 %44, label %99, label %45, !dbg !3092

45:                                               ; preds = %34, %25
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %3) #9, !dbg !3093
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3094
  store float 0.000000e+00, ptr %46, align 4, !dbg !3095, !DIAssignID !3096
    #dbg_assign(float 0.000000e+00, !3006, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3096, ptr %46, !DIExpression(), !3028)
  %47 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !3097
    #dbg_value(float %47, !3023, !DIExpression(), !3028)
  %48 = fcmp olt float %47, 0x3F50624DC0000000, !dbg !3098
  br i1 %48, label %99, label %49, !dbg !3100

49:                                               ; preds = %45
  %50 = fdiv float 1.000000e+00, %47, !dbg !3101
    #dbg_value(float %50, !3024, !DIExpression(), !3028)
  %51 = load float, ptr %4, align 4, !dbg !3102
  %52 = fmul float %50, %51, !dbg !3103
  store float %52, ptr %4, align 4, !dbg !3104, !DIAssignID !3105
    #dbg_assign(float %52, !3006, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3105, ptr %4, !DIExpression(), !3028)
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3106
  %54 = load float, ptr %53, align 4, !dbg !3107
  %55 = fmul float %50, %54, !dbg !3108
  store float %55, ptr %53, align 4, !dbg !3109, !DIAssignID !3110
    #dbg_assign(float %55, !3006, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3110, ptr %53, !DIExpression(), !3028)
  call void @BtlOpp_GetSnapPos(ptr noundef %0, ptr noundef nonnull %9, i32 noundef 0) #9, !dbg !3111
  call void @BtlOpp_GetSnapPos(ptr noundef %0, ptr noundef nonnull %10, i32 noundef 1) #9, !dbg !3112
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %10, ptr noundef nonnull %9) #9, !dbg !3113
  %56 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !3114
  store float 0.000000e+00, ptr %56, align 4, !dbg !3115, !DIAssignID !3116
    #dbg_assign(float 0.000000e+00, !3014, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3116, ptr %56, !DIExpression(), !3028)
  %57 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %4) #9, !dbg !3117
  %58 = fcmp olt float %57, 0.000000e+00, !dbg !3119
  %59 = select i1 %58, ptr %9, ptr %10
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %59) #9, !dbg !3120
  %60 = load float, ptr %4, align 4, !dbg !3121
  %61 = fneg float %60, !dbg !3122
  store float %61, ptr %5, align 4, !dbg !3123, !DIAssignID !3124
    #dbg_assign(float %61, !3007, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3124, ptr %5, !DIExpression(), !3028)
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3125
  store float 0.000000e+00, ptr %62, align 4, !dbg !3126, !DIAssignID !3127
    #dbg_assign(float 0.000000e+00, !3007, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3127, ptr %62, !DIExpression(), !3028)
  %63 = load float, ptr %53, align 4, !dbg !3128
  %64 = fneg float %63, !dbg !3129
  %65 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3130
  store float %64, ptr %65, align 4, !dbg !3131, !DIAssignID !3132
    #dbg_assign(float %64, !3007, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3132, ptr %65, !DIExpression(), !3028)
  %66 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %2) #9, !dbg !3133
  %67 = fneg float %66, !dbg !3134
  %68 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3135
  store float %67, ptr %68, align 4, !dbg !3136, !DIAssignID !3137
    #dbg_assign(float %67, !3007, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3137, ptr %68, !DIExpression(), !3028)
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3138
  %70 = load i32, ptr %69, align 4, !dbg !3138
  %71 = call float @BtlCharApi_GetRadius(i32 noundef %70) #9, !dbg !3139
  %72 = load float, ptr %68, align 4, !dbg !3140
  %73 = fsub float %72, %71, !dbg !3141
  store float %73, ptr %68, align 4, !dbg !3142, !DIAssignID !3143
    #dbg_assign(float %73, !3007, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3143, ptr %68, !DIExpression(), !3028)
  %74 = call float @BtlOpp_GetRadius(ptr noundef %0) #9, !dbg !3144
  %75 = load float, ptr %68, align 4, !dbg !3145
  %76 = fsub float %75, %74, !dbg !3146
  store float %76, ptr %68, align 4, !dbg !3147, !DIAssignID !3148
    #dbg_assign(float %76, !3007, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3148, ptr %68, !DIExpression(), !3028)
  call void @BtlChar_GetSnapDelta(ptr noundef %0, ptr noundef nonnull %11, i32 noundef 0, i32 noundef 1) #9, !dbg !3149
  call void @BtlOpp_GetSnapPos(ptr noundef %0, ptr noundef nonnull %13, i32 noundef 1) #9, !dbg !3150
  call void @Vec4_Sub(ptr noundef nonnull %12, ptr noundef nonnull %13, ptr noundef nonnull %2) #9, !dbg !3151
  %77 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !3152
  store float 0.000000e+00, ptr %77, align 4, !dbg !3153, !DIAssignID !3154
    #dbg_assign(float 0.000000e+00, !3017, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3154, ptr %77, !DIExpression(), !3028)
  %78 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !3155
  store float 0.000000e+00, ptr %78, align 4, !dbg !3156, !DIAssignID !3157
    #dbg_assign(float 0.000000e+00, !3018, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3157, ptr %78, !DIExpression(), !3028)
  %79 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %11) #9, !dbg !3158
    #dbg_value(float %79, !3010, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3028)
  %80 = call float @Vec3_Dot(ptr noundef nonnull %4, ptr noundef nonnull %12) #9, !dbg !3159
  %81 = fneg float %80, !dbg !3160
    #dbg_value(float %81, !3010, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3028)
  %82 = fcmp olt float %79, 0.000000e+00, !dbg !3161
  %83 = select i1 %82, float 0.000000e+00, float %79, !dbg !3163
    #dbg_value(float %83, !3010, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3028)
  %84 = fcmp ogt float %80, 0.000000e+00, !dbg !3164
  %85 = select i1 %84, float 0.000000e+00, float %81, !dbg !3166
    #dbg_value(float %85, !3010, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3028)
  %86 = fadd float %83, %85, !dbg !3167
    #dbg_value(float %86, !3025, !DIExpression(), !3028)
  %87 = fcmp olt float %86, 0x3F50624DC0000000, !dbg !3168
  %88 = fdiv float %83, %86, !dbg !3170
  %89 = select i1 %87, float 5.000000e-01, float %88, !dbg !3170
    #dbg_value(float %89, !3026, !DIExpression(), !3028)
  %90 = call float @Vec3_Dot(ptr noundef %19, ptr noundef nonnull %5) #9, !dbg !3171
  %91 = load float, ptr %68, align 4, !dbg !3172
  %92 = fadd float %90, %91, !dbg !3173
  %93 = fadd float %83, %92, !dbg !3174
  %94 = fmul float %93, %89, !dbg !3175
  %95 = fsub float %94, %83, !dbg !3176
    #dbg_value(float %95, !3027, !DIExpression(), !3028)
  %96 = fcmp olt float %95, 0.000000e+00, !dbg !3177
  br i1 %96, label %97, label %99, !dbg !3179

97:                                               ; preds = %49
  call void @Vec4_Scale(ptr noundef nonnull %14, ptr noundef nonnull %4, float noundef %95) #9, !dbg !3180
  call void @Vec4_Add(ptr noundef %19, ptr noundef %19, ptr noundef nonnull %14) #9, !dbg !3182
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 94) #9, !dbg !3183
  br i1 %33, label %99, label %98, !dbg !3184

98:                                               ; preds = %97
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 95) #9, !dbg !3186
  br label %99, !dbg !3188

99:                                               ; preds = %1, %22, %34, %45, %49, %97, %98
  %100 = phi i32 [ 1, %97 ], [ 0, %1 ], [ 0, %22 ], [ 0, %34 ], [ 0, %45 ], [ 1, %98 ], [ 0, %49 ], !dbg !3028
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3189
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3189
    #dbg_value(i32 %100, !2985, !DIExpression(), !3047)
  %101 = call i32 @BtlChar_GetCount() #9, !dbg !3190
    #dbg_value(i32 %101, !2987, !DIExpression(), !3047)
  %102 = call i32 @Port_NetActive() #9, !dbg !3191
  %103 = icmp eq i32 %102, 0, !dbg !3193
  br i1 %103, label %104, label %216, !dbg !3194

104:                                              ; preds = %99
  %105 = call i32 @BattleReplay_IsActive() #9, !dbg !3195
  %106 = icmp eq i32 %105, 0, !dbg !3196
  br i1 %106, label %107, label %216, !dbg !3197

107:                                              ; preds = %104
  %108 = call i32 @BtlChar_IsDead(ptr noundef %0) #9, !dbg !3198
  %109 = icmp eq i32 %108, 0, !dbg !3199
  br i1 %109, label %110, label %216, !dbg !3200

110:                                              ; preds = %107
  %111 = call i32 @BtlChar_IsFrozen(ptr noundef %0) #9, !dbg !3201
  %112 = icmp eq i32 %111, 0, !dbg !3202
  br i1 %112, label %113, label %216, !dbg !3203

113:                                              ; preds = %110
  %114 = load i32, ptr %0, align 4, !dbg !3204
  %115 = call i32 @Port_StoryHeld(i32 noundef %114) #9, !dbg !3205
  %116 = icmp eq i32 %115, 0, !dbg !3206
  br i1 %116, label %117, label %216, !dbg !3207

117:                                              ; preds = %113
  %118 = load i32, ptr %0, align 4, !dbg !3208
  %119 = call i32 @Port_SequencePartner(i32 noundef %118) #9, !dbg !3209
  %120 = icmp sgt i32 %119, -1, !dbg !3210
  br i1 %120, label %216, label %121, !dbg !3211

121:                                              ; preds = %117
  %122 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 63) #9, !dbg !3212
  %123 = icmp eq i32 %122, 0, !dbg !3213
  br i1 %123, label %124, label %216, !dbg !3214

124:                                              ; preds = %121
  %125 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 174) #9, !dbg !3215
  %126 = icmp eq i32 %125, 0, !dbg !3216
  br i1 %126, label %127, label %216, !dbg !3217

127:                                              ; preds = %124
  %128 = call i32 @llvm.smin.i32(i32 %101, i32 16), !dbg !3218
    #dbg_value(i32 %100, !2985, !DIExpression(), !3047)
    #dbg_value(i32 0, !2986, !DIExpression(), !3047)
  %129 = icmp sgt i32 %101, 0, !dbg !3219
  br i1 %129, label %130, label %216, !dbg !3220

130:                                              ; preds = %127
  %131 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %132 = getelementptr inbounds nuw i8, ptr %15, i64 8
  %133 = getelementptr inbounds nuw i8, ptr %16, i64 8
  br label %134, !dbg !3220

134:                                              ; preds = %130, %212
  %135 = phi i32 [ %100, %130 ], [ %213, %212 ]
  %136 = phi i32 [ 0, %130 ], [ %214, %212 ]
    #dbg_value(i32 %135, !2985, !DIExpression(), !3047)
    #dbg_value(i32 %136, !2986, !DIExpression(), !3047)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #10, !dbg !3221
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #10, !dbg !3221
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #10, !dbg !3222
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #10, !dbg !3222
  %137 = load i32, ptr %0, align 4, !dbg !3223
  %138 = icmp eq i32 %136, %137, !dbg !3225
  br i1 %138, label %212, label %139, !dbg !3226

139:                                              ; preds = %134
  %140 = call ptr @BtlChar_Get(i32 noundef %136) #9, !dbg !3227
  %141 = addrspacecast ptr %140 to ptr addrspace(271), !dbg !3228
    #dbg_value(ptr addrspace(271) %141, !2988, !DIExpression(), !3043)
  %142 = icmp eq ptr addrspace(271) %141, null, !dbg !3229
  br i1 %142, label %212, label %143, !dbg !3231

143:                                              ; preds = %139
  %144 = call i32 @BtlParam_GetUnk2(ptr noundef %140) #9, !dbg !3232
  %145 = icmp eq i32 %144, 4, !dbg !3233
  br i1 %145, label %146, label %212, !dbg !3234

146:                                              ; preds = %143
  %147 = call i32 @BtlChar_IsDead(ptr noundef %140) #9, !dbg !3235
  %148 = icmp eq i32 %147, 0, !dbg !3236
  br i1 %148, label %149, label %212, !dbg !3237

149:                                              ; preds = %146
  %150 = call i32 @BtlChar_IsFrozen(ptr noundef %140) #9, !dbg !3238
  %151 = icmp eq i32 %150, 0, !dbg !3239
  br i1 %151, label %152, label %212, !dbg !3240

152:                                              ; preds = %149
  %153 = call i32 @Port_StoryHeld(i32 noundef %136) #9, !dbg !3241
  %154 = icmp eq i32 %153, 0, !dbg !3242
  br i1 %154, label %155, label %212, !dbg !3243

155:                                              ; preds = %152
  %156 = call i32 @Port_SequencePartner(i32 noundef %136) #9, !dbg !3244
  %157 = icmp sgt i32 %156, -1, !dbg !3245
  br i1 %157, label %212, label %158, !dbg !3246

158:                                              ; preds = %155
  %159 = call i32 @BtlChar_TestFlag(ptr noundef %140, i32 noundef 63) #9, !dbg !3247
  %160 = icmp eq i32 %159, 0, !dbg !3248
  br i1 %160, label %161, label %212, !dbg !3249

161:                                              ; preds = %158
  %162 = call i32 @BtlChar_TestFlag(ptr noundef %140, i32 noundef 174) #9, !dbg !3250
  %163 = icmp eq i32 %162, 0, !dbg !3251
  br i1 %163, label %164, label %212, !dbg !3252

164:                                              ; preds = %161
  %165 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #9, !dbg !3253
  %166 = addrspacecast ptr %165 to ptr addrspace(271), !dbg !3254
    #dbg_value(ptr addrspace(271) %166, !2991, !DIExpression(), !3043)
  %167 = call ptr @BtlChar_GetPos(ptr noundef %140) #9, !dbg !3255
  %168 = addrspacecast ptr %167 to ptr addrspace(271), !dbg !3256
    #dbg_value(ptr addrspace(271) %168, !2992, !DIExpression(), !3043)
  %169 = load i32, ptr %131, align 4, !dbg !3257
  %170 = call float @BtlCharApi_GetHeight(i32 noundef %169) #9, !dbg !3258
    #dbg_value(float %170, !2997, !DIExpression(), !3043)
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 12, !dbg !3259
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !3259
  %173 = call float @BtlCharApi_GetHeight(i32 noundef %172) #9, !dbg !3260
    #dbg_value(float %173, !2998, !DIExpression(), !3043)
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 4, !dbg !3261
  %175 = load float, ptr addrspace(271) %174, align 4, !dbg !3261
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 4, !dbg !3263
  %177 = load float, ptr addrspace(271) %176, align 4, !dbg !3263
  %178 = fsub float %175, %177, !dbg !3264
  %179 = fneg float %170, !dbg !3265
  %180 = fcmp olt float %178, %179, !dbg !3266
  %181 = fcmp ogt float %178, %173
  %182 = select i1 %180, i1 true, i1 %181, !dbg !3267
  br i1 %182, label %212, label %183, !dbg !3267

183:                                              ; preds = %164
  call void @BtlChar_GetSnapPos(ptr noundef nonnull %0, ptr noundef nonnull %15, i32 noundef 0) #9, !dbg !3268
  call void @BtlChar_GetSnapPos(ptr noundef %140, ptr noundef nonnull %16, i32 noundef 0) #9, !dbg !3269
  %184 = load i32, ptr %131, align 4, !dbg !3270
  %185 = call float @BtlCharApi_GetRadius(i32 noundef %184) #9, !dbg !3271
  %186 = load i32, ptr addrspace(271) %171, align 4, !dbg !3272
  %187 = call float @BtlCharApi_GetRadius(i32 noundef %186) #9, !dbg !3273
  %188 = fadd float %185, %187, !dbg !3274
    #dbg_value(float %188, !2999, !DIExpression(), !3043)
  %189 = load float, ptr %15, align 4, !dbg !3275
  %190 = load float, ptr %16, align 4, !dbg !3277
  %191 = fsub float %189, %190, !dbg !3278
  %192 = load float, ptr %132, align 4, !dbg !3279
  %193 = load float, ptr %133, align 4, !dbg !3280
  %194 = fsub float %192, %193, !dbg !3281
  %195 = load float, ptr addrspace(271) %166, align 4, !dbg !3282
  %196 = load float, ptr addrspace(271) %168, align 4, !dbg !3283
  %197 = fsub float %195, %196, !dbg !3284
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 8, !dbg !3285
  %199 = load float, ptr addrspace(271) %198, align 4, !dbg !3285
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 8, !dbg !3286
  %201 = load float, ptr addrspace(271) %200, align 4, !dbg !3286
  %202 = fsub float %199, %201, !dbg !3287
  %203 = call fastcc i32 @GS_Separate(float noundef %191, float noundef %194, float noundef %197, float noundef %202, float noundef %188, ptr noundef %17, ptr noundef %18) #11, !dbg !3288
  %204 = icmp eq i32 %203, 0, !dbg !3289
  br i1 %204, label %212, label %205, !dbg !3290

205:                                              ; preds = %183
  %206 = load float, ptr addrspace(271) %168, align 4, !dbg !3291
  %207 = load float, ptr %17, align 4, !dbg !3293
  %208 = fadd float %206, %207, !dbg !3294
  store float %208, ptr addrspace(271) %166, align 4, !dbg !3295
  %209 = load float, ptr addrspace(271) %200, align 4, !dbg !3296
  %210 = load float, ptr %18, align 4, !dbg !3297
  %211 = fadd float %209, %210, !dbg !3298
  store float %211, ptr addrspace(271) %198, align 4, !dbg !3299
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 94) #9, !dbg !3300
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 95) #9, !dbg !3301
    #dbg_value(i32 1, !2985, !DIExpression(), !3047)
  br label %212, !dbg !3302

212:                                              ; preds = %183, %205, %164, %139, %143, %146, %149, %152, %155, %158, %161, %134
  %213 = phi i32 [ %135, %164 ], [ %135, %134 ], [ %135, %139 ], [ %135, %161 ], [ %135, %158 ], [ %135, %155 ], [ %135, %152 ], [ %135, %149 ], [ %135, %146 ], [ %135, %143 ], [ 1, %205 ], [ %135, %183 ], !dbg !3047
    #dbg_value(i32 %213, !2985, !DIExpression(), !3047)
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #10, !dbg !3303
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #10, !dbg !3303
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #10, !dbg !3303
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #10, !dbg !3303
  %214 = add nuw nsw i32 %136, 1, !dbg !3304
    #dbg_value(i32 %214, !2986, !DIExpression(), !3047)
  %215 = icmp eq i32 %214, %128, !dbg !3305
  br i1 %215, label %216, label %134, !dbg !3306, !llvm.loop !3307

216:                                              ; preds = %212, %127, %99, %104, %107, %110, %113, %117, %121, %124
  %217 = phi i32 [ %100, %99 ], [ %100, %124 ], [ %100, %121 ], [ %100, %117 ], [ %100, %113 ], [ %100, %110 ], [ %100, %107 ], [ %100, %104 ], [ %100, %127 ], [ %213, %212 ], !dbg !3047
  ret i32 %217, !dbg !3309
}

; Function Attrs: noimplicitfloat
declare !dbg !3310 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3311 dso_local i32 @Port_NetActive() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3314 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3315 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3316 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !3317 dso_local i32 @BtlParam_GetUnk2(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @GS_Separate(float noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4, ptr noundef nonnull writeonly captures(none) %5, ptr noundef nonnull writeonly captures(none) %6) unnamed_addr #3 !dbg !3318 {
    #dbg_value(float %0, !3324, !DIExpression(), !3359)
    #dbg_value(float %1, !3325, !DIExpression(), !3359)
    #dbg_value(float %2, !3326, !DIExpression(), !3359)
    #dbg_value(float %3, !3327, !DIExpression(), !3359)
    #dbg_value(float %4, !3328, !DIExpression(), !3359)
    #dbg_value(ptr %5, !3329, !DIExpression(), !3359)
    #dbg_value(ptr %6, !3330, !DIExpression(), !3359)
  %8 = fmul float %4, %4, !dbg !3360
    #dbg_value(float %8, !3331, !DIExpression(), !3359)
  %9 = fmul float %0, %0, !dbg !3361
  %10 = fmul float %1, %1, !dbg !3362
  %11 = fadd float %9, %10, !dbg !3363
    #dbg_value(float %11, !3332, !DIExpression(), !3359)
  %12 = fmul float %2, %2, !dbg !3364
  %13 = fmul float %3, %3, !dbg !3365
  %14 = fadd float %12, %13, !dbg !3366
    #dbg_value(float %14, !3333, !DIExpression(), !3359)
  %15 = fsub float %2, %0, !dbg !3367
    #dbg_value(float %15, !3334, !DIExpression(), !3359)
  %16 = fsub float %3, %1, !dbg !3368
    #dbg_value(float %16, !3335, !DIExpression(), !3359)
  %17 = fmul float %15, %15, !dbg !3369
  %18 = fmul float %16, %16, !dbg !3370
  %19 = fadd float %17, %18, !dbg !3371
    #dbg_value(float %19, !3336, !DIExpression(), !3359)
  %20 = fcmp ogt float %4, 0.000000e+00, !dbg !3372
  br i1 %20, label %21, label %97, !dbg !3374

21:                                               ; preds = %7
  %22 = tail call i32 @__fpclassifyf(float noundef %4) #9, !dbg !3375
  %23 = and i32 %22, 256, !dbg !3376
  %24 = icmp eq i32 %23, 0, !dbg !3377
  br i1 %24, label %25, label %97, !dbg !3378

25:                                               ; preds = %21
  %26 = tail call i32 @__fpclassifyf(float noundef %11) #9, !dbg !3379
  %27 = and i32 %26, 256, !dbg !3380
  %28 = icmp eq i32 %27, 0, !dbg !3381
  br i1 %28, label %29, label %97, !dbg !3382

29:                                               ; preds = %25
  %30 = tail call i32 @__fpclassifyf(float noundef %14) #9, !dbg !3383
  %31 = and i32 %30, 256, !dbg !3384
  %32 = icmp eq i32 %31, 0, !dbg !3385
  br i1 %32, label %33, label %97, !dbg !3386

33:                                               ; preds = %29
  %34 = fcmp oge float %11, %8, !dbg !3387
  %35 = fcmp ogt float %19, 0x3E45798EE0000000
  %36 = and i1 %34, %35, !dbg !3388
  br i1 %36, label %37, label %78, !dbg !3388

37:                                               ; preds = %33
  %38 = fmul float %0, %15, !dbg !3389
  %39 = fmul float %1, %16, !dbg !3390
  %40 = fadd float %38, %39, !dbg !3391
    #dbg_value(float %40, !3337, !DIExpression(), !3392)
  %41 = fmul float %40, %40, !dbg !3393
  %42 = fsub float %11, %8, !dbg !3394
  %43 = fmul float %19, %42, !dbg !3395
  %44 = fsub float %41, %43, !dbg !3396
    #dbg_value(float %44, !3340, !DIExpression(), !3392)
  %45 = fcmp olt float %40, 0.000000e+00, !dbg !3397
  %46 = fcmp oge float %44, 0.000000e+00
  %47 = and i1 %45, %46, !dbg !3398
  br i1 %47, label %48, label %78, !dbg !3398

48:                                               ; preds = %37
  %49 = fneg float %40, !dbg !3399
  %50 = tail call float @Port_sqrtf(float noundef %44) #9, !dbg !3400
  %51 = fsub float %49, %50, !dbg !3401
  %52 = fdiv float %51, %19, !dbg !3402
    #dbg_value(float %52, !3341, !DIExpression(), !3403)
  %53 = fcmp ult float %52, 0.000000e+00, !dbg !3404
  %54 = fcmp ugt float %52, 1.000000e+00
  %55 = or i1 %53, %54, !dbg !3405
  br i1 %55, label %78, label %56, !dbg !3405

56:                                               ; preds = %48
  %57 = fmul float %15, %52, !dbg !3406
  %58 = fadd float %0, %57, !dbg !3407
    #dbg_value(float %58, !3344, !DIExpression(), !3408)
  %59 = fmul float %16, %52, !dbg !3409
  %60 = fadd float %1, %59, !dbg !3410
    #dbg_value(float %60, !3347, !DIExpression(), !3408)
  %61 = fdiv float %58, %4, !dbg !3411
    #dbg_value(float %61, !3348, !DIExpression(), !3408)
  %62 = fdiv float %60, %4, !dbg !3412
    #dbg_value(float %62, !3349, !DIExpression(), !3408)
  %63 = fsub float 1.000000e+00, %52, !dbg !3413
  %64 = fmul float %15, %63, !dbg !3414
    #dbg_value(float %64, !3350, !DIExpression(), !3408)
  %65 = fmul float %16, %63, !dbg !3415
    #dbg_value(float %65, !3351, !DIExpression(), !3408)
  %66 = fmul float %64, %61, !dbg !3416
  %67 = fmul float %65, %62, !dbg !3417
  %68 = fadd float %66, %67, !dbg !3418
    #dbg_value(float %68, !3352, !DIExpression(), !3408)
  %69 = fcmp olt float %68, 0.000000e+00, !dbg !3419
  %70 = fmul float %61, %68, !dbg !3421
  %71 = fsub float %64, %70, !dbg !3421
  %72 = fmul float %62, %68, !dbg !3421
  %73 = fsub float %65, %72, !dbg !3421
  %74 = select i1 %69, float %73, float %65, !dbg !3421
  %75 = select i1 %69, float %71, float %64, !dbg !3421
    #dbg_value(float %75, !3350, !DIExpression(), !3408)
    #dbg_value(float %74, !3351, !DIExpression(), !3408)
  %76 = fadd float %58, %75, !dbg !3422
  store float %76, ptr %5, align 4, !dbg !3423
  %77 = fadd float %60, %74, !dbg !3424
  br label %95

78:                                               ; preds = %37, %48, %33
  %79 = fcmp ult float %14, %8, !dbg !3425
  br i1 %79, label %80, label %97, !dbg !3427

80:                                               ; preds = %78
  %81 = fcmp ogt float %14, 0x3E45798EE0000000, !dbg !3428
  br i1 %81, label %82, label %87, !dbg !3429

82:                                               ; preds = %80
  %83 = tail call float @Port_sqrtf(float noundef %14) #9, !dbg !3430
  %84 = fdiv float %4, %83, !dbg !3431
    #dbg_value(float %84, !3353, !DIExpression(), !3432)
  %85 = fmul float %2, %84, !dbg !3433
  store float %85, ptr %5, align 4, !dbg !3434
  %86 = fmul float %3, %84, !dbg !3435
  br label %95, !dbg !3436

87:                                               ; preds = %80
  %88 = fcmp ogt float %11, 0x3E45798EE0000000, !dbg !3437
  br i1 %88, label %89, label %94, !dbg !3438

89:                                               ; preds = %87
  %90 = tail call float @Port_sqrtf(float noundef %11) #9, !dbg !3439
  %91 = fdiv float %4, %90, !dbg !3440
    #dbg_value(float %91, !3356, !DIExpression(), !3441)
  %92 = fmul float %0, %91, !dbg !3442
  store float %92, ptr %5, align 4, !dbg !3443
  %93 = fmul float %1, %91, !dbg !3444
  br label %95, !dbg !3445

94:                                               ; preds = %87
  store float %4, ptr %5, align 4, !dbg !3446
  br label %95

95:                                               ; preds = %89, %94, %82, %56
  %96 = phi float [ %77, %56 ], [ %86, %82 ], [ 0.000000e+00, %94 ], [ %93, %89 ]
  store float %96, ptr %6, align 4, !dbg !3359
  br label %97, !dbg !3448

97:                                               ; preds = %95, %78, %7, %21, %25, %29
  %98 = phi i32 [ 0, %21 ], [ 0, %78 ], [ 0, %7 ], [ 0, %29 ], [ 0, %25 ], [ 1, %95 ], !dbg !3359
  ret i32 %98, !dbg !3448
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local float @BtlMove_CalcVerticalSpeed(float noundef %0, float noundef %1) local_unnamed_addr #7 !dbg !3449 {
    #dbg_value(float %0, !3451, !DIExpression(), !3454)
    #dbg_value(float %1, !3452, !DIExpression(), !3454)
    #dbg_value(float 0.000000e+00, !3453, !DIExpression(), !3454)
  br label %3, !dbg !3455

3:                                                ; preds = %20, %2
  %4 = phi float [ %0, %2 ], [ %7, %20 ]
  %5 = phi float [ 0.000000e+00, %2 ], [ %21, %20 ], !dbg !3454
    #dbg_value(float %5, !3453, !DIExpression(), !3454)
    #dbg_value(float %4, !3451, !DIExpression(), !3454)
  %6 = fcmp ogt float %4, 0.000000e+00, !dbg !3456
  %7 = fsub float %4, %5, !dbg !3460
  br i1 %6, label %8, label %17, !dbg !3461

8:                                                ; preds = %3
    #dbg_value(float %7, !3451, !DIExpression(), !3454)
  %9 = fadd float %5, 0x3FEDA12F20000000, !dbg !3462
    #dbg_value(float %9, !3453, !DIExpression(), !3454)
  %10 = fcmp olt float %7, 0.000000e+00, !dbg !3464
  br i1 %10, label %11, label %20, !dbg !3466

11:                                               ; preds = %8
  %12 = fdiv float %7, %9, !dbg !3467
  %13 = fadd float %12, 1.000000e+00, !dbg !3467
  %14 = fmul float %13, 0x3FEDA12F20000000, !dbg !3469
  %15 = fadd float %14, 0xBFEDA12F20000000, !dbg !3470
  %16 = fadd float %9, %15, !dbg !3471
    #dbg_value(float %16, !3453, !DIExpression(), !3454)
  br label %28, !dbg !3472

17:                                               ; preds = %3
    #dbg_value(float %7, !3451, !DIExpression(), !3454)
  %18 = fadd float %5, 0xBFEDA12F20000000, !dbg !3473
    #dbg_value(float %18, !3453, !DIExpression(), !3454)
  %19 = fcmp ogt float %7, 0.000000e+00, !dbg !3475
  br i1 %19, label %22, label %20, !dbg !3477

20:                                               ; preds = %17, %8
  %21 = phi float [ %18, %17 ], [ %9, %8 ]
  br label %3, !dbg !3456

22:                                               ; preds = %17
  %23 = fdiv float %7, %18, !dbg !3478
  %24 = fadd float %23, 1.000000e+00, !dbg !3478
  %25 = fmul float %24, 0x3FEDA12F20000000, !dbg !3480
  %26 = fadd float %25, 0xBFEDA12F20000000, !dbg !3481
  %27 = fsub float %18, %26, !dbg !3482
    #dbg_value(float %27, !3453, !DIExpression(), !3454)
  br label %28, !dbg !3483

28:                                               ; preds = %22, %11
  %29 = phi float [ %16, %11 ], [ %27, %22 ], !dbg !3460
    #dbg_value(float %29, !3453, !DIExpression(), !3454)
  %30 = fadd float %1, %29, !dbg !3484
    #dbg_value(float %30, !3453, !DIExpression(), !3454)
  %31 = fcmp ogt float %30, 0x401DA12F20000000, !dbg !3485
  %32 = select i1 %31, float 0x401DA12F20000000, float %30, !dbg !3487
    #dbg_value(float %32, !3453, !DIExpression(), !3454)
  %33 = fcmp olt float %32, 0xC01DA12F20000000, !dbg !3488
  %34 = select i1 %33, float 0xC01DA12F20000000, float %32, !dbg !3490
    #dbg_value(float %34, !3453, !DIExpression(), !3454)
  ret float %34, !dbg !3491
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_AimVerticalAtOpponent(ptr noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !3492 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3508
    #dbg_assign(i1 poison, !3496, !DIExpression(), !3508, ptr %3, !DIExpression(), !3509)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3510
    #dbg_assign(i1 poison, !3497, !DIExpression(), !3510, ptr %4, !DIExpression(), !3509)
    #dbg_value(ptr %0, !3494, !DIExpression(), !3509)
    #dbg_value(i32 %1, !3495, !DIExpression(), !3509)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3511
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3512
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !3513
  %5 = icmp eq i32 %1, 0, !dbg !3514
  br i1 %5, label %10, label %6, !dbg !3515

6:                                                ; preds = %2
  call void @BtlOpp_GetVelocity(ptr noundef %0, ptr noundef nonnull %4) #9, !dbg !3516
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3517
  %8 = load float, ptr %7, align 4, !dbg !3517
  %9 = fmul float %8, 5.000000e-01, !dbg !3518
    #dbg_value(float %9, !3499, !DIExpression(), !3519)
    #dbg_value(float %15, !3503, !DIExpression(), !3519)
    #dbg_value(float %16, !3498, !DIExpression(), !3509)
  br label %10, !dbg !3520

10:                                               ; preds = %2, %6
  %11 = phi float [ %9, %6 ], [ 0.000000e+00, %2 ]
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3521
  %13 = load float, ptr %12, align 4, !dbg !3521
  %14 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !3521
  %15 = fadd float %13, %14, !dbg !3521
  %16 = call float @BtlMove_CalcVerticalSpeed(float noundef %15, float noundef %11) #11, !dbg !3521
    #dbg_value(float %16, !3498, !DIExpression(), !3509)
  %17 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3522
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 156, !dbg !3523
  store float %16, ptr %18, align 4, !dbg !3524
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3525
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3525
  ret void, !dbg !3526
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_BeginRiseToOpponent(ptr noundef %0) local_unnamed_addr #3 !dbg !3527 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3530
    #dbg_assign(i1 poison, !3496, !DIExpression(), !3530, ptr %2, !DIExpression(), !3531)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3537
    #dbg_value(ptr %0, !3529, !DIExpression(), !3538)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 138) #9, !dbg !3539
  %5 = icmp eq i32 %4, 0, !dbg !3540
  br i1 %5, label %6, label %34, !dbg !3541

6:                                                ; preds = %1
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !3542
  %8 = icmp eq i32 %7, 0, !dbg !3543
  br i1 %8, label %34, label %9, !dbg !3544

9:                                                ; preds = %6
  tail call void @BtlMove_TurnYaw(ptr noundef %0, i32 noundef 2, float noundef 0x400921FB40000000) #11, !dbg !3545
    #dbg_assign(i1 poison, !979, !DIExpression(), !3546, ptr poison, !DIExpression(), !3547)
    #dbg_value(ptr %0, !971, !DIExpression(), !3547)
    #dbg_value(i32 5, !972, !DIExpression(), !3547)
    #dbg_value(float 0x400921FB40000000, !973, !DIExpression(), !3547)
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3549
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !3550
    #dbg_value(ptr addrspace(271) %11, !980, !DIExpression(), !3547)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 144, !dbg !3551
    #dbg_value(float 0.000000e+00, !981, !DIExpression(), !3547)
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !3552
  %14 = fsub float 0.000000e+00, %13, !dbg !3553
  %15 = tail call float @BtlUtil_WrapAngle(float noundef %14) #9, !dbg !3554
    #dbg_value(float %15, !982, !DIExpression(), !3547)
  %16 = fcmp olt float %15, 0xC00921FB40000000, !dbg !3555
  %17 = select i1 %16, float 0xC00921FB40000000, float %15, !dbg !3556
    #dbg_value(float %17, !982, !DIExpression(), !3547)
  %18 = fcmp ogt float %17, 0x400921FB40000000, !dbg !3557
  %19 = select i1 %18, float 0x400921FB40000000, float %17, !dbg !3558
    #dbg_value(float %19, !982, !DIExpression(), !3547)
  %20 = load float, ptr addrspace(271) %12, align 4, !dbg !3559
  %21 = fadd float %20, %19, !dbg !3560
  %22 = tail call float @BtlUtil_WrapAngle(float noundef %21) #9, !dbg !3561
  store float %22, ptr addrspace(271) %12, align 4, !dbg !3562
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 216, !dbg !3563
  store float 0.000000e+00, ptr addrspace(271) %23, align 4, !dbg !3564
  tail call void @BtlMove_SetDirection(ptr noundef %0, i32 noundef 2) #11, !dbg !3565
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 14) #9, !dbg !3566
    #dbg_assign(i1 poison, !3497, !DIExpression(), !3537, ptr %3, !DIExpression(), !3531)
    #dbg_value(ptr %0, !3494, !DIExpression(), !3531)
    #dbg_value(i32 1, !3495, !DIExpression(), !3531)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3567
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3568
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %2) #9, !dbg !3569
  call void @BtlOpp_GetVelocity(ptr noundef %0, ptr noundef nonnull %3) #9, !dbg !3570
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3571
  %25 = load float, ptr %24, align 4, !dbg !3571
  %26 = fmul float %25, 5.000000e-01, !dbg !3572
    #dbg_value(float %26, !3499, !DIExpression(), !3573)
    #dbg_value(float %30, !3503, !DIExpression(), !3573)
    #dbg_value(float %31, !3498, !DIExpression(), !3531)
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3574
  %28 = load float, ptr %27, align 4, !dbg !3574
  %29 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #9, !dbg !3574
  %30 = fadd float %28, %29, !dbg !3574
  %31 = call float @BtlMove_CalcVerticalSpeed(float noundef %30, float noundef %26) #11, !dbg !3574
  %32 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3575
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 156, !dbg !3576
  store float %31, ptr %33, align 4, !dbg !3577
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3578
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3578
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 129) #9, !dbg !3579
  br label %34, !dbg !3580

34:                                               ; preds = %6, %9, %1
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 130) #9, !dbg !3581
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 138) #9, !dbg !3582
  ret void, !dbg !3583
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local float @BtlMove_CalcJumpSpeed(float noundef %0) local_unnamed_addr #7 !dbg !3584 {
    #dbg_value(float %0, !3586, !DIExpression(), !3588)
    #dbg_value(float 0.000000e+00, !3587, !DIExpression(), !3588)
  br label %2, !dbg !3589

2:                                                ; preds = %2, %1
  %3 = phi float [ %0, %1 ], [ %5, %2 ]
  %4 = phi float [ 0.000000e+00, %1 ], [ %6, %2 ], !dbg !3588
    #dbg_value(float %4, !3587, !DIExpression(), !3588)
    #dbg_value(float %3, !3586, !DIExpression(), !3588)
  %5 = fsub float %3, %4, !dbg !3590
    #dbg_value(float %5, !3586, !DIExpression(), !3588)
  %6 = fadd float %4, 0x3FDDA12F20000000, !dbg !3593
    #dbg_value(float %6, !3587, !DIExpression(), !3588)
  %7 = fcmp olt float %5, 0.000000e+00, !dbg !3594
  br i1 %7, label %8, label %2, !dbg !3596

8:                                                ; preds = %2
  %9 = fdiv float %5, %6, !dbg !3597
  %10 = fadd float %9, 1.000000e+00, !dbg !3597
  %11 = fmul float %10, 0x3FDDA12F20000000, !dbg !3599
  %12 = fadd float %11, 0xBFDDA12F20000000, !dbg !3600
  %13 = fadd float %6, %12, !dbg !3601
    #dbg_value(float %13, !3587, !DIExpression(), !3588)
  %14 = fneg float %13, !dbg !3602
  ret float %14, !dbg !3603
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetImpulse(ptr noundef %0, ptr noundef %1) local_unnamed_addr #3 !dbg !3604 {
    #dbg_value(ptr %0, !3606, !DIExpression(), !3609)
    #dbg_value(ptr %1, !3607, !DIExpression(), !3609)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3610
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 112, !dbg !3611
    #dbg_value(ptr addrspace(271) poison, !3608, !DIExpression(), !3609)
  %5 = tail call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !3612
  %6 = tail call float @Vec3_Length(ptr noundef %1) #9, !dbg !3614
  %7 = fcmp olt float %5, %6, !dbg !3615
  br i1 %7, label %8, label %9, !dbg !3616

8:                                                ; preds = %2
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #9, !dbg !3617
  br label %9, !dbg !3619

9:                                                ; preds = %8, %2
  ret void, !dbg !3620
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetImpulseDir(ptr noundef %0, ptr noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !3621 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3629
    #dbg_assign(i1 poison, !3628, !DIExpression(), !3629, ptr %4, !DIExpression(), !3630)
    #dbg_value(ptr %0, !3625, !DIExpression(), !3630)
    #dbg_value(ptr %1, !3626, !DIExpression(), !3630)
    #dbg_value(float %2, !3627, !DIExpression(), !3630)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3631
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef %1, float noundef %2) #9, !dbg !3632
    #dbg_value(ptr %0, !3606, !DIExpression(), !3633)
    #dbg_value(ptr %4, !3607, !DIExpression(), !3633)
  %5 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3635
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 112, !dbg !3636
    #dbg_value(ptr addrspace(271) poison, !3608, !DIExpression(), !3633)
  %7 = call float @Vec3_Length(ptr noundef nonnull %6) #9, !dbg !3637
  %8 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !3638
  %9 = fcmp olt float %7, %8, !dbg !3639
  br i1 %9, label %10, label %11, !dbg !3640

10:                                               ; preds = %3
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %4) #9, !dbg !3641
  br label %11, !dbg !3642

11:                                               ; preds = %3, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3643
  ret void, !dbg !3644
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_SetImpulseYaw(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #3 !dbg !3645 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3651
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3652
    #dbg_assign(i1 poison, !3650, !DIExpression(), !3652, ptr %5, !DIExpression(), !3653)
    #dbg_value(ptr %0, !3647, !DIExpression(), !3653)
    #dbg_value(float %1, !3648, !DIExpression(), !3653)
    #dbg_value(float %2, !3649, !DIExpression(), !3653)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !3654
  %6 = tail call float @Mathf_Sin(float noundef %1) #9, !dbg !3655
  store float %6, ptr %5, align 4, !dbg !3656, !DIAssignID !3657
    #dbg_assign(float %6, !3650, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3657, ptr %5, !DIExpression(), !3653)
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !3658
  store float 0.000000e+00, ptr %7, align 4, !dbg !3659, !DIAssignID !3660
    #dbg_assign(float 0.000000e+00, !3650, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3660, ptr %7, !DIExpression(), !3653)
  %8 = tail call float @Mathf_Cos(float noundef %1) #9, !dbg !3661
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !3662
  store float %8, ptr %9, align 4, !dbg !3663, !DIAssignID !3664
    #dbg_assign(float %8, !3650, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3664, ptr %9, !DIExpression(), !3653)
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !3665
  store float 0.000000e+00, ptr %10, align 4, !dbg !3666, !DIAssignID !3667
    #dbg_assign(float 0.000000e+00, !3650, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3667, ptr %10, !DIExpression(), !3653)
    #dbg_assign(i1 poison, !3628, !DIExpression(), !3651, ptr %4, !DIExpression(), !3668)
    #dbg_value(ptr %0, !3625, !DIExpression(), !3668)
    #dbg_value(ptr %5, !3626, !DIExpression(), !3668)
    #dbg_value(float %2, !3627, !DIExpression(), !3668)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3670
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %5, float noundef %2) #9, !dbg !3671
    #dbg_value(ptr %0, !3606, !DIExpression(), !3672)
    #dbg_value(ptr %4, !3607, !DIExpression(), !3672)
  %11 = call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3674
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 112, !dbg !3675
    #dbg_value(ptr addrspace(271) poison, !3608, !DIExpression(), !3672)
  %13 = call float @Vec3_Length(ptr noundef nonnull %12) #9, !dbg !3676
  %14 = call float @Vec3_Length(ptr noundef nonnull %4) #9, !dbg !3677
  %15 = fcmp olt float %13, %14, !dbg !3678
  br i1 %15, label %16, label %17, !dbg !3679

16:                                               ; preds = %3
  call void @Vec4_Copy(ptr noundef nonnull %12, ptr noundef nonnull %4) #9, !dbg !3680
  br label %17, !dbg !3681

17:                                               ; preds = %3, %16
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3682
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !3683
  ret void, !dbg !3684
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_DeflectAtStageLimit(ptr noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !3685 {
    #dbg_value(ptr %0, !3687, !DIExpression(), !3693)
    #dbg_value(i32 %1, !3688, !DIExpression(), !3693)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3694
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3695
    #dbg_value(ptr addrspace(271) %4, !3689, !DIExpression(), !3693)
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 20) #9, !dbg !3696
  %6 = icmp eq i32 %5, 0, !dbg !3697
  br i1 %6, label %36, label %7, !dbg !3698

7:                                                ; preds = %2
  %8 = tail call float @BtlUtil_LengthXZ(ptr noundef %3) #9, !dbg !3699
  %9 = fcmp ogt float %8, 0.000000e+00, !dbg !3700
  br i1 %9, label %10, label %36, !dbg !3701

10:                                               ; preds = %7
  %11 = load float, ptr addrspace(271) %4, align 4, !dbg !3702
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 48, !dbg !3704
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !3705
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !3705
  %15 = fmul float %11, %14, !dbg !3706
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !3707
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !3707
  %18 = load float, ptr addrspace(271) %12, align 4, !dbg !3708
  %19 = fmul float %17, %18, !dbg !3709
  %20 = fcmp ogt float %15, %19, !dbg !3710
  br i1 %20, label %21, label %24, !dbg !3711

21:                                               ; preds = %10
  %22 = fneg float %11, !dbg !3712
  %23 = tail call float @Port_atan2f(float noundef %17, float noundef %22) #9, !dbg !3714
    #dbg_value(float %23, !3690, !DIExpression(), !3715)
  br label %27, !dbg !3716

24:                                               ; preds = %10
  %25 = fneg float %17, !dbg !3717
  %26 = tail call float @Port_atan2f(float noundef %25, float noundef %11) #9, !dbg !3719
    #dbg_value(float %26, !3690, !DIExpression(), !3715)
  br label %27

27:                                               ; preds = %24, %21
  %28 = phi float [ %23, %21 ], [ %26, %24 ], !dbg !3720
    #dbg_value(float %28, !3690, !DIExpression(), !3715)
  %29 = icmp eq i32 %1, 0, !dbg !3721
  br i1 %29, label %33, label %30, !dbg !3723

30:                                               ; preds = %27
  %31 = fadd float %28, 0x400921FB40000000, !dbg !3724
  %32 = tail call float @BtlUtil_WrapAngle(float noundef %31) #9, !dbg !3726
    #dbg_value(float %32, !3690, !DIExpression(), !3715)
  br label %33, !dbg !3727

33:                                               ; preds = %30, %27
  %34 = phi float [ %32, %30 ], [ %28, %27 ], !dbg !3715
    #dbg_value(float %34, !3690, !DIExpression(), !3715)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 148, !dbg !3728
  store float %34, ptr addrspace(271) %35, align 4, !dbg !3729
  br label %36, !dbg !3730

36:                                               ; preds = %33, %7, %2
  %37 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 21) #9, !dbg !3731
  %38 = icmp eq i32 %37, 0, !dbg !3733
  br i1 %38, label %48, label %39, !dbg !3734

39:                                               ; preds = %36
  %40 = icmp eq i32 %1, 0, !dbg !3735
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3738
  %42 = load float, ptr addrspace(271) %41, align 4, !dbg !3738
  br i1 %40, label %45, label %43, !dbg !3739

43:                                               ; preds = %39
  %44 = fcmp ogt float %42, 0.000000e+00, !dbg !3740
  br i1 %44, label %47, label %48, !dbg !3743

45:                                               ; preds = %39
  %46 = fcmp olt float %42, 0.000000e+00, !dbg !3744
  br i1 %46, label %47, label %48, !dbg !3747

47:                                               ; preds = %45, %43
  store float 0.000000e+00, ptr addrspace(271) %41, align 4, !dbg !3738
  br label %48, !dbg !3748

48:                                               ; preds = %47, %43, %45, %36
  %49 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 22) #9, !dbg !3748
  %50 = icmp eq i32 %49, 0, !dbg !3750
  br i1 %50, label %60, label %51, !dbg !3751

51:                                               ; preds = %48
  %52 = icmp eq i32 %1, 0, !dbg !3752
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 144, !dbg !3755
  %54 = load float, ptr addrspace(271) %53, align 4, !dbg !3755
  br i1 %52, label %57, label %55, !dbg !3756

55:                                               ; preds = %51
  %56 = fcmp olt float %54, 0.000000e+00, !dbg !3757
  br i1 %56, label %59, label %60, !dbg !3760

57:                                               ; preds = %51
  %58 = fcmp ogt float %54, 0.000000e+00, !dbg !3761
  br i1 %58, label %59, label %60, !dbg !3764

59:                                               ; preds = %57, %55
  store float 0.000000e+00, ptr addrspace(271) %53, align 4, !dbg !3755
  br label %60, !dbg !3765

60:                                               ; preds = %59, %55, %57, %48
  ret void, !dbg !3765
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlMove_ApplyImpulse(ptr noundef %0) local_unnamed_addr #3 !dbg !3766 {
    #dbg_value(ptr %0, !3768, !DIExpression(), !3774)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3775
    #dbg_value(ptr addrspace(271) poison, !3769, !DIExpression(), !3774)
  %3 = tail call i32 @BtlChars_IsTimeStopped() #9, !dbg !3776
  %4 = icmp eq i32 %3, 0, !dbg !3777
  br i1 %4, label %5, label %16, !dbg !3778

5:                                                ; preds = %1
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3779
    #dbg_value(ptr addrspace(271) %6, !3769, !DIExpression(), !3774)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !3780
    #dbg_value(ptr addrspace(271) %7, !3770, !DIExpression(), !3781)
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3782
  tail call void @Vec4_Add(ptr noundef %2, ptr noundef %2, ptr noundef %8) #9, !dbg !3783
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !3784
  store float 1.000000e+00, ptr addrspace(271) %9, align 4, !dbg !3785
  %10 = tail call float @Vec3_Length(ptr noundef %8) #9, !dbg !3786
    #dbg_value(float %10, !3773, !DIExpression(), !3781)
  %11 = fcmp olt float %10, 0x3FE3C0CA00000000, !dbg !3787
  br i1 %11, label %12, label %13, !dbg !3789

12:                                               ; preds = %5
  tail call void @Vec4_SetZero(ptr noundef %8) #9, !dbg !3790
  br label %16, !dbg !3792

13:                                               ; preds = %5
  %14 = fadd float %10, 0xBFE3C0CA00000000, !dbg !3793
  %15 = fdiv float %14, %10, !dbg !3795
  tail call void @Vec4_Scale(ptr noundef %8, ptr noundef %8, float noundef %15) #9, !dbg !3796
  br label %16

16:                                               ; preds = %12, %13, %1
  ret i32 undef, !dbg !3797
}

; Function Attrs: noimplicitfloat
declare !dbg !3798 dso_local i32 @BtlChars_IsTimeStopped() local_unnamed_addr #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_UpdateHoverOffset(ptr noundef %0) local_unnamed_addr #3 !dbg !3799 {
    #dbg_value(ptr %0, !3801, !DIExpression(), !3807)
  %2 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #9, !dbg !3808
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3809
    #dbg_value(ptr addrspace(271) %3, !3802, !DIExpression(), !3807)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !3810
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !3811
  tail call void @Vec4_SetZero(ptr noundef %5) #9, !dbg !3812
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 41) #9, !dbg !3813
  %7 = icmp eq i32 %6, 0, !dbg !3815
  br i1 %7, label %10, label %8, !dbg !3816

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !3817
  store float 0.000000e+00, ptr addrspace(271) %9, align 4, !dbg !3819
  br label %10, !dbg !3820

10:                                               ; preds = %8, %1
  %11 = tail call i32 @BtlChars_IsTimeStopped() #9, !dbg !3821
  %12 = icmp eq i32 %11, 0, !dbg !3823
  br i1 %12, label %13, label %70, !dbg !3824

13:                                               ; preds = %10
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #9, !dbg !3825
  %15 = icmp eq i32 %14, 0, !dbg !3827
  br i1 %15, label %24, label %16, !dbg !3828

16:                                               ; preds = %13
  %17 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 28) #9, !dbg !3829
  %18 = icmp eq i32 %17, 0, !dbg !3830
  br i1 %18, label %24, label %19, !dbg !3831

19:                                               ; preds = %16
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !3832
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !3832
  %22 = fadd float %21, 0x3FBACEE9C0000000, !dbg !3834
  %23 = tail call float @BtlUtil_WrapAngle(float noundef %22) #9, !dbg !3835
  store float %23, ptr addrspace(271) %20, align 4, !dbg !3836
  br label %48, !dbg !3837

24:                                               ; preds = %16, %13
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 168, !dbg !3838
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !3838
  %27 = fcmp ogt float %26, 0x3FF921FB40000000, !dbg !3841
  %28 = fsub float 0x400921FB40000000, %26, !dbg !3842
  %29 = select i1 %27, float %28, float %26, !dbg !3842
  %30 = fcmp olt float %29, 0xBFF921FB40000000, !dbg !3843
  %31 = fsub float 0xC00921FB40000000, %29, !dbg !3845
  %32 = select i1 %30, float %31, float %29, !dbg !3845
  %33 = or i1 %27, %30, !dbg !3846
  br i1 %33, label %34, label %35, !dbg !3848

34:                                               ; preds = %24
  store float %32, ptr addrspace(271) %25, align 4, !dbg !3846
  br label %35, !dbg !3846

35:                                               ; preds = %24, %34
  %36 = fcmp ogt float %32, 0.000000e+00, !dbg !3846
  br i1 %36, label %37, label %41, !dbg !3849

37:                                               ; preds = %35
  %38 = fadd float %32, 0xBFBACEE9C0000000, !dbg !3850
  store float %38, ptr addrspace(271) %25, align 4, !dbg !3852
  %39 = fcmp olt float %38, 0.000000e+00, !dbg !3853
  br i1 %39, label %40, label %41, !dbg !3855

40:                                               ; preds = %37
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !3856
  br label %48, !dbg !3858

41:                                               ; preds = %35, %37
  %42 = phi float [ %38, %37 ], [ %32, %35 ], !dbg !3860
  %43 = fcmp olt float %42, 0.000000e+00, !dbg !3861
  br i1 %43, label %44, label %48, !dbg !3862

44:                                               ; preds = %41
  %45 = fadd float %42, 0x3FBACEE9C0000000, !dbg !3863
  store float %45, ptr addrspace(271) %25, align 4, !dbg !3865
  %46 = fcmp ogt float %45, 0.000000e+00, !dbg !3866
  br i1 %46, label %47, label %48, !dbg !3868

47:                                               ; preds = %44
  store float 0.000000e+00, ptr addrspace(271) %25, align 4, !dbg !3869
  br label %48, !dbg !3871

48:                                               ; preds = %40, %41, %47, %44, %19
  %49 = phi float [ 0.000000e+00, %40 ], [ %42, %41 ], [ 0.000000e+00, %47 ], [ %45, %44 ], [ %23, %19 ], !dbg !3872
  %50 = tail call float @Mathf_Sin(float noundef %49) #9, !dbg !3873
  %51 = fmul float %50, 2.000000e+00, !dbg !3874
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 36, !dbg !3875
  store float %51, ptr addrspace(271) %52, align 4, !dbg !3876
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 4072, !dbg !3877
  %54 = load i32, ptr %53, align 4, !dbg !3877
  %55 = icmp sgt i32 %54, 0, !dbg !3878
  br i1 %55, label %56, label %70, !dbg !3879

56:                                               ; preds = %48
  %57 = and i32 %54, 1, !dbg !3880
  %58 = uitofp nneg i32 %57 to float, !dbg !3881
  %59 = fadd float %58, -5.000000e-01, !dbg !3882
  %60 = fmul float %59, 5.000000e-01, !dbg !3883
    #dbg_value(float %60, !3804, !DIExpression(), !3884)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 148, !dbg !3885
  %62 = load float, ptr addrspace(271) %61, align 4, !dbg !3885
  %63 = tail call float @Mathf_Cos(float noundef %62) #9, !dbg !3886
  %64 = fneg float %63, !dbg !3887
  %65 = fmul float %60, %64, !dbg !3888
  store float %65, ptr addrspace(271) %4, align 4, !dbg !3889
  %66 = load float, ptr addrspace(271) %61, align 4, !dbg !3890
  %67 = tail call float @Mathf_Sin(float noundef %66) #9, !dbg !3891
  %68 = fmul float %60, %67, !dbg !3892
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !3893
  store float %68, ptr addrspace(271) %69, align 4, !dbg !3894
  br label %70, !dbg !3895

70:                                               ; preds = %48, %56, %10
  ret void, !dbg !3896
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlMove_UpdateDefenseTimers(ptr noundef %0) local_unnamed_addr #3 !dbg !3897 {
    #dbg_value(ptr %0, !3899, !DIExpression(), !3902)
  %2 = tail call i32 @BtlInput_TestAction(ptr noundef %0, i32 noundef 39, i32 noundef 1) #9, !dbg !3903
    #dbg_value(i32 %2, !3900, !DIExpression(), !3902)
  %3 = tail call float @BtlMember_GetHealthRatio(ptr noundef %0) #9, !dbg !3904
    #dbg_value(float %3, !3901, !DIExpression(), !3902)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 5) #9, !dbg !3905
  %5 = icmp eq i32 %4, 0, !dbg !3907
  %6 = select i1 %5, i32 0, i32 %2, !dbg !3908
    #dbg_value(i32 %6, !3900, !DIExpression(), !3902)
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 300) #9, !dbg !3909
  %8 = icmp eq i32 %7, 0, !dbg !3911
  br i1 %8, label %13, label %9, !dbg !3912

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4204, !dbg !3913
  store i32 -30, ptr %10, align 4, !dbg !3915
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4220, !dbg !3916
  store i32 -30, ptr %11, align 4, !dbg !3917
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4200, !dbg !3918
  br label %19, !dbg !3919

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4200
  %15 = load i32, ptr %14, align 4, !dbg !3921
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4200, !dbg !3918
  %17 = add nsw i32 %15, -1, !dbg !3922
  store i32 %17, ptr %16, align 4, !dbg !3923
  %18 = icmp slt i32 %15, -29, !dbg !3924
  br i1 %18, label %19, label %29, !dbg !3925

19:                                               ; preds = %9, %13
  %20 = phi ptr [ %12, %9 ], [ %16, %13 ]
  store i32 -30, ptr %20, align 4, !dbg !3926
  %21 = icmp eq i32 %6, 0, !dbg !3928
  br i1 %21, label %42, label %22, !dbg !3930

22:                                               ; preds = %19
  %23 = fcmp olt float %3, 0x3FD3333320000000, !dbg !3931
  br i1 %23, label %24, label %25, !dbg !3934

24:                                               ; preds = %22
  store i32 2, ptr %20, align 4, !dbg !3935
  br label %37, !dbg !3937

25:                                               ; preds = %22
  %26 = fcmp olt float %3, 0x3FE6666660000000, !dbg !3938
  br i1 %26, label %27, label %28, !dbg !3940

27:                                               ; preds = %25
  store i32 3, ptr %20, align 4, !dbg !3941
  br label %37, !dbg !3943

28:                                               ; preds = %25
  store i32 4, ptr %20, align 4, !dbg !3944
  br label %37

29:                                               ; preds = %13
  %30 = icmp eq i32 %6, 0, !dbg !3946
  br i1 %30, label %32, label %31, !dbg !3949

31:                                               ; preds = %29
  store i32 -1, ptr %16, align 4, !dbg !3950
  br label %32, !dbg !3952

32:                                               ; preds = %31, %29
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !3953
  %34 = load i32, ptr %33, align 4, !dbg !3953
  %35 = icmp eq i32 %34, 1, !dbg !3955
  br i1 %35, label %37, label %36, !dbg !3956

36:                                               ; preds = %32
  store i32 -30, ptr %16, align 4, !dbg !3957
  br label %37, !dbg !3959

37:                                               ; preds = %32, %36, %27, %28, %24
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 4204, !dbg !3960
  %39 = load i32, ptr %38, align 4, !dbg !3961
  %40 = add nsw i32 %39, -1, !dbg !3962
  store i32 %40, ptr %38, align 4, !dbg !3963
  %41 = icmp slt i32 %39, -29, !dbg !3964
  br i1 %41, label %47, label %54, !dbg !3966

42:                                               ; preds = %19
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4204, !dbg !3960
  %44 = load i32, ptr %43, align 4, !dbg !3961
  %45 = tail call i32 @llvm.smax.i32(i32 %44, i32 -29), !dbg !3967
  %46 = add nsw i32 %45, -1, !dbg !3967
  store i32 %46, ptr %43, align 4, !dbg !3968
  br label %57, !dbg !3967

47:                                               ; preds = %37
  store i32 -30, ptr %38, align 4, !dbg !3969
  %48 = icmp eq i32 %6, 0, !dbg !3971
  br i1 %48, label %57, label %49, !dbg !3973

49:                                               ; preds = %47
  %50 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 312) #9, !dbg !3974
  %51 = icmp eq i32 %50, 0, !dbg !3977
  br i1 %51, label %53, label %52, !dbg !3978

52:                                               ; preds = %49
  store i32 4, ptr %38, align 4, !dbg !3979
  br label %57, !dbg !3981

53:                                               ; preds = %49
  store i32 2, ptr %38, align 4, !dbg !3982
  br label %57

54:                                               ; preds = %37
  %55 = icmp eq i32 %6, 0, !dbg !3984
  br i1 %55, label %57, label %56, !dbg !3987

56:                                               ; preds = %54
  store i32 -1, ptr %38, align 4, !dbg !3988
  br label %57, !dbg !3990

57:                                               ; preds = %42, %54, %56, %47, %53, %52
  %58 = phi ptr [ %38, %54 ], [ %38, %56 ], [ %38, %47 ], [ %38, %53 ], [ %38, %52 ], [ %43, %42 ]
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 4208, !dbg !3991
  %60 = load i32, ptr %59, align 4, !dbg !3992
  %61 = add nsw i32 %60, -1, !dbg !3993
  store i32 %61, ptr %59, align 4, !dbg !3994
  %62 = icmp slt i32 %60, -29, !dbg !3995
  br i1 %62, label %63, label %66, !dbg !3997

63:                                               ; preds = %57
  store i32 -30, ptr %59, align 4, !dbg !3998
  %64 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 38, i32 noundef 1) #9, !dbg !4000
  %65 = icmp eq i32 %64, 0, !dbg !4002
  br i1 %65, label %71, label %69, !dbg !4003

66:                                               ; preds = %57
  %67 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 38, i32 noundef 1) #9, !dbg !4004
  %68 = icmp eq i32 %67, 0, !dbg !4007
  br i1 %68, label %71, label %69, !dbg !4008

69:                                               ; preds = %66, %63
  %70 = phi i32 [ 1, %63 ], [ -1, %66 ]
  store i32 %70, ptr %59, align 4, !dbg !4009
  br label %71, !dbg !4010

71:                                               ; preds = %69, %66, %63
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 4212, !dbg !4010
  %73 = load i32, ptr %72, align 4, !dbg !4011
  %74 = add nsw i32 %73, -1, !dbg !4012
  store i32 %74, ptr %72, align 4, !dbg !4013
  %75 = icmp slt i32 %73, -14, !dbg !4014
  br i1 %75, label %76, label %84, !dbg !4016

76:                                               ; preds = %71
  store i32 -15, ptr %72, align 4, !dbg !4017
  %77 = tail call i32 @BtlInput_TestAction(ptr noundef nonnull %0, i32 noundef 43, i32 noundef 1) #9, !dbg !4019
  %78 = icmp eq i32 %77, 0, !dbg !4021
  br i1 %78, label %84, label %79, !dbg !4022

79:                                               ; preds = %76
  %80 = tail call i32 @BtlParam_GetFlags2(ptr noundef nonnull %0) #9, !dbg !4023
  %81 = and i32 %80, 32, !dbg !4024
  %82 = icmp eq i32 %81, 0, !dbg !4025
  br i1 %82, label %84, label %83, !dbg !4026

83:                                               ; preds = %79
  store i32 5, ptr %72, align 4, !dbg !4027
  br label %84, !dbg !4029

84:                                               ; preds = %76, %79, %83, %71
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 4216, !dbg !4030
  %86 = load i32, ptr %85, align 4, !dbg !4031
  %87 = add nsw i32 %86, -1, !dbg !4032
  %88 = icmp slt i32 %86, -29, !dbg !4033
  %89 = icmp eq i32 %6, 0, !dbg !4035
  %90 = select i1 %89, i32 -30, i32 5, !dbg !4035
  %91 = select i1 %88, i32 %90, i32 %87, !dbg !4035
  store i32 %91, ptr %85, align 4, !dbg !3902
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 4220, !dbg !4036
  %93 = load i32, ptr %92, align 4, !dbg !4037
  %94 = add nsw i32 %93, -1, !dbg !4038
  store i32 %94, ptr %92, align 4, !dbg !4039
  %95 = icmp slt i32 %93, -29, !dbg !4040
  br i1 %95, label %96, label %101, !dbg !4042

96:                                               ; preds = %84
  store i32 -30, ptr %92, align 4, !dbg !4043
  br i1 %89, label %104, label %97, !dbg !4045

97:                                               ; preds = %96
  %98 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 312) #9, !dbg !4047
  %99 = icmp eq i32 %98, 0, !dbg !4050
  %100 = select i1 %99, i32 2, i32 4
  br label %102

101:                                              ; preds = %84
  br i1 %89, label %104, label %102, !dbg !4051

102:                                              ; preds = %101, %97
  %103 = phi i32 [ %100, %97 ], [ -1, %101 ]
  store i32 %103, ptr %92, align 4, !dbg !4054
  br label %104, !dbg !4055

104:                                              ; preds = %102, %101, %96
  %105 = tail call i32 @BtlParam_GetFlags2(ptr noundef nonnull %0) #9, !dbg !4055
  %106 = and i32 %105, 8, !dbg !4057
  %107 = icmp eq i32 %106, 0, !dbg !4058
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 4224, !dbg !4059
  br i1 %107, label %114, label %109, !dbg !4060

109:                                              ; preds = %104
  %110 = load i32, ptr %108, align 4, !dbg !4061
  %111 = tail call i32 @llvm.smin.i32(i32 %110, i32 0), !dbg !4063
  %112 = add nsw i32 %111, 1, !dbg !4063
  %113 = select i1 %89, i32 %112, i32 -15, !dbg !4065
  br label %114, !dbg !4065

114:                                              ; preds = %104, %109
  %115 = phi i32 [ %113, %109 ], [ -1, %104 ]
  store i32 %115, ptr %108, align 4, !dbg !4059
  %116 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 128) #9, !dbg !4067
  %117 = icmp eq i32 %116, 0, !dbg !4069
  br i1 %117, label %122, label %118, !dbg !4070

118:                                              ; preds = %114
  %119 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 56) #9, !dbg !4071
  %120 = icmp eq i32 %119, 0, !dbg !4072
  br i1 %120, label %122, label %121, !dbg !4073

121:                                              ; preds = %118
  store i32 1, ptr %58, align 4, !dbg !4074
  br label %122, !dbg !4076

122:                                              ; preds = %121, %118, %114
  ret void, !dbg !4077
}

; Function Attrs: noimplicitfloat
declare !dbg !4078 dso_local i32 @BtlInput_TestAction(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4081 dso_local float @BtlMember_GetHealthRatio(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4082 dso_local i32 @BtlParam_GetFlags2(ptr noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4083 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4084 dso_local void @BtlOpp_GetSnapPos(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4085 dso_local void @BtlChar_GetSnapDelta(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #5

; Function Attrs: noimplicitfloat
declare !dbg !4088 dso_local i32 @__fpclassifyf(float noundef) local_unnamed_addr #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #8

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!34, !35, !36, !37, !38, !39, !40}
!llvm.ident = !{!41}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "port_big_valid", scope: !2, file: !29, line: 6, type: !33, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !26, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_char_move.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !21, !25}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveContact", file: !7, line: 107, baseType: !8)
!7 = !DIFile(filename: "include/battle/btl_char_move.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveContact", file: !7, line: 104, size: 256, elements: !9)
!9 = !{!10, !20}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 105, baseType: !11, size: 128)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !12, line: 13, baseType: !13)
!12 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!13 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !12, line: 8, size: 128, elements: !14)
!14 = !{!15, !17, !18, !19}
!15 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !13, file: !12, line: 9, baseType: !16, size: 32)
!16 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !13, file: !12, line: 10, baseType: !16, size: 32, offset: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !13, file: !12, line: 11, baseType: !16, size: 32, offset: 64)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !13, file: !12, line: 12, baseType: !16, size: 32, offset: 96)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "normal", scope: !8, file: !7, line: 106, baseType: !11, size: 128, offset: 128)
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !23, line: 17, baseType: !24)
!23 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!24 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !23, line: 21, baseType: !16)
!26 = !{!27, !0}
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(name: "port_big_owner", scope: !2, file: !29, line: 5, type: !30, isLocal: true, isDefinition: true)
!29 = !DIFile(filename: "/src/src/battle/btl_char_move.c", directory: "")
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 512, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 16)
!33 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!34 = !{i32 7, !"Dwarf Version", i32 4}
!35 = !{i32 2, !"Debug Info Version", i32 3}
!36 = !{i32 1, !"wchar_size", i32 2}
!37 = !{i32 8, !"PIC Level", i32 2}
!38 = !{i32 7, !"uwtable", i32 2}
!39 = !{i32 1, !"MaxTLSAlign", i32 65536}
!40 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!41 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!42 = distinct !DISubprogram(name: "Port_BigDeflectReset", scope: !29, file: !29, line: 7, type: !43, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!43 = !DISubroutineType(types: !44)
!44 = !{null}
!45 = !DILocation(line: 7, column: 49, scope: !42, atomGroup: 1, atomRank: 1)
!46 = !DILocation(line: 7, column: 53, scope: !42, atomGroup: 2, atomRank: 1)
!47 = distinct !DISubprogram(name: "Port_BigDeflectClear", scope: !29, file: !29, line: 8, type: !48, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !50, keyInstructions: true)
!48 = !DISubroutineType(types: !49)
!49 = !{null, !24}
!50 = !{!51}
!51 = !DILocalVariable(name: "actor", arg: 1, scope: !47, file: !29, line: 8, type: !24)
!52 = !DILocation(line: 0, scope: !47)
!53 = !DILocation(line: 8, column: 51, scope: !54, atomGroup: 1, atomRank: 1)
!54 = distinct !DILexicalBlock(scope: !47, file: !29, line: 8, column: 43)
!55 = !DILocation(line: 8, column: 82, scope: !54)
!56 = !DILocation(line: 8, column: 78, scope: !54)
!57 = !DILocation(line: 8, column: 76, scope: !54)
!58 = !DILocation(line: 8, column: 76, scope: !54, atomGroup: 3, atomRank: 2)
!59 = !DILocation(line: 8, column: 76, scope: !54, atomGroup: 3, atomRank: 1)
!60 = !DILocation(line: 8, column: 62, scope: !54)
!61 = !DILocation(line: 8, column: 92, scope: !47, atomGroup: 4, atomRank: 1)
!62 = distinct !DISubprogram(name: "Port_BigDeflectMatch", scope: !29, file: !29, line: 9, type: !63, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !65, keyInstructions: true)
!63 = !DISubroutineType(types: !64)
!64 = !{!24, !24, !24}
!65 = !{!66, !67}
!66 = !DILocalVariable(name: "actor", arg: 1, scope: !62, file: !29, line: 9, type: !24)
!67 = !DILocalVariable(name: "owner", arg: 2, scope: !62, file: !29, line: 9, type: !24)
!68 = !DILocation(line: 0, scope: !62)
!69 = !DILocation(line: 10, column: 15, scope: !70, atomGroup: 1, atomRank: 1)
!70 = distinct !DILexicalBlock(scope: !62, file: !29, line: 10, column: 8)
!71 = !DILocation(line: 10, column: 30, scope: !70)
!72 = !DILocation(line: 10, column: 48, scope: !70)
!73 = !DILocation(line: 10, column: 44, scope: !70)
!74 = !DILocation(line: 10, column: 44, scope: !70, atomGroup: 3, atomRank: 2)
!75 = !DILocation(line: 10, column: 26, scope: !70, atomGroup: 3, atomRank: 1)
!76 = !DILocation(line: 11, column: 12, scope: !62)
!77 = !DILocation(line: 11, column: 33, scope: !62, atomGroup: 5, atomRank: 3)
!78 = !DILocation(line: 11, column: 33, scope: !62, atomGroup: 5, atomRank: 2)
!79 = !DILocation(line: 11, column: 5, scope: !62, atomGroup: 5, atomRank: 1)
!80 = !DILocation(line: 12, column: 1, scope: !62, atomGroup: 6, atomRank: 1)
!81 = distinct !DISubprogram(name: "BtlMove_UpdateAnimVoice", scope: !29, file: !29, line: 110, type: !82, scopeLine: 110, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !157, keyInstructions: true)
!82 = !DISubroutineType(types: !83)
!83 = !{null, !84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveChr", file: !7, line: 87, baseType: !86)
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveChr", file: !7, line: 65, size: 45056, elements: !87)
!87 = !{!88, !89, !90, !91, !92, !126, !127, !131, !132, !136, !137, !141, !142, !146, !147, !148, !149, !150, !151, !152, !153}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !86, file: !7, line: 66, baseType: !22, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !86, file: !7, line: 67, baseType: !22, size: 32, offset: 32)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !86, file: !7, line: 68, baseType: !22, size: 32, offset: 64)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !86, file: !7, line: 69, baseType: !22, size: 32, offset: 96)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !86, file: !7, line: 70, baseType: !93, size: 1920, offset: 128)
!93 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMovePose", file: !7, line: 62, baseType: !94)
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMovePose", file: !7, line: 35, size: 1920, elements: !95)
!95 = !{!96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !94, file: !7, line: 36, baseType: !11, size: 128)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !94, file: !7, line: 37, baseType: !11, size: 128, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !94, file: !7, line: 38, baseType: !11, size: 128, offset: 256)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !94, file: !7, line: 39, baseType: !11, size: 128, offset: 384)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !94, file: !7, line: 41, baseType: !11, size: 128, offset: 512)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !94, file: !7, line: 42, baseType: !11, size: 128, offset: 640)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !94, file: !7, line: 43, baseType: !11, size: 128, offset: 768)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk70", scope: !94, file: !7, line: 44, baseType: !11, size: 128, offset: 896)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !94, file: !7, line: 45, baseType: !11, size: 128, offset: 1024)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "pitch", scope: !94, file: !7, line: 46, baseType: !25, size: 32, offset: 1152)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !94, file: !7, line: 47, baseType: !25, size: 32, offset: 1184)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !94, file: !7, line: 48, baseType: !25, size: 32, offset: 1216)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "fallSpeed", scope: !94, file: !7, line: 49, baseType: !25, size: 32, offset: 1248)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !94, file: !7, line: 50, baseType: !25, size: 32, offset: 1280)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unkA4", scope: !94, file: !7, line: 51, baseType: !25, size: 32, offset: 1312)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !94, file: !7, line: 52, baseType: !25, size: 32, offset: 1344)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unkAC", scope: !94, file: !7, line: 53, baseType: !25, size: 32, offset: 1376)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !94, file: !7, line: 54, baseType: !11, size: 128, offset: 1408)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !94, file: !7, line: 55, baseType: !11, size: 128, offset: 1536)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !94, file: !7, line: 56, baseType: !25, size: 32, offset: 1664)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unkD4", scope: !94, file: !7, line: 57, baseType: !25, size: 32, offset: 1696)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8", scope: !94, file: !7, line: 58, baseType: !25, size: 32, offset: 1728)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "orbitNear", scope: !94, file: !7, line: 59, baseType: !25, size: 32, offset: 1760)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "orbitFar", scope: !94, file: !7, line: 60, baseType: !25, size: 32, offset: 1792)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "unkE4", scope: !94, file: !7, line: 61, baseType: !121, size: 96, offset: 1824)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 96, elements: !124)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !23, line: 14, baseType: !123)
!123 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!124 = !{!125}
!125 = !DISubrange(count: 12)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !86, file: !7, line: 71, baseType: !93, size: 1920, offset: 2048)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "unk1F0", scope: !86, file: !7, line: 72, baseType: !128, size: 5504, offset: 3968)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 5504, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 688)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "camYaw", scope: !86, file: !7, line: 73, baseType: !25, size: 32, offset: 9472)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !86, file: !7, line: 74, baseType: !133, size: 22624, offset: 9504)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 22624, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 2828)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !86, file: !7, line: 75, baseType: !22, size: 32, offset: 32128)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !86, file: !7, line: 76, baseType: !138, size: 416, offset: 32160)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 416, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 52)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE8", scope: !86, file: !7, line: 77, baseType: !22, size: 32, offset: 32576)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unkFEC", scope: !86, file: !7, line: 78, baseType: !143, size: 992, offset: 32608)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 992, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 124)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk1068", scope: !86, file: !7, line: 79, baseType: !22, size: 32, offset: 33600)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk106C", scope: !86, file: !7, line: 80, baseType: !22, size: 32, offset: 33632)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk1070", scope: !86, file: !7, line: 81, baseType: !22, size: 32, offset: 33664)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk1074", scope: !86, file: !7, line: 82, baseType: !22, size: 32, offset: 33696)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk1078", scope: !86, file: !7, line: 83, baseType: !22, size: 32, offset: 33728)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk107C", scope: !86, file: !7, line: 84, baseType: !22, size: 32, offset: 33760)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk1080", scope: !86, file: !7, line: 85, baseType: !22, size: 32, offset: 33792)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unk1084", scope: !86, file: !7, line: 86, baseType: !154, size: 11232, offset: 33824)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 11232, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 1404)
!157 = !{!158, !159}
!158 = !DILocalVariable(name: "chr", arg: 1, scope: !81, file: !29, line: 110, type: !84)
!159 = !DILocalVariable(name: "kind", scope: !81, file: !29, line: 111, type: !22)
!160 = !DILocation(line: 0, scope: !81)
!161 = !DILocation(line: 113, column: 9, scope: !162)
!162 = distinct !DILexicalBlock(scope: !81, file: !29, line: 113, column: 9)
!163 = !DILocation(line: 113, column: 9, scope: !162, atomGroup: 2, atomRank: 2)
!164 = !DILocation(line: 113, column: 9, scope: !162, atomGroup: 2, atomRank: 1)
!165 = !DILocation(line: 114, column: 13, scope: !166)
!166 = distinct !DILexicalBlock(scope: !167, file: !29, line: 114, column: 13)
!167 = distinct !DILexicalBlock(scope: !162, file: !29, line: 113, column: 39)
!168 = !DILocation(line: 114, column: 13, scope: !166, atomGroup: 3, atomRank: 2)
!169 = !DILocation(line: 114, column: 13, scope: !166, atomGroup: 3, atomRank: 1)
!170 = !DILocation(line: 118, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !81, file: !29, line: 118, column: 9)
!172 = !DILocation(line: 118, column: 9, scope: !171, atomGroup: 5, atomRank: 2)
!173 = !DILocation(line: 118, column: 9, scope: !171, atomGroup: 5, atomRank: 1)
!174 = !DILocation(line: 119, column: 13, scope: !175)
!175 = distinct !DILexicalBlock(scope: !176, file: !29, line: 119, column: 13)
!176 = distinct !DILexicalBlock(scope: !171, file: !29, line: 118, column: 39)
!177 = !DILocation(line: 119, column: 13, scope: !175, atomGroup: 6, atomRank: 2)
!178 = !DILocation(line: 119, column: 13, scope: !175, atomGroup: 6, atomRank: 1)
!179 = !DILocation(line: 122, column: 13, scope: !180)
!180 = distinct !DILexicalBlock(scope: !176, file: !29, line: 122, column: 13)
!181 = !DILocation(line: 122, column: 13, scope: !180, atomGroup: 8, atomRank: 2)
!182 = !DILocation(line: 122, column: 13, scope: !180, atomGroup: 8, atomRank: 1)
!183 = !DILocation(line: 125, column: 13, scope: !184)
!184 = distinct !DILexicalBlock(scope: !176, file: !29, line: 125, column: 13)
!185 = !DILocation(line: 125, column: 13, scope: !184, atomGroup: 10, atomRank: 2)
!186 = !DILocation(line: 125, column: 13, scope: !184, atomGroup: 10, atomRank: 1)
!187 = !DILocation(line: 128, column: 13, scope: !188)
!188 = distinct !DILexicalBlock(scope: !176, file: !29, line: 128, column: 13)
!189 = !DILocation(line: 128, column: 13, scope: !188, atomGroup: 12, atomRank: 2)
!190 = !DILocation(line: 128, column: 13, scope: !188, atomGroup: 12, atomRank: 1)
!191 = !DILocation(line: 129, column: 13, scope: !192)
!192 = distinct !DILexicalBlock(scope: !188, file: !29, line: 128, column: 45)
!193 = !DILocation(line: 130, column: 9, scope: !192)
!194 = !DILocation(line: 132, column: 9, scope: !195)
!195 = distinct !DILexicalBlock(scope: !81, file: !29, line: 132, column: 9)
!196 = !DILocation(line: 132, column: 9, scope: !195, atomGroup: 13, atomRank: 2)
!197 = !DILocation(line: 132, column: 9, scope: !195, atomGroup: 13, atomRank: 1)
!198 = !DILocation(line: 133, column: 13, scope: !199)
!199 = distinct !DILexicalBlock(scope: !200, file: !29, line: 133, column: 13)
!200 = distinct !DILexicalBlock(scope: !195, file: !29, line: 132, column: 39)
!201 = !DILocation(line: 133, column: 13, scope: !199, atomGroup: 14, atomRank: 2)
!202 = !DILocation(line: 133, column: 13, scope: !199, atomGroup: 14, atomRank: 1)
!203 = !DILocation(line: 136, column: 13, scope: !204)
!204 = distinct !DILexicalBlock(scope: !200, file: !29, line: 136, column: 13)
!205 = !DILocation(line: 136, column: 13, scope: !204, atomGroup: 16, atomRank: 2)
!206 = !DILocation(line: 136, column: 13, scope: !204, atomGroup: 16, atomRank: 1)
!207 = !DILocation(line: 137, column: 13, scope: !208)
!208 = distinct !DILexicalBlock(scope: !204, file: !29, line: 136, column: 45)
!209 = !DILocation(line: 138, column: 9, scope: !208)
!210 = !DILocation(line: 140, column: 9, scope: !211)
!211 = distinct !DILexicalBlock(scope: !81, file: !29, line: 140, column: 9)
!212 = !DILocation(line: 140, column: 9, scope: !211, atomGroup: 17, atomRank: 2)
!213 = !DILocation(line: 140, column: 9, scope: !211, atomGroup: 17, atomRank: 1)
!214 = !DILocation(line: 141, column: 13, scope: !215)
!215 = distinct !DILexicalBlock(scope: !216, file: !29, line: 141, column: 13)
!216 = distinct !DILexicalBlock(scope: !211, file: !29, line: 140, column: 39)
!217 = !DILocation(line: 141, column: 13, scope: !215, atomGroup: 18, atomRank: 2)
!218 = !DILocation(line: 141, column: 13, scope: !215, atomGroup: 18, atomRank: 1)
!219 = !DILocation(line: 142, column: 13, scope: !220)
!220 = distinct !DILexicalBlock(scope: !215, file: !29, line: 141, column: 45)
!221 = !DILocation(line: 143, column: 9, scope: !220)
!222 = !DILocation(line: 145, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !81, file: !29, line: 145, column: 9)
!224 = !DILocation(line: 145, column: 9, scope: !223, atomGroup: 19, atomRank: 2)
!225 = !DILocation(line: 145, column: 9, scope: !223, atomGroup: 19, atomRank: 1)
!226 = !DILocation(line: 146, column: 13, scope: !227)
!227 = distinct !DILexicalBlock(scope: !228, file: !29, line: 146, column: 13)
!228 = distinct !DILexicalBlock(scope: !223, file: !29, line: 145, column: 39)
!229 = !DILocation(line: 146, column: 13, scope: !227, atomGroup: 20, atomRank: 2)
!230 = !DILocation(line: 146, column: 13, scope: !227, atomGroup: 20, atomRank: 1)
!231 = !DILocation(line: 147, column: 13, scope: !232)
!232 = distinct !DILexicalBlock(scope: !227, file: !29, line: 146, column: 45)
!233 = !DILocation(line: 148, column: 9, scope: !232)
!234 = !DILocation(line: 150, column: 14, scope: !235, atomGroup: 21, atomRank: 2)
!235 = distinct !DILexicalBlock(scope: !81, file: !29, line: 150, column: 9)
!236 = !DILocation(line: 150, column: 14, scope: !235, atomGroup: 21, atomRank: 1)
!237 = !DILocation(line: 151, column: 9, scope: !238)
!238 = distinct !DILexicalBlock(scope: !235, file: !29, line: 150, column: 20)
!239 = !DILocation(line: 152, column: 5, scope: !238)
!240 = !DILocation(line: 153, column: 1, scope: !81, atomGroup: 22, atomRank: 1)
!241 = !DISubprogram(name: "BtlChar_TestFlag", scope: !29, file: !29, line: 56, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubroutineType(types: !243)
!243 = !{!22, !84, !22}
!244 = !DISubprogram(name: "BtlAnim_TestAttr", scope: !29, file: !29, line: 65, type: !245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubroutineType(types: !246)
!246 = !{!22, !84, !247}
!247 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !23, line: 20, baseType: !248)
!248 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!249 = !DISubprogram(name: "BtlCharSnd_PlayStream", scope: !29, file: !29, line: 66, type: !250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!250 = !DISubroutineType(types: !251)
!251 = !{null, !84, !22}
!252 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !29, file: !29, line: 62, type: !250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = distinct !DISubprogram(name: "BtlMove_ResetAnimStep", scope: !29, file: !29, line: 156, type: !82, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !254, keyInstructions: true)
!254 = !{!255}
!255 = !DILocalVariable(name: "chr", arg: 1, scope: !253, file: !29, line: 156, type: !84)
!256 = !DILocation(line: 0, scope: !253)
!257 = !DILocation(line: 157, column: 5, scope: !253)
!258 = !DILocation(line: 158, column: 5, scope: !253)
!259 = !DILocation(line: 159, column: 1, scope: !253, atomGroup: 1, atomRank: 1)
!260 = !DISubprogram(name: "BtlAnim_SetUnkC8C", scope: !29, file: !29, line: 67, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubroutineType(types: !262)
!262 = !{null, !84, !25}
!263 = !DISubprogram(name: "BtlAnim_SetStep", scope: !29, file: !29, line: 68, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!264 = distinct !DISubprogram(name: "BtlMove_UpdateAction", scope: !29, file: !29, line: 163, type: !82, scopeLine: 163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !265, keyInstructions: true)
!265 = !{!266}
!266 = !DILocalVariable(name: "chr", arg: 1, scope: !264, file: !29, line: 163, type: !84)
!267 = !DILocation(line: 0, scope: !264)
!268 = !DILocation(line: 0, scope: !253, inlinedAt: !269)
!269 = distinct !DILocation(line: 164, column: 5, scope: !264)
!270 = !DILocation(line: 157, column: 5, scope: !253, inlinedAt: !269)
!271 = !DILocation(line: 158, column: 5, scope: !253, inlinedAt: !269)
!272 = !DILocation(line: 165, column: 5, scope: !264)
!273 = !DILocation(line: 166, column: 5, scope: !264)
!274 = !DILocation(line: 167, column: 1, scope: !264, atomGroup: 1, atomRank: 1)
!275 = !DISubprogram(name: "BtlAct_Update", scope: !29, file: !29, line: 70, type: !82, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!276 = !DISubprogram(name: "BtlAnim_ApplyBlend", scope: !29, file: !29, line: 69, type: !82, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!277 = distinct !DISubprogram(name: "BtlMove_TestContact", scope: !29, file: !29, line: 173, type: !278, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !280, keyInstructions: true)
!278 = !DISubroutineType(types: !279)
!279 = !{!22, !84, !22, !25}
!280 = !{!281, !282, !283, !284, !285, !307, !309, !310, !311, !314, !315, !321}
!281 = !DILocalVariable(name: "chr", arg: 1, scope: !277, file: !29, line: 173, type: !84)
!282 = !DILocalVariable(name: "floor", arg: 2, scope: !277, file: !29, line: 173, type: !22)
!283 = !DILocalVariable(name: "angle", arg: 3, scope: !277, file: !29, line: 173, type: !25)
!284 = !DILocalVariable(name: "n", scope: !277, file: !29, line: 174, type: !11)
!285 = !DILocalVariable(name: "obj", scope: !277, file: !29, line: 175, type: !286)
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 32)
!287 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveObj", file: !7, line: 101, baseType: !288)
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveObj", file: !7, line: 96, size: 45856, elements: !289)
!289 = !{!290, !294, !301, !305}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !288, file: !7, line: 97, baseType: !291, size: 32000)
!291 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 32000, elements: !292)
!292 = !{!293}
!293 = !DISubrange(count: 4000)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA0", scope: !288, file: !7, line: 98, baseType: !295, size: 32, offset: 32000)
!295 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !296, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveObjBody", file: !7, line: 93, baseType: !297)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveObjBody", file: !7, line: 90, size: 160, elements: !298)
!298 = !{!299, !300}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !297, file: !7, line: 91, baseType: !11, size: 128)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "radius", scope: !297, file: !7, line: 92, baseType: !25, size: 32, offset: 128)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "unkFA4", scope: !288, file: !7, line: 99, baseType: !302, size: 13792, offset: 32032)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 13792, elements: !303)
!303 = !{!304}
!304 = !DISubrange(count: 1724)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !288, file: !7, line: 100, baseType: !306, size: 32, offset: 45824)
!306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!307 = !DILocalVariable(name: "pose", scope: !277, file: !29, line: 176, type: !308)
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 32)
!309 = !DILocalVariable(name: "hit", scope: !277, file: !29, line: 177, type: !5)
!310 = !DILocalVariable(name: "i", scope: !277, file: !29, line: 178, type: !22)
!311 = !DILocalVariable(name: "found", scope: !312, file: !29, line: 181, type: !22)
!312 = distinct !DILexicalBlock(scope: !313, file: !29, line: 180, column: 29)
!313 = distinct !DILexicalBlock(scope: !277, file: !29, line: 180, column: 5)
!314 = !DILocalVariable(name: "d", scope: !312, file: !29, line: 182, type: !25)
!315 = !DILocalVariable(name: "__r2l1", scope: !316, file: !29, line: 188, type: !320)
!316 = distinct !DILexicalBlock(scope: !317, file: !29, line: 188, column: 18)
!317 = distinct !DILexicalBlock(scope: !318, file: !29, line: 186, column: 45)
!318 = distinct !DILexicalBlock(scope: !319, file: !29, line: 186, column: 17)
!319 = distinct !DILexicalBlock(scope: !312, file: !29, line: 184, column: 20)
!320 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!321 = !DILocalVariable(name: "__r2l2", scope: !316, file: !29, line: 188, type: !320)
!322 = distinct !DIAssignID()
!323 = !DILocation(line: 0, scope: !277)
!324 = !DILocation(line: 174, column: 5, scope: !277)
!325 = !DILocation(line: 175, column: 39, scope: !277, atomGroup: 1, atomRank: 3)
!326 = !DILocation(line: 175, column: 39, scope: !277, atomGroup: 1, atomRank: 2)
!327 = !DILocation(line: 176, column: 41, scope: !277, atomGroup: 2, atomRank: 3)
!328 = !DILocation(line: 176, column: 41, scope: !277, atomGroup: 2, atomRank: 2)
!329 = !DILocation(line: 177, column: 83, scope: !277)
!330 = !DILocation(line: 211, column: 38, scope: !331)
!331 = distinct !DILexicalBlock(scope: !332, file: !29, line: 198, column: 20)
!332 = distinct !DILexicalBlock(scope: !312, file: !29, line: 198, column: 13)
!333 = !DILocation(line: 211, column: 31, scope: !331)
!334 = !DILocation(line: 0, scope: !312)
!335 = !DILocation(line: 186, column: 17, scope: !318)
!336 = !DILocation(line: 186, column: 17, scope: !318, atomGroup: 9, atomRank: 2)
!337 = !DILocation(line: 186, column: 17, scope: !318, atomGroup: 9, atomRank: 1)
!338 = !DILocation(line: 188, column: 43, scope: !316)
!339 = !DILocation(line: 188, column: 64, scope: !316, atomGroup: 11, atomRank: 2)
!340 = !DILocation(line: 0, scope: !316)
!341 = !DILocation(line: 188, column: 99, scope: !316)
!342 = !DILocation(line: 199, column: 19, scope: !343)
!343 = distinct !DILexicalBlock(scope: !331, file: !29, line: 199, column: 17)
!344 = !DILocation(line: 199, column: 21, scope: !343, atomGroup: 19, atomRank: 2)
!345 = !DILocation(line: 199, column: 21, scope: !343, atomGroup: 19, atomRank: 1)
!346 = !DILocation(line: 200, column: 27, scope: !347, atomGroup: 20, atomRank: 1)
!347 = distinct !DILexicalBlock(scope: !348, file: !29, line: 200, column: 21)
!348 = distinct !DILexicalBlock(scope: !343, file: !29, line: 199, column: 41)
!349 = !DILocation(line: 204, column: 27, scope: !350, atomGroup: 22, atomRank: 1)
!350 = distinct !DILexicalBlock(scope: !351, file: !29, line: 204, column: 21)
!351 = distinct !DILexicalBlock(scope: !343, file: !29, line: 203, column: 20)
!352 = !DILocation(line: 208, column: 23, scope: !353, atomGroup: 24, atomRank: 1)
!353 = distinct !DILexicalBlock(scope: !331, file: !29, line: 208, column: 17)
!354 = !DILocation(line: 211, column: 18, scope: !331)
!355 = !DILocation(line: 211, column: 17, scope: !331, atomGroup: 26, atomRank: 2)
!356 = !DILocation(line: 212, column: 17, scope: !357)
!357 = distinct !DILexicalBlock(scope: !331, file: !29, line: 212, column: 17)
!358 = !DILocation(line: 212, column: 34, scope: !357, atomGroup: 27, atomRank: 2)
!359 = !DILocation(line: 212, column: 34, scope: !357, atomGroup: 27, atomRank: 1)
!360 = !DILocation(line: 192, column: 17, scope: !361)
!361 = distinct !DILexicalBlock(scope: !319, file: !29, line: 192, column: 17)
!362 = !DILocation(line: 192, column: 17, scope: !361, atomGroup: 76, atomRank: 2)
!363 = !DILocation(line: 192, column: 45, scope: !361, atomGroup: 76, atomRank: 1)
!364 = !DILocation(line: 192, column: 49, scope: !361)
!365 = !DILocation(line: 192, column: 49, scope: !361, atomGroup: 77, atomRank: 2)
!366 = !DILocation(line: 192, column: 45, scope: !361, atomGroup: 77, atomRank: 1)
!367 = !DILocation(line: 194, column: 17, scope: !368)
!368 = distinct !DILexicalBlock(scope: !361, file: !29, line: 192, column: 78)
!369 = !DILocation(line: 199, column: 21, scope: !343, atomGroup: 78, atomRank: 2)
!370 = !DILocation(line: 199, column: 21, scope: !343, atomGroup: 78, atomRank: 1)
!371 = !DILocation(line: 204, column: 27, scope: !350, atomGroup: 79, atomRank: 1)
!372 = !DILocation(line: 200, column: 27, scope: !347, atomGroup: 80, atomRank: 1)
!373 = !DILocation(line: 208, column: 23, scope: !353, atomGroup: 81, atomRank: 1)
!374 = !DILocation(line: 211, column: 17, scope: !331, atomGroup: 82, atomRank: 2)
!375 = !DILocation(line: 212, column: 34, scope: !357, atomGroup: 83, atomRank: 2)
!376 = !DILocation(line: 212, column: 34, scope: !357, atomGroup: 83, atomRank: 1)
!377 = !DILocation(line: 180, column: 5, scope: !277, atomGroup: 86, atomRank: 1)
!378 = !DILocation(line: 218, column: 1, scope: !277)
!379 = !DILocation(line: 218, column: 1, scope: !277, atomGroup: 32, atomRank: 1)
!380 = !DISubprogram(name: "BtlChar_GetObj", scope: !29, file: !29, line: 61, type: !381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!381 = !DISubroutineType(types: !382)
!382 = !{!383, !84}
!383 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !287, size: 64)
!384 = !DISubprogram(name: "BtlChar_GetPos", scope: !29, file: !29, line: 60, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!385 = !DISubroutineType(types: !386)
!386 = !{!387, !84}
!387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !93, size: 64)
!388 = !DISubprogram(name: "Vec4_Copy", scope: !29, file: !29, line: 34, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!389 = !DISubroutineType(types: !390)
!390 = !{null, !320, !320}
!391 = !DISubprogram(name: "Vec3_Dot", scope: !29, file: !29, line: 38, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{!25, !320, !320}
!394 = !DISubprogram(name: "Mathf_Cos", scope: !29, file: !29, line: 45, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = !DISubroutineType(types: !396)
!396 = !{!25, !25}
!397 = distinct !DISubprogram(name: "BtlMove_IsHeadingIntoFloor", scope: !29, file: !29, line: 221, type: !398, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !400, keyInstructions: true)
!398 = !DISubroutineType(types: !399)
!399 = !{!22, !84, !25}
!400 = !{!401, !402}
!401 = !DILocalVariable(name: "chr", arg: 1, scope: !397, file: !29, line: 221, type: !84)
!402 = !DILocalVariable(name: "angle", arg: 2, scope: !397, file: !29, line: 221, type: !25)
!403 = !DILocation(line: 0, scope: !397)
!404 = !DILocation(line: 222, column: 12, scope: !397, atomGroup: 1, atomRank: 2)
!405 = !DILocation(line: 222, column: 5, scope: !397, atomGroup: 1, atomRank: 1)
!406 = distinct !DISubprogram(name: "BtlMove_IsHeadingIntoWall", scope: !29, file: !29, line: 226, type: !398, scopeLine: 226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !407, keyInstructions: true)
!407 = !{!408, !409}
!408 = !DILocalVariable(name: "chr", arg: 1, scope: !406, file: !29, line: 226, type: !84)
!409 = !DILocalVariable(name: "angle", arg: 2, scope: !406, file: !29, line: 226, type: !25)
!410 = !DILocation(line: 0, scope: !406)
!411 = !DILocation(line: 227, column: 12, scope: !406, atomGroup: 1, atomRank: 2)
!412 = !DILocation(line: 227, column: 5, scope: !406, atomGroup: 1, atomRank: 1)
!413 = distinct !DISubprogram(name: "BtlMove_CanFireBlast", scope: !29, file: !29, line: 232, type: !414, scopeLine: 232, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !416, keyInstructions: true)
!414 = !DISubroutineType(types: !415)
!415 = !{!22, !84, !22, !21}
!416 = !{!417, !418, !419, !420, !421, !476, !477, !481}
!417 = !DILocalVariable(name: "chr", arg: 1, scope: !413, file: !29, line: 232, type: !84)
!418 = !DILocalVariable(name: "mode", arg: 2, scope: !413, file: !29, line: 232, type: !22)
!419 = !DILocalVariable(name: "outCount", arg: 3, scope: !413, file: !29, line: 232, type: !21)
!420 = !DILocalVariable(name: "n", scope: !413, file: !29, line: 233, type: !22)
!421 = !DILocalVariable(name: "list", scope: !413, file: !29, line: 234, type: !422)
!422 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 32)
!423 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveBlastList", file: !7, line: 146, baseType: !424)
!424 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveBlastList", file: !7, line: 143, size: 204832, elements: !425)
!425 = !{!426, !475}
!426 = !DIDerivedType(tag: DW_TAG_member, name: "rec", scope: !424, file: !7, line: 144, baseType: !427, size: 204800)
!427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !428, size: 204800, elements: !473)
!428 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveBlastRec", file: !7, line: 141, baseType: !429)
!429 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveBlastRec", file: !7, line: 128, size: 3200, elements: !430)
!430 = !{!431, !432, !433, !435, !436, !437, !441, !442, !446, !448, !455, !469}
!431 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !429, file: !7, line: 129, baseType: !121, size: 96)
!432 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !429, file: !7, line: 130, baseType: !22, size: 32, offset: 96)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !429, file: !7, line: 131, baseType: !434, size: 128, offset: 128)
!434 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 128, elements: !31)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !429, file: !7, line: 132, baseType: !11, size: 128, offset: 256)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "prevPos", scope: !429, file: !7, line: 133, baseType: !11, size: 128, offset: 384)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !429, file: !7, line: 134, baseType: !438, size: 160, offset: 512)
!438 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 160, elements: !439)
!439 = !{!440}
!440 = !DISubrange(count: 20)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !429, file: !7, line: 135, baseType: !22, size: 32, offset: 672)
!442 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !429, file: !7, line: 136, baseType: !443, size: 64, offset: 704)
!443 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 64, elements: !444)
!444 = !{!445}
!445 = !DISubrange(count: 8)
!446 = !DIDerivedType(tag: DW_TAG_member, name: "task", scope: !429, file: !7, line: 137, baseType: !447, size: 32, offset: 768)
!447 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "src", scope: !429, file: !7, line: 138, baseType: !449, size: 32, offset: 800)
!449 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !450, size: 32)
!450 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveBlastSrc", file: !7, line: 126, baseType: !451)
!451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveBlastSrc", file: !7, line: 123, size: 64, elements: !452)
!452 = !{!453, !454}
!453 = !DIDerivedType(tag: DW_TAG_member, name: "ownerId", scope: !451, file: !7, line: 124, baseType: !22, size: 32)
!454 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !451, file: !7, line: 125, baseType: !22, size: 32, offset: 32)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "def", scope: !429, file: !7, line: 139, baseType: !456, size: 32, offset: 832)
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !457, size: 32)
!457 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveBlastDef", file: !7, line: 121, baseType: !458)
!458 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveBlastDef", file: !7, line: 116, size: 208, elements: !459)
!459 = !{!460, !461, !464, !468}
!460 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !458, file: !7, line: 117, baseType: !434, size: 128)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "ownerId", scope: !458, file: !7, line: 118, baseType: !462, size: 16, offset: 128)
!462 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !23, line: 15, baseType: !463)
!463 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "unk12", scope: !458, file: !7, line: 119, baseType: !465, size: 48, offset: 144)
!465 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 48, elements: !466)
!466 = !{!467}
!467 = !DISubrange(count: 6)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !458, file: !7, line: 120, baseType: !462, size: 16, offset: 192)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "unk6C", scope: !429, file: !7, line: 140, baseType: !470, size: 2336, offset: 864)
!470 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 2336, elements: !471)
!471 = !{!472}
!472 = !DISubrange(count: 292)
!473 = !{!474}
!474 = !DISubrange(count: 64)
!475 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !424, file: !7, line: 145, baseType: !22, size: 32, offset: 204800)
!476 = !DILocalVariable(name: "i", scope: !413, file: !29, line: 235, type: !22)
!477 = !DILocalVariable(name: "rec", scope: !478, file: !29, line: 238, type: !480)
!478 = distinct !DILexicalBlock(scope: !479, file: !29, line: 237, column: 39)
!479 = distinct !DILexicalBlock(scope: !413, file: !29, line: 237, column: 5)
!480 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !428, size: 32)
!481 = !DILocalVariable(name: "def", scope: !478, file: !29, line: 239, type: !456)
!482 = !DILocation(line: 0, scope: !413)
!483 = !DILocation(line: 234, column: 46, scope: !413, atomGroup: 2, atomRank: 3)
!484 = !DILocation(line: 234, column: 46, scope: !413, atomGroup: 2, atomRank: 2)
!485 = !DILocation(line: 237, column: 19, scope: !479, atomGroup: 87, atomRank: 1)
!486 = !DILocation(line: 237, column: 5, scope: !413, atomGroup: 88, atomRank: 1)
!487 = !DILocation(line: 238, column: 49, scope: !478, atomGroup: 6, atomRank: 2)
!488 = !DILocation(line: 0, scope: !478)
!489 = !DILocation(line: 241, column: 18, scope: !490)
!490 = distinct !DILexicalBlock(scope: !478, file: !29, line: 241, column: 13)
!491 = !DILocation(line: 241, column: 23, scope: !490, atomGroup: 7, atomRank: 2)
!492 = !DILocation(line: 241, column: 23, scope: !490, atomGroup: 7, atomRank: 1)
!493 = !DILocation(line: 244, column: 20, scope: !478)
!494 = !DILocation(line: 244, column: 20, scope: !478, atomGroup: 9, atomRank: 2)
!495 = !DILocation(line: 245, column: 17, scope: !496, atomGroup: 10, atomRank: 2)
!496 = distinct !DILexicalBlock(scope: !478, file: !29, line: 245, column: 13)
!497 = !DILocation(line: 245, column: 17, scope: !496, atomGroup: 10, atomRank: 1)
!498 = !DILocation(line: 248, column: 18, scope: !499)
!499 = distinct !DILexicalBlock(scope: !478, file: !29, line: 248, column: 13)
!500 = !DILocation(line: 248, column: 13, scope: !499)
!501 = !DILocation(line: 248, column: 34, scope: !499)
!502 = !DILocation(line: 248, column: 26, scope: !499, atomGroup: 12, atomRank: 2)
!503 = !DILocation(line: 248, column: 26, scope: !499, atomGroup: 12, atomRank: 1)
!504 = !DILocation(line: 251, column: 18, scope: !505)
!505 = distinct !DILexicalBlock(scope: !478, file: !29, line: 251, column: 13)
!506 = !DILocation(line: 251, column: 24, scope: !505, atomGroup: 14, atomRank: 2)
!507 = !DILocation(line: 251, column: 24, scope: !505, atomGroup: 14, atomRank: 1)
!508 = !DILocation(line: 254, column: 22, scope: !478)
!509 = !DILocation(line: 254, column: 22, scope: !478, atomGroup: 16, atomRank: 3)
!510 = !DILocation(line: 254, column: 9, scope: !478, atomGroup: 16, atomRank: 1)
!511 = !DILocation(line: 258, column: 22, scope: !512, atomGroup: 17, atomRank: 1)
!512 = distinct !DILexicalBlock(scope: !513, file: !29, line: 258, column: 17)
!513 = distinct !DILexicalBlock(scope: !478, file: !29, line: 254, column: 28)
!514 = !DILocation(line: 263, column: 22, scope: !515, atomGroup: 20, atomRank: 1)
!515 = distinct !DILexicalBlock(scope: !513, file: !29, line: 263, column: 17)
!516 = !DILocation(line: 237, column: 35, scope: !479, atomGroup: 23, atomRank: 2)
!517 = !DILocation(line: 237, column: 19, scope: !479, atomGroup: 4, atomRank: 1)
!518 = !DILocation(line: 237, column: 5, scope: !413, atomGroup: 5, atomRank: 1)
!519 = distinct !{!519, !520, !521}
!520 = !DILocation(line: 237, column: 5, scope: !413)
!521 = !DILocation(line: 268, column: 5, scope: !413)
!522 = !DILocation(line: 233, column: 9, scope: !413, atomGroup: 1, atomRank: 1)
!523 = !DILocation(line: 269, column: 18, scope: !524, atomGroup: 25, atomRank: 2)
!524 = distinct !DILexicalBlock(scope: !413, file: !29, line: 269, column: 9)
!525 = !DILocation(line: 269, column: 18, scope: !524, atomGroup: 25, atomRank: 1)
!526 = !DILocation(line: 270, column: 19, scope: !527, atomGroup: 26, atomRank: 1)
!527 = distinct !DILexicalBlock(scope: !524, file: !29, line: 269, column: 24)
!528 = !DILocation(line: 271, column: 5, scope: !527)
!529 = !DILocation(line: 272, column: 5, scope: !413, atomGroup: 27, atomRank: 1)
!530 = !DILocation(line: 274, column: 17, scope: !531)
!531 = distinct !DILexicalBlock(scope: !532, file: !29, line: 274, column: 13)
!532 = distinct !DILexicalBlock(scope: !413, file: !29, line: 272, column: 19)
!533 = !DILocation(line: 274, column: 15, scope: !531, atomGroup: 28, atomRank: 2)
!534 = !DILocation(line: 274, column: 15, scope: !531, atomGroup: 28, atomRank: 1)
!535 = !DILocation(line: 279, column: 17, scope: !536)
!536 = distinct !DILexicalBlock(scope: !532, file: !29, line: 279, column: 13)
!537 = !DILocation(line: 279, column: 15, scope: !536, atomGroup: 31, atomRank: 2)
!538 = !DILocation(line: 279, column: 15, scope: !536, atomGroup: 31, atomRank: 1)
!539 = !DILocation(line: 284, column: 5, scope: !413, atomGroup: 34, atomRank: 1)
!540 = !DILocation(line: 285, column: 1, scope: !413, atomGroup: 35, atomRank: 1)
!541 = !DISubprogram(name: "EftHit_GetList", scope: !29, file: !29, line: 71, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubroutineType(types: !543)
!543 = !{!544}
!544 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !423, size: 64)
!545 = !DISubprogram(name: "BtlParam_GetCount80", scope: !29, file: !29, line: 72, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!546 = !DISubroutineType(types: !547)
!547 = !{!22, !84}
!548 = !DISubprogram(name: "BtlParam_GetUnk82", scope: !29, file: !29, line: 73, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!549 = distinct !DISubprogram(name: "BtlMove_IsBlastIncoming", scope: !29, file: !29, line: 289, type: !550, scopeLine: 289, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !552, keyInstructions: true)
!550 = !DISubroutineType(types: !551)
!551 = !{!22, !84, !22, !22, !22, !25}
!552 = !{!553, !554, !555, !556, !557, !558, !559, !560, !561, !562, !565, !566, !567, !570, !571}
!553 = !DILocalVariable(name: "chr", arg: 1, scope: !549, file: !29, line: 289, type: !84)
!554 = !DILocalVariable(name: "a", arg: 2, scope: !549, file: !29, line: 289, type: !22)
!555 = !DILocalVariable(name: "b", arg: 3, scope: !549, file: !29, line: 289, type: !22)
!556 = !DILocalVariable(name: "c", arg: 4, scope: !549, file: !29, line: 289, type: !22)
!557 = !DILocalVariable(name: "limit", arg: 5, scope: !549, file: !29, line: 289, type: !25)
!558 = !DILocalVariable(name: "step", scope: !549, file: !29, line: 290, type: !11)
!559 = !DILocalVariable(name: "d", scope: !549, file: !29, line: 291, type: !11)
!560 = !DILocalVariable(name: "list", scope: !549, file: !29, line: 292, type: !422)
!561 = !DILocalVariable(name: "i", scope: !549, file: !29, line: 293, type: !22)
!562 = !DILocalVariable(name: "rec", scope: !563, file: !29, line: 296, type: !480)
!563 = distinct !DILexicalBlock(scope: !564, file: !29, line: 295, column: 39)
!564 = distinct !DILexicalBlock(scope: !549, file: !29, line: 295, column: 5)
!565 = !DILocalVariable(name: "dist", scope: !563, file: !29, line: 297, type: !25)
!566 = !DILocalVariable(name: "speed", scope: !563, file: !29, line: 298, type: !25)
!567 = !DILocalVariable(name: "__r2l3", scope: !568, file: !29, line: 337, type: !569)
!568 = distinct !DILexicalBlock(scope: !563, file: !29, line: 337, column: 10)
!569 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!570 = !DILocalVariable(name: "__r2l4", scope: !568, file: !29, line: 337, type: !320)
!571 = !DILocalVariable(name: "__r2l5", scope: !568, file: !29, line: 337, type: !320)
!572 = distinct !DIAssignID()
!573 = !DILocation(line: 0, scope: !549)
!574 = distinct !DIAssignID()
!575 = !DILocation(line: 290, column: 5, scope: !549)
!576 = !DILocation(line: 291, column: 5, scope: !549)
!577 = !DILocation(line: 292, column: 46, scope: !549, atomGroup: 1, atomRank: 3)
!578 = !DILocation(line: 292, column: 46, scope: !549, atomGroup: 1, atomRank: 2)
!579 = !DILocation(line: 295, column: 27, scope: !564)
!580 = !DILocation(line: 295, column: 19, scope: !564, atomGroup: 89, atomRank: 1)
!581 = !DILocation(line: 295, column: 5, scope: !549, atomGroup: 90, atomRank: 1)
!582 = !DILocation(line: 296, column: 49, scope: !563, atomGroup: 5, atomRank: 2)
!583 = !DILocation(line: 0, scope: !563)
!584 = !DILocation(line: 300, column: 18, scope: !585)
!585 = distinct !DILexicalBlock(scope: !563, file: !29, line: 300, column: 13)
!586 = !DILocation(line: 300, column: 24, scope: !585, atomGroup: 6, atomRank: 2)
!587 = !DILocation(line: 300, column: 24, scope: !585, atomGroup: 6, atomRank: 1)
!588 = !DILocation(line: 303, column: 18, scope: !589)
!589 = distinct !DILexicalBlock(scope: !563, file: !29, line: 303, column: 13)
!590 = !DILocation(line: 303, column: 23, scope: !589, atomGroup: 8, atomRank: 2)
!591 = !DILocation(line: 303, column: 23, scope: !589, atomGroup: 8, atomRank: 1)
!592 = !DILocation(line: 304, column: 22, scope: !593)
!593 = distinct !DILexicalBlock(scope: !594, file: !29, line: 304, column: 17)
!594 = distinct !DILexicalBlock(scope: !589, file: !29, line: 303, column: 29)
!595 = !DILocation(line: 304, column: 26, scope: !593, atomGroup: 9, atomRank: 2)
!596 = !DILocation(line: 304, column: 26, scope: !593, atomGroup: 9, atomRank: 1)
!597 = !DILocation(line: 307, column: 31, scope: !594)
!598 = !DILocation(line: 307, column: 31, scope: !594, atomGroup: 11, atomRank: 3)
!599 = !DILocation(line: 307, column: 13, scope: !594, atomGroup: 11, atomRank: 1)
!600 = !DILocation(line: 311, column: 21, scope: !601, atomGroup: 12, atomRank: 1)
!601 = distinct !DILexicalBlock(scope: !602, file: !29, line: 311, column: 21)
!602 = distinct !DILexicalBlock(scope: !594, file: !29, line: 307, column: 37)
!603 = !DILocation(line: 316, column: 21, scope: !604, atomGroup: 15, atomRank: 1)
!604 = distinct !DILexicalBlock(scope: !602, file: !29, line: 316, column: 21)
!605 = !DILocation(line: 322, column: 22, scope: !606)
!606 = distinct !DILexicalBlock(scope: !607, file: !29, line: 322, column: 17)
!607 = distinct !DILexicalBlock(scope: !589, file: !29, line: 321, column: 16)
!608 = !DILocation(line: 322, column: 26, scope: !606, atomGroup: 18, atomRank: 2)
!609 = !DILocation(line: 322, column: 26, scope: !606, atomGroup: 18, atomRank: 1)
!610 = !DILocation(line: 325, column: 31, scope: !607)
!611 = !DILocation(line: 325, column: 31, scope: !607, atomGroup: 20, atomRank: 2)
!612 = !DILocation(line: 325, column: 13, scope: !607, atomGroup: 20, atomRank: 1)
!613 = !DILocation(line: 336, column: 31, scope: !563)
!614 = !DILocation(line: 336, column: 25, scope: !563)
!615 = !DILocation(line: 336, column: 42, scope: !563)
!616 = !DILocation(line: 336, column: 36, scope: !563)
!617 = !DILocation(line: 336, column: 9, scope: !563)
!618 = !DILocation(line: 0, scope: !568)
!619 = !DILocation(line: 337, column: 69, scope: !568)
!620 = !DILocation(line: 337, column: 123, scope: !568)
!621 = !DILocation(line: 338, column: 13, scope: !622)
!622 = distinct !DILexicalBlock(scope: !563, file: !29, line: 338, column: 13)
!623 = !DILocation(line: 338, column: 33, scope: !622, atomGroup: 28, atomRank: 2)
!624 = !DILocation(line: 338, column: 33, scope: !622, atomGroup: 28, atomRank: 1)
!625 = !DILocation(line: 341, column: 16, scope: !563, atomGroup: 30, atomRank: 2)
!626 = !DILocation(line: 342, column: 17, scope: !563, atomGroup: 31, atomRank: 2)
!627 = !DILocation(line: 343, column: 19, scope: !628, atomGroup: 32, atomRank: 2)
!628 = distinct !DILexicalBlock(scope: !563, file: !29, line: 343, column: 13)
!629 = !DILocation(line: 343, column: 19, scope: !628, atomGroup: 32, atomRank: 1)
!630 = !DILocation(line: 295, column: 35, scope: !564, atomGroup: 37, atomRank: 2)
!631 = !DILocation(line: 295, column: 19, scope: !564, atomGroup: 3, atomRank: 1)
!632 = !DILocation(line: 295, column: 5, scope: !549, atomGroup: 4, atomRank: 1)
!633 = distinct !{!633, !634, !635}
!634 = !DILocation(line: 295, column: 5, scope: !549)
!635 = !DILocation(line: 350, column: 5, scope: !549)
!636 = !DILocation(line: 352, column: 1, scope: !549)
!637 = !DILocation(line: 352, column: 1, scope: !549, atomGroup: 39, atomRank: 1)
!638 = !DISubprogram(name: "Vec4_Sub", scope: !29, file: !29, line: 36, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = !DISubroutineType(types: !640)
!640 = !{null, !320, !320, !320}
!641 = !DISubprogram(name: "Vec3_Length", scope: !29, file: !29, line: 39, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!642 = !DISubroutineType(types: !643)
!643 = !{!25, !320}
!644 = distinct !DISubprogram(name: "Port_BigDeflectScan", scope: !29, file: !29, line: 355, type: !645, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !647, keyInstructions: true)
!645 = !DISubroutineType(types: !646)
!646 = !{!24, !24}
!647 = !{!648, !649, !651, !652, !653, !656, !657, !658, !659, !660, !661, !662, !664, !665}
!648 = !DILocalVariable(name: "actor", arg: 1, scope: !644, file: !29, line: 355, type: !24)
!649 = !DILocalVariable(name: "chr", scope: !644, file: !29, line: 360, type: !650)
!650 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!651 = !DILocalVariable(name: "list", scope: !644, file: !29, line: 360, type: !422)
!652 = !DILocalVariable(name: "i", scope: !644, file: !29, line: 360, type: !24)
!653 = !DILocalVariable(name: "rec", scope: !654, file: !29, line: 366, type: !480)
!654 = distinct !DILexicalBlock(scope: !655, file: !29, line: 365, column: 38)
!655 = distinct !DILexicalBlock(scope: !644, file: !29, line: 365, column: 5)
!656 = !DILocalVariable(name: "step", scope: !654, file: !29, line: 366, type: !11)
!657 = !DILocalVariable(name: "d", scope: !654, file: !29, line: 366, type: !11)
!658 = !DILocalVariable(name: "speed", scope: !654, file: !29, line: 366, type: !16)
!659 = !DILocalVariable(name: "dist", scope: !654, file: !29, line: 366, type: !16)
!660 = !DILocalVariable(name: "owner", scope: !654, file: !29, line: 366, type: !24)
!661 = !DILocalVariable(name: "tier", scope: !654, file: !29, line: 366, type: !24)
!662 = !DILocalVariable(name: "__r2l6", scope: !663, file: !29, line: 374, type: !569)
!663 = distinct !DILexicalBlock(scope: !654, file: !29, line: 374, column: 10)
!664 = !DILocalVariable(name: "__r2l7", scope: !663, file: !29, line: 374, type: !320)
!665 = !DILocalVariable(name: "__r2l8", scope: !663, file: !29, line: 374, type: !320)
!666 = distinct !DIAssignID()
!667 = !DILocation(line: 0, scope: !654)
!668 = distinct !DIAssignID()
!669 = !DILocation(line: 0, scope: !644)
!670 = !DILocation(line: 361, column: 15, scope: !671, atomGroup: 1, atomRank: 1)
!671 = distinct !DILexicalBlock(scope: !644, file: !29, line: 361, column: 8)
!672 = !DILocation(line: 361, column: 29, scope: !671)
!673 = !DILocation(line: 361, column: 29, scope: !671, atomGroup: 3, atomRank: 2)
!674 = !DILocation(line: 361, column: 26, scope: !671, atomGroup: 3, atomRank: 1)
!675 = !DILocation(line: 362, column: 25, scope: !644)
!676 = !DILocation(line: 362, column: 21, scope: !644)
!677 = !DILocation(line: 362, column: 19, scope: !644)
!678 = !DILocation(line: 362, column: 19, scope: !644, atomGroup: 5, atomRank: 2)
!679 = !DILocation(line: 362, column: 19, scope: !644, atomGroup: 5, atomRank: 1)
!680 = !DILocation(line: 363, column: 9, scope: !644, atomGroup: 6, atomRank: 3)
!681 = !DILocation(line: 363, column: 9, scope: !644, atomGroup: 6, atomRank: 2)
!682 = !DILocation(line: 363, column: 32, scope: !683, atomGroup: 7, atomRank: 2)
!683 = distinct !DILexicalBlock(scope: !644, file: !29, line: 363, column: 31)
!684 = !DILocation(line: 363, column: 35, scope: !683, atomGroup: 7, atomRank: 1)
!685 = !DILocation(line: 363, column: 38, scope: !683)
!686 = !DILocation(line: 363, column: 38, scope: !683, atomGroup: 8, atomRank: 2)
!687 = !DILocation(line: 363, column: 35, scope: !683, atomGroup: 8, atomRank: 1)
!688 = !DILocation(line: 364, column: 10, scope: !644, atomGroup: 10, atomRank: 3)
!689 = !DILocation(line: 364, column: 10, scope: !644, atomGroup: 10, atomRank: 2)
!690 = !DILocation(line: 364, column: 31, scope: !691, atomGroup: 11, atomRank: 2)
!691 = distinct !DILexicalBlock(scope: !644, file: !29, line: 364, column: 30)
!692 = !DILocation(line: 364, column: 30, scope: !691, atomGroup: 11, atomRank: 1)
!693 = !DILocation(line: 365, column: 21, scope: !655)
!694 = !DILocation(line: 365, column: 14, scope: !655, atomGroup: 91, atomRank: 2)
!695 = !DILocation(line: 365, column: 5, scope: !644, atomGroup: 92, atomRank: 1)
!696 = !DILocation(line: 366, column: 47, scope: !654, atomGroup: 16, atomRank: 2)
!697 = !DILocation(line: 366, column: 60, scope: !654)
!698 = !DILocation(line: 370, column: 17, scope: !699)
!699 = distinct !DILexicalBlock(scope: !654, file: !29, line: 370, column: 12)
!700 = !DILocation(line: 370, column: 21, scope: !699, atomGroup: 17, atomRank: 2)
!701 = !DILocation(line: 370, column: 24, scope: !699, atomGroup: 17, atomRank: 1)
!702 = !DILocation(line: 370, column: 32, scope: !699)
!703 = !DILocation(line: 370, column: 27, scope: !699, atomGroup: 18, atomRank: 2)
!704 = !DILocation(line: 370, column: 35, scope: !699, atomGroup: 18, atomRank: 1)
!705 = !DILocation(line: 370, column: 47, scope: !699)
!706 = !DILocation(line: 370, column: 53, scope: !699, atomGroup: 19, atomRank: 1)
!707 = !DILocation(line: 370, column: 97, scope: !699)
!708 = !DILocation(line: 370, column: 92, scope: !699)
!709 = !DILocation(line: 370, column: 74, scope: !699)
!710 = !DILocation(line: 370, column: 74, scope: !699, atomGroup: 21, atomRank: 2)
!711 = !DILocation(line: 370, column: 71, scope: !699, atomGroup: 21, atomRank: 1)
!712 = !DILocation(line: 371, column: 20, scope: !654)
!713 = !DILocation(line: 371, column: 25, scope: !654, atomGroup: 23, atomRank: 2)
!714 = !DILocation(line: 371, column: 43, scope: !715, atomGroup: 24, atomRank: 1)
!715 = distinct !DILexicalBlock(scope: !654, file: !29, line: 371, column: 36)
!716 = !DILocation(line: 371, column: 71, scope: !715)
!717 = !DILocation(line: 371, column: 71, scope: !715, atomGroup: 27, atomRank: 2)
!718 = !DILocation(line: 371, column: 68, scope: !715, atomGroup: 27, atomRank: 1)
!719 = !DILocation(line: 372, column: 14, scope: !654, atomGroup: 29, atomRank: 2)
!720 = !DILocation(line: 372, column: 54, scope: !721, atomGroup: 30, atomRank: 2)
!721 = distinct !DILexicalBlock(scope: !654, file: !29, line: 372, column: 50)
!722 = !DILocation(line: 372, column: 54, scope: !721, atomGroup: 30, atomRank: 1)
!723 = !DILocation(line: 373, column: 30, scope: !654)
!724 = !DILocation(line: 373, column: 24, scope: !654)
!725 = !DILocation(line: 373, column: 40, scope: !654)
!726 = !DILocation(line: 373, column: 34, scope: !654)
!727 = !DILocation(line: 373, column: 9, scope: !654)
!728 = !DILocation(line: 0, scope: !663)
!729 = !DILocation(line: 374, column: 69, scope: !663)
!730 = !DILocation(line: 374, column: 123, scope: !663)
!731 = !DILocation(line: 375, column: 15, scope: !654, atomGroup: 35, atomRank: 2)
!732 = !DILocation(line: 375, column: 39, scope: !654, atomGroup: 36, atomRank: 2)
!733 = !DILocation(line: 376, column: 17, scope: !734, atomGroup: 37, atomRank: 2)
!734 = distinct !DILexicalBlock(scope: !654, file: !29, line: 376, column: 12)
!735 = !DILocation(line: 376, column: 31, scope: !734, atomGroup: 37, atomRank: 1)
!736 = !DILocation(line: 376, column: 33, scope: !734)
!737 = !DILocation(line: 376, column: 51, scope: !734, atomGroup: 38, atomRank: 2)
!738 = !DILocation(line: 376, column: 54, scope: !734, atomGroup: 38, atomRank: 1)
!739 = !DILocation(line: 377, column: 9, scope: !654)
!740 = !DILocation(line: 377, column: 30, scope: !654, atomGroup: 41, atomRank: 1)
!741 = !DILocation(line: 377, column: 51, scope: !654)
!742 = !DILocation(line: 377, column: 51, scope: !654, atomGroup: 42, atomRank: 2)
!743 = !DILocation(line: 377, column: 51, scope: !654, atomGroup: 42, atomRank: 1)
!744 = !DILocation(line: 378, column: 5, scope: !655)
!745 = !DILocation(line: 365, column: 34, scope: !655, atomGroup: 44, atomRank: 2)
!746 = !DILocation(line: 365, column: 14, scope: !655, atomGroup: 14, atomRank: 2)
!747 = !DILocation(line: 365, column: 26, scope: !655, atomGroup: 14, atomRank: 1)
!748 = !DILocation(line: 365, column: 5, scope: !644, atomGroup: 15, atomRank: 1)
!749 = distinct !{!749, !750, !751}
!750 = !DILocation(line: 365, column: 5, scope: !644)
!751 = !DILocation(line: 378, column: 5, scope: !644)
!752 = !DILocation(line: 380, column: 1, scope: !644, atomGroup: 46, atomRank: 1)
!753 = !DISubprogram(name: "Port_BloodReviewEnabled", scope: !29, file: !29, line: 356, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = !DISubprogram(name: "BtlChar_Get", scope: !29, file: !29, line: 357, type: !755, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!755 = !DISubroutineType(types: !756)
!756 = !{!84, !22}
!757 = !DISubprogram(name: "BtlMember_HasBlast", scope: !29, file: !29, line: 359, type: !758, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!758 = !DISubroutineType(types: !759)
!759 = !{!24, !84, !24}
!760 = !DISubprogram(name: "Port_BigBeamReady", scope: !29, file: !29, line: 367, type: !761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!761 = !DISubroutineType(types: !762)
!762 = !{!24, !763}
!763 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!764 = !DISubprogram(name: "Port_IsEnemy", scope: !29, file: !29, line: 367, type: !63, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!765 = !DISubprogram(name: "Port_PowerArmorTier", scope: !29, file: !29, line: 358, type: !63, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!766 = distinct !DISubprogram(name: "BtlMove_CountOwnBeams", scope: !29, file: !29, line: 384, type: !546, scopeLine: 384, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !767, keyInstructions: true)
!767 = !{!768, !769, !770, !771, !772}
!768 = !DILocalVariable(name: "chr", arg: 1, scope: !766, file: !29, line: 384, type: !84)
!769 = !DILocalVariable(name: "list", scope: !766, file: !29, line: 385, type: !422)
!770 = !DILocalVariable(name: "n", scope: !766, file: !29, line: 386, type: !22)
!771 = !DILocalVariable(name: "i", scope: !766, file: !29, line: 387, type: !22)
!772 = !DILocalVariable(name: "rec", scope: !773, file: !29, line: 390, type: !480)
!773 = distinct !DILexicalBlock(scope: !774, file: !29, line: 389, column: 39)
!774 = distinct !DILexicalBlock(scope: !766, file: !29, line: 389, column: 5)
!775 = !DILocation(line: 0, scope: !766)
!776 = !DILocation(line: 385, column: 46, scope: !766, atomGroup: 1, atomRank: 3)
!777 = !DILocation(line: 385, column: 46, scope: !766, atomGroup: 1, atomRank: 2)
!778 = !DILocation(line: 389, column: 19, scope: !774, atomGroup: 93, atomRank: 1)
!779 = !DILocation(line: 389, column: 5, scope: !766, atomGroup: 94, atomRank: 1)
!780 = !DILocation(line: 390, column: 49, scope: !773, atomGroup: 6, atomRank: 2)
!781 = !DILocation(line: 0, scope: !773)
!782 = !DILocation(line: 392, column: 18, scope: !783)
!783 = distinct !DILexicalBlock(scope: !773, file: !29, line: 392, column: 13)
!784 = !DILocation(line: 392, column: 23, scope: !783, atomGroup: 7, atomRank: 2)
!785 = !DILocation(line: 392, column: 28, scope: !783, atomGroup: 7, atomRank: 1)
!786 = !DILocation(line: 392, column: 36, scope: !783)
!787 = !DILocation(line: 392, column: 40, scope: !783, atomGroup: 8, atomRank: 2)
!788 = !DILocation(line: 392, column: 45, scope: !783, atomGroup: 8, atomRank: 1)
!789 = !DILocation(line: 392, column: 58, scope: !783)
!790 = !DILocation(line: 392, column: 74, scope: !783)
!791 = !DILocation(line: 392, column: 66, scope: !783, atomGroup: 9, atomRank: 2)
!792 = !DILocation(line: 392, column: 45, scope: !783, atomGroup: 9, atomRank: 1)
!793 = !DILocation(line: 389, column: 35, scope: !774, atomGroup: 11, atomRank: 2)
!794 = !DILocation(line: 389, column: 19, scope: !774, atomGroup: 4, atomRank: 1)
!795 = !DILocation(line: 389, column: 5, scope: !766, atomGroup: 5, atomRank: 1)
!796 = distinct !{!796, !797, !798}
!797 = !DILocation(line: 389, column: 5, scope: !766)
!798 = !DILocation(line: 395, column: 5, scope: !766)
!799 = !DILocation(line: 396, column: 5, scope: !766, atomGroup: 14, atomRank: 1)
!800 = distinct !DISubprogram(name: "BtlMove_ClipToRadius", scope: !29, file: !29, line: 401, type: !801, scopeLine: 401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !803, keyInstructions: true)
!801 = !DISubroutineType(types: !802)
!802 = !{!22, !320, !320, !320, !25}
!803 = !{!804, !805, !806, !807, !808, !809, !810, !811, !812, !813, !814, !815}
!804 = !DILocalVariable(name: "out", arg: 1, scope: !800, file: !29, line: 401, type: !320)
!805 = !DILocalVariable(name: "from", arg: 2, scope: !800, file: !29, line: 401, type: !320)
!806 = !DILocalVariable(name: "to", arg: 3, scope: !800, file: !29, line: 401, type: !320)
!807 = !DILocalVariable(name: "radius", arg: 4, scope: !800, file: !29, line: 401, type: !25)
!808 = !DILocalVariable(name: "p", scope: !800, file: !29, line: 402, type: !11)
!809 = !DILocalVariable(name: "q", scope: !800, file: !29, line: 403, type: !11)
!810 = !DILocalVariable(name: "d", scope: !800, file: !29, line: 404, type: !11)
!811 = !DILocalVariable(name: "a", scope: !800, file: !29, line: 405, type: !25)
!812 = !DILocalVariable(name: "b", scope: !800, file: !29, line: 406, type: !25)
!813 = !DILocalVariable(name: "c", scope: !800, file: !29, line: 407, type: !25)
!814 = !DILocalVariable(name: "disc", scope: !800, file: !29, line: 408, type: !25)
!815 = !DILocalVariable(name: "t", scope: !800, file: !29, line: 409, type: !25)
!816 = distinct !DIAssignID()
!817 = !DILocation(line: 0, scope: !800)
!818 = distinct !DIAssignID()
!819 = distinct !DIAssignID()
!820 = !DILocation(line: 402, column: 5, scope: !800)
!821 = !DILocation(line: 403, column: 5, scope: !800)
!822 = !DILocation(line: 404, column: 5, scope: !800)
!823 = !DILocation(line: 411, column: 5, scope: !800)
!824 = !DILocation(line: 412, column: 5, scope: !800)
!825 = !DILocation(line: 413, column: 7, scope: !800)
!826 = !DILocation(line: 413, column: 9, scope: !800, atomGroup: 1, atomRank: 1)
!827 = distinct !DIAssignID()
!828 = !DILocation(line: 414, column: 7, scope: !800)
!829 = !DILocation(line: 414, column: 9, scope: !800, atomGroup: 2, atomRank: 1)
!830 = distinct !DIAssignID()
!831 = !DILocation(line: 415, column: 5, scope: !800)
!832 = !DILocation(line: 416, column: 9, scope: !800, atomGroup: 3, atomRank: 2)
!833 = !DILocation(line: 417, column: 25, scope: !800)
!834 = !DILocation(line: 417, column: 23, scope: !800, atomGroup: 4, atomRank: 2)
!835 = !DILocation(line: 418, column: 9, scope: !800)
!836 = !DILocation(line: 418, column: 35, scope: !800)
!837 = !DILocation(line: 418, column: 26, scope: !800, atomGroup: 5, atomRank: 2)
!838 = !DILocation(line: 419, column: 14, scope: !800)
!839 = !DILocation(line: 419, column: 22, scope: !800)
!840 = !DILocation(line: 419, column: 38, scope: !800)
!841 = !DILocation(line: 419, column: 18, scope: !800, atomGroup: 6, atomRank: 2)
!842 = !DILocation(line: 420, column: 14, scope: !843, atomGroup: 7, atomRank: 2)
!843 = distinct !DILexicalBlock(scope: !800, file: !29, line: 420, column: 9)
!844 = !DILocation(line: 420, column: 14, scope: !843, atomGroup: 7, atomRank: 1)
!845 = !DILocation(line: 426, column: 10, scope: !800)
!846 = !DILocation(line: 426, column: 27, scope: !800)
!847 = !DILocation(line: 426, column: 37, scope: !800)
!848 = !DILocation(line: 426, column: 32, scope: !800, atomGroup: 11, atomRank: 2)
!849 = !DILocation(line: 427, column: 11, scope: !850, atomGroup: 12, atomRank: 2)
!850 = distinct !DILexicalBlock(scope: !800, file: !29, line: 427, column: 9)
!851 = !DILocation(line: 427, column: 20, scope: !850, atomGroup: 12, atomRank: 1)
!852 = !DILocation(line: 430, column: 5, scope: !800)
!853 = !DILocation(line: 431, column: 5, scope: !800, atomGroup: 15, atomRank: 1)
!854 = !DILocation(line: 432, column: 1, scope: !800)
!855 = !DILocation(line: 432, column: 1, scope: !800, atomGroup: 16, atomRank: 1)
!856 = !DISubprogram(name: "Port_sqrtf", scope: !29, file: !29, line: 31, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubroutineType(types: !858)
!858 = !{!16, !25}
!859 = !DISubprogram(name: "Vec4_Lerp", scope: !29, file: !29, line: 42, type: !860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!860 = !DISubroutineType(types: !861)
!861 = !{null, !320, !320, !320, !25}
!862 = distinct !DISubprogram(name: "BtlMove_TurnYaw", scope: !29, file: !29, line: 437, type: !863, scopeLine: 437, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !865, keyInstructions: true)
!863 = !DISubroutineType(types: !864)
!864 = !{null, !84, !22, !25}
!865 = !{!866, !867, !868, !869, !870, !871, !872, !873, !877, !878}
!866 = !DILocalVariable(name: "chr", arg: 1, scope: !862, file: !29, line: 437, type: !84)
!867 = !DILocalVariable(name: "mode", arg: 2, scope: !862, file: !29, line: 437, type: !22)
!868 = !DILocalVariable(name: "maxStep", arg: 3, scope: !862, file: !29, line: 437, type: !25)
!869 = !DILocalVariable(name: "rot", scope: !862, file: !29, line: 438, type: !11)
!870 = !DILocalVariable(name: "pose", scope: !862, file: !29, line: 439, type: !308)
!871 = !DILocalVariable(name: "target", scope: !862, file: !29, line: 440, type: !25)
!872 = !DILocalVariable(name: "d", scope: !862, file: !29, line: 441, type: !25)
!873 = !DILocalVariable(name: "x", scope: !874, file: !29, line: 446, type: !25)
!874 = distinct !DILexicalBlock(scope: !875, file: !29, line: 445, column: 41)
!875 = distinct !DILexicalBlock(scope: !876, file: !29, line: 445, column: 13)
!876 = distinct !DILexicalBlock(scope: !862, file: !29, line: 443, column: 19)
!877 = !DILocalVariable(name: "y", scope: !874, file: !29, line: 447, type: !25)
!878 = !DILocalVariable(name: "cam", scope: !874, file: !29, line: 448, type: !25)
!879 = distinct !DIAssignID()
!880 = !DILocation(line: 0, scope: !862)
!881 = !DILocation(line: 438, column: 5, scope: !862)
!882 = !DILocation(line: 439, column: 41, scope: !862, atomGroup: 1, atomRank: 3)
!883 = !DILocation(line: 439, column: 41, scope: !862, atomGroup: 1, atomRank: 2)
!884 = !DILocation(line: 440, column: 24, scope: !862)
!885 = !DILocation(line: 440, column: 24, scope: !862, atomGroup: 2, atomRank: 2)
!886 = !DILocation(line: 443, column: 5, scope: !862, atomGroup: 3, atomRank: 1)
!887 = !DILocation(line: 445, column: 13, scope: !875)
!888 = !DILocation(line: 445, column: 13, scope: !875, atomGroup: 4, atomRank: 2)
!889 = !DILocation(line: 445, column: 13, scope: !875, atomGroup: 4, atomRank: 1)
!890 = !DILocation(line: 446, column: 21, scope: !874, atomGroup: 5, atomRank: 2)
!891 = !DILocation(line: 0, scope: !874)
!892 = !DILocation(line: 447, column: 21, scope: !874, atomGroup: 6, atomRank: 2)
!893 = !DILocation(line: 448, column: 28, scope: !874)
!894 = !DILocation(line: 448, column: 28, scope: !874, atomGroup: 7, atomRank: 2)
!895 = !DILocation(line: 450, column: 55, scope: !874)
!896 = !DILocation(line: 450, column: 40, scope: !874)
!897 = !DILocation(line: 450, column: 59, scope: !874)
!898 = !DILocation(line: 450, column: 22, scope: !874, atomGroup: 8, atomRank: 2)
!899 = !DILocation(line: 451, column: 9, scope: !874)
!900 = !DILocation(line: 454, column: 58, scope: !876)
!901 = !DILocation(line: 454, column: 56, scope: !876)
!902 = !DILocation(line: 454, column: 46, scope: !876)
!903 = !DILocation(line: 454, column: 18, scope: !876, atomGroup: 10, atomRank: 2)
!904 = !DILocation(line: 455, column: 9, scope: !876, atomGroup: 11, atomRank: 1)
!905 = !DILocation(line: 458, column: 13, scope: !906)
!906 = distinct !DILexicalBlock(scope: !876, file: !29, line: 458, column: 13)
!907 = !DILocation(line: 458, column: 13, scope: !906, atomGroup: 12, atomRank: 2)
!908 = !DILocation(line: 458, column: 13, scope: !906, atomGroup: 12, atomRank: 1)
!909 = !DILocation(line: 459, column: 22, scope: !910, atomGroup: 13, atomRank: 2)
!910 = distinct !DILexicalBlock(scope: !906, file: !29, line: 458, column: 39)
!911 = !DILocation(line: 460, column: 9, scope: !910)
!912 = !DILocation(line: 463, column: 13, scope: !913)
!913 = distinct !DILexicalBlock(scope: !876, file: !29, line: 463, column: 13)
!914 = !DILocation(line: 463, column: 13, scope: !913, atomGroup: 15, atomRank: 2)
!915 = !DILocation(line: 463, column: 13, scope: !913, atomGroup: 15, atomRank: 1)
!916 = !DILocation(line: 464, column: 40, scope: !917)
!917 = distinct !DILexicalBlock(scope: !913, file: !29, line: 463, column: 39)
!918 = !DILocation(line: 464, column: 59, scope: !917)
!919 = !DILocation(line: 464, column: 22, scope: !917, atomGroup: 16, atomRank: 2)
!920 = !DILocation(line: 465, column: 9, scope: !917)
!921 = !DILocation(line: 468, column: 9, scope: !876)
!922 = !DILocation(line: 469, column: 22, scope: !876)
!923 = !DILocation(line: 469, column: 22, scope: !876, atomGroup: 18, atomRank: 2)
!924 = !DILocation(line: 470, column: 9, scope: !876, atomGroup: 19, atomRank: 1)
!925 = !DILocation(line: 472, column: 41, scope: !876)
!926 = !DILocation(line: 472, column: 30, scope: !876)
!927 = !DILocation(line: 472, column: 55, scope: !876)
!928 = !DILocation(line: 472, column: 44, scope: !876)
!929 = !DILocation(line: 472, column: 18, scope: !876, atomGroup: 20, atomRank: 2)
!930 = !DILocation(line: 473, column: 9, scope: !876, atomGroup: 21, atomRank: 1)
!931 = !DILocation(line: 475, column: 40, scope: !876)
!932 = !DILocation(line: 475, column: 53, scope: !876)
!933 = !DILocation(line: 475, column: 18, scope: !876, atomGroup: 22, atomRank: 2)
!934 = !DILocation(line: 476, column: 9, scope: !876, atomGroup: 23, atomRank: 1)
!935 = !DILocation(line: 478, column: 42, scope: !862)
!936 = !DILocation(line: 478, column: 34, scope: !862)
!937 = !DILocation(line: 478, column: 9, scope: !862, atomGroup: 24, atomRank: 2)
!938 = !DILocation(line: 479, column: 13, scope: !939)
!939 = distinct !DILexicalBlock(scope: !862, file: !29, line: 479, column: 9)
!940 = !DILocation(line: 479, column: 11, scope: !939, atomGroup: 25, atomRank: 2)
!941 = !DILocation(line: 479, column: 11, scope: !939, atomGroup: 25, atomRank: 1)
!942 = !DILocation(line: 482, column: 11, scope: !943, atomGroup: 27, atomRank: 2)
!943 = distinct !DILexicalBlock(scope: !862, file: !29, line: 482, column: 9)
!944 = !DILocation(line: 482, column: 11, scope: !943, atomGroup: 27, atomRank: 1)
!945 = !DILocation(line: 485, column: 41, scope: !862)
!946 = !DILocation(line: 485, column: 45, scope: !862)
!947 = !DILocation(line: 485, column: 17, scope: !862, atomGroup: 29, atomRank: 2)
!948 = !DILocation(line: 485, column: 15, scope: !862, atomGroup: 29, atomRank: 1)
!949 = !DILocation(line: 486, column: 11, scope: !862)
!950 = !DILocation(line: 486, column: 17, scope: !862, atomGroup: 30, atomRank: 1)
!951 = !DILocation(line: 487, column: 1, scope: !862)
!952 = !DILocation(line: 487, column: 1, scope: !862, atomGroup: 31, atomRank: 1)
!953 = !DISubprogram(name: "BtlInput_IsHeld", scope: !29, file: !29, line: 63, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!954 = !DISubroutineType(types: !955)
!955 = !{!22, !84, !956}
!956 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !23, line: 18, baseType: !33)
!957 = !DISubprogram(name: "BtlInput_GetStickX", scope: !29, file: !29, line: 74, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!958 = !DISubroutineType(types: !959)
!959 = !{!25, !84}
!960 = !DISubprogram(name: "BtlInput_GetStickY", scope: !29, file: !29, line: 75, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!961 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !29, file: !29, line: 49, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!962 = !DISubprogram(name: "Port_atan2f", scope: !29, file: !29, line: 30, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = !DISubroutineType(types: !964)
!964 = !{!16, !25, !25}
!965 = !DISubprogram(name: "BtlOpp_GetYaw", scope: !29, file: !29, line: 76, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!966 = !DISubprogram(name: "BtlOpp_GetTargetRot", scope: !29, file: !29, line: 77, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!967 = !DISubroutineType(types: !968)
!968 = !{null, !84, !320}
!969 = distinct !DISubprogram(name: "BtlMove_TurnPitch", scope: !29, file: !29, line: 492, type: !863, scopeLine: 492, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !970, keyInstructions: true)
!970 = !{!971, !972, !973, !974, !975, !976, !977, !978, !979, !980, !981, !982, !983, !986, !987, !988, !991, !992, !993, !996, !998, !999, !1002, !1003, !1006}
!971 = !DILocalVariable(name: "chr", arg: 1, scope: !969, file: !29, line: 492, type: !84)
!972 = !DILocalVariable(name: "mode", arg: 2, scope: !969, file: !29, line: 492, type: !22)
!973 = !DILocalVariable(name: "maxStep", arg: 3, scope: !969, file: !29, line: 492, type: !25)
!974 = !DILocalVariable(name: "to", scope: !969, file: !29, line: 493, type: !11)
!975 = !DILocalVariable(name: "vel", scope: !969, file: !29, line: 494, type: !11)
!976 = !DILocalVariable(name: "oppVel", scope: !969, file: !29, line: 495, type: !11)
!977 = !DILocalVariable(name: "n", scope: !969, file: !29, line: 496, type: !11)
!978 = !DILocalVariable(name: "nOpp", scope: !969, file: !29, line: 497, type: !11)
!979 = !DILocalVariable(name: "nTo", scope: !969, file: !29, line: 498, type: !11)
!980 = !DILocalVariable(name: "pose", scope: !969, file: !29, line: 499, type: !308)
!981 = !DILocalVariable(name: "target", scope: !969, file: !29, line: 500, type: !25)
!982 = !DILocalVariable(name: "d", scope: !969, file: !29, line: 501, type: !25)
!983 = !DILocalVariable(name: "__r2l9", scope: !984, file: !29, line: 505, type: !16)
!984 = distinct !DILexicalBlock(scope: !985, file: !29, line: 505, column: 19)
!985 = distinct !DILexicalBlock(scope: !969, file: !29, line: 503, column: 19)
!986 = !DILocalVariable(name: "__r2l10", scope: !984, file: !29, line: 505, type: !16)
!987 = !DILocalVariable(name: "__r2l11", scope: !984, file: !29, line: 505, type: !25)
!988 = !DILocalVariable(name: "eps", scope: !989, file: !29, line: 515, type: !25)
!989 = distinct !DILexicalBlock(scope: !990, file: !29, line: 514, column: 39)
!990 = distinct !DILexicalBlock(scope: !985, file: !29, line: 514, column: 13)
!991 = !DILocalVariable(name: "speed", scope: !989, file: !29, line: 516, type: !25)
!992 = !DILocalVariable(name: "oppSpeed", scope: !989, file: !29, line: 517, type: !25)
!993 = !DILocalVariable(name: "len", scope: !994, file: !29, line: 522, type: !25)
!994 = distinct !DILexicalBlock(scope: !995, file: !29, line: 521, column: 28)
!995 = distinct !DILexicalBlock(scope: !989, file: !29, line: 521, column: 17)
!996 = !DILocalVariable(name: "__r2l12", scope: !997, file: !29, line: 532, type: !320)
!997 = distinct !DILexicalBlock(scope: !989, file: !29, line: 532, column: 14)
!998 = !DILocalVariable(name: "__r2l13", scope: !997, file: !29, line: 532, type: !320)
!999 = !DILocalVariable(name: "dist", scope: !1000, file: !29, line: 537, type: !25)
!1000 = distinct !DILexicalBlock(scope: !1001, file: !29, line: 536, column: 48)
!1001 = distinct !DILexicalBlock(scope: !989, file: !29, line: 536, column: 17)
!1002 = !DILocalVariable(name: "closing", scope: !1000, file: !29, line: 538, type: !25)
!1003 = !DILocalVariable(name: "t", scope: !1004, file: !29, line: 551, type: !25)
!1004 = distinct !DILexicalBlock(scope: !1005, file: !29, line: 550, column: 36)
!1005 = distinct !DILexicalBlock(scope: !1000, file: !29, line: 550, column: 21)
!1006 = !DILocalVariable(name: "k", scope: !1007, file: !29, line: 567, type: !25)
!1007 = distinct !DILexicalBlock(scope: !1008, file: !29, line: 566, column: 28)
!1008 = distinct !DILexicalBlock(scope: !989, file: !29, line: 566, column: 17)
!1009 = distinct !DIAssignID()
!1010 = !DILocation(line: 0, scope: !969)
!1011 = distinct !DIAssignID()
!1012 = distinct !DIAssignID()
!1013 = distinct !DIAssignID()
!1014 = distinct !DIAssignID()
!1015 = distinct !DIAssignID()
!1016 = !DILocation(line: 493, column: 5, scope: !969)
!1017 = !DILocation(line: 494, column: 5, scope: !969)
!1018 = !DILocation(line: 495, column: 5, scope: !969)
!1019 = !DILocation(line: 496, column: 5, scope: !969)
!1020 = !DILocation(line: 497, column: 5, scope: !969)
!1021 = !DILocation(line: 498, column: 5, scope: !969)
!1022 = !DILocation(line: 499, column: 41, scope: !969, atomGroup: 1, atomRank: 3)
!1023 = !DILocation(line: 499, column: 41, scope: !969, atomGroup: 1, atomRank: 2)
!1024 = !DILocation(line: 500, column: 24, scope: !969)
!1025 = !DILocation(line: 500, column: 24, scope: !969, atomGroup: 2, atomRank: 2)
!1026 = !DILocation(line: 503, column: 5, scope: !969, atomGroup: 3, atomRank: 1)
!1027 = !DILocation(line: 0, scope: !984)
!1028 = !DILocation(line: 505, column: 148, scope: !984)
!1029 = !DILocation(line: 505, column: 146, scope: !984)
!1030 = !DILocation(line: 505, column: 136, scope: !984, atomGroup: 7, atomRank: 2)
!1031 = !DILocation(line: 505, column: 174, scope: !984, atomGroup: 4, atomRank: 2)
!1032 = !DILocation(line: 506, column: 9, scope: !985, atomGroup: 8, atomRank: 1)
!1033 = !DILocation(line: 509, column: 9, scope: !985, atomGroup: 10, atomRank: 1)
!1034 = !DILocation(line: 514, column: 13, scope: !990)
!1035 = !DILocation(line: 514, column: 13, scope: !990, atomGroup: 11, atomRank: 2)
!1036 = !DILocation(line: 514, column: 13, scope: !990, atomGroup: 11, atomRank: 1)
!1037 = !DILocation(line: 519, column: 13, scope: !989)
!1038 = !DILocation(line: 520, column: 21, scope: !989)
!1039 = !DILocation(line: 520, column: 16, scope: !989)
!1040 = !DILocation(line: 520, column: 18, scope: !989)
!1041 = !DILocation(line: 520, column: 18, scope: !989, atomGroup: 12, atomRank: 2)
!1042 = !DILocation(line: 520, column: 18, scope: !989, atomGroup: 12, atomRank: 1)
!1043 = distinct !DIAssignID()
!1044 = !DILocation(line: 521, column: 22, scope: !995, atomGroup: 13, atomRank: 1)
!1045 = !DILocation(line: 522, column: 27, scope: !994, atomGroup: 14, atomRank: 2)
!1046 = !DILocation(line: 0, scope: !994)
!1047 = !DILocation(line: 524, column: 25, scope: !1048, atomGroup: 15, atomRank: 2)
!1048 = distinct !DILexicalBlock(scope: !994, file: !29, line: 524, column: 21)
!1049 = !DILocation(line: 524, column: 25, scope: !1048, atomGroup: 15, atomRank: 1)
!1050 = !DILocation(line: 525, column: 33, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1048, file: !29, line: 524, column: 42)
!1052 = !DILocation(line: 525, column: 26, scope: !1051)
!1053 = !DILocation(line: 525, column: 26, scope: !1051, atomGroup: 16, atomRank: 2)
!1054 = distinct !DIAssignID()
!1055 = !DILocation(line: 526, column: 17, scope: !1051)
!1056 = !DILocation(line: 529, column: 22, scope: !1057, atomGroup: 18, atomRank: 2)
!1057 = distinct !DILexicalBlock(scope: !1058, file: !29, line: 528, column: 28)
!1058 = distinct !DILexicalBlock(scope: !989, file: !29, line: 528, column: 17)
!1059 = !DILocation(line: 530, column: 13, scope: !1057)
!1060 = !DILocation(line: 0, scope: !989)
!1061 = !DILocation(line: 532, column: 40, scope: !997)
!1062 = !DILocation(line: 532, column: 61, scope: !997, atomGroup: 20, atomRank: 2)
!1063 = !DILocation(line: 0, scope: !997)
!1064 = !DILocation(line: 532, column: 99, scope: !997)
!1065 = !DILocation(line: 533, column: 13, scope: !989)
!1066 = !DILocation(line: 534, column: 21, scope: !989, atomGroup: 22, atomRank: 2)
!1067 = !DILocation(line: 535, column: 24, scope: !989, atomGroup: 23, atomRank: 2)
!1068 = !DILocation(line: 536, column: 21, scope: !1001, atomGroup: 24, atomRank: 2)
!1069 = !DILocation(line: 536, column: 29, scope: !1001, atomGroup: 24, atomRank: 1)
!1070 = !DILocation(line: 540, column: 17, scope: !1000)
!1071 = !DILocation(line: 541, column: 17, scope: !1000)
!1072 = !DILocation(line: 542, column: 17, scope: !1000)
!1073 = !DILocation(line: 543, column: 24, scope: !1000, atomGroup: 26, atomRank: 2)
!1074 = !DILocation(line: 0, scope: !1000)
!1075 = !DILocation(line: 544, column: 62, scope: !1000)
!1076 = !DILocation(line: 544, column: 94, scope: !1000)
!1077 = !DILocation(line: 544, column: 68, scope: !1000)
!1078 = !DILocation(line: 545, column: 62, scope: !1000)
!1079 = !DILocation(line: 545, column: 68, scope: !1000)
!1080 = !DILocation(line: 549, column: 46, scope: !1000)
!1081 = !DILocation(line: 549, column: 44, scope: !1000)
!1082 = !DILocation(line: 549, column: 33, scope: !1000, atomGroup: 31, atomRank: 2)
!1083 = !DILocation(line: 550, column: 25, scope: !1005, atomGroup: 32, atomRank: 2)
!1084 = !DILocation(line: 550, column: 25, scope: !1005, atomGroup: 32, atomRank: 1)
!1085 = !DILocation(line: 544, column: 42, scope: !1000)
!1086 = !DILocation(line: 544, column: 40, scope: !1000)
!1087 = !DILocation(line: 544, column: 66, scope: !1000)
!1088 = !DILocation(line: 544, column: 22, scope: !1000, atomGroup: 27, atomRank: 2)
!1089 = !DILocation(line: 545, column: 42, scope: !1000)
!1090 = !DILocation(line: 545, column: 40, scope: !1000)
!1091 = !DILocation(line: 545, column: 66, scope: !1000)
!1092 = !DILocation(line: 545, column: 22, scope: !1000, atomGroup: 28, atomRank: 2)
!1093 = !DILocation(line: 546, column: 26, scope: !1094, atomGroup: 29, atomRank: 2)
!1094 = distinct !DILexicalBlock(scope: !1000, file: !29, line: 546, column: 21)
!1095 = !DILocation(line: 546, column: 26, scope: !1094, atomGroup: 29, atomRank: 1)
!1096 = !DILocation(line: 551, column: 34, scope: !1004, atomGroup: 33, atomRank: 2)
!1097 = !DILocation(line: 0, scope: !1004)
!1098 = !DILocation(line: 553, column: 27, scope: !1099, atomGroup: 34, atomRank: 2)
!1099 = distinct !DILexicalBlock(scope: !1004, file: !29, line: 553, column: 25)
!1100 = !DILocation(line: 553, column: 27, scope: !1099, atomGroup: 34, atomRank: 1)
!1101 = !DILocation(line: 554, column: 30, scope: !1102)
!1102 = distinct !DILexicalBlock(scope: !1099, file: !29, line: 553, column: 44)
!1103 = !DILocation(line: 554, column: 30, scope: !1102, atomGroup: 35, atomRank: 2)
!1104 = !DILocation(line: 554, column: 30, scope: !1102, atomGroup: 35, atomRank: 1)
!1105 = distinct !DIAssignID()
!1106 = !DILocation(line: 555, column: 21, scope: !1102)
!1107 = !DILocation(line: 558, column: 13, scope: !989)
!1108 = !DILocation(line: 559, column: 19, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !989, file: !29, line: 559, column: 17)
!1110 = !DILocation(line: 559, column: 21, scope: !1109, atomGroup: 36, atomRank: 2)
!1111 = !DILocation(line: 559, column: 21, scope: !1109, atomGroup: 36, atomRank: 1)
!1112 = !DILocation(line: 562, column: 21, scope: !1113, atomGroup: 38, atomRank: 2)
!1113 = distinct !DILexicalBlock(scope: !989, file: !29, line: 562, column: 17)
!1114 = !DILocation(line: 562, column: 21, scope: !1113, atomGroup: 38, atomRank: 1)
!1115 = distinct !DIAssignID()
!1116 = !DILocation(line: 565, column: 23, scope: !989)
!1117 = !DILocation(line: 565, column: 36, scope: !989)
!1118 = !DILocation(line: 565, column: 22, scope: !989, atomGroup: 40, atomRank: 2)
!1119 = !DILocation(line: 566, column: 22, scope: !1008, atomGroup: 41, atomRank: 2)
!1120 = !DILocation(line: 566, column: 22, scope: !1008, atomGroup: 41, atomRank: 1)
!1121 = !DILocation(line: 567, column: 26, scope: !1007)
!1122 = !DILocation(line: 567, column: 25, scope: !1007, atomGroup: 42, atomRank: 2)
!1123 = !DILocation(line: 0, scope: !1007)
!1124 = !DILocation(line: 569, column: 23, scope: !1125, atomGroup: 43, atomRank: 2)
!1125 = distinct !DILexicalBlock(scope: !1007, file: !29, line: 569, column: 21)
!1126 = !DILocation(line: 569, column: 23, scope: !1125, atomGroup: 43, atomRank: 1)
!1127 = !DILocation(line: 572, column: 24, scope: !1007, atomGroup: 45, atomRank: 2)
!1128 = !DILocation(line: 573, column: 13, scope: !1007)
!1129 = !DILocation(line: 579, column: 42, scope: !969)
!1130 = !DILocation(line: 579, column: 34, scope: !969)
!1131 = !DILocation(line: 579, column: 9, scope: !969, atomGroup: 47, atomRank: 2)
!1132 = !DILocation(line: 580, column: 13, scope: !1133)
!1133 = distinct !DILexicalBlock(scope: !969, file: !29, line: 580, column: 9)
!1134 = !DILocation(line: 580, column: 11, scope: !1133, atomGroup: 48, atomRank: 2)
!1135 = !DILocation(line: 580, column: 11, scope: !1133, atomGroup: 48, atomRank: 1)
!1136 = !DILocation(line: 583, column: 11, scope: !1137, atomGroup: 50, atomRank: 2)
!1137 = distinct !DILexicalBlock(scope: !969, file: !29, line: 583, column: 9)
!1138 = !DILocation(line: 583, column: 11, scope: !1137, atomGroup: 50, atomRank: 1)
!1139 = !DILocation(line: 586, column: 43, scope: !969)
!1140 = !DILocation(line: 586, column: 49, scope: !969)
!1141 = !DILocation(line: 586, column: 19, scope: !969, atomGroup: 52, atomRank: 2)
!1142 = !DILocation(line: 586, column: 17, scope: !969, atomGroup: 52, atomRank: 1)
!1143 = !DILocation(line: 587, column: 11, scope: !969)
!1144 = !DILocation(line: 587, column: 17, scope: !969, atomGroup: 53, atomRank: 1)
!1145 = !DILocation(line: 588, column: 1, scope: !969)
!1146 = !DILocation(line: 588, column: 1, scope: !969, atomGroup: 54, atomRank: 1)
!1147 = !DISubprogram(name: "BtlUtil_ClampF", scope: !29, file: !29, line: 52, type: !1148, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1148 = !DISubroutineType(types: !1149)
!1149 = !{!25, !25, !25, !25}
!1150 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !29, file: !29, line: 78, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1151 = !DISubprogram(name: "BtlOpp_GetHalfHeightDiff", scope: !29, file: !29, line: 80, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1152 = !DISubprogram(name: "BtlOpp_GetPoseVec30", scope: !29, file: !29, line: 79, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1153 = !DISubprogram(name: "Vec3_Normalize", scope: !29, file: !29, line: 40, type: !389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1154 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !29, file: !29, line: 82, type: !1155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1155 = !DISubroutineType(types: !1156)
!1156 = !{!25, !22}
!1157 = !DISubprogram(name: "BtlOpp_GetRadius", scope: !29, file: !29, line: 81, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1158 = !DISubprogram(name: "Mathf_Asin", scope: !29, file: !29, line: 46, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1159 = distinct !DISubprogram(name: "BtlMove_SteerAtOpponent", scope: !29, file: !29, line: 593, type: !1160, scopeLine: 593, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1162, keyInstructions: true)
!1160 = !DISubroutineType(types: !1161)
!1161 = !{null, !84, !25, !25, !25, !25, !25, !25}
!1162 = !{!1163, !1164, !1165, !1166, !1167, !1168, !1169, !1170, !1171, !1172, !1173, !1174, !1175, !1176, !1177, !1178, !1179, !1180, !1181, !1182, !1183, !1184, !1185, !1186, !1187, !1189, !1190, !1191, !1193, !1195, !1196, !1197, !1198, !1200, !1201, !1202, !1204, !1205, !1206, !1208, !1209}
!1163 = !DILocalVariable(name: "chr", arg: 1, scope: !1159, file: !29, line: 593, type: !84)
!1164 = !DILocalVariable(name: "closeSpeed", arg: 2, scope: !1159, file: !29, line: 593, type: !25)
!1165 = !DILocalVariable(name: "yawAccel", arg: 3, scope: !1159, file: !29, line: 593, type: !25)
!1166 = !DILocalVariable(name: "pitchAccel", arg: 4, scope: !1159, file: !29, line: 593, type: !25)
!1167 = !DILocalVariable(name: "yawMax", arg: 5, scope: !1159, file: !29, line: 593, type: !25)
!1168 = !DILocalVariable(name: "pitchMax", arg: 6, scope: !1159, file: !29, line: 593, type: !25)
!1169 = !DILocalVariable(name: "maxStep", arg: 7, scope: !1159, file: !29, line: 593, type: !25)
!1170 = !DILocalVariable(name: "to", scope: !1159, file: !29, line: 594, type: !11)
!1171 = !DILocalVariable(name: "vel", scope: !1159, file: !29, line: 595, type: !11)
!1172 = !DILocalVariable(name: "oppVel", scope: !1159, file: !29, line: 596, type: !11)
!1173 = !DILocalVariable(name: "n", scope: !1159, file: !29, line: 597, type: !11)
!1174 = !DILocalVariable(name: "pose", scope: !1159, file: !29, line: 598, type: !308)
!1175 = !DILocalVariable(name: "dist", scope: !1159, file: !29, line: 599, type: !25)
!1176 = !DILocalVariable(name: "speed", scope: !1159, file: !29, line: 600, type: !25)
!1177 = !DILocalVariable(name: "oppSpeed", scope: !1159, file: !29, line: 601, type: !25)
!1178 = !DILocalVariable(name: "t", scope: !1159, file: !29, line: 602, type: !25)
!1179 = !DILocalVariable(name: "k", scope: !1159, file: !29, line: 603, type: !25)
!1180 = !DILocalVariable(name: "k2", scope: !1159, file: !29, line: 604, type: !25)
!1181 = !DILocalVariable(name: "goal2", scope: !1159, file: !29, line: 605, type: !25)
!1182 = !DILocalVariable(name: "cur", scope: !1159, file: !29, line: 606, type: !25)
!1183 = !DILocalVariable(name: "diff", scope: !1159, file: !29, line: 607, type: !25)
!1184 = !DILocalVariable(name: "goal", scope: !1159, file: !29, line: 608, type: !25)
!1185 = !DILocalVariable(name: "base", scope: !1159, file: !29, line: 609, type: !25)
!1186 = !DILocalVariable(name: "step", scope: !1159, file: !29, line: 610, type: !25)
!1187 = !DILocalVariable(name: "__r2l14", scope: !1188, file: !29, line: 641, type: !25)
!1188 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 641, column: 13)
!1189 = !DILocalVariable(name: "__r2l15", scope: !1188, file: !29, line: 641, type: !25)
!1190 = !DILocalVariable(name: "__r2l16", scope: !1188, file: !29, line: 641, type: !16)
!1191 = !DILocalVariable(name: "__r2l69", scope: !1192, file: !29, line: 643, type: !25)
!1192 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 643, column: 20)
!1193 = !DILocalVariable(name: "__r2l17", scope: !1194, file: !29, line: 643, type: !25)
!1194 = distinct !DILexicalBlock(scope: !1192, file: !29, line: 643, column: 46)
!1195 = !DILocalVariable(name: "__r2l18", scope: !1194, file: !29, line: 643, type: !16)
!1196 = !DILocalVariable(name: "__r2l70", scope: !1192, file: !29, line: 643, type: !25)
!1197 = !DILocalVariable(name: "__r2l71", scope: !1192, file: !29, line: 643, type: !25)
!1198 = !DILocalVariable(name: "__r2l19", scope: !1199, file: !29, line: 645, type: !25)
!1199 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 645, column: 48)
!1200 = !DILocalVariable(name: "__r2l20", scope: !1199, file: !29, line: 645, type: !25)
!1201 = !DILocalVariable(name: "__r2l21", scope: !1199, file: !29, line: 645, type: !25)
!1202 = !DILocalVariable(name: "__r2l22", scope: !1203, file: !29, line: 655, type: !25)
!1203 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 655, column: 14)
!1204 = !DILocalVariable(name: "__r2l23", scope: !1203, file: !29, line: 655, type: !25)
!1205 = !DILocalVariable(name: "__r2l24", scope: !1203, file: !29, line: 655, type: !16)
!1206 = !DILocalVariable(name: "__r2l25", scope: !1207, file: !29, line: 664, type: !25)
!1207 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 664, column: 52)
!1208 = !DILocalVariable(name: "__r2l26", scope: !1207, file: !29, line: 664, type: !25)
!1209 = !DILocalVariable(name: "__r2l27", scope: !1207, file: !29, line: 664, type: !25)
!1210 = distinct !DIAssignID()
!1211 = !DILocation(line: 0, scope: !1159)
!1212 = distinct !DIAssignID()
!1213 = distinct !DIAssignID()
!1214 = distinct !DIAssignID()
!1215 = !DILocation(line: 594, column: 5, scope: !1159)
!1216 = !DILocation(line: 595, column: 5, scope: !1159)
!1217 = !DILocation(line: 596, column: 5, scope: !1159)
!1218 = !DILocation(line: 597, column: 5, scope: !1159)
!1219 = !DILocation(line: 598, column: 41, scope: !1159, atomGroup: 1, atomRank: 3)
!1220 = !DILocation(line: 598, column: 41, scope: !1159, atomGroup: 1, atomRank: 2)
!1221 = !DILocation(line: 612, column: 10, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 612, column: 9)
!1223 = !DILocation(line: 612, column: 10, scope: !1222, atomGroup: 2, atomRank: 2)
!1224 = !DILocation(line: 612, column: 9, scope: !1222, atomGroup: 2, atomRank: 1)
!1225 = distinct !DIAssignID()
!1226 = !DILocation(line: 0, scope: !862, inlinedAt: !1227)
!1227 = distinct !DILocation(line: 613, column: 9, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1222, file: !29, line: 612, column: 36)
!1229 = !DILocation(line: 439, column: 41, scope: !862, inlinedAt: !1227, atomGroup: 1, atomRank: 3)
!1230 = !DILocation(line: 439, column: 41, scope: !862, inlinedAt: !1227, atomGroup: 1, atomRank: 2)
!1231 = !DILocation(line: 440, column: 24, scope: !862, inlinedAt: !1227)
!1232 = !DILocation(line: 440, column: 24, scope: !862, inlinedAt: !1227, atomGroup: 2, atomRank: 2)
!1233 = !DILocation(line: 478, column: 34, scope: !862, inlinedAt: !1227)
!1234 = !DILocation(line: 478, column: 9, scope: !862, inlinedAt: !1227, atomGroup: 24, atomRank: 2)
!1235 = !DILocation(line: 479, column: 13, scope: !939, inlinedAt: !1227)
!1236 = !DILocation(line: 479, column: 11, scope: !939, inlinedAt: !1227, atomGroup: 25, atomRank: 2)
!1237 = !DILocation(line: 479, column: 11, scope: !939, inlinedAt: !1227, atomGroup: 25, atomRank: 1)
!1238 = !DILocation(line: 482, column: 11, scope: !943, inlinedAt: !1227, atomGroup: 27, atomRank: 2)
!1239 = !DILocation(line: 482, column: 11, scope: !943, inlinedAt: !1227, atomGroup: 27, atomRank: 1)
!1240 = !DILocation(line: 485, column: 41, scope: !862, inlinedAt: !1227)
!1241 = !DILocation(line: 485, column: 45, scope: !862, inlinedAt: !1227)
!1242 = !DILocation(line: 485, column: 17, scope: !862, inlinedAt: !1227, atomGroup: 29, atomRank: 2)
!1243 = !DILocation(line: 485, column: 15, scope: !862, inlinedAt: !1227, atomGroup: 29, atomRank: 1)
!1244 = !DILocation(line: 486, column: 11, scope: !862, inlinedAt: !1227)
!1245 = !DILocation(line: 486, column: 17, scope: !862, inlinedAt: !1227, atomGroup: 30, atomRank: 1)
!1246 = distinct !DIAssignID()
!1247 = !DILocation(line: 0, scope: !969, inlinedAt: !1248)
!1248 = distinct !DILocation(line: 614, column: 9, scope: !1228)
!1249 = !DILocation(line: 499, column: 41, scope: !969, inlinedAt: !1248, atomGroup: 1, atomRank: 3)
!1250 = !DILocation(line: 499, column: 41, scope: !969, inlinedAt: !1248, atomGroup: 1, atomRank: 2)
!1251 = !DILocation(line: 500, column: 24, scope: !969, inlinedAt: !1248)
!1252 = !DILocation(line: 500, column: 24, scope: !969, inlinedAt: !1248, atomGroup: 2, atomRank: 2)
!1253 = !DILocation(line: 579, column: 34, scope: !969, inlinedAt: !1248)
!1254 = !DILocation(line: 579, column: 9, scope: !969, inlinedAt: !1248, atomGroup: 47, atomRank: 2)
!1255 = !DILocation(line: 580, column: 11, scope: !1133, inlinedAt: !1248, atomGroup: 48, atomRank: 2)
!1256 = !DILocation(line: 580, column: 11, scope: !1133, inlinedAt: !1248, atomGroup: 48, atomRank: 1)
!1257 = !DILocation(line: 583, column: 11, scope: !1137, inlinedAt: !1248, atomGroup: 50, atomRank: 2)
!1258 = !DILocation(line: 583, column: 11, scope: !1137, inlinedAt: !1248, atomGroup: 50, atomRank: 1)
!1259 = !DILocation(line: 586, column: 43, scope: !969, inlinedAt: !1248)
!1260 = !DILocation(line: 586, column: 49, scope: !969, inlinedAt: !1248)
!1261 = !DILocation(line: 586, column: 19, scope: !969, inlinedAt: !1248, atomGroup: 52, atomRank: 2)
!1262 = !DILocation(line: 586, column: 17, scope: !969, inlinedAt: !1248, atomGroup: 52, atomRank: 1)
!1263 = !DILocation(line: 587, column: 11, scope: !969, inlinedAt: !1248)
!1264 = !DILocation(line: 587, column: 17, scope: !969, inlinedAt: !1248, atomGroup: 53, atomRank: 1)
!1265 = !DILocation(line: 615, column: 9, scope: !1228, atomGroup: 3, atomRank: 1)
!1266 = !DILocation(line: 617, column: 5, scope: !1159)
!1267 = !DILocation(line: 618, column: 13, scope: !1159)
!1268 = !DILocation(line: 618, column: 8, scope: !1159)
!1269 = !DILocation(line: 618, column: 10, scope: !1159)
!1270 = !DILocation(line: 618, column: 10, scope: !1159, atomGroup: 4, atomRank: 2)
!1271 = !DILocation(line: 618, column: 10, scope: !1159, atomGroup: 4, atomRank: 1)
!1272 = distinct !DIAssignID()
!1273 = !DILocation(line: 619, column: 12, scope: !1159, atomGroup: 5, atomRank: 2)
!1274 = !DILocation(line: 620, column: 39, scope: !1159)
!1275 = !DILocation(line: 620, column: 13, scope: !1159)
!1276 = !DILocation(line: 620, column: 46, scope: !1159)
!1277 = !DILocation(line: 620, column: 10, scope: !1159, atomGroup: 6, atomRank: 2)
!1278 = !DILocation(line: 621, column: 13, scope: !1159)
!1279 = !DILocation(line: 621, column: 35, scope: !1159)
!1280 = !DILocation(line: 621, column: 10, scope: !1159, atomGroup: 7, atomRank: 2)
!1281 = !DILocation(line: 622, column: 14, scope: !1282, atomGroup: 8, atomRank: 2)
!1282 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 622, column: 9)
!1283 = !DILocation(line: 622, column: 14, scope: !1282, atomGroup: 8, atomRank: 1)
!1284 = !DILocation(line: 625, column: 28, scope: !1159)
!1285 = !DILocation(line: 625, column: 21, scope: !1159)
!1286 = !DILocation(line: 625, column: 5, scope: !1159)
!1287 = !DILocation(line: 626, column: 5, scope: !1159)
!1288 = !DILocation(line: 627, column: 13, scope: !1159, atomGroup: 10, atomRank: 2)
!1289 = !DILocation(line: 628, column: 16, scope: !1159, atomGroup: 11, atomRank: 2)
!1290 = !DILocation(line: 629, column: 23, scope: !1291, atomGroup: 12, atomRank: 2)
!1291 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 629, column: 9)
!1292 = !DILocation(line: 629, column: 31, scope: !1291, atomGroup: 12, atomRank: 1)
!1293 = !DILocation(line: 630, column: 35, scope: !1294)
!1294 = distinct !DILexicalBlock(scope: !1291, file: !29, line: 629, column: 60)
!1295 = !DILocation(line: 630, column: 68, scope: !1294)
!1296 = !DILocation(line: 630, column: 59, scope: !1294)
!1297 = !DILocation(line: 630, column: 32, scope: !1294)
!1298 = !DILocation(line: 630, column: 20, scope: !1294, atomGroup: 14, atomRank: 2)
!1299 = !DILocation(line: 631, column: 5, scope: !1294)
!1300 = !DILocation(line: 633, column: 23, scope: !1301, atomGroup: 16, atomRank: 2)
!1301 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 633, column: 9)
!1302 = !DILocation(line: 633, column: 23, scope: !1301, atomGroup: 16, atomRank: 1)
!1303 = !DILocation(line: 636, column: 23, scope: !1304, atomGroup: 18, atomRank: 2)
!1304 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 636, column: 9)
!1305 = !DILocation(line: 636, column: 23, scope: !1304, atomGroup: 18, atomRank: 1)
!1306 = !DILocation(line: 0, scope: !1188)
!1307 = !DILocation(line: 641, column: 70, scope: !1188, atomGroup: 23, atomRank: 2)
!1308 = !DILocation(line: 641, column: 123, scope: !1188)
!1309 = !DILocation(line: 641, column: 121, scope: !1188, atomGroup: 24, atomRank: 2)
!1310 = !DILocation(line: 641, column: 149, scope: !1188, atomGroup: 21, atomRank: 2)
!1311 = !DILocation(line: 642, column: 25, scope: !1159)
!1312 = !DILocation(line: 642, column: 17, scope: !1159, atomGroup: 25, atomRank: 2)
!1313 = !DILocation(line: 0, scope: !1194)
!1314 = !DILocation(line: 643, column: 105, scope: !1194, atomGroup: 29, atomRank: 2)
!1315 = !DILocation(line: 643, column: 129, scope: !1194, atomGroup: 27, atomRank: 2)
!1316 = !DILocation(line: 0, scope: !1192)
!1317 = !DILocation(line: 643, column: 225, scope: !1192, atomGroup: 31, atomRank: 2)
!1318 = !DILocation(line: 643, column: 233, scope: !1192, atomGroup: 26, atomRank: 2)
!1319 = !DILocation(line: 643, column: 17, scope: !1159, atomGroup: 26, atomRank: 1)
!1320 = !DILocation(line: 644, column: 45, scope: !1159)
!1321 = !DILocation(line: 644, column: 51, scope: !1159)
!1322 = !DILocation(line: 644, column: 30, scope: !1159)
!1323 = !DILocation(line: 644, column: 62, scope: !1159)
!1324 = !DILocation(line: 644, column: 54, scope: !1159)
!1325 = !DILocation(line: 644, column: 12, scope: !1159, atomGroup: 32, atomRank: 2)
!1326 = !DILocation(line: 645, column: 41, scope: !1159)
!1327 = !DILocation(line: 0, scope: !1199)
!1328 = !DILocation(line: 645, column: 106, scope: !1199, atomGroup: 35, atomRank: 2)
!1329 = !DILocation(line: 645, column: 163, scope: !1199)
!1330 = !DILocation(line: 645, column: 140, scope: !1199, atomGroup: 36, atomRank: 2)
!1331 = !DILocation(line: 645, column: 178, scope: !1199, atomGroup: 33, atomRank: 2)
!1332 = !DILocation(line: 645, column: 45, scope: !1159)
!1333 = !DILocation(line: 645, column: 17, scope: !1159, atomGroup: 33, atomRank: 2)
!1334 = !DILocation(line: 645, column: 15, scope: !1159, atomGroup: 33, atomRank: 1)
!1335 = !DILocation(line: 646, column: 23, scope: !1336, atomGroup: 37, atomRank: 1)
!1336 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 646, column: 9)
!1337 = !DILocation(line: 651, column: 5, scope: !1159)
!1338 = !DILocation(line: 652, column: 5, scope: !1159)
!1339 = !DILocation(line: 653, column: 28, scope: !1159)
!1340 = !DILocation(line: 653, column: 11, scope: !1159, atomGroup: 40, atomRank: 2)
!1341 = !DILocation(line: 653, column: 9, scope: !1159, atomGroup: 40, atomRank: 1)
!1342 = distinct !DIAssignID()
!1343 = !DILocation(line: 654, column: 13, scope: !1159)
!1344 = !DILocation(line: 0, scope: !1203)
!1345 = !DILocation(line: 655, column: 73, scope: !1203, atomGroup: 44, atomRank: 2)
!1346 = !DILocation(line: 655, column: 130, scope: !1203)
!1347 = !DILocation(line: 655, column: 128, scope: !1203, atomGroup: 45, atomRank: 2)
!1348 = !DILocation(line: 655, column: 156, scope: !1203, atomGroup: 42, atomRank: 2)
!1349 = !DILocation(line: 656, column: 17, scope: !1159)
!1350 = !DILocation(line: 656, column: 17, scope: !1159, atomGroup: 46, atomRank: 2)
!1351 = !DILocation(line: 657, column: 18, scope: !1159, atomGroup: 47, atomRank: 2)
!1352 = !DILocation(line: 658, column: 12, scope: !1159, atomGroup: 48, atomRank: 2)
!1353 = !DILocation(line: 659, column: 20, scope: !1354, atomGroup: 49, atomRank: 2)
!1354 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 659, column: 9)
!1355 = !DILocation(line: 659, column: 20, scope: !1354, atomGroup: 49, atomRank: 1)
!1356 = !DILocation(line: 662, column: 19, scope: !1159, atomGroup: 51, atomRank: 2)
!1357 = !DILocation(line: 662, column: 17, scope: !1159, atomGroup: 51, atomRank: 1)
!1358 = !DILocation(line: 663, column: 36, scope: !1159)
!1359 = !DILocation(line: 663, column: 13, scope: !1159, atomGroup: 52, atomRank: 2)
!1360 = !DILocation(line: 664, column: 43, scope: !1159)
!1361 = !DILocation(line: 0, scope: !1207)
!1362 = !DILocation(line: 664, column: 168, scope: !1207)
!1363 = !DILocation(line: 664, column: 144, scope: !1207, atomGroup: 56, atomRank: 2)
!1364 = !DILocation(line: 664, column: 185, scope: !1207, atomGroup: 53, atomRank: 2)
!1365 = !DILocation(line: 664, column: 49, scope: !1159)
!1366 = !DILocation(line: 664, column: 19, scope: !1159, atomGroup: 53, atomRank: 2)
!1367 = !DILocation(line: 665, column: 11, scope: !1368, atomGroup: 57, atomRank: 2)
!1368 = distinct !DILexicalBlock(scope: !1159, file: !29, line: 665, column: 9)
!1369 = !DILocation(line: 665, column: 11, scope: !1368, atomGroup: 57, atomRank: 1)
!1370 = !DILocation(line: 668, column: 1, scope: !1159)
!1371 = !DILocation(line: 668, column: 1, scope: !1159, atomGroup: 59, atomRank: 1)
!1372 = !DISubprogram(name: "BtlUtil_MinF", scope: !29, file: !29, line: 53, type: !1373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1373 = !DISubroutineType(types: !1374)
!1374 = !{!25, !25, !25}
!1375 = !DISubprogram(name: "BtlUtil_ApproachF", scope: !29, file: !29, line: 51, type: !1148, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1376 = distinct !DISubprogram(name: "BtlMove_TurnModelYaw", scope: !29, file: !29, line: 671, type: !1377, scopeLine: 671, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1379, keyInstructions: true)
!1377 = !DISubroutineType(types: !1378)
!1378 = !{null, !84, !25, !25}
!1379 = !{!1380, !1381, !1382, !1383, !1384, !1385}
!1380 = !DILocalVariable(name: "chr", arg: 1, scope: !1376, file: !29, line: 671, type: !84)
!1381 = !DILocalVariable(name: "maxStep", arg: 2, scope: !1376, file: !29, line: 671, type: !25)
!1382 = !DILocalVariable(name: "rate", arg: 3, scope: !1376, file: !29, line: 671, type: !25)
!1383 = !DILocalVariable(name: "pose", scope: !1376, file: !29, line: 672, type: !308)
!1384 = !DILocalVariable(name: "d", scope: !1376, file: !29, line: 673, type: !25)
!1385 = !DILocalVariable(name: "step", scope: !1376, file: !29, line: 674, type: !25)
!1386 = !DILocation(line: 0, scope: !1376)
!1387 = !DILocation(line: 672, column: 41, scope: !1376, atomGroup: 1, atomRank: 3)
!1388 = !DILocation(line: 672, column: 41, scope: !1376, atomGroup: 1, atomRank: 2)
!1389 = !DILocation(line: 673, column: 37, scope: !1376)
!1390 = !DILocation(line: 673, column: 53, scope: !1376)
!1391 = !DILocation(line: 673, column: 41, scope: !1376)
!1392 = !DILocation(line: 673, column: 13, scope: !1376, atomGroup: 2, atomRank: 2)
!1393 = !DILocation(line: 674, column: 16, scope: !1376)
!1394 = !DILocation(line: 674, column: 35, scope: !1376, atomGroup: 3, atomRank: 2)
!1395 = !DILocation(line: 676, column: 14, scope: !1396, atomGroup: 4, atomRank: 2)
!1396 = distinct !DILexicalBlock(scope: !1376, file: !29, line: 676, column: 9)
!1397 = !DILocation(line: 676, column: 14, scope: !1396, atomGroup: 4, atomRank: 1)
!1398 = !DILocation(line: 679, column: 17, scope: !1399, atomGroup: 6, atomRank: 2)
!1399 = distinct !DILexicalBlock(scope: !1376, file: !29, line: 679, column: 9)
!1400 = !DILocation(line: 679, column: 17, scope: !1399, atomGroup: 6, atomRank: 1)
!1401 = !DILocation(line: 682, column: 13, scope: !1402)
!1402 = distinct !DILexicalBlock(scope: !1376, file: !29, line: 682, column: 9)
!1403 = !DILocation(line: 682, column: 11, scope: !1402, atomGroup: 8, atomRank: 2)
!1404 = !DILocation(line: 682, column: 11, scope: !1402, atomGroup: 8, atomRank: 1)
!1405 = !DILocation(line: 683, column: 51, scope: !1406)
!1406 = distinct !DILexicalBlock(scope: !1402, file: !29, line: 682, column: 20)
!1407 = !DILocation(line: 683, column: 53, scope: !1406)
!1408 = !DILocation(line: 683, column: 23, scope: !1406, atomGroup: 9, atomRank: 2)
!1409 = !DILocation(line: 684, column: 5, scope: !1406)
!1410 = !DILocation(line: 684, column: 21, scope: !1411, atomGroup: 10, atomRank: 2)
!1411 = distinct !DILexicalBlock(scope: !1402, file: !29, line: 684, column: 16)
!1412 = !DILocation(line: 684, column: 21, scope: !1411, atomGroup: 10, atomRank: 1)
!1413 = !DILocation(line: 685, column: 51, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1411, file: !29, line: 684, column: 26)
!1415 = !DILocation(line: 685, column: 53, scope: !1414)
!1416 = !DILocation(line: 685, column: 23, scope: !1414, atomGroup: 11, atomRank: 2)
!1417 = !DILocation(line: 686, column: 5, scope: !1414)
!1418 = !DILocation(line: 687, column: 29, scope: !1419, atomGroup: 12, atomRank: 2)
!1419 = distinct !DILexicalBlock(scope: !1411, file: !29, line: 686, column: 12)
!1420 = !DILocation(line: 0, scope: !1402)
!1421 = !DILocation(line: 689, column: 1, scope: !1376, atomGroup: 13, atomRank: 1)
!1422 = distinct !DISubprogram(name: "BtlMove_SetHeading", scope: !29, file: !29, line: 692, type: !1377, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1423, keyInstructions: true)
!1423 = !{!1424, !1425, !1426, !1427}
!1424 = !DILocalVariable(name: "chr", arg: 1, scope: !1422, file: !29, line: 692, type: !84)
!1425 = !DILocalVariable(name: "yaw", arg: 2, scope: !1422, file: !29, line: 692, type: !25)
!1426 = !DILocalVariable(name: "pitch", arg: 3, scope: !1422, file: !29, line: 692, type: !25)
!1427 = !DILocalVariable(name: "pose", scope: !1422, file: !29, line: 693, type: !308)
!1428 = !DILocation(line: 0, scope: !1422)
!1429 = !DILocation(line: 693, column: 41, scope: !1422, atomGroup: 1, atomRank: 3)
!1430 = !DILocation(line: 693, column: 41, scope: !1422, atomGroup: 1, atomRank: 2)
!1431 = !DILocation(line: 695, column: 11, scope: !1422)
!1432 = !DILocation(line: 695, column: 15, scope: !1422, atomGroup: 2, atomRank: 1)
!1433 = !DILocation(line: 696, column: 15, scope: !1422)
!1434 = !DILocation(line: 696, column: 17, scope: !1422, atomGroup: 3, atomRank: 1)
!1435 = !DILocation(line: 697, column: 11, scope: !1422)
!1436 = !DILocation(line: 697, column: 17, scope: !1422, atomGroup: 4, atomRank: 1)
!1437 = !DILocation(line: 698, column: 1, scope: !1422, atomGroup: 5, atomRank: 1)
!1438 = distinct !DISubprogram(name: "BtlMove_TurnToPoint", scope: !29, file: !29, line: 701, type: !1439, scopeLine: 701, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1441, keyInstructions: true)
!1439 = !DISubroutineType(types: !1440)
!1440 = !{null, !84, !320, !25, !25}
!1441 = !{!1442, !1443, !1444, !1445, !1446, !1447, !1448, !1449, !1450, !1451, !1453, !1454, !1455, !1457, !1458}
!1442 = !DILocalVariable(name: "chr", arg: 1, scope: !1438, file: !29, line: 701, type: !84)
!1443 = !DILocalVariable(name: "target", arg: 2, scope: !1438, file: !29, line: 701, type: !320)
!1444 = !DILocalVariable(name: "yawStep", arg: 3, scope: !1438, file: !29, line: 701, type: !25)
!1445 = !DILocalVariable(name: "pitchStep", arg: 4, scope: !1438, file: !29, line: 701, type: !25)
!1446 = !DILocalVariable(name: "d", scope: !1438, file: !29, line: 702, type: !11)
!1447 = !DILocalVariable(name: "pose", scope: !1438, file: !29, line: 703, type: !308)
!1448 = !DILocalVariable(name: "eps", scope: !1438, file: !29, line: 704, type: !25)
!1449 = !DILocalVariable(name: "ang", scope: !1438, file: !29, line: 705, type: !25)
!1450 = !DILocalVariable(name: "pitch", scope: !1438, file: !29, line: 706, type: !25)
!1451 = !DILocalVariable(name: "__r2l28", scope: !1452, file: !29, line: 717, type: !25)
!1452 = distinct !DILexicalBlock(scope: !1438, file: !29, line: 717, column: 48)
!1453 = !DILocalVariable(name: "__r2l29", scope: !1452, file: !29, line: 717, type: !25)
!1454 = !DILocalVariable(name: "__r2l30", scope: !1452, file: !29, line: 717, type: !25)
!1455 = !DILocalVariable(name: "__r2l31", scope: !1456, file: !29, line: 725, type: !25)
!1456 = distinct !DILexicalBlock(scope: !1438, file: !29, line: 725, column: 52)
!1457 = !DILocalVariable(name: "__r2l32", scope: !1456, file: !29, line: 725, type: !25)
!1458 = !DILocalVariable(name: "__r2l33", scope: !1456, file: !29, line: 725, type: !25)
!1459 = distinct !DIAssignID()
!1460 = !DILocation(line: 0, scope: !1438)
!1461 = !DILocation(line: 702, column: 5, scope: !1438)
!1462 = !DILocation(line: 703, column: 41, scope: !1438, atomGroup: 1, atomRank: 3)
!1463 = !DILocation(line: 703, column: 41, scope: !1438, atomGroup: 1, atomRank: 2)
!1464 = !DILocation(line: 708, column: 5, scope: !1438)
!1465 = !DILocation(line: 710, column: 15, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1438, file: !29, line: 710, column: 9)
!1467 = !DILocation(line: 710, column: 13, scope: !1466, atomGroup: 3, atomRank: 2)
!1468 = !DILocation(line: 710, column: 13, scope: !1466, atomGroup: 3, atomRank: 1)
!1469 = !DILocation(line: 711, column: 9, scope: !1470)
!1470 = distinct !DILexicalBlock(scope: !1466, file: !29, line: 710, column: 32)
!1471 = !DILocation(line: 712, column: 5, scope: !1470)
!1472 = !DILocation(line: 714, column: 33, scope: !1473)
!1473 = distinct !DILexicalBlock(scope: !1438, file: !29, line: 714, column: 9)
!1474 = !DILocation(line: 714, column: 15, scope: !1473)
!1475 = !DILocation(line: 714, column: 13, scope: !1473, atomGroup: 5, atomRank: 2)
!1476 = !DILocation(line: 0, scope: !1473)
!1477 = !DILocation(line: 714, column: 36, scope: !1473, atomGroup: 5, atomRank: 1)
!1478 = !DILocation(line: 715, column: 15, scope: !1479, atomGroup: 7, atomRank: 2)
!1479 = distinct !DILexicalBlock(scope: !1473, file: !29, line: 714, column: 67)
!1480 = !DILocation(line: 716, column: 5, scope: !1479)
!1481 = !DILocation(line: 717, column: 41, scope: !1438)
!1482 = !DILocation(line: 0, scope: !1452)
!1483 = !DILocation(line: 717, column: 106, scope: !1452, atomGroup: 10, atomRank: 2)
!1484 = !DILocation(line: 717, column: 162, scope: !1452)
!1485 = !DILocation(line: 717, column: 140, scope: !1452, atomGroup: 11, atomRank: 2)
!1486 = !DILocation(line: 717, column: 177, scope: !1452, atomGroup: 8, atomRank: 2)
!1487 = !DILocation(line: 717, column: 45, scope: !1438)
!1488 = !DILocation(line: 717, column: 17, scope: !1438, atomGroup: 8, atomRank: 2)
!1489 = !DILocation(line: 717, column: 15, scope: !1438, atomGroup: 8, atomRank: 1)
!1490 = !DILocation(line: 718, column: 11, scope: !1491)
!1491 = distinct !DILexicalBlock(scope: !1438, file: !29, line: 718, column: 9)
!1492 = !DILocation(line: 718, column: 13, scope: !1491, atomGroup: 12, atomRank: 2)
!1493 = !DILocation(line: 718, column: 13, scope: !1491, atomGroup: 12, atomRank: 1)
!1494 = !DILocation(line: 721, column: 13, scope: !1495, atomGroup: 14, atomRank: 2)
!1495 = distinct !DILexicalBlock(scope: !1438, file: !29, line: 721, column: 9)
!1496 = !DILocation(line: 721, column: 13, scope: !1495, atomGroup: 14, atomRank: 1)
!1497 = distinct !DIAssignID()
!1498 = !DILocation(line: 724, column: 14, scope: !1438)
!1499 = !DILocation(line: 724, column: 27, scope: !1438)
!1500 = !DILocation(line: 724, column: 13, scope: !1438, atomGroup: 16, atomRank: 2)
!1501 = !DILocation(line: 725, column: 43, scope: !1438)
!1502 = !DILocation(line: 0, scope: !1456)
!1503 = !DILocation(line: 725, column: 112, scope: !1456, atomGroup: 19, atomRank: 2)
!1504 = !DILocation(line: 725, column: 172, scope: !1456)
!1505 = !DILocation(line: 725, column: 148, scope: !1456, atomGroup: 20, atomRank: 2)
!1506 = !DILocation(line: 725, column: 189, scope: !1456, atomGroup: 17, atomRank: 2)
!1507 = !DILocation(line: 725, column: 49, scope: !1438)
!1508 = !DILocation(line: 725, column: 19, scope: !1438, atomGroup: 17, atomRank: 2)
!1509 = !DILocation(line: 725, column: 17, scope: !1438, atomGroup: 17, atomRank: 1)
!1510 = !DILocation(line: 726, column: 11, scope: !1438)
!1511 = !DILocation(line: 726, column: 17, scope: !1438, atomGroup: 21, atomRank: 1)
!1512 = !DILocation(line: 727, column: 11, scope: !1438)
!1513 = !DILocation(line: 727, column: 17, scope: !1438, atomGroup: 22, atomRank: 1)
!1514 = !DILocation(line: 728, column: 1, scope: !1438)
!1515 = !DILocation(line: 728, column: 1, scope: !1438, atomGroup: 23, atomRank: 1)
!1516 = distinct !DISubprogram(name: "BtlMove_SetDirection", scope: !29, file: !29, line: 733, type: !250, scopeLine: 733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1517, keyInstructions: true)
!1517 = !{!1518, !1519, !1520, !1521, !1522, !1523, !1524, !1525, !1526, !1527, !1531, !1532}
!1518 = !DILocalVariable(name: "chr", arg: 1, scope: !1516, file: !29, line: 733, type: !84)
!1519 = !DILocalVariable(name: "mode", arg: 2, scope: !1516, file: !29, line: 733, type: !22)
!1520 = !DILocalVariable(name: "v", scope: !1516, file: !29, line: 734, type: !11)
!1521 = !DILocalVariable(name: "pose", scope: !1516, file: !29, line: 735, type: !308)
!1522 = !DILocalVariable(name: "dir", scope: !1516, file: !29, line: 736, type: !569)
!1523 = !DILocalVariable(name: "c", scope: !1516, file: !29, line: 737, type: !25)
!1524 = !DILocalVariable(name: "s", scope: !1516, file: !29, line: 738, type: !25)
!1525 = !DILocalVariable(name: "cp", scope: !1516, file: !29, line: 739, type: !25)
!1526 = !DILocalVariable(name: "sp", scope: !1516, file: !29, line: 740, type: !25)
!1527 = !DILocalVariable(name: "x", scope: !1528, file: !29, line: 751, type: !25)
!1528 = distinct !DILexicalBlock(scope: !1529, file: !29, line: 750, column: 41)
!1529 = distinct !DILexicalBlock(scope: !1530, file: !29, line: 750, column: 13)
!1530 = distinct !DILexicalBlock(scope: !1516, file: !29, line: 747, column: 19)
!1531 = !DILocalVariable(name: "y", scope: !1528, file: !29, line: 752, type: !25)
!1532 = !DILocalVariable(name: "a", scope: !1528, file: !29, line: 753, type: !25)
!1533 = distinct !DIAssignID()
!1534 = !DILocation(line: 0, scope: !1516)
!1535 = !DILocation(line: 734, column: 5, scope: !1516)
!1536 = !DILocation(line: 735, column: 41, scope: !1516, atomGroup: 1, atomRank: 3)
!1537 = !DILocation(line: 735, column: 41, scope: !1516, atomGroup: 1, atomRank: 2)
!1538 = !DILocation(line: 736, column: 40, scope: !1516, atomGroup: 2, atomRank: 2)
!1539 = !DILocation(line: 742, column: 21, scope: !1540)
!1540 = distinct !DILexicalBlock(scope: !1516, file: !29, line: 742, column: 9)
!1541 = !DILocation(line: 742, column: 9, scope: !1540)
!1542 = !DILocation(line: 742, column: 26, scope: !1540, atomGroup: 3, atomRank: 2)
!1543 = !DILocation(line: 742, column: 26, scope: !1540, atomGroup: 3, atomRank: 1)
!1544 = !DILocation(line: 743, column: 34, scope: !1545)
!1545 = distinct !DILexicalBlock(scope: !1540, file: !29, line: 742, column: 43)
!1546 = !DILocation(line: 743, column: 18, scope: !1545, atomGroup: 4, atomRank: 2)
!1547 = !DILocation(line: 743, column: 16, scope: !1545, atomGroup: 4, atomRank: 1)
!1548 = !DILocation(line: 744, column: 19, scope: !1545)
!1549 = !DILocation(line: 744, column: 21, scope: !1545, atomGroup: 5, atomRank: 1)
!1550 = !DILocation(line: 745, column: 39, scope: !1545)
!1551 = !DILocation(line: 745, column: 23, scope: !1545, atomGroup: 6, atomRank: 2)
!1552 = !DILocation(line: 745, column: 19, scope: !1545)
!1553 = !DILocation(line: 745, column: 21, scope: !1545, atomGroup: 6, atomRank: 1)
!1554 = !DILocation(line: 746, column: 5, scope: !1545)
!1555 = !DILocation(line: 747, column: 5, scope: !1516, atomGroup: 7, atomRank: 1)
!1556 = !DILocation(line: 750, column: 13, scope: !1529)
!1557 = !DILocation(line: 750, column: 13, scope: !1529, atomGroup: 8, atomRank: 2)
!1558 = !DILocation(line: 750, column: 13, scope: !1529, atomGroup: 8, atomRank: 1)
!1559 = !DILocation(line: 751, column: 21, scope: !1528, atomGroup: 9, atomRank: 2)
!1560 = !DILocation(line: 0, scope: !1528)
!1561 = !DILocation(line: 752, column: 22, scope: !1528)
!1562 = !DILocation(line: 753, column: 27, scope: !1528)
!1563 = !DILocation(line: 753, column: 21, scope: !1528, atomGroup: 11, atomRank: 2)
!1564 = !DILocation(line: 755, column: 17, scope: !1528, atomGroup: 12, atomRank: 2)
!1565 = !DILocation(line: 756, column: 17, scope: !1528, atomGroup: 13, atomRank: 2)
!1566 = !DILocation(line: 757, column: 22, scope: !1567, atomGroup: 14, atomRank: 2)
!1567 = distinct !DILexicalBlock(scope: !1528, file: !29, line: 757, column: 17)
!1568 = !DILocation(line: 757, column: 22, scope: !1567, atomGroup: 14, atomRank: 1)
!1569 = !DILocation(line: 758, column: 38, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1567, file: !29, line: 757, column: 28)
!1571 = !DILocation(line: 758, column: 22, scope: !1570, atomGroup: 15, atomRank: 2)
!1572 = !DILocation(line: 759, column: 38, scope: !1570)
!1573 = !DILocation(line: 759, column: 22, scope: !1570, atomGroup: 16, atomRank: 2)
!1574 = !DILocation(line: 760, column: 13, scope: !1570)
!1575 = !DILocation(line: 0, scope: !1567)
!1576 = !DILocation(line: 764, column: 27, scope: !1528)
!1577 = !DILocation(line: 764, column: 31, scope: !1528)
!1578 = !DILocation(line: 764, column: 22, scope: !1528, atomGroup: 19, atomRank: 2)
!1579 = !DILocation(line: 764, column: 17, scope: !1528, atomGroup: 19, atomRank: 1)
!1580 = distinct !DIAssignID()
!1581 = !DILocation(line: 765, column: 19, scope: !1528, atomGroup: 20, atomRank: 2)
!1582 = !DILocation(line: 765, column: 15, scope: !1528)
!1583 = !DILocation(line: 765, column: 17, scope: !1528, atomGroup: 20, atomRank: 1)
!1584 = distinct !DIAssignID()
!1585 = !DILocation(line: 766, column: 27, scope: !1528)
!1586 = !DILocation(line: 766, column: 31, scope: !1528)
!1587 = !DILocation(line: 766, column: 22, scope: !1528, atomGroup: 21, atomRank: 2)
!1588 = !DILocation(line: 766, column: 15, scope: !1528)
!1589 = !DILocation(line: 766, column: 17, scope: !1528, atomGroup: 21, atomRank: 1)
!1590 = distinct !DIAssignID()
!1591 = !DILocation(line: 767, column: 9, scope: !1528)
!1592 = !DILocation(line: 768, column: 13, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1529, file: !29, line: 767, column: 16)
!1594 = !DILocation(line: 772, column: 29, scope: !1530)
!1595 = !DILocation(line: 772, column: 13, scope: !1530, atomGroup: 23, atomRank: 2)
!1596 = !DILocation(line: 773, column: 29, scope: !1530)
!1597 = !DILocation(line: 773, column: 13, scope: !1530, atomGroup: 24, atomRank: 2)
!1598 = !DILocation(line: 774, column: 13, scope: !1530, atomGroup: 25, atomRank: 1)
!1599 = distinct !DIAssignID()
!1600 = !DILocation(line: 775, column: 11, scope: !1530)
!1601 = !DILocation(line: 775, column: 13, scope: !1530, atomGroup: 26, atomRank: 1)
!1602 = distinct !DIAssignID()
!1603 = !DILocation(line: 776, column: 11, scope: !1530)
!1604 = !DILocation(line: 776, column: 13, scope: !1530, atomGroup: 27, atomRank: 1)
!1605 = distinct !DIAssignID()
!1606 = !DILocation(line: 777, column: 9, scope: !1530, atomGroup: 28, atomRank: 1)
!1607 = !DILocation(line: 779, column: 30, scope: !1530)
!1608 = !DILocation(line: 779, column: 14, scope: !1530, atomGroup: 29, atomRank: 2)
!1609 = !DILocation(line: 780, column: 30, scope: !1530)
!1610 = !DILocation(line: 780, column: 14, scope: !1530, atomGroup: 30, atomRank: 2)
!1611 = !DILocation(line: 781, column: 29, scope: !1530)
!1612 = !DILocation(line: 781, column: 13, scope: !1530, atomGroup: 31, atomRank: 2)
!1613 = !DILocation(line: 782, column: 29, scope: !1530)
!1614 = !DILocation(line: 782, column: 13, scope: !1530, atomGroup: 32, atomRank: 2)
!1615 = !DILocation(line: 783, column: 18, scope: !1530, atomGroup: 33, atomRank: 2)
!1616 = !DILocation(line: 783, column: 13, scope: !1530, atomGroup: 33, atomRank: 1)
!1617 = distinct !DIAssignID()
!1618 = !DILocation(line: 784, column: 15, scope: !1530, atomGroup: 34, atomRank: 2)
!1619 = !DILocation(line: 784, column: 11, scope: !1530)
!1620 = !DILocation(line: 784, column: 13, scope: !1530, atomGroup: 34, atomRank: 1)
!1621 = distinct !DIAssignID()
!1622 = !DILocation(line: 785, column: 18, scope: !1530, atomGroup: 35, atomRank: 2)
!1623 = !DILocation(line: 785, column: 11, scope: !1530)
!1624 = !DILocation(line: 785, column: 13, scope: !1530, atomGroup: 35, atomRank: 1)
!1625 = distinct !DIAssignID()
!1626 = !DILocation(line: 786, column: 9, scope: !1530, atomGroup: 36, atomRank: 1)
!1627 = !DILocation(line: 788, column: 29, scope: !1530)
!1628 = !DILocation(line: 788, column: 13, scope: !1530, atomGroup: 37, atomRank: 2)
!1629 = !DILocation(line: 789, column: 29, scope: !1530)
!1630 = !DILocation(line: 789, column: 13, scope: !1530, atomGroup: 38, atomRank: 2)
!1631 = !DILocation(line: 790, column: 15, scope: !1530, atomGroup: 39, atomRank: 2)
!1632 = !DILocation(line: 790, column: 13, scope: !1530, atomGroup: 39, atomRank: 1)
!1633 = distinct !DIAssignID()
!1634 = !DILocation(line: 791, column: 11, scope: !1530)
!1635 = !DILocation(line: 791, column: 13, scope: !1530, atomGroup: 40, atomRank: 1)
!1636 = distinct !DIAssignID()
!1637 = !DILocation(line: 792, column: 15, scope: !1530, atomGroup: 41, atomRank: 2)
!1638 = !DILocation(line: 792, column: 11, scope: !1530)
!1639 = !DILocation(line: 792, column: 13, scope: !1530, atomGroup: 41, atomRank: 1)
!1640 = distinct !DIAssignID()
!1641 = !DILocation(line: 793, column: 9, scope: !1530, atomGroup: 42, atomRank: 1)
!1642 = !DILocation(line: 795, column: 30, scope: !1530)
!1643 = !DILocation(line: 795, column: 14, scope: !1530, atomGroup: 43, atomRank: 2)
!1644 = !DILocation(line: 796, column: 30, scope: !1530)
!1645 = !DILocation(line: 796, column: 14, scope: !1530, atomGroup: 44, atomRank: 2)
!1646 = !DILocation(line: 797, column: 29, scope: !1530)
!1647 = !DILocation(line: 797, column: 13, scope: !1530, atomGroup: 45, atomRank: 2)
!1648 = !DILocation(line: 798, column: 29, scope: !1530)
!1649 = !DILocation(line: 798, column: 13, scope: !1530, atomGroup: 46, atomRank: 2)
!1650 = !DILocation(line: 799, column: 15, scope: !1530)
!1651 = !DILocation(line: 799, column: 19, scope: !1530, atomGroup: 47, atomRank: 2)
!1652 = !DILocation(line: 799, column: 13, scope: !1530, atomGroup: 47, atomRank: 1)
!1653 = distinct !DIAssignID()
!1654 = !DILocation(line: 800, column: 11, scope: !1530)
!1655 = !DILocation(line: 800, column: 13, scope: !1530, atomGroup: 48, atomRank: 1)
!1656 = distinct !DIAssignID()
!1657 = !DILocation(line: 801, column: 19, scope: !1530, atomGroup: 49, atomRank: 2)
!1658 = !DILocation(line: 801, column: 11, scope: !1530)
!1659 = !DILocation(line: 801, column: 13, scope: !1530, atomGroup: 49, atomRank: 1)
!1660 = distinct !DIAssignID()
!1661 = !DILocation(line: 802, column: 9, scope: !1530, atomGroup: 50, atomRank: 1)
!1662 = !DILocation(line: 804, column: 25, scope: !1530, atomGroup: 51, atomRank: 2)
!1663 = !DILocation(line: 804, column: 13, scope: !1530, atomGroup: 51, atomRank: 1)
!1664 = distinct !DIAssignID()
!1665 = !DILocation(line: 805, column: 11, scope: !1530)
!1666 = !DILocation(line: 805, column: 13, scope: !1530, atomGroup: 52, atomRank: 1)
!1667 = distinct !DIAssignID()
!1668 = !DILocation(line: 806, column: 25, scope: !1530)
!1669 = !DILocation(line: 806, column: 25, scope: !1530, atomGroup: 53, atomRank: 2)
!1670 = !DILocation(line: 806, column: 11, scope: !1530)
!1671 = !DILocation(line: 806, column: 13, scope: !1530, atomGroup: 53, atomRank: 1)
!1672 = distinct !DIAssignID()
!1673 = !DILocation(line: 807, column: 9, scope: !1530, atomGroup: 54, atomRank: 1)
!1674 = !DILocation(line: 809, column: 25, scope: !1530, atomGroup: 55, atomRank: 2)
!1675 = !DILocation(line: 809, column: 13, scope: !1530, atomGroup: 55, atomRank: 1)
!1676 = distinct !DIAssignID()
!1677 = !DILocation(line: 810, column: 25, scope: !1530)
!1678 = !DILocation(line: 810, column: 25, scope: !1530, atomGroup: 56, atomRank: 2)
!1679 = !DILocation(line: 810, column: 11, scope: !1530)
!1680 = !DILocation(line: 810, column: 13, scope: !1530, atomGroup: 56, atomRank: 1)
!1681 = distinct !DIAssignID()
!1682 = !DILocation(line: 811, column: 25, scope: !1530)
!1683 = !DILocation(line: 811, column: 25, scope: !1530, atomGroup: 57, atomRank: 2)
!1684 = !DILocation(line: 811, column: 11, scope: !1530)
!1685 = !DILocation(line: 811, column: 13, scope: !1530, atomGroup: 57, atomRank: 1)
!1686 = distinct !DIAssignID()
!1687 = !DILocation(line: 812, column: 9, scope: !1530, atomGroup: 58, atomRank: 1)
!1688 = !DILocation(line: 814, column: 5, scope: !1516)
!1689 = !DILocation(line: 815, column: 15, scope: !1516)
!1690 = !DILocation(line: 815, column: 17, scope: !1516, atomGroup: 59, atomRank: 1)
!1691 = !DILocation(line: 816, column: 1, scope: !1516)
!1692 = !DILocation(line: 816, column: 1, scope: !1516, atomGroup: 60, atomRank: 1)
!1693 = !DISubprogram(name: "Mathf_Sin", scope: !29, file: !29, line: 44, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1694 = distinct !DISubprogram(name: "BtlMove_Advance", scope: !29, file: !29, line: 819, type: !1377, scopeLine: 819, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1695, keyInstructions: true)
!1695 = !{!1696, !1697, !1698, !1699, !1700}
!1696 = !DILocalVariable(name: "chr", arg: 1, scope: !1694, file: !29, line: 819, type: !84)
!1697 = !DILocalVariable(name: "speed", arg: 2, scope: !1694, file: !29, line: 819, type: !25)
!1698 = !DILocalVariable(name: "accel", arg: 3, scope: !1694, file: !29, line: 819, type: !25)
!1699 = !DILocalVariable(name: "step", scope: !1694, file: !29, line: 820, type: !11)
!1700 = !DILocalVariable(name: "pose", scope: !1694, file: !29, line: 821, type: !308)
!1701 = distinct !DIAssignID()
!1702 = !DILocation(line: 0, scope: !1694)
!1703 = !DILocation(line: 820, column: 5, scope: !1694)
!1704 = !DILocation(line: 821, column: 41, scope: !1694, atomGroup: 1, atomRank: 3)
!1705 = !DILocation(line: 821, column: 41, scope: !1694, atomGroup: 1, atomRank: 2)
!1706 = !DILocation(line: 823, column: 43, scope: !1694)
!1707 = !DILocation(line: 823, column: 19, scope: !1694, atomGroup: 2, atomRank: 2)
!1708 = !DILocation(line: 823, column: 17, scope: !1694, atomGroup: 2, atomRank: 1)
!1709 = !DILocation(line: 824, column: 30, scope: !1694)
!1710 = !DILocation(line: 824, column: 23, scope: !1694)
!1711 = !DILocation(line: 824, column: 5, scope: !1694)
!1712 = !DILocation(line: 825, column: 5, scope: !1694)
!1713 = !DILocation(line: 826, column: 15, scope: !1694)
!1714 = !DILocation(line: 826, column: 17, scope: !1694, atomGroup: 3, atomRank: 1)
!1715 = !DILocation(line: 827, column: 1, scope: !1694)
!1716 = !DILocation(line: 827, column: 1, scope: !1694, atomGroup: 4, atomRank: 1)
!1717 = !DISubprogram(name: "Vec4_Scale", scope: !29, file: !29, line: 37, type: !1718, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1718 = !DISubroutineType(types: !1719)
!1719 = !{null, !320, !320, !25}
!1720 = !DISubprogram(name: "Vec4_Add", scope: !29, file: !29, line: 35, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1721 = distinct !DISubprogram(name: "BtlMove_Step", scope: !29, file: !29, line: 831, type: !1722, scopeLine: 831, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1724, keyInstructions: true)
!1722 = !DISubroutineType(types: !1723)
!1723 = !{null, !84, !22, !22, !22, !25, !25}
!1724 = !{!1725, !1726, !1727, !1728, !1729, !1730}
!1725 = !DILocalVariable(name: "chr", arg: 1, scope: !1721, file: !29, line: 831, type: !84)
!1726 = !DILocalVariable(name: "yawMode", arg: 2, scope: !1721, file: !29, line: 831, type: !22)
!1727 = !DILocalVariable(name: "pitchMode", arg: 3, scope: !1721, file: !29, line: 831, type: !22)
!1728 = !DILocalVariable(name: "dirMode", arg: 4, scope: !1721, file: !29, line: 831, type: !22)
!1729 = !DILocalVariable(name: "speed", arg: 5, scope: !1721, file: !29, line: 831, type: !25)
!1730 = !DILocalVariable(name: "accel", arg: 6, scope: !1721, file: !29, line: 831, type: !25)
!1731 = distinct !DIAssignID()
!1732 = !DILocation(line: 0, scope: !1721)
!1733 = !DILocation(line: 832, column: 5, scope: !1721)
!1734 = !DILocation(line: 833, column: 5, scope: !1721)
!1735 = !DILocation(line: 834, column: 5, scope: !1721)
!1736 = !DILocation(line: 835, column: 5, scope: !1721)
!1737 = !DILocation(line: 0, scope: !1694, inlinedAt: !1738)
!1738 = distinct !DILocation(line: 836, column: 5, scope: !1721)
!1739 = !DILocation(line: 820, column: 5, scope: !1694, inlinedAt: !1738)
!1740 = !DILocation(line: 821, column: 41, scope: !1694, inlinedAt: !1738, atomGroup: 1, atomRank: 3)
!1741 = !DILocation(line: 821, column: 41, scope: !1694, inlinedAt: !1738, atomGroup: 1, atomRank: 2)
!1742 = !DILocation(line: 823, column: 43, scope: !1694, inlinedAt: !1738)
!1743 = !DILocation(line: 823, column: 19, scope: !1694, inlinedAt: !1738, atomGroup: 2, atomRank: 2)
!1744 = !DILocation(line: 823, column: 17, scope: !1694, inlinedAt: !1738, atomGroup: 2, atomRank: 1)
!1745 = !DILocation(line: 824, column: 30, scope: !1694, inlinedAt: !1738)
!1746 = !DILocation(line: 824, column: 23, scope: !1694, inlinedAt: !1738)
!1747 = !DILocation(line: 824, column: 5, scope: !1694, inlinedAt: !1738)
!1748 = !DILocation(line: 825, column: 5, scope: !1694, inlinedAt: !1738)
!1749 = !DILocation(line: 826, column: 15, scope: !1694, inlinedAt: !1738)
!1750 = !DILocation(line: 826, column: 17, scope: !1694, inlinedAt: !1738, atomGroup: 3, atomRank: 1)
!1751 = !DILocation(line: 827, column: 1, scope: !1694, inlinedAt: !1738)
!1752 = !DILocation(line: 837, column: 1, scope: !1721, atomGroup: 1, atomRank: 1)
!1753 = distinct !DISubprogram(name: "BtlMove_WarpAheadOfOpponent", scope: !29, file: !29, line: 840, type: !261, scopeLine: 840, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1754, keyInstructions: true)
!1754 = !{!1755, !1756, !1757, !1758, !1759, !1760, !1761, !1762, !1763, !1766, !1767, !1768}
!1755 = !DILocalVariable(name: "chr", arg: 1, scope: !1753, file: !29, line: 840, type: !84)
!1756 = !DILocalVariable(name: "lead", arg: 2, scope: !1753, file: !29, line: 840, type: !25)
!1757 = !DILocalVariable(name: "opp", scope: !1753, file: !29, line: 841, type: !11)
!1758 = !DILocalVariable(name: "oppVel", scope: !1753, file: !29, line: 842, type: !11)
!1759 = !DILocalVariable(name: "old", scope: !1753, file: !29, line: 843, type: !11)
!1760 = !DILocalVariable(name: "ofs", scope: !1753, file: !29, line: 844, type: !11)
!1761 = !DILocalVariable(name: "rot", scope: !1753, file: !29, line: 845, type: !11)
!1762 = !DILocalVariable(name: "pose", scope: !1753, file: !29, line: 846, type: !308)
!1763 = !DILocalVariable(name: "min", scope: !1764, file: !29, line: 849, type: !25)
!1764 = distinct !DILexicalBlock(scope: !1765, file: !29, line: 848, column: 35)
!1765 = distinct !DILexicalBlock(scope: !1753, file: !29, line: 848, column: 9)
!1766 = !DILocalVariable(name: "rad", scope: !1764, file: !29, line: 850, type: !25)
!1767 = !DILocalVariable(name: "len", scope: !1764, file: !29, line: 851, type: !25)
!1768 = !DILocalVariable(name: "lim", scope: !1764, file: !29, line: 852, type: !25)
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 0, scope: !1753)
!1771 = distinct !DIAssignID()
!1772 = distinct !DIAssignID()
!1773 = distinct !DIAssignID()
!1774 = distinct !DIAssignID()
!1775 = !DILocation(line: 841, column: 5, scope: !1753)
!1776 = !DILocation(line: 842, column: 5, scope: !1753)
!1777 = !DILocation(line: 843, column: 5, scope: !1753)
!1778 = !DILocation(line: 844, column: 5, scope: !1753)
!1779 = !DILocation(line: 845, column: 5, scope: !1753)
!1780 = !DILocation(line: 846, column: 41, scope: !1753, atomGroup: 1, atomRank: 3)
!1781 = !DILocation(line: 848, column: 9, scope: !1765)
!1782 = !DILocation(line: 848, column: 9, scope: !1765, atomGroup: 2, atomRank: 2)
!1783 = !DILocation(line: 848, column: 9, scope: !1765, atomGroup: 2, atomRank: 1)
!1784 = !DILocation(line: 854, column: 9, scope: !1764)
!1785 = !DILocation(line: 0, scope: !1764)
!1786 = !DILocation(line: 856, column: 9, scope: !1764)
!1787 = !DILocation(line: 857, column: 18, scope: !1764)
!1788 = !DILocation(line: 857, column: 13, scope: !1764)
!1789 = !DILocation(line: 857, column: 15, scope: !1764)
!1790 = !DILocation(line: 857, column: 15, scope: !1764, atomGroup: 4, atomRank: 2)
!1791 = !DILocation(line: 857, column: 15, scope: !1764, atomGroup: 4, atomRank: 1)
!1792 = distinct !DIAssignID()
!1793 = !DILocation(line: 858, column: 9, scope: !1764)
!1794 = !DILocation(line: 859, column: 13, scope: !1795)
!1795 = distinct !DILexicalBlock(scope: !1764, file: !29, line: 859, column: 13)
!1796 = !DILocation(line: 859, column: 34, scope: !1795, atomGroup: 5, atomRank: 2)
!1797 = !DILocation(line: 859, column: 34, scope: !1795, atomGroup: 5, atomRank: 1)
!1798 = !DILocation(line: 860, column: 13, scope: !1799)
!1799 = distinct !DILexicalBlock(scope: !1795, file: !29, line: 859, column: 41)
!1800 = !DILocation(line: 861, column: 39, scope: !1799)
!1801 = !DILocation(line: 861, column: 25, scope: !1799)
!1802 = !DILocation(line: 861, column: 42, scope: !1799, atomGroup: 6, atomRank: 2)
!1803 = !DILocation(line: 861, column: 22, scope: !1799, atomGroup: 6, atomRank: 1)
!1804 = distinct !DIAssignID()
!1805 = !DILocation(line: 862, column: 20, scope: !1799)
!1806 = !DILocation(line: 862, column: 22, scope: !1799, atomGroup: 7, atomRank: 1)
!1807 = distinct !DIAssignID()
!1808 = !DILocation(line: 863, column: 39, scope: !1799)
!1809 = !DILocation(line: 863, column: 25, scope: !1799)
!1810 = !DILocation(line: 863, column: 42, scope: !1799, atomGroup: 8, atomRank: 2)
!1811 = !DILocation(line: 863, column: 20, scope: !1799)
!1812 = !DILocation(line: 863, column: 22, scope: !1799, atomGroup: 8, atomRank: 1)
!1813 = distinct !DIAssignID()
!1814 = !DILocation(line: 864, column: 20, scope: !1799)
!1815 = !DILocation(line: 864, column: 22, scope: !1799, atomGroup: 9, atomRank: 1)
!1816 = distinct !DIAssignID()
!1817 = !DILocation(line: 865, column: 9, scope: !1799)
!1818 = !DILocation(line: 866, column: 9, scope: !1764)
!1819 = !DILocation(line: 867, column: 9, scope: !1764)
!1820 = !DILocation(line: 868, column: 9, scope: !1764)
!1821 = !DILocation(line: 869, column: 41, scope: !1764)
!1822 = !DILocation(line: 869, column: 15, scope: !1764)
!1823 = !DILocation(line: 869, column: 50, scope: !1764)
!1824 = !DILocation(line: 870, column: 15, scope: !1764, atomGroup: 11, atomRank: 2)
!1825 = !DILocation(line: 871, column: 27, scope: !1826, atomGroup: 12, atomRank: 2)
!1826 = distinct !DILexicalBlock(scope: !1764, file: !29, line: 871, column: 13)
!1827 = !DILocation(line: 871, column: 27, scope: !1826, atomGroup: 12, atomRank: 1)
!1828 = !DILocation(line: 869, column: 48, scope: !1764, atomGroup: 10, atomRank: 2)
!1829 = !DILocation(line: 872, column: 23, scope: !1830, atomGroup: 13, atomRank: 2)
!1830 = distinct !DILexicalBlock(scope: !1826, file: !29, line: 871, column: 34)
!1831 = !DILocation(line: 873, column: 19, scope: !1830)
!1832 = !DILocation(line: 873, column: 19, scope: !1830, atomGroup: 14, atomRank: 2)
!1833 = !DILocation(line: 873, column: 19, scope: !1830, atomGroup: 14, atomRank: 1)
!1834 = distinct !DIAssignID()
!1835 = !DILocation(line: 874, column: 17, scope: !1830)
!1836 = !DILocation(line: 874, column: 19, scope: !1830)
!1837 = !DILocation(line: 874, column: 19, scope: !1830, atomGroup: 15, atomRank: 2)
!1838 = !DILocation(line: 874, column: 19, scope: !1830, atomGroup: 15, atomRank: 1)
!1839 = distinct !DIAssignID()
!1840 = !DILocation(line: 875, column: 9, scope: !1830)
!1841 = !DILocation(line: 876, column: 9, scope: !1764)
!1842 = !DILocation(line: 877, column: 15, scope: !1764)
!1843 = !DILocation(line: 877, column: 36, scope: !1764)
!1844 = !DILocation(line: 877, column: 44, scope: !1764)
!1845 = !DILocation(line: 877, column: 44, scope: !1764, atomGroup: 16, atomRank: 2)
!1846 = !DILocation(line: 878, column: 15, scope: !1764)
!1847 = !DILocation(line: 878, column: 41, scope: !1764, atomGroup: 17, atomRank: 2)
!1848 = !DILocation(line: 879, column: 15, scope: !1764, atomGroup: 18, atomRank: 2)
!1849 = !DILocation(line: 880, column: 17, scope: !1850, atomGroup: 19, atomRank: 2)
!1850 = distinct !DILexicalBlock(scope: !1764, file: !29, line: 880, column: 13)
!1851 = !DILocation(line: 880, column: 17, scope: !1850, atomGroup: 19, atomRank: 1)
!1852 = !DILocation(line: 881, column: 52, scope: !1853)
!1853 = distinct !DILexicalBlock(scope: !1850, file: !29, line: 880, column: 24)
!1854 = !DILocation(line: 881, column: 13, scope: !1853)
!1855 = !DILocation(line: 882, column: 9, scope: !1853)
!1856 = !DILocation(line: 884, column: 1, scope: !1753)
!1857 = !DILocation(line: 884, column: 1, scope: !1753, atomGroup: 20, atomRank: 1)
!1858 = !DISubprogram(name: "BtlOpp_GetTargetPos", scope: !29, file: !29, line: 83, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1859 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !29, file: !29, line: 50, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1860 = !DISubprogram(name: "BtlStage_GetInnerRadius", scope: !29, file: !29, line: 88, type: !1861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1861 = !DISubroutineType(types: !1862)
!1862 = !{!25}
!1863 = distinct !DISubprogram(name: "BtlMove_WarpBehindOpponent", scope: !29, file: !29, line: 887, type: !261, scopeLine: 887, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1864, keyInstructions: true)
!1864 = !{!1865, !1866, !1867, !1868, !1869, !1870, !1871, !1874, !1876, !1877}
!1865 = !DILocalVariable(name: "chr", arg: 1, scope: !1863, file: !29, line: 887, type: !84)
!1866 = !DILocalVariable(name: "gap", arg: 2, scope: !1863, file: !29, line: 887, type: !25)
!1867 = !DILocalVariable(name: "opp", scope: !1863, file: !29, line: 888, type: !11)
!1868 = !DILocalVariable(name: "rot", scope: !1863, file: !29, line: 889, type: !11)
!1869 = !DILocalVariable(name: "vel", scope: !1863, file: !29, line: 890, type: !11)
!1870 = !DILocalVariable(name: "ofs", scope: !1863, file: !29, line: 891, type: !11)
!1871 = !DILocalVariable(name: "d", scope: !1872, file: !29, line: 894, type: !25)
!1872 = distinct !DILexicalBlock(scope: !1873, file: !29, line: 893, column: 35)
!1873 = distinct !DILexicalBlock(scope: !1863, file: !29, line: 893, column: 9)
!1874 = !DILocalVariable(name: "__r2l34", scope: !1875, file: !29, line: 906, type: !320)
!1875 = distinct !DILexicalBlock(scope: !1872, file: !29, line: 906, column: 10)
!1876 = !DILocalVariable(name: "__r2l35", scope: !1875, file: !29, line: 906, type: !320)
!1877 = !DILocalVariable(name: "__r2l36", scope: !1875, file: !29, line: 906, type: !320)
!1878 = distinct !DIAssignID()
!1879 = !DILocation(line: 0, scope: !1863)
!1880 = distinct !DIAssignID()
!1881 = distinct !DIAssignID()
!1882 = distinct !DIAssignID()
!1883 = !DILocation(line: 888, column: 5, scope: !1863)
!1884 = !DILocation(line: 889, column: 5, scope: !1863)
!1885 = !DILocation(line: 890, column: 5, scope: !1863)
!1886 = !DILocation(line: 891, column: 5, scope: !1863)
!1887 = !DILocation(line: 893, column: 9, scope: !1873)
!1888 = !DILocation(line: 893, column: 9, scope: !1873, atomGroup: 1, atomRank: 2)
!1889 = !DILocation(line: 893, column: 9, scope: !1873, atomGroup: 1, atomRank: 1)
!1890 = !DILocation(line: 896, column: 9, scope: !1872)
!1891 = !DILocation(line: 897, column: 9, scope: !1872)
!1892 = !DILocation(line: 898, column: 9, scope: !1872)
!1893 = !DILocation(line: 899, column: 9, scope: !1872)
!1894 = !DILocation(line: 900, column: 39, scope: !1872)
!1895 = !DILocation(line: 900, column: 13, scope: !1872)
!1896 = !DILocation(line: 900, column: 48, scope: !1872)
!1897 = !DILocation(line: 900, column: 46, scope: !1872, atomGroup: 2, atomRank: 2)
!1898 = !DILocation(line: 0, scope: !1872)
!1899 = !DILocation(line: 901, column: 11, scope: !1872, atomGroup: 3, atomRank: 2)
!1900 = !DILocation(line: 902, column: 32, scope: !1872)
!1901 = !DILocation(line: 902, column: 18, scope: !1872)
!1902 = !DILocation(line: 902, column: 17, scope: !1872)
!1903 = !DILocation(line: 902, column: 35, scope: !1872, atomGroup: 4, atomRank: 2)
!1904 = !DILocation(line: 902, column: 15, scope: !1872, atomGroup: 4, atomRank: 1)
!1905 = distinct !DIAssignID()
!1906 = !DILocation(line: 903, column: 13, scope: !1872)
!1907 = !DILocation(line: 903, column: 15, scope: !1872, atomGroup: 5, atomRank: 1)
!1908 = distinct !DIAssignID()
!1909 = !DILocation(line: 904, column: 32, scope: !1872)
!1910 = !DILocation(line: 904, column: 18, scope: !1872)
!1911 = !DILocation(line: 904, column: 17, scope: !1872)
!1912 = !DILocation(line: 904, column: 35, scope: !1872, atomGroup: 6, atomRank: 2)
!1913 = !DILocation(line: 904, column: 13, scope: !1872)
!1914 = !DILocation(line: 904, column: 15, scope: !1872, atomGroup: 6, atomRank: 1)
!1915 = distinct !DIAssignID()
!1916 = !DILocation(line: 905, column: 13, scope: !1872)
!1917 = !DILocation(line: 905, column: 15, scope: !1872, atomGroup: 7, atomRank: 1)
!1918 = distinct !DIAssignID()
!1919 = !DILocation(line: 0, scope: !1875)
!1920 = !DILocation(line: 906, column: 96, scope: !1875)
!1921 = !DILocation(line: 906, column: 123, scope: !1875)
!1922 = !DILocation(line: 907, column: 5, scope: !1872)
!1923 = !DILocation(line: 908, column: 1, scope: !1863)
!1924 = !DILocation(line: 908, column: 1, scope: !1863, atomGroup: 11, atomRank: 1)
!1925 = distinct !DISubprogram(name: "BtlMove_WarpInFrontOfOpponent", scope: !29, file: !29, line: 911, type: !261, scopeLine: 911, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1926, keyInstructions: true)
!1926 = !{!1927, !1928, !1929, !1930, !1931, !1932, !1933, !1936, !1938, !1939}
!1927 = !DILocalVariable(name: "chr", arg: 1, scope: !1925, file: !29, line: 911, type: !84)
!1928 = !DILocalVariable(name: "gap", arg: 2, scope: !1925, file: !29, line: 911, type: !25)
!1929 = !DILocalVariable(name: "opp", scope: !1925, file: !29, line: 912, type: !11)
!1930 = !DILocalVariable(name: "rot", scope: !1925, file: !29, line: 913, type: !11)
!1931 = !DILocalVariable(name: "vel", scope: !1925, file: !29, line: 914, type: !11)
!1932 = !DILocalVariable(name: "ofs", scope: !1925, file: !29, line: 915, type: !11)
!1933 = !DILocalVariable(name: "d", scope: !1934, file: !29, line: 918, type: !25)
!1934 = distinct !DILexicalBlock(scope: !1935, file: !29, line: 917, column: 35)
!1935 = distinct !DILexicalBlock(scope: !1925, file: !29, line: 917, column: 9)
!1936 = !DILocalVariable(name: "__r2l37", scope: !1937, file: !29, line: 930, type: !320)
!1937 = distinct !DILexicalBlock(scope: !1934, file: !29, line: 930, column: 10)
!1938 = !DILocalVariable(name: "__r2l38", scope: !1937, file: !29, line: 930, type: !320)
!1939 = !DILocalVariable(name: "__r2l39", scope: !1937, file: !29, line: 930, type: !320)
!1940 = distinct !DIAssignID()
!1941 = !DILocation(line: 0, scope: !1925)
!1942 = distinct !DIAssignID()
!1943 = distinct !DIAssignID()
!1944 = distinct !DIAssignID()
!1945 = !DILocation(line: 912, column: 5, scope: !1925)
!1946 = !DILocation(line: 913, column: 5, scope: !1925)
!1947 = !DILocation(line: 914, column: 5, scope: !1925)
!1948 = !DILocation(line: 915, column: 5, scope: !1925)
!1949 = !DILocation(line: 917, column: 9, scope: !1935)
!1950 = !DILocation(line: 917, column: 9, scope: !1935, atomGroup: 1, atomRank: 2)
!1951 = !DILocation(line: 917, column: 9, scope: !1935, atomGroup: 1, atomRank: 1)
!1952 = !DILocation(line: 920, column: 9, scope: !1934)
!1953 = !DILocation(line: 921, column: 9, scope: !1934)
!1954 = !DILocation(line: 922, column: 9, scope: !1934)
!1955 = !DILocation(line: 923, column: 9, scope: !1934)
!1956 = !DILocation(line: 924, column: 39, scope: !1934)
!1957 = !DILocation(line: 924, column: 13, scope: !1934)
!1958 = !DILocation(line: 924, column: 48, scope: !1934)
!1959 = !DILocation(line: 924, column: 46, scope: !1934, atomGroup: 2, atomRank: 2)
!1960 = !DILocation(line: 0, scope: !1934)
!1961 = !DILocation(line: 925, column: 11, scope: !1934, atomGroup: 3, atomRank: 2)
!1962 = !DILocation(line: 926, column: 31, scope: !1934)
!1963 = !DILocation(line: 926, column: 17, scope: !1934)
!1964 = !DILocation(line: 926, column: 34, scope: !1934, atomGroup: 4, atomRank: 2)
!1965 = !DILocation(line: 926, column: 15, scope: !1934, atomGroup: 4, atomRank: 1)
!1966 = distinct !DIAssignID()
!1967 = !DILocation(line: 927, column: 13, scope: !1934)
!1968 = !DILocation(line: 927, column: 15, scope: !1934, atomGroup: 5, atomRank: 1)
!1969 = distinct !DIAssignID()
!1970 = !DILocation(line: 928, column: 31, scope: !1934)
!1971 = !DILocation(line: 928, column: 17, scope: !1934)
!1972 = !DILocation(line: 928, column: 34, scope: !1934, atomGroup: 6, atomRank: 2)
!1973 = !DILocation(line: 928, column: 13, scope: !1934)
!1974 = !DILocation(line: 928, column: 15, scope: !1934, atomGroup: 6, atomRank: 1)
!1975 = distinct !DIAssignID()
!1976 = !DILocation(line: 929, column: 13, scope: !1934)
!1977 = !DILocation(line: 929, column: 15, scope: !1934, atomGroup: 7, atomRank: 1)
!1978 = distinct !DIAssignID()
!1979 = !DILocation(line: 0, scope: !1937)
!1980 = !DILocation(line: 930, column: 96, scope: !1937)
!1981 = !DILocation(line: 930, column: 123, scope: !1937)
!1982 = !DILocation(line: 931, column: 5, scope: !1934)
!1983 = !DILocation(line: 932, column: 1, scope: !1925)
!1984 = !DILocation(line: 932, column: 1, scope: !1925, atomGroup: 11, atomRank: 1)
!1985 = distinct !DISubprogram(name: "BtlMove_SnapToOpponent", scope: !29, file: !29, line: 936, type: !82, scopeLine: 936, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1986, keyInstructions: true)
!1986 = !{!1987, !1988, !1989, !1990, !1991}
!1987 = !DILocalVariable(name: "chr", arg: 1, scope: !1985, file: !29, line: 936, type: !84)
!1988 = !DILocalVariable(name: "own", scope: !1985, file: !29, line: 937, type: !11)
!1989 = !DILocalVariable(name: "opp", scope: !1985, file: !29, line: 938, type: !11)
!1990 = !DILocalVariable(name: "d", scope: !1985, file: !29, line: 939, type: !11)
!1991 = !DILocalVariable(name: "pose", scope: !1985, file: !29, line: 940, type: !308)
!1992 = distinct !DIAssignID()
!1993 = !DILocation(line: 0, scope: !1985)
!1994 = distinct !DIAssignID()
!1995 = distinct !DIAssignID()
!1996 = !DILocation(line: 937, column: 5, scope: !1985)
!1997 = !DILocation(line: 938, column: 5, scope: !1985)
!1998 = !DILocation(line: 939, column: 5, scope: !1985)
!1999 = !DILocation(line: 940, column: 41, scope: !1985, atomGroup: 1, atomRank: 3)
!2000 = !DILocation(line: 940, column: 41, scope: !1985, atomGroup: 1, atomRank: 2)
!2001 = !DILocation(line: 942, column: 32, scope: !1985)
!2002 = !DILocation(line: 942, column: 5, scope: !1985)
!2003 = !DILocation(line: 943, column: 5, scope: !1985)
!2004 = !DILocation(line: 944, column: 5, scope: !1985)
!2005 = !DILocation(line: 945, column: 5, scope: !1985)
!2006 = !DILocation(line: 946, column: 11, scope: !1985)
!2007 = !DILocation(line: 946, column: 17, scope: !1985, atomGroup: 2, atomRank: 1)
!2008 = !DILocation(line: 947, column: 11, scope: !1985)
!2009 = !DILocation(line: 947, column: 21, scope: !1985, atomGroup: 3, atomRank: 1)
!2010 = !DILocation(line: 948, column: 25, scope: !1985)
!2011 = !DILocation(line: 948, column: 18, scope: !1985)
!2012 = !DILocation(line: 948, column: 5, scope: !1985)
!2013 = !DILocation(line: 949, column: 5, scope: !1985)
!2014 = !DILocation(line: 950, column: 5, scope: !1985)
!2015 = !DILocation(line: 951, column: 5, scope: !1985)
!2016 = !DILocation(line: 952, column: 1, scope: !1985)
!2017 = !DILocation(line: 952, column: 1, scope: !1985, atomGroup: 4, atomRank: 1)
!2018 = !DISubprogram(name: "BtlCharApi_GetBodyPos", scope: !29, file: !29, line: 86, type: !2019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2019 = !DISubroutineType(types: !2020)
!2020 = !{null, !22, !320}
!2021 = !DISubprogram(name: "BtlOpp_GetObjVecFA0", scope: !29, file: !29, line: 85, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2022 = !DISubprogram(name: "Vec4_SetZero", scope: !29, file: !29, line: 41, type: !2023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2023 = !DISubroutineType(types: !2024)
!2024 = !{null, !320}
!2025 = !DISubprogram(name: "BtlChar_SetUnk1310", scope: !29, file: !29, line: 87, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2026 = !DISubprogram(name: "BtlChar_SetFlag", scope: !29, file: !29, line: 57, type: !250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2027 = distinct !DISubprogram(name: "BtlMove_CircleOpponent", scope: !29, file: !29, line: 956, type: !2028, scopeLine: 956, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2030, keyInstructions: true)
!2028 = !DISubroutineType(types: !2029)
!2029 = !{!22, !84, !22, !22, !25, !25}
!2030 = !{!2031, !2032, !2033, !2034, !2035, !2036, !2037, !2038, !2039, !2040, !2041, !2042, !2043, !2044, !2045, !2046, !2047, !2048, !2049, !2054, !2057, !2058, !2059, !2060, !2062}
!2031 = !DILocalVariable(name: "chr", arg: 1, scope: !2027, file: !29, line: 956, type: !84)
!2032 = !DILocalVariable(name: "side", arg: 2, scope: !2027, file: !29, line: 956, type: !22)
!2033 = !DILocalVariable(name: "lead", arg: 3, scope: !2027, file: !29, line: 956, type: !22)
!2034 = !DILocalVariable(name: "baseYaw", arg: 4, scope: !2027, file: !29, line: 956, type: !25)
!2035 = !DILocalVariable(name: "speed", arg: 5, scope: !2027, file: !29, line: 956, type: !25)
!2036 = !DILocalVariable(name: "tgt", scope: !2027, file: !29, line: 957, type: !11)
!2037 = !DILocalVariable(name: "opp", scope: !2027, file: !29, line: 958, type: !11)
!2038 = !DILocalVariable(name: "d", scope: !2027, file: !29, line: 959, type: !11)
!2039 = !DILocalVariable(name: "oppVel", scope: !2027, file: !29, line: 960, type: !11)
!2040 = !DILocalVariable(name: "hit", scope: !2027, file: !29, line: 961, type: !11)
!2041 = !DILocalVariable(name: "step", scope: !2027, file: !29, line: 962, type: !11)
!2042 = !DILocalVariable(name: "ret", scope: !2027, file: !29, line: 963, type: !22)
!2043 = !DILocalVariable(name: "pose", scope: !2027, file: !29, line: 964, type: !308)
!2044 = !DILocalVariable(name: "radius", scope: !2027, file: !29, line: 965, type: !25)
!2045 = !DILocalVariable(name: "diff", scope: !2027, file: !29, line: 966, type: !25)
!2046 = !DILocalVariable(name: "scale", scope: !2027, file: !29, line: 967, type: !25)
!2047 = !DILocalVariable(name: "t", scope: !2027, file: !29, line: 968, type: !25)
!2048 = !DILocalVariable(name: "a", scope: !2027, file: !29, line: 969, type: !25)
!2049 = !DILocalVariable(name: "k", scope: !2050, file: !29, line: 991, type: !25)
!2050 = distinct !DILexicalBlock(scope: !2051, file: !29, line: 990, column: 56)
!2051 = distinct !DILexicalBlock(scope: !2052, file: !29, line: 990, column: 13)
!2052 = distinct !DILexicalBlock(scope: !2053, file: !29, line: 988, column: 15)
!2053 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 988, column: 9)
!2054 = !DILocalVariable(name: "__r2l40", scope: !2055, file: !29, line: 1007, type: !25)
!2055 = distinct !DILexicalBlock(scope: !2056, file: !29, line: 1007, column: 10)
!2056 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 1007, column: 9)
!2057 = !DILocalVariable(name: "__r2l41", scope: !2055, file: !29, line: 1007, type: !320)
!2058 = !DILocalVariable(name: "__r2l42", scope: !2055, file: !29, line: 1007, type: !320)
!2059 = !DILocalVariable(name: "__r2l43", scope: !2055, file: !29, line: 1007, type: !320)
!2060 = !DILocalVariable(name: "__r2l44", scope: !2061, file: !29, line: 1015, type: !16)
!2061 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 1015, column: 10)
!2062 = !DILocalVariable(name: "__r2l45", scope: !2061, file: !29, line: 1015, type: !25)
!2063 = distinct !DIAssignID()
!2064 = !DILocation(line: 0, scope: !2027)
!2065 = distinct !DIAssignID()
!2066 = distinct !DIAssignID()
!2067 = distinct !DIAssignID()
!2068 = distinct !DIAssignID()
!2069 = distinct !DIAssignID()
!2070 = !DILocation(line: 957, column: 5, scope: !2027)
!2071 = !DILocation(line: 958, column: 5, scope: !2027)
!2072 = !DILocation(line: 959, column: 5, scope: !2027)
!2073 = !DILocation(line: 960, column: 5, scope: !2027)
!2074 = !DILocation(line: 961, column: 5, scope: !2027)
!2075 = !DILocation(line: 962, column: 5, scope: !2027)
!2076 = !DILocation(line: 964, column: 41, scope: !2027, atomGroup: 2, atomRank: 3)
!2077 = !DILocation(line: 964, column: 41, scope: !2027, atomGroup: 2, atomRank: 2)
!2078 = !DILocation(line: 971, column: 5, scope: !2027)
!2079 = !DILocation(line: 972, column: 14, scope: !2027)
!2080 = !DILocation(line: 972, column: 9, scope: !2027)
!2081 = !DILocation(line: 972, column: 11, scope: !2027)
!2082 = !DILocation(line: 972, column: 11, scope: !2027, atomGroup: 3, atomRank: 2)
!2083 = !DILocation(line: 972, column: 11, scope: !2027, atomGroup: 3, atomRank: 1)
!2084 = distinct !DIAssignID()
!2085 = !DILocation(line: 975, column: 5, scope: !2027)
!2086 = !DILocation(line: 976, column: 43, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 976, column: 9)
!2088 = !DILocation(line: 976, column: 25, scope: !2087)
!2089 = !DILocation(line: 976, column: 23, scope: !2087, atomGroup: 6, atomRank: 2)
!2090 = !DILocation(line: 0, scope: !2087)
!2091 = !DILocation(line: 976, column: 46, scope: !2087, atomGroup: 6, atomRank: 1)
!2092 = !DILocation(line: 977, column: 44, scope: !2093)
!2093 = distinct !DILexicalBlock(scope: !2087, file: !29, line: 976, column: 87)
!2094 = !DILocation(line: 977, column: 42, scope: !2093)
!2095 = !DILocation(line: 977, column: 16, scope: !2093, atomGroup: 8, atomRank: 2)
!2096 = !DILocation(line: 979, column: 12, scope: !2027, atomGroup: 9, atomRank: 2)
!2097 = !DILocation(line: 981, column: 14, scope: !2098, atomGroup: 11, atomRank: 2)
!2098 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 981, column: 9)
!2099 = !DILocation(line: 981, column: 14, scope: !2098, atomGroup: 11, atomRank: 1)
!2100 = !DILocation(line: 983, column: 27, scope: !2101, atomGroup: 13, atomRank: 2)
!2101 = distinct !DILexicalBlock(scope: !2102, file: !29, line: 983, column: 13)
!2102 = distinct !DILexicalBlock(scope: !2098, file: !29, line: 981, column: 31)
!2103 = !DILocation(line: 983, column: 27, scope: !2101, atomGroup: 13, atomRank: 1)
!2104 = !DILocation(line: 984, column: 36, scope: !2105)
!2105 = distinct !DILexicalBlock(scope: !2101, file: !29, line: 983, column: 35)
!2106 = !DILocation(line: 984, column: 21, scope: !2105, atomGroup: 14, atomRank: 2)
!2107 = !DILocation(line: 985, column: 9, scope: !2105)
!2108 = !DILocation(line: 987, column: 16, scope: !2027)
!2109 = !DILocation(line: 987, column: 23, scope: !2027, atomGroup: 15, atomRank: 2)
!2110 = !DILocation(line: 988, column: 9, scope: !2053, atomGroup: 16, atomRank: 2)
!2111 = !DILocation(line: 988, column: 9, scope: !2053, atomGroup: 16, atomRank: 1)
!2112 = !DILocation(line: 989, column: 9, scope: !2052)
!2113 = !DILocation(line: 990, column: 29, scope: !2051)
!2114 = !DILocation(line: 990, column: 27, scope: !2051, atomGroup: 17, atomRank: 2)
!2115 = !DILocation(line: 990, column: 27, scope: !2051, atomGroup: 17, atomRank: 1)
!2116 = !DILocation(line: 991, column: 85, scope: !2050)
!2117 = !DILocation(line: 991, column: 95, scope: !2050)
!2118 = !DILocation(line: 991, column: 66, scope: !2050)
!2119 = !DILocation(line: 991, column: 64, scope: !2050)
!2120 = !DILocation(line: 991, column: 38, scope: !2050)
!2121 = !DILocation(line: 991, column: 22, scope: !2050)
!2122 = !DILocation(line: 991, column: 100, scope: !2050)
!2123 = !DILocation(line: 991, column: 117, scope: !2050, atomGroup: 18, atomRank: 2)
!2124 = !DILocation(line: 0, scope: !2050)
!2125 = !DILocation(line: 993, column: 24, scope: !2126, atomGroup: 19, atomRank: 2)
!2126 = distinct !DILexicalBlock(scope: !2050, file: !29, line: 993, column: 17)
!2127 = !DILocation(line: 993, column: 24, scope: !2126, atomGroup: 19, atomRank: 1)
!2128 = !DILocation(line: 994, column: 48, scope: !2129)
!2129 = distinct !DILexicalBlock(scope: !2126, file: !29, line: 993, column: 29)
!2130 = !DILocation(line: 994, column: 17, scope: !2129)
!2131 = !DILocation(line: 995, column: 17, scope: !2129)
!2132 = !DILocation(line: 996, column: 13, scope: !2129)
!2133 = !DILocation(line: 999, column: 14, scope: !2134, atomGroup: 20, atomRank: 2)
!2134 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 999, column: 9)
!2135 = !DILocation(line: 999, column: 14, scope: !2134, atomGroup: 20, atomRank: 1)
!2136 = !DILocation(line: 1002, column: 32, scope: !2027)
!2137 = !DILocation(line: 1002, column: 76, scope: !2027)
!2138 = !DILocation(line: 1002, column: 50, scope: !2027)
!2139 = !DILocation(line: 1002, column: 48, scope: !2027)
!2140 = !DILocation(line: 1002, column: 9, scope: !2027, atomGroup: 22, atomRank: 2)
!2141 = !DILocation(line: 1003, column: 13, scope: !2027)
!2142 = !DILocation(line: 1003, column: 26, scope: !2027)
!2143 = !DILocation(line: 1003, column: 35, scope: !2027, atomGroup: 23, atomRank: 2)
!2144 = !DILocation(line: 1003, column: 11, scope: !2027, atomGroup: 23, atomRank: 1)
!2145 = distinct !DIAssignID()
!2146 = !DILocation(line: 1004, column: 9, scope: !2027)
!2147 = !DILocation(line: 1004, column: 11, scope: !2027, atomGroup: 24, atomRank: 1)
!2148 = distinct !DIAssignID()
!2149 = !DILocation(line: 1005, column: 13, scope: !2027)
!2150 = !DILocation(line: 1005, column: 26, scope: !2027)
!2151 = !DILocation(line: 1005, column: 35, scope: !2027, atomGroup: 25, atomRank: 2)
!2152 = !DILocation(line: 1005, column: 9, scope: !2027)
!2153 = !DILocation(line: 1005, column: 11, scope: !2027, atomGroup: 25, atomRank: 1)
!2154 = distinct !DIAssignID()
!2155 = !DILocation(line: 1006, column: 5, scope: !2027)
!2156 = !DILocation(line: 1007, column: 35, scope: !2055, atomGroup: 26, atomRank: 2)
!2157 = !DILocation(line: 0, scope: !2055)
!2158 = !DILocation(line: 1007, column: 153, scope: !2055)
!2159 = !DILocation(line: 1007, column: 9, scope: !2056, atomGroup: 30, atomRank: 2)
!2160 = !DILocation(line: 1007, column: 9, scope: !2056, atomGroup: 30, atomRank: 1)
!2161 = !DILocation(line: 1008, column: 9, scope: !2162)
!2162 = distinct !DILexicalBlock(scope: !2056, file: !29, line: 1007, column: 215)
!2163 = !DILocation(line: 1009, column: 5, scope: !2162)
!2164 = !DILocation(line: 1010, column: 5, scope: !2027)
!2165 = !DILocation(line: 1011, column: 5, scope: !2027)
!2166 = !DILocation(line: 1012, column: 5, scope: !2027)
!2167 = !DILocation(line: 1013, column: 11, scope: !2027)
!2168 = !DILocation(line: 1013, column: 17, scope: !2027, atomGroup: 31, atomRank: 1)
!2169 = !DILocation(line: 1014, column: 5, scope: !2027)
!2170 = !DILocation(line: 0, scope: !2061)
!2171 = !DILocation(line: 1015, column: 89, scope: !2061)
!2172 = !DILocation(line: 1015, column: 82, scope: !2061)
!2173 = !DILocation(line: 1015, column: 67, scope: !2061, atomGroup: 34, atomRank: 2)
!2174 = !DILocation(line: 1015, column: 96, scope: !2061, atomGroup: 32, atomRank: 2)
!2175 = !DILocation(line: 1016, column: 19, scope: !2176)
!2176 = distinct !DILexicalBlock(scope: !2027, file: !29, line: 1016, column: 9)
!2177 = !DILocation(line: 1016, column: 11, scope: !2176, atomGroup: 35, atomRank: 2)
!2178 = !DILocation(line: 1016, column: 11, scope: !2176, atomGroup: 35, atomRank: 1)
!2179 = !DILocation(line: 1017, column: 21, scope: !2180, atomGroup: 36, atomRank: 1)
!2180 = distinct !DILexicalBlock(scope: !2176, file: !29, line: 1016, column: 26)
!2181 = !DILocation(line: 1019, column: 5, scope: !2180)
!2182 = !DILocation(line: 1020, column: 41, scope: !2027)
!2183 = !DILocation(line: 1020, column: 5, scope: !2027)
!2184 = !DILocation(line: 1021, column: 5, scope: !2027)
!2185 = !DILocation(line: 1022, column: 15, scope: !2027)
!2186 = !DILocation(line: 1022, column: 17, scope: !2027, atomGroup: 38, atomRank: 1)
!2187 = !DILocation(line: 1024, column: 1, scope: !2027)
!2188 = !DILocation(line: 1023, column: 5, scope: !2027, atomGroup: 40, atomRank: 1)
!2189 = !DISubprogram(name: "BtlOpp_GetVelocity", scope: !29, file: !29, line: 84, type: !967, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2190 = !DISubprogram(name: "BtlUtil_MaxF", scope: !29, file: !29, line: 54, type: !1373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2191 = distinct !DISubprogram(name: "BtlMove_CalcApproachPoint", scope: !29, file: !29, line: 1029, type: !2192, scopeLine: 1029, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2194, keyInstructions: true)
!2192 = !DISubroutineType(types: !2193)
!2193 = !{null, !84, !320, !320, !25, !25, !25, !25}
!2194 = !{!2195, !2196, !2197, !2198, !2199, !2200, !2201, !2202, !2203, !2204, !2205, !2206, !2212, !2213, !2214, !2215, !2216, !2217, !2218, !2219, !2222, !2223, !2226, !2227, !2230, !2235, !2237, !2238, !2239, !2243, !2244, !2245, !2246, !2247, !2250, !2251, !2252, !2253, !2254, !2258, !2259, !2260}
!2195 = !DILocalVariable(name: "chr", arg: 1, scope: !2191, file: !29, line: 1029, type: !84)
!2196 = !DILocalVariable(name: "out", arg: 2, scope: !2191, file: !29, line: 1029, type: !320)
!2197 = !DILocalVariable(name: "outTarget", arg: 3, scope: !2191, file: !29, line: 1029, type: !320)
!2198 = !DILocalVariable(name: "dist", arg: 4, scope: !2191, file: !29, line: 1029, type: !25)
!2199 = !DILocalVariable(name: "angle", arg: 5, scope: !2191, file: !29, line: 1029, type: !25)
!2200 = !DILocalVariable(name: "distScale", arg: 6, scope: !2191, file: !29, line: 1029, type: !25)
!2201 = !DILocalVariable(name: "lead", arg: 7, scope: !2191, file: !29, line: 1029, type: !25)
!2202 = !DILocalVariable(name: "opp", scope: !2191, file: !29, line: 1030, type: !11)
!2203 = !DILocalVariable(name: "tgt", scope: !2191, file: !29, line: 1031, type: !11)
!2204 = !DILocalVariable(name: "vel", scope: !2191, file: !29, line: 1032, type: !11)
!2205 = !DILocalVariable(name: "d", scope: !2191, file: !29, line: 1033, type: !11)
!2206 = !DILocalVariable(name: "seg", scope: !2191, file: !29, line: 1034, type: !2207)
!2207 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMoveSeg", file: !7, line: 113, baseType: !2208)
!2208 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMoveSeg", file: !7, line: 110, size: 256, elements: !2209)
!2209 = !{!2210, !2211}
!2210 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !2208, file: !7, line: 111, baseType: !11, size: 128)
!2211 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !2208, file: !7, line: 112, baseType: !11, size: 128, offset: 128)
!2212 = !DILocalVariable(name: "hit", scope: !2191, file: !29, line: 1035, type: !11)
!2213 = !DILocalVariable(name: "e", scope: !2191, file: !29, line: 1036, type: !11)
!2214 = !DILocalVariable(name: "scale", scope: !2191, file: !29, line: 1037, type: !25)
!2215 = !DILocalVariable(name: "oppScale", scope: !2191, file: !29, line: 1038, type: !25)
!2216 = !DILocalVariable(name: "top", scope: !2191, file: !29, line: 1039, type: !25)
!2217 = !DILocalVariable(name: "bottom", scope: !2191, file: !29, line: 1040, type: !25)
!2218 = !DILocalVariable(name: "len", scope: !2191, file: !29, line: 1041, type: !25)
!2219 = !DILocalVariable(name: "len3", scope: !2220, file: !29, line: 1052, type: !25)
!2220 = distinct !DILexicalBlock(scope: !2221, file: !29, line: 1051, column: 36)
!2221 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1051, column: 9)
!2222 = !DILocalVariable(name: "lenXZ", scope: !2220, file: !29, line: 1053, type: !25)
!2223 = !DILocalVariable(name: "len3", scope: !2224, file: !29, line: 1072, type: !25)
!2224 = distinct !DILexicalBlock(scope: !2225, file: !29, line: 1071, column: 25)
!2225 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1071, column: 9)
!2226 = !DILocalVariable(name: "lenXZ", scope: !2224, file: !29, line: 1073, type: !25)
!2227 = !DILocalVariable(name: "k", scope: !2228, file: !29, line: 1079, type: !25)
!2228 = distinct !DILexicalBlock(scope: !2229, file: !29, line: 1078, column: 36)
!2229 = distinct !DILexicalBlock(scope: !2224, file: !29, line: 1078, column: 13)
!2230 = !DILocalVariable(name: "m", scope: !2231, file: !29, line: 1084, type: !25)
!2231 = distinct !DILexicalBlock(scope: !2232, file: !29, line: 1083, column: 33)
!2232 = distinct !DILexicalBlock(scope: !2233, file: !29, line: 1083, column: 21)
!2233 = distinct !DILexicalBlock(scope: !2234, file: !29, line: 1081, column: 53)
!2234 = distinct !DILexicalBlock(scope: !2228, file: !29, line: 1081, column: 17)
!2235 = !DILocalVariable(name: "__r2l46", scope: !2236, file: !29, line: 1098, type: !320)
!2236 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1098, column: 6)
!2237 = !DILocalVariable(name: "__r2l47", scope: !2236, file: !29, line: 1098, type: !320)
!2238 = !DILocalVariable(name: "__r2l48", scope: !2236, file: !29, line: 1098, type: !320)
!2239 = !DILocalVariable(name: "__r2l49", scope: !2240, file: !29, line: 1103, type: !16)
!2240 = distinct !DILexicalBlock(scope: !2241, file: !29, line: 1103, column: 10)
!2241 = distinct !DILexicalBlock(scope: !2242, file: !29, line: 1101, column: 30)
!2242 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1101, column: 9)
!2243 = !DILocalVariable(name: "__r2l50", scope: !2240, file: !29, line: 1103, type: !16)
!2244 = !DILocalVariable(name: "__r2l51", scope: !2240, file: !29, line: 1103, type: !25)
!2245 = !DILocalVariable(name: "__r2l52", scope: !2240, file: !29, line: 1103, type: !16)
!2246 = !DILocalVariable(name: "__r2l53", scope: !2240, file: !29, line: 1103, type: !320)
!2247 = !DILocalVariable(name: "__r2l54", scope: !2248, file: !29, line: 1105, type: !16)
!2248 = distinct !DILexicalBlock(scope: !2249, file: !29, line: 1105, column: 10)
!2249 = distinct !DILexicalBlock(scope: !2242, file: !29, line: 1104, column: 12)
!2250 = !DILocalVariable(name: "__r2l55", scope: !2248, file: !29, line: 1105, type: !25)
!2251 = !DILocalVariable(name: "__r2l56", scope: !2248, file: !29, line: 1105, type: !25)
!2252 = !DILocalVariable(name: "__r2l57", scope: !2248, file: !29, line: 1105, type: !16)
!2253 = !DILocalVariable(name: "__r2l58", scope: !2248, file: !29, line: 1105, type: !320)
!2254 = !DILocalVariable(name: "__r2l59", scope: !2255, file: !29, line: 1110, type: !25)
!2255 = distinct !DILexicalBlock(scope: !2256, file: !29, line: 1110, column: 10)
!2256 = distinct !DILexicalBlock(scope: !2257, file: !29, line: 1107, column: 19)
!2257 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1107, column: 9)
!2258 = !DILocalVariable(name: "__r2l60", scope: !2255, file: !29, line: 1110, type: !320)
!2259 = !DILocalVariable(name: "__r2l61", scope: !2255, file: !29, line: 1110, type: !320)
!2260 = !DILocalVariable(name: "r", scope: !2261, file: !29, line: 1114, type: !25)
!2261 = distinct !DILexicalBlock(scope: !2262, file: !29, line: 1113, column: 27)
!2262 = distinct !DILexicalBlock(scope: !2256, file: !29, line: 1113, column: 13)
!2263 = distinct !DIAssignID()
!2264 = !DILocation(line: 0, scope: !2191)
!2265 = distinct !DIAssignID()
!2266 = distinct !DIAssignID()
!2267 = distinct !DIAssignID()
!2268 = distinct !DIAssignID()
!2269 = distinct !DIAssignID()
!2270 = distinct !DIAssignID()
!2271 = !DILocation(line: 1030, column: 5, scope: !2191)
!2272 = !DILocation(line: 1031, column: 5, scope: !2191)
!2273 = !DILocation(line: 1032, column: 5, scope: !2191)
!2274 = !DILocation(line: 1033, column: 5, scope: !2191)
!2275 = !DILocation(line: 1034, column: 5, scope: !2191)
!2276 = !DILocation(line: 1035, column: 5, scope: !2191)
!2277 = !DILocation(line: 1036, column: 5, scope: !2191)
!2278 = !DILocation(line: 1043, column: 5, scope: !2191)
!2279 = !DILocation(line: 1044, column: 5, scope: !2191)
!2280 = !DILocation(line: 1045, column: 5, scope: !2191)
!2281 = !DILocation(line: 1046, column: 5, scope: !2191)
!2282 = !DILocation(line: 1047, column: 39, scope: !2191)
!2283 = !DILocation(line: 1047, column: 13, scope: !2191, atomGroup: 1, atomRank: 2)
!2284 = !DILocation(line: 1048, column: 16, scope: !2191, atomGroup: 2, atomRank: 2)
!2285 = !DILocation(line: 1049, column: 14, scope: !2191)
!2286 = !DILocation(line: 1049, column: 9, scope: !2191)
!2287 = !DILocation(line: 1049, column: 11, scope: !2191)
!2288 = !DILocation(line: 1049, column: 11, scope: !2191, atomGroup: 3, atomRank: 2)
!2289 = !DILocation(line: 1049, column: 11, scope: !2191, atomGroup: 3, atomRank: 1)
!2290 = distinct !DIAssignID()
!2291 = !DILocation(line: 1050, column: 5, scope: !2191)
!2292 = !DILocation(line: 1051, column: 9, scope: !2221)
!2293 = !DILocation(line: 1051, column: 9, scope: !2221, atomGroup: 4, atomRank: 2)
!2294 = !DILocation(line: 1051, column: 9, scope: !2221, atomGroup: 4, atomRank: 1)
!2295 = !DILocation(line: 1055, column: 9, scope: !2220)
!2296 = !DILocation(line: 1056, column: 9, scope: !2220)
!2297 = !DILocation(line: 1057, column: 16, scope: !2220, atomGroup: 5, atomRank: 2)
!2298 = !DILocation(line: 0, scope: !2220)
!2299 = !DILocation(line: 1058, column: 17, scope: !2220, atomGroup: 6, atomRank: 2)
!2300 = !DILocation(line: 1059, column: 27, scope: !2301, atomGroup: 7, atomRank: 2)
!2301 = distinct !DILexicalBlock(scope: !2220, file: !29, line: 1059, column: 13)
!2302 = !DILocation(line: 1059, column: 27, scope: !2301, atomGroup: 7, atomRank: 1)
!2303 = !DILocation(line: 1060, column: 26, scope: !2304, atomGroup: 8, atomRank: 2)
!2304 = distinct !DILexicalBlock(scope: !2301, file: !29, line: 1059, column: 36)
!2305 = !DILocation(line: 1061, column: 25, scope: !2304)
!2306 = !DILocation(line: 1061, column: 31, scope: !2304)
!2307 = !DILocation(line: 1061, column: 33, scope: !2304)
!2308 = !DILocation(line: 1061, column: 27, scope: !2304, atomGroup: 9, atomRank: 2)
!2309 = !DILocation(line: 1061, column: 19, scope: !2304, atomGroup: 9, atomRank: 1)
!2310 = distinct !DIAssignID()
!2311 = !DILocation(line: 1062, column: 25, scope: !2304)
!2312 = !DILocation(line: 1062, column: 31, scope: !2304)
!2313 = !DILocation(line: 1062, column: 33, scope: !2304)
!2314 = !DILocation(line: 1062, column: 27, scope: !2304, atomGroup: 10, atomRank: 2)
!2315 = !DILocation(line: 1062, column: 17, scope: !2304)
!2316 = !DILocation(line: 1062, column: 19, scope: !2304, atomGroup: 10, atomRank: 1)
!2317 = distinct !DIAssignID()
!2318 = !DILocation(line: 1063, column: 9, scope: !2304)
!2319 = !DILocation(line: 1064, column: 21, scope: !2220)
!2320 = !DILocation(line: 1064, column: 21, scope: !2220, atomGroup: 11, atomRank: 2)
!2321 = !DILocation(line: 1064, column: 15, scope: !2220, atomGroup: 11, atomRank: 1)
!2322 = distinct !DIAssignID()
!2323 = !DILocation(line: 1065, column: 5, scope: !2220)
!2324 = !DILocation(line: 1066, column: 11, scope: !2191)
!2325 = !DILocation(line: 1066, column: 40, scope: !2191)
!2326 = !DILocation(line: 1066, column: 29, scope: !2191, atomGroup: 12, atomRank: 2)
!2327 = !DILocation(line: 1067, column: 13, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1067, column: 9)
!2329 = !DILocation(line: 1067, column: 15, scope: !2328, atomGroup: 13, atomRank: 2)
!2330 = !DILocation(line: 1067, column: 15, scope: !2328, atomGroup: 13, atomRank: 1)
!2331 = !DILocation(line: 1068, column: 15, scope: !2332, atomGroup: 14, atomRank: 1)
!2332 = distinct !DILexicalBlock(scope: !2328, file: !29, line: 1067, column: 22)
!2333 = distinct !DIAssignID()
!2334 = !DILocation(line: 1069, column: 5, scope: !2332)
!2335 = !DILocation(line: 1070, column: 14, scope: !2191)
!2336 = !DILocation(line: 1070, column: 35, scope: !2191, atomGroup: 15, atomRank: 2)
!2337 = !DILocation(line: 1071, column: 22, scope: !2225)
!2338 = !DILocation(line: 1071, column: 16, scope: !2225, atomGroup: 16, atomRank: 2)
!2339 = !DILocation(line: 1071, column: 16, scope: !2225, atomGroup: 16, atomRank: 1)
!2340 = !DILocation(line: 1075, column: 9, scope: !2224)
!2341 = !DILocation(line: 1076, column: 16, scope: !2224, atomGroup: 17, atomRank: 2)
!2342 = !DILocation(line: 0, scope: !2224)
!2343 = !DILocation(line: 1077, column: 17, scope: !2224, atomGroup: 18, atomRank: 2)
!2344 = !DILocation(line: 1078, column: 27, scope: !2229, atomGroup: 19, atomRank: 2)
!2345 = !DILocation(line: 1078, column: 27, scope: !2229, atomGroup: 19, atomRank: 1)
!2346 = !DILocation(line: 1079, column: 25, scope: !2228)
!2347 = !DILocation(line: 1079, column: 25, scope: !2228, atomGroup: 20, atomRank: 2)
!2348 = !DILocation(line: 0, scope: !2228)
!2349 = !DILocation(line: 1081, column: 33, scope: !2234)
!2350 = !DILocation(line: 1081, column: 31, scope: !2234, atomGroup: 21, atomRank: 2)
!2351 = !DILocation(line: 1081, column: 31, scope: !2234, atomGroup: 21, atomRank: 1)
!2352 = !DILocation(line: 1082, column: 26, scope: !2233)
!2353 = !DILocation(line: 1082, column: 28, scope: !2233)
!2354 = !DILocation(line: 1082, column: 38, scope: !2233, atomGroup: 22, atomRank: 2)
!2355 = !DILocation(line: 1083, column: 28, scope: !2232, atomGroup: 23, atomRank: 2)
!2356 = !DILocation(line: 1083, column: 28, scope: !2232, atomGroup: 23, atomRank: 1)
!2357 = !DILocation(line: 1084, column: 53, scope: !2231)
!2358 = !DILocation(line: 1084, column: 36, scope: !2231)
!2359 = !DILocation(line: 1084, column: 65, scope: !2231)
!2360 = !DILocation(line: 1084, column: 58, scope: !2231)
!2361 = !DILocation(line: 1084, column: 70, scope: !2231, atomGroup: 24, atomRank: 2)
!2362 = !DILocation(line: 0, scope: !2231)
!2363 = !DILocation(line: 1086, column: 27, scope: !2231)
!2364 = !DILocation(line: 1086, column: 27, scope: !2231, atomGroup: 25, atomRank: 2)
!2365 = !DILocation(line: 1086, column: 27, scope: !2231, atomGroup: 25, atomRank: 1)
!2366 = distinct !DIAssignID()
!2367 = !DILocation(line: 1087, column: 25, scope: !2231)
!2368 = !DILocation(line: 1087, column: 27, scope: !2231)
!2369 = !DILocation(line: 1087, column: 27, scope: !2231, atomGroup: 26, atomRank: 2)
!2370 = !DILocation(line: 1087, column: 27, scope: !2231, atomGroup: 26, atomRank: 1)
!2371 = distinct !DIAssignID()
!2372 = !DILocation(line: 1088, column: 33, scope: !2231)
!2373 = !DILocation(line: 1088, column: 35, scope: !2231, atomGroup: 27, atomRank: 2)
!2374 = !DILocation(line: 1088, column: 27, scope: !2231, atomGroup: 27, atomRank: 1)
!2375 = distinct !DIAssignID()
!2376 = !DILocation(line: 1089, column: 33, scope: !2231)
!2377 = !DILocation(line: 1089, column: 35, scope: !2231, atomGroup: 28, atomRank: 2)
!2378 = !DILocation(line: 1089, column: 25, scope: !2231)
!2379 = !DILocation(line: 1089, column: 27, scope: !2231, atomGroup: 28, atomRank: 1)
!2380 = distinct !DIAssignID()
!2381 = !DILocation(line: 1090, column: 17, scope: !2231)
!2382 = !DILocation(line: 1093, column: 15, scope: !2224, atomGroup: 29, atomRank: 1)
!2383 = distinct !DIAssignID()
!2384 = !DILocation(line: 1094, column: 5, scope: !2224)
!2385 = !DILocation(line: 1095, column: 19, scope: !2386, atomGroup: 30, atomRank: 2)
!2386 = distinct !DILexicalBlock(scope: !2191, file: !29, line: 1095, column: 9)
!2387 = !DILocation(line: 1095, column: 19, scope: !2386, atomGroup: 30, atomRank: 1)
!2388 = !DILocation(line: 1096, column: 9, scope: !2389)
!2389 = distinct !DILexicalBlock(scope: !2386, file: !29, line: 1095, column: 25)
!2390 = !DILocation(line: 1097, column: 5, scope: !2389)
!2391 = !DILocation(line: 1098, column: 32, scope: !2236)
!2392 = !DILocation(line: 0, scope: !2236)
!2393 = !DILocation(line: 1098, column: 117, scope: !2236)
!2394 = !DILocation(line: 1099, column: 7, scope: !2191)
!2395 = !DILocation(line: 1099, column: 9, scope: !2191, atomGroup: 34, atomRank: 1)
!2396 = distinct !DIAssignID()
!2397 = !DILocation(line: 1100, column: 11, scope: !2191, atomGroup: 35, atomRank: 2)
!2398 = !DILocation(line: 1101, column: 23, scope: !2242, atomGroup: 36, atomRank: 2)
!2399 = !DILocation(line: 0, scope: !2242)
!2400 = !DILocation(line: 1101, column: 23, scope: !2242, atomGroup: 36, atomRank: 1)
!2401 = !DILocation(line: 1102, column: 32, scope: !2241, atomGroup: 37, atomRank: 2)
!2402 = !DILocation(line: 0, scope: !2240)
!2403 = !DILocation(line: 1103, column: 69, scope: !2240)
!2404 = !DILocation(line: 1103, column: 71, scope: !2240, atomGroup: 39, atomRank: 2)
!2405 = !DILocation(line: 1103, column: 103, scope: !2240)
!2406 = !DILocation(line: 1103, column: 102, scope: !2240, atomGroup: 40, atomRank: 2)
!2407 = !DILocation(line: 1103, column: 147, scope: !2240)
!2408 = !DILocation(line: 1103, column: 149, scope: !2240, atomGroup: 41, atomRank: 2)
!2409 = !DILocation(line: 1103, column: 185, scope: !2240)
!2410 = !DILocation(line: 1104, column: 5, scope: !2241)
!2411 = !DILocation(line: 0, scope: !2248)
!2412 = !DILocation(line: 1105, column: 110, scope: !2248)
!2413 = !DILocation(line: 1105, column: 109, scope: !2248, atomGroup: 45, atomRank: 2)
!2414 = !DILocation(line: 1105, column: 189, scope: !2248)
!2415 = !DILocation(line: 1107, column: 13, scope: !2257, atomGroup: 48, atomRank: 2)
!2416 = !DILocation(line: 1107, column: 13, scope: !2257, atomGroup: 48, atomRank: 1)
!2417 = !DILocation(line: 1108, column: 25, scope: !2256, atomGroup: 49, atomRank: 2)
!2418 = !DILocation(line: 1109, column: 42, scope: !2256)
!2419 = !DILocation(line: 1109, column: 16, scope: !2256)
!2420 = !DILocation(line: 1109, column: 13, scope: !2256, atomGroup: 50, atomRank: 2)
!2421 = !DILocation(line: 1110, column: 41, scope: !2255)
!2422 = !DILocation(line: 1110, column: 39, scope: !2255, atomGroup: 51, atomRank: 2)
!2423 = !DILocation(line: 0, scope: !2255)
!2424 = !DILocation(line: 1110, column: 121, scope: !2255)
!2425 = !DILocation(line: 1111, column: 9, scope: !2256)
!2426 = !DILocation(line: 1112, column: 15, scope: !2256)
!2427 = !DILocation(line: 1112, column: 41, scope: !2256)
!2428 = !DILocation(line: 1112, column: 33, scope: !2256, atomGroup: 54, atomRank: 2)
!2429 = !DILocation(line: 1113, column: 18, scope: !2262)
!2430 = !DILocation(line: 1113, column: 20, scope: !2262, atomGroup: 55, atomRank: 2)
!2431 = !DILocation(line: 1113, column: 20, scope: !2262, atomGroup: 55, atomRank: 1)
!2432 = !DILocation(line: 1116, column: 21, scope: !2261, atomGroup: 56, atomRank: 2)
!2433 = !DILocation(line: 1117, column: 23, scope: !2261, atomGroup: 57, atomRank: 2)
!2434 = !DILocation(line: 1118, column: 17, scope: !2261, atomGroup: 58, atomRank: 2)
!2435 = !DILocation(line: 0, scope: !2261)
!2436 = !DILocation(line: 1119, column: 23, scope: !2261, atomGroup: 59, atomRank: 2)
!2437 = !DILocation(line: 1120, column: 17, scope: !2261, atomGroup: 60, atomRank: 2)
!2438 = !DILocation(line: 1121, column: 30, scope: !2261)
!2439 = !DILocation(line: 1121, column: 34, scope: !2261)
!2440 = !DILocation(line: 1121, column: 17, scope: !2261, atomGroup: 61, atomRank: 2)
!2441 = !DILocation(line: 1122, column: 31, scope: !2442, atomGroup: 62, atomRank: 2)
!2442 = distinct !DILexicalBlock(scope: !2261, file: !29, line: 1122, column: 17)
!2443 = !DILocation(line: 1122, column: 31, scope: !2442, atomGroup: 62, atomRank: 1)
!2444 = !DILocation(line: 1123, column: 25, scope: !2445, atomGroup: 63, atomRank: 2)
!2445 = distinct !DILexicalBlock(scope: !2442, file: !29, line: 1122, column: 40)
!2446 = !DILocation(line: 1124, column: 30, scope: !2445)
!2447 = !DILocation(line: 1124, column: 36, scope: !2445)
!2448 = !DILocation(line: 1124, column: 38, scope: !2445)
!2449 = !DILocation(line: 1124, column: 32, scope: !2445, atomGroup: 64, atomRank: 2)
!2450 = !DILocation(line: 1124, column: 24, scope: !2445, atomGroup: 64, atomRank: 1)
!2451 = !DILocation(line: 1125, column: 24, scope: !2445, atomGroup: 65, atomRank: 1)
!2452 = !DILocation(line: 1126, column: 30, scope: !2445)
!2453 = !DILocation(line: 1126, column: 36, scope: !2445)
!2454 = !DILocation(line: 1126, column: 38, scope: !2445)
!2455 = !DILocation(line: 1126, column: 32, scope: !2445, atomGroup: 66, atomRank: 2)
!2456 = !DILocation(line: 1127, column: 13, scope: !2445)
!2457 = !DILocation(line: 1128, column: 30, scope: !2458, atomGroup: 67, atomRank: 2)
!2458 = distinct !DILexicalBlock(scope: !2442, file: !29, line: 1127, column: 20)
!2459 = !DILocation(line: 1128, column: 24, scope: !2458, atomGroup: 67, atomRank: 1)
!2460 = !DILocation(line: 1129, column: 24, scope: !2458, atomGroup: 68, atomRank: 1)
!2461 = !DILocation(line: 1130, column: 30, scope: !2458)
!2462 = !DILocation(line: 1130, column: 32, scope: !2458, atomGroup: 69, atomRank: 2)
!2463 = !DILocation(line: 0, scope: !2442)
!2464 = !DILocation(line: 1134, column: 1, scope: !2191)
!2465 = !DILocation(line: 1134, column: 1, scope: !2191, atomGroup: 70, atomRank: 1)
!2466 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !29, file: !29, line: 91, type: !1155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2467 = !DISubprogram(name: "BtlOpp_GetHeight", scope: !29, file: !29, line: 92, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2468 = !DISubprogram(name: "ColSeg_Set", scope: !29, file: !29, line: 104, type: !2469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2469 = !DISubroutineType(types: !2470)
!2470 = !{null, !2471, !320, !320}
!2471 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2207, size: 64)
!2472 = !DISubprogram(name: "StgCol_TraceSegment", scope: !29, file: !29, line: 105, type: !2473, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2473 = !DISubroutineType(types: !2474)
!2474 = !{!22, !2471}
!2475 = !DISubprogram(name: "StgCol_GetHitPos", scope: !29, file: !29, line: 106, type: !2023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2476 = !DISubprogram(name: "BtlStage_GetTop", scope: !29, file: !29, line: 89, type: !1861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2477 = !DISubprogram(name: "BtlStage_GetBottom", scope: !29, file: !29, line: 90, type: !1861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2478 = !DISubprogram(name: "Vec4_Set", scope: !29, file: !29, line: 33, type: !2479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2479 = !DISubroutineType(types: !2480)
!2480 = !{null, !320, !25, !25, !25, !25}
!2481 = distinct !DISubprogram(name: "BtlMove_Fall", scope: !29, file: !29, line: 1137, type: !82, scopeLine: 1137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2482, keyInstructions: true)
!2482 = !{!2483, !2484}
!2483 = !DILocalVariable(name: "chr", arg: 1, scope: !2481, file: !29, line: 1137, type: !84)
!2484 = !DILocalVariable(name: "pose", scope: !2481, file: !29, line: 1138, type: !308)
!2485 = !DILocation(line: 0, scope: !2481)
!2486 = !DILocation(line: 1138, column: 41, scope: !2481, atomGroup: 1, atomRank: 3)
!2487 = !DILocation(line: 1138, column: 41, scope: !2481, atomGroup: 1, atomRank: 2)
!2488 = !DILocation(line: 1140, column: 11, scope: !2481)
!2489 = !DILocation(line: 1140, column: 21, scope: !2481)
!2490 = !DILocation(line: 1140, column: 21, scope: !2481, atomGroup: 2, atomRank: 2)
!2491 = !DILocation(line: 1141, column: 23, scope: !2492, atomGroup: 3, atomRank: 2)
!2492 = distinct !DILexicalBlock(scope: !2481, file: !29, line: 1141, column: 9)
!2493 = !DILocation(line: 1141, column: 23, scope: !2492, atomGroup: 3, atomRank: 1)
!2494 = !DILocation(line: 1144, column: 15, scope: !2481)
!2495 = !DILocation(line: 1144, column: 17, scope: !2481)
!2496 = !DILocation(line: 1144, column: 17, scope: !2481, atomGroup: 5, atomRank: 2)
!2497 = !DILocation(line: 1144, column: 17, scope: !2481, atomGroup: 5, atomRank: 1)
!2498 = !DILocation(line: 1145, column: 1, scope: !2481, atomGroup: 6, atomRank: 1)
!2499 = distinct !DISubprogram(name: "BtlMove_MoveVertical", scope: !29, file: !29, line: 1148, type: !1377, scopeLine: 1148, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2500, keyInstructions: true)
!2500 = !{!2501, !2502, !2503, !2504}
!2501 = !DILocalVariable(name: "chr", arg: 1, scope: !2499, file: !29, line: 1148, type: !84)
!2502 = !DILocalVariable(name: "speed", arg: 2, scope: !2499, file: !29, line: 1148, type: !25)
!2503 = !DILocalVariable(name: "accel", arg: 3, scope: !2499, file: !29, line: 1148, type: !25)
!2504 = !DILocalVariable(name: "pose", scope: !2499, file: !29, line: 1149, type: !308)
!2505 = !DILocation(line: 0, scope: !2499)
!2506 = !DILocation(line: 1149, column: 41, scope: !2499, atomGroup: 1, atomRank: 3)
!2507 = !DILocation(line: 1149, column: 41, scope: !2499, atomGroup: 1, atomRank: 2)
!2508 = !DILocation(line: 1151, column: 47, scope: !2499)
!2509 = !DILocation(line: 1151, column: 23, scope: !2499, atomGroup: 2, atomRank: 2)
!2510 = !DILocation(line: 1151, column: 21, scope: !2499, atomGroup: 2, atomRank: 1)
!2511 = !DILocation(line: 1152, column: 15, scope: !2499)
!2512 = !DILocation(line: 1152, column: 17, scope: !2499)
!2513 = !DILocation(line: 1152, column: 17, scope: !2499, atomGroup: 3, atomRank: 2)
!2514 = !DILocation(line: 1152, column: 17, scope: !2499, atomGroup: 3, atomRank: 1)
!2515 = !DILocation(line: 1153, column: 1, scope: !2499, atomGroup: 4, atomRank: 1)
!2516 = distinct !DISubprogram(name: "BtlMove_BrakeVertical", scope: !29, file: !29, line: 1156, type: !82, scopeLine: 1156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2517, keyInstructions: true)
!2517 = !{!2518}
!2518 = !DILocalVariable(name: "chr", arg: 1, scope: !2516, file: !29, line: 1156, type: !84)
!2519 = !DILocation(line: 0, scope: !2516)
!2520 = !DILocation(line: 0, scope: !2499, inlinedAt: !2521)
!2521 = distinct !DILocation(line: 1157, column: 5, scope: !2516)
!2522 = !DILocation(line: 1149, column: 41, scope: !2499, inlinedAt: !2521, atomGroup: 1, atomRank: 3)
!2523 = !DILocation(line: 1149, column: 41, scope: !2499, inlinedAt: !2521, atomGroup: 1, atomRank: 2)
!2524 = !DILocation(line: 1151, column: 47, scope: !2499, inlinedAt: !2521)
!2525 = !DILocation(line: 1151, column: 23, scope: !2499, inlinedAt: !2521, atomGroup: 2, atomRank: 2)
!2526 = !DILocation(line: 1151, column: 21, scope: !2499, inlinedAt: !2521, atomGroup: 2, atomRank: 1)
!2527 = !DILocation(line: 1152, column: 15, scope: !2499, inlinedAt: !2521)
!2528 = !DILocation(line: 1152, column: 17, scope: !2499, inlinedAt: !2521)
!2529 = !DILocation(line: 1152, column: 17, scope: !2499, inlinedAt: !2521, atomGroup: 3, atomRank: 2)
!2530 = !DILocation(line: 1152, column: 17, scope: !2499, inlinedAt: !2521, atomGroup: 3, atomRank: 1)
!2531 = !DILocation(line: 1158, column: 1, scope: !2516, atomGroup: 1, atomRank: 1)
!2532 = distinct !DISubprogram(name: "BtlMove_ApplyGravity", scope: !29, file: !29, line: 1161, type: !82, scopeLine: 1161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2533, keyInstructions: true)
!2533 = !{!2534}
!2534 = !DILocalVariable(name: "chr", arg: 1, scope: !2532, file: !29, line: 1161, type: !84)
!2535 = !DILocation(line: 0, scope: !2532)
!2536 = !DILocation(line: 1162, column: 9, scope: !2537)
!2537 = distinct !DILexicalBlock(scope: !2532, file: !29, line: 1162, column: 9)
!2538 = !DILocation(line: 1162, column: 9, scope: !2537, atomGroup: 1, atomRank: 2)
!2539 = !DILocation(line: 0, scope: !2537)
!2540 = !DILocation(line: 1162, column: 9, scope: !2537, atomGroup: 1, atomRank: 1)
!2541 = !DILocation(line: 0, scope: !2516, inlinedAt: !2542)
!2542 = distinct !DILocation(line: 1163, column: 9, scope: !2543)
!2543 = distinct !DILexicalBlock(scope: !2537, file: !29, line: 1162, column: 37)
!2544 = !DILocation(line: 0, scope: !2499, inlinedAt: !2545)
!2545 = distinct !DILocation(line: 1157, column: 5, scope: !2516, inlinedAt: !2542)
!2546 = !DILocation(line: 1151, column: 23, scope: !2499, inlinedAt: !2545, atomGroup: 2, atomRank: 2)
!2547 = !DILocation(line: 1151, column: 21, scope: !2499, inlinedAt: !2545, atomGroup: 2, atomRank: 1)
!2548 = !DILocation(line: 1152, column: 15, scope: !2499, inlinedAt: !2545)
!2549 = !DILocation(line: 1152, column: 17, scope: !2499, inlinedAt: !2545)
!2550 = !DILocation(line: 1152, column: 17, scope: !2499, inlinedAt: !2545, atomGroup: 3, atomRank: 2)
!2551 = !DILocation(line: 1152, column: 17, scope: !2499, inlinedAt: !2545, atomGroup: 3, atomRank: 1)
!2552 = !DILocation(line: 1164, column: 5, scope: !2543)
!2553 = !DILocation(line: 0, scope: !2481, inlinedAt: !2554)
!2554 = distinct !DILocation(line: 1165, column: 9, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2537, file: !29, line: 1164, column: 12)
!2556 = !DILocation(line: 1140, column: 21, scope: !2481, inlinedAt: !2554, atomGroup: 2, atomRank: 2)
!2557 = !DILocation(line: 1141, column: 23, scope: !2492, inlinedAt: !2554, atomGroup: 3, atomRank: 2)
!2558 = !DILocation(line: 1141, column: 23, scope: !2492, inlinedAt: !2554, atomGroup: 3, atomRank: 1)
!2559 = !DILocation(line: 1144, column: 15, scope: !2481, inlinedAt: !2554)
!2560 = !DILocation(line: 1144, column: 17, scope: !2481, inlinedAt: !2554)
!2561 = !DILocation(line: 1144, column: 17, scope: !2481, inlinedAt: !2554, atomGroup: 5, atomRank: 2)
!2562 = !DILocation(line: 1144, column: 17, scope: !2481, inlinedAt: !2554, atomGroup: 5, atomRank: 1)
!2563 = !DILocation(line: 1167, column: 1, scope: !2532, atomGroup: 2, atomRank: 1)
!2564 = distinct !DISubprogram(name: "BtlMove_SetLeanX", scope: !29, file: !29, line: 1170, type: !261, scopeLine: 1170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2565, keyInstructions: true)
!2565 = !{!2566, !2567, !2568}
!2566 = !DILocalVariable(name: "chr", arg: 1, scope: !2564, file: !29, line: 1170, type: !84)
!2567 = !DILocalVariable(name: "v", arg: 2, scope: !2564, file: !29, line: 1170, type: !25)
!2568 = !DILocalVariable(name: "pose", scope: !2564, file: !29, line: 1171, type: !308)
!2569 = !DILocation(line: 0, scope: !2564)
!2570 = !DILocation(line: 1171, column: 41, scope: !2564, atomGroup: 1, atomRank: 3)
!2571 = !DILocation(line: 1173, column: 11, scope: !2572, atomGroup: 2, atomRank: 2)
!2572 = distinct !DILexicalBlock(scope: !2564, file: !29, line: 1173, column: 9)
!2573 = !DILocation(line: 1173, column: 11, scope: !2572, atomGroup: 2, atomRank: 1)
!2574 = !DILocation(line: 1176, column: 23, scope: !2575, atomGroup: 4, atomRank: 2)
!2575 = distinct !DILexicalBlock(scope: !2564, file: !29, line: 1176, column: 9)
!2576 = !DILocation(line: 1176, column: 23, scope: !2575, atomGroup: 4, atomRank: 1)
!2577 = !DILocation(line: 1171, column: 41, scope: !2564, atomGroup: 1, atomRank: 2)
!2578 = !DILocation(line: 1179, column: 11, scope: !2564)
!2579 = !DILocation(line: 1179, column: 17, scope: !2564, atomGroup: 6, atomRank: 1)
!2580 = !DILocation(line: 1180, column: 1, scope: !2564, atomGroup: 7, atomRank: 1)
!2581 = distinct !DISubprogram(name: "BtlMove_SetLeanZ", scope: !29, file: !29, line: 1183, type: !261, scopeLine: 1183, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2582, keyInstructions: true)
!2582 = !{!2583, !2584}
!2583 = !DILocalVariable(name: "chr", arg: 1, scope: !2581, file: !29, line: 1183, type: !84)
!2584 = !DILocalVariable(name: "v", arg: 2, scope: !2581, file: !29, line: 1183, type: !25)
!2585 = !DILocation(line: 0, scope: !2581)
!2586 = !DILocation(line: 1184, column: 5, scope: !2581)
!2587 = !DILocation(line: 1184, column: 26, scope: !2581)
!2588 = !DILocation(line: 1184, column: 32, scope: !2581, atomGroup: 1, atomRank: 1)
!2589 = !DILocation(line: 1185, column: 1, scope: !2581, atomGroup: 2, atomRank: 1)
!2590 = distinct !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !29, file: !29, line: 1188, type: !546, scopeLine: 1188, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2591, keyInstructions: true)
!2591 = !{!2592, !2593, !2594, !2596, !2597, !2600, !2601, !2602}
!2592 = !DILocalVariable(name: "chr", arg: 1, scope: !2590, file: !29, line: 1188, type: !84)
!2593 = !DILocalVariable(name: "to", scope: !2590, file: !29, line: 1189, type: !11)
!2594 = !DILocalVariable(name: "at", scope: !2595, file: !29, line: 1196, type: !24)
!2595 = distinct !DILexicalBlock(scope: !2590, file: !29, line: 1194, column: 5)
!2596 = !DILocalVariable(name: "slot", scope: !2595, file: !29, line: 1196, type: !24)
!2597 = !DILocalVariable(name: "own", scope: !2598, file: !29, line: 1198, type: !11)
!2598 = distinct !DILexicalBlock(scope: !2599, file: !29, line: 1197, column: 103)
!2599 = distinct !DILexicalBlock(scope: !2595, file: !29, line: 1197, column: 9)
!2600 = !DILocalVariable(name: "other", scope: !2598, file: !29, line: 1198, type: !11)
!2601 = !DILocalVariable(name: "d", scope: !2598, file: !29, line: 1198, type: !11)
!2602 = !DILocalVariable(name: "radius", scope: !2598, file: !29, line: 1198, type: !16)
!2603 = distinct !DIAssignID()
!2604 = !DILocation(line: 0, scope: !2590)
!2605 = distinct !DIAssignID()
!2606 = !DILocation(line: 0, scope: !2598)
!2607 = distinct !DIAssignID()
!2608 = distinct !DIAssignID()
!2609 = !DILocation(line: 1189, column: 5, scope: !2590)
!2610 = !DILocation(line: 1196, column: 13, scope: !2595, atomGroup: 1, atomRank: 2)
!2611 = !DILocation(line: 0, scope: !2595)
!2612 = !DILocation(line: 1196, column: 40, scope: !2595, atomGroup: 2, atomRank: 2)
!2613 = !DILocation(line: 1197, column: 9, scope: !2599)
!2614 = !DILocation(line: 1197, column: 9, scope: !2599, atomGroup: 3, atomRank: 2)
!2615 = !DILocation(line: 1197, column: 35, scope: !2599, atomGroup: 3, atomRank: 1)
!2616 = !DILocation(line: 1197, column: 37, scope: !2599)
!2617 = !DILocation(line: 1197, column: 37, scope: !2599, atomGroup: 4, atomRank: 2)
!2618 = !DILocation(line: 1197, column: 55, scope: !2599, atomGroup: 4, atomRank: 1)
!2619 = !DILocation(line: 1197, column: 87, scope: !2599)
!2620 = !DILocation(line: 1197, column: 57, scope: !2599)
!2621 = !DILocation(line: 1197, column: 57, scope: !2599, atomGroup: 5, atomRank: 2)
!2622 = !DILocation(line: 1197, column: 55, scope: !2599, atomGroup: 5, atomRank: 1)
!2623 = !DILocation(line: 1198, column: 7, scope: !2598)
!2624 = !DILocation(line: 1198, column: 63, scope: !2598)
!2625 = !DILocation(line: 1198, column: 37, scope: !2598)
!2626 = !DILocation(line: 1198, column: 70, scope: !2598)
!2627 = !DILocation(line: 1198, column: 69, scope: !2598, atomGroup: 6, atomRank: 2)
!2628 = !DILocation(line: 1199, column: 34, scope: !2598)
!2629 = !DILocation(line: 1199, column: 7, scope: !2598)
!2630 = !DILocation(line: 1199, column: 46, scope: !2598)
!2631 = !DILocation(line: 1199, column: 78, scope: !2598)
!2632 = !DILocation(line: 1200, column: 16, scope: !2633, atomGroup: 7, atomRank: 2)
!2633 = distinct !DILexicalBlock(scope: !2598, file: !29, line: 1200, column: 10)
!2634 = !DILocation(line: 1200, column: 18, scope: !2633, atomGroup: 7, atomRank: 1)
!2635 = !DILocation(line: 1200, column: 20, scope: !2633)
!2636 = !DILocation(line: 1200, column: 43, scope: !2633)
!2637 = !DILocation(line: 1200, column: 35, scope: !2633, atomGroup: 8, atomRank: 2)
!2638 = !DILocation(line: 1200, column: 18, scope: !2633, atomGroup: 8, atomRank: 1)
!2639 = !DILocation(line: 1201, column: 6, scope: !2599)
!2640 = !DILocation(line: 1205, column: 9, scope: !2641)
!2641 = distinct !DILexicalBlock(scope: !2590, file: !29, line: 1205, column: 9)
!2642 = !DILocation(line: 1205, column: 9, scope: !2641, atomGroup: 10, atomRank: 2)
!2643 = !DILocation(line: 1205, column: 9, scope: !2641, atomGroup: 10, atomRank: 1)
!2644 = !DILocation(line: 1206, column: 13, scope: !2645)
!2645 = distinct !DILexicalBlock(scope: !2646, file: !29, line: 1206, column: 13)
!2646 = distinct !DILexicalBlock(scope: !2641, file: !29, line: 1205, column: 38)
!2647 = !DILocation(line: 1206, column: 13, scope: !2645, atomGroup: 11, atomRank: 2)
!2648 = !DILocation(line: 1206, column: 13, scope: !2645, atomGroup: 11, atomRank: 1)
!2649 = !DILocation(line: 1209, column: 9, scope: !2646)
!2650 = !DILocation(line: 1210, column: 25, scope: !2651)
!2651 = distinct !DILexicalBlock(scope: !2646, file: !29, line: 1210, column: 13)
!2652 = !DILocation(line: 1210, column: 20, scope: !2651, atomGroup: 13, atomRank: 2)
!2653 = !DILocation(line: 1210, column: 20, scope: !2651, atomGroup: 13, atomRank: 1)
!2654 = !DILocation(line: 1211, column: 24, scope: !2655)
!2655 = distinct !DILexicalBlock(scope: !2656, file: !29, line: 1211, column: 17)
!2656 = distinct !DILexicalBlock(scope: !2651, file: !29, line: 1210, column: 28)
!2657 = !DILocation(line: 1211, column: 46, scope: !2655)
!2658 = !DILocation(line: 1211, column: 22, scope: !2655, atomGroup: 14, atomRank: 2)
!2659 = !DILocation(line: 1211, column: 22, scope: !2655, atomGroup: 14, atomRank: 1)
!2660 = !DILocation(line: 1215, column: 17, scope: !2661)
!2661 = distinct !DILexicalBlock(scope: !2662, file: !29, line: 1215, column: 17)
!2662 = distinct !DILexicalBlock(scope: !2651, file: !29, line: 1214, column: 16)
!2663 = !DILocation(line: 1215, column: 51, scope: !2661)
!2664 = !DILocation(line: 1215, column: 25, scope: !2661)
!2665 = !DILocation(line: 1215, column: 58, scope: !2661)
!2666 = !DILocation(line: 1215, column: 23, scope: !2661, atomGroup: 16, atomRank: 2)
!2667 = !DILocation(line: 1215, column: 23, scope: !2661, atomGroup: 16, atomRank: 1)
!2668 = !DILocation(line: 1220, column: 5, scope: !2590, atomGroup: 18, atomRank: 1)
!2669 = !DILocation(line: 1221, column: 1, scope: !2590)
!2670 = !DILocation(line: 1221, column: 1, scope: !2590, atomGroup: 19, atomRank: 1)
!2671 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !29, file: !29, line: 1195, type: !2672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2672 = !DISubroutineType(types: !2673)
!2673 = !{!24, !84}
!2674 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !29, file: !29, line: 1195, type: !2672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2675 = !DISubprogram(name: "Port_StoryHeld", scope: !29, file: !29, line: 1194, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2676 = !DISubprogram(name: "Port_StoryAuthoredVictim", scope: !29, file: !29, line: 1194, type: !2677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2677 = !DISubroutineType(types: !2678)
!2678 = !{!24, !24, !24, !24}
!2679 = distinct !DISubprogram(name: "BtlMove_ClampToStage", scope: !29, file: !29, line: 1226, type: !82, scopeLine: 1226, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2680, keyInstructions: true)
!2680 = !{!2681, !2682, !2683, !2684, !2685, !2686, !2689, !2692, !2695, !2698}
!2681 = !DILocalVariable(name: "chr", arg: 1, scope: !2679, file: !29, line: 1226, type: !84)
!2682 = !DILocalVariable(name: "pose", scope: !2679, file: !29, line: 1227, type: !308)
!2683 = !DILocalVariable(name: "r", scope: !2679, file: !29, line: 1228, type: !25)
!2684 = !DILocalVariable(name: "rad", scope: !2679, file: !29, line: 1229, type: !25)
!2685 = !DILocalVariable(name: "lim", scope: !2679, file: !29, line: 1230, type: !25)
!2686 = !DILocalVariable(name: "k", scope: !2687, file: !29, line: 1233, type: !25)
!2687 = distinct !DILexicalBlock(scope: !2688, file: !29, line: 1232, column: 18)
!2688 = distinct !DILexicalBlock(scope: !2679, file: !29, line: 1232, column: 9)
!2689 = !DILocalVariable(name: "top", scope: !2690, file: !29, line: 1242, type: !25)
!2690 = distinct !DILexicalBlock(scope: !2691, file: !29, line: 1241, column: 39)
!2691 = distinct !DILexicalBlock(scope: !2679, file: !29, line: 1241, column: 9)
!2692 = !DILocalVariable(name: "bottom", scope: !2693, file: !29, line: 1253, type: !25)
!2693 = distinct !DILexicalBlock(scope: !2694, file: !29, line: 1252, column: 31)
!2694 = distinct !DILexicalBlock(scope: !2679, file: !29, line: 1252, column: 9)
!2695 = !DILocalVariable(name: "ringHeight", scope: !2696, file: !29, line: 1265, type: !25)
!2696 = distinct !DILexicalBlock(scope: !2697, file: !29, line: 1264, column: 33)
!2697 = distinct !DILexicalBlock(scope: !2679, file: !29, line: 1264, column: 9)
!2698 = !DILocalVariable(name: "half", scope: !2699, file: !29, line: 1271, type: !25)
!2699 = distinct !DILexicalBlock(scope: !2700, file: !29, line: 1270, column: 39)
!2700 = distinct !DILexicalBlock(scope: !2696, file: !29, line: 1270, column: 13)
!2701 = !DILocation(line: 0, scope: !2679)
!2702 = !DILocation(line: 1227, column: 41, scope: !2679, atomGroup: 1, atomRank: 3)
!2703 = !DILocation(line: 1227, column: 41, scope: !2679, atomGroup: 1, atomRank: 2)
!2704 = !DILocation(line: 1228, column: 13, scope: !2679, atomGroup: 2, atomRank: 2)
!2705 = !DILocation(line: 1229, column: 15, scope: !2679)
!2706 = !DILocation(line: 1229, column: 36, scope: !2679)
!2707 = !DILocation(line: 1229, column: 44, scope: !2679)
!2708 = !DILocation(line: 1229, column: 44, scope: !2679, atomGroup: 3, atomRank: 2)
!2709 = !DILocation(line: 1230, column: 15, scope: !2679)
!2710 = !DILocation(line: 1230, column: 41, scope: !2679, atomGroup: 4, atomRank: 2)
!2711 = !DILocation(line: 1232, column: 13, scope: !2688, atomGroup: 5, atomRank: 2)
!2712 = !DILocation(line: 1232, column: 13, scope: !2688, atomGroup: 5, atomRank: 1)
!2713 = !DILocation(line: 1233, column: 21, scope: !2687, atomGroup: 6, atomRank: 2)
!2714 = !DILocation(line: 0, scope: !2687)
!2715 = !DILocation(line: 1235, column: 21, scope: !2687)
!2716 = !DILocation(line: 1235, column: 21, scope: !2687, atomGroup: 7, atomRank: 2)
!2717 = !DILocation(line: 1235, column: 21, scope: !2687, atomGroup: 7, atomRank: 1)
!2718 = !DILocation(line: 1236, column: 19, scope: !2687)
!2719 = !DILocation(line: 1236, column: 21, scope: !2687)
!2720 = !DILocation(line: 1236, column: 21, scope: !2687, atomGroup: 8, atomRank: 2)
!2721 = !DILocation(line: 1236, column: 21, scope: !2687, atomGroup: 8, atomRank: 1)
!2722 = !DILocation(line: 1237, column: 9, scope: !2687)
!2723 = !DILocation(line: 1238, column: 5, scope: !2687)
!2724 = !DILocation(line: 1239, column: 9, scope: !2725)
!2725 = distinct !DILexicalBlock(scope: !2688, file: !29, line: 1238, column: 12)
!2726 = !DILocation(line: 1241, column: 10, scope: !2691)
!2727 = !DILocation(line: 1241, column: 10, scope: !2691, atomGroup: 9, atomRank: 2)
!2728 = !DILocation(line: 1241, column: 9, scope: !2691, atomGroup: 9, atomRank: 1)
!2729 = !DILocation(line: 1242, column: 19, scope: !2690, atomGroup: 10, atomRank: 2)
!2730 = !DILocation(line: 0, scope: !2690)
!2731 = !DILocation(line: 1244, column: 42, scope: !2690)
!2732 = !DILocation(line: 1244, column: 16, scope: !2690)
!2733 = !DILocation(line: 1244, column: 49, scope: !2690)
!2734 = !DILocation(line: 1244, column: 13, scope: !2690, atomGroup: 11, atomRank: 2)
!2735 = !DILocation(line: 1245, column: 23, scope: !2736)
!2736 = distinct !DILexicalBlock(scope: !2690, file: !29, line: 1245, column: 13)
!2737 = !DILocation(line: 1245, column: 25, scope: !2736, atomGroup: 12, atomRank: 2)
!2738 = !DILocation(line: 1245, column: 25, scope: !2736, atomGroup: 12, atomRank: 1)
!2739 = !DILocation(line: 1246, column: 25, scope: !2740, atomGroup: 13, atomRank: 1)
!2740 = distinct !DILexicalBlock(scope: !2736, file: !29, line: 1245, column: 32)
!2741 = !DILocation(line: 1247, column: 13, scope: !2740)
!2742 = !DILocation(line: 1248, column: 9, scope: !2740)
!2743 = !DILocation(line: 1249, column: 13, scope: !2744)
!2744 = distinct !DILexicalBlock(scope: !2736, file: !29, line: 1248, column: 16)
!2745 = !DILocation(line: 1252, column: 10, scope: !2694)
!2746 = !DILocation(line: 1252, column: 10, scope: !2694, atomGroup: 14, atomRank: 2)
!2747 = !DILocation(line: 1252, column: 9, scope: !2694, atomGroup: 14, atomRank: 1)
!2748 = !DILocation(line: 1253, column: 22, scope: !2693, atomGroup: 15, atomRank: 2)
!2749 = !DILocation(line: 0, scope: !2693)
!2750 = !DILocation(line: 1255, column: 45, scope: !2693)
!2751 = !DILocation(line: 1255, column: 19, scope: !2693)
!2752 = !DILocation(line: 1255, column: 52, scope: !2693)
!2753 = !DILocation(line: 1255, column: 16, scope: !2693, atomGroup: 16, atomRank: 2)
!2754 = !DILocation(line: 1256, column: 32, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2693, file: !29, line: 1256, column: 13)
!2756 = !DILocation(line: 1256, column: 20, scope: !2755, atomGroup: 17, atomRank: 2)
!2757 = !DILocation(line: 1256, column: 20, scope: !2755, atomGroup: 17, atomRank: 1)
!2758 = !DILocation(line: 1257, column: 25, scope: !2759, atomGroup: 18, atomRank: 1)
!2759 = distinct !DILexicalBlock(scope: !2755, file: !29, line: 1256, column: 35)
!2760 = !DILocation(line: 1258, column: 13, scope: !2759)
!2761 = !DILocation(line: 1259, column: 9, scope: !2759)
!2762 = !DILocation(line: 1260, column: 13, scope: !2763)
!2763 = distinct !DILexicalBlock(scope: !2755, file: !29, line: 1259, column: 16)
!2764 = !DILocation(line: 1263, column: 5, scope: !2679)
!2765 = !DILocation(line: 1264, column: 9, scope: !2697)
!2766 = !DILocation(line: 1264, column: 9, scope: !2697, atomGroup: 19, atomRank: 2)
!2767 = !DILocation(line: 1264, column: 9, scope: !2697, atomGroup: 19, atomRank: 1)
!2768 = !DILocation(line: 1265, column: 63, scope: !2696)
!2769 = !DILocation(line: 1265, column: 79, scope: !2696)
!2770 = !DILocation(line: 1265, column: 65, scope: !2696)
!2771 = !DILocation(line: 1265, column: 96, scope: !2696)
!2772 = !DILocation(line: 1265, column: 82, scope: !2696)
!2773 = !DILocation(line: 1265, column: 26, scope: !2696, atomGroup: 20, atomRank: 2)
!2774 = !DILocation(line: 0, scope: !2696)
!2775 = !DILocation(line: 1266, column: 13, scope: !2776)
!2776 = distinct !DILexicalBlock(scope: !2696, file: !29, line: 1266, column: 13)
!2777 = !DILocation(line: 1266, column: 13, scope: !2776, atomGroup: 21, atomRank: 2)
!2778 = !DILocation(line: 1266, column: 33, scope: !2776, atomGroup: 21, atomRank: 1)
!2779 = !DILocation(line: 1266, column: 37, scope: !2776)
!2780 = !DILocation(line: 1266, column: 37, scope: !2776, atomGroup: 22, atomRank: 2)
!2781 = !DILocation(line: 1266, column: 65, scope: !2776, atomGroup: 22, atomRank: 1)
!2782 = !DILocation(line: 1266, column: 69, scope: !2776)
!2783 = !DILocation(line: 1266, column: 69, scope: !2776, atomGroup: 23, atomRank: 2)
!2784 = !DILocation(line: 1266, column: 94, scope: !2776, atomGroup: 23, atomRank: 1)
!2785 = !DILocation(line: 1266, column: 120, scope: !2776)
!2786 = !DILocation(line: 1266, column: 108, scope: !2776, atomGroup: 24, atomRank: 2)
!2787 = !DILocation(line: 1266, column: 94, scope: !2776, atomGroup: 24, atomRank: 1)
!2788 = !DILocation(line: 1267, column: 25, scope: !2789, atomGroup: 25, atomRank: 1)
!2789 = distinct !DILexicalBlock(scope: !2776, file: !29, line: 1266, column: 123)
!2790 = !DILocation(line: 1268, column: 13, scope: !2789)
!2791 = !DILocation(line: 1269, column: 9, scope: !2789)
!2792 = !DILocation(line: 1270, column: 13, scope: !2700)
!2793 = !DILocation(line: 1270, column: 13, scope: !2700, atomGroup: 26, atomRank: 2)
!2794 = !DILocation(line: 1270, column: 13, scope: !2700, atomGroup: 26, atomRank: 1)
!2795 = !DILocation(line: 1271, column: 24, scope: !2699, atomGroup: 27, atomRank: 2)
!2796 = !DILocation(line: 0, scope: !2699)
!2797 = !DILocation(line: 1273, column: 52, scope: !2699)
!2798 = !DILocation(line: 1273, column: 55, scope: !2699)
!2799 = !DILocation(line: 1273, column: 27, scope: !2699, atomGroup: 28, atomRank: 2)
!2800 = !DILocation(line: 1273, column: 25, scope: !2699, atomGroup: 28, atomRank: 1)
!2801 = !DILocation(line: 1274, column: 52, scope: !2699)
!2802 = !DILocation(line: 1274, column: 27, scope: !2699, atomGroup: 29, atomRank: 2)
!2803 = !DILocation(line: 1274, column: 25, scope: !2699, atomGroup: 29, atomRank: 1)
!2804 = !DILocation(line: 1275, column: 9, scope: !2699)
!2805 = !DILocation(line: 1277, column: 1, scope: !2679, atomGroup: 30, atomRank: 1)
!2806 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !29, file: !29, line: 58, type: !250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2807 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !29, file: !29, line: 59, type: !250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2808 = !DISubprogram(name: "BtlChar_IsDead", scope: !29, file: !29, line: 101, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2809 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !29, file: !29, line: 103, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2810 = !DISubroutineType(types: !2811)
!2811 = !{!22}
!2812 = !DISubprogram(name: "BtlChar_RingOutFallLimit", scope: !29, file: !29, line: 1225, type: !2813, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2813 = !DISubroutineType(types: !2814)
!2814 = !{!25, !25, !22}
!2815 = !DISubprogram(name: "BtlChar_IsFree", scope: !29, file: !29, line: 102, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2816 = !DISubprogram(name: "BtlChar_RingOutIntroHalfWidth", scope: !29, file: !29, line: 1225, type: !1861, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2817 = distinct !DISubprogram(name: "BtlMove_RequestOrbit", scope: !29, file: !29, line: 1280, type: !1377, scopeLine: 1280, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2818, keyInstructions: true)
!2818 = !{!2819, !2820, !2821, !2822}
!2819 = !DILocalVariable(name: "chr", arg: 1, scope: !2817, file: !29, line: 1280, type: !84)
!2820 = !DILocalVariable(name: "near", arg: 2, scope: !2817, file: !29, line: 1280, type: !25)
!2821 = !DILocalVariable(name: "far", arg: 3, scope: !2817, file: !29, line: 1280, type: !25)
!2822 = !DILocalVariable(name: "pose", scope: !2817, file: !29, line: 1281, type: !308)
!2823 = !DILocation(line: 0, scope: !2817)
!2824 = !DILocation(line: 1281, column: 41, scope: !2817, atomGroup: 1, atomRank: 3)
!2825 = !DILocation(line: 1283, column: 9, scope: !2826)
!2826 = distinct !DILexicalBlock(scope: !2817, file: !29, line: 1283, column: 9)
!2827 = !DILocation(line: 1283, column: 9, scope: !2826, atomGroup: 2, atomRank: 2)
!2828 = !DILocation(line: 1283, column: 9, scope: !2826, atomGroup: 2, atomRank: 1)
!2829 = !DILocation(line: 1281, column: 41, scope: !2817, atomGroup: 1, atomRank: 2)
!2830 = !DILocation(line: 1284, column: 9, scope: !2831)
!2831 = distinct !DILexicalBlock(scope: !2826, file: !29, line: 1283, column: 35)
!2832 = !DILocation(line: 1285, column: 15, scope: !2831)
!2833 = !DILocation(line: 1285, column: 25, scope: !2831, atomGroup: 3, atomRank: 1)
!2834 = !DILocation(line: 1286, column: 15, scope: !2831)
!2835 = !DILocation(line: 1286, column: 24, scope: !2831, atomGroup: 4, atomRank: 1)
!2836 = !DILocation(line: 1287, column: 5, scope: !2831)
!2837 = !DILocation(line: 1288, column: 1, scope: !2817, atomGroup: 5, atomRank: 1)
!2838 = distinct !DISubprogram(name: "BtlMove_ApplyOrbit", scope: !29, file: !29, line: 1292, type: !82, scopeLine: 1292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2839, keyInstructions: true)
!2839 = !{!2840, !2841, !2842, !2843, !2844, !2845, !2846, !2847, !2848, !2849, !2850, !2851, !2852, !2853, !2856, !2857, !2858, !2859, !2860, !2861, !2863, !2864}
!2840 = !DILocalVariable(name: "chr", arg: 1, scope: !2838, file: !29, line: 1292, type: !84)
!2841 = !DILocalVariable(name: "cur", scope: !2838, file: !29, line: 1293, type: !11)
!2842 = !DILocalVariable(name: "base", scope: !2838, file: !29, line: 1294, type: !11)
!2843 = !DILocalVariable(name: "opp", scope: !2838, file: !29, line: 1295, type: !11)
!2844 = !DILocalVariable(name: "dBase", scope: !2838, file: !29, line: 1296, type: !11)
!2845 = !DILocalVariable(name: "dCur", scope: !2838, file: !29, line: 1297, type: !11)
!2846 = !DILocalVariable(name: "e", scope: !2838, file: !29, line: 1298, type: !11)
!2847 = !DILocalVariable(name: "s", scope: !2838, file: !29, line: 1299, type: !11)
!2848 = !DILocalVariable(name: "g", scope: !2838, file: !29, line: 1300, type: !11)
!2849 = !DILocalVariable(name: "ang", scope: !2838, file: !29, line: 1301, type: !11)
!2850 = !DILocalVariable(name: "pose", scope: !2838, file: !29, line: 1302, type: !308)
!2851 = !DILocalVariable(name: "near", scope: !2838, file: !29, line: 1303, type: !25)
!2852 = !DILocalVariable(name: "far", scope: !2838, file: !29, line: 1304, type: !25)
!2853 = !DILocalVariable(name: "w", scope: !2854, file: !29, line: 1307, type: !25)
!2854 = distinct !DILexicalBlock(scope: !2855, file: !29, line: 1306, column: 66)
!2855 = distinct !DILexicalBlock(scope: !2838, file: !29, line: 1306, column: 9)
!2856 = !DILocalVariable(name: "lenBase", scope: !2854, file: !29, line: 1308, type: !25)
!2857 = !DILocalVariable(name: "len", scope: !2854, file: !29, line: 1309, type: !25)
!2858 = !DILocalVariable(name: "lenE", scope: !2854, file: !29, line: 1310, type: !25)
!2859 = !DILocalVariable(name: "c", scope: !2854, file: !29, line: 1311, type: !25)
!2860 = !DILocalVariable(name: "a", scope: !2854, file: !29, line: 1312, type: !25)
!2861 = !DILocalVariable(name: "__r2l62", scope: !2862, file: !29, line: 1333, type: !16)
!2862 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1333, column: 10)
!2863 = !DILocalVariable(name: "__r2l63", scope: !2862, file: !29, line: 1333, type: !320)
!2864 = !DILocalVariable(name: "__r2l64", scope: !2862, file: !29, line: 1333, type: !320)
!2865 = distinct !DIAssignID()
!2866 = !DILocation(line: 0, scope: !2838)
!2867 = distinct !DIAssignID()
!2868 = distinct !DIAssignID()
!2869 = distinct !DIAssignID()
!2870 = distinct !DIAssignID()
!2871 = distinct !DIAssignID()
!2872 = distinct !DIAssignID()
!2873 = distinct !DIAssignID()
!2874 = distinct !DIAssignID()
!2875 = !DILocation(line: 1293, column: 5, scope: !2838)
!2876 = !DILocation(line: 1294, column: 5, scope: !2838)
!2877 = !DILocation(line: 1295, column: 5, scope: !2838)
!2878 = !DILocation(line: 1296, column: 5, scope: !2838)
!2879 = !DILocation(line: 1297, column: 5, scope: !2838)
!2880 = !DILocation(line: 1298, column: 5, scope: !2838)
!2881 = !DILocation(line: 1299, column: 5, scope: !2838)
!2882 = !DILocation(line: 1300, column: 5, scope: !2838)
!2883 = !DILocation(line: 1301, column: 5, scope: !2838)
!2884 = !DILocation(line: 1302, column: 41, scope: !2838, atomGroup: 1, atomRank: 3)
!2885 = !DILocation(line: 1302, column: 41, scope: !2838, atomGroup: 1, atomRank: 2)
!2886 = !DILocation(line: 1303, column: 22, scope: !2838)
!2887 = !DILocation(line: 1303, column: 22, scope: !2838, atomGroup: 2, atomRank: 2)
!2888 = !DILocation(line: 1304, column: 21, scope: !2838)
!2889 = !DILocation(line: 1304, column: 21, scope: !2838, atomGroup: 3, atomRank: 2)
!2890 = !DILocation(line: 1306, column: 9, scope: !2855)
!2891 = !DILocation(line: 1306, column: 9, scope: !2855, atomGroup: 4, atomRank: 2)
!2892 = !DILocation(line: 1306, column: 34, scope: !2855, atomGroup: 4, atomRank: 1)
!2893 = !DILocation(line: 1306, column: 37, scope: !2855)
!2894 = !DILocation(line: 1306, column: 37, scope: !2855, atomGroup: 5, atomRank: 2)
!2895 = !DILocation(line: 1306, column: 34, scope: !2855, atomGroup: 5, atomRank: 1)
!2896 = !DILocation(line: 1314, column: 9, scope: !2854)
!2897 = !DILocation(line: 0, scope: !2854)
!2898 = !DILocation(line: 1316, column: 9, scope: !2854)
!2899 = !DILocation(line: 1317, column: 9, scope: !2854)
!2900 = !DILocation(line: 1318, column: 9, scope: !2854)
!2901 = !DILocation(line: 1319, column: 15, scope: !2854)
!2902 = !DILocation(line: 1319, column: 17, scope: !2854, atomGroup: 7, atomRank: 1)
!2903 = distinct !DIAssignID()
!2904 = !DILocation(line: 1320, column: 9, scope: !2854)
!2905 = !DILocation(line: 1321, column: 14, scope: !2854)
!2906 = !DILocation(line: 1321, column: 16, scope: !2854, atomGroup: 8, atomRank: 1)
!2907 = distinct !DIAssignID()
!2908 = !DILocation(line: 1322, column: 19, scope: !2854, atomGroup: 9, atomRank: 2)
!2909 = !DILocation(line: 1323, column: 15, scope: !2854, atomGroup: 10, atomRank: 2)
!2910 = !DILocation(line: 1324, column: 19, scope: !2911, atomGroup: 11, atomRank: 2)
!2911 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1324, column: 13)
!2912 = !DILocation(line: 1324, column: 13, scope: !2911, atomGroup: 11, atomRank: 1)
!2913 = !DILocation(line: 1325, column: 24, scope: !2914, atomGroup: 12, atomRank: 2)
!2914 = distinct !DILexicalBlock(scope: !2915, file: !29, line: 1325, column: 17)
!2915 = distinct !DILexicalBlock(scope: !2911, file: !29, line: 1324, column: 27)
!2916 = !DILocation(line: 1325, column: 17, scope: !2914, atomGroup: 12, atomRank: 1)
!2917 = !DILocation(line: 1328, column: 22, scope: !2915)
!2918 = !DILocation(line: 1328, column: 37, scope: !2915)
!2919 = !DILocation(line: 1328, column: 30, scope: !2915, atomGroup: 14, atomRank: 2)
!2920 = !DILocation(line: 1329, column: 9, scope: !2915)
!2921 = !DILocation(line: 1330, column: 21, scope: !2922, atomGroup: 15, atomRank: 2)
!2922 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1330, column: 13)
!2923 = !DILocation(line: 1330, column: 21, scope: !2922, atomGroup: 15, atomRank: 1)
!2924 = !DILocation(line: 1333, column: 51, scope: !2862)
!2925 = !DILocation(line: 1333, column: 86, scope: !2862)
!2926 = !DILocation(line: 1333, column: 75, scope: !2862)
!2927 = !DILocation(line: 1333, column: 49, scope: !2862, atomGroup: 17, atomRank: 2)
!2928 = !DILocation(line: 0, scope: !2862)
!2929 = !DILocation(line: 1333, column: 159, scope: !2862)
!2930 = !DILocation(line: 1334, column: 9, scope: !2854)
!2931 = !DILocation(line: 1335, column: 16, scope: !2854, atomGroup: 20, atomRank: 2)
!2932 = !DILocation(line: 1336, column: 18, scope: !2933, atomGroup: 21, atomRank: 2)
!2933 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1336, column: 13)
!2934 = !DILocation(line: 1336, column: 18, scope: !2933, atomGroup: 21, atomRank: 1)
!2935 = !DILocation(line: 1339, column: 34, scope: !2854)
!2936 = !DILocation(line: 1339, column: 45, scope: !2854)
!2937 = !DILocation(line: 1339, column: 52, scope: !2854)
!2938 = !DILocation(line: 1339, column: 9, scope: !2854)
!2939 = !DILocation(line: 1340, column: 9, scope: !2854)
!2940 = !DILocation(line: 1341, column: 13, scope: !2854)
!2941 = !DILocation(line: 1341, column: 45, scope: !2854)
!2942 = !DILocation(line: 1341, column: 34, scope: !2854, atomGroup: 23, atomRank: 2)
!2943 = !DILocation(line: 1342, column: 27, scope: !2944, atomGroup: 24, atomRank: 2)
!2944 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1342, column: 13)
!2945 = !DILocation(line: 1342, column: 27, scope: !2944, atomGroup: 24, atomRank: 1)
!2946 = !DILocation(line: 1345, column: 13, scope: !2854, atomGroup: 26, atomRank: 2)
!2947 = !DILocation(line: 1346, column: 15, scope: !2948, atomGroup: 27, atomRank: 2)
!2948 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1346, column: 13)
!2949 = !DILocation(line: 1346, column: 15, scope: !2948, atomGroup: 27, atomRank: 1)
!2950 = !DILocation(line: 1347, column: 19, scope: !2951, atomGroup: 28, atomRank: 2)
!2951 = distinct !DILexicalBlock(scope: !2948, file: !29, line: 1346, column: 32)
!2952 = !DILocation(line: 1348, column: 13, scope: !2951)
!2953 = !DILocation(line: 1349, column: 9, scope: !2951)
!2954 = !DILocation(line: 1350, column: 19, scope: !2955)
!2955 = distinct !DILexicalBlock(scope: !2854, file: !29, line: 1350, column: 13)
!2956 = !DILocation(line: 1350, column: 25, scope: !2955)
!2957 = !DILocation(line: 1350, column: 21, scope: !2955)
!2958 = !DILocation(line: 1350, column: 35, scope: !2955)
!2959 = !DILocation(line: 1350, column: 41, scope: !2955)
!2960 = !DILocation(line: 1350, column: 37, scope: !2955)
!2961 = !DILocation(line: 1350, column: 43, scope: !2955, atomGroup: 29, atomRank: 2)
!2962 = !DILocation(line: 1350, column: 43, scope: !2955, atomGroup: 29, atomRank: 1)
!2963 = !DILocation(line: 1353, column: 9, scope: !2854)
!2964 = !DILocation(line: 1354, column: 33, scope: !2854)
!2965 = !DILocation(line: 1354, column: 26, scope: !2854)
!2966 = !DILocation(line: 1354, column: 9, scope: !2854)
!2967 = !DILocation(line: 1355, column: 51, scope: !2854)
!2968 = !DILocation(line: 1355, column: 53, scope: !2854)
!2969 = !DILocation(line: 1355, column: 23, scope: !2854, atomGroup: 31, atomRank: 2)
!2970 = !DILocation(line: 1355, column: 21, scope: !2854, atomGroup: 31, atomRank: 1)
!2971 = !DILocation(line: 1356, column: 45, scope: !2854)
!2972 = !DILocation(line: 1356, column: 49, scope: !2854)
!2973 = !DILocation(line: 1356, column: 21, scope: !2854, atomGroup: 32, atomRank: 2)
!2974 = !DILocation(line: 1356, column: 19, scope: !2854, atomGroup: 32, atomRank: 1)
!2975 = !DILocation(line: 1358, column: 1, scope: !2838)
!2976 = !DILocation(line: 1358, column: 1, scope: !2838, atomGroup: 33, atomRank: 1)
!2977 = !DISubprogram(name: "BtlChar_GetSnapPos", scope: !29, file: !29, line: 93, type: !2978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2978 = !DISubroutineType(types: !2979)
!2979 = !{null, !84, !320, !22}
!2980 = !DISubprogram(name: "Mathf_Acos", scope: !29, file: !29, line: 47, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2981 = !DISubprogram(name: "Vec4_RotateEuler", scope: !29, file: !29, line: 43, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2982 = distinct !DISubprogram(name: "BtlMove_PushOut", scope: !29, file: !29, line: 1470, type: !546, scopeLine: 1470, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2983, keyInstructions: true)
!2983 = !{!2984, !2985, !2986, !2987, !2988, !2991, !2992, !2993, !2994, !2995, !2996, !2997, !2998, !2999}
!2984 = !DILocalVariable(name: "chr", arg: 1, scope: !2982, file: !29, line: 1470, type: !84)
!2985 = !DILocalVariable(name: "result", scope: !2982, file: !29, line: 1473, type: !24)
!2986 = !DILocalVariable(name: "i", scope: !2982, file: !29, line: 1473, type: !24)
!2987 = !DILocalVariable(name: "count", scope: !2982, file: !29, line: 1473, type: !24)
!2988 = !DILocalVariable(name: "other", scope: !2989, file: !29, line: 1477, type: !650)
!2989 = distinct !DILexicalBlock(scope: !2990, file: !29, line: 1476, column: 28)
!2990 = distinct !DILexicalBlock(scope: !2982, file: !29, line: 1476, column: 2)
!2991 = !DILocalVariable(name: "p", scope: !2989, file: !29, line: 1477, type: !308)
!2992 = !DILocalVariable(name: "q", scope: !2989, file: !29, line: 1477, type: !308)
!2993 = !DILocalVariable(name: "a", scope: !2989, file: !29, line: 1477, type: !11)
!2994 = !DILocalVariable(name: "b", scope: !2989, file: !29, line: 1477, type: !11)
!2995 = !DILocalVariable(name: "x", scope: !2989, file: !29, line: 1477, type: !16)
!2996 = !DILocalVariable(name: "z", scope: !2989, file: !29, line: 1477, type: !16)
!2997 = !DILocalVariable(name: "h0", scope: !2989, file: !29, line: 1477, type: !16)
!2998 = !DILocalVariable(name: "h1", scope: !2989, file: !29, line: 1477, type: !16)
!2999 = !DILocalVariable(name: "r", scope: !2989, file: !29, line: 1477, type: !16)
!3000 = distinct !DIAssignID()
!3001 = !DILocalVariable(name: "base", scope: !3002, file: !29, line: 1367, type: !11)
!3002 = distinct !DISubprogram(name: "Port_StockPushOut", scope: !29, file: !29, line: 1363, type: !546, scopeLine: 1363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3003, keyInstructions: true)
!3003 = !{!3004, !3001, !3005, !3006, !3007, !3008, !3009, !3010, !3014, !3015, !3016, !3017, !3018, !3019, !3020, !3021, !3022, !3023, !3024, !3025, !3026, !3027}
!3004 = !DILocalVariable(name: "chr", arg: 1, scope: !3002, file: !29, line: 1363, type: !84)
!3005 = !DILocalVariable(name: "d", scope: !3002, file: !29, line: 1368, type: !11)
!3006 = !DILocalVariable(name: "n", scope: !3002, file: !29, line: 1369, type: !11)
!3007 = !DILocalVariable(name: "plane", scope: !3002, file: !29, line: 1370, type: !11)
!3008 = !DILocalVariable(name: "own0", scope: !3002, file: !29, line: 1371, type: !11)
!3009 = !DILocalVariable(name: "opp0", scope: !3002, file: !29, line: 1372, type: !11)
!3010 = !DILocalVariable(name: "h", scope: !3002, file: !29, line: 1373, type: !3011)
!3011 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 64, elements: !3012)
!3012 = !{!3013}
!3013 = !DISubrange(count: 2)
!3014 = !DILocalVariable(name: "oppMove", scope: !3002, file: !29, line: 1374, type: !11)
!3015 = !DILocalVariable(name: "oppA", scope: !3002, file: !29, line: 1375, type: !11)
!3016 = !DILocalVariable(name: "oppB", scope: !3002, file: !29, line: 1376, type: !11)
!3017 = !DILocalVariable(name: "move", scope: !3002, file: !29, line: 1377, type: !11)
!3018 = !DILocalVariable(name: "rel", scope: !3002, file: !29, line: 1378, type: !11)
!3019 = !DILocalVariable(name: "oppC", scope: !3002, file: !29, line: 1379, type: !11)
!3020 = !DILocalVariable(name: "push", scope: !3002, file: !29, line: 1380, type: !11)
!3021 = !DILocalVariable(name: "pose", scope: !3002, file: !29, line: 1381, type: !308)
!3022 = !DILocalVariable(name: "checkHeight", scope: !3002, file: !29, line: 1382, type: !22)
!3023 = !DILocalVariable(name: "len", scope: !3002, file: !29, line: 1383, type: !25)
!3024 = !DILocalVariable(name: "inv", scope: !3002, file: !29, line: 1384, type: !25)
!3025 = !DILocalVariable(name: "sum", scope: !3002, file: !29, line: 1385, type: !25)
!3026 = !DILocalVariable(name: "ratio", scope: !3002, file: !29, line: 1386, type: !25)
!3027 = !DILocalVariable(name: "depth", scope: !3002, file: !29, line: 1387, type: !25)
!3028 = !DILocation(line: 0, scope: !3002, inlinedAt: !3029)
!3029 = distinct !DILocation(line: 1473, column: 48, scope: !2982)
!3030 = distinct !DIAssignID()
!3031 = distinct !DIAssignID()
!3032 = distinct !DIAssignID()
!3033 = distinct !DIAssignID()
!3034 = distinct !DIAssignID()
!3035 = distinct !DIAssignID()
!3036 = distinct !DIAssignID()
!3037 = distinct !DIAssignID()
!3038 = distinct !DIAssignID()
!3039 = distinct !DIAssignID()
!3040 = distinct !DIAssignID()
!3041 = distinct !DIAssignID()
!3042 = distinct !DIAssignID()
!3043 = !DILocation(line: 0, scope: !2989)
!3044 = distinct !DIAssignID()
!3045 = distinct !DIAssignID()
!3046 = distinct !DIAssignID()
!3047 = !DILocation(line: 0, scope: !2982)
!3048 = !DILocation(line: 1367, column: 5, scope: !3002, inlinedAt: !3029)
!3049 = !DILocation(line: 1368, column: 5, scope: !3002, inlinedAt: !3029)
!3050 = !DILocation(line: 1369, column: 5, scope: !3002, inlinedAt: !3029)
!3051 = !DILocation(line: 1370, column: 5, scope: !3002, inlinedAt: !3029)
!3052 = !DILocation(line: 1371, column: 5, scope: !3002, inlinedAt: !3029)
!3053 = !DILocation(line: 1372, column: 5, scope: !3002, inlinedAt: !3029)
!3054 = !DILocation(line: 1374, column: 5, scope: !3002, inlinedAt: !3029)
!3055 = !DILocation(line: 1375, column: 5, scope: !3002, inlinedAt: !3029)
!3056 = !DILocation(line: 1376, column: 5, scope: !3002, inlinedAt: !3029)
!3057 = !DILocation(line: 1377, column: 5, scope: !3002, inlinedAt: !3029)
!3058 = !DILocation(line: 1378, column: 5, scope: !3002, inlinedAt: !3029)
!3059 = !DILocation(line: 1379, column: 5, scope: !3002, inlinedAt: !3029)
!3060 = !DILocation(line: 1380, column: 5, scope: !3002, inlinedAt: !3029)
!3061 = !DILocation(line: 1381, column: 41, scope: !3002, inlinedAt: !3029, atomGroup: 1, atomRank: 3)
!3062 = !DILocation(line: 1389, column: 9, scope: !3063, inlinedAt: !3029)
!3063 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1389, column: 9)
!3064 = !DILocation(line: 1389, column: 9, scope: !3063, inlinedAt: !3029, atomGroup: 2, atomRank: 2)
!3065 = !DILocation(line: 1389, column: 9, scope: !3063, inlinedAt: !3029, atomGroup: 2, atomRank: 1)
!3066 = !DILocation(line: 1392, column: 9, scope: !3067, inlinedAt: !3029)
!3067 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1392, column: 9)
!3068 = !DILocation(line: 1392, column: 9, scope: !3067, inlinedAt: !3029, atomGroup: 4, atomRank: 2)
!3069 = !DILocation(line: 1392, column: 9, scope: !3067, inlinedAt: !3029, atomGroup: 4, atomRank: 1)
!3070 = !DILocation(line: 1395, column: 20, scope: !3002, inlinedAt: !3029)
!3071 = !DILocation(line: 1395, column: 19, scope: !3002, inlinedAt: !3029)
!3072 = !DILocation(line: 1396, column: 9, scope: !3073, inlinedAt: !3029)
!3073 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1396, column: 9)
!3074 = !DILocation(line: 1396, column: 9, scope: !3073, inlinedAt: !3029, atomGroup: 7, atomRank: 2)
!3075 = !DILocation(line: 1399, column: 9, scope: !3076, inlinedAt: !3029)
!3076 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1399, column: 9)
!3077 = !DILocation(line: 1399, column: 9, scope: !3076, inlinedAt: !3029, atomGroup: 9, atomRank: 2)
!3078 = !DILocation(line: 1399, column: 9, scope: !3076, inlinedAt: !3029, atomGroup: 9, atomRank: 1)
!3079 = !DILocation(line: 1402, column: 5, scope: !3002, inlinedAt: !3029)
!3080 = !DILocation(line: 1403, column: 5, scope: !3002, inlinedAt: !3029)
!3081 = !DILocation(line: 1404, column: 5, scope: !3002, inlinedAt: !3029)
!3082 = !DILocation(line: 1405, column: 9, scope: !3083, inlinedAt: !3029, atomGroup: 11, atomRank: 1)
!3083 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1405, column: 9)
!3084 = !DILocation(line: 1406, column: 42, scope: !3085, inlinedAt: !3029)
!3085 = distinct !DILexicalBlock(scope: !3083, file: !29, line: 1405, column: 22)
!3086 = !DILocation(line: 1406, column: 16, scope: !3085, inlinedAt: !3029, atomGroup: 12, atomRank: 2)
!3087 = !DILocation(line: 1407, column: 16, scope: !3085, inlinedAt: !3029, atomGroup: 13, atomRank: 2)
!3088 = !DILocation(line: 1408, column: 15, scope: !3089, inlinedAt: !3029)
!3089 = distinct !DILexicalBlock(scope: !3085, file: !29, line: 1408, column: 13)
!3090 = !DILocation(line: 1408, column: 19, scope: !3089, inlinedAt: !3029)
!3091 = !DILocation(line: 1408, column: 17, scope: !3089, inlinedAt: !3029, atomGroup: 14, atomRank: 2)
!3092 = !DILocation(line: 1408, column: 25, scope: !3089, inlinedAt: !3029, atomGroup: 14, atomRank: 1)
!3093 = !DILocation(line: 1412, column: 5, scope: !3002, inlinedAt: !3029)
!3094 = !DILocation(line: 1413, column: 7, scope: !3002, inlinedAt: !3029)
!3095 = !DILocation(line: 1413, column: 9, scope: !3002, inlinedAt: !3029, atomGroup: 17, atomRank: 1)
!3096 = distinct !DIAssignID()
!3097 = !DILocation(line: 1414, column: 11, scope: !3002, inlinedAt: !3029, atomGroup: 18, atomRank: 2)
!3098 = !DILocation(line: 1415, column: 13, scope: !3099, inlinedAt: !3029, atomGroup: 19, atomRank: 2)
!3099 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1415, column: 9)
!3100 = !DILocation(line: 1415, column: 13, scope: !3099, inlinedAt: !3029, atomGroup: 19, atomRank: 1)
!3101 = !DILocation(line: 1418, column: 25, scope: !3002, inlinedAt: !3029, atomGroup: 21, atomRank: 2)
!3102 = !DILocation(line: 1419, column: 9, scope: !3002, inlinedAt: !3029)
!3103 = !DILocation(line: 1419, column: 9, scope: !3002, inlinedAt: !3029, atomGroup: 22, atomRank: 2)
!3104 = !DILocation(line: 1419, column: 9, scope: !3002, inlinedAt: !3029, atomGroup: 22, atomRank: 1)
!3105 = distinct !DIAssignID()
!3106 = !DILocation(line: 1420, column: 7, scope: !3002, inlinedAt: !3029)
!3107 = !DILocation(line: 1420, column: 9, scope: !3002, inlinedAt: !3029)
!3108 = !DILocation(line: 1420, column: 9, scope: !3002, inlinedAt: !3029, atomGroup: 23, atomRank: 2)
!3109 = !DILocation(line: 1420, column: 9, scope: !3002, inlinedAt: !3029, atomGroup: 23, atomRank: 1)
!3110 = distinct !DIAssignID()
!3111 = !DILocation(line: 1421, column: 5, scope: !3002, inlinedAt: !3029)
!3112 = !DILocation(line: 1422, column: 5, scope: !3002, inlinedAt: !3029)
!3113 = !DILocation(line: 1423, column: 5, scope: !3002, inlinedAt: !3029)
!3114 = !DILocation(line: 1424, column: 13, scope: !3002, inlinedAt: !3029)
!3115 = !DILocation(line: 1424, column: 15, scope: !3002, inlinedAt: !3029, atomGroup: 24, atomRank: 1)
!3116 = distinct !DIAssignID()
!3117 = !DILocation(line: 1425, column: 9, scope: !3118, inlinedAt: !3029)
!3118 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1425, column: 9)
!3119 = !DILocation(line: 1425, column: 32, scope: !3118, inlinedAt: !3029, atomGroup: 25, atomRank: 2)
!3120 = !DILocation(line: 0, scope: !3118, inlinedAt: !3029)
!3121 = !DILocation(line: 1430, column: 18, scope: !3002, inlinedAt: !3029)
!3122 = !DILocation(line: 1430, column: 15, scope: !3002, inlinedAt: !3029, atomGroup: 26, atomRank: 2)
!3123 = !DILocation(line: 1430, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 26, atomRank: 1)
!3124 = distinct !DIAssignID()
!3125 = !DILocation(line: 1431, column: 11, scope: !3002, inlinedAt: !3029)
!3126 = !DILocation(line: 1431, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 27, atomRank: 1)
!3127 = distinct !DIAssignID()
!3128 = !DILocation(line: 1432, column: 18, scope: !3002, inlinedAt: !3029)
!3129 = !DILocation(line: 1432, column: 15, scope: !3002, inlinedAt: !3029, atomGroup: 28, atomRank: 2)
!3130 = !DILocation(line: 1432, column: 11, scope: !3002, inlinedAt: !3029)
!3131 = !DILocation(line: 1432, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 28, atomRank: 1)
!3132 = distinct !DIAssignID()
!3133 = !DILocation(line: 1433, column: 16, scope: !3002, inlinedAt: !3029)
!3134 = !DILocation(line: 1433, column: 15, scope: !3002, inlinedAt: !3029, atomGroup: 29, atomRank: 2)
!3135 = !DILocation(line: 1433, column: 11, scope: !3002, inlinedAt: !3029)
!3136 = !DILocation(line: 1433, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 29, atomRank: 1)
!3137 = distinct !DIAssignID()
!3138 = !DILocation(line: 1434, column: 42, scope: !3002, inlinedAt: !3029)
!3139 = !DILocation(line: 1434, column: 16, scope: !3002, inlinedAt: !3029)
!3140 = !DILocation(line: 1434, column: 13, scope: !3002, inlinedAt: !3029)
!3141 = !DILocation(line: 1434, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 30, atomRank: 2)
!3142 = !DILocation(line: 1434, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 30, atomRank: 1)
!3143 = distinct !DIAssignID()
!3144 = !DILocation(line: 1435, column: 16, scope: !3002, inlinedAt: !3029)
!3145 = !DILocation(line: 1435, column: 13, scope: !3002, inlinedAt: !3029)
!3146 = !DILocation(line: 1435, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 31, atomRank: 2)
!3147 = !DILocation(line: 1435, column: 13, scope: !3002, inlinedAt: !3029, atomGroup: 31, atomRank: 1)
!3148 = distinct !DIAssignID()
!3149 = !DILocation(line: 1436, column: 5, scope: !3002, inlinedAt: !3029)
!3150 = !DILocation(line: 1437, column: 5, scope: !3002, inlinedAt: !3029)
!3151 = !DILocation(line: 1438, column: 5, scope: !3002, inlinedAt: !3029)
!3152 = !DILocation(line: 1439, column: 10, scope: !3002, inlinedAt: !3029)
!3153 = !DILocation(line: 1439, column: 12, scope: !3002, inlinedAt: !3029, atomGroup: 32, atomRank: 1)
!3154 = distinct !DIAssignID()
!3155 = !DILocation(line: 1440, column: 9, scope: !3002, inlinedAt: !3029)
!3156 = !DILocation(line: 1440, column: 11, scope: !3002, inlinedAt: !3029, atomGroup: 33, atomRank: 1)
!3157 = distinct !DIAssignID()
!3158 = !DILocation(line: 1441, column: 12, scope: !3002, inlinedAt: !3029, atomGroup: 34, atomRank: 2)
!3159 = !DILocation(line: 1442, column: 13, scope: !3002, inlinedAt: !3029)
!3160 = !DILocation(line: 1442, column: 12, scope: !3002, inlinedAt: !3029, atomGroup: 35, atomRank: 2)
!3161 = !DILocation(line: 1443, column: 14, scope: !3162, inlinedAt: !3029, atomGroup: 36, atomRank: 2)
!3162 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1443, column: 9)
!3163 = !DILocation(line: 1443, column: 14, scope: !3162, inlinedAt: !3029, atomGroup: 36, atomRank: 1)
!3164 = !DILocation(line: 1446, column: 14, scope: !3165, inlinedAt: !3029, atomGroup: 38, atomRank: 2)
!3165 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1446, column: 9)
!3166 = !DILocation(line: 1446, column: 14, scope: !3165, inlinedAt: !3029, atomGroup: 38, atomRank: 1)
!3167 = !DILocation(line: 1449, column: 16, scope: !3002, inlinedAt: !3029, atomGroup: 40, atomRank: 2)
!3168 = !DILocation(line: 1450, column: 13, scope: !3169, inlinedAt: !3029, atomGroup: 41, atomRank: 2)
!3169 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1450, column: 9)
!3170 = !DILocation(line: 1450, column: 13, scope: !3169, inlinedAt: !3029, atomGroup: 41, atomRank: 1)
!3171 = !DILocation(line: 1455, column: 14, scope: !3002, inlinedAt: !3029)
!3172 = !DILocation(line: 1455, column: 51, scope: !3002, inlinedAt: !3029)
!3173 = !DILocation(line: 1455, column: 43, scope: !3002, inlinedAt: !3029)
!3174 = !DILocation(line: 1455, column: 53, scope: !3002, inlinedAt: !3029)
!3175 = !DILocation(line: 1455, column: 61, scope: !3002, inlinedAt: !3029)
!3176 = !DILocation(line: 1455, column: 69, scope: !3002, inlinedAt: !3029, atomGroup: 44, atomRank: 2)
!3177 = !DILocation(line: 1456, column: 15, scope: !3178, inlinedAt: !3029, atomGroup: 45, atomRank: 2)
!3178 = distinct !DILexicalBlock(scope: !3002, file: !29, line: 1456, column: 9)
!3179 = !DILocation(line: 1456, column: 15, scope: !3178, inlinedAt: !3029, atomGroup: 45, atomRank: 1)
!3180 = !DILocation(line: 1457, column: 9, scope: !3181, inlinedAt: !3029)
!3181 = distinct !DILexicalBlock(scope: !3178, file: !29, line: 1456, column: 25)
!3182 = !DILocation(line: 1458, column: 9, scope: !3181, inlinedAt: !3029)
!3183 = !DILocation(line: 1459, column: 9, scope: !3181, inlinedAt: !3029)
!3184 = !DILocation(line: 1460, column: 13, scope: !3185, inlinedAt: !3029, atomGroup: 46, atomRank: 1)
!3185 = distinct !DILexicalBlock(scope: !3181, file: !29, line: 1460, column: 13)
!3186 = !DILocation(line: 1461, column: 13, scope: !3187, inlinedAt: !3029)
!3187 = distinct !DILexicalBlock(scope: !3185, file: !29, line: 1460, column: 26)
!3188 = !DILocation(line: 1462, column: 9, scope: !3187, inlinedAt: !3029)
!3189 = !DILocation(line: 1466, column: 1, scope: !3002, inlinedAt: !3029)
!3190 = !DILocation(line: 1473, column: 79, scope: !2982, atomGroup: 2, atomRank: 2)
!3191 = !DILocation(line: 1474, column: 5, scope: !3192)
!3192 = distinct !DILexicalBlock(scope: !2982, file: !29, line: 1474, column: 5)
!3193 = !DILocation(line: 1474, column: 5, scope: !3192, atomGroup: 3, atomRank: 2)
!3194 = !DILocation(line: 1474, column: 21, scope: !3192, atomGroup: 3, atomRank: 1)
!3195 = !DILocation(line: 1474, column: 23, scope: !3192)
!3196 = !DILocation(line: 1474, column: 23, scope: !3192, atomGroup: 4, atomRank: 2)
!3197 = !DILocation(line: 1474, column: 46, scope: !3192, atomGroup: 4, atomRank: 1)
!3198 = !DILocation(line: 1474, column: 48, scope: !3192)
!3199 = !DILocation(line: 1474, column: 48, scope: !3192, atomGroup: 5, atomRank: 2)
!3200 = !DILocation(line: 1474, column: 67, scope: !3192, atomGroup: 5, atomRank: 1)
!3201 = !DILocation(line: 1474, column: 69, scope: !3192)
!3202 = !DILocation(line: 1474, column: 69, scope: !3192, atomGroup: 6, atomRank: 2)
!3203 = !DILocation(line: 1474, column: 90, scope: !3192, atomGroup: 6, atomRank: 1)
!3204 = !DILocation(line: 1474, column: 112, scope: !3192)
!3205 = !DILocation(line: 1474, column: 92, scope: !3192)
!3206 = !DILocation(line: 1474, column: 92, scope: !3192, atomGroup: 7, atomRank: 2)
!3207 = !DILocation(line: 1474, column: 119, scope: !3192, atomGroup: 7, atomRank: 1)
!3208 = !DILocation(line: 1475, column: 31, scope: !3192)
!3209 = !DILocation(line: 1475, column: 5, scope: !3192)
!3210 = !DILocation(line: 1475, column: 38, scope: !3192, atomGroup: 8, atomRank: 2)
!3211 = !DILocation(line: 1475, column: 41, scope: !3192, atomGroup: 8, atomRank: 1)
!3212 = !DILocation(line: 1475, column: 43, scope: !3192)
!3213 = !DILocation(line: 1475, column: 43, scope: !3192, atomGroup: 9, atomRank: 2)
!3214 = !DILocation(line: 1475, column: 69, scope: !3192, atomGroup: 9, atomRank: 1)
!3215 = !DILocation(line: 1475, column: 71, scope: !3192)
!3216 = !DILocation(line: 1475, column: 71, scope: !3192, atomGroup: 10, atomRank: 2)
!3217 = !DILocation(line: 1475, column: 69, scope: !3192, atomGroup: 10, atomRank: 1)
!3218 = !DILocation(line: 1476, column: 2, scope: !2982)
!3219 = !DILocation(line: 1476, column: 17, scope: !2990, atomGroup: 99, atomRank: 1)
!3220 = !DILocation(line: 1476, column: 2, scope: !2982, atomGroup: 100, atomRank: 1)
!3221 = !DILocation(line: 1477, column: 85, scope: !2989)
!3222 = !DILocation(line: 1477, column: 94, scope: !2989)
!3223 = !DILocation(line: 1478, column: 14, scope: !3224)
!3224 = distinct !DILexicalBlock(scope: !2989, file: !29, line: 1478, column: 6)
!3225 = !DILocation(line: 1478, column: 7, scope: !3224, atomGroup: 15, atomRank: 2)
!3226 = !DILocation(line: 1478, column: 7, scope: !3224, atomGroup: 15, atomRank: 1)
!3227 = !DILocation(line: 1478, column: 36, scope: !2989, atomGroup: 17, atomRank: 3)
!3228 = !DILocation(line: 1478, column: 36, scope: !2989, atomGroup: 17, atomRank: 2)
!3229 = !DILocation(line: 1479, column: 7, scope: !3230, atomGroup: 18, atomRank: 2)
!3230 = distinct !DILexicalBlock(scope: !2989, file: !29, line: 1479, column: 6)
!3231 = !DILocation(line: 1479, column: 12, scope: !3230, atomGroup: 18, atomRank: 1)
!3232 = !DILocation(line: 1479, column: 14, scope: !3230)
!3233 = !DILocation(line: 1479, column: 37, scope: !3230, atomGroup: 19, atomRank: 2)
!3234 = !DILocation(line: 1479, column: 40, scope: !3230, atomGroup: 19, atomRank: 1)
!3235 = !DILocation(line: 1479, column: 42, scope: !3230)
!3236 = !DILocation(line: 1479, column: 42, scope: !3230, atomGroup: 20, atomRank: 2)
!3237 = !DILocation(line: 1479, column: 63, scope: !3230, atomGroup: 20, atomRank: 1)
!3238 = !DILocation(line: 1479, column: 65, scope: !3230)
!3239 = !DILocation(line: 1479, column: 65, scope: !3230, atomGroup: 21, atomRank: 2)
!3240 = !DILocation(line: 1479, column: 88, scope: !3230, atomGroup: 21, atomRank: 1)
!3241 = !DILocation(line: 1480, column: 6, scope: !3230)
!3242 = !DILocation(line: 1480, column: 6, scope: !3230, atomGroup: 22, atomRank: 2)
!3243 = !DILocation(line: 1480, column: 23, scope: !3230, atomGroup: 22, atomRank: 1)
!3244 = !DILocation(line: 1480, column: 25, scope: !3230)
!3245 = !DILocation(line: 1480, column: 48, scope: !3230, atomGroup: 23, atomRank: 2)
!3246 = !DILocation(line: 1480, column: 51, scope: !3230, atomGroup: 23, atomRank: 1)
!3247 = !DILocation(line: 1480, column: 53, scope: !3230)
!3248 = !DILocation(line: 1480, column: 53, scope: !3230, atomGroup: 24, atomRank: 2)
!3249 = !DILocation(line: 1480, column: 81, scope: !3230, atomGroup: 24, atomRank: 1)
!3250 = !DILocation(line: 1480, column: 83, scope: !3230)
!3251 = !DILocation(line: 1480, column: 83, scope: !3230, atomGroup: 25, atomRank: 2)
!3252 = !DILocation(line: 1480, column: 81, scope: !3230, atomGroup: 25, atomRank: 1)
!3253 = !DILocation(line: 1481, column: 5, scope: !2989, atomGroup: 27, atomRank: 3)
!3254 = !DILocation(line: 1481, column: 5, scope: !2989, atomGroup: 27, atomRank: 2)
!3255 = !DILocation(line: 1481, column: 27, scope: !2989, atomGroup: 28, atomRank: 3)
!3256 = !DILocation(line: 1481, column: 27, scope: !2989, atomGroup: 28, atomRank: 2)
!3257 = !DILocation(line: 1481, column: 78, scope: !2989)
!3258 = !DILocation(line: 1481, column: 52, scope: !2989, atomGroup: 29, atomRank: 2)
!3259 = !DILocation(line: 1481, column: 116, scope: !2989)
!3260 = !DILocation(line: 1481, column: 88, scope: !2989, atomGroup: 30, atomRank: 2)
!3261 = !DILocation(line: 1482, column: 13, scope: !3262)
!3262 = distinct !DILexicalBlock(scope: !2989, file: !29, line: 1482, column: 6)
!3263 = !DILocation(line: 1482, column: 22, scope: !3262)
!3264 = !DILocation(line: 1482, column: 14, scope: !3262)
!3265 = !DILocation(line: 1482, column: 26, scope: !3262)
!3266 = !DILocation(line: 1482, column: 24, scope: !3262, atomGroup: 31, atomRank: 2)
!3267 = !DILocation(line: 1482, column: 29, scope: !3262, atomGroup: 31, atomRank: 1)
!3268 = !DILocation(line: 1483, column: 3, scope: !2989)
!3269 = !DILocation(line: 1483, column: 32, scope: !2989)
!3270 = !DILocation(line: 1484, column: 31, scope: !2989)
!3271 = !DILocation(line: 1484, column: 5, scope: !2989)
!3272 = !DILocation(line: 1484, column: 66, scope: !2989)
!3273 = !DILocation(line: 1484, column: 38, scope: !2989)
!3274 = !DILocation(line: 1484, column: 37, scope: !2989, atomGroup: 34, atomRank: 2)
!3275 = !DILocation(line: 1485, column: 20, scope: !3276)
!3276 = distinct !DILexicalBlock(scope: !2989, file: !29, line: 1485, column: 6)
!3277 = !DILocation(line: 1485, column: 24, scope: !3276)
!3278 = !DILocation(line: 1485, column: 21, scope: !3276)
!3279 = !DILocation(line: 1485, column: 28, scope: !3276)
!3280 = !DILocation(line: 1485, column: 32, scope: !3276)
!3281 = !DILocation(line: 1485, column: 29, scope: !3276)
!3282 = !DILocation(line: 1485, column: 41, scope: !3276)
!3283 = !DILocation(line: 1485, column: 50, scope: !3276)
!3284 = !DILocation(line: 1485, column: 42, scope: !3276)
!3285 = !DILocation(line: 1485, column: 59, scope: !3276)
!3286 = !DILocation(line: 1485, column: 68, scope: !3276)
!3287 = !DILocation(line: 1485, column: 60, scope: !3276)
!3288 = !DILocation(line: 1485, column: 6, scope: !3276)
!3289 = !DILocation(line: 1485, column: 6, scope: !3276, atomGroup: 35, atomRank: 2)
!3290 = !DILocation(line: 1485, column: 6, scope: !3276, atomGroup: 35, atomRank: 1)
!3291 = !DILocation(line: 1486, column: 20, scope: !3292)
!3292 = distinct !DILexicalBlock(scope: !3276, file: !29, line: 1485, column: 79)
!3293 = !DILocation(line: 1486, column: 22, scope: !3292)
!3294 = !DILocation(line: 1486, column: 21, scope: !3292, atomGroup: 36, atomRank: 2)
!3295 = !DILocation(line: 1486, column: 12, scope: !3292, atomGroup: 36, atomRank: 1)
!3296 = !DILocation(line: 1486, column: 40, scope: !3292)
!3297 = !DILocation(line: 1486, column: 42, scope: !3292)
!3298 = !DILocation(line: 1486, column: 41, scope: !3292, atomGroup: 37, atomRank: 2)
!3299 = !DILocation(line: 1486, column: 32, scope: !3292, atomGroup: 37, atomRank: 1)
!3300 = !DILocation(line: 1486, column: 44, scope: !3292)
!3301 = !DILocation(line: 1486, column: 70, scope: !3292)
!3302 = !DILocation(line: 1487, column: 3, scope: !3292)
!3303 = !DILocation(line: 1488, column: 2, scope: !2990)
!3304 = !DILocation(line: 1476, column: 25, scope: !2990, atomGroup: 39, atomRank: 2)
!3305 = !DILocation(line: 1476, column: 17, scope: !2990, atomGroup: 13, atomRank: 1)
!3306 = !DILocation(line: 1476, column: 2, scope: !2982, atomGroup: 14, atomRank: 1)
!3307 = distinct !{!3307, !3218, !3308}
!3308 = !DILocation(line: 1488, column: 2, scope: !2982)
!3309 = !DILocation(line: 1490, column: 1, scope: !2982, atomGroup: 42, atomRank: 1)
!3310 = !DISubprogram(name: "BtlChar_GetCount", scope: !29, file: !29, line: 1472, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3311 = !DISubprogram(name: "Port_NetActive", scope: !29, file: !29, line: 1471, type: !3312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3312 = !DISubroutineType(types: !3313)
!3313 = !{!24}
!3314 = !DISubprogram(name: "BattleReplay_IsActive", scope: !29, file: !29, line: 1471, type: !3312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3315 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !29, file: !29, line: 1472, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3316 = !DISubprogram(name: "Port_SequencePartner", scope: !29, file: !29, line: 1471, type: !645, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3317 = !DISubprogram(name: "BtlParam_GetUnk2", scope: !29, file: !29, line: 1472, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3318 = distinct !DISubprogram(name: "GS_Separate", scope: !3319, file: !3319, line: 5, type: !3320, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3323, keyInstructions: true)
!3319 = !DIFile(filename: "port/include/mod_giant_separation.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!3320 = !DISubroutineType(types: !3321)
!3321 = !{!24, !16, !16, !16, !16, !16, !3322, !3322}
!3322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!3323 = !{!3324, !3325, !3326, !3327, !3328, !3329, !3330, !3331, !3332, !3333, !3334, !3335, !3336, !3337, !3340, !3341, !3344, !3347, !3348, !3349, !3350, !3351, !3352, !3353, !3356}
!3324 = !DILocalVariable(name: "ax", arg: 1, scope: !3318, file: !3319, line: 5, type: !16)
!3325 = !DILocalVariable(name: "az", arg: 2, scope: !3318, file: !3319, line: 5, type: !16)
!3326 = !DILocalVariable(name: "bx", arg: 3, scope: !3318, file: !3319, line: 5, type: !16)
!3327 = !DILocalVariable(name: "bz", arg: 4, scope: !3318, file: !3319, line: 5, type: !16)
!3328 = !DILocalVariable(name: "r", arg: 5, scope: !3318, file: !3319, line: 5, type: !16)
!3329 = !DILocalVariable(name: "outx", arg: 6, scope: !3318, file: !3319, line: 5, type: !3322)
!3330 = !DILocalVariable(name: "outz", arg: 7, scope: !3318, file: !3319, line: 5, type: !3322)
!3331 = !DILocalVariable(name: "r2", scope: !3318, file: !3319, line: 6, type: !16)
!3332 = !DILocalVariable(name: "a2", scope: !3318, file: !3319, line: 6, type: !16)
!3333 = !DILocalVariable(name: "b2", scope: !3318, file: !3319, line: 6, type: !16)
!3334 = !DILocalVariable(name: "dx", scope: !3318, file: !3319, line: 6, type: !16)
!3335 = !DILocalVariable(name: "dz", scope: !3318, file: !3319, line: 6, type: !16)
!3336 = !DILocalVariable(name: "dd", scope: !3318, file: !3319, line: 6, type: !16)
!3337 = !DILocalVariable(name: "dot", scope: !3338, file: !3319, line: 9, type: !16)
!3338 = distinct !DILexicalBlock(scope: !3339, file: !3319, line: 8, column: 30)
!3339 = distinct !DILexicalBlock(scope: !3318, file: !3319, line: 8, column: 5)
!3340 = !DILocalVariable(name: "disc", scope: !3338, file: !3319, line: 9, type: !16)
!3341 = !DILocalVariable(name: "t", scope: !3342, file: !3319, line: 10, type: !16)
!3342 = distinct !DILexicalBlock(scope: !3343, file: !3319, line: 10, column: 21)
!3343 = distinct !DILexicalBlock(scope: !3338, file: !3319, line: 10, column: 6)
!3344 = !DILocalVariable(name: "x", scope: !3345, file: !3319, line: 11, type: !16)
!3345 = distinct !DILexicalBlock(scope: !3346, file: !3319, line: 11, column: 18)
!3346 = distinct !DILexicalBlock(scope: !3342, file: !3319, line: 11, column: 7)
!3347 = !DILocalVariable(name: "z", scope: !3345, file: !3319, line: 11, type: !16)
!3348 = !DILocalVariable(name: "nx", scope: !3345, file: !3319, line: 11, type: !16)
!3349 = !DILocalVariable(name: "nz", scope: !3345, file: !3319, line: 11, type: !16)
!3350 = !DILocalVariable(name: "rx", scope: !3345, file: !3319, line: 12, type: !16)
!3351 = !DILocalVariable(name: "rz", scope: !3345, file: !3319, line: 12, type: !16)
!3352 = !DILocalVariable(name: "into", scope: !3345, file: !3319, line: 12, type: !16)
!3353 = !DILocalVariable(name: "f", scope: !3354, file: !3319, line: 19, type: !16)
!3354 = distinct !DILexicalBlock(scope: !3355, file: !3319, line: 19, column: 22)
!3355 = distinct !DILexicalBlock(scope: !3318, file: !3319, line: 19, column: 5)
!3356 = !DILocalVariable(name: "f", scope: !3357, file: !3319, line: 20, type: !16)
!3357 = distinct !DILexicalBlock(scope: !3358, file: !3319, line: 20, column: 27)
!3358 = distinct !DILexicalBlock(scope: !3355, file: !3319, line: 20, column: 10)
!3359 = !DILocation(line: 0, scope: !3318)
!3360 = !DILocation(line: 6, column: 12, scope: !3318, atomGroup: 1, atomRank: 2)
!3361 = !DILocation(line: 6, column: 20, scope: !3318)
!3362 = !DILocation(line: 6, column: 26, scope: !3318)
!3363 = !DILocation(line: 6, column: 23, scope: !3318, atomGroup: 2, atomRank: 2)
!3364 = !DILocation(line: 6, column: 35, scope: !3318)
!3365 = !DILocation(line: 6, column: 41, scope: !3318)
!3366 = !DILocation(line: 6, column: 38, scope: !3318, atomGroup: 3, atomRank: 2)
!3367 = !DILocation(line: 6, column: 50, scope: !3318, atomGroup: 4, atomRank: 2)
!3368 = !DILocation(line: 6, column: 59, scope: !3318, atomGroup: 5, atomRank: 2)
!3369 = !DILocation(line: 6, column: 68, scope: !3318)
!3370 = !DILocation(line: 6, column: 74, scope: !3318)
!3371 = !DILocation(line: 6, column: 71, scope: !3318, atomGroup: 6, atomRank: 2)
!3372 = !DILocation(line: 7, column: 8, scope: !3373, atomGroup: 7, atomRank: 2)
!3373 = distinct !DILexicalBlock(scope: !3318, file: !3319, line: 7, column: 5)
!3374 = !DILocation(line: 7, column: 11, scope: !3373, atomGroup: 7, atomRank: 1)
!3375 = !DILocation(line: 7, column: 190, scope: !3373)
!3376 = !DILocation(line: 7, column: 334, scope: !3373)
!3377 = !DILocation(line: 7, column: 344, scope: !3373, atomGroup: 8, atomRank: 2)
!3378 = !DILocation(line: 7, column: 349, scope: !3373, atomGroup: 8, atomRank: 1)
!3379 = !DILocation(line: 7, column: 531, scope: !3373)
!3380 = !DILocation(line: 7, column: 678, scope: !3373)
!3381 = !DILocation(line: 7, column: 688, scope: !3373, atomGroup: 9, atomRank: 2)
!3382 = !DILocation(line: 7, column: 693, scope: !3373, atomGroup: 9, atomRank: 1)
!3383 = !DILocation(line: 7, column: 875, scope: !3373)
!3384 = !DILocation(line: 7, column: 1022, scope: !3373)
!3385 = !DILocation(line: 7, column: 1032, scope: !3373, atomGroup: 10, atomRank: 2)
!3386 = !DILocation(line: 7, column: 693, scope: !3373, atomGroup: 10, atomRank: 1)
!3387 = !DILocation(line: 8, column: 7, scope: !3339, atomGroup: 12, atomRank: 2)
!3388 = !DILocation(line: 8, column: 11, scope: !3339, atomGroup: 12, atomRank: 1)
!3389 = !DILocation(line: 9, column: 15, scope: !3338)
!3390 = !DILocation(line: 9, column: 21, scope: !3338)
!3391 = !DILocation(line: 9, column: 18, scope: !3338, atomGroup: 14, atomRank: 2)
!3392 = !DILocation(line: 0, scope: !3338)
!3393 = !DILocation(line: 9, column: 33, scope: !3338)
!3394 = !DILocation(line: 9, column: 44, scope: !3338)
!3395 = !DILocation(line: 9, column: 40, scope: !3338)
!3396 = !DILocation(line: 9, column: 37, scope: !3338, atomGroup: 15, atomRank: 2)
!3397 = !DILocation(line: 10, column: 9, scope: !3343, atomGroup: 16, atomRank: 2)
!3398 = !DILocation(line: 10, column: 11, scope: !3343, atomGroup: 16, atomRank: 1)
!3399 = !DILocation(line: 10, column: 31, scope: !3342)
!3400 = !DILocation(line: 10, column: 36, scope: !3342)
!3401 = !DILocation(line: 10, column: 35, scope: !3342)
!3402 = !DILocation(line: 10, column: 53, scope: !3342, atomGroup: 18, atomRank: 2)
!3403 = !DILocation(line: 0, scope: !3342)
!3404 = !DILocation(line: 11, column: 8, scope: !3346, atomGroup: 19, atomRank: 2)
!3405 = !DILocation(line: 11, column: 11, scope: !3346, atomGroup: 19, atomRank: 1)
!3406 = !DILocation(line: 11, column: 32, scope: !3345)
!3407 = !DILocation(line: 11, column: 29, scope: !3345, atomGroup: 21, atomRank: 2)
!3408 = !DILocation(line: 0, scope: !3345)
!3409 = !DILocation(line: 11, column: 42, scope: !3345)
!3410 = !DILocation(line: 11, column: 39, scope: !3345, atomGroup: 22, atomRank: 2)
!3411 = !DILocation(line: 11, column: 49, scope: !3345, atomGroup: 23, atomRank: 2)
!3412 = !DILocation(line: 11, column: 56, scope: !3345, atomGroup: 24, atomRank: 2)
!3413 = !DILocation(line: 12, column: 19, scope: !3345)
!3414 = !DILocation(line: 12, column: 16, scope: !3345, atomGroup: 25, atomRank: 2)
!3415 = !DILocation(line: 12, column: 28, scope: !3345, atomGroup: 26, atomRank: 2)
!3416 = !DILocation(line: 12, column: 42, scope: !3345)
!3417 = !DILocation(line: 12, column: 48, scope: !3345)
!3418 = !DILocation(line: 12, column: 45, scope: !3345, atomGroup: 27, atomRank: 2)
!3419 = !DILocation(line: 13, column: 12, scope: !3420, atomGroup: 28, atomRank: 2)
!3420 = distinct !DILexicalBlock(scope: !3345, file: !3319, line: 13, column: 8)
!3421 = !DILocation(line: 13, column: 12, scope: !3420, atomGroup: 28, atomRank: 1)
!3422 = !DILocation(line: 14, column: 12, scope: !3345, atomGroup: 31, atomRank: 2)
!3423 = !DILocation(line: 14, column: 10, scope: !3345, atomGroup: 31, atomRank: 1)
!3424 = !DILocation(line: 14, column: 23, scope: !3345, atomGroup: 32, atomRank: 2)
!3425 = !DILocation(line: 18, column: 7, scope: !3426, atomGroup: 34, atomRank: 2)
!3426 = distinct !DILexicalBlock(scope: !3318, file: !3319, line: 18, column: 5)
!3427 = !DILocation(line: 18, column: 7, scope: !3426, atomGroup: 34, atomRank: 1)
!3428 = !DILocation(line: 19, column: 7, scope: !3355, atomGroup: 36, atomRank: 2)
!3429 = !DILocation(line: 19, column: 7, scope: !3355, atomGroup: 36, atomRank: 1)
!3430 = !DILocation(line: 19, column: 33, scope: !3354)
!3431 = !DILocation(line: 19, column: 32, scope: !3354, atomGroup: 37, atomRank: 2)
!3432 = !DILocation(line: 0, scope: !3354)
!3433 = !DILocation(line: 19, column: 56, scope: !3354, atomGroup: 38, atomRank: 2)
!3434 = !DILocation(line: 19, column: 53, scope: !3354, atomGroup: 38, atomRank: 1)
!3435 = !DILocation(line: 19, column: 67, scope: !3354, atomGroup: 39, atomRank: 2)
!3436 = !DILocation(line: 19, column: 70, scope: !3354)
!3437 = !DILocation(line: 20, column: 12, scope: !3358, atomGroup: 40, atomRank: 2)
!3438 = !DILocation(line: 20, column: 12, scope: !3358, atomGroup: 40, atomRank: 1)
!3439 = !DILocation(line: 20, column: 38, scope: !3357)
!3440 = !DILocation(line: 20, column: 37, scope: !3357, atomGroup: 41, atomRank: 2)
!3441 = !DILocation(line: 0, scope: !3357)
!3442 = !DILocation(line: 20, column: 61, scope: !3357, atomGroup: 42, atomRank: 2)
!3443 = !DILocation(line: 20, column: 58, scope: !3357, atomGroup: 42, atomRank: 1)
!3444 = !DILocation(line: 20, column: 72, scope: !3357, atomGroup: 43, atomRank: 2)
!3445 = !DILocation(line: 20, column: 75, scope: !3357)
!3446 = !DILocation(line: 21, column: 13, scope: !3447, atomGroup: 44, atomRank: 1)
!3447 = distinct !DILexicalBlock(scope: !3358, file: !3319, line: 21, column: 7)
!3448 = !DILocation(line: 23, column: 1, scope: !3318, atomGroup: 47, atomRank: 1)
!3449 = distinct !DISubprogram(name: "BtlMove_CalcVerticalSpeed", scope: !29, file: !29, line: 1495, type: !1373, scopeLine: 1495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3450, keyInstructions: true)
!3450 = !{!3451, !3452, !3453}
!3451 = !DILocalVariable(name: "height", arg: 1, scope: !3449, file: !29, line: 1495, type: !25)
!3452 = !DILocalVariable(name: "extra", arg: 2, scope: !3449, file: !29, line: 1495, type: !25)
!3453 = !DILocalVariable(name: "v", scope: !3449, file: !29, line: 1496, type: !25)
!3454 = !DILocation(line: 0, scope: !3449)
!3455 = !DILocation(line: 1498, column: 5, scope: !3449)
!3456 = !DILocation(line: 1499, column: 20, scope: !3457, atomGroup: 2, atomRank: 2)
!3457 = distinct !DILexicalBlock(scope: !3458, file: !29, line: 1499, column: 13)
!3458 = distinct !DILexicalBlock(scope: !3459, file: !29, line: 1498, column: 14)
!3459 = distinct !DILexicalBlock(scope: !3449, file: !29, line: 1498, column: 5)
!3460 = !DILocation(line: 0, scope: !3457)
!3461 = !DILocation(line: 1499, column: 20, scope: !3457, atomGroup: 2, atomRank: 1)
!3462 = !DILocation(line: 1501, column: 15, scope: !3463, atomGroup: 4, atomRank: 2)
!3463 = distinct !DILexicalBlock(scope: !3457, file: !29, line: 1499, column: 30)
!3464 = !DILocation(line: 1502, column: 24, scope: !3465, atomGroup: 5, atomRank: 2)
!3465 = distinct !DILexicalBlock(scope: !3463, file: !29, line: 1502, column: 17)
!3466 = !DILocation(line: 1502, column: 24, scope: !3465, atomGroup: 5, atomRank: 1)
!3467 = !DILocation(line: 1503, column: 37, scope: !3468)
!3468 = distinct !DILexicalBlock(scope: !3465, file: !29, line: 1502, column: 34)
!3469 = !DILocation(line: 1503, column: 52, scope: !3468)
!3470 = !DILocation(line: 1503, column: 68, scope: !3468)
!3471 = !DILocation(line: 1503, column: 19, scope: !3468, atomGroup: 6, atomRank: 2)
!3472 = !DILocation(line: 1504, column: 17, scope: !3468, atomGroup: 7, atomRank: 1)
!3473 = !DILocation(line: 1508, column: 15, scope: !3474, atomGroup: 9, atomRank: 2)
!3474 = distinct !DILexicalBlock(scope: !3457, file: !29, line: 1506, column: 16)
!3475 = !DILocation(line: 1509, column: 24, scope: !3476, atomGroup: 10, atomRank: 2)
!3476 = distinct !DILexicalBlock(scope: !3474, file: !29, line: 1509, column: 17)
!3477 = !DILocation(line: 1509, column: 24, scope: !3476, atomGroup: 10, atomRank: 1)
!3478 = !DILocation(line: 1510, column: 37, scope: !3479)
!3479 = distinct !DILexicalBlock(scope: !3476, file: !29, line: 1509, column: 34)
!3480 = !DILocation(line: 1510, column: 52, scope: !3479)
!3481 = !DILocation(line: 1510, column: 68, scope: !3479)
!3482 = !DILocation(line: 1510, column: 19, scope: !3479, atomGroup: 11, atomRank: 2)
!3483 = !DILocation(line: 1511, column: 17, scope: !3479, atomGroup: 12, atomRank: 1)
!3484 = !DILocation(line: 1515, column: 7, scope: !3449, atomGroup: 14, atomRank: 2)
!3485 = !DILocation(line: 1516, column: 23, scope: !3486, atomGroup: 15, atomRank: 2)
!3486 = distinct !DILexicalBlock(scope: !3449, file: !29, line: 1516, column: 9)
!3487 = !DILocation(line: 1516, column: 23, scope: !3486, atomGroup: 15, atomRank: 1)
!3488 = !DILocation(line: 1519, column: 11, scope: !3489, atomGroup: 17, atomRank: 2)
!3489 = distinct !DILexicalBlock(scope: !3449, file: !29, line: 1519, column: 9)
!3490 = !DILocation(line: 1519, column: 11, scope: !3489, atomGroup: 17, atomRank: 1)
!3491 = !DILocation(line: 1522, column: 5, scope: !3449, atomGroup: 20, atomRank: 1)
!3492 = distinct !DISubprogram(name: "BtlMove_AimVerticalAtOpponent", scope: !29, file: !29, line: 1526, type: !250, scopeLine: 1526, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3493, keyInstructions: true)
!3493 = !{!3494, !3495, !3496, !3497, !3498, !3499, !3503, !3504, !3507}
!3494 = !DILocalVariable(name: "chr", arg: 1, scope: !3492, file: !29, line: 1526, type: !84)
!3495 = !DILocalVariable(name: "lead", arg: 2, scope: !3492, file: !29, line: 1526, type: !22)
!3496 = !DILocalVariable(name: "to", scope: !3492, file: !29, line: 1527, type: !11)
!3497 = !DILocalVariable(name: "vel", scope: !3492, file: !29, line: 1528, type: !11)
!3498 = !DILocalVariable(name: "v", scope: !3492, file: !29, line: 1529, type: !25)
!3499 = !DILocalVariable(name: "__r2l65", scope: !3500, file: !29, line: 1534, type: !16)
!3500 = distinct !DILexicalBlock(scope: !3501, file: !29, line: 1534, column: 14)
!3501 = distinct !DILexicalBlock(scope: !3502, file: !29, line: 1532, column: 15)
!3502 = distinct !DILexicalBlock(scope: !3492, file: !29, line: 1532, column: 9)
!3503 = !DILocalVariable(name: "__r2l66", scope: !3500, file: !29, line: 1534, type: !16)
!3504 = !DILocalVariable(name: "__r2l67", scope: !3505, file: !29, line: 1536, type: !16)
!3505 = distinct !DILexicalBlock(scope: !3506, file: !29, line: 1536, column: 14)
!3506 = distinct !DILexicalBlock(scope: !3502, file: !29, line: 1535, column: 12)
!3507 = !DILocalVariable(name: "__r2l68", scope: !3505, file: !29, line: 1536, type: !16)
!3508 = distinct !DIAssignID()
!3509 = !DILocation(line: 0, scope: !3492)
!3510 = distinct !DIAssignID()
!3511 = !DILocation(line: 1527, column: 5, scope: !3492)
!3512 = !DILocation(line: 1528, column: 5, scope: !3492)
!3513 = !DILocation(line: 1531, column: 5, scope: !3492)
!3514 = !DILocation(line: 1532, column: 9, scope: !3502, atomGroup: 1, atomRank: 2)
!3515 = !DILocation(line: 1532, column: 9, scope: !3502, atomGroup: 1, atomRank: 1)
!3516 = !DILocation(line: 1533, column: 9, scope: !3501)
!3517 = !DILocation(line: 1534, column: 43, scope: !3500)
!3518 = !DILocation(line: 1534, column: 45, scope: !3500, atomGroup: 3, atomRank: 2)
!3519 = !DILocation(line: 0, scope: !3500)
!3520 = !DILocation(line: 1535, column: 5, scope: !3501)
!3521 = !DILocation(line: 0, scope: !3502)
!3522 = !DILocation(line: 1538, column: 5, scope: !3492)
!3523 = !DILocation(line: 1538, column: 26, scope: !3492)
!3524 = !DILocation(line: 1538, column: 36, scope: !3492, atomGroup: 8, atomRank: 1)
!3525 = !DILocation(line: 1539, column: 1, scope: !3492)
!3526 = !DILocation(line: 1539, column: 1, scope: !3492, atomGroup: 9, atomRank: 1)
!3527 = distinct !DISubprogram(name: "BtlMove_BeginRiseToOpponent", scope: !29, file: !29, line: 1542, type: !82, scopeLine: 1542, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3528, keyInstructions: true)
!3528 = !{!3529}
!3529 = !DILocalVariable(name: "chr", arg: 1, scope: !3527, file: !29, line: 1542, type: !84)
!3530 = distinct !DIAssignID()
!3531 = !DILocation(line: 0, scope: !3492, inlinedAt: !3532)
!3532 = distinct !DILocation(line: 1549, column: 13, scope: !3533)
!3533 = distinct !DILexicalBlock(scope: !3534, file: !29, line: 1544, column: 39)
!3534 = distinct !DILexicalBlock(scope: !3535, file: !29, line: 1544, column: 13)
!3535 = distinct !DILexicalBlock(scope: !3536, file: !29, line: 1543, column: 39)
!3536 = distinct !DILexicalBlock(scope: !3527, file: !29, line: 1543, column: 9)
!3537 = distinct !DIAssignID()
!3538 = !DILocation(line: 0, scope: !3527)
!3539 = !DILocation(line: 1543, column: 10, scope: !3536)
!3540 = !DILocation(line: 1543, column: 10, scope: !3536, atomGroup: 1, atomRank: 2)
!3541 = !DILocation(line: 1543, column: 9, scope: !3536, atomGroup: 1, atomRank: 1)
!3542 = !DILocation(line: 1544, column: 13, scope: !3534)
!3543 = !DILocation(line: 1544, column: 13, scope: !3534, atomGroup: 2, atomRank: 2)
!3544 = !DILocation(line: 1544, column: 13, scope: !3534, atomGroup: 2, atomRank: 1)
!3545 = !DILocation(line: 1545, column: 13, scope: !3533)
!3546 = distinct !DIAssignID()
!3547 = !DILocation(line: 0, scope: !969, inlinedAt: !3548)
!3548 = distinct !DILocation(line: 1546, column: 13, scope: !3533)
!3549 = !DILocation(line: 499, column: 41, scope: !969, inlinedAt: !3548, atomGroup: 1, atomRank: 3)
!3550 = !DILocation(line: 499, column: 41, scope: !969, inlinedAt: !3548, atomGroup: 1, atomRank: 2)
!3551 = !DILocation(line: 500, column: 24, scope: !969, inlinedAt: !3548)
!3552 = !DILocation(line: 579, column: 42, scope: !969, inlinedAt: !3548)
!3553 = !DILocation(line: 579, column: 34, scope: !969, inlinedAt: !3548)
!3554 = !DILocation(line: 579, column: 9, scope: !969, inlinedAt: !3548, atomGroup: 47, atomRank: 2)
!3555 = !DILocation(line: 580, column: 11, scope: !1133, inlinedAt: !3548, atomGroup: 48, atomRank: 2)
!3556 = !DILocation(line: 580, column: 11, scope: !1133, inlinedAt: !3548, atomGroup: 48, atomRank: 1)
!3557 = !DILocation(line: 583, column: 11, scope: !1137, inlinedAt: !3548, atomGroup: 50, atomRank: 2)
!3558 = !DILocation(line: 583, column: 11, scope: !1137, inlinedAt: !3548, atomGroup: 50, atomRank: 1)
!3559 = !DILocation(line: 586, column: 43, scope: !969, inlinedAt: !3548)
!3560 = !DILocation(line: 586, column: 49, scope: !969, inlinedAt: !3548)
!3561 = !DILocation(line: 586, column: 19, scope: !969, inlinedAt: !3548, atomGroup: 52, atomRank: 2)
!3562 = !DILocation(line: 586, column: 17, scope: !969, inlinedAt: !3548, atomGroup: 52, atomRank: 1)
!3563 = !DILocation(line: 587, column: 11, scope: !969, inlinedAt: !3548)
!3564 = !DILocation(line: 587, column: 17, scope: !969, inlinedAt: !3548, atomGroup: 53, atomRank: 1)
!3565 = !DILocation(line: 1547, column: 13, scope: !3533)
!3566 = !DILocation(line: 1548, column: 13, scope: !3533)
!3567 = !DILocation(line: 1527, column: 5, scope: !3492, inlinedAt: !3532)
!3568 = !DILocation(line: 1528, column: 5, scope: !3492, inlinedAt: !3532)
!3569 = !DILocation(line: 1531, column: 5, scope: !3492, inlinedAt: !3532)
!3570 = !DILocation(line: 1533, column: 9, scope: !3501, inlinedAt: !3532)
!3571 = !DILocation(line: 1534, column: 43, scope: !3500, inlinedAt: !3532)
!3572 = !DILocation(line: 1534, column: 45, scope: !3500, inlinedAt: !3532, atomGroup: 3, atomRank: 2)
!3573 = !DILocation(line: 0, scope: !3500, inlinedAt: !3532)
!3574 = !DILocation(line: 0, scope: !3502, inlinedAt: !3532)
!3575 = !DILocation(line: 1538, column: 5, scope: !3492, inlinedAt: !3532)
!3576 = !DILocation(line: 1538, column: 26, scope: !3492, inlinedAt: !3532)
!3577 = !DILocation(line: 1538, column: 36, scope: !3492, inlinedAt: !3532, atomGroup: 8, atomRank: 1)
!3578 = !DILocation(line: 1539, column: 1, scope: !3492, inlinedAt: !3532)
!3579 = !DILocation(line: 1550, column: 13, scope: !3533)
!3580 = !DILocation(line: 1551, column: 9, scope: !3533)
!3581 = !DILocation(line: 1553, column: 5, scope: !3527)
!3582 = !DILocation(line: 1554, column: 5, scope: !3527)
!3583 = !DILocation(line: 1555, column: 1, scope: !3527, atomGroup: 3, atomRank: 1)
!3584 = distinct !DISubprogram(name: "BtlMove_CalcJumpSpeed", scope: !29, file: !29, line: 1558, type: !395, scopeLine: 1558, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3585, keyInstructions: true)
!3585 = !{!3586, !3587}
!3586 = !DILocalVariable(name: "height", arg: 1, scope: !3584, file: !29, line: 1558, type: !25)
!3587 = !DILocalVariable(name: "v", scope: !3584, file: !29, line: 1559, type: !25)
!3588 = !DILocation(line: 0, scope: !3584)
!3589 = !DILocation(line: 1561, column: 5, scope: !3584)
!3590 = !DILocation(line: 1562, column: 16, scope: !3591, atomGroup: 2, atomRank: 2)
!3591 = distinct !DILexicalBlock(scope: !3592, file: !29, line: 1561, column: 14)
!3592 = distinct !DILexicalBlock(scope: !3584, file: !29, line: 1561, column: 5)
!3593 = !DILocation(line: 1563, column: 11, scope: !3591, atomGroup: 3, atomRank: 2)
!3594 = !DILocation(line: 1564, column: 20, scope: !3595, atomGroup: 4, atomRank: 2)
!3595 = distinct !DILexicalBlock(scope: !3591, file: !29, line: 1564, column: 13)
!3596 = !DILocation(line: 1564, column: 20, scope: !3595, atomGroup: 4, atomRank: 1)
!3597 = !DILocation(line: 1565, column: 33, scope: !3598)
!3598 = distinct !DILexicalBlock(scope: !3595, file: !29, line: 1564, column: 30)
!3599 = !DILocation(line: 1565, column: 48, scope: !3598)
!3600 = !DILocation(line: 1565, column: 64, scope: !3598)
!3601 = !DILocation(line: 1565, column: 15, scope: !3598, atomGroup: 5, atomRank: 2)
!3602 = !DILocation(line: 1569, column: 12, scope: !3584, atomGroup: 9, atomRank: 2)
!3603 = !DILocation(line: 1569, column: 5, scope: !3584, atomGroup: 9, atomRank: 1)
!3604 = distinct !DISubprogram(name: "BtlMove_SetImpulse", scope: !29, file: !29, line: 1573, type: !967, scopeLine: 1573, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3605, keyInstructions: true)
!3605 = !{!3606, !3607, !3608}
!3606 = !DILocalVariable(name: "chr", arg: 1, scope: !3604, file: !29, line: 1573, type: !84)
!3607 = !DILocalVariable(name: "vel", arg: 2, scope: !3604, file: !29, line: 1573, type: !320)
!3608 = !DILocalVariable(name: "cur", scope: !3604, file: !29, line: 1574, type: !569)
!3609 = !DILocation(line: 0, scope: !3604)
!3610 = !DILocation(line: 1574, column: 34, scope: !3604)
!3611 = !DILocation(line: 1574, column: 55, scope: !3604, atomGroup: 1, atomRank: 3)
!3612 = !DILocation(line: 1576, column: 9, scope: !3613)
!3613 = distinct !DILexicalBlock(scope: !3604, file: !29, line: 1576, column: 9)
!3614 = !DILocation(line: 1576, column: 28, scope: !3613)
!3615 = !DILocation(line: 1576, column: 26, scope: !3613, atomGroup: 2, atomRank: 2)
!3616 = !DILocation(line: 1576, column: 26, scope: !3613, atomGroup: 2, atomRank: 1)
!3617 = !DILocation(line: 1577, column: 9, scope: !3618)
!3618 = distinct !DILexicalBlock(scope: !3613, file: !29, line: 1576, column: 46)
!3619 = !DILocation(line: 1578, column: 5, scope: !3618)
!3620 = !DILocation(line: 1579, column: 1, scope: !3604, atomGroup: 3, atomRank: 1)
!3621 = distinct !DISubprogram(name: "BtlMove_SetImpulseDir", scope: !29, file: !29, line: 1582, type: !3622, scopeLine: 1582, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3624, keyInstructions: true)
!3622 = !DISubroutineType(types: !3623)
!3623 = !{null, !84, !320, !25}
!3624 = !{!3625, !3626, !3627, !3628}
!3625 = !DILocalVariable(name: "chr", arg: 1, scope: !3621, file: !29, line: 1582, type: !84)
!3626 = !DILocalVariable(name: "dir", arg: 2, scope: !3621, file: !29, line: 1582, type: !320)
!3627 = !DILocalVariable(name: "speed", arg: 3, scope: !3621, file: !29, line: 1582, type: !25)
!3628 = !DILocalVariable(name: "vel", scope: !3621, file: !29, line: 1583, type: !11)
!3629 = distinct !DIAssignID()
!3630 = !DILocation(line: 0, scope: !3621)
!3631 = !DILocation(line: 1583, column: 5, scope: !3621)
!3632 = !DILocation(line: 1585, column: 5, scope: !3621)
!3633 = !DILocation(line: 0, scope: !3604, inlinedAt: !3634)
!3634 = distinct !DILocation(line: 1586, column: 5, scope: !3621)
!3635 = !DILocation(line: 1574, column: 34, scope: !3604, inlinedAt: !3634)
!3636 = !DILocation(line: 1574, column: 55, scope: !3604, inlinedAt: !3634, atomGroup: 1, atomRank: 3)
!3637 = !DILocation(line: 1576, column: 9, scope: !3613, inlinedAt: !3634)
!3638 = !DILocation(line: 1576, column: 28, scope: !3613, inlinedAt: !3634)
!3639 = !DILocation(line: 1576, column: 26, scope: !3613, inlinedAt: !3634, atomGroup: 2, atomRank: 2)
!3640 = !DILocation(line: 1576, column: 26, scope: !3613, inlinedAt: !3634, atomGroup: 2, atomRank: 1)
!3641 = !DILocation(line: 1577, column: 9, scope: !3618, inlinedAt: !3634)
!3642 = !DILocation(line: 1578, column: 5, scope: !3618, inlinedAt: !3634)
!3643 = !DILocation(line: 1587, column: 1, scope: !3621)
!3644 = !DILocation(line: 1587, column: 1, scope: !3621, atomGroup: 1, atomRank: 1)
!3645 = distinct !DISubprogram(name: "BtlMove_SetImpulseYaw", scope: !29, file: !29, line: 1590, type: !1377, scopeLine: 1590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3646, keyInstructions: true)
!3646 = !{!3647, !3648, !3649, !3650}
!3647 = !DILocalVariable(name: "chr", arg: 1, scope: !3645, file: !29, line: 1590, type: !84)
!3648 = !DILocalVariable(name: "yaw", arg: 2, scope: !3645, file: !29, line: 1590, type: !25)
!3649 = !DILocalVariable(name: "speed", arg: 3, scope: !3645, file: !29, line: 1590, type: !25)
!3650 = !DILocalVariable(name: "dir", scope: !3645, file: !29, line: 1591, type: !11)
!3651 = distinct !DIAssignID()
!3652 = distinct !DIAssignID()
!3653 = !DILocation(line: 0, scope: !3645)
!3654 = !DILocation(line: 1591, column: 5, scope: !3645)
!3655 = !DILocation(line: 1593, column: 13, scope: !3645, atomGroup: 1, atomRank: 2)
!3656 = !DILocation(line: 1593, column: 11, scope: !3645, atomGroup: 1, atomRank: 1)
!3657 = distinct !DIAssignID()
!3658 = !DILocation(line: 1594, column: 9, scope: !3645)
!3659 = !DILocation(line: 1594, column: 11, scope: !3645, atomGroup: 2, atomRank: 1)
!3660 = distinct !DIAssignID()
!3661 = !DILocation(line: 1595, column: 13, scope: !3645, atomGroup: 3, atomRank: 2)
!3662 = !DILocation(line: 1595, column: 9, scope: !3645)
!3663 = !DILocation(line: 1595, column: 11, scope: !3645, atomGroup: 3, atomRank: 1)
!3664 = distinct !DIAssignID()
!3665 = !DILocation(line: 1596, column: 9, scope: !3645)
!3666 = !DILocation(line: 1596, column: 11, scope: !3645, atomGroup: 4, atomRank: 1)
!3667 = distinct !DIAssignID()
!3668 = !DILocation(line: 0, scope: !3621, inlinedAt: !3669)
!3669 = distinct !DILocation(line: 1597, column: 5, scope: !3645)
!3670 = !DILocation(line: 1583, column: 5, scope: !3621, inlinedAt: !3669)
!3671 = !DILocation(line: 1585, column: 5, scope: !3621, inlinedAt: !3669)
!3672 = !DILocation(line: 0, scope: !3604, inlinedAt: !3673)
!3673 = distinct !DILocation(line: 1586, column: 5, scope: !3621, inlinedAt: !3669)
!3674 = !DILocation(line: 1574, column: 34, scope: !3604, inlinedAt: !3673)
!3675 = !DILocation(line: 1574, column: 55, scope: !3604, inlinedAt: !3673, atomGroup: 1, atomRank: 3)
!3676 = !DILocation(line: 1576, column: 9, scope: !3613, inlinedAt: !3673)
!3677 = !DILocation(line: 1576, column: 28, scope: !3613, inlinedAt: !3673)
!3678 = !DILocation(line: 1576, column: 26, scope: !3613, inlinedAt: !3673, atomGroup: 2, atomRank: 2)
!3679 = !DILocation(line: 1576, column: 26, scope: !3613, inlinedAt: !3673, atomGroup: 2, atomRank: 1)
!3680 = !DILocation(line: 1577, column: 9, scope: !3618, inlinedAt: !3673)
!3681 = !DILocation(line: 1578, column: 5, scope: !3618, inlinedAt: !3673)
!3682 = !DILocation(line: 1587, column: 1, scope: !3621, inlinedAt: !3669)
!3683 = !DILocation(line: 1598, column: 1, scope: !3645)
!3684 = !DILocation(line: 1598, column: 1, scope: !3645, atomGroup: 5, atomRank: 1)
!3685 = distinct !DISubprogram(name: "BtlMove_DeflectAtStageLimit", scope: !29, file: !29, line: 1601, type: !250, scopeLine: 1601, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3686, keyInstructions: true)
!3686 = !{!3687, !3688, !3689, !3690}
!3687 = !DILocalVariable(name: "chr", arg: 1, scope: !3685, file: !29, line: 1601, type: !84)
!3688 = !DILocalVariable(name: "back", arg: 2, scope: !3685, file: !29, line: 1601, type: !22)
!3689 = !DILocalVariable(name: "pose", scope: !3685, file: !29, line: 1602, type: !308)
!3690 = !DILocalVariable(name: "a", scope: !3691, file: !29, line: 1605, type: !25)
!3691 = distinct !DILexicalBlock(scope: !3692, file: !29, line: 1604, column: 79)
!3692 = distinct !DILexicalBlock(scope: !3685, file: !29, line: 1604, column: 9)
!3693 = !DILocation(line: 0, scope: !3685)
!3694 = !DILocation(line: 1602, column: 41, scope: !3685, atomGroup: 1, atomRank: 3)
!3695 = !DILocation(line: 1602, column: 41, scope: !3685, atomGroup: 1, atomRank: 2)
!3696 = !DILocation(line: 1604, column: 9, scope: !3692)
!3697 = !DILocation(line: 1604, column: 9, scope: !3692, atomGroup: 2, atomRank: 2)
!3698 = !DILocation(line: 1604, column: 37, scope: !3692, atomGroup: 2, atomRank: 1)
!3699 = !DILocation(line: 1604, column: 49, scope: !3692)
!3700 = !DILocation(line: 1604, column: 47, scope: !3692, atomGroup: 3, atomRank: 2)
!3701 = !DILocation(line: 1604, column: 37, scope: !3692, atomGroup: 3, atomRank: 1)
!3702 = !DILocation(line: 1607, column: 32, scope: !3703)
!3703 = distinct !DILexicalBlock(scope: !3691, file: !29, line: 1607, column: 13)
!3704 = !DILocation(line: 1607, column: 42, scope: !3703)
!3705 = !DILocation(line: 1607, column: 48, scope: !3703)
!3706 = !DILocation(line: 1607, column: 34, scope: !3703)
!3707 = !DILocation(line: 1607, column: 62, scope: !3703)
!3708 = !DILocation(line: 1607, column: 78, scope: !3703)
!3709 = !DILocation(line: 1607, column: 64, scope: !3703)
!3710 = !DILocation(line: 1607, column: 20, scope: !3703, atomGroup: 4, atomRank: 2)
!3711 = !DILocation(line: 1607, column: 20, scope: !3703, atomGroup: 4, atomRank: 1)
!3712 = !DILocation(line: 1608, column: 42, scope: !3713)
!3713 = distinct !DILexicalBlock(scope: !3703, file: !29, line: 1607, column: 81)
!3714 = !DILocation(line: 1608, column: 17, scope: !3713, atomGroup: 5, atomRank: 2)
!3715 = !DILocation(line: 0, scope: !3691)
!3716 = !DILocation(line: 1609, column: 9, scope: !3713)
!3717 = !DILocation(line: 1610, column: 29, scope: !3718)
!3718 = distinct !DILexicalBlock(scope: !3703, file: !29, line: 1609, column: 16)
!3719 = !DILocation(line: 1610, column: 17, scope: !3718, atomGroup: 6, atomRank: 2)
!3720 = !DILocation(line: 0, scope: !3703)
!3721 = !DILocation(line: 1612, column: 13, scope: !3722, atomGroup: 7, atomRank: 2)
!3722 = distinct !DILexicalBlock(scope: !3691, file: !29, line: 1612, column: 13)
!3723 = !DILocation(line: 1612, column: 13, scope: !3722, atomGroup: 7, atomRank: 1)
!3724 = !DILocation(line: 1613, column: 37, scope: !3725)
!3725 = distinct !DILexicalBlock(scope: !3722, file: !29, line: 1612, column: 19)
!3726 = !DILocation(line: 1613, column: 17, scope: !3725, atomGroup: 8, atomRank: 2)
!3727 = !DILocation(line: 1614, column: 9, scope: !3725)
!3728 = !DILocation(line: 1615, column: 15, scope: !3691)
!3729 = !DILocation(line: 1615, column: 19, scope: !3691, atomGroup: 9, atomRank: 1)
!3730 = !DILocation(line: 1616, column: 5, scope: !3691)
!3731 = !DILocation(line: 1617, column: 9, scope: !3732)
!3732 = distinct !DILexicalBlock(scope: !3685, file: !29, line: 1617, column: 9)
!3733 = !DILocation(line: 1617, column: 9, scope: !3732, atomGroup: 10, atomRank: 2)
!3734 = !DILocation(line: 1617, column: 9, scope: !3732, atomGroup: 10, atomRank: 1)
!3735 = !DILocation(line: 1618, column: 13, scope: !3736, atomGroup: 11, atomRank: 2)
!3736 = distinct !DILexicalBlock(scope: !3737, file: !29, line: 1618, column: 13)
!3737 = distinct !DILexicalBlock(scope: !3732, file: !29, line: 1617, column: 38)
!3738 = !DILocation(line: 0, scope: !3736)
!3739 = !DILocation(line: 1618, column: 13, scope: !3736, atomGroup: 11, atomRank: 1)
!3740 = !DILocation(line: 1619, column: 24, scope: !3741, atomGroup: 12, atomRank: 2)
!3741 = distinct !DILexicalBlock(scope: !3742, file: !29, line: 1619, column: 17)
!3742 = distinct !DILexicalBlock(scope: !3736, file: !29, line: 1618, column: 19)
!3743 = !DILocation(line: 1619, column: 24, scope: !3741, atomGroup: 12, atomRank: 1)
!3744 = !DILocation(line: 1623, column: 29, scope: !3745, atomGroup: 14, atomRank: 2)
!3745 = distinct !DILexicalBlock(scope: !3746, file: !29, line: 1623, column: 17)
!3746 = distinct !DILexicalBlock(scope: !3736, file: !29, line: 1622, column: 16)
!3747 = !DILocation(line: 1623, column: 29, scope: !3745, atomGroup: 14, atomRank: 1)
!3748 = !DILocation(line: 1628, column: 9, scope: !3749)
!3749 = distinct !DILexicalBlock(scope: !3685, file: !29, line: 1628, column: 9)
!3750 = !DILocation(line: 1628, column: 9, scope: !3749, atomGroup: 16, atomRank: 2)
!3751 = !DILocation(line: 1628, column: 9, scope: !3749, atomGroup: 16, atomRank: 1)
!3752 = !DILocation(line: 1629, column: 13, scope: !3753, atomGroup: 17, atomRank: 2)
!3753 = distinct !DILexicalBlock(scope: !3754, file: !29, line: 1629, column: 13)
!3754 = distinct !DILexicalBlock(scope: !3749, file: !29, line: 1628, column: 38)
!3755 = !DILocation(line: 0, scope: !3753)
!3756 = !DILocation(line: 1629, column: 13, scope: !3753, atomGroup: 17, atomRank: 1)
!3757 = !DILocation(line: 1630, column: 29, scope: !3758, atomGroup: 18, atomRank: 2)
!3758 = distinct !DILexicalBlock(scope: !3759, file: !29, line: 1630, column: 17)
!3759 = distinct !DILexicalBlock(scope: !3753, file: !29, line: 1629, column: 19)
!3760 = !DILocation(line: 1630, column: 29, scope: !3758, atomGroup: 18, atomRank: 1)
!3761 = !DILocation(line: 1634, column: 24, scope: !3762, atomGroup: 20, atomRank: 2)
!3762 = distinct !DILexicalBlock(scope: !3763, file: !29, line: 1634, column: 17)
!3763 = distinct !DILexicalBlock(scope: !3753, file: !29, line: 1633, column: 16)
!3764 = !DILocation(line: 1634, column: 24, scope: !3762, atomGroup: 20, atomRank: 1)
!3765 = !DILocation(line: 1639, column: 1, scope: !3685, atomGroup: 22, atomRank: 1)
!3766 = distinct !DISubprogram(name: "BtlMove_ApplyImpulse", scope: !29, file: !29, line: 1643, type: !546, scopeLine: 1643, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3767, keyInstructions: true)
!3767 = !{!3768, !3769, !3770, !3773}
!3768 = !DILocalVariable(name: "chr", arg: 1, scope: !3766, file: !29, line: 1643, type: !84)
!3769 = !DILocalVariable(name: "pose", scope: !3766, file: !29, line: 1644, type: !308)
!3770 = !DILocalVariable(name: "vel", scope: !3771, file: !29, line: 1647, type: !569)
!3771 = distinct !DILexicalBlock(scope: !3772, file: !29, line: 1646, column: 36)
!3772 = distinct !DILexicalBlock(scope: !3766, file: !29, line: 1646, column: 9)
!3773 = !DILocalVariable(name: "len", scope: !3771, file: !29, line: 1648, type: !25)
!3774 = !DILocation(line: 0, scope: !3766)
!3775 = !DILocation(line: 1644, column: 41, scope: !3766, atomGroup: 1, atomRank: 3)
!3776 = !DILocation(line: 1646, column: 10, scope: !3772)
!3777 = !DILocation(line: 1646, column: 10, scope: !3772, atomGroup: 2, atomRank: 2)
!3778 = !DILocation(line: 1646, column: 9, scope: !3772, atomGroup: 2, atomRank: 1)
!3779 = !DILocation(line: 1644, column: 41, scope: !3766, atomGroup: 1, atomRank: 2)
!3780 = !DILocation(line: 1647, column: 44, scope: !3771, atomGroup: 3, atomRank: 2)
!3781 = !DILocation(line: 0, scope: !3771)
!3782 = !DILocation(line: 1650, column: 42, scope: !3771)
!3783 = !DILocation(line: 1650, column: 9, scope: !3771)
!3784 = !DILocation(line: 1651, column: 19, scope: !3771)
!3785 = !DILocation(line: 1651, column: 21, scope: !3771, atomGroup: 4, atomRank: 1)
!3786 = !DILocation(line: 1652, column: 15, scope: !3771, atomGroup: 5, atomRank: 2)
!3787 = !DILocation(line: 1653, column: 17, scope: !3788, atomGroup: 6, atomRank: 2)
!3788 = distinct !DILexicalBlock(scope: !3771, file: !29, line: 1653, column: 13)
!3789 = !DILocation(line: 1653, column: 17, scope: !3788, atomGroup: 6, atomRank: 1)
!3790 = !DILocation(line: 1654, column: 13, scope: !3791)
!3791 = distinct !DILexicalBlock(scope: !3788, file: !29, line: 1653, column: 34)
!3792 = !DILocation(line: 1655, column: 9, scope: !3791)
!3793 = !DILocation(line: 1656, column: 39, scope: !3794)
!3794 = distinct !DILexicalBlock(scope: !3788, file: !29, line: 1655, column: 16)
!3795 = !DILocation(line: 1656, column: 56, scope: !3794)
!3796 = !DILocation(line: 1656, column: 13, scope: !3794)
!3797 = !DILocation(line: 1659, column: 1, scope: !3766, atomGroup: 7, atomRank: 1)
!3798 = !DISubprogram(name: "BtlChars_IsTimeStopped", scope: !29, file: !29, line: 96, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3799 = distinct !DISubprogram(name: "BtlMove_UpdateHoverOffset", scope: !29, file: !29, line: 1662, type: !82, scopeLine: 1662, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3800, keyInstructions: true)
!3800 = !{!3801, !3802, !3803, !3804}
!3801 = !DILocalVariable(name: "chr", arg: 1, scope: !3799, file: !29, line: 1662, type: !84)
!3802 = !DILocalVariable(name: "pose", scope: !3799, file: !29, line: 1663, type: !308)
!3803 = !DILocalVariable(name: "a", scope: !3799, file: !29, line: 1664, type: !25)
!3804 = !DILocalVariable(name: "k", scope: !3805, file: !29, line: 1697, type: !25)
!3805 = distinct !DILexicalBlock(scope: !3806, file: !29, line: 1696, column: 26)
!3806 = distinct !DILexicalBlock(scope: !3799, file: !29, line: 1696, column: 9)
!3807 = !DILocation(line: 0, scope: !3799)
!3808 = !DILocation(line: 1663, column: 41, scope: !3799, atomGroup: 1, atomRank: 3)
!3809 = !DILocation(line: 1663, column: 41, scope: !3799, atomGroup: 1, atomRank: 2)
!3810 = !DILocation(line: 1666, column: 25, scope: !3799)
!3811 = !DILocation(line: 1666, column: 18, scope: !3799)
!3812 = !DILocation(line: 1666, column: 5, scope: !3799)
!3813 = !DILocation(line: 1667, column: 9, scope: !3814)
!3814 = distinct !DILexicalBlock(scope: !3799, file: !29, line: 1667, column: 9)
!3815 = !DILocation(line: 1667, column: 9, scope: !3814, atomGroup: 2, atomRank: 2)
!3816 = !DILocation(line: 1667, column: 9, scope: !3814, atomGroup: 2, atomRank: 1)
!3817 = !DILocation(line: 1668, column: 15, scope: !3818)
!3818 = distinct !DILexicalBlock(scope: !3814, file: !29, line: 1667, column: 38)
!3819 = !DILocation(line: 1668, column: 21, scope: !3818, atomGroup: 3, atomRank: 1)
!3820 = !DILocation(line: 1669, column: 5, scope: !3818)
!3821 = !DILocation(line: 1670, column: 9, scope: !3822)
!3822 = distinct !DILexicalBlock(scope: !3799, file: !29, line: 1670, column: 9)
!3823 = !DILocation(line: 1670, column: 9, scope: !3822, atomGroup: 4, atomRank: 2)
!3824 = !DILocation(line: 1670, column: 9, scope: !3822, atomGroup: 4, atomRank: 1)
!3825 = !DILocation(line: 1673, column: 9, scope: !3826)
!3826 = distinct !DILexicalBlock(scope: !3799, file: !29, line: 1673, column: 9)
!3827 = !DILocation(line: 1673, column: 9, scope: !3826, atomGroup: 6, atomRank: 2)
!3828 = !DILocation(line: 1673, column: 36, scope: !3826, atomGroup: 6, atomRank: 1)
!3829 = !DILocation(line: 1673, column: 39, scope: !3826)
!3830 = !DILocation(line: 1673, column: 39, scope: !3826, atomGroup: 7, atomRank: 2)
!3831 = !DILocation(line: 1673, column: 36, scope: !3826, atomGroup: 7, atomRank: 1)
!3832 = !DILocation(line: 1674, column: 47, scope: !3833)
!3833 = distinct !DILexicalBlock(scope: !3826, file: !29, line: 1673, column: 68)
!3834 = !DILocation(line: 1674, column: 53, scope: !3833)
!3835 = !DILocation(line: 1674, column: 23, scope: !3833, atomGroup: 8, atomRank: 2)
!3836 = !DILocation(line: 1674, column: 21, scope: !3833, atomGroup: 8, atomRank: 1)
!3837 = !DILocation(line: 1675, column: 5, scope: !3833)
!3838 = !DILocation(line: 1676, column: 35, scope: !3839)
!3839 = distinct !DILexicalBlock(scope: !3840, file: !29, line: 1676, column: 13)
!3840 = distinct !DILexicalBlock(scope: !3826, file: !29, line: 1675, column: 12)
!3841 = !DILocation(line: 1676, column: 27, scope: !3839, atomGroup: 9, atomRank: 2)
!3842 = !DILocation(line: 1676, column: 27, scope: !3839, atomGroup: 9, atomRank: 1)
!3843 = !DILocation(line: 1679, column: 25, scope: !3844, atomGroup: 11, atomRank: 2)
!3844 = distinct !DILexicalBlock(scope: !3840, file: !29, line: 1679, column: 13)
!3845 = !DILocation(line: 1679, column: 25, scope: !3844, atomGroup: 11, atomRank: 1)
!3846 = !DILocation(line: 1682, column: 20, scope: !3847, atomGroup: 13, atomRank: 2)
!3847 = distinct !DILexicalBlock(scope: !3840, file: !29, line: 1682, column: 13)
!3848 = !DILocation(line: 1682, column: 20, scope: !3847)
!3849 = !DILocation(line: 1682, column: 20, scope: !3847, atomGroup: 13, atomRank: 1)
!3850 = !DILocation(line: 1683, column: 25, scope: !3851, atomGroup: 14, atomRank: 2)
!3851 = distinct !DILexicalBlock(scope: !3847, file: !29, line: 1682, column: 35)
!3852 = !DILocation(line: 1683, column: 25, scope: !3851, atomGroup: 14, atomRank: 1)
!3853 = !DILocation(line: 1684, column: 29, scope: !3854, atomGroup: 15, atomRank: 2)
!3854 = distinct !DILexicalBlock(scope: !3851, file: !29, line: 1684, column: 17)
!3855 = !DILocation(line: 1684, column: 29, scope: !3854, atomGroup: 15, atomRank: 1)
!3856 = !DILocation(line: 1685, column: 29, scope: !3857, atomGroup: 16, atomRank: 1)
!3857 = distinct !DILexicalBlock(scope: !3854, file: !29, line: 1684, column: 39)
!3858 = !DILocation(line: 1688, column: 25, scope: !3859, atomGroup: 101, atomRank: 1)
!3859 = distinct !DILexicalBlock(scope: !3840, file: !29, line: 1688, column: 13)
!3860 = !DILocation(line: 1688, column: 19, scope: !3859)
!3861 = !DILocation(line: 1688, column: 25, scope: !3859, atomGroup: 17, atomRank: 2)
!3862 = !DILocation(line: 1688, column: 25, scope: !3859, atomGroup: 17, atomRank: 1)
!3863 = !DILocation(line: 1689, column: 25, scope: !3864, atomGroup: 18, atomRank: 2)
!3864 = distinct !DILexicalBlock(scope: !3859, file: !29, line: 1688, column: 35)
!3865 = !DILocation(line: 1689, column: 25, scope: !3864, atomGroup: 18, atomRank: 1)
!3866 = !DILocation(line: 1690, column: 24, scope: !3867, atomGroup: 19, atomRank: 2)
!3867 = distinct !DILexicalBlock(scope: !3864, file: !29, line: 1690, column: 17)
!3868 = !DILocation(line: 1690, column: 24, scope: !3867, atomGroup: 19, atomRank: 1)
!3869 = !DILocation(line: 1691, column: 29, scope: !3870, atomGroup: 20, atomRank: 1)
!3870 = distinct !DILexicalBlock(scope: !3867, file: !29, line: 1690, column: 39)
!3871 = !DILocation(line: 1692, column: 13, scope: !3870)
!3872 = !DILocation(line: 1695, column: 37, scope: !3799)
!3873 = !DILocation(line: 1695, column: 21, scope: !3799)
!3874 = !DILocation(line: 1695, column: 44, scope: !3799, atomGroup: 21, atomRank: 2)
!3875 = !DILocation(line: 1695, column: 17, scope: !3799)
!3876 = !DILocation(line: 1695, column: 19, scope: !3799, atomGroup: 21, atomRank: 1)
!3877 = !DILocation(line: 1696, column: 14, scope: !3806)
!3878 = !DILocation(line: 1696, column: 21, scope: !3806, atomGroup: 22, atomRank: 2)
!3879 = !DILocation(line: 1696, column: 21, scope: !3806, atomGroup: 22, atomRank: 1)
!3880 = !DILocation(line: 1697, column: 36, scope: !3805)
!3881 = !DILocation(line: 1697, column: 18, scope: !3805)
!3882 = !DILocation(line: 1697, column: 41, scope: !3805)
!3883 = !DILocation(line: 1697, column: 58, scope: !3805, atomGroup: 23, atomRank: 2)
!3884 = !DILocation(line: 0, scope: !3805)
!3885 = !DILocation(line: 1699, column: 42, scope: !3805)
!3886 = !DILocation(line: 1699, column: 26, scope: !3805)
!3887 = !DILocation(line: 1699, column: 25, scope: !3805)
!3888 = !DILocation(line: 1699, column: 47, scope: !3805, atomGroup: 24, atomRank: 2)
!3889 = !DILocation(line: 1699, column: 23, scope: !3805, atomGroup: 24, atomRank: 1)
!3890 = !DILocation(line: 1700, column: 41, scope: !3805)
!3891 = !DILocation(line: 1700, column: 25, scope: !3805)
!3892 = !DILocation(line: 1700, column: 46, scope: !3805, atomGroup: 25, atomRank: 2)
!3893 = !DILocation(line: 1700, column: 21, scope: !3805)
!3894 = !DILocation(line: 1700, column: 23, scope: !3805, atomGroup: 25, atomRank: 1)
!3895 = !DILocation(line: 1701, column: 5, scope: !3805)
!3896 = !DILocation(line: 1702, column: 1, scope: !3799, atomGroup: 26, atomRank: 1)
!3897 = distinct !DISubprogram(name: "BtlMove_UpdateDefenseTimers", scope: !29, file: !29, line: 1705, type: !82, scopeLine: 1705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3898, keyInstructions: true)
!3898 = !{!3899, !3900, !3901}
!3899 = !DILocalVariable(name: "chr", arg: 1, scope: !3897, file: !29, line: 1705, type: !84)
!3900 = !DILocalVariable(name: "on", scope: !3897, file: !29, line: 1706, type: !22)
!3901 = !DILocalVariable(name: "hp", scope: !3897, file: !29, line: 1707, type: !25)
!3902 = !DILocation(line: 0, scope: !3897)
!3903 = !DILocation(line: 1706, column: 14, scope: !3897, atomGroup: 1, atomRank: 2)
!3904 = !DILocation(line: 1707, column: 14, scope: !3897, atomGroup: 2, atomRank: 2)
!3905 = !DILocation(line: 1709, column: 10, scope: !3906)
!3906 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1709, column: 9)
!3907 = !DILocation(line: 1709, column: 10, scope: !3906, atomGroup: 3, atomRank: 2)
!3908 = !DILocation(line: 1709, column: 9, scope: !3906, atomGroup: 3, atomRank: 1)
!3909 = !DILocation(line: 1712, column: 9, scope: !3910)
!3910 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1712, column: 9)
!3911 = !DILocation(line: 1712, column: 9, scope: !3910, atomGroup: 5, atomRank: 2)
!3912 = !DILocation(line: 1712, column: 9, scope: !3910, atomGroup: 5, atomRank: 1)
!3913 = !DILocation(line: 1714, column: 14, scope: !3914)
!3914 = distinct !DILexicalBlock(scope: !3910, file: !29, line: 1712, column: 39)
!3915 = !DILocation(line: 1714, column: 22, scope: !3914, atomGroup: 7, atomRank: 1)
!3916 = !DILocation(line: 1715, column: 14, scope: !3914)
!3917 = !DILocation(line: 1715, column: 22, scope: !3914, atomGroup: 8, atomRank: 1)
!3918 = !DILocation(line: 1717, column: 10, scope: !3897)
!3919 = !DILocation(line: 1718, column: 22, scope: !3920, atomGroup: 108, atomRank: 1)
!3920 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1718, column: 9)
!3921 = !DILocation(line: 1717, column: 17, scope: !3897)
!3922 = !DILocation(line: 1717, column: 17, scope: !3897, atomGroup: 9, atomRank: 2)
!3923 = !DILocation(line: 1717, column: 17, scope: !3897, atomGroup: 9, atomRank: 1)
!3924 = !DILocation(line: 1718, column: 22, scope: !3920, atomGroup: 10, atomRank: 2)
!3925 = !DILocation(line: 1718, column: 22, scope: !3920, atomGroup: 10, atomRank: 1)
!3926 = !DILocation(line: 1719, column: 22, scope: !3927, atomGroup: 11, atomRank: 1)
!3927 = distinct !DILexicalBlock(scope: !3920, file: !29, line: 1718, column: 29)
!3928 = !DILocation(line: 1720, column: 13, scope: !3929, atomGroup: 12, atomRank: 2)
!3929 = distinct !DILexicalBlock(scope: !3927, file: !29, line: 1720, column: 13)
!3930 = !DILocation(line: 1720, column: 13, scope: !3929, atomGroup: 12, atomRank: 1)
!3931 = !DILocation(line: 1721, column: 20, scope: !3932, atomGroup: 13, atomRank: 2)
!3932 = distinct !DILexicalBlock(scope: !3933, file: !29, line: 1721, column: 17)
!3933 = distinct !DILexicalBlock(scope: !3929, file: !29, line: 1720, column: 17)
!3934 = !DILocation(line: 1721, column: 20, scope: !3932, atomGroup: 13, atomRank: 1)
!3935 = !DILocation(line: 1722, column: 30, scope: !3936, atomGroup: 14, atomRank: 1)
!3936 = distinct !DILexicalBlock(scope: !3932, file: !29, line: 1721, column: 37)
!3937 = !DILocation(line: 1723, column: 13, scope: !3936)
!3938 = !DILocation(line: 1723, column: 27, scope: !3939, atomGroup: 15, atomRank: 2)
!3939 = distinct !DILexicalBlock(scope: !3932, file: !29, line: 1723, column: 24)
!3940 = !DILocation(line: 1723, column: 27, scope: !3939, atomGroup: 15, atomRank: 1)
!3941 = !DILocation(line: 1724, column: 30, scope: !3942, atomGroup: 16, atomRank: 1)
!3942 = distinct !DILexicalBlock(scope: !3939, file: !29, line: 1723, column: 44)
!3943 = !DILocation(line: 1725, column: 13, scope: !3942)
!3944 = !DILocation(line: 1726, column: 30, scope: !3945, atomGroup: 17, atomRank: 1)
!3945 = distinct !DILexicalBlock(scope: !3939, file: !29, line: 1725, column: 20)
!3946 = !DILocation(line: 1730, column: 13, scope: !3947, atomGroup: 18, atomRank: 2)
!3947 = distinct !DILexicalBlock(scope: !3948, file: !29, line: 1730, column: 13)
!3948 = distinct !DILexicalBlock(scope: !3920, file: !29, line: 1729, column: 12)
!3949 = !DILocation(line: 1730, column: 13, scope: !3947, atomGroup: 18, atomRank: 1)
!3950 = !DILocation(line: 1731, column: 26, scope: !3951, atomGroup: 19, atomRank: 1)
!3951 = distinct !DILexicalBlock(scope: !3947, file: !29, line: 1730, column: 17)
!3952 = !DILocation(line: 1732, column: 9, scope: !3951)
!3953 = !DILocation(line: 1733, column: 18, scope: !3954)
!3954 = distinct !DILexicalBlock(scope: !3948, file: !29, line: 1733, column: 13)
!3955 = !DILocation(line: 1733, column: 25, scope: !3954, atomGroup: 20, atomRank: 2)
!3956 = !DILocation(line: 1733, column: 25, scope: !3954, atomGroup: 20, atomRank: 1)
!3957 = !DILocation(line: 1734, column: 26, scope: !3958, atomGroup: 21, atomRank: 1)
!3958 = distinct !DILexicalBlock(scope: !3954, file: !29, line: 1733, column: 31)
!3959 = !DILocation(line: 1735, column: 9, scope: !3958)
!3960 = !DILocation(line: 1737, column: 10, scope: !3897)
!3961 = !DILocation(line: 1737, column: 17, scope: !3897)
!3962 = !DILocation(line: 1737, column: 17, scope: !3897, atomGroup: 22, atomRank: 2)
!3963 = !DILocation(line: 1737, column: 17, scope: !3897, atomGroup: 22, atomRank: 1)
!3964 = !DILocation(line: 1738, column: 22, scope: !3965, atomGroup: 23, atomRank: 2)
!3965 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1738, column: 9)
!3966 = !DILocation(line: 1738, column: 22, scope: !3965, atomGroup: 23, atomRank: 1)
!3967 = !DILocation(line: 1738, column: 22, scope: !3965, atomGroup: 103, atomRank: 1)
!3968 = !DILocation(line: 0, scope: !3965)
!3969 = !DILocation(line: 1739, column: 22, scope: !3970, atomGroup: 24, atomRank: 1)
!3970 = distinct !DILexicalBlock(scope: !3965, file: !29, line: 1738, column: 29)
!3971 = !DILocation(line: 1740, column: 13, scope: !3972, atomGroup: 25, atomRank: 2)
!3972 = distinct !DILexicalBlock(scope: !3970, file: !29, line: 1740, column: 13)
!3973 = !DILocation(line: 1740, column: 13, scope: !3972, atomGroup: 25, atomRank: 1)
!3974 = !DILocation(line: 1741, column: 17, scope: !3975)
!3975 = distinct !DILexicalBlock(scope: !3976, file: !29, line: 1741, column: 17)
!3976 = distinct !DILexicalBlock(scope: !3972, file: !29, line: 1740, column: 17)
!3977 = !DILocation(line: 1741, column: 17, scope: !3975, atomGroup: 26, atomRank: 2)
!3978 = !DILocation(line: 1741, column: 17, scope: !3975, atomGroup: 26, atomRank: 1)
!3979 = !DILocation(line: 1742, column: 30, scope: !3980, atomGroup: 27, atomRank: 1)
!3980 = distinct !DILexicalBlock(scope: !3975, file: !29, line: 1741, column: 47)
!3981 = !DILocation(line: 1743, column: 13, scope: !3980)
!3982 = !DILocation(line: 1744, column: 30, scope: !3983, atomGroup: 28, atomRank: 1)
!3983 = distinct !DILexicalBlock(scope: !3975, file: !29, line: 1743, column: 20)
!3984 = !DILocation(line: 1748, column: 13, scope: !3985, atomGroup: 29, atomRank: 2)
!3985 = distinct !DILexicalBlock(scope: !3986, file: !29, line: 1748, column: 13)
!3986 = distinct !DILexicalBlock(scope: !3965, file: !29, line: 1747, column: 12)
!3987 = !DILocation(line: 1748, column: 13, scope: !3985, atomGroup: 29, atomRank: 1)
!3988 = !DILocation(line: 1749, column: 26, scope: !3989, atomGroup: 30, atomRank: 1)
!3989 = distinct !DILexicalBlock(scope: !3985, file: !29, line: 1748, column: 17)
!3990 = !DILocation(line: 1750, column: 9, scope: !3989)
!3991 = !DILocation(line: 1752, column: 10, scope: !3897)
!3992 = !DILocation(line: 1752, column: 17, scope: !3897)
!3993 = !DILocation(line: 1752, column: 17, scope: !3897, atomGroup: 31, atomRank: 2)
!3994 = !DILocation(line: 1752, column: 17, scope: !3897, atomGroup: 31, atomRank: 1)
!3995 = !DILocation(line: 1753, column: 22, scope: !3996, atomGroup: 32, atomRank: 2)
!3996 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1753, column: 9)
!3997 = !DILocation(line: 1753, column: 22, scope: !3996, atomGroup: 32, atomRank: 1)
!3998 = !DILocation(line: 1754, column: 22, scope: !3999, atomGroup: 33, atomRank: 1)
!3999 = distinct !DILexicalBlock(scope: !3996, file: !29, line: 1753, column: 29)
!4000 = !DILocation(line: 1755, column: 13, scope: !4001)
!4001 = distinct !DILexicalBlock(scope: !3999, file: !29, line: 1755, column: 13)
!4002 = !DILocation(line: 1755, column: 13, scope: !4001, atomGroup: 34, atomRank: 2)
!4003 = !DILocation(line: 1755, column: 13, scope: !4001, atomGroup: 34, atomRank: 1)
!4004 = !DILocation(line: 1759, column: 13, scope: !4005)
!4005 = distinct !DILexicalBlock(scope: !4006, file: !29, line: 1759, column: 13)
!4006 = distinct !DILexicalBlock(scope: !3996, file: !29, line: 1758, column: 12)
!4007 = !DILocation(line: 1759, column: 13, scope: !4005, atomGroup: 36, atomRank: 2)
!4008 = !DILocation(line: 1759, column: 13, scope: !4005, atomGroup: 36, atomRank: 1)
!4009 = !DILocation(line: 0, scope: !3996)
!4010 = !DILocation(line: 1763, column: 10, scope: !3897)
!4011 = !DILocation(line: 1763, column: 17, scope: !3897)
!4012 = !DILocation(line: 1763, column: 17, scope: !3897, atomGroup: 38, atomRank: 2)
!4013 = !DILocation(line: 1763, column: 17, scope: !3897, atomGroup: 38, atomRank: 1)
!4014 = !DILocation(line: 1764, column: 22, scope: !4015, atomGroup: 39, atomRank: 2)
!4015 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1764, column: 9)
!4016 = !DILocation(line: 1764, column: 22, scope: !4015, atomGroup: 39, atomRank: 1)
!4017 = !DILocation(line: 1765, column: 22, scope: !4018, atomGroup: 40, atomRank: 1)
!4018 = distinct !DILexicalBlock(scope: !4015, file: !29, line: 1764, column: 29)
!4019 = !DILocation(line: 1766, column: 13, scope: !4020)
!4020 = distinct !DILexicalBlock(scope: !4018, file: !29, line: 1766, column: 13)
!4021 = !DILocation(line: 1766, column: 13, scope: !4020, atomGroup: 41, atomRank: 2)
!4022 = !DILocation(line: 1766, column: 47, scope: !4020, atomGroup: 41, atomRank: 1)
!4023 = !DILocation(line: 1766, column: 51, scope: !4020)
!4024 = !DILocation(line: 1766, column: 75, scope: !4020)
!4025 = !DILocation(line: 1766, column: 75, scope: !4020, atomGroup: 42, atomRank: 2)
!4026 = !DILocation(line: 1766, column: 47, scope: !4020, atomGroup: 42, atomRank: 1)
!4027 = !DILocation(line: 1767, column: 26, scope: !4028, atomGroup: 43, atomRank: 1)
!4028 = distinct !DILexicalBlock(scope: !4020, file: !29, line: 1766, column: 84)
!4029 = !DILocation(line: 1768, column: 9, scope: !4028)
!4030 = !DILocation(line: 1770, column: 10, scope: !3897)
!4031 = !DILocation(line: 1770, column: 17, scope: !3897)
!4032 = !DILocation(line: 1770, column: 17, scope: !3897, atomGroup: 44, atomRank: 2)
!4033 = !DILocation(line: 1771, column: 22, scope: !4034, atomGroup: 45, atomRank: 2)
!4034 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1771, column: 9)
!4035 = !DILocation(line: 1771, column: 22, scope: !4034, atomGroup: 45, atomRank: 1)
!4036 = !DILocation(line: 1777, column: 10, scope: !3897)
!4037 = !DILocation(line: 1777, column: 17, scope: !3897)
!4038 = !DILocation(line: 1777, column: 17, scope: !3897, atomGroup: 49, atomRank: 2)
!4039 = !DILocation(line: 1777, column: 17, scope: !3897, atomGroup: 49, atomRank: 1)
!4040 = !DILocation(line: 1778, column: 22, scope: !4041, atomGroup: 50, atomRank: 2)
!4041 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1778, column: 9)
!4042 = !DILocation(line: 1778, column: 22, scope: !4041, atomGroup: 50, atomRank: 1)
!4043 = !DILocation(line: 1779, column: 22, scope: !4044, atomGroup: 51, atomRank: 1)
!4044 = distinct !DILexicalBlock(scope: !4041, file: !29, line: 1778, column: 29)
!4045 = !DILocation(line: 1780, column: 13, scope: !4046, atomGroup: 52, atomRank: 1)
!4046 = distinct !DILexicalBlock(scope: !4044, file: !29, line: 1780, column: 13)
!4047 = !DILocation(line: 1781, column: 17, scope: !4048)
!4048 = distinct !DILexicalBlock(scope: !4049, file: !29, line: 1781, column: 17)
!4049 = distinct !DILexicalBlock(scope: !4046, file: !29, line: 1780, column: 17)
!4050 = !DILocation(line: 1781, column: 17, scope: !4048, atomGroup: 53, atomRank: 2)
!4051 = !DILocation(line: 1788, column: 13, scope: !4052, atomGroup: 56, atomRank: 1)
!4052 = distinct !DILexicalBlock(scope: !4053, file: !29, line: 1788, column: 13)
!4053 = distinct !DILexicalBlock(scope: !4041, file: !29, line: 1787, column: 12)
!4054 = !DILocation(line: 0, scope: !4041)
!4055 = !DILocation(line: 1792, column: 9, scope: !4056)
!4056 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1792, column: 9)
!4057 = !DILocation(line: 1792, column: 33, scope: !4056)
!4058 = !DILocation(line: 1792, column: 33, scope: !4056, atomGroup: 58, atomRank: 2)
!4059 = !DILocation(line: 0, scope: !4056)
!4060 = !DILocation(line: 1792, column: 33, scope: !4056, atomGroup: 58, atomRank: 1)
!4061 = !DILocation(line: 1793, column: 21, scope: !4062)
!4062 = distinct !DILexicalBlock(scope: !4056, file: !29, line: 1792, column: 38)
!4063 = !DILocation(line: 1794, column: 26, scope: !4064, atomGroup: 60, atomRank: 1)
!4064 = distinct !DILexicalBlock(scope: !4062, file: !29, line: 1794, column: 13)
!4065 = !DILocation(line: 1797, column: 13, scope: !4066, atomGroup: 62, atomRank: 1)
!4066 = distinct !DILexicalBlock(scope: !4062, file: !29, line: 1797, column: 13)
!4067 = !DILocation(line: 1803, column: 9, scope: !4068)
!4068 = distinct !DILexicalBlock(scope: !3897, file: !29, line: 1803, column: 9)
!4069 = !DILocation(line: 1803, column: 9, scope: !4068, atomGroup: 65, atomRank: 2)
!4070 = !DILocation(line: 1803, column: 37, scope: !4068, atomGroup: 65, atomRank: 1)
!4071 = !DILocation(line: 1803, column: 40, scope: !4068)
!4072 = !DILocation(line: 1803, column: 40, scope: !4068, atomGroup: 66, atomRank: 2)
!4073 = !DILocation(line: 1803, column: 37, scope: !4068, atomGroup: 66, atomRank: 1)
!4074 = !DILocation(line: 1804, column: 22, scope: !4075, atomGroup: 67, atomRank: 1)
!4075 = distinct !DILexicalBlock(scope: !4068, file: !29, line: 1803, column: 73)
!4076 = !DILocation(line: 1805, column: 5, scope: !4075)
!4077 = !DILocation(line: 1806, column: 1, scope: !3897, atomGroup: 68, atomRank: 1)
!4078 = !DISubprogram(name: "BtlInput_TestAction", scope: !29, file: !29, line: 97, type: !4079, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4079 = !DISubroutineType(types: !4080)
!4080 = !{!22, !84, !22, !22}
!4081 = !DISubprogram(name: "BtlMember_GetHealthRatio", scope: !29, file: !29, line: 98, type: !958, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4082 = !DISubprogram(name: "BtlParam_GetFlags2", scope: !29, file: !29, line: 100, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4083 = !DISubprogram(name: "BtlMember_HasAbility", scope: !29, file: !29, line: 99, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4084 = !DISubprogram(name: "BtlOpp_GetSnapPos", scope: !29, file: !29, line: 94, type: !2978, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4085 = !DISubprogram(name: "BtlChar_GetSnapDelta", scope: !29, file: !29, line: 95, type: !4086, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4086 = !DISubroutineType(types: !4087)
!4087 = !{null, !84, !320, !22, !22}
!4088 = !DISubprogram(name: "__fpclassifyf", scope: !4089, file: !4089, line: 398, type: !4090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4089 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!4090 = !DISubroutineType(types: !4091)
!4091 = !{!24, !16}
