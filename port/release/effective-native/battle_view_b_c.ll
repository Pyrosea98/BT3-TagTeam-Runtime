; ModuleID = '/src/src/battle/view_b_c.c'
source_filename = "/src/src/battle/view_b_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.LipSync = type { i32, i32, i16, i16, float, float }
%struct.ChrTblEntry = type { i32, i32, i16, i16, i16, i16, [7 x i32], [4 x i8], float, float, [4 x i8] }

@gLipSyncOpen = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gLipSyncWaiting = dso_local local_unnamed_addr global i32 0, align 4, !dbg !49
@gSaveData = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gCommonRes = external local_unnamed_addr global i32, align 4
@__const.Text_PutNumber.digit = private unnamed_addr constant [10 x i16] [i16 4351, i16 4607, i16 4863, i16 5119, i16 5375, i16 5631, i16 5887, i16 6143, i16 6399, i16 6655], align 16
@gLipSync = external global %struct.LipSync, align 4
@switch.table.CpuLevel_FromSetting = private unnamed_addr constant [4 x i32] [i32 6, i32 13, i32 21, i32 29], align 4
@switch.table.Demo_SetupBattle = private unnamed_addr constant [9 x i32] [i32 10, i32 42, i32 25, i32 39, i32 23, i32 73, i32 0, i32 50, i32 5], align 4
@switch.table.Demo_SetupBattle.1 = private unnamed_addr constant [9 x i32] [i32 147, i32 108, i32 92, i32 96, i32 111, i32 91, i32 30, i32 114, i32 37], align 4
@switch.table.Demo_SetupBattle.2 = private unnamed_addr constant [9 x i32] [i32 29, i32 6, i32 2, i32 1, i32 1, i32 16, i32 25, i32 5, i32 1], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_PlayWithSubtitle(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !60 {
    #dbg_value(ptr %0, !80, !DIExpression(), !83)
    #dbg_value(i32 %1, !81, !DIExpression(), !83)
    #dbg_value(i32 %2, !82, !DIExpression(), !83)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !84
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 5640, !dbg !86
  %6 = load i32, ptr addrspace(271) %5, align 8, !dbg !86
  %7 = and i32 %6, 1, !dbg !87
  %8 = icmp eq i32 %7, 0, !dbg !88
  %9 = add nsw i32 %2, %1, !dbg !89
  br i1 %8, label %13, label %10, !dbg !90

10:                                               ; preds = %3
  %11 = add nsw i32 %9, 1372, !dbg !91
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %11, i32 noundef 128, i32 noundef 0) #9, !dbg !93
  %12 = icmp eq ptr %0, null, !dbg !94
  br i1 %12, label %38, label %15, !dbg !96

13:                                               ; preds = %3
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %9, i32 noundef 128, i32 noundef 0) #9, !dbg !97
  %14 = icmp eq ptr %0, null, !dbg !99
  br i1 %14, label %38, label %15, !dbg !101

15:                                               ; preds = %13, %10
  %16 = phi i32 [ 8, %10 ], [ 4, %13 ]
  %17 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !89
  %18 = shl i32 %2, 3, !dbg !89
  %19 = getelementptr i8, ptr addrspace(271) %17, i32 %18, !dbg !89
  %20 = getelementptr i8, ptr addrspace(271) %19, i32 %16, !dbg !89
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !89
  %22 = and i32 %21, -4, !dbg !89
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %22, !dbg !89
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !89
  %25 = tail call ptr @memset(ptr noundef nonnull @gLipSync, i32 noundef 0, i32 noundef 20) #9, !dbg !102
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 8), align 4, !dbg !121
  store i32 1, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), align 4, !dbg !122
  %26 = getelementptr inbounds nuw i8, ptr %24, i64 8, !dbg !123
  %27 = tail call i32 @Mem_ReadS32(ptr noundef nonnull %26) #9, !dbg !124
  %28 = trunc i32 %27 to i16, !dbg !125
  store i16 %28, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 10), align 2, !dbg !126
  %29 = getelementptr inbounds nuw i8, ptr %24, i64 16, !dbg !127
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !128
  store ptr addrspace(271) %30, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 4), align 4, !dbg !129
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 12), align 4, !dbg !130
  %31 = shl i32 %27, 2, !dbg !131
  %32 = and i32 %31, 262140, !dbg !131
  %33 = zext nneg i32 %32 to i64, !dbg !132
  %34 = getelementptr inbounds nuw i8, ptr %29, i64 %33, !dbg !133
  %35 = getelementptr inbounds i8, ptr %34, i64 -4, !dbg !134
  %36 = tail call i32 @Mem_ReadU16(ptr noundef nonnull %35) #9, !dbg !135
  %37 = sitofp i32 %36 to float, !dbg !136
  store float %37, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 16), align 4, !dbg !137
  store i32 0, ptr @gLipSyncOpen, align 4, !dbg !138
  store i32 1, ptr @gLipSyncWaiting, align 4, !dbg !139
  br label %38, !dbg !140

38:                                               ; preds = %15, %13, %10
  ret void, !dbg !140
}

; Function Attrs: noimplicitfloat
declare !dbg !141 dso_local void @Voice_Play(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @LipSync_Start(ptr noundef %0) local_unnamed_addr #0 !dbg !103 {
    #dbg_value(ptr %0, !108, !DIExpression(), !145)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), !109, !DIExpression(), !145)
    #dbg_value(i32 1, !120, !DIExpression(), !145)
  %2 = tail call ptr @memset(ptr noundef nonnull @gLipSync, i32 noundef 0, i32 noundef 20) #9, !dbg !146
  store i16 0, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 8), align 4, !dbg !147
  store i32 1, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), align 4, !dbg !148
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !149
  %4 = tail call i32 @Mem_ReadS32(ptr noundef nonnull %3) #9, !dbg !150
  %5 = trunc i32 %4 to i16, !dbg !151
  store i16 %5, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 10), align 2, !dbg !152
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !153
    #dbg_value(ptr %6, !108, !DIExpression(), !145)
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !154
  store ptr addrspace(271) %7, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 4), align 4, !dbg !155
  store float 0.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 12), align 4, !dbg !156
  %8 = shl i32 %4, 2, !dbg !157
  %9 = and i32 %8, 262140, !dbg !157
  %10 = zext nneg i32 %9 to i64, !dbg !158
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 %10, !dbg !159
    #dbg_value(ptr %11, !108, !DIExpression(), !145)
  %12 = getelementptr inbounds i8, ptr %11, i64 -4, !dbg !160
  %13 = tail call i32 @Mem_ReadU16(ptr noundef nonnull %12) #9, !dbg !161
  %14 = sitofp i32 %13 to float, !dbg !162
  store float %14, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 16), align 4, !dbg !163
  store i32 0, ptr @gLipSyncOpen, align 4, !dbg !164
  store i32 1, ptr @gLipSyncWaiting, align 4, !dbg !165
  ret void, !dbg !166
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Voice_StopWithLip() local_unnamed_addr #0 !dbg !167 {
  tail call void @Voice_Stop(i32 noundef 0) #9, !dbg !170
  %1 = tail call ptr @memset(ptr noundef nonnull @gLipSync, i32 noundef 0, i32 noundef 20) #9, !dbg !171
  ret void, !dbg !174
}

; Function Attrs: noimplicitfloat
declare !dbg !175 dso_local void @Voice_Stop(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @LipSync_Clear() local_unnamed_addr #0 !dbg !172 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gLipSync, i32 noundef 0, i32 noundef 20) #9, !dbg !178
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SndOpt_Apply() local_unnamed_addr #0 !dbg !180 {
  tail call void @Bgm_SetVolume(i32 noundef 64) #9, !dbg !181
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !182
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 5796, !dbg !183
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !183
  %4 = xor i32 %3, 1, !dbg !184
  tail call void @Snd_SetStereo(i32 noundef %4) #9, !dbg !185
  ret void, !dbg !186
}

