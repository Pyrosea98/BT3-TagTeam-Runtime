; ModuleID = '/src/src/battle/btl_facade.c'
source_filename = "/src/src/battle/btl_facade.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlFacade_ShakeCamera(float noundef %0) local_unnamed_addr #0 !dbg !23 {
    #dbg_value(float %0, !32, !DIExpression(), !33)
  tail call void @DemoCam_AddShake(float noundef %0) #4, !dbg !34
  ret i32 1, !dbg !35
}

; Function Attrs: noimplicitfloat
declare !dbg !36 dso_local void @DemoCam_AddShake(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetFixedCamera(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !39 {
    #dbg_value(ptr %0, !47, !DIExpression(), !49)
    #dbg_value(ptr %1, !48, !DIExpression(), !49)
  tail call void @DemoCam_SetFixedPose(ptr noundef %0, ptr noundef %1) #4, !dbg !50
  ret void, !dbg !51
}

; Function Attrs: noimplicitfloat
declare !dbg !52 dso_local void @DemoCam_SetFixedPose(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_GetFixedCamera(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !53 {
    #dbg_value(ptr %0, !55, !DIExpression(), !57)
    #dbg_value(ptr %1, !56, !DIExpression(), !57)
  tail call void @DemoCam_GetFixedPose(ptr noundef %0, ptr noundef %1) #4, !dbg !58
  ret void, !dbg !59
}

; Function Attrs: noimplicitfloat
declare !dbg !60 dso_local void @DemoCam_GetFixedPose(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ClearFixedCamera() local_unnamed_addr #0 !dbg !61 {
  tail call void @DemoCam_ClearFixed() #4, !dbg !64
  ret void, !dbg !65
}

; Function Attrs: noimplicitfloat
declare !dbg !66 dso_local void @DemoCam_ClearFixed() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetObjSubState14(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !67 {
    #dbg_value(i32 %0, !71, !DIExpression(), !77)
    #dbg_value(i32 %1, !72, !DIExpression(), !77)
    #dbg_value(i32 %1, !73, !DIExpression(), !78)
  %3 = tail call i32 @BattleSide_GetObjId(i32 noundef %0) #4, !dbg !79
  %4 = tail call ptr @BtlObj_Get(i32 noundef %3) #4, !dbg !80
    #dbg_value(ptr %4, !75, !DIExpression(), !78)
  tail call void @BtlObj_SetSubState(ptr noundef %4, i32 noundef 14, i32 noundef %1) #4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !83 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !86 dso_local i32 @BattleSide_GetObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !90 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_EndObjSubState3(i32 noundef %0) local_unnamed_addr #0 !dbg !93 {
    #dbg_value(i32 %0, !97, !DIExpression(), !100)
  %2 = tail call i32 @BattleSide_GetObjId(i32 noundef %0) #4, !dbg !101
  %3 = tail call ptr @BtlObj_Get(i32 noundef %2) #4, !dbg !102
    #dbg_value(ptr addrspace(271) poison, !98, !DIExpression(), !100)
  %4 = tail call i32 @BtlObj_GetSubState(ptr noundef %3) #4, !dbg !103
  %5 = icmp eq i32 %4, 3, !dbg !105
  br i1 %5, label %6, label %7, !dbg !106

6:                                                ; preds = %1
  tail call void @BtlObj_SetSubState(ptr noundef %3, i32 noundef 0, i32 noundef -1) #4, !dbg !107
  br label %7, !dbg !109

7:                                                ; preds = %6, %1
  ret void, !dbg !110
}

; Function Attrs: noimplicitfloat
declare !dbg !111 dso_local i32 @BtlObj_GetSubState(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCpuParam8(i32 noundef %0) local_unnamed_addr #0 !dbg !114 {
    #dbg_value(i32 %0, !116, !DIExpression(), !117)
  tail call void @BtlAiMgr_SetLevel(i32 noundef 0, i32 noundef %0) #4, !dbg !118
  tail call void @BtlAiMgr_SetLevel(i32 noundef 1, i32 noundef %0) #4, !dbg !119
  ret void, !dbg !120
}

; Function Attrs: noimplicitfloat
declare !dbg !121 dso_local void @BtlAiMgr_SetLevel(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCpuParam4(i32 noundef %0) local_unnamed_addr #0 !dbg !122 {
    #dbg_value(i32 %0, !124, !DIExpression(), !125)
  tail call void @BtlAiMgr_SetType(i32 noundef 0, i32 noundef %0) #4, !dbg !126
  tail call void @BtlAiMgr_SetType(i32 noundef 1, i32 noundef %0) #4, !dbg !127
  ret void, !dbg !128
}

; Function Attrs: noimplicitfloat
declare !dbg !129 dso_local void @BtlAiMgr_SetType(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCharPos(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !130 {
    #dbg_value(i32 %0, !134, !DIExpression(), !136)
    #dbg_value(ptr %1, !135, !DIExpression(), !136)
  tail call void @BtlCtrl_SetPos(i32 noundef %0, ptr noundef %1) #4, !dbg !137
  ret void, !dbg !138
}

; Function Attrs: noimplicitfloat
declare !dbg !139 dso_local void @BtlCtrl_SetPos(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCharRot(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !140 {
    #dbg_value(i32 %0, !142, !DIExpression(), !144)
    #dbg_value(ptr %1, !143, !DIExpression(), !144)
  tail call void @BtlCtrl_SetRot(i32 noundef %0, ptr noundef %1) #4, !dbg !145
  ret void, !dbg !146
}

; Function Attrs: noimplicitfloat
declare !dbg !147 dso_local void @BtlCtrl_SetRot(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_PlayCharMotion(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !148 {
    #dbg_value(i32 %0, !152, !DIExpression(), !156)
    #dbg_value(i32 %1, !153, !DIExpression(), !156)
    #dbg_value(i32 %2, !154, !DIExpression(), !156)
    #dbg_value(float %3, !155, !DIExpression(), !156)
  tail call void @BtlCtrl_PlayMotion(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3) #4, !dbg !157
  ret void, !dbg !158
}

; Function Attrs: noimplicitfloat
declare !dbg !159 dso_local void @BtlCtrl_PlayMotion(i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFacade_IsCharMotionPlaying(i32 noundef %0) local_unnamed_addr #0 !dbg !160 {
    #dbg_value(i32 %0, !162, !DIExpression(), !163)
  %2 = tail call i32 @BtlCtrl_IsMotionPlaying(i32 noundef %0) #4, !dbg !164
  ret i32 %2, !dbg !165
}

; Function Attrs: noimplicitfloat
declare !dbg !166 dso_local i32 @BtlCtrl_IsMotionPlaying(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFacade_IsCharAction4(i32 noundef %0) local_unnamed_addr #0 !dbg !167 {
    #dbg_value(i32 %0, !169, !DIExpression(), !170)
  %2 = tail call i32 @BtlCtrl_IsAction4(i32 noundef %0) #4, !dbg !171
  ret i32 %2, !dbg !172
}

; Function Attrs: noimplicitfloat
declare !dbg !173 dso_local i32 @BtlCtrl_IsAction4(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_StopCharMotion(i32 noundef %0) local_unnamed_addr #0 !dbg !174 {
    #dbg_value(i32 %0, !176, !DIExpression(), !177)
  tail call void @BtlCtrl_StopMotion(i32 noundef %0) #4, !dbg !178
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local void @BtlCtrl_StopMotion(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCtrlFE(i32 noundef %0) local_unnamed_addr #0 !dbg !181 {
    #dbg_value(i32 %0, !183, !DIExpression(), !184)
  tail call void @BtlCtrl_SetAuraOn(i32 noundef %0) #4, !dbg !185
  ret void, !dbg !186
}

; Function Attrs: noimplicitfloat
declare !dbg !187 dso_local void @BtlCtrl_SetAuraOn(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCtrlFF(i32 noundef %0) local_unnamed_addr #0 !dbg !188 {
    #dbg_value(i32 %0, !190, !DIExpression(), !191)
  tail call void @BtlCtrl_SetAuraOff(i32 noundef %0) #4, !dbg !192
  ret void, !dbg !193
}

; Function Attrs: noimplicitfloat
declare !dbg !194 dso_local void @BtlCtrl_SetAuraOff(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCtrl101(i32 noundef %0) local_unnamed_addr #0 !dbg !195 {
    #dbg_value(i32 %0, !197, !DIExpression(), !198)
  tail call void @BtlCtrl_SetChargeFx(i32 noundef %0, i32 noundef 1) #4, !dbg !199
  ret void, !dbg !200
}

; Function Attrs: noimplicitfloat
declare !dbg !201 dso_local void @BtlCtrl_SetChargeFx(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ClearCtrl101(i32 noundef %0) local_unnamed_addr #0 !dbg !202 {
    #dbg_value(i32 %0, !204, !DIExpression(), !205)
  tail call void @BtlCtrl_SetChargeFx(i32 noundef %0, i32 noundef 0) #4, !dbg !206
  ret void, !dbg !207
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCtrl102(i32 noundef %0) local_unnamed_addr #0 !dbg !208 {
    #dbg_value(i32 %0, !210, !DIExpression(), !211)
  tail call void @BtlCtrl_BurstChargeFx(i32 noundef %0) #4, !dbg !212
  ret void, !dbg !213
}

; Function Attrs: noimplicitfloat
declare !dbg !214 dso_local void @BtlCtrl_BurstChargeFx(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ClearCtrl100(i32 noundef %0) local_unnamed_addr #0 !dbg !215 {
    #dbg_value(i32 %0, !217, !DIExpression(), !218)
  tail call void @BtlCtrl_ClearHidden(i32 noundef %0) #4, !dbg !219
  ret void, !dbg !220
}

; Function Attrs: noimplicitfloat
declare !dbg !221 dso_local void @BtlCtrl_ClearHidden(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCtrl100(i32 noundef %0) local_unnamed_addr #0 !dbg !222 {
    #dbg_value(i32 %0, !224, !DIExpression(), !225)
  tail call void @BtlCtrl_SetHidden(i32 noundef %0) #4, !dbg !226
  ret void, !dbg !227
}

; Function Attrs: noimplicitfloat
declare !dbg !228 dso_local void @BtlCtrl_SetHidden(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetCtrl10D(i32 noundef %0) local_unnamed_addr #0 !dbg !229 {
    #dbg_value(i32 %0, !231, !DIExpression(), !232)
  tail call void @BtlCtrl_SetFlag10D(i32 noundef %0) #4, !dbg !233
  ret void, !dbg !234
}

; Function Attrs: noimplicitfloat
declare !dbg !235 dso_local void @BtlCtrl_SetFlag10D(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ClearCtrl10D(i32 noundef %0) local_unnamed_addr #0 !dbg !236 {
    #dbg_value(i32 %0, !238, !DIExpression(), !239)
  tail call void @BtlCtrl_ClearFlag10D(i32 noundef %0) #4, !dbg !240
  ret void, !dbg !241
}

; Function Attrs: noimplicitfloat
declare !dbg !242 dso_local void @BtlCtrl_ClearFlag10D(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFacade_GetActiveMember(i32 noundef %0) local_unnamed_addr #0 !dbg !243 {
    #dbg_value(i32 %0, !245, !DIExpression(), !246)
  %2 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !247
  ret i32 %2, !dbg !248
}

; Function Attrs: noimplicitfloat
declare !dbg !249 dso_local i32 @BtlCtrl_GetActiveMember(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_NotifyMemberItems(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !250 {
    #dbg_value(i32 %0, !252, !DIExpression(), !254)
    #dbg_value(i32 %1, !253, !DIExpression(), !254)
  tail call void @BtlCtrl_ReloadMemberBonus(i32 noundef %0, i32 noundef %1) #4, !dbg !255
  tail call void @BtlCtrl_ReloadMemberAbilities(i32 noundef %0, i32 noundef %1) #4, !dbg !256
  ret void, !dbg !257
}

; Function Attrs: noimplicitfloat
declare !dbg !258 dso_local void @BtlCtrl_ReloadMemberBonus(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !259 dso_local void @BtlCtrl_ReloadMemberAbilities(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetMemberItems(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !260 {
  %4 = alloca [8 x i16], align 16, !DIAssignID !280
    #dbg_assign(i1 poison, !273, !DIExpression(), !280, ptr %4, !DIExpression(), !281)
    #dbg_value(i32 %0, !270, !DIExpression(), !281)
    #dbg_value(i32 %1, !271, !DIExpression(), !281)
    #dbg_value(ptr %2, !272, !DIExpression(), !281)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !282
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 16) #4, !dbg !283
    #dbg_value(i32 0, !274, !DIExpression(), !281)
    #dbg_value(i64 0, !274, !DIExpression(), !281)
  %6 = load i16, ptr %2, align 2, !dbg !284
  %7 = add i16 %6, 1, !dbg !287
  store i16 %7, ptr %4, align 16, !dbg !288
    #dbg_value(i64 1, !274, !DIExpression(), !281)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !289
  %9 = load i16, ptr %8, align 2, !dbg !284
  %10 = add i16 %9, 1, !dbg !290
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 2, !dbg !291
  store i16 %10, ptr %11, align 2, !dbg !292
    #dbg_value(i64 2, !274, !DIExpression(), !281)
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !289
  %13 = load i16, ptr %12, align 2, !dbg !284
  %14 = add i16 %13, 1, !dbg !293
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !291
  store i16 %14, ptr %15, align 4, !dbg !294
    #dbg_value(i64 3, !274, !DIExpression(), !281)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !289
  %17 = load i16, ptr %16, align 2, !dbg !284
  %18 = add i16 %17, 1, !dbg !295
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 6, !dbg !291
  store i16 %18, ptr %19, align 2, !dbg !296
    #dbg_value(i64 4, !274, !DIExpression(), !281)
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !289
  %21 = load i16, ptr %20, align 2, !dbg !284
  %22 = add i16 %21, 1, !dbg !297
  %23 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !291
  store i16 %22, ptr %23, align 8, !dbg !298
    #dbg_value(i64 5, !274, !DIExpression(), !281)
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !289
  %25 = load i16, ptr %24, align 2, !dbg !284
  %26 = add i16 %25, 1, !dbg !299
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 10, !dbg !291
  store i16 %26, ptr %27, align 2, !dbg !300
    #dbg_value(i64 6, !274, !DIExpression(), !281)
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !289
  %29 = load i16, ptr %28, align 2, !dbg !284
  %30 = add i16 %29, 1, !dbg !301
  %31 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !291
  store i16 %30, ptr %31, align 4, !dbg !302
    #dbg_value(i64 7, !274, !DIExpression(), !281)
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !289
  %33 = load i16, ptr %32, align 2, !dbg !284
  %34 = add i16 %33, 1, !dbg !303
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 14, !dbg !291
  store i16 %34, ptr %35, align 2, !dbg !304
    #dbg_value(i64 8, !274, !DIExpression(), !281)
  call void @BattleSide_SetMemberItems(i32 noundef %0, i32 noundef %1, ptr noundef nonnull %4) #4, !dbg !305
  %36 = icmp eq i32 %1, -1, !dbg !306
  br i1 %36, label %37, label %39, !dbg !307

37:                                               ; preds = %3
  %38 = call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !308
    #dbg_value(i32 %38, !275, !DIExpression(), !309)
    #dbg_value(i32 %0, !279, !DIExpression(), !309)
    #dbg_value(i32 %0, !252, !DIExpression(), !310)
    #dbg_value(i32 %38, !253, !DIExpression(), !310)
  br label %39, !dbg !312

39:                                               ; preds = %3, %37
  %40 = phi i32 [ %38, %37 ], [ %1, %3 ]
  call void @BtlCtrl_ReloadMemberBonus(i32 noundef %0, i32 noundef %40) #4, !dbg !313
  call void @BtlCtrl_ReloadMemberAbilities(i32 noundef %0, i32 noundef %40) #4, !dbg !315
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !316
  ret void, !dbg !317
}

; Function Attrs: noimplicitfloat
declare !dbg !318 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !323 dso_local void @BattleSide_SetMemberItems(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_AddHp(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !327 {
    #dbg_value(i32 %0, !331, !DIExpression(), !340)
    #dbg_value(i32 %1, !332, !DIExpression(), !340)
    #dbg_value(float %2, !333, !DIExpression(), !340)
  %4 = icmp eq i32 %1, -1, !dbg !341
  br i1 %4, label %5, label %7, !dbg !342

5:                                                ; preds = %3
    #dbg_value(float %2, !334, !DIExpression(), !343)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !344
    #dbg_value(i32 %6, !338, !DIExpression(), !343)
    #dbg_value(i32 %0, !339, !DIExpression(), !343)
  br label %7, !dbg !345

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_AddHp(i32 noundef %0, i32 noundef %8, float noundef %2) #4, !dbg !346
  ret void, !dbg !347
}

; Function Attrs: noimplicitfloat
declare !dbg !348 dso_local void @BtlCtrl_AddHp(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_RaiseHp(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !349 {
    #dbg_value(i32 %0, !351, !DIExpression(), !360)
    #dbg_value(i32 %1, !352, !DIExpression(), !360)
    #dbg_value(float %2, !353, !DIExpression(), !360)
  %4 = icmp eq i32 %1, -1, !dbg !361
  br i1 %4, label %5, label %7, !dbg !362

5:                                                ; preds = %3
    #dbg_value(float %2, !354, !DIExpression(), !363)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !364
    #dbg_value(i32 %6, !358, !DIExpression(), !363)
    #dbg_value(i32 %0, !359, !DIExpression(), !363)
  br label %7, !dbg !365

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_RaiseHp(i32 noundef %0, i32 noundef %8, float noundef %2) #4, !dbg !366
  ret void, !dbg !367
}

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local void @BtlCtrl_RaiseHp(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_LowerHp(i32 noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !369 {
    #dbg_value(i32 %0, !371, !DIExpression(), !380)
    #dbg_value(i32 %1, !372, !DIExpression(), !380)
    #dbg_value(float %2, !373, !DIExpression(), !380)
  %4 = fcmp ugt float %2, 0.000000e+00, !dbg !381
  br i1 %4, label %9, label %5, !dbg !383

5:                                                ; preds = %3
  %6 = icmp eq i32 %0, 0, !dbg !384
  %7 = select i1 %6, i32 74, i32 72
  %8 = select i1 %6, i32 72, i32 74
  tail call void @BtlEvent_Raise(i32 noundef 0, i32 noundef %7) #4, !dbg !387
  tail call void @BtlEvent_Raise(i32 noundef 1, i32 noundef %8) #4, !dbg !387
  br label %9, !dbg !388

9:                                                ; preds = %5, %3
  %10 = icmp eq i32 %1, -1, !dbg !388
  br i1 %10, label %11, label %13, !dbg !389

11:                                               ; preds = %9
    #dbg_value(float %2, !374, !DIExpression(), !390)
  %12 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !391
    #dbg_value(i32 %12, !378, !DIExpression(), !390)
    #dbg_value(i32 %0, !379, !DIExpression(), !390)
  br label %13, !dbg !392

13:                                               ; preds = %9, %11
  %14 = phi i32 [ %12, %11 ], [ %1, %9 ]
  tail call void @BtlCtrl_LowerHp(i32 noundef %0, i32 noundef %14, float noundef %2) #4, !dbg !393
  ret void, !dbg !394
}

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local void @BtlCtrl_LowerHp(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_AddGaugeC(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !397 {
    #dbg_value(i32 %0, !401, !DIExpression(), !410)
    #dbg_value(i32 %1, !402, !DIExpression(), !410)
    #dbg_value(i32 %2, !403, !DIExpression(), !410)
  %4 = icmp eq i32 %1, -1, !dbg !411
  br i1 %4, label %5, label %7, !dbg !412

5:                                                ; preds = %3
    #dbg_value(i32 %2, !404, !DIExpression(), !413)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !414
    #dbg_value(i32 %6, !408, !DIExpression(), !413)
    #dbg_value(i32 %0, !409, !DIExpression(), !413)
  br label %7, !dbg !415

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_AddKi(i32 noundef %0, i32 noundef %8, i32 noundef %2) #4, !dbg !416
  ret void, !dbg !417
}

; Function Attrs: noimplicitfloat
declare !dbg !418 dso_local void @BtlCtrl_AddKi(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_RaiseGaugeC(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !419 {
    #dbg_value(i32 %0, !421, !DIExpression(), !430)
    #dbg_value(i32 %1, !422, !DIExpression(), !430)
    #dbg_value(i32 %2, !423, !DIExpression(), !430)
  %4 = icmp eq i32 %1, -1, !dbg !431
  br i1 %4, label %5, label %7, !dbg !432

5:                                                ; preds = %3
    #dbg_value(i32 %2, !424, !DIExpression(), !433)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !434
    #dbg_value(i32 %6, !428, !DIExpression(), !433)
    #dbg_value(i32 %0, !429, !DIExpression(), !433)
  br label %7, !dbg !435

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_RaiseKi(i32 noundef %0, i32 noundef %8, i32 noundef %2) #4, !dbg !436
  ret void, !dbg !437
}

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local void @BtlCtrl_RaiseKi(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_LowerGaugeC(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !439 {
    #dbg_value(i32 %0, !441, !DIExpression(), !450)
    #dbg_value(i32 %1, !442, !DIExpression(), !450)
    #dbg_value(i32 %2, !443, !DIExpression(), !450)
  %4 = icmp eq i32 %1, -1, !dbg !451
  br i1 %4, label %5, label %7, !dbg !452

5:                                                ; preds = %3
    #dbg_value(i32 %2, !444, !DIExpression(), !453)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !454
    #dbg_value(i32 %6, !448, !DIExpression(), !453)
    #dbg_value(i32 %0, !449, !DIExpression(), !453)
  br label %7, !dbg !455

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_LowerKi(i32 noundef %0, i32 noundef %8, i32 noundef %2) #4, !dbg !456
  ret void, !dbg !457
}

; Function Attrs: noimplicitfloat
declare !dbg !458 dso_local void @BtlCtrl_LowerKi(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_AddGauge14(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !459 {
    #dbg_value(i32 %0, !461, !DIExpression(), !470)
    #dbg_value(i32 %1, !462, !DIExpression(), !470)
    #dbg_value(i32 %2, !463, !DIExpression(), !470)
  %4 = icmp eq i32 %1, -1, !dbg !471
  br i1 %4, label %5, label %7, !dbg !472

5:                                                ; preds = %3
    #dbg_value(i32 %2, !464, !DIExpression(), !473)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !474
    #dbg_value(i32 %6, !468, !DIExpression(), !473)
    #dbg_value(i32 %0, !469, !DIExpression(), !473)
  br label %7, !dbg !475

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_AddBlast(i32 noundef %0, i32 noundef %8, i32 noundef %2) #4, !dbg !476
  ret void, !dbg !477
}

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local void @BtlCtrl_AddBlast(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_RaiseGauge14(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !479 {
    #dbg_value(i32 %0, !481, !DIExpression(), !490)
    #dbg_value(i32 %1, !482, !DIExpression(), !490)
    #dbg_value(i32 %2, !483, !DIExpression(), !490)
  %4 = icmp eq i32 %1, -1, !dbg !491
  br i1 %4, label %5, label %7, !dbg !492

5:                                                ; preds = %3
    #dbg_value(i32 %2, !484, !DIExpression(), !493)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !494
    #dbg_value(i32 %6, !488, !DIExpression(), !493)
    #dbg_value(i32 %0, !489, !DIExpression(), !493)
  br label %7, !dbg !495

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_RaiseBlast(i32 noundef %0, i32 noundef %8, i32 noundef %2) #4, !dbg !496
  ret void, !dbg !497
}

; Function Attrs: noimplicitfloat
declare !dbg !498 dso_local void @BtlCtrl_RaiseBlast(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_LowerGauge14(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !499 {
    #dbg_value(i32 %0, !501, !DIExpression(), !510)
    #dbg_value(i32 %1, !502, !DIExpression(), !510)
    #dbg_value(i32 %2, !503, !DIExpression(), !510)
  %4 = icmp eq i32 %1, -1, !dbg !511
  br i1 %4, label %5, label %7, !dbg !512

5:                                                ; preds = %3
    #dbg_value(i32 %2, !504, !DIExpression(), !513)
  %6 = tail call i32 @BtlCtrl_GetActiveMember(i32 noundef %0) #4, !dbg !514
    #dbg_value(i32 %6, !508, !DIExpression(), !513)
    #dbg_value(i32 %0, !509, !DIExpression(), !513)
  br label %7, !dbg !515

7:                                                ; preds = %3, %5
  %8 = phi i32 [ %6, %5 ], [ %1, %3 ]
  tail call void @BtlCtrl_LowerBlast(i32 noundef %0, i32 noundef %8, i32 noundef %2) #4, !dbg !516
  ret void, !dbg !517
}

; Function Attrs: noimplicitfloat
declare !dbg !518 dso_local void @BtlCtrl_LowerBlast(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetMaxPower(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !519 {
    #dbg_value(i32 %0, !521, !DIExpression(), !523)
    #dbg_value(i32 %1, !522, !DIExpression(), !523)
  tail call void @BtlCtrl_SetMaxPower(i32 noundef %0, i32 noundef %1) #4, !dbg !524
  ret void, !dbg !525
}

; Function Attrs: noimplicitfloat
declare !dbg !526 dso_local void @BtlCtrl_SetMaxPower(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_Transform(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !527 {
    #dbg_value(i32 %0, !529, !DIExpression(), !531)
    #dbg_value(i32 %1, !530, !DIExpression(), !531)
  %3 = tail call i32 @BtlCtrl_Transform(i32 noundef %0, i32 noundef %1) #4, !dbg !532
  %4 = icmp eq i32 %3, 0, !dbg !534
  br i1 %4, label %6, label %5, !dbg !535

5:                                                ; preds = %2
  tail call void @BtlEvent_SetWaitOff(i32 noundef 0) #4, !dbg !536
  br label %6, !dbg !538

6:                                                ; preds = %5, %2
  ret void, !dbg !539
}

; Function Attrs: noimplicitfloat
declare !dbg !540 dso_local i32 @BtlCtrl_Transform(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local void @BtlEvent_SetWaitOff(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_Fuse(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !544 {
    #dbg_value(i32 %0, !546, !DIExpression(), !548)
    #dbg_value(i32 %1, !547, !DIExpression(), !548)
  %3 = tail call i32 @BtlCtrl_Fuse(i32 noundef %0, i32 noundef %1) #4, !dbg !549
  %4 = icmp eq i32 %3, 0, !dbg !551
  br i1 %4, label %6, label %5, !dbg !552

5:                                                ; preds = %2
  tail call void @BtlEvent_SetWaitOff(i32 noundef 0) #4, !dbg !553
  br label %6, !dbg !555

6:                                                ; preds = %5, %2
  ret void, !dbg !556
}

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local i32 @BtlCtrl_Fuse(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ChangeMember(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !558 {
    #dbg_value(i32 %0, !560, !DIExpression(), !562)
    #dbg_value(i32 %1, !561, !DIExpression(), !562)
  %3 = tail call i32 @BtlCtrl_ChangeMember(i32 noundef %0, i32 noundef %1) #4, !dbg !563
  %4 = icmp eq i32 %3, 0, !dbg !565
  br i1 %4, label %6, label %5, !dbg !566

5:                                                ; preds = %2
  tail call void @BtlEvent_SetWaitOff(i32 noundef 0) #4, !dbg !567
  br label %6, !dbg !569

6:                                                ; preds = %5, %2
  ret void, !dbg !570
}

; Function Attrs: noimplicitfloat
declare !dbg !571 dso_local i32 @BtlCtrl_ChangeMember(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_PulseCtrl10D(i32 noundef %0) local_unnamed_addr #0 !dbg !572 {
    #dbg_value(i32 %0, !574, !DIExpression(), !575)
    #dbg_value(i32 %0, !238, !DIExpression(), !576)
  tail call void @BtlCtrl_ClearFlag10D(i32 noundef %0) #4, !dbg !578
    #dbg_value(i32 %0, !231, !DIExpression(), !579)
  tail call void @BtlCtrl_SetFlag10D(i32 noundef %0) #4, !dbg !581
  ret void, !dbg !582
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlFacade_AreBothInterruptible() local_unnamed_addr #0 !dbg !583 {
  %1 = tail call i32 @BtlCtrl_IsInterruptible(i32 noundef 0) #4, !dbg !586
  %2 = icmp eq i32 %1, 0, !dbg !588
  br i1 %2, label %6, label %3, !dbg !589

3:                                                ; preds = %0
  %4 = tail call i32 @BtlCtrl_IsInterruptible(i32 noundef 1) #4, !dbg !590
  %5 = icmp eq i32 %4, 0, !dbg !591
  br i1 %5, label %6, label %7, !dbg !592

6:                                                ; preds = %3, %0
  br label %7, !dbg !593

7:                                                ; preds = %3, %6
  %8 = phi i32 [ 0, %6 ], [ 1, %3 ], !dbg !594
  ret i32 %8, !dbg !595
}

; Function Attrs: noimplicitfloat
declare !dbg !596 dso_local i32 @BtlCtrl_IsInterruptible(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlFacade_CanCharAct(i32 noundef %0) local_unnamed_addr #0 !dbg !597 {
    #dbg_value(i32 %0, !599, !DIExpression(), !600)
  %2 = tail call i32 @BtlCtrl_CanAct(i32 noundef %0) #4, !dbg !601
  %3 = icmp ne i32 %2, 0, !dbg !602
  %4 = zext i1 %3 to i32, !dbg !603
  ret i32 %4, !dbg !604
}

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local i32 @BtlCtrl_CanAct(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ForceAction01(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !606 {
    #dbg_value(i32 %0, !608, !DIExpression(), !610)
    #dbg_value(i32 %1, !609, !DIExpression(), !610)
  %3 = icmp eq i32 %0, 0, !dbg !611
  %4 = zext i1 %3 to i32, !dbg !611
  %5 = tail call i32 @BtlCtrl_ForceReaction(i32 noundef %4, i32 noundef 0) #4, !dbg !612
  %6 = icmp ne i32 %1, 0, !dbg !613
  %7 = zext i1 %6 to i32, !dbg !613
  %8 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef %7) #4, !dbg !614
  ret void, !dbg !615
}

; Function Attrs: noimplicitfloat
declare !dbg !616 dso_local i32 @BtlCtrl_ForceReaction(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !617 dso_local i32 @BtlCtrl_UseTechnique(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ForceAction23(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !618 {
    #dbg_value(i32 %0, !620, !DIExpression(), !622)
    #dbg_value(i32 %1, !621, !DIExpression(), !622)
  %3 = icmp eq i32 %0, 0, !dbg !623
  %4 = zext i1 %3 to i32, !dbg !623
  %5 = tail call i32 @BtlCtrl_ForceReaction(i32 noundef %4, i32 noundef 0) #4, !dbg !624
  %6 = icmp eq i32 %1, 0, !dbg !625
  %7 = select i1 %6, i32 2, i32 3, !dbg !626
  %8 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef %7) #4, !dbg !627
  ret void, !dbg !628
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ForceAction4(i32 noundef %0) local_unnamed_addr #0 !dbg !629 {
    #dbg_value(i32 %0, !631, !DIExpression(), !632)
  %2 = icmp eq i32 %0, 0, !dbg !633
  %3 = zext i1 %2 to i32, !dbg !633
  %4 = tail call i32 @BtlCtrl_ForceReaction(i32 noundef %3, i32 noundef 0) #4, !dbg !634
  %5 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef 4) #4, !dbg !635
  ret void, !dbg !636
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @BtlFacade_Nop() local_unnamed_addr #3 !dbg !637 {
  ret void, !dbg !638
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ForceBoth111() local_unnamed_addr #0 !dbg !639 {
    #dbg_value(i32 0, !641, !DIExpression(), !642)
    #dbg_value(i32 0, !641, !DIExpression(), !642)
  %1 = tail call i32 @BtlCtrl_ForceFlag11x(i32 noundef 0, i32 noundef 1) #4, !dbg !643
    #dbg_value(i32 1, !641, !DIExpression(), !642)
  %2 = tail call i32 @BtlCtrl_ForceFlag11x(i32 noundef 1, i32 noundef 1) #4, !dbg !643
    #dbg_value(i32 2, !641, !DIExpression(), !642)
  ret void, !dbg !646
}

; Function Attrs: noimplicitfloat
declare !dbg !647 dso_local i32 @BtlCtrl_ForceFlag11x(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ForceBoth110() local_unnamed_addr #0 !dbg !648 {
    #dbg_value(i32 0, !650, !DIExpression(), !651)
    #dbg_value(i32 0, !650, !DIExpression(), !651)
  %1 = tail call i32 @BtlCtrl_ForceFlag11x(i32 noundef 0, i32 noundef 0) #4, !dbg !652
    #dbg_value(i32 1, !650, !DIExpression(), !651)
  %2 = tail call i32 @BtlCtrl_ForceFlag11x(i32 noundef 1, i32 noundef 0) #4, !dbg !652
    #dbg_value(i32 2, !650, !DIExpression(), !651)
  ret void, !dbg !655
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ForceActions(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !656 {
    #dbg_value(i32 %0, !658, !DIExpression(), !661)
    #dbg_value(i32 %1, !659, !DIExpression(), !661)
    #dbg_value(i32 0, !660, !DIExpression(), !661)
    #dbg_value(i32 0, !660, !DIExpression(), !661)
  %3 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef 0, i32 noundef %0) #4, !dbg !662
    #dbg_value(i32 1, !660, !DIExpression(), !661)
  %4 = tail call i32 @BtlCtrl_UseTechnique(i32 noundef 1, i32 noundef %1) #4, !dbg !662
    #dbg_value(i32 2, !660, !DIExpression(), !661)
  ret void, !dbg !665
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlFacade_CallSeqExtra() local_unnamed_addr #0 !dbg !666 {
  %1 = tail call i32 @BtlSeq_CallExtra() #4, !dbg !667
  ret i32 1, !dbg !668
}

; Function Attrs: noimplicitfloat
declare !dbg !669 dso_local i32 @BtlSeq_CallExtra() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlFacade_CallSeqExtra2() local_unnamed_addr #0 !dbg !671 {
  %1 = tail call i32 @BtlSeq_CallExtra() #4, !dbg !672
  ret i32 1, !dbg !673
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlFacade_ResetSubClock() local_unnamed_addr #0 !dbg !674 {
  tail call void @BtlSeq_ResetSubClock() #4, !dbg !675
  ret i32 1, !dbg !676
}

; Function Attrs: noimplicitfloat
declare !dbg !677 dso_local void @BtlSeq_ResetSubClock() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetEndCheckOff(i32 noundef %0) local_unnamed_addr #0 !dbg !678 {
    #dbg_value(i32 %0, !680, !DIExpression(), !681)
  tail call void @BtlSeq_SetEndCheckOff(i32 noundef %0) #4, !dbg !682
  ret void, !dbg !683
}

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local void @BtlSeq_SetEndCheckOff(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFacade_GetEndCheckOff() local_unnamed_addr #0 !dbg !685 {
  %1 = tail call i32 @BtlSeq_GetEndCheckOff() #4, !dbg !686
  ret i32 %1, !dbg !687
}

; Function Attrs: noimplicitfloat
declare !dbg !688 dso_local i32 @BtlSeq_GetEndCheckOff() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_RequestStageChange() local_unnamed_addr #0 !dbg !689 {
  tail call void @BtlStage_RequestChange() #4, !dbg !690
  ret void, !dbg !691
}

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local void @BtlStage_RequestChange() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetFlag200() local_unnamed_addr #0 !dbg !693 {
  %1 = tail call ptr @Battle_GetWork() #4, !dbg !694
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !695
  %3 = load i64, ptr %2, align 8, !dbg !696
  %4 = or i64 %3, 512, !dbg !697
  store i64 %4, ptr %2, align 8, !dbg !698
  ret void, !dbg !699
}

; Function Attrs: noimplicitfloat
declare !dbg !700 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_ClearFlag200() local_unnamed_addr #0 !dbg !858 {
  %1 = tail call ptr @Battle_GetWork() #4, !dbg !859
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !860
  %3 = load i64, ptr %2, align 8, !dbg !861
  %4 = and i64 %3, -513, !dbg !862
  store i64 %4, ptr %2, align 8, !dbg !863
  ret void, !dbg !864
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_SetResult(i32 noundef %0) local_unnamed_addr #0 !dbg !865 {
    #dbg_value(i32 %0, !867, !DIExpression(), !868)
  switch i32 %0, label %6 [
    i32 0, label %2
    i32 1, label %3
    i32 2, label %4
    i32 3, label %5
  ], !dbg !869

2:                                                ; preds = %1
  tail call void @BattleResult_Set(i32 noundef 2, i32 noundef 1) #4, !dbg !870
  br label %6, !dbg !872

3:                                                ; preds = %1
  tail call void @BattleResult_Set(i32 noundef 1, i32 noundef 1) #4, !dbg !873
  br label %6, !dbg !874

4:                                                ; preds = %1
  tail call void @BattleResult_Set(i32 noundef 2, i32 noundef 4) #4, !dbg !875
  br label %6, !dbg !876

5:                                                ; preds = %1
  tail call void @BattleResult_Set(i32 noundef 1, i32 noundef 4) #4, !dbg !877
  br label %6, !dbg !878

6:                                                ; preds = %1, %5, %4, %3, %2
  ret void, !dbg !879
}

; Function Attrs: noimplicitfloat
declare !dbg !880 dso_local void @BattleResult_Set(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlFacade_IsNotFinished() local_unnamed_addr #0 !dbg !882 {
  %1 = tail call i32 @BtlSeq_IsFinish() #4, !dbg !883
  %2 = icmp eq i32 %1, 0, !dbg !884
  %3 = zext i1 %2 to i32, !dbg !885
  ret i32 %3, !dbg !886
}

; Function Attrs: noimplicitfloat
declare !dbg !887 dso_local i32 @BtlSeq_IsFinish() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_BeginInterrupt() local_unnamed_addr #0 !dbg !888 {
  tail call void @BtlEvent_BeginInterrupt() #4, !dbg !889
  ret void, !dbg !890
}

; Function Attrs: noimplicitfloat
declare !dbg !891 dso_local void @BtlEvent_BeginInterrupt() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_EndInterrupt() local_unnamed_addr #0 !dbg !892 {
  tail call void @BtlEvent_EndInterrupt() #4, !dbg !893
  ret void, !dbg !894
}

; Function Attrs: noimplicitfloat
declare !dbg !895 dso_local void @BtlEvent_EndInterrupt() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFacade_BeginWait() local_unnamed_addr #0 !dbg !896 {
  tail call void @BtlEvent_SetWaitOff(i32 noundef 1) #4, !dbg !897
  ret void, !dbg !898
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFacade_IsWaitOff() local_unnamed_addr #0 !dbg !899 {
  %1 = tail call i32 @BtlEvent_IsWaitOff() #4, !dbg !900
  ret i32 %1, !dbg !901
}

; Function Attrs: noimplicitfloat
declare !dbg !902 dso_local i32 @BtlEvent_IsWaitOff() local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!15, !16, !17, !18, !19, !20, !21}
!llvm.ident = !{!22}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_facade.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !5, line: 129, baseType: !6)
!5 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !5, line: 127, size: 128, elements: !7)
!7 = !{!8}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !6, file: !5, line: 128, baseType: !9, size: 128)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 128, elements: !13)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !11, line: 16, baseType: !12)
!11 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!12 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!13 = !{!14}
!14 = !DISubrange(count: 8)
!15 = !{i32 7, !"Dwarf Version", i32 4}
!16 = !{i32 2, !"Debug Info Version", i32 3}
!17 = !{i32 1, !"wchar_size", i32 2}
!18 = !{i32 8, !"PIC Level", i32 2}
!19 = !{i32 7, !"uwtable", i32 2}
!20 = !{i32 1, !"MaxTLSAlign", i32 65536}
!21 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!22 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!23 = distinct !DISubprogram(name: "BtlFacade_ShakeCamera", scope: !24, file: !24, line: 79, type: !25, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !31, keyInstructions: true)
!24 = !DIFile(filename: "src/battle/btl_facade.c", directory: "/src")
!25 = !DISubroutineType(types: !26)
!26 = !{!27, !29}
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !11, line: 17, baseType: !28)
!28 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !11, line: 21, baseType: !30)
!30 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!31 = !{!32}
!32 = !DILocalVariable(name: "time", arg: 1, scope: !23, file: !24, line: 79, type: !29)
!33 = !DILocation(line: 0, scope: !23)
!34 = !DILocation(line: 80, column: 5, scope: !23)
!35 = !DILocation(line: 81, column: 5, scope: !23, atomGroup: 1, atomRank: 1)
!36 = !DISubprogram(name: "DemoCam_AddShake", scope: !24, file: !24, line: 25, type: !37, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!37 = !DISubroutineType(types: !38)
!38 = !{null, !29}
!39 = distinct !DISubprogram(name: "BtlFacade_SetFixedCamera", scope: !24, file: !24, line: 85, type: !40, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !46, keyInstructions: true)
!40 = !DISubroutineType(types: !41)
!41 = !{null, !42, !42}
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !24, line: 19, baseType: !44)
!44 = !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !45, line: 54, flags: DIFlagFwdDecl)
!45 = !DIFile(filename: "include/battle/btl_facade.h", directory: "/src")
!46 = !{!47, !48}
!47 = !DILocalVariable(name: "pos", arg: 1, scope: !39, file: !24, line: 85, type: !42)
!48 = !DILocalVariable(name: "rot", arg: 2, scope: !39, file: !24, line: 85, type: !42)
!49 = !DILocation(line: 0, scope: !39)
!50 = !DILocation(line: 86, column: 5, scope: !39)
!51 = !DILocation(line: 87, column: 1, scope: !39, atomGroup: 1, atomRank: 1)
!52 = !DISubprogram(name: "DemoCam_SetFixedPose", scope: !24, file: !24, line: 26, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!53 = distinct !DISubprogram(name: "BtlFacade_GetFixedCamera", scope: !24, file: !24, line: 90, type: !40, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !54, keyInstructions: true)
!54 = !{!55, !56}
!55 = !DILocalVariable(name: "pos", arg: 1, scope: !53, file: !24, line: 90, type: !42)
!56 = !DILocalVariable(name: "rot", arg: 2, scope: !53, file: !24, line: 90, type: !42)
!57 = !DILocation(line: 0, scope: !53)
!58 = !DILocation(line: 91, column: 5, scope: !53)
!59 = !DILocation(line: 92, column: 1, scope: !53, atomGroup: 1, atomRank: 1)
!60 = !DISubprogram(name: "DemoCam_GetFixedPose", scope: !24, file: !24, line: 27, type: !40, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!61 = distinct !DISubprogram(name: "BtlFacade_ClearFixedCamera", scope: !24, file: !24, line: 95, type: !62, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!62 = !DISubroutineType(types: !63)
!63 = !{null}
!64 = !DILocation(line: 96, column: 5, scope: !61)
!65 = !DILocation(line: 97, column: 1, scope: !61, atomGroup: 1, atomRank: 1)
!66 = !DISubprogram(name: "DemoCam_ClearFixed", scope: !24, file: !24, line: 28, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!67 = distinct !DISubprogram(name: "BtlFacade_SetObjSubState14", scope: !24, file: !24, line: 100, type: !68, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !70, keyInstructions: true)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !27, !27}
!70 = !{!71, !72, !73, !75}
!71 = !DILocalVariable(name: "side", arg: 1, scope: !67, file: !24, line: 100, type: !27)
!72 = !DILocalVariable(name: "arg", arg: 2, scope: !67, file: !24, line: 100, type: !27)
!73 = !DILocalVariable(name: "__r2l1", scope: !74, file: !24, line: 101, type: !27)
!74 = distinct !DILexicalBlock(scope: !67, file: !24, line: 101, column: 6)
!75 = !DILocalVariable(name: "__r2l2", scope: !74, file: !24, line: 101, type: !76)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!77 = !DILocation(line: 0, scope: !67)
!78 = !DILocation(line: 0, scope: !74)
!79 = !DILocation(line: 101, column: 69, scope: !74)
!80 = !DILocation(line: 101, column: 58, scope: !74, atomGroup: 2, atomRank: 2)
!81 = !DILocation(line: 101, column: 98, scope: !74)
!82 = !DILocation(line: 102, column: 1, scope: !67, atomGroup: 3, atomRank: 1)
!83 = !DISubprogram(name: "BtlObj_Get", scope: !24, file: !24, line: 22, type: !84, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!84 = !DISubroutineType(types: !85)
!85 = !{!76, !27}
!86 = !DISubprogram(name: "BattleSide_GetObjId", scope: !87, file: !87, line: 187, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!87 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!88 = !DISubroutineType(types: !89)
!89 = !{!27, !27}
!90 = !DISubprogram(name: "BtlObj_SetSubState", scope: !24, file: !24, line: 31, type: !91, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!91 = !DISubroutineType(types: !92)
!92 = !{null, !76, !27, !27}
!93 = distinct !DISubprogram(name: "BtlFacade_EndObjSubState3", scope: !24, file: !24, line: 105, type: !94, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !96, keyInstructions: true)
!94 = !DISubroutineType(types: !95)
!95 = !{null, !27}
!96 = !{!97, !98}
!97 = !DILocalVariable(name: "side", arg: 1, scope: !93, file: !24, line: 105, type: !27)
!98 = !DILocalVariable(name: "obj", scope: !93, file: !24, line: 106, type: !99)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!100 = !DILocation(line: 0, scope: !93)
!101 = !DILocation(line: 106, column: 44, scope: !93)
!102 = !DILocation(line: 106, column: 33, scope: !93, atomGroup: 1, atomRank: 3)
!103 = !DILocation(line: 108, column: 9, scope: !104)
!104 = distinct !DILexicalBlock(scope: !93, file: !24, line: 108, column: 9)
!105 = !DILocation(line: 108, column: 33, scope: !104, atomGroup: 2, atomRank: 2)
!106 = !DILocation(line: 108, column: 33, scope: !104, atomGroup: 2, atomRank: 1)
!107 = !DILocation(line: 109, column: 9, scope: !108)
!108 = distinct !DILexicalBlock(scope: !104, file: !24, line: 108, column: 39)
!109 = !DILocation(line: 110, column: 5, scope: !108)
!110 = !DILocation(line: 111, column: 1, scope: !93, atomGroup: 3, atomRank: 1)
!111 = !DISubprogram(name: "BtlObj_GetSubState", scope: !24, file: !24, line: 32, type: !112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!112 = !DISubroutineType(types: !113)
!113 = !{!27, !76}
!114 = distinct !DISubprogram(name: "BtlFacade_SetCpuParam8", scope: !24, file: !24, line: 114, type: !94, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !115, keyInstructions: true)
!115 = !{!116}
!116 = !DILocalVariable(name: "arg", arg: 1, scope: !114, file: !24, line: 114, type: !27)
!117 = !DILocation(line: 0, scope: !114)
!118 = !DILocation(line: 115, column: 5, scope: !114)
!119 = !DILocation(line: 116, column: 5, scope: !114)
!120 = !DILocation(line: 117, column: 1, scope: !114, atomGroup: 1, atomRank: 1)
!121 = !DISubprogram(name: "BtlAiMgr_SetLevel", scope: !24, file: !24, line: 36, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!122 = distinct !DISubprogram(name: "BtlFacade_SetCpuParam4", scope: !24, file: !24, line: 120, type: !94, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !123, keyInstructions: true)
!123 = !{!124}
!124 = !DILocalVariable(name: "arg", arg: 1, scope: !122, file: !24, line: 120, type: !27)
!125 = !DILocation(line: 0, scope: !122)
!126 = !DILocation(line: 121, column: 5, scope: !122)
!127 = !DILocation(line: 122, column: 5, scope: !122)
!128 = !DILocation(line: 123, column: 1, scope: !122, atomGroup: 1, atomRank: 1)
!129 = !DISubprogram(name: "BtlAiMgr_SetType", scope: !24, file: !24, line: 35, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!130 = distinct !DISubprogram(name: "BtlFacade_SetCharPos", scope: !24, file: !24, line: 126, type: !131, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !133, keyInstructions: true)
!131 = !DISubroutineType(types: !132)
!132 = !{null, !27, !42}
!133 = !{!134, !135}
!134 = !DILocalVariable(name: "side", arg: 1, scope: !130, file: !24, line: 126, type: !27)
!135 = !DILocalVariable(name: "pos", arg: 2, scope: !130, file: !24, line: 126, type: !42)
!136 = !DILocation(line: 0, scope: !130)
!137 = !DILocation(line: 127, column: 5, scope: !130)
!138 = !DILocation(line: 128, column: 1, scope: !130, atomGroup: 1, atomRank: 1)
!139 = !DISubprogram(name: "BtlCtrl_SetPos", scope: !24, file: !24, line: 40, type: !131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!140 = distinct !DISubprogram(name: "BtlFacade_SetCharRot", scope: !24, file: !24, line: 131, type: !131, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !141, keyInstructions: true)
!141 = !{!142, !143}
!142 = !DILocalVariable(name: "side", arg: 1, scope: !140, file: !24, line: 131, type: !27)
!143 = !DILocalVariable(name: "dir", arg: 2, scope: !140, file: !24, line: 131, type: !42)
!144 = !DILocation(line: 0, scope: !140)
!145 = !DILocation(line: 132, column: 5, scope: !140)
!146 = !DILocation(line: 133, column: 1, scope: !140, atomGroup: 1, atomRank: 1)
!147 = !DISubprogram(name: "BtlCtrl_SetRot", scope: !24, file: !24, line: 41, type: !131, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!148 = distinct !DISubprogram(name: "BtlFacade_PlayCharMotion", scope: !24, file: !24, line: 136, type: !149, scopeLine: 136, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !151, keyInstructions: true)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !27, !27, !27, !29}
!151 = !{!152, !153, !154, !155}
!152 = !DILocalVariable(name: "side", arg: 1, scope: !148, file: !24, line: 136, type: !27)
!153 = !DILocalVariable(name: "type", arg: 2, scope: !148, file: !24, line: 136, type: !27)
!154 = !DILocalVariable(name: "mode", arg: 3, scope: !148, file: !24, line: 136, type: !27)
!155 = !DILocalVariable(name: "value", arg: 4, scope: !148, file: !24, line: 136, type: !29)
!156 = !DILocation(line: 0, scope: !148)
!157 = !DILocation(line: 137, column: 5, scope: !148)
!158 = !DILocation(line: 138, column: 1, scope: !148, atomGroup: 1, atomRank: 1)
!159 = !DISubprogram(name: "BtlCtrl_PlayMotion", scope: !24, file: !24, line: 39, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!160 = distinct !DISubprogram(name: "BtlFacade_IsCharMotionPlaying", scope: !24, file: !24, line: 141, type: !88, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !161, keyInstructions: true)
!161 = !{!162}
!162 = !DILocalVariable(name: "side", arg: 1, scope: !160, file: !24, line: 141, type: !27)
!163 = !DILocation(line: 0, scope: !160)
!164 = !DILocation(line: 142, column: 12, scope: !160, atomGroup: 1, atomRank: 2)
!165 = !DILocation(line: 142, column: 5, scope: !160, atomGroup: 1, atomRank: 1)
!166 = !DISubprogram(name: "BtlCtrl_IsMotionPlaying", scope: !24, file: !24, line: 44, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!167 = distinct !DISubprogram(name: "BtlFacade_IsCharAction4", scope: !24, file: !24, line: 146, type: !88, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !168, keyInstructions: true)
!168 = !{!169}
!169 = !DILocalVariable(name: "side", arg: 1, scope: !167, file: !24, line: 146, type: !27)
!170 = !DILocation(line: 0, scope: !167)
!171 = !DILocation(line: 147, column: 12, scope: !167, atomGroup: 1, atomRank: 2)
!172 = !DILocation(line: 147, column: 5, scope: !167, atomGroup: 1, atomRank: 1)
!173 = !DISubprogram(name: "BtlCtrl_IsAction4", scope: !24, file: !24, line: 43, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!174 = distinct !DISubprogram(name: "BtlFacade_StopCharMotion", scope: !24, file: !24, line: 151, type: !94, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !175, keyInstructions: true)
!175 = !{!176}
!176 = !DILocalVariable(name: "side", arg: 1, scope: !174, file: !24, line: 151, type: !27)
!177 = !DILocation(line: 0, scope: !174)
!178 = !DILocation(line: 152, column: 5, scope: !174)
!179 = !DILocation(line: 153, column: 1, scope: !174, atomGroup: 1, atomRank: 1)
!180 = !DISubprogram(name: "BtlCtrl_StopMotion", scope: !24, file: !24, line: 45, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = distinct !DISubprogram(name: "BtlFacade_SetCtrlFE", scope: !24, file: !24, line: 156, type: !94, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !182, keyInstructions: true)
!182 = !{!183}
!183 = !DILocalVariable(name: "side", arg: 1, scope: !181, file: !24, line: 156, type: !27)
!184 = !DILocation(line: 0, scope: !181)
!185 = !DILocation(line: 157, column: 5, scope: !181)
!186 = !DILocation(line: 158, column: 1, scope: !181, atomGroup: 1, atomRank: 1)
!187 = !DISubprogram(name: "BtlCtrl_SetAuraOn", scope: !24, file: !24, line: 46, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!188 = distinct !DISubprogram(name: "BtlFacade_SetCtrlFF", scope: !24, file: !24, line: 161, type: !94, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !189, keyInstructions: true)
!189 = !{!190}
!190 = !DILocalVariable(name: "side", arg: 1, scope: !188, file: !24, line: 161, type: !27)
!191 = !DILocation(line: 0, scope: !188)
!192 = !DILocation(line: 162, column: 5, scope: !188)
!193 = !DILocation(line: 163, column: 1, scope: !188, atomGroup: 1, atomRank: 1)
!194 = !DISubprogram(name: "BtlCtrl_SetAuraOff", scope: !24, file: !24, line: 47, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!195 = distinct !DISubprogram(name: "BtlFacade_SetCtrl101", scope: !24, file: !24, line: 166, type: !94, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !196, keyInstructions: true)
!196 = !{!197}
!197 = !DILocalVariable(name: "side", arg: 1, scope: !195, file: !24, line: 166, type: !27)
!198 = !DILocation(line: 0, scope: !195)
!199 = !DILocation(line: 167, column: 5, scope: !195)
!200 = !DILocation(line: 168, column: 1, scope: !195, atomGroup: 1, atomRank: 1)
!201 = !DISubprogram(name: "BtlCtrl_SetChargeFx", scope: !24, file: !24, line: 48, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!202 = distinct !DISubprogram(name: "BtlFacade_ClearCtrl101", scope: !24, file: !24, line: 171, type: !94, scopeLine: 171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !203, keyInstructions: true)
!203 = !{!204}
!204 = !DILocalVariable(name: "side", arg: 1, scope: !202, file: !24, line: 171, type: !27)
!205 = !DILocation(line: 0, scope: !202)
!206 = !DILocation(line: 172, column: 5, scope: !202)
!207 = !DILocation(line: 173, column: 1, scope: !202, atomGroup: 1, atomRank: 1)
!208 = distinct !DISubprogram(name: "BtlFacade_SetCtrl102", scope: !24, file: !24, line: 176, type: !94, scopeLine: 176, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !209, keyInstructions: true)
!209 = !{!210}
!210 = !DILocalVariable(name: "side", arg: 1, scope: !208, file: !24, line: 176, type: !27)
!211 = !DILocation(line: 0, scope: !208)
!212 = !DILocation(line: 177, column: 5, scope: !208)
!213 = !DILocation(line: 178, column: 1, scope: !208, atomGroup: 1, atomRank: 1)
!214 = !DISubprogram(name: "BtlCtrl_BurstChargeFx", scope: !24, file: !24, line: 49, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!215 = distinct !DISubprogram(name: "BtlFacade_ClearCtrl100", scope: !24, file: !24, line: 181, type: !94, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !216, keyInstructions: true)
!216 = !{!217}
!217 = !DILocalVariable(name: "side", arg: 1, scope: !215, file: !24, line: 181, type: !27)
!218 = !DILocation(line: 0, scope: !215)
!219 = !DILocation(line: 182, column: 5, scope: !215)
!220 = !DILocation(line: 183, column: 1, scope: !215, atomGroup: 1, atomRank: 1)
!221 = !DISubprogram(name: "BtlCtrl_ClearHidden", scope: !24, file: !24, line: 50, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!222 = distinct !DISubprogram(name: "BtlFacade_SetCtrl100", scope: !24, file: !24, line: 186, type: !94, scopeLine: 186, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !223, keyInstructions: true)
!223 = !{!224}
!224 = !DILocalVariable(name: "side", arg: 1, scope: !222, file: !24, line: 186, type: !27)
!225 = !DILocation(line: 0, scope: !222)
!226 = !DILocation(line: 187, column: 5, scope: !222)
!227 = !DILocation(line: 188, column: 1, scope: !222, atomGroup: 1, atomRank: 1)
!228 = !DISubprogram(name: "BtlCtrl_SetHidden", scope: !24, file: !24, line: 51, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!229 = distinct !DISubprogram(name: "BtlFacade_SetCtrl10D", scope: !24, file: !24, line: 191, type: !94, scopeLine: 191, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !230, keyInstructions: true)
!230 = !{!231}
!231 = !DILocalVariable(name: "side", arg: 1, scope: !229, file: !24, line: 191, type: !27)
!232 = !DILocation(line: 0, scope: !229)
!233 = !DILocation(line: 192, column: 5, scope: !229)
!234 = !DILocation(line: 193, column: 1, scope: !229, atomGroup: 1, atomRank: 1)
!235 = !DISubprogram(name: "BtlCtrl_SetFlag10D", scope: !24, file: !24, line: 54, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!236 = distinct !DISubprogram(name: "BtlFacade_ClearCtrl10D", scope: !24, file: !24, line: 196, type: !94, scopeLine: 196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !237, keyInstructions: true)
!237 = !{!238}
!238 = !DILocalVariable(name: "side", arg: 1, scope: !236, file: !24, line: 196, type: !27)
!239 = !DILocation(line: 0, scope: !236)
!240 = !DILocation(line: 197, column: 5, scope: !236)
!241 = !DILocation(line: 198, column: 1, scope: !236, atomGroup: 1, atomRank: 1)
!242 = !DISubprogram(name: "BtlCtrl_ClearFlag10D", scope: !24, file: !24, line: 55, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!243 = distinct !DISubprogram(name: "BtlFacade_GetActiveMember", scope: !24, file: !24, line: 201, type: !88, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !244, keyInstructions: true)
!244 = !{!245}
!245 = !DILocalVariable(name: "side", arg: 1, scope: !243, file: !24, line: 201, type: !27)
!246 = !DILocation(line: 0, scope: !243)
!247 = !DILocation(line: 202, column: 12, scope: !243, atomGroup: 1, atomRank: 2)
!248 = !DILocation(line: 202, column: 5, scope: !243, atomGroup: 1, atomRank: 1)
!249 = !DISubprogram(name: "BtlCtrl_GetActiveMember", scope: !24, file: !24, line: 42, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!250 = distinct !DISubprogram(name: "BtlFacade_NotifyMemberItems", scope: !24, file: !24, line: 206, type: !68, scopeLine: 206, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !251, keyInstructions: true)
!251 = !{!252, !253}
!252 = !DILocalVariable(name: "side", arg: 1, scope: !250, file: !24, line: 206, type: !27)
!253 = !DILocalVariable(name: "member", arg: 2, scope: !250, file: !24, line: 206, type: !27)
!254 = !DILocation(line: 0, scope: !250)
!255 = !DILocation(line: 207, column: 5, scope: !250)
!256 = !DILocation(line: 208, column: 5, scope: !250)
!257 = !DILocation(line: 209, column: 1, scope: !250, atomGroup: 1, atomRank: 1)
!258 = !DISubprogram(name: "BtlCtrl_ReloadMemberBonus", scope: !24, file: !24, line: 52, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!259 = !DISubprogram(name: "BtlCtrl_ReloadMemberAbilities", scope: !24, file: !24, line: 53, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!260 = distinct !DISubprogram(name: "BtlFacade_SetMemberItems", scope: !24, file: !24, line: 212, type: !261, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !269, keyInstructions: true)
!261 = !DISubroutineType(types: !262)
!262 = !{null, !27, !27, !263}
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 64)
!264 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFacadeItem", file: !45, line: 46, baseType: !265)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFacadeItem", file: !45, line: 43, size: 32, elements: !266)
!266 = !{!267, !268}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !265, file: !45, line: 44, baseType: !10, size: 16)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !265, file: !45, line: 45, baseType: !10, size: 16, offset: 16)
!269 = !{!270, !271, !272, !273, !274, !275, !279}
!270 = !DILocalVariable(name: "side", arg: 1, scope: !260, file: !24, line: 212, type: !27)
!271 = !DILocalVariable(name: "member", arg: 2, scope: !260, file: !24, line: 212, type: !27)
!272 = !DILocalVariable(name: "src", arg: 3, scope: !260, file: !24, line: 212, type: !263)
!273 = !DILocalVariable(name: "buf", scope: !260, file: !24, line: 213, type: !9)
!274 = !DILocalVariable(name: "i", scope: !260, file: !24, line: 214, type: !27)
!275 = !DILocalVariable(name: "__r2l3", scope: !276, file: !24, line: 222, type: !27)
!276 = distinct !DILexicalBlock(scope: !277, file: !24, line: 222, column: 10)
!277 = distinct !DILexicalBlock(scope: !278, file: !24, line: 221, column: 23)
!278 = distinct !DILexicalBlock(scope: !260, file: !24, line: 221, column: 9)
!279 = !DILocalVariable(name: "__r2l4", scope: !276, file: !24, line: 222, type: !27)
!280 = distinct !DIAssignID()
!281 = !DILocation(line: 0, scope: !260)
!282 = !DILocation(line: 213, column: 5, scope: !260)
!283 = !DILocation(line: 216, column: 5, scope: !260)
!284 = !DILocation(line: 218, column: 25, scope: !285)
!285 = distinct !DILexicalBlock(scope: !286, file: !24, line: 217, column: 29)
!286 = distinct !DILexicalBlock(scope: !260, file: !24, line: 217, column: 5)
!287 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 4, atomRank: 3)
!288 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 4, atomRank: 1)
!289 = !DILocation(line: 218, column: 18, scope: !285)
!290 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 13, atomRank: 3)
!291 = !DILocation(line: 218, column: 9, scope: !285)
!292 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 13, atomRank: 1)
!293 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 17, atomRank: 3)
!294 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 17, atomRank: 1)
!295 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 21, atomRank: 3)
!296 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 21, atomRank: 1)
!297 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 25, atomRank: 3)
!298 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 25, atomRank: 1)
!299 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 29, atomRank: 3)
!300 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 29, atomRank: 1)
!301 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 33, atomRank: 3)
!302 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 33, atomRank: 1)
!303 = !DILocation(line: 218, column: 28, scope: !285, atomGroup: 37, atomRank: 3)
!304 = !DILocation(line: 218, column: 16, scope: !285, atomGroup: 37, atomRank: 1)
!305 = !DILocation(line: 220, column: 5, scope: !260)
!306 = !DILocation(line: 221, column: 16, scope: !278, atomGroup: 7, atomRank: 2)
!307 = !DILocation(line: 221, column: 16, scope: !278, atomGroup: 7, atomRank: 1)
!308 = !DILocation(line: 222, column: 34, scope: !276, atomGroup: 8, atomRank: 2)
!309 = !DILocation(line: 0, scope: !276)
!310 = !DILocation(line: 0, scope: !250, inlinedAt: !311)
!311 = distinct !DILocation(line: 222, column: 95, scope: !276)
!312 = !DILocation(line: 223, column: 5, scope: !277)
!313 = !DILocation(line: 207, column: 5, scope: !250, inlinedAt: !314)
!314 = !DILocation(line: 0, scope: !278)
!315 = !DILocation(line: 208, column: 5, scope: !250, inlinedAt: !314)
!316 = !DILocation(line: 226, column: 1, scope: !260)
!317 = !DILocation(line: 226, column: 1, scope: !260, atomGroup: 10, atomRank: 1)
!318 = !DISubprogram(name: "memset", scope: !24, file: !24, line: 21, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!319 = !DISubroutineType(types: !320)
!320 = !{!76, !76, !27, !321}
!321 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !11, line: 18, baseType: !322)
!322 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!323 = !DISubprogram(name: "BattleSide_SetMemberItems", scope: !87, file: !87, line: 194, type: !324, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!324 = !DISubroutineType(types: !325)
!325 = !{null, !27, !27, !326}
!326 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!327 = distinct !DISubprogram(name: "BtlFacade_AddHp", scope: !24, file: !24, line: 229, type: !328, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !330, keyInstructions: true)
!328 = !DISubroutineType(types: !329)
!329 = !{null, !27, !27, !29}
!330 = !{!331, !332, !333, !334, !338, !339}
!331 = !DILocalVariable(name: "side", arg: 1, scope: !327, file: !24, line: 229, type: !27)
!332 = !DILocalVariable(name: "member", arg: 2, scope: !327, file: !24, line: 229, type: !27)
!333 = !DILocalVariable(name: "value", arg: 3, scope: !327, file: !24, line: 229, type: !29)
!334 = !DILocalVariable(name: "__r2l5", scope: !335, file: !24, line: 231, type: !29)
!335 = distinct !DILexicalBlock(scope: !336, file: !24, line: 231, column: 10)
!336 = distinct !DILexicalBlock(scope: !337, file: !24, line: 230, column: 23)
!337 = distinct !DILexicalBlock(scope: !327, file: !24, line: 230, column: 9)
!338 = !DILocalVariable(name: "__r2l6", scope: !335, file: !24, line: 231, type: !27)
!339 = !DILocalVariable(name: "__r2l7", scope: !335, file: !24, line: 231, type: !27)
!340 = !DILocation(line: 0, scope: !327)
!341 = !DILocation(line: 230, column: 16, scope: !337, atomGroup: 1, atomRank: 2)
!342 = !DILocation(line: 230, column: 16, scope: !337, atomGroup: 1, atomRank: 1)
!343 = !DILocation(line: 0, scope: !335)
!344 = !DILocation(line: 231, column: 64, scope: !335, atomGroup: 3, atomRank: 2)
!345 = !DILocation(line: 232, column: 5, scope: !336)
!346 = !DILocation(line: 0, scope: !337)
!347 = !DILocation(line: 235, column: 1, scope: !327, atomGroup: 5, atomRank: 1)
!348 = !DISubprogram(name: "BtlCtrl_AddHp", scope: !24, file: !24, line: 56, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!349 = distinct !DISubprogram(name: "BtlFacade_RaiseHp", scope: !24, file: !24, line: 238, type: !328, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !350, keyInstructions: true)
!350 = !{!351, !352, !353, !354, !358, !359}
!351 = !DILocalVariable(name: "side", arg: 1, scope: !349, file: !24, line: 238, type: !27)
!352 = !DILocalVariable(name: "member", arg: 2, scope: !349, file: !24, line: 238, type: !27)
!353 = !DILocalVariable(name: "value", arg: 3, scope: !349, file: !24, line: 238, type: !29)
!354 = !DILocalVariable(name: "__r2l8", scope: !355, file: !24, line: 240, type: !29)
!355 = distinct !DILexicalBlock(scope: !356, file: !24, line: 240, column: 10)
!356 = distinct !DILexicalBlock(scope: !357, file: !24, line: 239, column: 23)
!357 = distinct !DILexicalBlock(scope: !349, file: !24, line: 239, column: 9)
!358 = !DILocalVariable(name: "__r2l9", scope: !355, file: !24, line: 240, type: !27)
!359 = !DILocalVariable(name: "__r2l10", scope: !355, file: !24, line: 240, type: !27)
!360 = !DILocation(line: 0, scope: !349)
!361 = !DILocation(line: 239, column: 16, scope: !357, atomGroup: 1, atomRank: 2)
!362 = !DILocation(line: 239, column: 16, scope: !357, atomGroup: 1, atomRank: 1)
!363 = !DILocation(line: 0, scope: !355)
!364 = !DILocation(line: 240, column: 64, scope: !355, atomGroup: 3, atomRank: 2)
!365 = !DILocation(line: 241, column: 5, scope: !356)
!366 = !DILocation(line: 0, scope: !357)
!367 = !DILocation(line: 244, column: 1, scope: !349, atomGroup: 5, atomRank: 1)
!368 = !DISubprogram(name: "BtlCtrl_RaiseHp", scope: !24, file: !24, line: 57, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = distinct !DISubprogram(name: "BtlFacade_LowerHp", scope: !24, file: !24, line: 247, type: !328, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !370, keyInstructions: true)
!370 = !{!371, !372, !373, !374, !378, !379}
!371 = !DILocalVariable(name: "side", arg: 1, scope: !369, file: !24, line: 247, type: !27)
!372 = !DILocalVariable(name: "member", arg: 2, scope: !369, file: !24, line: 247, type: !27)
!373 = !DILocalVariable(name: "value", arg: 3, scope: !369, file: !24, line: 247, type: !29)
!374 = !DILocalVariable(name: "__r2l11", scope: !375, file: !24, line: 258, type: !29)
!375 = distinct !DILexicalBlock(scope: !376, file: !24, line: 258, column: 10)
!376 = distinct !DILexicalBlock(scope: !377, file: !24, line: 257, column: 23)
!377 = distinct !DILexicalBlock(scope: !369, file: !24, line: 257, column: 9)
!378 = !DILocalVariable(name: "__r2l12", scope: !375, file: !24, line: 258, type: !27)
!379 = !DILocalVariable(name: "__r2l13", scope: !375, file: !24, line: 258, type: !27)
!380 = !DILocation(line: 0, scope: !369)
!381 = !DILocation(line: 248, column: 15, scope: !382, atomGroup: 1, atomRank: 2)
!382 = distinct !DILexicalBlock(scope: !369, file: !24, line: 248, column: 9)
!383 = !DILocation(line: 248, column: 15, scope: !382, atomGroup: 1, atomRank: 1)
!384 = !DILocation(line: 249, column: 18, scope: !385, atomGroup: 2, atomRank: 2)
!385 = distinct !DILexicalBlock(scope: !386, file: !24, line: 249, column: 13)
!386 = distinct !DILexicalBlock(scope: !382, file: !24, line: 248, column: 26)
!387 = !DILocation(line: 0, scope: !385)
!388 = !DILocation(line: 257, column: 16, scope: !377, atomGroup: 3, atomRank: 2)
!389 = !DILocation(line: 257, column: 16, scope: !377, atomGroup: 3, atomRank: 1)
!390 = !DILocation(line: 0, scope: !375)
!391 = !DILocation(line: 258, column: 66, scope: !375, atomGroup: 5, atomRank: 2)
!392 = !DILocation(line: 259, column: 5, scope: !376)
!393 = !DILocation(line: 0, scope: !377)
!394 = !DILocation(line: 262, column: 1, scope: !369, atomGroup: 7, atomRank: 1)
!395 = !DISubprogram(name: "BtlEvent_Raise", scope: !87, file: !87, line: 112, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubprogram(name: "BtlCtrl_LowerHp", scope: !24, file: !24, line: 58, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = distinct !DISubprogram(name: "BtlFacade_AddGaugeC", scope: !24, file: !24, line: 265, type: !398, scopeLine: 265, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !400, keyInstructions: true)
!398 = !DISubroutineType(types: !399)
!399 = !{null, !27, !27, !27}
!400 = !{!401, !402, !403, !404, !408, !409}
!401 = !DILocalVariable(name: "side", arg: 1, scope: !397, file: !24, line: 265, type: !27)
!402 = !DILocalVariable(name: "member", arg: 2, scope: !397, file: !24, line: 265, type: !27)
!403 = !DILocalVariable(name: "value", arg: 3, scope: !397, file: !24, line: 265, type: !27)
!404 = !DILocalVariable(name: "__r2l14", scope: !405, file: !24, line: 267, type: !27)
!405 = distinct !DILexicalBlock(scope: !406, file: !24, line: 267, column: 10)
!406 = distinct !DILexicalBlock(scope: !407, file: !24, line: 266, column: 23)
!407 = distinct !DILexicalBlock(scope: !397, file: !24, line: 266, column: 9)
!408 = !DILocalVariable(name: "__r2l15", scope: !405, file: !24, line: 267, type: !27)
!409 = !DILocalVariable(name: "__r2l16", scope: !405, file: !24, line: 267, type: !27)
!410 = !DILocation(line: 0, scope: !397)
!411 = !DILocation(line: 266, column: 16, scope: !407, atomGroup: 1, atomRank: 2)
!412 = !DILocation(line: 266, column: 16, scope: !407, atomGroup: 1, atomRank: 1)
!413 = !DILocation(line: 0, scope: !405)
!414 = !DILocation(line: 267, column: 66, scope: !405, atomGroup: 3, atomRank: 2)
!415 = !DILocation(line: 268, column: 5, scope: !406)
!416 = !DILocation(line: 0, scope: !407)
!417 = !DILocation(line: 271, column: 1, scope: !397, atomGroup: 5, atomRank: 1)
!418 = !DISubprogram(name: "BtlCtrl_AddKi", scope: !24, file: !24, line: 59, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!419 = distinct !DISubprogram(name: "BtlFacade_RaiseGaugeC", scope: !24, file: !24, line: 274, type: !398, scopeLine: 274, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !420, keyInstructions: true)
!420 = !{!421, !422, !423, !424, !428, !429}
!421 = !DILocalVariable(name: "side", arg: 1, scope: !419, file: !24, line: 274, type: !27)
!422 = !DILocalVariable(name: "member", arg: 2, scope: !419, file: !24, line: 274, type: !27)
!423 = !DILocalVariable(name: "value", arg: 3, scope: !419, file: !24, line: 274, type: !27)
!424 = !DILocalVariable(name: "__r2l17", scope: !425, file: !24, line: 276, type: !27)
!425 = distinct !DILexicalBlock(scope: !426, file: !24, line: 276, column: 10)
!426 = distinct !DILexicalBlock(scope: !427, file: !24, line: 275, column: 23)
!427 = distinct !DILexicalBlock(scope: !419, file: !24, line: 275, column: 9)
!428 = !DILocalVariable(name: "__r2l18", scope: !425, file: !24, line: 276, type: !27)
!429 = !DILocalVariable(name: "__r2l19", scope: !425, file: !24, line: 276, type: !27)
!430 = !DILocation(line: 0, scope: !419)
!431 = !DILocation(line: 275, column: 16, scope: !427, atomGroup: 1, atomRank: 2)
!432 = !DILocation(line: 275, column: 16, scope: !427, atomGroup: 1, atomRank: 1)
!433 = !DILocation(line: 0, scope: !425)
!434 = !DILocation(line: 276, column: 66, scope: !425, atomGroup: 3, atomRank: 2)
!435 = !DILocation(line: 277, column: 5, scope: !426)
!436 = !DILocation(line: 0, scope: !427)
!437 = !DILocation(line: 280, column: 1, scope: !419, atomGroup: 5, atomRank: 1)
!438 = !DISubprogram(name: "BtlCtrl_RaiseKi", scope: !24, file: !24, line: 60, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = distinct !DISubprogram(name: "BtlFacade_LowerGaugeC", scope: !24, file: !24, line: 283, type: !398, scopeLine: 283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !440, keyInstructions: true)
!440 = !{!441, !442, !443, !444, !448, !449}
!441 = !DILocalVariable(name: "side", arg: 1, scope: !439, file: !24, line: 283, type: !27)
!442 = !DILocalVariable(name: "member", arg: 2, scope: !439, file: !24, line: 283, type: !27)
!443 = !DILocalVariable(name: "value", arg: 3, scope: !439, file: !24, line: 283, type: !27)
!444 = !DILocalVariable(name: "__r2l20", scope: !445, file: !24, line: 285, type: !27)
!445 = distinct !DILexicalBlock(scope: !446, file: !24, line: 285, column: 10)
!446 = distinct !DILexicalBlock(scope: !447, file: !24, line: 284, column: 23)
!447 = distinct !DILexicalBlock(scope: !439, file: !24, line: 284, column: 9)
!448 = !DILocalVariable(name: "__r2l21", scope: !445, file: !24, line: 285, type: !27)
!449 = !DILocalVariable(name: "__r2l22", scope: !445, file: !24, line: 285, type: !27)
!450 = !DILocation(line: 0, scope: !439)
!451 = !DILocation(line: 284, column: 16, scope: !447, atomGroup: 1, atomRank: 2)
!452 = !DILocation(line: 284, column: 16, scope: !447, atomGroup: 1, atomRank: 1)
!453 = !DILocation(line: 0, scope: !445)
!454 = !DILocation(line: 285, column: 66, scope: !445, atomGroup: 3, atomRank: 2)
!455 = !DILocation(line: 286, column: 5, scope: !446)
!456 = !DILocation(line: 0, scope: !447)
!457 = !DILocation(line: 289, column: 1, scope: !439, atomGroup: 5, atomRank: 1)
!458 = !DISubprogram(name: "BtlCtrl_LowerKi", scope: !24, file: !24, line: 61, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!459 = distinct !DISubprogram(name: "BtlFacade_AddGauge14", scope: !24, file: !24, line: 292, type: !398, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !460, keyInstructions: true)
!460 = !{!461, !462, !463, !464, !468, !469}
!461 = !DILocalVariable(name: "side", arg: 1, scope: !459, file: !24, line: 292, type: !27)
!462 = !DILocalVariable(name: "member", arg: 2, scope: !459, file: !24, line: 292, type: !27)
!463 = !DILocalVariable(name: "value", arg: 3, scope: !459, file: !24, line: 292, type: !27)
!464 = !DILocalVariable(name: "__r2l23", scope: !465, file: !24, line: 294, type: !27)
!465 = distinct !DILexicalBlock(scope: !466, file: !24, line: 294, column: 10)
!466 = distinct !DILexicalBlock(scope: !467, file: !24, line: 293, column: 23)
!467 = distinct !DILexicalBlock(scope: !459, file: !24, line: 293, column: 9)
!468 = !DILocalVariable(name: "__r2l24", scope: !465, file: !24, line: 294, type: !27)
!469 = !DILocalVariable(name: "__r2l25", scope: !465, file: !24, line: 294, type: !27)
!470 = !DILocation(line: 0, scope: !459)
!471 = !DILocation(line: 293, column: 16, scope: !467, atomGroup: 1, atomRank: 2)
!472 = !DILocation(line: 293, column: 16, scope: !467, atomGroup: 1, atomRank: 1)
!473 = !DILocation(line: 0, scope: !465)
!474 = !DILocation(line: 294, column: 66, scope: !465, atomGroup: 3, atomRank: 2)
!475 = !DILocation(line: 295, column: 5, scope: !466)
!476 = !DILocation(line: 0, scope: !467)
!477 = !DILocation(line: 298, column: 1, scope: !459, atomGroup: 5, atomRank: 1)
!478 = !DISubprogram(name: "BtlCtrl_AddBlast", scope: !24, file: !24, line: 62, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = distinct !DISubprogram(name: "BtlFacade_RaiseGauge14", scope: !24, file: !24, line: 301, type: !398, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !480, keyInstructions: true)
!480 = !{!481, !482, !483, !484, !488, !489}
!481 = !DILocalVariable(name: "side", arg: 1, scope: !479, file: !24, line: 301, type: !27)
!482 = !DILocalVariable(name: "member", arg: 2, scope: !479, file: !24, line: 301, type: !27)
!483 = !DILocalVariable(name: "value", arg: 3, scope: !479, file: !24, line: 301, type: !27)
!484 = !DILocalVariable(name: "__r2l26", scope: !485, file: !24, line: 303, type: !27)
!485 = distinct !DILexicalBlock(scope: !486, file: !24, line: 303, column: 10)
!486 = distinct !DILexicalBlock(scope: !487, file: !24, line: 302, column: 23)
!487 = distinct !DILexicalBlock(scope: !479, file: !24, line: 302, column: 9)
!488 = !DILocalVariable(name: "__r2l27", scope: !485, file: !24, line: 303, type: !27)
!489 = !DILocalVariable(name: "__r2l28", scope: !485, file: !24, line: 303, type: !27)
!490 = !DILocation(line: 0, scope: !479)
!491 = !DILocation(line: 302, column: 16, scope: !487, atomGroup: 1, atomRank: 2)
!492 = !DILocation(line: 302, column: 16, scope: !487, atomGroup: 1, atomRank: 1)
!493 = !DILocation(line: 0, scope: !485)
!494 = !DILocation(line: 303, column: 66, scope: !485, atomGroup: 3, atomRank: 2)
!495 = !DILocation(line: 304, column: 5, scope: !486)
!496 = !DILocation(line: 0, scope: !487)
!497 = !DILocation(line: 307, column: 1, scope: !479, atomGroup: 5, atomRank: 1)
!498 = !DISubprogram(name: "BtlCtrl_RaiseBlast", scope: !24, file: !24, line: 63, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!499 = distinct !DISubprogram(name: "BtlFacade_LowerGauge14", scope: !24, file: !24, line: 310, type: !398, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !500, keyInstructions: true)
!500 = !{!501, !502, !503, !504, !508, !509}
!501 = !DILocalVariable(name: "side", arg: 1, scope: !499, file: !24, line: 310, type: !27)
!502 = !DILocalVariable(name: "member", arg: 2, scope: !499, file: !24, line: 310, type: !27)
!503 = !DILocalVariable(name: "value", arg: 3, scope: !499, file: !24, line: 310, type: !27)
!504 = !DILocalVariable(name: "__r2l29", scope: !505, file: !24, line: 312, type: !27)
!505 = distinct !DILexicalBlock(scope: !506, file: !24, line: 312, column: 10)
!506 = distinct !DILexicalBlock(scope: !507, file: !24, line: 311, column: 23)
!507 = distinct !DILexicalBlock(scope: !499, file: !24, line: 311, column: 9)
!508 = !DILocalVariable(name: "__r2l30", scope: !505, file: !24, line: 312, type: !27)
!509 = !DILocalVariable(name: "__r2l31", scope: !505, file: !24, line: 312, type: !27)
!510 = !DILocation(line: 0, scope: !499)
!511 = !DILocation(line: 311, column: 16, scope: !507, atomGroup: 1, atomRank: 2)
!512 = !DILocation(line: 311, column: 16, scope: !507, atomGroup: 1, atomRank: 1)
!513 = !DILocation(line: 0, scope: !505)
!514 = !DILocation(line: 312, column: 66, scope: !505, atomGroup: 3, atomRank: 2)
!515 = !DILocation(line: 313, column: 5, scope: !506)
!516 = !DILocation(line: 0, scope: !507)
!517 = !DILocation(line: 316, column: 1, scope: !499, atomGroup: 5, atomRank: 1)
!518 = !DISubprogram(name: "BtlCtrl_LowerBlast", scope: !24, file: !24, line: 64, type: !398, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!519 = distinct !DISubprogram(name: "BtlFacade_SetMaxPower", scope: !24, file: !24, line: 319, type: !68, scopeLine: 319, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !520, keyInstructions: true)
!520 = !{!521, !522}
!521 = !DILocalVariable(name: "side", arg: 1, scope: !519, file: !24, line: 319, type: !27)
!522 = !DILocalVariable(name: "on", arg: 2, scope: !519, file: !24, line: 319, type: !27)
!523 = !DILocation(line: 0, scope: !519)
!524 = !DILocation(line: 320, column: 5, scope: !519)
!525 = !DILocation(line: 321, column: 1, scope: !519, atomGroup: 1, atomRank: 1)
!526 = !DISubprogram(name: "BtlCtrl_SetMaxPower", scope: !24, file: !24, line: 65, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!527 = distinct !DISubprogram(name: "BtlFacade_Transform", scope: !24, file: !24, line: 324, type: !68, scopeLine: 324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !528, keyInstructions: true)
!528 = !{!529, !530}
!529 = !DILocalVariable(name: "side", arg: 1, scope: !527, file: !24, line: 324, type: !27)
!530 = !DILocalVariable(name: "id", arg: 2, scope: !527, file: !24, line: 324, type: !27)
!531 = !DILocation(line: 0, scope: !527)
!532 = !DILocation(line: 325, column: 9, scope: !533)
!533 = distinct !DILexicalBlock(scope: !527, file: !24, line: 325, column: 9)
!534 = !DILocation(line: 325, column: 9, scope: !533, atomGroup: 1, atomRank: 2)
!535 = !DILocation(line: 325, column: 9, scope: !533, atomGroup: 1, atomRank: 1)
!536 = !DILocation(line: 326, column: 9, scope: !537)
!537 = distinct !DILexicalBlock(scope: !533, file: !24, line: 325, column: 38)
!538 = !DILocation(line: 327, column: 5, scope: !537)
!539 = !DILocation(line: 328, column: 1, scope: !527, atomGroup: 2, atomRank: 1)
!540 = !DISubprogram(name: "BtlCtrl_Transform", scope: !24, file: !24, line: 66, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!541 = !DISubroutineType(types: !542)
!542 = !{!27, !27, !27}
!543 = !DISubprogram(name: "BtlEvent_SetWaitOff", scope: !87, file: !87, line: 118, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = distinct !DISubprogram(name: "BtlFacade_Fuse", scope: !24, file: !24, line: 331, type: !68, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !545, keyInstructions: true)
!545 = !{!546, !547}
!546 = !DILocalVariable(name: "side", arg: 1, scope: !544, file: !24, line: 331, type: !27)
!547 = !DILocalVariable(name: "id", arg: 2, scope: !544, file: !24, line: 331, type: !27)
!548 = !DILocation(line: 0, scope: !544)
!549 = !DILocation(line: 332, column: 9, scope: !550)
!550 = distinct !DILexicalBlock(scope: !544, file: !24, line: 332, column: 9)
!551 = !DILocation(line: 332, column: 9, scope: !550, atomGroup: 1, atomRank: 2)
!552 = !DILocation(line: 332, column: 9, scope: !550, atomGroup: 1, atomRank: 1)
!553 = !DILocation(line: 333, column: 9, scope: !554)
!554 = distinct !DILexicalBlock(scope: !550, file: !24, line: 332, column: 33)
!555 = !DILocation(line: 334, column: 5, scope: !554)
!556 = !DILocation(line: 335, column: 1, scope: !544, atomGroup: 2, atomRank: 1)
!557 = !DISubprogram(name: "BtlCtrl_Fuse", scope: !24, file: !24, line: 67, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = distinct !DISubprogram(name: "BtlFacade_ChangeMember", scope: !24, file: !24, line: 338, type: !68, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !559, keyInstructions: true)
!559 = !{!560, !561}
!560 = !DILocalVariable(name: "side", arg: 1, scope: !558, file: !24, line: 338, type: !27)
!561 = !DILocalVariable(name: "member", arg: 2, scope: !558, file: !24, line: 338, type: !27)
!562 = !DILocation(line: 0, scope: !558)
!563 = !DILocation(line: 339, column: 9, scope: !564)
!564 = distinct !DILexicalBlock(scope: !558, file: !24, line: 339, column: 9)
!565 = !DILocation(line: 339, column: 9, scope: !564, atomGroup: 1, atomRank: 2)
!566 = !DILocation(line: 339, column: 9, scope: !564, atomGroup: 1, atomRank: 1)
!567 = !DILocation(line: 340, column: 9, scope: !568)
!568 = distinct !DILexicalBlock(scope: !564, file: !24, line: 339, column: 45)
!569 = !DILocation(line: 341, column: 5, scope: !568)
!570 = !DILocation(line: 342, column: 1, scope: !558, atomGroup: 2, atomRank: 1)
!571 = !DISubprogram(name: "BtlCtrl_ChangeMember", scope: !24, file: !24, line: 68, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!572 = distinct !DISubprogram(name: "BtlFacade_PulseCtrl10D", scope: !24, file: !24, line: 345, type: !94, scopeLine: 345, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !573, keyInstructions: true)
!573 = !{!574}
!574 = !DILocalVariable(name: "side", arg: 1, scope: !572, file: !24, line: 345, type: !27)
!575 = !DILocation(line: 0, scope: !572)
!576 = !DILocation(line: 0, scope: !236, inlinedAt: !577)
!577 = distinct !DILocation(line: 346, column: 5, scope: !572)
!578 = !DILocation(line: 197, column: 5, scope: !236, inlinedAt: !577)
!579 = !DILocation(line: 0, scope: !229, inlinedAt: !580)
!580 = distinct !DILocation(line: 347, column: 5, scope: !572)
!581 = !DILocation(line: 192, column: 5, scope: !229, inlinedAt: !580)
!582 = !DILocation(line: 348, column: 1, scope: !572, atomGroup: 1, atomRank: 1)
!583 = distinct !DISubprogram(name: "BtlFacade_AreBothInterruptible", scope: !24, file: !24, line: 351, type: !584, scopeLine: 351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!584 = !DISubroutineType(types: !585)
!585 = !{!27}
!586 = !DILocation(line: 352, column: 9, scope: !587)
!587 = distinct !DILexicalBlock(scope: !583, file: !24, line: 352, column: 9)
!588 = !DILocation(line: 352, column: 9, scope: !587, atomGroup: 1, atomRank: 2)
!589 = !DILocation(line: 352, column: 36, scope: !587, atomGroup: 1, atomRank: 1)
!590 = !DILocation(line: 352, column: 39, scope: !587)
!591 = !DILocation(line: 352, column: 39, scope: !587, atomGroup: 2, atomRank: 2)
!592 = !DILocation(line: 352, column: 36, scope: !587, atomGroup: 2, atomRank: 1)
!593 = !DILocation(line: 355, column: 5, scope: !583, atomGroup: 4, atomRank: 1)
!594 = !DILocation(line: 0, scope: !583)
!595 = !DILocation(line: 356, column: 1, scope: !583, atomGroup: 5, atomRank: 1)
!596 = !DISubprogram(name: "BtlCtrl_IsInterruptible", scope: !24, file: !24, line: 72, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!597 = distinct !DISubprogram(name: "BtlFacade_CanCharAct", scope: !24, file: !24, line: 359, type: !88, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !598, keyInstructions: true)
!598 = !{!599}
!599 = !DILocalVariable(name: "side", arg: 1, scope: !597, file: !24, line: 359, type: !27)
!600 = !DILocation(line: 0, scope: !597)
!601 = !DILocation(line: 360, column: 12, scope: !597)
!602 = !DILocation(line: 360, column: 33, scope: !597, atomGroup: 1, atomRank: 3)
!603 = !DILocation(line: 360, column: 33, scope: !597, atomGroup: 1, atomRank: 2)
!604 = !DILocation(line: 360, column: 5, scope: !597, atomGroup: 1, atomRank: 1)
!605 = !DISubprogram(name: "BtlCtrl_CanAct", scope: !24, file: !24, line: 73, type: !88, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = distinct !DISubprogram(name: "BtlFacade_ForceAction01", scope: !24, file: !24, line: 364, type: !68, scopeLine: 364, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !607, keyInstructions: true)
!607 = !{!608, !609}
!608 = !DILocalVariable(name: "side", arg: 1, scope: !606, file: !24, line: 364, type: !27)
!609 = !DILocalVariable(name: "arg", arg: 2, scope: !606, file: !24, line: 364, type: !27)
!610 = !DILocation(line: 0, scope: !606)
!611 = !DILocation(line: 365, column: 32, scope: !606)
!612 = !DILocation(line: 365, column: 5, scope: !606)
!613 = !DILocation(line: 366, column: 36, scope: !606)
!614 = !DILocation(line: 366, column: 5, scope: !606)
!615 = !DILocation(line: 367, column: 1, scope: !606, atomGroup: 1, atomRank: 1)
!616 = !DISubprogram(name: "BtlCtrl_ForceReaction", scope: !24, file: !24, line: 71, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!617 = !DISubprogram(name: "BtlCtrl_UseTechnique", scope: !24, file: !24, line: 70, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!618 = distinct !DISubprogram(name: "BtlFacade_ForceAction23", scope: !24, file: !24, line: 370, type: !68, scopeLine: 370, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !619, keyInstructions: true)
!619 = !{!620, !621}
!620 = !DILocalVariable(name: "side", arg: 1, scope: !618, file: !24, line: 370, type: !27)
!621 = !DILocalVariable(name: "arg", arg: 2, scope: !618, file: !24, line: 370, type: !27)
!622 = !DILocation(line: 0, scope: !618)
!623 = !DILocation(line: 371, column: 32, scope: !618)
!624 = !DILocation(line: 371, column: 5, scope: !618)
!625 = !DILocation(line: 372, column: 36, scope: !618)
!626 = !DILocation(line: 372, column: 32, scope: !618)
!627 = !DILocation(line: 372, column: 5, scope: !618)
!628 = !DILocation(line: 373, column: 1, scope: !618, atomGroup: 1, atomRank: 1)
!629 = distinct !DISubprogram(name: "BtlFacade_ForceAction4", scope: !24, file: !24, line: 376, type: !94, scopeLine: 376, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !630, keyInstructions: true)
!630 = !{!631}
!631 = !DILocalVariable(name: "side", arg: 1, scope: !629, file: !24, line: 376, type: !27)
!632 = !DILocation(line: 0, scope: !629)
!633 = !DILocation(line: 377, column: 32, scope: !629)
!634 = !DILocation(line: 377, column: 5, scope: !629)
!635 = !DILocation(line: 378, column: 5, scope: !629)
!636 = !DILocation(line: 379, column: 1, scope: !629, atomGroup: 1, atomRank: 1)
!637 = distinct !DISubprogram(name: "BtlFacade_Nop", scope: !24, file: !24, line: 382, type: !62, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!638 = !DILocation(line: 383, column: 1, scope: !637, atomGroup: 1, atomRank: 1)
!639 = distinct !DISubprogram(name: "BtlFacade_ForceBoth111", scope: !24, file: !24, line: 386, type: !62, scopeLine: 386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !640, keyInstructions: true)
!640 = !{!641}
!641 = !DILocalVariable(name: "i", scope: !639, file: !24, line: 387, type: !27)
!642 = !DILocation(line: 0, scope: !639)
!643 = !DILocation(line: 390, column: 9, scope: !644)
!644 = distinct !DILexicalBlock(scope: !645, file: !24, line: 389, column: 29)
!645 = distinct !DILexicalBlock(scope: !639, file: !24, line: 389, column: 5)
!646 = !DILocation(line: 392, column: 1, scope: !639, atomGroup: 6, atomRank: 1)
!647 = !DISubprogram(name: "BtlCtrl_ForceFlag11x", scope: !24, file: !24, line: 69, type: !541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!648 = distinct !DISubprogram(name: "BtlFacade_ForceBoth110", scope: !24, file: !24, line: 395, type: !62, scopeLine: 395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !649, keyInstructions: true)
!649 = !{!650}
!650 = !DILocalVariable(name: "i", scope: !648, file: !24, line: 396, type: !27)
!651 = !DILocation(line: 0, scope: !648)
!652 = !DILocation(line: 399, column: 9, scope: !653)
!653 = distinct !DILexicalBlock(scope: !654, file: !24, line: 398, column: 29)
!654 = distinct !DILexicalBlock(scope: !648, file: !24, line: 398, column: 5)
!655 = !DILocation(line: 401, column: 1, scope: !648, atomGroup: 6, atomRank: 1)
!656 = distinct !DISubprogram(name: "BtlFacade_ForceActions", scope: !24, file: !24, line: 404, type: !68, scopeLine: 404, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !657, keyInstructions: true)
!657 = !{!658, !659, !660}
!658 = !DILocalVariable(name: "arg0", arg: 1, scope: !656, file: !24, line: 404, type: !27)
!659 = !DILocalVariable(name: "arg1", arg: 2, scope: !656, file: !24, line: 404, type: !27)
!660 = !DILocalVariable(name: "i", scope: !656, file: !24, line: 405, type: !27)
!661 = !DILocation(line: 0, scope: !656)
!662 = !DILocation(line: 408, column: 9, scope: !663)
!663 = distinct !DILexicalBlock(scope: !664, file: !24, line: 407, column: 29)
!664 = distinct !DILexicalBlock(scope: !656, file: !24, line: 407, column: 5)
!665 = !DILocation(line: 410, column: 1, scope: !656, atomGroup: 7, atomRank: 1)
!666 = distinct !DISubprogram(name: "BtlFacade_CallSeqExtra", scope: !24, file: !24, line: 413, type: !584, scopeLine: 413, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!667 = !DILocation(line: 414, column: 5, scope: !666)
!668 = !DILocation(line: 415, column: 5, scope: !666, atomGroup: 1, atomRank: 1)
!669 = !DISubprogram(name: "BtlSeq_CallExtra", scope: !670, file: !670, line: 123, type: !584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!670 = !DIFile(filename: "include/battle/btl_seq.h", directory: "/src")
!671 = distinct !DISubprogram(name: "BtlFacade_CallSeqExtra2", scope: !24, file: !24, line: 419, type: !584, scopeLine: 419, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!672 = !DILocation(line: 420, column: 5, scope: !671)
!673 = !DILocation(line: 421, column: 5, scope: !671, atomGroup: 1, atomRank: 1)
!674 = distinct !DISubprogram(name: "BtlFacade_ResetSubClock", scope: !24, file: !24, line: 425, type: !584, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!675 = !DILocation(line: 426, column: 5, scope: !674)
!676 = !DILocation(line: 427, column: 5, scope: !674, atomGroup: 1, atomRank: 1)
!677 = !DISubprogram(name: "BtlSeq_ResetSubClock", scope: !670, file: !670, line: 130, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!678 = distinct !DISubprogram(name: "BtlFacade_SetEndCheckOff", scope: !24, file: !24, line: 431, type: !94, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !679, keyInstructions: true)
!679 = !{!680}
!680 = !DILocalVariable(name: "off", arg: 1, scope: !678, file: !24, line: 431, type: !27)
!681 = !DILocation(line: 0, scope: !678)
!682 = !DILocation(line: 432, column: 5, scope: !678)
!683 = !DILocation(line: 433, column: 1, scope: !678, atomGroup: 1, atomRank: 1)
!684 = !DISubprogram(name: "BtlSeq_SetEndCheckOff", scope: !670, file: !670, line: 124, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = distinct !DISubprogram(name: "BtlFacade_GetEndCheckOff", scope: !24, file: !24, line: 436, type: !584, scopeLine: 436, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!686 = !DILocation(line: 437, column: 12, scope: !685, atomGroup: 1, atomRank: 2)
!687 = !DILocation(line: 437, column: 5, scope: !685, atomGroup: 1, atomRank: 1)
!688 = !DISubprogram(name: "BtlSeq_GetEndCheckOff", scope: !670, file: !670, line: 125, type: !584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!689 = distinct !DISubprogram(name: "BtlFacade_RequestStageChange", scope: !24, file: !24, line: 441, type: !62, scopeLine: 441, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!690 = !DILocation(line: 442, column: 5, scope: !689)
!691 = !DILocation(line: 443, column: 1, scope: !689, atomGroup: 1, atomRank: 1)
!692 = !DISubprogram(name: "BtlStage_RequestChange", scope: !24, file: !24, line: 76, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = distinct !DISubprogram(name: "BtlFacade_SetFlag200", scope: !24, file: !24, line: 446, type: !62, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!694 = !DILocation(line: 447, column: 5, scope: !693)
!695 = !DILocation(line: 447, column: 23, scope: !693)
!696 = !DILocation(line: 447, column: 29, scope: !693)
!697 = !DILocation(line: 447, column: 29, scope: !693, atomGroup: 1, atomRank: 2)
!698 = !DILocation(line: 447, column: 29, scope: !693, atomGroup: 1, atomRank: 1)
!699 = !DILocation(line: 448, column: 1, scope: !693, atomGroup: 2, atomRank: 1)
!700 = !DISubprogram(name: "Battle_GetWork", scope: !5, file: !5, line: 263, type: !701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!701 = !DISubroutineType(types: !702)
!702 = !{!703}
!703 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !704, size: 64)
!704 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !5, line: 260, baseType: !705)
!705 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !5, line: 252, size: 53248, elements: !706)
!706 = !{!707, !800, !810, !838, !855, !856, !857}
!707 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !705, file: !5, line: 253, baseType: !708, size: 11584)
!708 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !5, line: 210, baseType: !709)
!709 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !5, line: 201, size: 11584, elements: !710)
!710 = !{!711, !717, !718, !731, !746, !747, !798, !799}
!711 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !709, file: !5, line: 202, baseType: !712, size: 32)
!712 = !DICompositeType(tag: DW_TAG_array_type, baseType: !713, size: 32, elements: !715)
!713 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !11, line: 14, baseType: !714)
!714 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!715 = !{!716}
!716 = !DISubrange(count: 4)
!717 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !709, file: !5, line: 203, baseType: !27, size: 32, offset: 32)
!718 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !709, file: !5, line: 204, baseType: !719, size: 288, offset: 64)
!719 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !5, line: 189, baseType: !720)
!720 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !5, line: 179, size: 288, elements: !721)
!721 = !{!722, !723, !724, !725, !726, !727, !728, !729, !730}
!722 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !720, file: !5, line: 180, baseType: !27, size: 32)
!723 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !720, file: !5, line: 181, baseType: !27, size: 32, offset: 32)
!724 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !720, file: !5, line: 182, baseType: !27, size: 32, offset: 64)
!725 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !720, file: !5, line: 183, baseType: !27, size: 32, offset: 96)
!726 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !720, file: !5, line: 184, baseType: !27, size: 32, offset: 128)
!727 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !720, file: !5, line: 185, baseType: !27, size: 32, offset: 160)
!728 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !720, file: !5, line: 186, baseType: !27, size: 32, offset: 192)
!729 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !720, file: !5, line: 187, baseType: !27, size: 32, offset: 224)
!730 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !720, file: !5, line: 188, baseType: !27, size: 32, offset: 256)
!731 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !709, file: !5, line: 205, baseType: !732, size: 1152, offset: 352)
!732 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !5, line: 198, baseType: !733)
!733 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !5, line: 192, size: 1152, elements: !734)
!734 = !{!735, !736, !740, !741, !742}
!735 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !733, file: !5, line: 193, baseType: !27, size: 32)
!736 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !733, file: !5, line: 194, baseType: !737, size: 64, offset: 32)
!737 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 64, elements: !738)
!738 = !{!739}
!739 = !DISubrange(count: 2)
!740 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !733, file: !5, line: 195, baseType: !737, size: 64, offset: 96)
!741 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !733, file: !5, line: 196, baseType: !27, size: 32, offset: 160)
!742 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !733, file: !5, line: 197, baseType: !743, size: 960, offset: 192)
!743 = !DICompositeType(tag: DW_TAG_array_type, baseType: !713, size: 960, elements: !744)
!744 = !{!745}
!745 = !DISubrange(count: 120)
!746 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !709, file: !5, line: 206, baseType: !27, size: 32, offset: 1504)
!747 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !709, file: !5, line: 207, baseType: !748, size: 9984, offset: 1536)
!748 = !DICompositeType(tag: DW_TAG_array_type, baseType: !749, size: 9984, elements: !738)
!749 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !5, line: 176, baseType: !750)
!750 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !5, line: 162, size: 4992, elements: !751)
!751 = !{!752, !753, !774, !775, !776, !777, !778, !779, !780, !788, !795, !796, !797}
!752 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !750, file: !5, line: 163, baseType: !27, size: 32)
!753 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !750, file: !5, line: 164, baseType: !754, size: 4000, offset: 32)
!754 = !DICompositeType(tag: DW_TAG_array_type, baseType: !755, size: 4000, elements: !772)
!755 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !5, line: 147, baseType: !756)
!756 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !5, line: 132, size: 800, elements: !757)
!757 = !{!758, !759, !760, !761, !762, !763, !764, !766, !767, !769, !770}
!758 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !756, file: !5, line: 133, baseType: !27, size: 32)
!759 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !756, file: !5, line: 134, baseType: !27, size: 32, offset: 32)
!760 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !756, file: !5, line: 135, baseType: !27, size: 32, offset: 64)
!761 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !756, file: !5, line: 136, baseType: !27, size: 32, offset: 96)
!762 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !756, file: !5, line: 137, baseType: !29, size: 32, offset: 128)
!763 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !756, file: !5, line: 138, baseType: !4, size: 128, offset: 160)
!764 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !756, file: !5, line: 139, baseType: !765, size: 256, offset: 288)
!765 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 256, elements: !13)
!766 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !756, file: !5, line: 141, baseType: !27, size: 32, offset: 544)
!767 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !756, file: !5, line: 143, baseType: !768, size: 128, offset: 576)
!768 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 128, elements: !715)
!769 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !756, file: !5, line: 144, baseType: !99, size: 32, offset: 704)
!770 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !756, file: !5, line: 146, baseType: !771, size: 64, offset: 736)
!771 = !DICompositeType(tag: DW_TAG_array_type, baseType: !99, size: 64, elements: !738)
!772 = !{!773}
!773 = !DISubrange(count: 5)
!774 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !750, file: !5, line: 165, baseType: !27, size: 32, offset: 4032)
!775 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !750, file: !5, line: 166, baseType: !27, size: 32, offset: 4064)
!776 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !750, file: !5, line: 167, baseType: !27, size: 32, offset: 4096)
!777 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !750, file: !5, line: 168, baseType: !27, size: 32, offset: 4128)
!778 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !750, file: !5, line: 169, baseType: !27, size: 32, offset: 4160)
!779 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !750, file: !5, line: 170, baseType: !27, size: 32, offset: 4192)
!780 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !750, file: !5, line: 171, baseType: !781, size: 512, offset: 4224)
!781 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !5, line: 159, baseType: !782)
!782 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !5, line: 157, size: 512, elements: !783)
!783 = !{!784}
!784 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !782, file: !5, line: 158, baseType: !785, size: 512)
!785 = !DICompositeType(tag: DW_TAG_array_type, baseType: !786, size: 512, elements: !13)
!786 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !11, line: 20, baseType: !787)
!787 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!788 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !750, file: !5, line: 172, baseType: !789, size: 96, offset: 4736)
!789 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !5, line: 154, baseType: !790)
!790 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !5, line: 150, size: 96, elements: !791)
!791 = !{!792, !793, !794}
!792 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !790, file: !5, line: 151, baseType: !27, size: 32)
!793 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !790, file: !5, line: 152, baseType: !27, size: 32, offset: 32)
!794 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !790, file: !5, line: 153, baseType: !27, size: 32, offset: 64)
!795 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !750, file: !5, line: 173, baseType: !789, size: 96, offset: 4832)
!796 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !750, file: !5, line: 174, baseType: !27, size: 32, offset: 4928)
!797 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !750, file: !5, line: 175, baseType: !27, size: 32, offset: 4960)
!798 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !709, file: !5, line: 208, baseType: !27, size: 32, offset: 11520)
!799 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !709, file: !5, line: 209, baseType: !27, size: 32, offset: 11552)
!800 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !705, file: !5, line: 254, baseType: !801, size: 40064, offset: 11584)
!801 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !5, line: 217, baseType: !802)
!802 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !5, line: 213, size: 40064, elements: !803)
!803 = !{!804, !805, !806}
!804 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !802, file: !5, line: 214, baseType: !27, size: 32)
!805 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !802, file: !5, line: 215, baseType: !27, size: 32, offset: 32)
!806 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !802, file: !5, line: 216, baseType: !807, size: 40000, offset: 64)
!807 = !DICompositeType(tag: DW_TAG_array_type, baseType: !755, size: 40000, elements: !808)
!808 = !{!809}
!809 = !DISubrange(count: 50)
!810 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !705, file: !5, line: 255, baseType: !811, size: 576, offset: 51648)
!811 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !5, line: 233, baseType: !812)
!812 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !5, line: 221, size: 576, elements: !813)
!813 = !{!814, !815, !816, !817, !818, !819, !820, !821, !822, !824, !837}
!814 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !812, file: !5, line: 222, baseType: !27, size: 32)
!815 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !812, file: !5, line: 223, baseType: !27, size: 32, offset: 32)
!816 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !812, file: !5, line: 224, baseType: !27, size: 32, offset: 64)
!817 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !812, file: !5, line: 225, baseType: !27, size: 32, offset: 96)
!818 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !812, file: !5, line: 226, baseType: !786, size: 64, offset: 128)
!819 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !812, file: !5, line: 227, baseType: !27, size: 32, offset: 192)
!820 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !812, file: !5, line: 228, baseType: !737, size: 64, offset: 224)
!821 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !812, file: !5, line: 229, baseType: !737, size: 64, offset: 288)
!822 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !812, file: !5, line: 230, baseType: !823, size: 64, offset: 352)
!823 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 64, elements: !738)
!824 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !812, file: !5, line: 231, baseType: !825, size: 128, offset: 416)
!825 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !5, line: 124, baseType: !826)
!826 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !5, line: 116, size: 128, elements: !827)
!827 = !{!828, !829, !832, !833, !834, !835, !836}
!828 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !826, file: !5, line: 117, baseType: !321, size: 32)
!829 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !826, file: !5, line: 118, baseType: !830, size: 16, offset: 32)
!830 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !11, line: 15, baseType: !831)
!831 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!832 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !826, file: !5, line: 119, baseType: !830, size: 16, offset: 48)
!833 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !826, file: !5, line: 120, baseType: !830, size: 16, offset: 64)
!834 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !826, file: !5, line: 121, baseType: !830, size: 16, offset: 80)
!835 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !826, file: !5, line: 122, baseType: !830, size: 16, offset: 96)
!836 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !826, file: !5, line: 123, baseType: !830, size: 16, offset: 112)
!837 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !812, file: !5, line: 232, baseType: !27, size: 32, offset: 544)
!838 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !705, file: !5, line: 256, baseType: !839, size: 896, offset: 52224)
!839 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !5, line: 249, baseType: !840)
!840 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !5, line: 243, size: 896, elements: !841)
!841 = !{!842, !843, !844, !853, !854}
!842 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !840, file: !5, line: 244, baseType: !27, size: 32)
!843 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !840, file: !5, line: 245, baseType: !27, size: 32, offset: 32)
!844 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !840, file: !5, line: 246, baseType: !845, size: 768, offset: 64)
!845 = !DICompositeType(tag: DW_TAG_array_type, baseType: !846, size: 768, elements: !738)
!846 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !5, line: 240, baseType: !847)
!847 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !5, line: 236, size: 384, elements: !848)
!848 = !{!849, !851, !852}
!849 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !847, file: !5, line: 237, baseType: !850, size: 128)
!850 = !DICompositeType(tag: DW_TAG_array_type, baseType: !786, size: 128, elements: !738)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !847, file: !5, line: 238, baseType: !850, size: 128, offset: 128)
!852 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !847, file: !5, line: 239, baseType: !850, size: 128, offset: 256)
!853 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !840, file: !5, line: 247, baseType: !27, size: 32, offset: 832)
!854 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !840, file: !5, line: 248, baseType: !27, size: 32, offset: 864)
!855 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !705, file: !5, line: 257, baseType: !786, size: 64, offset: 53120)
!856 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !705, file: !5, line: 258, baseType: !27, size: 32, offset: 53184)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !705, file: !5, line: 259, baseType: !27, size: 32, offset: 53216)
!858 = distinct !DISubprogram(name: "BtlFacade_ClearFlag200", scope: !24, file: !24, line: 451, type: !62, scopeLine: 451, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!859 = !DILocation(line: 452, column: 5, scope: !858)
!860 = !DILocation(line: 452, column: 23, scope: !858)
!861 = !DILocation(line: 452, column: 29, scope: !858)
!862 = !DILocation(line: 452, column: 29, scope: !858, atomGroup: 1, atomRank: 2)
!863 = !DILocation(line: 452, column: 29, scope: !858, atomGroup: 1, atomRank: 1)
!864 = !DILocation(line: 453, column: 1, scope: !858, atomGroup: 2, atomRank: 1)
!865 = distinct !DISubprogram(name: "BtlFacade_SetResult", scope: !24, file: !24, line: 456, type: !94, scopeLine: 456, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !866, keyInstructions: true)
!866 = !{!867}
!867 = !DILocalVariable(name: "kind", arg: 1, scope: !865, file: !24, line: 456, type: !27)
!868 = !DILocation(line: 0, scope: !865)
!869 = !DILocation(line: 457, column: 5, scope: !865, atomGroup: 1, atomRank: 1)
!870 = !DILocation(line: 459, column: 9, scope: !871)
!871 = distinct !DILexicalBlock(scope: !865, file: !24, line: 457, column: 19)
!872 = !DILocation(line: 460, column: 9, scope: !871, atomGroup: 2, atomRank: 1)
!873 = !DILocation(line: 462, column: 9, scope: !871)
!874 = !DILocation(line: 463, column: 9, scope: !871, atomGroup: 3, atomRank: 1)
!875 = !DILocation(line: 465, column: 9, scope: !871)
!876 = !DILocation(line: 466, column: 9, scope: !871, atomGroup: 4, atomRank: 1)
!877 = !DILocation(line: 468, column: 9, scope: !871)
!878 = !DILocation(line: 469, column: 9, scope: !871, atomGroup: 5, atomRank: 1)
!879 = !DILocation(line: 471, column: 1, scope: !865, atomGroup: 6, atomRank: 1)
!880 = !DISubprogram(name: "BattleResult_Set", scope: !881, file: !881, line: 199, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!881 = !DIFile(filename: "include/battle/battle_work.h", directory: "/src")
!882 = distinct !DISubprogram(name: "BtlFacade_IsNotFinished", scope: !24, file: !24, line: 474, type: !584, scopeLine: 474, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!883 = !DILocation(line: 475, column: 12, scope: !882)
!884 = !DILocation(line: 475, column: 30, scope: !882, atomGroup: 1, atomRank: 3)
!885 = !DILocation(line: 475, column: 30, scope: !882, atomGroup: 1, atomRank: 2)
!886 = !DILocation(line: 475, column: 5, scope: !882, atomGroup: 1, atomRank: 1)
!887 = !DISubprogram(name: "BtlSeq_IsFinish", scope: !670, file: !670, line: 122, type: !584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!888 = distinct !DISubprogram(name: "BtlFacade_BeginInterrupt", scope: !24, file: !24, line: 479, type: !62, scopeLine: 479, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!889 = !DILocation(line: 480, column: 5, scope: !888)
!890 = !DILocation(line: 481, column: 1, scope: !888, atomGroup: 1, atomRank: 1)
!891 = !DISubprogram(name: "BtlEvent_BeginInterrupt", scope: !87, file: !87, line: 116, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!892 = distinct !DISubprogram(name: "BtlFacade_EndInterrupt", scope: !24, file: !24, line: 484, type: !62, scopeLine: 484, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!893 = !DILocation(line: 485, column: 5, scope: !892)
!894 = !DILocation(line: 486, column: 1, scope: !892, atomGroup: 1, atomRank: 1)
!895 = !DISubprogram(name: "BtlEvent_EndInterrupt", scope: !87, file: !87, line: 117, type: !62, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!896 = distinct !DISubprogram(name: "BtlFacade_BeginWait", scope: !24, file: !24, line: 489, type: !62, scopeLine: 489, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!897 = !DILocation(line: 490, column: 5, scope: !896)
!898 = !DILocation(line: 491, column: 1, scope: !896, atomGroup: 1, atomRank: 1)
!899 = distinct !DISubprogram(name: "BtlFacade_IsWaitOff", scope: !24, file: !24, line: 494, type: !584, scopeLine: 494, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!900 = !DILocation(line: 495, column: 12, scope: !899, atomGroup: 1, atomRank: 2)
!901 = !DILocation(line: 495, column: 5, scope: !899, atomGroup: 1, atomRank: 1)
!902 = !DISubprogram(name: "BtlEvent_IsWaitOff", scope: !87, file: !87, line: 119, type: !584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