; Function Attrs: noimplicitfloat
declare !dbg !187 dso_local void @Bgm_SetVolume(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !188 dso_local void @Snd_SetStereo(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Progress_ClearTeams() local_unnamed_addr #0 !dbg !190 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !195
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1692, !dbg !196
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !195
  %4 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 308) #9, !dbg !197
    #dbg_value(i32 0, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %5 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1696, !dbg !206
  store i32 164, ptr addrspace(271) %6, align 4, !dbg !207
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1700, !dbg !199
  store i32 164, ptr addrspace(271) %8, align 4, !dbg !208
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %9 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1704, !dbg !199
  store i32 164, ptr addrspace(271) %10, align 4, !dbg !209
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1708, !dbg !199
  store i32 164, ptr addrspace(271) %12, align 4, !dbg !210
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 1712, !dbg !199
  store i32 164, ptr addrspace(271) %14, align 4, !dbg !211
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %15 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 1716, !dbg !199
  store i32 164, ptr addrspace(271) %16, align 4, !dbg !212
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 1720, !dbg !199
  store i32 164, ptr addrspace(271) %18, align 4, !dbg !213
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %19 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1724, !dbg !199
  store i32 164, ptr addrspace(271) %20, align 4, !dbg !214
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %21 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1728, !dbg !199
  store i32 164, ptr addrspace(271) %22, align 4, !dbg !215
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %23 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1732, !dbg !199
  store i32 164, ptr addrspace(271) %24, align 4, !dbg !216
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 1, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %25 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 1740, !dbg !206
  store i32 164, ptr addrspace(271) %26, align 4, !dbg !217
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %27 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1744, !dbg !199
  store i32 164, ptr addrspace(271) %28, align 4, !dbg !218
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %29 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 1748, !dbg !199
  store i32 164, ptr addrspace(271) %30, align 4, !dbg !219
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %31 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1752, !dbg !199
  store i32 164, ptr addrspace(271) %32, align 4, !dbg !220
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %33 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 1756, !dbg !199
  store i32 164, ptr addrspace(271) %34, align 4, !dbg !221
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %35 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1760, !dbg !199
  store i32 164, ptr addrspace(271) %36, align 4, !dbg !222
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %37 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 1764, !dbg !199
  store i32 164, ptr addrspace(271) %38, align 4, !dbg !223
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %39 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 1768, !dbg !199
  store i32 164, ptr addrspace(271) %40, align 4, !dbg !224
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %41 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1772, !dbg !199
  store i32 164, ptr addrspace(271) %42, align 4, !dbg !225
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %43 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1776, !dbg !199
  store i32 164, ptr addrspace(271) %44, align 4, !dbg !226
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 2, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %45 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 1784, !dbg !206
  store i32 164, ptr addrspace(271) %46, align 4, !dbg !227
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %47 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 1788, !dbg !199
  store i32 164, ptr addrspace(271) %48, align 4, !dbg !228
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %49 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 1792, !dbg !199
  store i32 164, ptr addrspace(271) %50, align 4, !dbg !229
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %51 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 1796, !dbg !199
  store i32 164, ptr addrspace(271) %52, align 4, !dbg !230
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %53 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1800, !dbg !199
  store i32 164, ptr addrspace(271) %54, align 4, !dbg !231
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %55 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 1804, !dbg !199
  store i32 164, ptr addrspace(271) %56, align 4, !dbg !232
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %57 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1808, !dbg !199
  store i32 164, ptr addrspace(271) %58, align 4, !dbg !233
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %59 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 1812, !dbg !199
  store i32 164, ptr addrspace(271) %60, align 4, !dbg !234
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %61 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 1816, !dbg !199
  store i32 164, ptr addrspace(271) %62, align 4, !dbg !235
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %63 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1820, !dbg !199
  store i32 164, ptr addrspace(271) %64, align 4, !dbg !236
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 3, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %65 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 1828, !dbg !206
  store i32 164, ptr addrspace(271) %66, align 4, !dbg !237
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %67 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1832, !dbg !199
  store i32 164, ptr addrspace(271) %68, align 4, !dbg !238
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %69 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 1836, !dbg !199
  store i32 164, ptr addrspace(271) %70, align 4, !dbg !239
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %71 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 1840, !dbg !199
  store i32 164, ptr addrspace(271) %72, align 4, !dbg !240
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %73 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1844, !dbg !199
  store i32 164, ptr addrspace(271) %74, align 4, !dbg !241
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %75 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 1848, !dbg !199
  store i32 164, ptr addrspace(271) %76, align 4, !dbg !242
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %77 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 1852, !dbg !199
  store i32 164, ptr addrspace(271) %78, align 4, !dbg !243
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %79 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 1856, !dbg !199
  store i32 164, ptr addrspace(271) %80, align 4, !dbg !244
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %81 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 1860, !dbg !199
  store i32 164, ptr addrspace(271) %82, align 4, !dbg !245
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %83 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1864, !dbg !199
  store i32 164, ptr addrspace(271) %84, align 4, !dbg !246
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 4, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %85 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1872, !dbg !206
  store i32 164, ptr addrspace(271) %86, align 4, !dbg !247
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %87 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 1876, !dbg !199
  store i32 164, ptr addrspace(271) %88, align 4, !dbg !248
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %89 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 1880, !dbg !199
  store i32 164, ptr addrspace(271) %90, align 4, !dbg !249
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %91 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 1884, !dbg !199
  store i32 164, ptr addrspace(271) %92, align 4, !dbg !250
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %93 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 1888, !dbg !199
  store i32 164, ptr addrspace(271) %94, align 4, !dbg !251
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %95 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 1892, !dbg !199
  store i32 164, ptr addrspace(271) %96, align 4, !dbg !252
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %97 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 1896, !dbg !199
  store i32 164, ptr addrspace(271) %98, align 4, !dbg !253
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %99 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 1900, !dbg !199
  store i32 164, ptr addrspace(271) %100, align 4, !dbg !254
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %101 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 1904, !dbg !199
  store i32 164, ptr addrspace(271) %102, align 4, !dbg !255
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %103 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1908, !dbg !199
  store i32 164, ptr addrspace(271) %104, align 4, !dbg !256
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 5, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %105 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 1916, !dbg !206
  store i32 164, ptr addrspace(271) %106, align 4, !dbg !257
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %107 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1920, !dbg !199
  store i32 164, ptr addrspace(271) %108, align 4, !dbg !258
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %109 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1924, !dbg !199
  store i32 164, ptr addrspace(271) %110, align 4, !dbg !259
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %111 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 1928, !dbg !199
  store i32 164, ptr addrspace(271) %112, align 4, !dbg !260
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %113 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1932, !dbg !199
  store i32 164, ptr addrspace(271) %114, align 4, !dbg !261
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %115 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1936, !dbg !199
  store i32 164, ptr addrspace(271) %116, align 4, !dbg !262
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %117 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 1940, !dbg !199
  store i32 164, ptr addrspace(271) %118, align 4, !dbg !263
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %119 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 1944, !dbg !199
  store i32 164, ptr addrspace(271) %120, align 4, !dbg !264
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %121 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 1948, !dbg !199
  store i32 164, ptr addrspace(271) %122, align 4, !dbg !265
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %123 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 1952, !dbg !199
  store i32 164, ptr addrspace(271) %124, align 4, !dbg !266
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 6, !192, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %125 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 1960, !dbg !206
  store i32 164, ptr addrspace(271) %126, align 4, !dbg !267
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %127 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 1964, !dbg !199
  store i32 164, ptr addrspace(271) %128, align 4, !dbg !268
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %129 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 1968, !dbg !199
  store i32 164, ptr addrspace(271) %130, align 4, !dbg !269
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %131 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 1972, !dbg !199
  store i32 164, ptr addrspace(271) %132, align 4, !dbg !270
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %133 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 1976, !dbg !199
  store i32 164, ptr addrspace(271) %134, align 4, !dbg !271
    #dbg_value(i32 1, !193, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
    #dbg_value(i32 0, !194, !DIExpression(), !198)
  %135 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 1980, !dbg !199
  store i32 164, ptr addrspace(271) %136, align 4, !dbg !272
    #dbg_value(i32 1, !194, !DIExpression(), !198)
  %137 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1984, !dbg !199
  store i32 164, ptr addrspace(271) %138, align 4, !dbg !273
    #dbg_value(i32 2, !194, !DIExpression(), !198)
  %139 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 1988, !dbg !199
  store i32 164, ptr addrspace(271) %140, align 4, !dbg !274
    #dbg_value(i32 3, !194, !DIExpression(), !198)
  %141 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 1992, !dbg !199
  store i32 164, ptr addrspace(271) %142, align 4, !dbg !275
    #dbg_value(i32 4, !194, !DIExpression(), !198)
  %143 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !199
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 1996, !dbg !199
  store i32 164, ptr addrspace(271) %144, align 4, !dbg !276
    #dbg_value(i32 5, !194, !DIExpression(), !198)
    #dbg_value(i32 2, !193, !DIExpression(), !198)
    #dbg_value(i32 7, !192, !DIExpression(), !198)
  ret void, !dbg !277
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !278 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @ChrTbl_IsRelated(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !282 {
    #dbg_value(i32 %0, !286, !DIExpression(), !291)
    #dbg_value(i32 %1, !287, !DIExpression(), !291)
  %3 = icmp eq i32 %0, 79, !dbg !292
  %4 = icmp eq i32 %0, 109
  %5 = or i1 %3, %4, !dbg !294
  %6 = icmp eq i32 %0, 128
  %7 = or i1 %6, %5, !dbg !294
  %8 = icmp eq i32 %1, 79
  %9 = or i1 %8, %7, !dbg !294
  %10 = icmp eq i32 %1, 109
  %11 = or i1 %10, %9, !dbg !294
  %12 = icmp eq i32 %1, 128
  %13 = or i1 %12, %11, !dbg !294
  br i1 %13, label %82, label %14, !dbg !294

14:                                               ; preds = %2
    #dbg_value(ptr addrspace(271) poison, !288, !DIExpression(), !291)
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !289, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !291)
  %15 = icmp eq i32 %0, %1, !dbg !295
  br i1 %15, label %82, label %16, !dbg !297

16:                                               ; preds = %14
  %17 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !298
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !298
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !299
    #dbg_value(ptr addrspace(271) %19, !288, !DIExpression(), !291)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !300
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !300
    #dbg_value(!DIArgList(ptr addrspace(271) %19, i32 %21), !289, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 18446744073709551612, DW_OP_and, DW_OP_plus, DW_OP_stack_value), !291)
  %22 = and i32 %21, -4, !dbg !301
    #dbg_value(!DIArgList(ptr addrspace(271) %19, i32 %22), !289, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !291)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %22, !dbg !302
    #dbg_value(ptr addrspace(271) %23, !289, !DIExpression(), !291)
    #dbg_value(i32 0, !290, !DIExpression(), !291)
  %24 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %23, i32 %0
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 44
  %26 = getelementptr inbounds %struct.ChrTblEntry, ptr addrspace(271) %23, i32 %1
  %27 = load i8, ptr addrspace(271) %25, align 1, !dbg !303
  %28 = icmp ne i8 %27, -1, !dbg !307
  %29 = zext i8 %27 to i32
  %30 = icmp eq i32 %1, %29
  %31 = and i1 %28, %30, !dbg !308
  br i1 %31, label %82, label %75, !dbg !308

32:                                               ; preds = %75
    #dbg_value(i32 1, !290, !DIExpression(), !291)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 45, !dbg !303
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !303
  %35 = icmp ne i8 %34, -1, !dbg !309
  %36 = zext i8 %34 to i32
  %37 = icmp eq i32 %1, %36
  %38 = and i1 %35, %37, !dbg !310
  br i1 %38, label %82, label %39, !dbg !310

39:                                               ; preds = %32
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 45, !dbg !311
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !311
  %42 = icmp ne i8 %41, -1, !dbg !313
  %43 = zext i8 %41 to i32
  %44 = icmp eq i32 %0, %43
  %45 = and i1 %42, %44, !dbg !314
    #dbg_value(i32 1, !290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !291)
  br i1 %45, label %82, label %46, !dbg !314

46:                                               ; preds = %39
    #dbg_value(i32 2, !290, !DIExpression(), !291)
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 46, !dbg !303
  %48 = load i8, ptr addrspace(271) %47, align 1, !dbg !303
  %49 = icmp ne i8 %48, -1, !dbg !315
  %50 = zext i8 %48 to i32
  %51 = icmp eq i32 %1, %50
  %52 = and i1 %49, %51, !dbg !316
  br i1 %52, label %82, label %53, !dbg !316

53:                                               ; preds = %46
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 46, !dbg !311
  %55 = load i8, ptr addrspace(271) %54, align 1, !dbg !311
  %56 = icmp ne i8 %55, -1, !dbg !317
  %57 = zext i8 %55 to i32
  %58 = icmp eq i32 %0, %57
  %59 = and i1 %56, %58, !dbg !318
    #dbg_value(i32 2, !290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !291)
  br i1 %59, label %82, label %60, !dbg !318

60:                                               ; preds = %53
    #dbg_value(i32 3, !290, !DIExpression(), !291)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 47, !dbg !303
  %62 = load i8, ptr addrspace(271) %61, align 1, !dbg !303
  %63 = icmp ne i8 %62, -1, !dbg !319
  %64 = zext i8 %62 to i32
  %65 = icmp eq i32 %1, %64
  %66 = and i1 %63, %65, !dbg !320
  br i1 %66, label %82, label %67, !dbg !320

67:                                               ; preds = %60
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 47, !dbg !311
  %69 = load i8, ptr addrspace(271) %68, align 1, !dbg !311
  %70 = icmp ne i8 %69, -1, !dbg !321
  %71 = zext i8 %69 to i32
  %72 = icmp eq i32 %0, %71
  %73 = and i1 %70, %72, !dbg !322
    #dbg_value(i32 3, !290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !291)
  %74 = zext i1 %73 to i32, !dbg !322
  br label %82, !dbg !322

75:                                               ; preds = %16
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 44
  %77 = load i8, ptr addrspace(271) %76, align 1, !dbg !311
  %78 = icmp ne i8 %77, -1, !dbg !323
  %79 = zext i8 %77 to i32
  %80 = icmp eq i32 %0, %79
  %81 = and i1 %78, %80, !dbg !324
    #dbg_value(i32 0, !290, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !291)
  br i1 %81, label %82, label %32, !dbg !324

82:                                               ; preds = %67, %75, %16, %32, %39, %46, %53, %60, %14, %2
  %83 = phi i32 [ 1, %14 ], [ 0, %2 ], [ 1, %75 ], [ 1, %16 ], [ 1, %60 ], [ 1, %32 ], [ 1, %39 ], [ %74, %67 ], [ 1, %46 ], [ 1, %53 ], !dbg !291
  ret i32 %83, !dbg !325
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 30) i32 @CpuLevel_FromSetting(i32 noundef %0) local_unnamed_addr #4 !dbg !326 {
    #dbg_value(i32 %0, !330, !DIExpression(), !332)
    #dbg_value(i32 0, !331, !DIExpression(), !332)
  %2 = add i32 %0, -1, !dbg !333
  %3 = icmp ult i32 %2, 4, !dbg !333
  br i1 %3, label %4, label %8, !dbg !333

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !333
  %6 = getelementptr inbounds nuw i32, ptr @switch.table.CpuLevel_FromSetting, i64 %5, !dbg !333
  %7 = load i32, ptr %6, align 4, !dbg !333
  br label %8, !dbg !333

8:                                                ; preds = %4, %1
  %9 = phi i32 [ 0, %1 ], [ %7, %4 ], !dbg !332
    #dbg_value(i32 %9, !331, !DIExpression(), !332)
  ret i32 %9, !dbg !334
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 -1, 5) i32 @CpuLevel_ToSetting(i32 noundef %0) local_unnamed_addr #4 !dbg !335 {
    #dbg_value(i32 %0, !339, !DIExpression(), !341)
    #dbg_value(i32 0, !340, !DIExpression(), !341)
  switch i32 %0, label %7 [
    i32 -1, label %2
    i32 29, label %6
    i32 6, label %3
    i32 13, label %4
    i32 21, label %5
  ], !dbg !342

2:                                                ; preds = %1
    #dbg_value(i32 -1, !340, !DIExpression(), !341)
  br label %7, !dbg !343

3:                                                ; preds = %1
    #dbg_value(i32 1, !340, !DIExpression(), !341)
  br label %7, !dbg !345

4:                                                ; preds = %1
    #dbg_value(i32 2, !340, !DIExpression(), !341)
  br label %7, !dbg !346

5:                                                ; preds = %1
    #dbg_value(i32 3, !340, !DIExpression(), !341)
  br label %7, !dbg !347

6:                                                ; preds = %1
    #dbg_value(i32 4, !340, !DIExpression(), !341)
  br label %7, !dbg !348

7:                                                ; preds = %1, %6, %5, %4, %3, %2
  %8 = phi i32 [ 0, %1 ], [ -1, %2 ], [ 4, %6 ], [ 1, %3 ], [ 2, %4 ], [ 3, %5 ], !dbg !341
    #dbg_value(i32 %8, !340, !DIExpression(), !341)
  ret i32 %8, !dbg !349
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Demo_SetupBattle() local_unnamed_addr #0 !dbg !350 {
  %1 = alloca [2 x i32], align 4, !DIAssignID !368
    #dbg_assign(i1 poison, !352, !DIExpression(), !368, ptr %1, !DIExpression(), !369)
  %2 = alloca [2 x i32], align 4, !DIAssignID !370
    #dbg_assign(i1 poison, !354, !DIExpression(), !370, ptr %2, !DIExpression(), !369)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !371
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !372
    #dbg_value(i32 0, !355, !DIExpression(), !369)
    #dbg_value(i32 0, !356, !DIExpression(), !369)
    #dbg_value(i32 8, !359, !DIExpression(), !369)
  %3 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 8) #9, !dbg !373
  %4 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #9, !dbg !374
  br label %5, !dbg !375

5:                                                ; preds = %5, %0
  %6 = call i32 @Rand_Range(i32 noundef 9) #9, !dbg !376
    #dbg_value(i32 %6, !357, !DIExpression(), !369)
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !378
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !379
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !379
  %10 = icmp eq i32 %9, %6, !dbg !380
  br i1 %10, label %5, label %11, !dbg !381, !llvm.loop !382

11:                                               ; preds = %5
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36
  store i32 %6, ptr addrspace(271) %12, align 4, !dbg !384
  %13 = icmp ult i32 %6, 9, !dbg !385
  br i1 %13, label %14, label %28, !dbg !385

14:                                               ; preds = %11
  %15 = zext nneg i32 %6 to i64, !dbg !385
  %16 = getelementptr inbounds nuw i32, ptr @switch.table.Demo_SetupBattle, i64 %15, !dbg !385
  %17 = load i32, ptr %16, align 4, !dbg !385
  %18 = zext nneg i32 %6 to i64, !dbg !385
  %19 = getelementptr inbounds nuw i32, ptr @switch.table.Demo_SetupBattle.1, i64 %18, !dbg !385
  %20 = load i32, ptr %19, align 4, !dbg !385
  %21 = zext nneg i32 %6 to i64, !dbg !385
  %22 = getelementptr inbounds nuw i32, ptr @switch.table.Demo_SetupBattle.2, i64 %21, !dbg !385
  %23 = load i32, ptr %22, align 4, !dbg !385
  store i32 %17, ptr %1, align 4, !dbg !386, !DIAssignID !388
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !386
  store i32 %20, ptr %24, align 4, !dbg !386, !DIAssignID !389
  store i32 0, ptr %2, align 4, !dbg !386, !DIAssignID !390
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !386
  store i32 0, ptr %25, align 4, !dbg !386, !DIAssignID !391
  %26 = call i32 @Rand_Range(i32 noundef 9) #9, !dbg !386
  %27 = add i32 %26, 8, !dbg !386
  br label %28, !dbg !392

28:                                               ; preds = %11, %14
  %29 = phi i32 [ 0, %11 ], [ %23, %14 ], !dbg !369
  %30 = phi i32 [ 0, %11 ], [ %27, %14 ], !dbg !369
    #dbg_value(i32 %30, !355, !DIExpression(), !369)
    #dbg_value(i32 %29, !356, !DIExpression(), !369)
  call void @Battle_ClearWork() #9, !dbg !392
  call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 7, i32 noundef %30, i32 noundef 5, i32 noundef 4, i32 noundef %29, i32 noundef 0) #9, !dbg !393
  call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 2, i32 noundef 0, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #9, !dbg !394
  call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 2, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #9, !dbg !395
    #dbg_value(i32 0, !358, !DIExpression(), !369)
    #dbg_value(i64 0, !358, !DIExpression(), !369)
    #dbg_value(float 1.000000e+02, !360, !DIExpression(), !396)
    #dbg_value(i32 13, !364, !DIExpression(), !396)
  %31 = load i32, ptr %2, align 4, !dbg !397
    #dbg_value(i32 %31, !365, !DIExpression(), !396)
  %32 = load i32, ptr %1, align 4, !dbg !398
    #dbg_value(i32 %32, !366, !DIExpression(), !396)
    #dbg_value(i64 0, !367, !DIExpression(), !396)
  call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %32, i32 noundef %31, i32 noundef 0, i32 noundef 13, float noundef 1.000000e+02, ptr noundef null) #9, !dbg !399
    #dbg_value(i64 1, !358, !DIExpression(), !369)
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !400
  %34 = load i32, ptr %33, align 4, !dbg !401
    #dbg_value(i32 %34, !365, !DIExpression(), !396)
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !402
  %36 = load i32, ptr %35, align 4, !dbg !403
    #dbg_value(i32 %36, !366, !DIExpression(), !396)
    #dbg_value(i64 1, !367, !DIExpression(), !396)
  call void @BattleSetup_SetMember(i32 noundef 1, i32 noundef 0, i32 noundef %36, i32 noundef %34, i32 noundef 0, i32 noundef 13, float noundef 1.000000e+02, ptr noundef null) #9, !dbg !399
    #dbg_value(i64 2, !358, !DIExpression(), !369)
  call void @BattleSetup_Finish() #9, !dbg !404
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !405
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !405
  ret void, !dbg !406
}

; Function Attrs: noimplicitfloat
declare !dbg !407 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !411 dso_local void @Battle_ClearWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !413 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !417 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !431 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !440 dso_local void @BattleSetup_Finish() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 8) i32 @MenuUtil_ClassifyId(i32 noundef %0) local_unnamed_addr #4 !dbg !441 {
    #dbg_value(i32 %0, !443, !DIExpression(), !444)
  %2 = add nsw i32 %0, -20102, !dbg !445
  %3 = icmp ult i32 %2, 8, !dbg !447
  %4 = add nsw i32 %0, -20111
  %5 = icmp ult i32 %4, 889
  %6 = select i1 %3, i1 true, i1 %5, !dbg !448
  br i1 %6, label %22, label %7, !dbg !448

7:                                                ; preds = %1
  %8 = icmp eq i32 %0, 20101, !dbg !449
  %9 = add nsw i32 %0, -23000
  %10 = icmp ult i32 %9, 1000
  %11 = select i1 %8, i1 true, i1 %10, !dbg !451
  br i1 %11, label %22, label %12, !dbg !451

12:                                               ; preds = %7
  switch i32 %0, label %15 [
    i32 20110, label %22
    i32 29000, label %13
    i32 29001, label %14
    i32 20100, label %18
  ], !dbg !452

13:                                               ; preds = %12
  br label %22, !dbg !454

14:                                               ; preds = %12
  br label %22, !dbg !457

15:                                               ; preds = %12
  %16 = add nsw i32 %0, -50000, !dbg !460
  %17 = icmp ult i32 %16, 10000, !dbg !462
  br i1 %17, label %18, label %19, !dbg !463

18:                                               ; preds = %12, %15
  br label %22, !dbg !464

19:                                               ; preds = %15
  %20 = icmp eq i32 %0, 80430, !dbg !466
  %21 = select i1 %20, i32 6, i32 7, !dbg !467
  br label %22, !dbg !468

22:                                               ; preds = %12, %7, %1, %19, %18, %14, %13
  %23 = phi i32 [ %21, %19 ], [ 0, %1 ], [ 1, %7 ], [ 3, %13 ], [ 4, %14 ], [ 5, %18 ], [ 2, %12 ], !dbg !444
  ret i32 %23, !dbg !469
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @Text_FindBullet(ptr noundef %0, i32 noundef %1, ptr noundef writeonly captures(address_is_null) %2) local_unnamed_addr #5 !dbg !470 {
    #dbg_value(ptr %0, !475, !DIExpression(), !479)
    #dbg_value(i32 %1, !476, !DIExpression(), !479)
    #dbg_value(ptr %2, !477, !DIExpression(), !479)
  %4 = icmp slt i32 %1, 0, !dbg !480
  %5 = icmp eq ptr %0, null
  %6 = or i1 %5, %4, !dbg !482
  %7 = icmp eq ptr %2, null
  %8 = or i1 %6, %7, !dbg !482
  br i1 %8, label %23, label %9, !dbg !482

9:                                                ; preds = %3
  %10 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !483
  %11 = getelementptr inbounds nuw i32, ptr addrspace(271) %10, i32 %1, !dbg !483
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !483
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !483
  %14 = zext i32 %13 to i64, !dbg !484
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 %14, !dbg !485
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !486
    #dbg_value(ptr addrspace(271) %16, !478, !DIExpression(), !479)
  br label %17, !dbg !487

17:                                               ; preds = %20, %9
  %18 = phi ptr addrspace(271) [ %16, %9 ], [ %21, %20 ], !dbg !479
    #dbg_value(ptr addrspace(271) %18, !478, !DIExpression(), !479)
  %19 = load i16, ptr addrspace(271) %18, align 2, !dbg !488
  switch i16 %19, label %20 [
    i16 -12507, label %22
    i16 0, label %23
  ], !dbg !489

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 2, !dbg !490
    #dbg_value(ptr addrspace(271) %21, !478, !DIExpression(), !479)
  br label %17, !dbg !487, !llvm.loop !492

22:                                               ; preds = %17
  store ptr addrspace(271) %18, ptr %2, align 4, !dbg !494
  br label %23, !dbg !497

23:                                               ; preds = %17, %22, %3
  ret void, !dbg !498
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Text_PutNumber(ptr noundef writeonly captures(address_is_null) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !499 {
    #dbg_assign(i1 poison, !506, !DIExpression(), !516, ptr @__const.Text_PutNumber.digit, !DIExpression(), !517)
    #dbg_assign(i1 poison, !510, !DIExpression(), !518, ptr poison, !DIExpression(), !517)
    #dbg_value(ptr %0, !504, !DIExpression(), !517)
    #dbg_value(i32 %1, !505, !DIExpression(), !517)
    #dbg_assign(i1 poison, !506, !DIExpression(), !519, ptr @__const.Text_PutNumber.digit, !DIExpression(), !517)
    #dbg_assign(i1 poison, !510, !DIExpression(), !520, ptr poison, !DIExpression(), !517)
  %3 = icmp eq ptr %0, null, !dbg !521
  br i1 %3, label %38, label %4, !dbg !523

4:                                                ; preds = %2
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !524
    #dbg_value(ptr addrspace(271) %5, !515, !DIExpression(), !517)
  %6 = tail call i32 @llvm.umin.i32(i32 %1, i32 99999), !dbg !526
    #dbg_value(i32 %6, !505, !DIExpression(), !517)
    #dbg_value(i32 0, !514, !DIExpression(), !517)
    #dbg_value(ptr addrspace(271) %5, !515, !DIExpression(), !517)
    #dbg_value(ptr addrspace(271) %5, !515, !DIExpression(), !517)
    #dbg_value(i64 0, !514, !DIExpression(), !517)
    #dbg_value(i32 %6, !505, !DIExpression(), !517)
  %7 = udiv i32 %6, 10000, !dbg !528
  %8 = zext nneg i32 %7 to i64, !dbg !531
  %9 = getelementptr inbounds nuw i16, ptr @__const.Text_PutNumber.digit, i64 %8, !dbg !531
  %10 = load i16, ptr %9, align 2, !dbg !532
  store i16 %10, ptr addrspace(271) %5, align 2, !dbg !533
  %11 = urem i32 %6, 10000, !dbg !534
    #dbg_value(i32 %11, !505, !DIExpression(), !517)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2, !dbg !535
    #dbg_value(ptr addrspace(271) %12, !515, !DIExpression(), !517)
    #dbg_value(i64 1, !514, !DIExpression(), !517)
  %13 = trunc nuw nsw i32 %11 to i16, !dbg !528
  %14 = udiv i16 %13, 1000, !dbg !528
  %15 = zext nneg i16 %14 to i64, !dbg !531
  %16 = getelementptr inbounds nuw i16, ptr @__const.Text_PutNumber.digit, i64 %15, !dbg !531
  %17 = load i16, ptr %16, align 2, !dbg !536
  store i16 %17, ptr addrspace(271) %12, align 2, !dbg !537
  %18 = trunc nuw nsw i32 %11 to i16, !dbg !538
  %19 = urem i16 %18, 1000, !dbg !538
    #dbg_value(i16 %19, !505, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !517)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !539
    #dbg_value(ptr addrspace(271) %20, !515, !DIExpression(), !517)
    #dbg_value(i64 2, !514, !DIExpression(), !517)
  %21 = udiv i16 %19, 100, !dbg !528
  %22 = zext nneg i16 %21 to i64, !dbg !531
  %23 = getelementptr inbounds nuw i16, ptr @__const.Text_PutNumber.digit, i64 %22, !dbg !531
  %24 = load i16, ptr %23, align 2, !dbg !540
  store i16 %24, ptr addrspace(271) %20, align 2, !dbg !541
  %25 = urem i16 %19, 100, !dbg !542
    #dbg_value(i16 %25, !505, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !517)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 6, !dbg !543
    #dbg_value(ptr addrspace(271) %26, !515, !DIExpression(), !517)
    #dbg_value(i64 3, !514, !DIExpression(), !517)
  %27 = trunc nuw nsw i16 %25 to i8, !dbg !528
  %28 = udiv i8 %27, 10, !dbg !528
  %29 = zext nneg i8 %28 to i64, !dbg !531
  %30 = getelementptr inbounds nuw i16, ptr @__const.Text_PutNumber.digit, i64 %29, !dbg !531
  %31 = load i16, ptr %30, align 2, !dbg !544
  store i16 %31, ptr addrspace(271) %26, align 2, !dbg !545
  %32 = trunc nuw nsw i16 %25 to i8, !dbg !546
  %33 = urem i8 %32, 10, !dbg !546
    #dbg_value(i8 %33, !505, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !517)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !547
    #dbg_value(ptr addrspace(271) %34, !515, !DIExpression(), !517)
    #dbg_value(i64 4, !514, !DIExpression(), !517)
  %35 = zext nneg i8 %33 to i64, !dbg !531
  %36 = getelementptr inbounds nuw i16, ptr @__const.Text_PutNumber.digit, i64 %35, !dbg !531
  %37 = load i16, ptr %36, align 2, !dbg !548
  store i16 %37, ptr addrspace(271) %34, align 2, !dbg !549
    #dbg_value(i32 0, !505, !DIExpression(), !517)
    #dbg_value(ptr addrspace(271) %34, !515, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !517)
    #dbg_value(i64 5, !514, !DIExpression(), !517)
  br label %38, !dbg !550

38:                                               ; preds = %4, %2
  ret void, !dbg !550
}

; Function Attrs: noimplicitfloat
declare !dbg !551 dso_local i32 @Mem_ReadS32(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local i32 @Mem_ReadU16(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @LipSync_Update() local_unnamed_addr #0 !dbg !558 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !563
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !565
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !565
  %4 = and i32 %3, 256, !dbg !566
  %5 = icmp eq i32 %4, 0, !dbg !567
  br i1 %5, label %6, label %66, !dbg !568

6:                                                ; preds = %0
  store i32 0, ptr @gLipSyncOpen, align 4, !dbg !569
  %7 = load i32, ptr @gLipSyncWaiting, align 4, !dbg !570
  %8 = icmp eq i32 %7, 0, !dbg !572
  br i1 %8, label %13, label %9, !dbg !573

9:                                                ; preds = %6
  %10 = tail call i32 @Voice_GetStat(i32 noundef 0) #9, !dbg !574
  %11 = icmp eq i32 %10, 3, !dbg !577
  br i1 %11, label %12, label %66, !dbg !578

12:                                               ; preds = %9
  store i32 0, ptr @gLipSyncWaiting, align 4, !dbg !579
  br label %13, !dbg !580

13:                                               ; preds = %12, %6
  %14 = load i32, ptr @gLipSync, align 4, !dbg !581
  %15 = icmp eq i32 %14, 0, !dbg !583
  br i1 %15, label %66, label %16, !dbg !584

16:                                               ; preds = %13
    #dbg_value(i32 -1, !562, !DIExpression(), !585)
  %17 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 8), align 4, !dbg !586
    #dbg_value(i16 %17, !561, !DIExpression(), !585)
  %18 = zext i16 %17 to i32, !dbg !587
  %19 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 10), align 2, !dbg !589
  %20 = zext i16 %19 to i32, !dbg !590
  %21 = add nsw i32 %20, -1, !dbg !591
  %22 = icmp sgt i32 %21, %18, !dbg !592
  br i1 %22, label %23, label %53, !dbg !593

23:                                               ; preds = %16, %42
  %24 = phi i32 [ %44, %42 ], [ %18, %16 ]
  %25 = phi i16 [ %43, %42 ], [ %17, %16 ]
    #dbg_value(i16 %25, !561, !DIExpression(), !585)
  %26 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 4), align 4, !dbg !594
  %27 = shl nuw nsw i32 %24, 2, !dbg !597
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %27, !dbg !598
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !599
  %30 = tail call i32 @Mem_ReadU16(ptr noundef %29) #9, !dbg !600
  %31 = sitofp i32 %30 to float, !dbg !601
  %32 = load float, ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 12), align 4, !dbg !602
  %33 = fcmp ult float %32, %31, !dbg !603
  br i1 %33, label %42, label %34, !dbg !604

34:                                               ; preds = %23
  %35 = load ptr addrspace(271), ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 4), align 4, !dbg !605
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 %27, !dbg !608
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 4, !dbg !609
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !610
  %39 = tail call i32 @Mem_ReadU16(ptr noundef %38) #9, !dbg !611
  %40 = sitofp i32 %39 to float, !dbg !612
  %41 = fcmp olt float %32, %40, !dbg !613
  br i1 %41, label %49, label %42, !dbg !614

42:                                               ; preds = %23, %34
  %43 = add nuw i16 %25, 1, !dbg !615
    #dbg_value(i16 %43, !561, !DIExpression(), !585)
  %44 = zext i16 %43 to i32, !dbg !587
  %45 = load i16, ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 10), align 2, !dbg !589
  %46 = zext i16 %45 to i32, !dbg !590
  %47 = add nsw i32 %46, -1, !dbg !591
  %48 = icmp sgt i32 %47, %44, !dbg !616
  br i1 %48, label %23, label %53, !dbg !617, !llvm.loop !618

49:                                               ; preds = %34
    #dbg_value(i32 %24, !562, !DIExpression(), !585)
  store i16 %25, ptr getelementptr inbounds nuw (i8, ptr @gLipSync, i64 8), align 4, !dbg !621
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), !560, !DIExpression(), !585)
  %50 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 12), align 4, !dbg !623
  %51 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 16), align 4, !dbg !625
  %52 = fcmp ogt float %50, %51, !dbg !626
  br i1 %52, label %53, label %55, !dbg !627

53:                                               ; preds = %42, %16, %49
  %54 = tail call ptr @memset(ptr noundef nonnull @gLipSync, i32 noundef 0, i32 noundef 20) #9, !dbg !628
  br label %66, !dbg !630

55:                                               ; preds = %49
  %56 = load ptr addrspace(271), ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 4), align 4, !dbg !631
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 %27, !dbg !633
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 2, !dbg !634
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !635
  %60 = tail call i32 @Mem_ReadU16(ptr noundef %59) #9, !dbg !636
  %61 = icmp eq i32 %60, 0, !dbg !637
  br i1 %61, label %63, label %62, !dbg !638

62:                                               ; preds = %55
  store i32 1, ptr @gLipSyncOpen, align 4, !dbg !639
  br label %63, !dbg !641

63:                                               ; preds = %62, %55
  %64 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 12), align 4, !dbg !642
  %65 = fadd float %64, 1.000000e+00, !dbg !643
  store float %65, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gLipSync to ptr addrspace(271)), i32 12), align 4, !dbg !644
  br label %66, !dbg !645

66:                                               ; preds = %13, %9, %0, %63, %53
  ret void, !dbg !646
}

; Function Attrs: noimplicitfloat
declare !dbg !647 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @LipSync_IsOpen() local_unnamed_addr #7 !dbg !648 {
  %1 = load i32, ptr @gLipSyncOpen, align 4, !dbg !651
  ret i32 %1, !dbg !652
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #8

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!52, !53, !54, !55, !56, !57, !58}
!llvm.ident = !{!59}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gLipSyncOpen", scope: !2, file: !51, line: 28, type: !25, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !48, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/view_b_c.c", directory: "/src")
!4 = !{!5, !9, !12, !20, !10, !47, !25, !43}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !11)
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrTblFile", file: !14, line: 136, baseType: !15)
!14 = !DIFile(filename: "include/battle/view_b.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrTblFile", file: !14, line: 132, size: 96, elements: !16)
!16 = !{!17, !18, !19}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !15, file: !14, line: 133, baseType: !10, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "charaOffset", scope: !15, file: !14, line: 134, baseType: !10, size: 32, offset: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "itemOffset", scope: !15, file: !14, line: 135, baseType: !10, size: 32, offset: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "ChrTblEntry", file: !14, line: 105, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ChrTblEntry", file: !14, line: 93, size: 480, elements: !23)
!23 = !{!24, !27, !28, !31, !32, !33, !34, !38, !42, !45, !46}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !22, file: !14, line: 94, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !26)
!26 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !22, file: !14, line: 95, baseType: !25, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !22, file: !14, line: 96, baseType: !29, size: 16, offset: 64)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !7, line: 16, baseType: !30)
!30 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !22, file: !14, line: 97, baseType: !29, size: 16, offset: 80)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "cost", scope: !22, file: !14, line: 98, baseType: !29, size: 16, offset: 96)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "baseLevel", scope: !22, file: !14, line: 99, baseType: !29, size: 16, offset: 112)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "exp", scope: !22, file: !14, line: 100, baseType: !35, size: 224, offset: 128)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 224, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 7)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "link", scope: !22, file: !14, line: 101, baseType: !39, size: 32, offset: 352)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 32, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 4)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "targetY", scope: !22, file: !14, line: 102, baseType: !43, size: 32, offset: 384)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !44)
!44 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "dist", scope: !22, file: !14, line: 103, baseType: !43, size: 32, offset: 416)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !22, file: !14, line: 104, baseType: !39, size: 32, offset: 448)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 32)
!48 = !{!0, !49}
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "gLipSyncWaiting", scope: !2, file: !51, line: 29, type: !25, isLocal: false, isDefinition: true)
!51 = !DIFile(filename: "src/battle/view_b_c.c", directory: "/src")
!52 = !{i32 7, !"Dwarf Version", i32 4}
!53 = !{i32 2, !"Debug Info Version", i32 3}
!54 = !{i32 1, !"wchar_size", i32 2}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"uwtable", i32 2}
!57 = !{i32 1, !"MaxTLSAlign", i32 65536}
!58 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!59 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!60 = distinct !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !51, file: !51, line: 36, type: !61, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !79, keyInstructions: true)
!61 = !DISubroutineType(types: !62)
!62 = !{null, !63, !25, !25}
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "LipPack", file: !14, line: 180, baseType: !65)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "LipPack", file: !14, line: 177, size: 96, elements: !66)
!66 = !{!67, !68}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !65, file: !14, line: 178, baseType: !10, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !65, file: !14, line: 179, baseType: !69, size: 64, offset: 32)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 64, elements: !77)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "LipPackEntry", file: !14, line: 175, baseType: !71)
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "LipPackEntry", file: !14, line: 173, size: 64, elements: !72)
!72 = !{!73}
!73 = !DIDerivedType(tag: DW_TAG_member, name: "ofs", scope: !71, file: !14, line: 174, baseType: !74, size: 64)
!74 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !75)
!75 = !{!76}
!76 = !DISubrange(count: 2)
!77 = !{!78}
!78 = !DISubrange(count: 1)
!79 = !{!80, !81, !82}
!80 = !DILocalVariable(name: "pack", arg: 1, scope: !60, file: !51, line: 36, type: !63)
!81 = !DILocalVariable(name: "base", arg: 2, scope: !60, file: !51, line: 36, type: !25)
!82 = !DILocalVariable(name: "line", arg: 3, scope: !60, file: !51, line: 36, type: !25)
!83 = !DILocation(line: 0, scope: !60)
!84 = !DILocation(line: 37, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !60, file: !51, line: 37, column: 9)
!86 = !DILocation(line: 37, column: 20, scope: !85)
!87 = !DILocation(line: 37, column: 26, scope: !85)
!88 = !DILocation(line: 37, column: 26, scope: !85, atomGroup: 1, atomRank: 2)
!89 = !DILocation(line: 0, scope: !85)
!90 = !DILocation(line: 37, column: 26, scope: !85, atomGroup: 1, atomRank: 1)
!91 = !DILocation(line: 38, column: 35, scope: !92)
!92 = distinct !DILexicalBlock(scope: !85, file: !51, line: 37, column: 31)
!93 = !DILocation(line: 38, column: 9, scope: !92)
!94 = !DILocation(line: 39, column: 18, scope: !95, atomGroup: 2, atomRank: 2)
!95 = distinct !DILexicalBlock(scope: !92, file: !51, line: 39, column: 13)
!96 = !DILocation(line: 39, column: 18, scope: !95, atomGroup: 2, atomRank: 1)
!97 = !DILocation(line: 43, column: 9, scope: !98)
!98 = distinct !DILexicalBlock(scope: !85, file: !51, line: 42, column: 12)
!99 = !DILocation(line: 44, column: 18, scope: !100, atomGroup: 3, atomRank: 2)
!100 = distinct !DILexicalBlock(scope: !98, file: !51, line: 44, column: 13)
!101 = !DILocation(line: 44, column: 18, scope: !100, atomGroup: 3, atomRank: 1)
!102 = !DILocation(line: 288, column: 5, scope: !103, inlinedAt: !89)
!103 = distinct !DISubprogram(name: "LipSync_Start", scope: !51, file: !51, line: 284, type: !104, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !107, keyInstructions: true)
!104 = !DISubroutineType(types: !105)
!105 = !{null, !106}
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!107 = !{!108, !109, !120}
!108 = !DILocalVariable(name: "data", arg: 1, scope: !103, file: !51, line: 284, type: !106)
!109 = !DILocalVariable(name: "lip", scope: !103, file: !51, line: 285, type: !110)
!110 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 32)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "LipSync", file: !14, line: 168, baseType: !112)
!112 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "LipSync", file: !14, line: 161, size: 160, elements: !113)
!113 = !{!114, !115, !116, !117, !118, !119}
!114 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !112, file: !14, line: 162, baseType: !25, size: 32)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "keys", scope: !112, file: !14, line: 163, baseType: !5, size: 32, offset: 32)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !112, file: !14, line: 164, baseType: !29, size: 16, offset: 64)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !112, file: !14, line: 165, baseType: !29, size: 16, offset: 80)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !112, file: !14, line: 166, baseType: !43, size: 32, offset: 96)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !112, file: !14, line: 167, baseType: !43, size: 32, offset: 128)
!120 = !DILocalVariable(name: "on", scope: !103, file: !51, line: 286, type: !25)
!121 = !DILocation(line: 289, column: 16, scope: !103, inlinedAt: !89, atomGroup: 97, atomRank: 1)
!122 = !DILocation(line: 290, column: 17, scope: !103, inlinedAt: !89, atomGroup: 96, atomRank: 1)
!123 = !DILocation(line: 291, column: 35, scope: !103, inlinedAt: !89)
!124 = !DILocation(line: 291, column: 18, scope: !103, inlinedAt: !89, atomGroup: 95, atomRank: 1)
!125 = !DILocation(line: 291, column: 18, scope: !103, inlinedAt: !89, atomGroup: 94, atomRank: 1)
!126 = !DILocation(line: 291, column: 16, scope: !103, inlinedAt: !89, atomGroup: 93, atomRank: 1)
!127 = !DILocation(line: 292, column: 10, scope: !103, inlinedAt: !89, atomGroup: 92, atomRank: 1)
!128 = !DILocation(line: 293, column: 17, scope: !103, inlinedAt: !89, atomGroup: 91, atomRank: 1)
!129 = !DILocation(line: 293, column: 15, scope: !103, inlinedAt: !89, atomGroup: 90, atomRank: 1)
!130 = !DILocation(line: 294, column: 15, scope: !103, inlinedAt: !89, atomGroup: 89, atomRank: 1)
!131 = !DILocation(line: 295, column: 24, scope: !103, inlinedAt: !89)
!132 = !DILocation(line: 295, column: 10, scope: !103, inlinedAt: !89)
!133 = !DILocation(line: 295, column: 10, scope: !103, inlinedAt: !89, atomGroup: 88, atomRank: 1)
!134 = !DILocation(line: 296, column: 36, scope: !103, inlinedAt: !89)
!135 = !DILocation(line: 296, column: 19, scope: !103, inlinedAt: !89, atomGroup: 87, atomRank: 1)
!136 = !DILocation(line: 296, column: 19, scope: !103, inlinedAt: !89, atomGroup: 86, atomRank: 1)
!137 = !DILocation(line: 296, column: 17, scope: !103, inlinedAt: !89, atomGroup: 85, atomRank: 1)
!138 = !DILocation(line: 297, column: 18, scope: !103, inlinedAt: !89, atomGroup: 84, atomRank: 1)
!139 = !DILocation(line: 298, column: 21, scope: !103, inlinedAt: !89, atomGroup: 83, atomRank: 1)
!140 = !DILocation(line: 48, column: 1, scope: !60, atomGroup: 4, atomRank: 1)
!141 = !DISubprogram(name: "Voice_Play", scope: !142, file: !142, line: 83, type: !143, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!142 = !DIFile(filename: "include/sys/adx.h", directory: "/src")
!143 = !DISubroutineType(types: !144)
!144 = !{null, !25, !25, !25, !25}
!145 = !DILocation(line: 0, scope: !103)
!146 = !DILocation(line: 288, column: 5, scope: !103)
!147 = !DILocation(line: 289, column: 16, scope: !103, atomGroup: 3, atomRank: 1)
!148 = !DILocation(line: 290, column: 17, scope: !103, atomGroup: 4, atomRank: 1)
!149 = !DILocation(line: 291, column: 35, scope: !103)
!150 = !DILocation(line: 291, column: 18, scope: !103, atomGroup: 5, atomRank: 3)
!151 = !DILocation(line: 291, column: 18, scope: !103, atomGroup: 5, atomRank: 2)
!152 = !DILocation(line: 291, column: 16, scope: !103, atomGroup: 5, atomRank: 1)
!153 = !DILocation(line: 292, column: 10, scope: !103, atomGroup: 6, atomRank: 2)
!154 = !DILocation(line: 293, column: 17, scope: !103, atomGroup: 7, atomRank: 2)
!155 = !DILocation(line: 293, column: 15, scope: !103, atomGroup: 7, atomRank: 1)
!156 = !DILocation(line: 294, column: 15, scope: !103, atomGroup: 8, atomRank: 1)
!157 = !DILocation(line: 295, column: 24, scope: !103)
!158 = !DILocation(line: 295, column: 10, scope: !103)
!159 = !DILocation(line: 295, column: 10, scope: !103, atomGroup: 9, atomRank: 2)
!160 = !DILocation(line: 296, column: 36, scope: !103)
!161 = !DILocation(line: 296, column: 19, scope: !103, atomGroup: 10, atomRank: 3)
!162 = !DILocation(line: 296, column: 19, scope: !103, atomGroup: 10, atomRank: 2)
!163 = !DILocation(line: 296, column: 17, scope: !103, atomGroup: 10, atomRank: 1)
!164 = !DILocation(line: 297, column: 18, scope: !103, atomGroup: 11, atomRank: 1)
!165 = !DILocation(line: 298, column: 21, scope: !103, atomGroup: 12, atomRank: 1)
!166 = !DILocation(line: 299, column: 1, scope: !103, atomGroup: 13, atomRank: 1)
!167 = distinct !DISubprogram(name: "Voice_StopWithLip", scope: !51, file: !51, line: 51, type: !168, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!168 = !DISubroutineType(types: !169)
!169 = !{null}
!170 = !DILocation(line: 52, column: 5, scope: !167)
!171 = !DILocation(line: 349, column: 5, scope: !172, inlinedAt: !173)
!172 = distinct !DISubprogram(name: "LipSync_Clear", scope: !51, file: !51, line: 348, type: !168, scopeLine: 348, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!173 = distinct !DILocation(line: 53, column: 5, scope: !167)
!174 = !DILocation(line: 54, column: 1, scope: !167, atomGroup: 1, atomRank: 1)
!175 = !DISubprogram(name: "Voice_Stop", scope: !142, file: !142, line: 88, type: !176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!176 = !DISubroutineType(types: !177)
!177 = !{null, !25}
!178 = !DILocation(line: 349, column: 5, scope: !172)
!179 = !DILocation(line: 350, column: 1, scope: !172, atomGroup: 1, atomRank: 1)
!180 = distinct !DISubprogram(name: "SndOpt_Apply", scope: !51, file: !51, line: 57, type: !168, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!181 = !DILocation(line: 58, column: 5, scope: !180)
!182 = !DILocation(line: 59, column: 19, scope: !180)
!183 = !DILocation(line: 59, column: 30, scope: !180)
!184 = !DILocation(line: 59, column: 40, scope: !180)
!185 = !DILocation(line: 59, column: 5, scope: !180)
!186 = !DILocation(line: 60, column: 1, scope: !180, atomGroup: 1, atomRank: 1)
!187 = !DISubprogram(name: "Bgm_SetVolume", scope: !142, file: !142, line: 68, type: !176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!188 = !DISubprogram(name: "Snd_SetStereo", scope: !189, file: !189, line: 197, type: !176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!189 = !DIFile(filename: "include/sys/snd.h", directory: "/src")
!190 = distinct !DISubprogram(name: "Progress_ClearTeams", scope: !51, file: !51, line: 63, type: !168, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !191, keyInstructions: true)
!191 = !{!192, !193, !194}
!192 = !DILocalVariable(name: "i", scope: !190, file: !51, line: 64, type: !25)
!193 = !DILocalVariable(name: "j", scope: !190, file: !51, line: 65, type: !25)
!194 = !DILocalVariable(name: "k", scope: !190, file: !51, line: 66, type: !25)
!195 = !DILocation(line: 68, column: 12, scope: !190)
!196 = !DILocation(line: 68, column: 23, scope: !190)
!197 = !DILocation(line: 68, column: 5, scope: !190)
!198 = !DILocation(line: 0, scope: !190)
!199 = !DILocation(line: 72, column: 17, scope: !200)
!200 = distinct !DILexicalBlock(scope: !201, file: !51, line: 71, column: 37)
!201 = distinct !DILexicalBlock(scope: !202, file: !51, line: 71, column: 13)
!202 = distinct !DILexicalBlock(scope: !203, file: !51, line: 70, column: 33)
!203 = distinct !DILexicalBlock(scope: !204, file: !51, line: 70, column: 9)
!204 = distinct !DILexicalBlock(scope: !205, file: !51, line: 69, column: 29)
!205 = distinct !DILexicalBlock(scope: !190, file: !51, line: 69, column: 5)
!206 = !DILocation(line: 72, column: 36, scope: !200)
!207 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 10, atomRank: 1)
!208 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 104, atomRank: 1)
!209 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 108, atomRank: 1)
!210 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 112, atomRank: 1)
!211 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 116, atomRank: 1)
!212 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 121, atomRank: 1)
!213 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 122, atomRank: 1)
!214 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 123, atomRank: 1)
!215 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 124, atomRank: 1)
!216 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 125, atomRank: 1)
!217 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 131, atomRank: 1)
!218 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 132, atomRank: 1)
!219 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 133, atomRank: 1)
!220 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 134, atomRank: 1)
!221 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 135, atomRank: 1)
!222 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 137, atomRank: 1)
!223 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 138, atomRank: 1)
!224 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 139, atomRank: 1)
!225 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 140, atomRank: 1)
!226 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 141, atomRank: 1)
!227 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 147, atomRank: 1)
!228 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 148, atomRank: 1)
!229 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 149, atomRank: 1)
!230 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 150, atomRank: 1)
!231 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 151, atomRank: 1)
!232 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 153, atomRank: 1)
!233 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 154, atomRank: 1)
!234 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 155, atomRank: 1)
!235 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 156, atomRank: 1)
!236 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 157, atomRank: 1)
!237 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 163, atomRank: 1)
!238 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 164, atomRank: 1)
!239 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 165, atomRank: 1)
!240 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 166, atomRank: 1)
!241 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 167, atomRank: 1)
!242 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 169, atomRank: 1)
!243 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 170, atomRank: 1)
!244 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 171, atomRank: 1)
!245 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 172, atomRank: 1)
!246 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 173, atomRank: 1)
!247 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 179, atomRank: 1)
!248 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 180, atomRank: 1)
!249 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 181, atomRank: 1)
!250 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 182, atomRank: 1)
!251 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 183, atomRank: 1)
!252 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 185, atomRank: 1)
!253 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 186, atomRank: 1)
!254 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 187, atomRank: 1)
!255 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 188, atomRank: 1)
!256 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 189, atomRank: 1)
!257 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 195, atomRank: 1)
!258 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 196, atomRank: 1)
!259 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 197, atomRank: 1)
!260 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 198, atomRank: 1)
!261 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 199, atomRank: 1)
!262 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 201, atomRank: 1)
!263 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 202, atomRank: 1)
!264 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 203, atomRank: 1)
!265 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 204, atomRank: 1)
!266 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 205, atomRank: 1)
!267 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 211, atomRank: 1)
!268 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 212, atomRank: 1)
!269 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 213, atomRank: 1)
!270 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 214, atomRank: 1)
!271 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 215, atomRank: 1)
!272 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 217, atomRank: 1)
!273 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 218, atomRank: 1)
!274 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 219, atomRank: 1)
!275 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 220, atomRank: 1)
!276 = !DILocation(line: 72, column: 48, scope: !200, atomGroup: 221, atomRank: 1)
!277 = !DILocation(line: 76, column: 1, scope: !190, atomGroup: 17, atomRank: 1)
!278 = !DISubprogram(name: "memset", scope: !51, file: !51, line: 25, type: !279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!279 = !DISubroutineType(types: !280)
!280 = !{!281, !281, !25, !10}
!281 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!282 = distinct !DISubprogram(name: "ChrTbl_IsRelated", scope: !51, file: !51, line: 80, type: !283, scopeLine: 80, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !285, keyInstructions: true)
!283 = !DISubroutineType(types: !284)
!284 = !{!25, !25, !25}
!285 = !{!286, !287, !288, !289, !290}
!286 = !DILocalVariable(name: "a", arg: 1, scope: !282, file: !51, line: 80, type: !25)
!287 = !DILocalVariable(name: "b", arg: 2, scope: !282, file: !51, line: 80, type: !25)
!288 = !DILocalVariable(name: "file", scope: !282, file: !51, line: 81, type: !12)
!289 = !DILocalVariable(name: "table", scope: !282, file: !51, line: 82, type: !20)
!290 = !DILocalVariable(name: "i", scope: !282, file: !51, line: 83, type: !25)
!291 = !DILocation(line: 0, scope: !282)
!292 = !DILocation(line: 85, column: 11, scope: !293, atomGroup: 1, atomRank: 2)
!293 = distinct !DILexicalBlock(scope: !282, file: !51, line: 85, column: 9)
!294 = !DILocation(line: 85, column: 19, scope: !293, atomGroup: 1, atomRank: 1)
!295 = !DILocation(line: 91, column: 11, scope: !296, atomGroup: 10, atomRank: 2)
!296 = distinct !DILexicalBlock(scope: !282, file: !51, line: 91, column: 9)
!297 = !DILocation(line: 91, column: 11, scope: !296, atomGroup: 10, atomRank: 1)
!298 = !DILocation(line: 89, column: 42, scope: !282)
!299 = !DILocation(line: 89, column: 42, scope: !282, atomGroup: 8, atomRank: 2)
!300 = !DILocation(line: 90, column: 82, scope: !282)
!301 = !DILocation(line: 90, column: 100, scope: !282)
!302 = !DILocation(line: 90, column: 72, scope: !282, atomGroup: 9, atomRank: 2)
!303 = !DILocation(line: 95, column: 13, scope: !304)
!304 = distinct !DILexicalBlock(scope: !305, file: !51, line: 95, column: 13)
!305 = distinct !DILexicalBlock(scope: !306, file: !51, line: 94, column: 29)
!306 = distinct !DILexicalBlock(scope: !282, file: !51, line: 94, column: 5)
!307 = !DILocation(line: 95, column: 30, scope: !304, atomGroup: 15, atomRank: 2)
!308 = !DILocation(line: 95, column: 38, scope: !304, atomGroup: 15, atomRank: 1)
!309 = !DILocation(line: 95, column: 30, scope: !304, atomGroup: 227, atomRank: 2)
!310 = !DILocation(line: 95, column: 38, scope: !304, atomGroup: 227, atomRank: 1)
!311 = !DILocation(line: 98, column: 13, scope: !312)
!312 = distinct !DILexicalBlock(scope: !305, file: !51, line: 98, column: 13)
!313 = !DILocation(line: 98, column: 30, scope: !312, atomGroup: 228, atomRank: 2)
!314 = !DILocation(line: 98, column: 38, scope: !312, atomGroup: 228, atomRank: 1)
!315 = !DILocation(line: 95, column: 30, scope: !304, atomGroup: 232, atomRank: 2)
!316 = !DILocation(line: 95, column: 38, scope: !304, atomGroup: 232, atomRank: 1)
!317 = !DILocation(line: 98, column: 30, scope: !312, atomGroup: 233, atomRank: 2)
!318 = !DILocation(line: 98, column: 38, scope: !312, atomGroup: 233, atomRank: 1)
!319 = !DILocation(line: 95, column: 30, scope: !304, atomGroup: 237, atomRank: 2)
!320 = !DILocation(line: 95, column: 38, scope: !304, atomGroup: 237, atomRank: 1)
!321 = !DILocation(line: 98, column: 30, scope: !312, atomGroup: 238, atomRank: 2)
!322 = !DILocation(line: 98, column: 38, scope: !312, atomGroup: 238, atomRank: 1)
!323 = !DILocation(line: 98, column: 30, scope: !312, atomGroup: 18, atomRank: 2)
!324 = !DILocation(line: 98, column: 38, scope: !312, atomGroup: 18, atomRank: 1)
!325 = !DILocation(line: 103, column: 1, scope: !282, atomGroup: 24, atomRank: 1)
!326 = distinct !DISubprogram(name: "CpuLevel_FromSetting", scope: !51, file: !51, line: 106, type: !327, scopeLine: 106, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !329, keyInstructions: true)
!327 = !DISubroutineType(types: !328)
!328 = !{!25, !10}
!329 = !{!330, !331}
!330 = !DILocalVariable(name: "setting", arg: 1, scope: !326, file: !51, line: 106, type: !10)
!331 = !DILocalVariable(name: "level", scope: !326, file: !51, line: 107, type: !25)
!332 = !DILocation(line: 0, scope: !326)
!333 = !DILocation(line: 109, column: 5, scope: !326, atomGroup: 2, atomRank: 1)
!334 = !DILocation(line: 126, column: 5, scope: !326, atomGroup: 14, atomRank: 1)
!335 = distinct !DISubprogram(name: "CpuLevel_ToSetting", scope: !51, file: !51, line: 130, type: !336, scopeLine: 130, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !338, keyInstructions: true)
!336 = !DISubroutineType(types: !337)
!337 = !{!25, !25}
!338 = !{!339, !340}
!339 = !DILocalVariable(name: "level", arg: 1, scope: !335, file: !51, line: 130, type: !25)
!340 = !DILocalVariable(name: "setting", scope: !335, file: !51, line: 131, type: !25)
!341 = !DILocation(line: 0, scope: !335)
!342 = !DILocation(line: 133, column: 5, scope: !335, atomGroup: 2, atomRank: 1)
!343 = !DILocation(line: 136, column: 9, scope: !344, atomGroup: 4, atomRank: 1)
!344 = distinct !DILexicalBlock(scope: !335, file: !51, line: 133, column: 20)
!345 = !DILocation(line: 142, column: 9, scope: !344, atomGroup: 8, atomRank: 1)
!346 = !DILocation(line: 145, column: 9, scope: !344, atomGroup: 10, atomRank: 1)
!347 = !DILocation(line: 148, column: 9, scope: !344, atomGroup: 12, atomRank: 1)
!348 = !DILocation(line: 151, column: 9, scope: !344, atomGroup: 14, atomRank: 1)
!349 = !DILocation(line: 153, column: 5, scope: !335, atomGroup: 16, atomRank: 1)
!350 = distinct !DISubprogram(name: "Demo_SetupBattle", scope: !51, file: !51, line: 166, type: !168, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !351, keyInstructions: true)
!351 = !{!352, !354, !355, !356, !357, !358, !359, !360, !364, !365, !366, !367}
!352 = !DILocalVariable(name: "chara", scope: !350, file: !51, line: 167, type: !353)
!353 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 64, elements: !75)
!354 = !DILocalVariable(name: "costume", scope: !350, file: !51, line: 168, type: !353)
!355 = !DILocalVariable(name: "bgm", scope: !350, file: !51, line: 169, type: !25)
!356 = !DILocalVariable(name: "stage", scope: !350, file: !51, line: 170, type: !25)
!357 = !DILocalVariable(name: "pick", scope: !350, file: !51, line: 171, type: !25)
!358 = !DILocalVariable(name: "i", scope: !350, file: !51, line: 172, type: !25)
!359 = !DILocalVariable(name: "size", scope: !350, file: !51, line: 173, type: !25)
!360 = !DILocalVariable(name: "__r2l1", scope: !361, file: !51, line: 215, type: !44)
!361 = distinct !DILexicalBlock(scope: !362, file: !51, line: 215, column: 10)
!362 = distinct !DILexicalBlock(scope: !363, file: !51, line: 214, column: 29)
!363 = distinct !DILexicalBlock(scope: !350, file: !51, line: 214, column: 5)
!364 = !DILocalVariable(name: "__r2l2", scope: !361, file: !51, line: 215, type: !25)
!365 = !DILocalVariable(name: "__r2l3", scope: !361, file: !51, line: 215, type: !25)
!366 = !DILocalVariable(name: "__r2l4", scope: !361, file: !51, line: 215, type: !25)
!367 = !DILocalVariable(name: "__r2l5", scope: !361, file: !51, line: 215, type: !25)
!368 = distinct !DIAssignID()
!369 = !DILocation(line: 0, scope: !350)
!370 = distinct !DIAssignID()
!371 = !DILocation(line: 167, column: 5, scope: !350)
!372 = !DILocation(line: 168, column: 5, scope: !350)
!373 = !DILocation(line: 175, column: 5, scope: !350)
!374 = !DILocation(line: 176, column: 5, scope: !350)
!375 = !DILocation(line: 177, column: 5, scope: !350)
!376 = !DILocation(line: 178, column: 16, scope: !377, atomGroup: 4, atomRank: 2)
!377 = distinct !DILexicalBlock(scope: !350, file: !51, line: 177, column: 8)
!378 = !DILocation(line: 179, column: 14, scope: !350)
!379 = !DILocation(line: 179, column: 25, scope: !350)
!380 = !DILocation(line: 179, column: 34, scope: !350, atomGroup: 5, atomRank: 1)
!381 = !DILocation(line: 179, column: 5, scope: !377, atomGroup: 6, atomRank: 1)
!382 = distinct !{!382, !375, !383}
!383 = !DILocation(line: 179, column: 41, scope: !350)
!384 = !DILocation(line: 180, column: 25, scope: !350, atomGroup: 7, atomRank: 1)
!385 = !DILocation(line: 181, column: 5, scope: !350, atomGroup: 8, atomRank: 1)
!386 = !DILocation(line: 0, scope: !387)
!387 = distinct !DILexicalBlock(scope: !350, file: !51, line: 181, column: 19)
!388 = distinct !DIAssignID()
!389 = distinct !DIAssignID()
!390 = distinct !DIAssignID()
!391 = distinct !DIAssignID()
!392 = !DILocation(line: 210, column: 5, scope: !350)
!393 = !DILocation(line: 211, column: 5, scope: !350)
!394 = !DILocation(line: 212, column: 5, scope: !350)
!395 = !DILocation(line: 213, column: 5, scope: !350)
!396 = !DILocation(line: 0, scope: !361)
!397 = !DILocation(line: 215, column: 120, scope: !361, atomGroup: 77, atomRank: 2)
!398 = !DILocation(line: 215, column: 155, scope: !361, atomGroup: 78, atomRank: 2)
!399 = !DILocation(line: 215, column: 192, scope: !361)
!400 = !DILocation(line: 215, column: 120, scope: !361)
!401 = !DILocation(line: 215, column: 120, scope: !361, atomGroup: 244, atomRank: 2)
!402 = !DILocation(line: 215, column: 155, scope: !361)
!403 = !DILocation(line: 215, column: 155, scope: !361, atomGroup: 245, atomRank: 2)
!404 = !DILocation(line: 217, column: 5, scope: !350)
!405 = !DILocation(line: 218, column: 1, scope: !350)
!406 = !DILocation(line: 218, column: 1, scope: !350, atomGroup: 82, atomRank: 1)
!407 = !DISubprogram(name: "Rand_Range", scope: !408, file: !408, line: 17, type: !409, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!408 = !DIFile(filename: "include/sys/rand.h", directory: "/src")
!409 = !DISubroutineType(types: !410)
!410 = !{!10, !10}
!411 = !DISubprogram(name: "Battle_ClearWork", scope: !412, file: !412, line: 171, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!412 = !DIFile(filename: "include/battle/battle_work.h", directory: "/src")
!413 = !DISubprogram(name: "BattleSetup_SetRule", scope: !414, file: !414, line: 133, type: !415, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!414 = !DIFile(filename: "include/battle/battle_setup.h", directory: "/src")
!415 = !DISubroutineType(types: !416)
!416 = !{null, !25, !25, !25, !25, !25, !25, !25}
!417 = !DISubprogram(name: "BattleSetup_SetSide", scope: !414, file: !414, line: 134, type: !418, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!418 = !DISubroutineType(types: !419)
!419 = !{null, !25, !25, !25, !25, !25, !25, !25, !420}
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !421, size: 64)
!421 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !422, line: 159, baseType: !423)
!422 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!423 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !422, line: 157, size: 512, elements: !424)
!424 = !{!425}
!425 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !423, file: !422, line: 158, baseType: !426, size: 512)
!426 = !DICompositeType(tag: DW_TAG_array_type, baseType: !427, size: 512, elements: !429)
!427 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !7, line: 20, baseType: !428)
!428 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!429 = !{!430}
!430 = !DISubrange(count: 8)
!431 = !DISubprogram(name: "BattleSetup_SetMember", scope: !414, file: !414, line: 138, type: !432, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!432 = !DISubroutineType(types: !433)
!433 = !{null, !25, !25, !25, !25, !25, !25, !43, !434}
!434 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !435, size: 64)
!435 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !422, line: 129, baseType: !436)
!436 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !422, line: 127, size: 128, elements: !437)
!437 = !{!438}
!438 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !436, file: !422, line: 128, baseType: !439, size: 128)
!439 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 128, elements: !429)
!440 = !DISubprogram(name: "BattleSetup_Finish", scope: !414, file: !414, line: 142, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!441 = distinct !DISubprogram(name: "MenuUtil_ClassifyId", scope: !51, file: !51, line: 221, type: !336, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !442, keyInstructions: true)
!442 = !{!443}
!443 = !DILocalVariable(name: "id", arg: 1, scope: !441, file: !51, line: 221, type: !25)
!444 = !DILocation(line: 0, scope: !441)
!445 = !DILocation(line: 222, column: 18, scope: !446)
!446 = distinct !DILexicalBlock(scope: !441, file: !51, line: 222, column: 9)
!447 = !DILocation(line: 222, column: 27, scope: !446, atomGroup: 1, atomRank: 2)
!448 = !DILocation(line: 222, column: 31, scope: !446, atomGroup: 1, atomRank: 1)
!449 = !DILocation(line: 225, column: 12, scope: !450, atomGroup: 4, atomRank: 2)
!450 = distinct !DILexicalBlock(scope: !441, file: !51, line: 225, column: 9)
!451 = !DILocation(line: 225, column: 21, scope: !450, atomGroup: 4, atomRank: 1)
!452 = !DILocation(line: 228, column: 12, scope: !453, atomGroup: 7, atomRank: 1)
!453 = distinct !DILexicalBlock(scope: !441, file: !51, line: 228, column: 9)
!454 = !DILocation(line: 232, column: 9, scope: !455, atomGroup: 10, atomRank: 1)
!455 = distinct !DILexicalBlock(scope: !456, file: !51, line: 231, column: 22)
!456 = distinct !DILexicalBlock(scope: !441, file: !51, line: 231, column: 9)
!457 = !DILocation(line: 235, column: 9, scope: !458, atomGroup: 12, atomRank: 1)
!458 = distinct !DILexicalBlock(scope: !459, file: !51, line: 234, column: 22)
!459 = distinct !DILexicalBlock(scope: !441, file: !51, line: 234, column: 9)
!460 = !DILocation(line: 237, column: 33, scope: !461)
!461 = distinct !DILexicalBlock(scope: !441, file: !51, line: 237, column: 9)
!462 = !DILocation(line: 237, column: 42, scope: !461, atomGroup: 14, atomRank: 2)
!463 = !DILocation(line: 237, column: 21, scope: !461, atomGroup: 14, atomRank: 1)
!464 = !DILocation(line: 238, column: 9, scope: !465, atomGroup: 15, atomRank: 1)
!465 = distinct !DILexicalBlock(scope: !461, file: !51, line: 237, column: 51)
!466 = !DILocation(line: 240, column: 15, scope: !441)
!467 = !DILocation(line: 240, column: 12, scope: !441, atomGroup: 16, atomRank: 2)
!468 = !DILocation(line: 240, column: 5, scope: !441, atomGroup: 16, atomRank: 1)
!469 = !DILocation(line: 241, column: 1, scope: !441, atomGroup: 17, atomRank: 1)
!470 = distinct !DISubprogram(name: "Text_FindBullet", scope: !51, file: !51, line: 245, type: !471, scopeLine: 245, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !474, keyInstructions: true)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !106, !25, !473}
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!474 = !{!475, !476, !477, !478}
!475 = !DILocalVariable(name: "text", arg: 1, scope: !470, file: !51, line: 245, type: !106)
!476 = !DILocalVariable(name: "line", arg: 2, scope: !470, file: !51, line: 245, type: !25)
!477 = !DILocalVariable(name: "out", arg: 3, scope: !470, file: !51, line: 245, type: !473)
!478 = !DILocalVariable(name: "p", scope: !470, file: !51, line: 246, type: !47)
!479 = !DILocation(line: 0, scope: !470)
!480 = !DILocation(line: 248, column: 14, scope: !481, atomGroup: 1, atomRank: 2)
!481 = distinct !DILexicalBlock(scope: !470, file: !51, line: 248, column: 9)
!482 = !DILocation(line: 248, column: 18, scope: !481, atomGroup: 1, atomRank: 1)
!483 = !DILocation(line: 251, column: 40, scope: !470)
!484 = !DILocation(line: 251, column: 38, scope: !470)
!485 = !DILocation(line: 251, column: 38, scope: !470, atomGroup: 5, atomRank: 3)
!486 = !DILocation(line: 251, column: 9, scope: !470, atomGroup: 5, atomRank: 2)
!487 = !DILocation(line: 252, column: 5, scope: !470)
!488 = !DILocation(line: 252, column: 12, scope: !470)
!489 = !DILocation(line: 252, column: 5, scope: !470, atomGroup: 7, atomRank: 1)
!490 = !DILocation(line: 256, column: 10, scope: !491, atomGroup: 10, atomRank: 2)
!491 = distinct !DILexicalBlock(scope: !470, file: !51, line: 252, column: 21)
!492 = distinct !{!492, !487, !493}
!493 = !DILocation(line: 257, column: 5, scope: !470)
!494 = !DILocation(line: 259, column: 14, scope: !495, atomGroup: 12, atomRank: 1)
!495 = distinct !DILexicalBlock(scope: !496, file: !51, line: 258, column: 23)
!496 = distinct !DILexicalBlock(scope: !470, file: !51, line: 258, column: 9)
!497 = !DILocation(line: 260, column: 5, scope: !495)
!498 = !DILocation(line: 261, column: 1, scope: !470, atomGroup: 13, atomRank: 1)
!499 = distinct !DISubprogram(name: "Text_PutNumber", scope: !51, file: !51, line: 264, type: !500, scopeLine: 264, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !503, keyInstructions: true)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !502, !10}
!502 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!503 = !{!504, !505, !506, !510, !514, !515}
!504 = !DILocalVariable(name: "dst", arg: 1, scope: !499, file: !51, line: 264, type: !502)
!505 = !DILocalVariable(name: "value", arg: 2, scope: !499, file: !51, line: 264, type: !10)
!506 = !DILocalVariable(name: "digit", scope: !499, file: !51, line: 265, type: !507)
!507 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 160, elements: !508)
!508 = !{!509}
!509 = !DISubrange(count: 10)
!510 = !DILocalVariable(name: "div", scope: !499, file: !51, line: 266, type: !511)
!511 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 160, elements: !512)
!512 = !{!513}
!513 = !DISubrange(count: 5)
!514 = !DILocalVariable(name: "i", scope: !499, file: !51, line: 267, type: !25)
!515 = !DILocalVariable(name: "p", scope: !499, file: !51, line: 268, type: !47)
!516 = distinct !DIAssignID()
!517 = !DILocation(line: 0, scope: !499)
!518 = distinct !DIAssignID()
!519 = distinct !DIAssignID()
!520 = distinct !DIAssignID()
!521 = !DILocation(line: 270, column: 13, scope: !522, atomGroup: 3, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !499, file: !51, line: 270, column: 9)
!523 = !DILocation(line: 270, column: 13, scope: !522, atomGroup: 3, atomRank: 1)
!524 = !DILocation(line: 271, column: 13, scope: !525, atomGroup: 4, atomRank: 2)
!525 = distinct !DILexicalBlock(scope: !522, file: !51, line: 270, column: 19)
!526 = !DILocation(line: 272, column: 19, scope: !527, atomGroup: 5, atomRank: 1)
!527 = distinct !DILexicalBlock(scope: !525, file: !51, line: 272, column: 13)
!528 = !DILocation(line: 276, column: 36, scope: !529)
!529 = distinct !DILexicalBlock(scope: !530, file: !51, line: 275, column: 33)
!530 = distinct !DILexicalBlock(scope: !525, file: !51, line: 275, column: 9)
!531 = !DILocation(line: 276, column: 18, scope: !529)
!532 = !DILocation(line: 276, column: 18, scope: !529, atomGroup: 10, atomRank: 2)
!533 = !DILocation(line: 276, column: 16, scope: !529, atomGroup: 10, atomRank: 1)
!534 = !DILocation(line: 277, column: 19, scope: !529, atomGroup: 11, atomRank: 2)
!535 = !DILocation(line: 278, column: 14, scope: !529, atomGroup: 12, atomRank: 2)
!536 = !DILocation(line: 276, column: 18, scope: !529, atomGroup: 251, atomRank: 2)
!537 = !DILocation(line: 276, column: 16, scope: !529, atomGroup: 251, atomRank: 1)
!538 = !DILocation(line: 277, column: 19, scope: !529, atomGroup: 252, atomRank: 2)
!539 = !DILocation(line: 278, column: 14, scope: !529, atomGroup: 253, atomRank: 2)
!540 = !DILocation(line: 276, column: 18, scope: !529, atomGroup: 257, atomRank: 2)
!541 = !DILocation(line: 276, column: 16, scope: !529, atomGroup: 257, atomRank: 1)
!542 = !DILocation(line: 277, column: 19, scope: !529, atomGroup: 258, atomRank: 2)
!543 = !DILocation(line: 278, column: 14, scope: !529, atomGroup: 259, atomRank: 2)
!544 = !DILocation(line: 276, column: 18, scope: !529, atomGroup: 263, atomRank: 2)
!545 = !DILocation(line: 276, column: 16, scope: !529, atomGroup: 263, atomRank: 1)
!546 = !DILocation(line: 277, column: 19, scope: !529, atomGroup: 264, atomRank: 2)
!547 = !DILocation(line: 278, column: 14, scope: !529, atomGroup: 265, atomRank: 2)
!548 = !DILocation(line: 276, column: 18, scope: !529, atomGroup: 269, atomRank: 2)
!549 = !DILocation(line: 276, column: 16, scope: !529, atomGroup: 269, atomRank: 1)
!550 = !DILocation(line: 281, column: 1, scope: !499, atomGroup: 15, atomRank: 1)
!551 = !DISubprogram(name: "Mem_ReadS32", scope: !552, file: !552, line: 11, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!552 = !DIFile(filename: "include/sys/mem_read.h", directory: "/src")
!553 = !DISubroutineType(types: !554)
!554 = !{!25, !555}
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !556, size: 64)
!556 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!557 = !DISubprogram(name: "Mem_ReadU16", scope: !552, file: !552, line: 14, type: !553, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = distinct !DISubprogram(name: "LipSync_Update", scope: !51, file: !51, line: 303, type: !168, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !559, keyInstructions: true)
!559 = !{!560, !561, !562}
!560 = !DILocalVariable(name: "lip", scope: !558, file: !51, line: 304, type: !110)
!561 = !DILocalVariable(name: "i", scope: !558, file: !51, line: 305, type: !29)
!562 = !DILocalVariable(name: "found", scope: !558, file: !51, line: 306, type: !25)
!563 = !DILocation(line: 308, column: 9, scope: !564)
!564 = distinct !DILexicalBlock(scope: !558, file: !51, line: 308, column: 9)
!565 = !DILocation(line: 308, column: 20, scope: !564)
!566 = !DILocation(line: 308, column: 26, scope: !564)
!567 = !DILocation(line: 308, column: 26, scope: !564, atomGroup: 1, atomRank: 2)
!568 = !DILocation(line: 308, column: 26, scope: !564, atomGroup: 1, atomRank: 1)
!569 = !DILocation(line: 311, column: 18, scope: !558, atomGroup: 3, atomRank: 1)
!570 = !DILocation(line: 312, column: 9, scope: !571)
!571 = distinct !DILexicalBlock(scope: !558, file: !51, line: 312, column: 9)
!572 = !DILocation(line: 312, column: 25, scope: !571, atomGroup: 4, atomRank: 2)
!573 = !DILocation(line: 312, column: 25, scope: !571, atomGroup: 4, atomRank: 1)
!574 = !DILocation(line: 313, column: 13, scope: !575)
!575 = distinct !DILexicalBlock(scope: !576, file: !51, line: 313, column: 13)
!576 = distinct !DILexicalBlock(scope: !571, file: !51, line: 312, column: 31)
!577 = !DILocation(line: 313, column: 30, scope: !575, atomGroup: 5, atomRank: 2)
!578 = !DILocation(line: 313, column: 30, scope: !575, atomGroup: 5, atomRank: 1)
!579 = !DILocation(line: 316, column: 25, scope: !576, atomGroup: 7, atomRank: 1)
!580 = !DILocation(line: 317, column: 5, scope: !576)
!581 = !DILocation(line: 318, column: 18, scope: !582)
!582 = distinct !DILexicalBlock(scope: !558, file: !51, line: 318, column: 9)
!583 = !DILocation(line: 318, column: 25, scope: !582, atomGroup: 8, atomRank: 2)
!584 = !DILocation(line: 318, column: 25, scope: !582, atomGroup: 8, atomRank: 1)
!585 = !DILocation(line: 0, scope: !558)
!586 = !DILocation(line: 322, column: 23, scope: !558, atomGroup: 11, atomRank: 2)
!587 = !DILocation(line: 322, column: 30, scope: !588)
!588 = distinct !DILexicalBlock(scope: !558, file: !51, line: 322, column: 5)
!589 = !DILocation(line: 322, column: 43, scope: !588)
!590 = !DILocation(line: 322, column: 34, scope: !588)
!591 = !DILocation(line: 322, column: 49, scope: !588)
!592 = !DILocation(line: 322, column: 32, scope: !588, atomGroup: 276, atomRank: 1)
!593 = !DILocation(line: 322, column: 5, scope: !558, atomGroup: 277, atomRank: 1)
!594 = !DILocation(line: 323, column: 39, scope: !595)
!595 = distinct !DILexicalBlock(scope: !596, file: !51, line: 323, column: 13)
!596 = distinct !DILexicalBlock(scope: !588, file: !51, line: 322, column: 59)
!597 = !DILocation(line: 323, column: 48, scope: !595)
!598 = !DILocation(line: 323, column: 44, scope: !595)
!599 = !DILocation(line: 323, column: 30, scope: !595)
!600 = !DILocation(line: 323, column: 18, scope: !595)
!601 = !DILocation(line: 323, column: 13, scope: !595)
!602 = !DILocation(line: 323, column: 65, scope: !595)
!603 = !DILocation(line: 323, column: 53, scope: !595, atomGroup: 14, atomRank: 2)
!604 = !DILocation(line: 323, column: 53, scope: !595, atomGroup: 14, atomRank: 1)
!605 = !DILocation(line: 324, column: 59, scope: !606)
!606 = distinct !DILexicalBlock(scope: !607, file: !51, line: 324, column: 17)
!607 = distinct !DILexicalBlock(scope: !595, file: !51, line: 323, column: 71)
!608 = !DILocation(line: 324, column: 64, scope: !606)
!609 = !DILocation(line: 324, column: 72, scope: !606)
!610 = !DILocation(line: 324, column: 50, scope: !606)
!611 = !DILocation(line: 324, column: 38, scope: !606)
!612 = !DILocation(line: 324, column: 33, scope: !606)
!613 = !DILocation(line: 324, column: 31, scope: !606, atomGroup: 15, atomRank: 2)
!614 = !DILocation(line: 324, column: 31, scope: !606, atomGroup: 15, atomRank: 1)
!615 = !DILocation(line: 322, column: 55, scope: !588, atomGroup: 19, atomRank: 2)
!616 = !DILocation(line: 322, column: 32, scope: !588, atomGroup: 12, atomRank: 1)
!617 = !DILocation(line: 322, column: 5, scope: !558, atomGroup: 13, atomRank: 1)
!618 = distinct !{!618, !619, !620}
!619 = !DILocation(line: 322, column: 5, scope: !558)
!620 = !DILocation(line: 330, column: 5, scope: !558)
!621 = !DILocation(line: 326, column: 32, scope: !622, atomGroup: 17, atomRank: 1)
!622 = distinct !DILexicalBlock(scope: !606, file: !51, line: 324, column: 78)
!623 = !DILocation(line: 332, column: 14, scope: !624)
!624 = distinct !DILexicalBlock(scope: !558, file: !51, line: 332, column: 9)
!625 = !DILocation(line: 332, column: 26, scope: !624)
!626 = !DILocation(line: 332, column: 19, scope: !624, atomGroup: 22, atomRank: 2)
!627 = !DILocation(line: 332, column: 33, scope: !624, atomGroup: 22, atomRank: 1)
!628 = !DILocation(line: 333, column: 9, scope: !629)
!629 = distinct !DILexicalBlock(scope: !624, file: !51, line: 332, column: 49)
!630 = !DILocation(line: 334, column: 9, scope: !629, atomGroup: 24, atomRank: 1)
!631 = !DILocation(line: 336, column: 26, scope: !632)
!632 = distinct !DILexicalBlock(scope: !558, file: !51, line: 336, column: 9)
!633 = !DILocation(line: 336, column: 31, scope: !632)
!634 = !DILocation(line: 336, column: 43, scope: !632)
!635 = !DILocation(line: 336, column: 21, scope: !632)
!636 = !DILocation(line: 336, column: 9, scope: !632)
!637 = !DILocation(line: 336, column: 48, scope: !632, atomGroup: 25, atomRank: 2)
!638 = !DILocation(line: 336, column: 48, scope: !632, atomGroup: 25, atomRank: 1)
!639 = !DILocation(line: 337, column: 22, scope: !640, atomGroup: 26, atomRank: 1)
!640 = distinct !DILexicalBlock(scope: !632, file: !51, line: 336, column: 54)
!641 = !DILocation(line: 338, column: 5, scope: !640)
!642 = !DILocation(line: 339, column: 15, scope: !558)
!643 = !DILocation(line: 339, column: 15, scope: !558, atomGroup: 27, atomRank: 2)
!644 = !DILocation(line: 339, column: 15, scope: !558, atomGroup: 27, atomRank: 1)
!645 = !DILocation(line: 340, column: 1, scope: !558)
!646 = !DILocation(line: 340, column: 1, scope: !558, atomGroup: 28, atomRank: 1)
!647 = !DISubprogram(name: "Voice_GetStat", scope: !142, file: !142, line: 89, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!648 = distinct !DISubprogram(name: "LipSync_IsOpen", scope: !51, file: !51, line: 343, type: !649, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!649 = !DISubroutineType(types: !650)
!650 = !{!25}
!651 = !DILocation(line: 344, column: 12, scope: !648, atomGroup: 1, atomRank: 2)
!652 = !DILocation(line: 344, column: 5, scope: !648, atomGroup: 1, atomRank: 1)
