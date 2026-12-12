; ModuleID = '/tmp/bulma-ref/src/menu/bulma_rules.c'
source_filename = "/tmp/bulma-ref/src/menu/bulma_rules.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@castTicks = internal unnamed_addr global i32 0, align 4, !dbg !0
@count = internal unnamed_addr global i32 0, align 4, !dbg !40
@initialized = internal unnamed_addr global i1 false, align 4, !dbg !79
@rules = internal unnamed_addr global i32 0, align 4, !dbg !36
@eligible = internal unnamed_addr global i32 0, align 4, !dbg !34
@castTarget = internal unnamed_addr global i32 -1, align 4, !dbg !57
@marked = internal unnamed_addr global i32 -1, align 4, !dbg !59
@guest = internal unnamed_addr global i32 -1, align 4, !dbg !61
@.str = private unnamed_addr constant [12 x i8] c"bulma_rules\00", align 1, !dbg !5
@.str.1 = private unnamed_addr constant [12 x i8] c"bulma_codes\00", align 1, !dbg !12
@team = internal global [16 x i32] zeroinitializer, align 16, !dbg !46
@judged = internal unnamed_addr global i1 false, align 4, !dbg !80
@castHit = internal unnamed_addr global i1 false, align 4, !dbg !81
@.str.2 = private unnamed_addr constant [46 x i8] c"Bills confirmed hit: target/before/after/tick\00", align 1, !dbg !14
@stamp = internal unnamed_addr global i32 0, align 4, !dbg !55
@names = internal global [16 x i32] zeroinitializer, align 16, !dbg !51
@billTime = internal unnamed_addr global i32 0, align 4, !dbg !42
@swapTime = internal unnamed_addr global i32 0, align 4, !dbg !44
@health = internal global [16 x i32] zeroinitializer, align 16, !dbg !53
@.str.3 = private unnamed_addr constant [37 x i8] c"Bills draw: actor/clock/stamp/object\00", align 1, !dbg !19
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4
@.str.4 = private unnamed_addr constant [42 x i8] c"Bills judgement: target/before/after/base\00", align 1, !dbg !24
@.str.5 = private unnamed_addr constant [39 x i8] c"Bills transfer: from/to/remaining/tick\00", align 1, !dbg !63
@cameraOwned = internal unnamed_addr global i1 false, align 4, !dbg !82
@__const.placeGuest.rot = private unnamed_addr constant %struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 0.000000e+00, float 1.000000e+00 }, align 4
@.str.6 = private unnamed_addr constant [41 x i8] c"Bills ultimate: actor/target/slot/action\00", align 1, !dbg !70
@.str.7 = private unnamed_addr constant [37 x i8] c"Switcharoo focus: actor/old/new/team\00", align 1, !dbg !75
@.str.8 = private unnamed_addr constant [39 x i8] c"Switcharoo exchange: actor/HP/actor/HP\00", align 1, !dbg !77

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_ExtraSetup(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !91 {
    #dbg_value(i32 %0, !95, !DIExpression(), !102)
    #dbg_value(i32 %1, !96, !DIExpression(), !102)
    #dbg_value(i32 %2, !97, !DIExpression(), !102)
    #dbg_value(i32 %3, !98, !DIExpression(), !102)
    #dbg_value(i32 %4, !99, !DIExpression(), !102)
    #dbg_value(i32 %5, !100, !DIExpression(), !102)
  store i32 0, ptr @castTicks, align 4, !dbg !103
  store i32 0, ptr @count, align 4, !dbg !104
  store i1 false, ptr @initialized, align 4, !dbg !105
  store i32 0, ptr @rules, align 4, !dbg !106
  store i32 0, ptr @eligible, align 4, !dbg !107
  store i32 -1, ptr @castTarget, align 4, !dbg !108
  store i32 -1, ptr @marked, align 4, !dbg !109
  store i32 -1, ptr @guest, align 4, !dbg !110
  %7 = load i32, ptr @billTime, align 4, !dbg !111
  %8 = load i32, ptr @swapTime, align 4, !dbg !116
  tail call void @Port_RulesView(i32 noundef 0, i32 noundef -1, i32 noundef %7, i32 noundef %8, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef 0) #6, !dbg !117
  %9 = tail call i32 @__real_Port_ExtraSetup(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) #6, !dbg !118
    #dbg_value(i32 %9, !101, !DIExpression(), !102)
  %10 = or i32 %4, %0, !dbg !119
  %11 = or i32 %10, %5, !dbg !119
  %12 = icmp eq i32 %11, 0, !dbg !119
  br i1 %12, label %13, label %35, !dbg !119

13:                                               ; preds = %6
  %14 = tail call i32 @Port_NetActive() #6, !dbg !120
  %15 = icmp eq i32 %14, 0, !dbg !121
  br i1 %15, label %16, label %35, !dbg !122

16:                                               ; preds = %13
  %17 = tail call i32 @Port_StoryActive() #6, !dbg !123
  %18 = icmp eq i32 %17, 0, !dbg !124
  br i1 %18, label %19, label %35, !dbg !125

19:                                               ; preds = %16
  %20 = tail call i32 @Port_ScenarioActive() #6, !dbg !126
  %21 = icmp eq i32 %20, 0, !dbg !127
  br i1 %21, label %22, label %35, !dbg !128

22:                                               ; preds = %19
  %23 = tail call i32 @Port_TagTourActive() #6, !dbg !129
  %24 = icmp eq i32 %23, 0, !dbg !130
  br i1 %24, label %25, label %35, !dbg !131

25:                                               ; preds = %22
  %26 = tail call i32 @Grand_Count() #6, !dbg !132
  %27 = icmp eq i32 %26, 0, !dbg !133
  %28 = zext i1 %27 to i32, !dbg !134
  store i32 %28, ptr @eligible, align 4, !dbg !135
  br i1 %27, label %29, label %36, !dbg !136

29:                                               ; preds = %25
  %30 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 0) #6, !dbg !138
  %31 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #6, !dbg !139
  %32 = lshr i32 %31, 2, !dbg !140
  %33 = and i32 %30, 3, !dbg !141
  %34 = and i32 %33, %32, !dbg !142
  store i32 %34, ptr @rules, align 4, !dbg !143
  br label %36, !dbg !144

35:                                               ; preds = %6, %13, %16, %19, %22
  store i32 0, ptr @eligible, align 4, !dbg !145
  br label %36, !dbg !136

36:                                               ; preds = %35, %29, %25
  ret i32 %9, !dbg !146
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !147 dso_local i32 @__real_Port_ExtraSetup(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !148 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !151 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !152 dso_local i32 @Port_ScenarioActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !153 dso_local i32 @Port_TagTourActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !154 dso_local i32 @Grand_Count() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !155 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_FightExtras() local_unnamed_addr #0 !dbg !160 {
  %1 = tail call i32 @__real_Port_FightExtras() #6, !dbg !166
    #dbg_value(i32 %1, !162, !DIExpression(), !167)
  %2 = load i32, ptr @rules, align 4, !dbg !168
  %3 = and i32 %2, 1, !dbg !169
  %4 = icmp ne i32 %3, 0, !dbg !170
  %5 = icmp ult i32 %1, 13, !dbg !171
  %6 = select i1 %4, i1 %5, i1 false, !dbg !171
  br i1 %6, label %7, label %19, !dbg !171

7:                                                ; preds = %0
    #dbg_value(i32 0, !163, !DIExpression(), !172)
  %8 = icmp eq i32 %1, 0, !dbg !173
  br i1 %8, label %16, label %12, !dbg !175

9:                                                ; preds = %12
  %10 = add nuw nsw i32 %13, 1, !dbg !176
    #dbg_value(i32 %10, !163, !DIExpression(), !172)
  %11 = icmp eq i32 %10, %1, !dbg !177
  br i1 %11, label %16, label %12, !dbg !178, !llvm.loop !179

12:                                               ; preds = %7, %9
  %13 = phi i32 [ %10, %9 ], [ 0, %7 ]
    #dbg_value(i32 %13, !163, !DIExpression(), !172)
  %14 = tail call i32 @__real_Port_FightTeam(i32 noundef %13) #6, !dbg !182
  %15 = icmp sgt i32 %14, 1, !dbg !184
    #dbg_value(i32 %13, !163, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !172)
  br i1 %15, label %19, label %9, !dbg !185

16:                                               ; preds = %9, %7
  %17 = add nuw nsw i32 %1, 2, !dbg !186
  store i32 %17, ptr @guest, align 4, !dbg !187
  %18 = add nuw nsw i32 %1, 1, !dbg !188
  br label %19, !dbg !189

19:                                               ; preds = %12, %0, %16
  %20 = phi i32 [ %1, %0 ], [ %18, %16 ], [ %1, %12 ], !dbg !167
  ret i32 %20, !dbg !190
}

; Function Attrs: noimplicitfloat
declare !dbg !191 dso_local i32 @__real_Port_FightExtras() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !192 dso_local i32 @__real_Port_FightTeam(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_FightTeam(i32 noundef %0) local_unnamed_addr #0 !dbg !195 {
    #dbg_value(i32 %0, !197, !DIExpression(), !198)
  %2 = load i32, ptr @guest, align 4, !dbg !199
  %3 = icmp sgt i32 %2, 1, !dbg !200
  %4 = add nsw i32 %2, -2
  %5 = icmp eq i32 %0, %4
  %6 = select i1 %3, i1 %5, i1 false, !dbg !201
  br i1 %6, label %9, label %7, !dbg !201

7:                                                ; preds = %1
  %8 = tail call i32 @__real_Port_FightTeam(i32 noundef %0) #6, !dbg !202
  br label %9, !dbg !199

9:                                                ; preds = %1, %7
  %10 = phi i32 [ %8, %7 ], [ 0, %1 ], !dbg !203
  ret i32 %10, !dbg !204
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_FightChara(i32 noundef %0) local_unnamed_addr #0 !dbg !205 {
    #dbg_value(i32 %0, !207, !DIExpression(), !208)
  %2 = load i32, ptr @guest, align 4, !dbg !209
  %3 = icmp sgt i32 %2, 1, !dbg !210
  %4 = add nsw i32 %2, -2
  %5 = icmp eq i32 %0, %4
  %6 = select i1 %3, i1 %5, i1 false, !dbg !211
  br i1 %6, label %9, label %7, !dbg !211

7:                                                ; preds = %1
  %8 = tail call i32 @__real_Port_FightChara(i32 noundef %0) #6, !dbg !212
  br label %9, !dbg !209

9:                                                ; preds = %1, %7
  %10 = phi i32 [ %8, %7 ], [ 60, %1 ], !dbg !213
  ret i32 %10, !dbg !214
}

; Function Attrs: noimplicitfloat
declare !dbg !215 dso_local i32 @__real_Port_FightChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_FightCostume(i32 noundef %0) local_unnamed_addr #0 !dbg !216 {
    #dbg_value(i32 %0, !218, !DIExpression(), !219)
  %2 = load i32, ptr @guest, align 4, !dbg !220
  %3 = icmp sgt i32 %2, 1, !dbg !221
  %4 = add nsw i32 %2, -2
  %5 = icmp eq i32 %0, %4
  %6 = select i1 %3, i1 %5, i1 false, !dbg !222
  br i1 %6, label %9, label %7, !dbg !222

7:                                                ; preds = %1
  %8 = tail call i32 @__real_Port_FightCostume(i32 noundef %0) #6, !dbg !223
  br label %9, !dbg !220

9:                                                ; preds = %1, %7
  %10 = phi i32 [ %8, %7 ], [ 0, %1 ], !dbg !224
  ret i32 %10, !dbg !225
}

; Function Attrs: noimplicitfloat
declare !dbg !226 dso_local i32 @__real_Port_FightCostume(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_FightLevel(i32 noundef %0) local_unnamed_addr #0 !dbg !227 {
    #dbg_value(i32 %0, !229, !DIExpression(), !230)
  %2 = load i32, ptr @guest, align 4, !dbg !231
  %3 = icmp sgt i32 %2, 1, !dbg !232
  %4 = add nsw i32 %2, -2
  %5 = icmp eq i32 %0, %4
  %6 = select i1 %3, i1 %5, i1 false, !dbg !233
  br i1 %6, label %9, label %7, !dbg !233

7:                                                ; preds = %1
  %8 = tail call i32 @__real_Port_FightLevel(i32 noundef %0) #6, !dbg !234
  br label %9, !dbg !231

9:                                                ; preds = %1, %7
  %10 = phi i32 [ %8, %7 ], [ 0, %1 ], !dbg !235
  ret i32 %10, !dbg !236
}

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local i32 @__real_Port_FightLevel(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_FightMember(i32 noundef %0) local_unnamed_addr #0 !dbg !238 {
    #dbg_value(i32 %0, !240, !DIExpression(), !241)
  %2 = load i32, ptr @guest, align 4, !dbg !242
  %3 = icmp sgt i32 %2, 1, !dbg !243
  %4 = add nsw i32 %2, -2
  %5 = icmp eq i32 %0, %4
  %6 = select i1 %3, i1 %5, i1 false, !dbg !244
  br i1 %6, label %9, label %7, !dbg !244

7:                                                ; preds = %1
  %8 = tail call i32 @__real_Port_FightMember(i32 noundef %0) #6, !dbg !245
  br label %9, !dbg !242

9:                                                ; preds = %1, %7
  %10 = phi i32 [ %8, %7 ], [ -1, %1 ], !dbg !246
  ret i32 %10, !dbg !247
}

; Function Attrs: noimplicitfloat
declare !dbg !248 dso_local i32 @__real_Port_FightMember(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BulmaGuest(i32 noundef %0) local_unnamed_addr #3 !dbg !249 {
    #dbg_value(i32 %0, !251, !DIExpression(), !252)
  %2 = load i32, ptr @guest, align 4, !dbg !253
  %3 = icmp sgt i32 %2, 1, !dbg !254
  %4 = icmp eq i32 %0, %2, !dbg !255
  %5 = and i1 %3, %4, !dbg !255
  %6 = zext i1 %5 to i32, !dbg !256
  ret i32 %6, !dbg !257
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_StoryTeam(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !258 {
    #dbg_value(i32 %0, !262, !DIExpression(), !264)
    #dbg_value(i32 %1, !263, !DIExpression(), !264)
    #dbg_value(i32 %0, !251, !DIExpression(), !265)
  %3 = load i32, ptr @guest, align 4, !dbg !268
  %4 = icmp slt i32 %3, 2, !dbg !269
  %5 = icmp ne i32 %0, %3, !dbg !270
  %6 = or i1 %4, %5, !dbg !271
  br i1 %6, label %7, label %24, !dbg !272

7:                                                ; preds = %2
  %8 = load i1, ptr @initialized, align 4, !dbg !273
  %9 = icmp sgt i32 %0, -1
  %10 = and i1 %9, %8, !dbg !275
  %11 = load i32, ptr @count, align 4
  %12 = icmp slt i32 %0, %11
  %13 = select i1 %10, i1 %12, i1 false, !dbg !275
  br i1 %13, label %14, label %22, !dbg !275

14:                                               ; preds = %7
  %15 = load i32, ptr @rules, align 4, !dbg !276
  %16 = and i32 %15, 2, !dbg !277
  %17 = icmp eq i32 %16, 0, !dbg !278
  br i1 %17, label %22, label %18, !dbg !279

18:                                               ; preds = %14
  %19 = zext nneg i32 %0 to i64, !dbg !280
  %20 = getelementptr inbounds nuw i32, ptr @team, i64 %19, !dbg !280
  %21 = load i32, ptr %20, align 4, !dbg !281
  br label %24, !dbg !282

22:                                               ; preds = %14, %7
  %23 = tail call i32 @__real_Port_StoryTeam(i32 noundef %0, i32 noundef %1) #6, !dbg !283
  br label %24, !dbg !284

24:                                               ; preds = %2, %22, %18
  %25 = phi i32 [ %23, %22 ], [ %21, %18 ], [ 15, %2 ], !dbg !264
  ret i32 %25, !dbg !285
}

; Function Attrs: noimplicitfloat
declare !dbg !286 dso_local i32 @__real_Port_StoryTeam(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BulmaGuestOpponent(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !287 {
    #dbg_value(i32 %0, !289, !DIExpression(), !291)
    #dbg_value(i32 %1, !290, !DIExpression(), !291)
  %3 = load i32, ptr @guest, align 4, !dbg !292
  %4 = icmp eq i32 %0, %3, !dbg !293
  %5 = load i32, ptr @castTicks, align 4
  %6 = icmp ne i32 %5, 0
  %7 = select i1 %4, i1 %6, i1 false, !dbg !294
  %8 = load i32, ptr @castTarget, align 4, !dbg !294
  %9 = icmp eq i32 %1, %8, !dbg !294
  %10 = select i1 %7, i1 %9, i1 false, !dbg !294
  %11 = zext i1 %10 to i32, !dbg !294
  ret i32 %11, !dbg !295
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BulmaTechniqueDamage(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !296 {
    #dbg_value(ptr %0, !301, !DIExpression(), !427)
    #dbg_value(i32 %1, !302, !DIExpression(), !427)
    #dbg_value(i32 %2, !303, !DIExpression(), !427)
    #dbg_value(i32 %3, !304, !DIExpression(), !427)
  %5 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !428
    #dbg_value(ptr addrspace(271) %5, !305, !DIExpression(), !427)
    #dbg_value(i32 %3, !251, !DIExpression(), !429)
  %6 = load i32, ptr @guest, align 4, !dbg !432
  %7 = icmp slt i32 %6, 2, !dbg !433
  %8 = icmp ne i32 %3, %6, !dbg !434
  %9 = or i1 %7, %8, !dbg !435
  br i1 %9, label %10, label %12, !dbg !436

10:                                               ; preds = %4
  %11 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef %1, i32 noundef %2) #6, !dbg !437
  br label %32, !dbg !438

12:                                               ; preds = %4
  %13 = load i32, ptr @castTicks, align 4, !dbg !439
  %14 = icmp eq i32 %13, 0, !dbg !441
  %15 = load i1, ptr @judged, align 4
  %16 = select i1 %14, i1 true, i1 %15, !dbg !442
  br i1 %16, label %32, label %17, !dbg !442

17:                                               ; preds = %12
  %18 = load i32, ptr addrspace(271) %5, align 4, !dbg !443
  %19 = load i32, ptr @castTarget, align 4, !dbg !444
  %20 = icmp eq i32 %18, %19, !dbg !445
  br i1 %20, label %21, label %32, !dbg !446

21:                                               ; preds = %17
  %22 = tail call i32 @Port_FighterObjId(i32 noundef %18) #6, !dbg !447
  %23 = tail call i32 @BtlCharApi_GetHp(i32 noundef %22) #6, !dbg !448
    #dbg_value(i32 %23, !424, !DIExpression(), !427)
  %24 = tail call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef %1, i32 noundef %2) #6, !dbg !449
    #dbg_value(i32 %24, !425, !DIExpression(), !427)
  %25 = load i32, ptr @castTarget, align 4, !dbg !450
  %26 = tail call i32 @Port_FighterObjId(i32 noundef %25) #6, !dbg !451
  %27 = tail call i32 @BtlCharApi_GetHp(i32 noundef %26) #6, !dbg !452
    #dbg_value(i32 %27, !426, !DIExpression(), !427)
  %28 = icmp slt i32 %27, %23, !dbg !453
  br i1 %28, label %29, label %32, !dbg !455

29:                                               ; preds = %21
  store i1 true, ptr @castHit, align 4, !dbg !456
  %30 = load i32, ptr @castTarget, align 4, !dbg !458
  %31 = load i32, ptr @stamp, align 4, !dbg !459
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.2, i32 noundef %30, i32 noundef %23, i32 noundef %27, i32 noundef %31) #6, !dbg !460
  br label %32, !dbg !461

32:                                               ; preds = %21, %29, %12, %17, %10
  %33 = phi i32 [ %11, %10 ], [ 0, %12 ], [ 0, %17 ], [ %24, %29 ], [ %24, %21 ], !dbg !427
  ret i32 %33, !dbg !462
}

; Function Attrs: noimplicitfloat
declare !dbg !463 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !467 dso_local i32 @BtlCharApi_GetHp(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !468 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !469 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_Port_IsEnemy(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !472 {
    #dbg_value(i32 %0, !474, !DIExpression(), !476)
    #dbg_value(i32 %1, !475, !DIExpression(), !476)
    #dbg_value(i32 %0, !251, !DIExpression(), !477)
  %3 = load i32, ptr @guest, align 4, !dbg !480
  %4 = icmp sgt i32 %3, 1, !dbg !481
  %5 = icmp eq i32 %0, %3, !dbg !482
    #dbg_value(i32 %1, !251, !DIExpression(), !483)
  %6 = icmp eq i32 %1, %3
  %7 = or i1 %5, %6, !dbg !485
  %8 = and i1 %4, %7, !dbg !485
  br i1 %8, label %9, label %17, !dbg !485

9:                                                ; preds = %2
    #dbg_value(i32 %0, !289, !DIExpression(), !486)
    #dbg_value(i32 %1, !290, !DIExpression(), !486)
  %10 = load i32, ptr @castTicks, align 4
  %11 = icmp ne i32 %10, 0
  %12 = select i1 %5, i1 %11, i1 false, !dbg !488
  %13 = load i32, ptr @castTarget, align 4, !dbg !488
  %14 = icmp eq i32 %1, %13, !dbg !488
  %15 = select i1 %12, i1 %14, i1 false, !dbg !488
  %16 = zext i1 %15 to i32, !dbg !488
  br label %19, !dbg !489

17:                                               ; preds = %2
  %18 = tail call i32 @__real_Port_IsEnemy(i32 noundef %0, i32 noundef %1) #6, !dbg !490
  br label %19, !dbg !491

19:                                               ; preds = %17, %9
  %20 = phi i32 [ %16, %9 ], [ %18, %17 ], !dbg !476
  ret i32 %20, !dbg !492
}

; Function Attrs: noimplicitfloat
declare !dbg !493 dso_local i32 @__real_Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @__wrap_Port_StoryAttackContact(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !494 {
    #dbg_value(i32 %0, !498, !DIExpression(), !501)
    #dbg_value(i32 %1, !499, !DIExpression(), !501)
    #dbg_value(i32 %2, !500, !DIExpression(), !501)
  tail call fastcc void @transfer(i32 noundef %0, i32 noundef %1) #7, !dbg !502
  tail call void @__real_Port_StoryAttackContact(i32 noundef %0, i32 noundef %1, i32 noundef %2) #6, !dbg !503
  ret void, !dbg !504
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @transfer(i32 noundef %0, i32 noundef %1) unnamed_addr #0 !dbg !505 {
    #dbg_value(i32 %0, !509, !DIExpression(), !511)
    #dbg_value(i32 %1, !510, !DIExpression(), !511)
  %3 = load i32, ptr @rules, align 4, !dbg !512
  %4 = and i32 %3, 1, !dbg !514
  %5 = icmp ne i32 %4, 0, !dbg !515
  %6 = load i1, ptr @initialized, align 4
  %7 = select i1 %5, i1 %6, i1 false, !dbg !516
  %8 = load i32, ptr @castTicks, align 4
  %9 = icmp eq i32 %8, 0
  %10 = select i1 %7, i1 %9, i1 false, !dbg !516
  %11 = icmp sgt i32 %0, -1
  %12 = and i1 %11, %10, !dbg !516
  br i1 %12, label %13, label %41, !dbg !516

13:                                               ; preds = %2
  %14 = load i32, ptr @count, align 4, !dbg !517
  %15 = icmp slt i32 %0, %14, !dbg !518
  br i1 %15, label %16, label %41, !dbg !519

16:                                               ; preds = %13
  %17 = load i32, ptr @marked, align 4, !dbg !520
  %18 = icmp ne i32 %17, %0, !dbg !521
  %19 = icmp slt i32 %1, 0
  %20 = or i1 %19, %18
  %21 = icmp sge i32 %1, %14
  %22 = or i1 %21, %20, !dbg !522
  %23 = icmp eq i32 %1, %0
  %24 = or i1 %23, %22, !dbg !522
  br i1 %24, label %41, label %25, !dbg !522

25:                                               ; preds = %16
  %26 = zext nneg i32 %1 to i64, !dbg !523
  %27 = getelementptr inbounds nuw i32, ptr @team, i64 %26, !dbg !523
  %28 = load i32, ptr %27, align 4, !dbg !523
  %29 = zext nneg i32 %0 to i64, !dbg !524
  %30 = getelementptr inbounds nuw i32, ptr @team, i64 %29, !dbg !524
  %31 = load i32, ptr %30, align 4, !dbg !524
  %32 = icmp eq i32 %28, %31, !dbg !525
  br i1 %32, label %41, label %33, !dbg !526

33:                                               ; preds = %25
  store i32 %1, ptr @marked, align 4, !dbg !527
  %34 = load i32, ptr @billTime, align 4, !dbg !529
  %35 = load i32, ptr @stamp, align 4, !dbg !530
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.5, i32 noundef %0, i32 noundef %1, i32 noundef %34, i32 noundef %35) #6, !dbg !531
  %36 = load i32, ptr @rules, align 4, !dbg !532
  %37 = load i32, ptr @marked, align 4, !dbg !534
  %38 = load i32, ptr @billTime, align 4, !dbg !535
  %39 = load i32, ptr @swapTime, align 4, !dbg !536
  %40 = load i32, ptr @count, align 4, !dbg !537
  tail call void @Port_RulesView(i32 noundef %36, i32 noundef %37, i32 noundef %38, i32 noundef %39, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef %40) #6, !dbg !538
  br label %41, !dbg !539

41:                                               ; preds = %33, %25, %16, %13, %2
  ret void, !dbg !540
}

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local void @__real_Port_StoryAttackContact(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @__wrap_Port_BeamLog(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !542 {
    #dbg_value(i32 %0, !544, !DIExpression(), !547)
    #dbg_value(i32 %1, !545, !DIExpression(), !547)
    #dbg_value(i32 %2, !546, !DIExpression(), !547)
  tail call void @__real_Port_BeamLog(i32 noundef %0, i32 noundef %1, i32 noundef %2) #6, !dbg !548
  ret void, !dbg !549
}

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local void @__real_Port_BeamLog(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BulmaCombatContact(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !551 {
    #dbg_value(i32 %0, !553, !DIExpression(), !555)
    #dbg_value(i32 %1, !554, !DIExpression(), !555)
  tail call fastcc void @transfer(i32 noundef %0, i32 noundef %1) #7, !dbg !556
  ret void, !dbg !557
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @__wrap_Port_ReviveCpuHold(i32 noundef %0) local_unnamed_addr #0 !dbg !558 {
    #dbg_value(i32 %0, !560, !DIExpression(), !561)
    #dbg_value(i32 %0, !251, !DIExpression(), !562)
  %2 = load i32, ptr @guest, align 4, !dbg !564
  %3 = icmp slt i32 %2, 2, !dbg !565
  %4 = icmp ne i32 %0, %2, !dbg !566
  %5 = or i1 %3, %4, !dbg !567
  br i1 %5, label %6, label %10, !dbg !568

6:                                                ; preds = %1
  %7 = tail call i32 @__real_Port_ReviveCpuHold(i32 noundef %0) #6, !dbg !569
  %8 = icmp ne i32 %7, 0, !dbg !570
  %9 = zext i1 %8 to i32, !dbg !571
  br label %10, !dbg !570

10:                                               ; preds = %6, %1
  %11 = phi i32 [ 1, %1 ], [ %9, %6 ]
  ret i32 %11, !dbg !572
}

; Function Attrs: noimplicitfloat
declare !dbg !573 dso_local i32 @__real_Port_ReviveCpuHold(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !574 {
    #dbg_value(i32 %0, !576, !DIExpression(), !578)
    #dbg_value(i32 %1, !577, !DIExpression(), !578)
    #dbg_value(i32 %0, !251, !DIExpression(), !579)
  %3 = load i32, ptr @guest, align 4, !dbg !582
  %4 = icmp slt i32 %3, 2, !dbg !583
  %5 = icmp ne i32 %0, %3, !dbg !584
  %6 = or i1 %4, %5, !dbg !585
  br i1 %6, label %12, label %7, !dbg !586

7:                                                ; preds = %2
  %8 = load i32, ptr @castTicks, align 4, !dbg !587
  %9 = icmp eq i32 %8, 120, !dbg !588
  %10 = icmp eq i32 %1, 4
  %11 = and i1 %10, %9, !dbg !589
  br i1 %11, label %12, label %14, !dbg !589

12:                                               ; preds = %7, %2
  %13 = tail call i32 @__real_BtlCtrl_UseTechnique(i32 noundef %0, i32 noundef %1) #6, !dbg !590
  br label %14, !dbg !591

14:                                               ; preds = %7, %12
  %15 = phi i32 [ %13, %12 ], [ 0, %7 ], !dbg !578
  ret i32 %15, !dbg !592
}

; Function Attrs: noimplicitfloat
declare !dbg !593 dso_local i32 @__real_BtlCtrl_UseTechnique(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BulmaTick() local_unnamed_addr #0 !dbg !594 {
  %1 = alloca [16 x i32], align 16, !DIAssignID !633
    #dbg_assign(i1 poison, !634, !DIExpression(), !633, ptr %1, !DIExpression(), !675)
  %2 = alloca [16 x i32], align 16, !DIAssignID !679
    #dbg_assign(i1 poison, !637, !DIExpression(), !679, ptr %2, !DIExpression(), !675)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !680
    #dbg_assign(i1 poison, !650, !DIExpression(), !680, ptr %3, !DIExpression(), !681)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !682
  %5 = alloca [16 x i32], align 16, !DIAssignID !683
  %6 = load i32, ptr @rules, align 4, !dbg !684
  %7 = icmp ne i32 %6, 0, !dbg !686
  %8 = load i32, ptr @eligible, align 4
  %9 = icmp ne i32 %8, 0
  %10 = select i1 %7, i1 %9, i1 false, !dbg !687
  br i1 %10, label %11, label %420, !dbg !687

11:                                               ; preds = %0
  %12 = load i1, ptr @initialized, align 4, !dbg !688
  br i1 %12, label %13, label %15, !dbg !689

13:                                               ; preds = %11
  %14 = load i32, ptr @count, align 4, !dbg !690
  br label %71, !dbg !689

15:                                               ; preds = %11
  %16 = tail call i32 @BtlChar_GetCount() #6, !dbg !692
  %17 = load i32, ptr @guest, align 4, !dbg !693
  %18 = icmp sgt i32 %17, 1, !dbg !694
  %19 = sext i1 %18 to i32, !dbg !694
  %20 = add i32 %16, %19, !dbg !695
  store i32 %20, ptr @count, align 4, !dbg !696
  %21 = add i32 %20, -15, !dbg !697
  %22 = icmp ult i32 %21, -13, !dbg !697
  br i1 %22, label %33, label %23, !dbg !697

23:                                               ; preds = %15
    #dbg_value(i64 0, !596, !DIExpression(), !699)
  store i32 0, ptr @team, align 16, !dbg !700
  %24 = tail call i32 @Port_FighterObjId(i32 noundef 0) #6, !dbg !703
  %25 = tail call i32 @BtlCharApi_GetChara(i32 noundef %24) #6, !dbg !704
  store i32 %25, ptr @names, align 16, !dbg !705
    #dbg_value(i64 1, !596, !DIExpression(), !699)
  %26 = load i32, ptr @count, align 4, !dbg !706
  %27 = icmp sgt i32 %26, 1, !dbg !707
  br i1 %27, label %28, label %55, !dbg !708

28:                                               ; preds = %23
    #dbg_value(i64 1, !596, !DIExpression(), !699)
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @team, i64 4), align 4, !dbg !700
  %29 = tail call i32 @Port_FighterObjId(i32 noundef 1) #6, !dbg !703
  %30 = tail call i32 @BtlCharApi_GetChara(i32 noundef %29) #6, !dbg !704
  store i32 %30, ptr getelementptr inbounds nuw (i8, ptr @names, i64 4), align 4, !dbg !705
    #dbg_value(i64 2, !596, !DIExpression(), !699)
  %31 = load i32, ptr @count, align 4, !dbg !706
  %32 = icmp sgt i32 %31, 2, !dbg !707
  br i1 %32, label %37, label %55, !dbg !708

33:                                               ; preds = %15
  store i32 0, ptr @rules, align 4, !dbg !709
  store i32 0, ptr @count, align 4, !dbg !711
  %34 = load i32, ptr @marked, align 4, !dbg !712
  %35 = load i32, ptr @billTime, align 4, !dbg !714
  %36 = load i32, ptr @swapTime, align 4, !dbg !715
  tail call void @Port_RulesView(i32 noundef 0, i32 noundef %34, i32 noundef %35, i32 noundef %36, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef 0) #6, !dbg !716
  br label %420, !dbg !717

37:                                               ; preds = %28, %44
  %38 = phi i64 [ %49, %44 ], [ 2, %28 ]
    #dbg_value(i64 %38, !596, !DIExpression(), !699)
  %39 = trunc i64 %38 to i32, !dbg !718
  %40 = add i32 %39, -2, !dbg !718
  %41 = tail call i32 @__real_Port_FightTeam(i32 noundef %40) #6, !dbg !718
  %42 = getelementptr inbounds nuw i32, ptr @team, i64 %38, !dbg !719
  store i32 %41, ptr %42, align 4, !dbg !720
  %43 = icmp ugt i32 %41, 1, !dbg !721
  br i1 %43, label %67, label %44, !dbg !721

44:                                               ; preds = %37
  %45 = trunc nuw nsw i64 %38 to i32, !dbg !723
  %46 = tail call i32 @Port_FighterObjId(i32 noundef %45) #6, !dbg !703
  %47 = tail call i32 @BtlCharApi_GetChara(i32 noundef %46) #6, !dbg !724
  %48 = getelementptr inbounds nuw i32, ptr @names, i64 %38, !dbg !725
  store i32 %47, ptr %48, align 4, !dbg !726
  %49 = add nuw nsw i64 %38, 1, !dbg !727
    #dbg_value(i64 %49, !596, !DIExpression(), !699)
  %50 = load i32, ptr @count, align 4, !dbg !706
  %51 = sext i32 %50 to i64, !dbg !728
  %52 = icmp slt i64 %49, %51, !dbg !728
  br i1 %52, label %37, label %53, !dbg !729, !llvm.loop !730

53:                                               ; preds = %44
  %54 = icmp slt i32 %50, 4, !dbg !734
  br i1 %54, label %55, label %59, !dbg !736

55:                                               ; preds = %23, %28, %53
  %56 = phi i32 [ %50, %53 ], [ %26, %23 ], [ %31, %28 ]
  %57 = load i32, ptr @rules, align 4, !dbg !737
  %58 = and i32 %57, -3, !dbg !738
  store i32 %58, ptr @rules, align 4, !dbg !739
  br label %59, !dbg !740

59:                                               ; preds = %55, %53
  %60 = phi i32 [ %56, %55 ], [ %50, %53 ]
  %61 = load i32, ptr @guest, align 4, !dbg !741
  %62 = icmp slt i32 %61, 2, !dbg !743
  br i1 %62, label %63, label %66, !dbg !744

63:                                               ; preds = %59
  %64 = load i32, ptr @rules, align 4, !dbg !745
  %65 = and i32 %64, -2, !dbg !746
  store i32 %65, ptr @rules, align 4, !dbg !747
  br label %66, !dbg !748

66:                                               ; preds = %59, %63
  store i1 true, ptr @initialized, align 4, !dbg !749
  store i32 600, ptr @billTime, align 4, !dbg !750
  store i32 900, ptr @swapTime, align 4, !dbg !751
  store i32 0, ptr @stamp, align 4, !dbg !752
  br label %71

67:                                               ; preds = %37
  store i32 0, ptr @rules, align 4, !dbg !753
  store i32 0, ptr @count, align 4, !dbg !755
  %68 = load i32, ptr @marked, align 4, !dbg !756
  %69 = load i32, ptr @billTime, align 4, !dbg !758
  %70 = load i32, ptr @swapTime, align 4, !dbg !759
  tail call void @Port_RulesView(i32 noundef 0, i32 noundef %68, i32 noundef %69, i32 noundef %70, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef 0) #6, !dbg !760
  br label %420

71:                                               ; preds = %13, %66
  %72 = phi i32 [ %14, %13 ], [ %60, %66 ], !dbg !690
    #dbg_value(i32 0, !599, !DIExpression(), !761)
    #dbg_value(i32 0, !600, !DIExpression(), !761)
  %73 = icmp sgt i32 %72, 0, !dbg !762
  br i1 %73, label %74, label %420, !dbg !763

74:                                               ; preds = %71, %90
  %75 = phi i64 [ %92, %90 ], [ 0, %71 ]
  %76 = phi i32 [ %91, %90 ], [ 0, %71 ]
    #dbg_value(i32 %76, !599, !DIExpression(), !761)
    #dbg_value(i64 %75, !600, !DIExpression(), !761)
  %77 = trunc nuw nsw i64 %75 to i32, !dbg !764
  %78 = tail call i32 @Port_FighterObjId(i32 noundef %77) #6, !dbg !764
  %79 = tail call i32 @BtlCharApi_GetHp(i32 noundef %78) #6, !dbg !766
  %80 = getelementptr inbounds nuw i32, ptr @health, i64 %75, !dbg !767
  store i32 %79, ptr %80, align 4, !dbg !768
  %81 = icmp sgt i32 %79, 0, !dbg !769
  br i1 %81, label %82, label %90, !dbg !771

82:                                               ; preds = %74
  %83 = tail call i32 @Port_FusionConsumedActor(i32 noundef %77) #6, !dbg !772
  %84 = icmp eq i32 %83, 0, !dbg !773
  br i1 %84, label %85, label %90, !dbg !774

85:                                               ; preds = %82
  %86 = getelementptr inbounds nuw i32, ptr @team, i64 %75, !dbg !775
  %87 = load i32, ptr %86, align 4, !dbg !775
  %88 = shl nuw i32 1, %87, !dbg !776
  %89 = or i32 %88, %76, !dbg !777
    #dbg_value(i32 %89, !599, !DIExpression(), !761)
  br label %90, !dbg !778

90:                                               ; preds = %74, %82, %85
  %91 = phi i32 [ %76, %82 ], [ %89, %85 ], [ %76, %74 ], !dbg !761
    #dbg_value(i32 %91, !599, !DIExpression(), !761)
  %92 = add nuw nsw i64 %75, 1, !dbg !779
    #dbg_value(i64 %92, !600, !DIExpression(), !761)
  %93 = load i32, ptr @count, align 4, !dbg !690
  %94 = sext i32 %93 to i64, !dbg !780
  %95 = icmp slt i64 %92, %94, !dbg !780
  br i1 %95, label %74, label %96, !dbg !781, !llvm.loop !782

96:                                               ; preds = %90
  %97 = icmp eq i32 %91, 3, !dbg !785
  %98 = icmp sgt i32 %93, 0, !dbg !787
  br i1 %97, label %99, label %420, !dbg !795

99:                                               ; preds = %96
  %100 = load i32, ptr @stamp, align 4, !dbg !796
  %101 = add nsw i32 %100, 1, !dbg !797
  store i32 %101, ptr @stamp, align 4, !dbg !798
  %102 = load i32, ptr @rules, align 4, !dbg !799
  %103 = and i32 %102, 1, !dbg !800
  %104 = icmp eq i32 %103, 0, !dbg !801
  br i1 %104, label %210, label %105, !dbg !802

105:                                              ; preds = %99
  %106 = load i32, ptr @marked, align 4, !dbg !803
  %107 = icmp slt i32 %106, 0, !dbg !804
  br i1 %107, label %116, label %108, !dbg !805

108:                                              ; preds = %105
  %109 = load i32, ptr @castTicks, align 4, !dbg !806
  %110 = icmp eq i32 %109, 0, !dbg !807
  br i1 %110, label %111, label %151, !dbg !808

111:                                              ; preds = %108
  %112 = zext nneg i32 %106 to i64, !dbg !809
  %113 = getelementptr inbounds nuw i32, ptr @health, i64 %112, !dbg !809
  %114 = load i32, ptr %113, align 4, !dbg !809
  %115 = icmp slt i32 %114, 1, !dbg !810
  br i1 %115, label %116, label %151, !dbg !811

116:                                              ; preds = %111, %105
    #dbg_assign(i1 poison, !791, !DIExpression(), !683, ptr %5, !DIExpression(), !812)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #8, !dbg !813
    #dbg_value(i32 0, !792, !DIExpression(), !812)
    #dbg_value(i32 0, !793, !DIExpression(), !812)
  br i1 %98, label %117, label %144, !dbg !814

117:                                              ; preds = %116, %131
  %118 = phi i64 [ %133, %131 ], [ 0, %116 ]
  %119 = phi i32 [ %132, %131 ], [ 0, %116 ]
    #dbg_value(i64 %118, !793, !DIExpression(), !812)
    #dbg_value(i32 %119, !792, !DIExpression(), !812)
  %120 = getelementptr inbounds nuw i32, ptr @health, i64 %118, !dbg !815
  %121 = load i32, ptr %120, align 4, !dbg !815
  %122 = icmp sgt i32 %121, 0, !dbg !817
  br i1 %122, label %123, label %131, !dbg !818

123:                                              ; preds = %117
  %124 = trunc nuw nsw i64 %118 to i32, !dbg !819
  %125 = tail call i32 @Port_FusionConsumedActor(i32 noundef %124) #6, !dbg !819
  %126 = icmp eq i32 %125, 0, !dbg !820
  br i1 %126, label %127, label %131, !dbg !821

127:                                              ; preds = %123
  %128 = add nsw i32 %119, 1, !dbg !822
    #dbg_value(i32 %128, !792, !DIExpression(), !812)
  %129 = sext i32 %119 to i64, !dbg !823
  %130 = getelementptr inbounds i32, ptr %5, i64 %129, !dbg !823
  store i32 %124, ptr %130, align 4, !dbg !824
  br label %131, !dbg !823

131:                                              ; preds = %127, %123, %117
  %132 = phi i32 [ %119, %123 ], [ %128, %127 ], [ %119, %117 ], !dbg !812
    #dbg_value(i32 %132, !792, !DIExpression(), !812)
  %133 = add nuw nsw i64 %118, 1, !dbg !825
    #dbg_value(i64 %133, !793, !DIExpression(), !812)
  %134 = load i32, ptr @count, align 4, !dbg !826
  %135 = sext i32 %134 to i64, !dbg !827
  %136 = icmp slt i64 %133, %135, !dbg !827
  br i1 %136, label %117, label %137, !dbg !828, !llvm.loop !829

137:                                              ; preds = %131
  %138 = icmp eq i32 %132, 0, !dbg !832
  br i1 %138, label %144, label %139, !dbg !833

139:                                              ; preds = %137
  %140 = tail call i32 @Rand_Range(i32 noundef %132) #6, !dbg !834
  %141 = sext i32 %140 to i64, !dbg !835
  %142 = getelementptr inbounds i32, ptr %5, i64 %141, !dbg !835
  %143 = load i32, ptr %142, align 4, !dbg !835
  br label %144, !dbg !836

144:                                              ; preds = %116, %137, %139
  %145 = phi i32 [ %143, %139 ], [ -1, %137 ], [ -1, %116 ], !dbg !837
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #8, !dbg !838
  store i32 %145, ptr @marked, align 4, !dbg !839
  %146 = tail call i32 @Port_FighterObjId(i32 noundef %145) #6, !dbg !840
    #dbg_value(i32 %146, !601, !DIExpression(), !841)
  %147 = load i32, ptr @stamp, align 4, !dbg !842
    #dbg_value(i32 %147, !607, !DIExpression(), !841)
  %148 = load i32, ptr @billTime, align 4, !dbg !843
    #dbg_value(i32 %148, !608, !DIExpression(), !841)
  %149 = load i32, ptr @marked, align 4, !dbg !844
    #dbg_value(i32 %149, !609, !DIExpression(), !841)
    #dbg_value(ptr @.str.3, !610, !DIExpression(), !841)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %149, i32 noundef %148, i32 noundef %147, i32 noundef %146) #6, !dbg !845
  %150 = load i32, ptr @marked, align 4
  br label %151, !dbg !846

151:                                              ; preds = %144, %111, %108
  %152 = phi i32 [ %150, %144 ], [ %106, %111 ], [ %106, %108 ]
  %153 = load i32, ptr @guest, align 4, !dbg !847
  %154 = icmp sgt i32 %153, 1, !dbg !848
  %155 = icmp sgt i32 %152, -1
  %156 = select i1 %154, i1 %155, i1 false, !dbg !849
  br i1 %156, label %157, label %210, !dbg !849

157:                                              ; preds = %151
  %158 = load i32, ptr @castTicks, align 4, !dbg !850
  %159 = icmp eq i32 %158, 0, !dbg !851
  br i1 %159, label %205, label %160, !dbg !852

160:                                              ; preds = %157
  %161 = load i32, ptr @castTarget, align 4, !dbg !853
  %162 = zext nneg i32 %153 to i64, !dbg !854
  %163 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %162, !dbg !854
  store i32 %161, ptr %163, align 4, !dbg !855
  %164 = icmp sgt i32 %158, 85, !dbg !856
  br i1 %164, label %165, label %166, !dbg !858

165:                                              ; preds = %160
  tail call fastcc void @showCast() #7, !dbg !859
  br label %169, !dbg !859

166:                                              ; preds = %160
  %167 = load i1, ptr @cameraOwned, align 4, !dbg !860
  br i1 %167, label %168, label %169, !dbg !864

168:                                              ; preds = %166
  tail call void @BtlFacade_ClearFixedCamera() #6, !dbg !865
  store i1 false, ptr @cameraOwned, align 4, !dbg !867
  br label %169, !dbg !868

169:                                              ; preds = %168, %166, %165
  %170 = load i32, ptr @castTicks, align 4, !dbg !869
  %171 = icmp ne i32 %170, 105, !dbg !870
  %172 = load i1, ptr @castHit, align 4
  %173 = select i1 %171, i1 true, i1 %172, !dbg !871
  br i1 %173, label %199, label %174, !dbg !871

174:                                              ; preds = %169
  %175 = load i32, ptr @castTarget, align 4, !dbg !872
  %176 = sext i32 %175 to i64, !dbg !873
  %177 = getelementptr inbounds i32, ptr @health, i64 %176, !dbg !873
  %178 = load i32, ptr %177, align 4, !dbg !873
  %179 = icmp sgt i32 %178, 0, !dbg !874
  br i1 %179, label %181, label %180, !dbg !875

180:                                              ; preds = %174
  store i32 104, ptr @castTicks, align 4, !dbg !876
  br label %210, !dbg !878

181:                                              ; preds = %174
  %182 = load i32, ptr @guest, align 4, !dbg !879
  %183 = tail call ptr @BtlChar_Get(i32 noundef %182) #6, !dbg !880
    #dbg_value(ptr %183, !619, !DIExpression(), !881)
  %184 = tail call i32 @BtlSuper_GetDamage(ptr noundef %183, i32 noundef 4, i32 noundef 0, i32 noundef 0) #6, !dbg !882
    #dbg_value(i32 %184, !612, !DIExpression(), !883)
  %185 = load i32, ptr @castTarget, align 4, !dbg !884
  %186 = tail call i32 @Port_FighterObjId(i32 noundef %185) #6, !dbg !885
  %187 = tail call i32 @BtlCharApi_GetHp(i32 noundef %186) #6, !dbg !886
    #dbg_value(i32 %187, !621, !DIExpression(), !883)
  %188 = icmp sgt i32 %184, 0, !dbg !887
  br i1 %188, label %189, label %193, !dbg !888

189:                                              ; preds = %181
    #dbg_value(i32 %184, !622, !DIExpression(), !889)
  %190 = load i32, ptr @castTarget, align 4, !dbg !890
  %191 = tail call ptr @BtlChar_Get(i32 noundef %190) #6, !dbg !891
    #dbg_value(ptr %191, !626, !DIExpression(), !889)
  %192 = tail call i32 @BtlMember_Damage(ptr noundef %191, i32 noundef %184, i32 noundef 33554688) #6, !dbg !892
  store i1 true, ptr @judged, align 4, !dbg !893
  br label %193, !dbg !894

193:                                              ; preds = %189, %181
    #dbg_value(i32 %184, !627, !DIExpression(), !895)
  %194 = load i32, ptr @castTarget, align 4, !dbg !896
  %195 = tail call i32 @Port_FighterObjId(i32 noundef %194) #6, !dbg !897
  %196 = tail call i32 @BtlCharApi_GetHp(i32 noundef %195) #6, !dbg !898
    #dbg_value(i32 %196, !629, !DIExpression(), !895)
    #dbg_value(i32 %187, !630, !DIExpression(), !895)
  %197 = load i32, ptr @castTarget, align 4, !dbg !899
    #dbg_value(i32 %197, !631, !DIExpression(), !895)
    #dbg_value(ptr @.str.4, !632, !DIExpression(), !895)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.4, i32 noundef %197, i32 noundef %187, i32 noundef %196, i32 noundef %184) #6, !dbg !900
  %198 = load i32, ptr @castTicks, align 4, !dbg !901
  br label %199, !dbg !902

199:                                              ; preds = %193, %169
  %200 = phi i32 [ %198, %193 ], [ %170, %169 ], !dbg !901
  %201 = add nsw i32 %200, -1, !dbg !903
  store i32 %201, ptr @castTicks, align 4, !dbg !904
  %202 = icmp eq i32 %201, 0, !dbg !905
  br i1 %202, label %203, label %210, !dbg !906

203:                                              ; preds = %199
  %204 = tail call fastcc i32 @pickMark() #7, !dbg !907
  store i32 %204, ptr @marked, align 4, !dbg !909
  store i32 600, ptr @billTime, align 4, !dbg !910
  br label %210, !dbg !911

205:                                              ; preds = %157
  tail call fastcc void @placeGuest(i32 noundef %152, i32 noundef 1) #7, !dbg !912
  %206 = load i32, ptr @billTime, align 4, !dbg !914
  %207 = add nsw i32 %206, -1, !dbg !916
  store i32 %207, ptr @billTime, align 4, !dbg !917
  %208 = icmp slt i32 %206, 2, !dbg !918
  br i1 %208, label %209, label %210, !dbg !919

209:                                              ; preds = %205
  tail call fastcc void @beginCast() #7, !dbg !920
  br label %210, !dbg !920

210:                                              ; preds = %180, %151, %205, %209, %199, %203, %99
  %211 = load i32, ptr @rules, align 4, !dbg !921
  %212 = and i32 %211, 2, !dbg !922
  %213 = icmp eq i32 %212, 0, !dbg !923
  %214 = load i32, ptr @swapTime, align 4, !dbg !924
  br i1 %213, label %414, label %215, !dbg !926

215:                                              ; preds = %210
  %216 = add nsw i32 %214, -1, !dbg !927
  store i32 %216, ptr @swapTime, align 4, !dbg !928
  %217 = icmp slt i32 %214, 2, !dbg !929
  br i1 %217, label %218, label %414, !dbg !930

218:                                              ; preds = %215
    #dbg_assign(i1 poison, !664, !DIExpression(), !682, ptr %4, !DIExpression(), !931)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !932
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !932
    #dbg_value(i32 0, !638, !DIExpression(), !675)
    #dbg_value(i32 0, !639, !DIExpression(), !675)
    #dbg_value(i32 0, !640, !DIExpression(), !675)
  %219 = load i32, ptr @count, align 4
  %220 = icmp sgt i32 %219, 0, !dbg !933
  br i1 %220, label %221, label %412, !dbg !935

221:                                              ; preds = %218
  %222 = zext nneg i32 %219 to i64, !dbg !936
  %223 = and i64 %222, 1, !dbg !937
  %224 = icmp eq i32 %219, 1, !dbg !937
  br i1 %224, label %268, label %225, !dbg !937

225:                                              ; preds = %221
  %226 = and i64 %222, 2147483646, !dbg !937
  br label %227, !dbg !937

227:                                              ; preds = %256, %225
  %228 = phi i64 [ 0, %225 ], [ %263, %256 ]
  %229 = phi i32 [ 0, %225 ], [ %260, %256 ]
  %230 = phi i32 [ 0, %225 ], [ %259, %256 ]
  %231 = phi i64 [ 0, %225 ], [ %264, %256 ]
    #dbg_value(i32 %229, !638, !DIExpression(), !675)
    #dbg_value(i32 %230, !639, !DIExpression(), !675)
    #dbg_value(i64 %228, !640, !DIExpression(), !675)
  %232 = getelementptr inbounds nuw i32, ptr @team, i64 %228, !dbg !938
  %233 = load i32, ptr %232, align 8, !dbg !938
  %234 = icmp eq i32 %233, 0, !dbg !941
  %235 = trunc nuw nsw i64 %228 to i32, !dbg !942
  br i1 %234, label %236, label %238, !dbg !943

236:                                              ; preds = %227
  %237 = add nsw i32 %229, 1, !dbg !944
    #dbg_value(i32 %237, !638, !DIExpression(), !675)
  br label %240, !dbg !945

238:                                              ; preds = %227
  %239 = add nsw i32 %230, 1, !dbg !946
    #dbg_value(i32 %239, !639, !DIExpression(), !675)
  br label %240

240:                                              ; preds = %238, %236
  %241 = phi i32 [ %229, %236 ], [ %230, %238 ]
  %242 = phi ptr [ %1, %236 ], [ %2, %238 ]
  %243 = phi i32 [ %230, %236 ], [ %239, %238 ], !dbg !675
  %244 = phi i32 [ %237, %236 ], [ %229, %238 ], !dbg !675
  %245 = sext i32 %241 to i64, !dbg !947
  %246 = getelementptr inbounds i32, ptr %242, i64 %245, !dbg !947
  store i32 %235, ptr %246, align 4, !dbg !942
    #dbg_value(i32 %244, !638, !DIExpression(), !675)
    #dbg_value(i32 %243, !639, !DIExpression(), !675)
  %247 = or disjoint i64 %228, 1, !dbg !948
    #dbg_value(i64 %247, !640, !DIExpression(), !675)
  %248 = getelementptr inbounds nuw i32, ptr @team, i64 %247, !dbg !938
  %249 = load i32, ptr %248, align 4, !dbg !938
  %250 = icmp eq i32 %249, 0, !dbg !949
  %251 = trunc nuw nsw i64 %247 to i32, !dbg !950
  br i1 %250, label %254, label %252, !dbg !951

252:                                              ; preds = %240
  %253 = add nsw i32 %243, 1, !dbg !952
    #dbg_value(i32 %253, !639, !DIExpression(), !675)
  br label %256

254:                                              ; preds = %240
  %255 = add nsw i32 %244, 1, !dbg !953
    #dbg_value(i32 %255, !638, !DIExpression(), !675)
  br label %256, !dbg !945

256:                                              ; preds = %254, %252
  %257 = phi i32 [ %244, %254 ], [ %243, %252 ]
  %258 = phi ptr [ %1, %254 ], [ %2, %252 ]
  %259 = phi i32 [ %243, %254 ], [ %253, %252 ], !dbg !675
  %260 = phi i32 [ %255, %254 ], [ %244, %252 ], !dbg !675
  %261 = sext i32 %257 to i64, !dbg !947
  %262 = getelementptr inbounds i32, ptr %258, i64 %261, !dbg !947
  store i32 %251, ptr %262, align 4, !dbg !954
    #dbg_value(i32 %260, !638, !DIExpression(), !675)
    #dbg_value(i32 %259, !639, !DIExpression(), !675)
  %263 = add nuw nsw i64 %228, 2, !dbg !955
    #dbg_value(i64 %263, !640, !DIExpression(), !675)
  %264 = add i64 %231, 2, !dbg !956
  %265 = icmp eq i64 %264, %226, !dbg !956
  br i1 %265, label %266, label %227, !dbg !956, !llvm.loop !957

266:                                              ; preds = %256
  %267 = icmp eq i64 %223, 0, !dbg !959
  br i1 %267, label %288, label %268, !dbg !959

268:                                              ; preds = %266, %221
  %269 = phi i64 [ 0, %221 ], [ %263, %266 ]
  %270 = phi i32 [ 0, %221 ], [ %260, %266 ]
  %271 = phi i32 [ 0, %221 ], [ %259, %266 ]
  %272 = icmp ne i64 %223, 0, !dbg !943
  tail call void @llvm.assume(i1 %272), !dbg !943
    #dbg_value(i32 %270, !638, !DIExpression(), !675)
    #dbg_value(i32 %271, !639, !DIExpression(), !675)
    #dbg_value(i64 %269, !640, !DIExpression(), !675)
  %273 = getelementptr inbounds nuw i32, ptr @team, i64 %269, !dbg !938
  %274 = load i32, ptr %273, align 4, !dbg !938
  %275 = icmp eq i32 %274, 0, !dbg !960
  %276 = trunc nuw nsw i64 %269 to i32, !dbg !961
  br i1 %275, label %279, label %277, !dbg !962

277:                                              ; preds = %268
  %278 = add nsw i32 %271, 1, !dbg !963
    #dbg_value(i32 %278, !639, !DIExpression(), !675)
  br label %281

279:                                              ; preds = %268
  %280 = add nsw i32 %270, 1, !dbg !964
    #dbg_value(i32 %280, !638, !DIExpression(), !675)
  br label %281, !dbg !945

281:                                              ; preds = %279, %277
  %282 = phi i32 [ %270, %279 ], [ %271, %277 ]
  %283 = phi ptr [ %1, %279 ], [ %2, %277 ]
  %284 = phi i32 [ %271, %279 ], [ %278, %277 ], !dbg !675
  %285 = phi i32 [ %280, %279 ], [ %270, %277 ], !dbg !675
  %286 = sext i32 %282 to i64, !dbg !947
  %287 = getelementptr inbounds i32, ptr %283, i64 %286, !dbg !947
  store i32 %276, ptr %287, align 4, !dbg !961
    #dbg_value(i32 %285, !638, !DIExpression(), !675)
    #dbg_value(i32 %284, !639, !DIExpression(), !675)
    #dbg_value(i64 %269, !640, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !675)
  br label %288, !dbg !965

288:                                              ; preds = %266, %281
  %289 = phi i32 [ %259, %266 ], [ %284, %281 ], !dbg !675
  %290 = phi i32 [ %260, %266 ], [ %285, %281 ], !dbg !675
  %291 = icmp slt i32 %290, 1, !dbg !965
  %292 = icmp slt i32 %289, 1
  %293 = select i1 %291, i1 true, i1 %292, !dbg !967
  br i1 %293, label %412, label %294, !dbg !967

294:                                              ; preds = %288
  %295 = tail call i32 @Rand_Range(i32 noundef %290) #6, !dbg !968
  %296 = sext i32 %295 to i64, !dbg !969
  %297 = getelementptr inbounds i32, ptr %1, i64 %296, !dbg !969
  %298 = load i32, ptr %297, align 4, !dbg !970
    #dbg_value(i32 %298, !641, !DIExpression(), !675)
  %299 = tail call i32 @Rand_Range(i32 noundef %289) #6, !dbg !971
  %300 = sext i32 %299 to i64, !dbg !972
  %301 = getelementptr inbounds i32, ptr %2, i64 %300, !dbg !972
  %302 = load i32, ptr %301, align 4, !dbg !973
    #dbg_value(i32 %302, !642, !DIExpression(), !675)
  %303 = sext i32 %298 to i64, !dbg !974
  %304 = getelementptr inbounds i32, ptr @team, i64 %303, !dbg !974
  store i32 1, ptr %304, align 4, !dbg !975
  %305 = sext i32 %302 to i64, !dbg !976
  %306 = getelementptr inbounds i32, ptr @team, i64 %305, !dbg !976
  store i32 0, ptr %306, align 4, !dbg !977
    #dbg_value(i32 0, !643, !DIExpression(), !675)
  %307 = load i32, ptr @count, align 4, !dbg !978
  %308 = icmp sgt i32 %307, 0, !dbg !979
  br i1 %308, label %309, label %406, !dbg !980

309:                                              ; preds = %294
  %310 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %311 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %312 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %313 = getelementptr inbounds nuw i8, ptr %3, i64 8
  br label %314, !dbg !980

314:                                              ; preds = %401, %309
  %315 = phi i64 [ 0, %309 ], [ %402, %401 ]
    #dbg_value(i64 %315, !643, !DIExpression(), !675)
  %316 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %315, !dbg !981
  %317 = load i32, ptr %316, align 4, !dbg !982
    #dbg_value(i32 %317, !644, !DIExpression(), !681)
  %318 = getelementptr inbounds nuw i32, ptr @health, i64 %315, !dbg !983
  %319 = load i32, ptr %318, align 4, !dbg !983
  %320 = icmp slt i32 %319, 1, !dbg !985
  br i1 %320, label %401, label %321, !dbg !986

321:                                              ; preds = %314
  %322 = trunc nuw nsw i64 %315 to i32, !dbg !987
  %323 = call i32 @Port_FusionConsumedActor(i32 noundef %322) #6, !dbg !987
  %324 = icmp eq i32 %323, 0, !dbg !988
  br i1 %324, label %325, label %401, !dbg !989

325:                                              ; preds = %321
  %326 = icmp sgt i32 %317, -1, !dbg !990
  %327 = load i32, ptr @count, align 4
  %328 = icmp slt i32 %317, %327
  %329 = select i1 %326, i1 %328, i1 false, !dbg !992
  br i1 %329, label %330, label %344, !dbg !992

330:                                              ; preds = %325
  %331 = zext nneg i32 %317 to i64, !dbg !993
  %332 = getelementptr inbounds nuw i32, ptr @team, i64 %331, !dbg !993
  %333 = load i32, ptr %332, align 4, !dbg !993
  %334 = getelementptr inbounds nuw i32, ptr @team, i64 %315, !dbg !994
  %335 = load i32, ptr %334, align 4, !dbg !994
  %336 = icmp eq i32 %333, %335, !dbg !995
  br i1 %336, label %344, label %337, !dbg !996

337:                                              ; preds = %330
  %338 = getelementptr inbounds nuw i32, ptr @health, i64 %331, !dbg !997
  %339 = load i32, ptr %338, align 4, !dbg !997
  %340 = icmp sgt i32 %339, 0, !dbg !998
  br i1 %340, label %341, label %344, !dbg !999

341:                                              ; preds = %337
  %342 = call i32 @Port_FusionConsumedActor(i32 noundef %317) #6, !dbg !1000
  %343 = icmp eq i32 %342, 0, !dbg !1001
  br i1 %343, label %401, label %344, !dbg !1002

344:                                              ; preds = %341, %337, %330, %325
    #dbg_value(i32 -1, !647, !DIExpression(), !681)
    #dbg_value(float 0.000000e+00, !648, !DIExpression(), !681)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1003
    #dbg_value(ptr %3, !659, !DIExpression(), !1004)
  %345 = call i32 @Port_FighterObjId(i32 noundef %322) #6, !dbg !1005
    #dbg_value(i32 %345, !662, !DIExpression(), !1004)
  call void @BtlCharApi_GetPos(i32 noundef %345, ptr noundef nonnull %3) #6, !dbg !1006
    #dbg_value(i32 0, !663, !DIExpression(), !681)
  %346 = load i32, ptr @count, align 4, !dbg !1007
  %347 = icmp sgt i32 %346, 0, !dbg !1008
  br i1 %347, label %348, label %400, !dbg !1009

348:                                              ; preds = %344
  %349 = getelementptr inbounds nuw i32, ptr @team, i64 %315
  br label %350, !dbg !1009

350:                                              ; preds = %387, %348
  %351 = phi i64 [ 0, %348 ], [ %390, %387 ]
  %352 = phi i32 [ -1, %348 ], [ %389, %387 ]
  %353 = phi float [ 0.000000e+00, %348 ], [ %388, %387 ]
    #dbg_value(i32 %352, !647, !DIExpression(), !681)
    #dbg_value(i64 %351, !663, !DIExpression(), !681)
    #dbg_value(float %353, !648, !DIExpression(), !681)
  %354 = load i32, ptr %349, align 4, !dbg !1010
  %355 = getelementptr inbounds nuw i32, ptr @team, i64 %351, !dbg !1011
  %356 = load i32, ptr %355, align 4, !dbg !1011
  %357 = icmp eq i32 %354, %356, !dbg !1012
  br i1 %357, label %387, label %358, !dbg !1013

358:                                              ; preds = %350
  %359 = getelementptr inbounds nuw i32, ptr @health, i64 %351, !dbg !1014
  %360 = load i32, ptr %359, align 4, !dbg !1014
  %361 = icmp sgt i32 %360, 0, !dbg !1015
  br i1 %361, label %362, label %387, !dbg !1016

362:                                              ; preds = %358
  %363 = trunc nuw nsw i64 %351 to i32, !dbg !1017
  %364 = call i32 @Port_FusionConsumedActor(i32 noundef %363) #6, !dbg !1017
  %365 = icmp eq i32 %364, 0, !dbg !1018
  br i1 %365, label %366, label %387, !dbg !1019

366:                                              ; preds = %362
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1020
    #dbg_value(ptr %4, !668, !DIExpression(), !1021)
  %367 = call i32 @Port_FighterObjId(i32 noundef %363) #6, !dbg !1022
    #dbg_value(i32 %367, !670, !DIExpression(), !1021)
  call void @BtlCharApi_GetPos(i32 noundef %367, ptr noundef nonnull %4) #6, !dbg !1023
  %368 = load float, ptr %4, align 4, !dbg !1024
  %369 = load float, ptr %3, align 4, !dbg !1025
  %370 = fsub float %368, %369, !dbg !1026
    #dbg_value(float %370, !671, !DIExpression(), !931)
  %371 = load float, ptr %310, align 4, !dbg !1027
  %372 = load float, ptr %311, align 4, !dbg !1028
  %373 = fsub float %371, %372, !dbg !1029
    #dbg_value(float %373, !672, !DIExpression(), !931)
  %374 = load float, ptr %312, align 4, !dbg !1030
  %375 = load float, ptr %313, align 4, !dbg !1031
  %376 = fsub float %374, %375, !dbg !1032
    #dbg_value(float %376, !673, !DIExpression(), !931)
  %377 = fmul float %370, %370, !dbg !1033
  %378 = fmul float %373, %373, !dbg !1034
  %379 = fadd float %377, %378, !dbg !1035
  %380 = fmul float %376, %376, !dbg !1036
  %381 = fadd float %379, %380, !dbg !1037
    #dbg_value(float %381, !674, !DIExpression(), !931)
  %382 = icmp slt i32 %352, 0, !dbg !1038
  %383 = fcmp olt float %381, %353
  %384 = select i1 %382, i1 true, i1 %383, !dbg !1040
  %385 = select i1 %384, float %381, float %353, !dbg !1040
  %386 = select i1 %384, i32 %363, i32 %352, !dbg !1040
    #dbg_value(i32 %386, !647, !DIExpression(), !681)
    #dbg_value(float %385, !648, !DIExpression(), !681)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1041
  br label %387, !dbg !1042

387:                                              ; preds = %366, %362, %358, %350
  %388 = phi float [ %353, %362 ], [ %385, %366 ], [ %353, %358 ], [ %353, %350 ], !dbg !681
  %389 = phi i32 [ %352, %362 ], [ %386, %366 ], [ %352, %358 ], [ %352, %350 ], !dbg !681
    #dbg_value(i32 %389, !647, !DIExpression(), !681)
    #dbg_value(float %388, !648, !DIExpression(), !681)
  %390 = add nuw nsw i64 %351, 1, !dbg !1043
    #dbg_value(i64 %390, !663, !DIExpression(), !681)
  %391 = load i32, ptr @count, align 4, !dbg !1007
  %392 = sext i32 %391 to i64, !dbg !1044
  %393 = icmp slt i64 %390, %392, !dbg !1044
  br i1 %393, label %350, label %394, !dbg !1045, !llvm.loop !1046

394:                                              ; preds = %387
  %395 = icmp sgt i32 %389, -1, !dbg !1049
  br i1 %395, label %396, label %400, !dbg !1051

396:                                              ; preds = %394
  store i32 %389, ptr %316, align 4, !dbg !1052
  %397 = zext nneg i32 %389 to i64, !dbg !1054
  %398 = getelementptr inbounds nuw i32, ptr @team, i64 %397, !dbg !1054
  %399 = load i32, ptr %398, align 4, !dbg !1054
  call void @Port_Dbg3(ptr noundef nonnull @.str.7, i32 noundef %322, i32 noundef %317, i32 noundef %389, i32 noundef %399) #6, !dbg !1055
  br label %400, !dbg !1056

400:                                              ; preds = %396, %394, %344
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1057
  br label %401, !dbg !1057

401:                                              ; preds = %400, %341, %321, %314
  %402 = add nuw nsw i64 %315, 1, !dbg !1058
    #dbg_value(i64 %402, !643, !DIExpression(), !675)
  %403 = load i32, ptr @count, align 4, !dbg !978
  %404 = sext i32 %403 to i64, !dbg !1059
  %405 = icmp slt i64 %402, %404, !dbg !1059
  br i1 %405, label %314, label %406, !dbg !1060, !llvm.loop !1061

406:                                              ; preds = %401, %294
  %407 = getelementptr inbounds i32, ptr @health, i64 %303, !dbg !1064
  %408 = load i32, ptr %407, align 4, !dbg !1064
  %409 = getelementptr inbounds i32, ptr @health, i64 %305, !dbg !1065
  %410 = load i32, ptr %409, align 4, !dbg !1065
  call void @Port_Dbg3(ptr noundef nonnull @.str.8, i32 noundef %298, i32 noundef %408, i32 noundef %302, i32 noundef %410) #6, !dbg !1066
  %411 = load i32, ptr @rules, align 4, !dbg !1067
  br label %412, !dbg !1068

412:                                              ; preds = %218, %288, %406
  %413 = phi i32 [ %211, %218 ], [ %211, %288 ], [ %411, %406 ], !dbg !1067
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1068
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !1068
  store i32 900, ptr @swapTime, align 4, !dbg !1069
  br label %414, !dbg !1070

414:                                              ; preds = %412, %215, %210
  %415 = phi i32 [ 900, %412 ], [ %216, %215 ], [ %214, %210 ], !dbg !924
  %416 = phi i32 [ %413, %412 ], [ %211, %215 ], [ %211, %210 ], !dbg !1067
  %417 = load i32, ptr @marked, align 4, !dbg !1071
  %418 = load i32, ptr @billTime, align 4, !dbg !1072
  %419 = load i32, ptr @count, align 4, !dbg !1073
  call void @Port_RulesView(i32 noundef %416, i32 noundef %417, i32 noundef %418, i32 noundef %415, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef %419) #6, !dbg !1074
  br label %420, !dbg !1075

420:                                              ; preds = %71, %67, %414, %96, %0, %33
  ret void, !dbg !1076
}

; Function Attrs: noimplicitfloat
declare !dbg !1077 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1078 dso_local i32 @BtlCharApi_GetChara(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1079 dso_local i32 @Port_FusionConsumedActor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i32 @pickMark() unnamed_addr #0 !dbg !789 {
  %1 = alloca [16 x i32], align 16, !DIAssignID !1080
    #dbg_assign(i1 poison, !791, !DIExpression(), !1080, ptr %1, !DIExpression(), !1081)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !1082
    #dbg_value(i32 0, !792, !DIExpression(), !1081)
    #dbg_value(i32 0, !793, !DIExpression(), !1081)
  %2 = load i32, ptr @count, align 4, !dbg !1083
  %3 = icmp sgt i32 %2, 0, !dbg !1084
  br i1 %3, label %4, label %31, !dbg !1085

4:                                                ; preds = %0, %18
  %5 = phi i64 [ %20, %18 ], [ 0, %0 ]
  %6 = phi i32 [ %19, %18 ], [ 0, %0 ]
    #dbg_value(i64 %5, !793, !DIExpression(), !1081)
    #dbg_value(i32 %6, !792, !DIExpression(), !1081)
  %7 = getelementptr inbounds nuw i32, ptr @health, i64 %5, !dbg !1086
  %8 = load i32, ptr %7, align 4, !dbg !1086
  %9 = icmp sgt i32 %8, 0, !dbg !1087
  br i1 %9, label %10, label %18, !dbg !1088

10:                                               ; preds = %4
  %11 = trunc nuw nsw i64 %5 to i32, !dbg !1089
  %12 = tail call i32 @Port_FusionConsumedActor(i32 noundef %11) #6, !dbg !1089
  %13 = icmp eq i32 %12, 0, !dbg !1090
  br i1 %13, label %14, label %18, !dbg !1091

14:                                               ; preds = %10
  %15 = add nsw i32 %6, 1, !dbg !1092
    #dbg_value(i32 %15, !792, !DIExpression(), !1081)
  %16 = sext i32 %6 to i64, !dbg !1093
  %17 = getelementptr inbounds i32, ptr %1, i64 %16, !dbg !1093
  store i32 %11, ptr %17, align 4, !dbg !1094
  br label %18, !dbg !1093

18:                                               ; preds = %4, %10, %14
  %19 = phi i32 [ %6, %10 ], [ %15, %14 ], [ %6, %4 ], !dbg !1081
    #dbg_value(i32 %19, !792, !DIExpression(), !1081)
  %20 = add nuw nsw i64 %5, 1, !dbg !1095
    #dbg_value(i64 %20, !793, !DIExpression(), !1081)
  %21 = load i32, ptr @count, align 4, !dbg !1083
  %22 = sext i32 %21 to i64, !dbg !1096
  %23 = icmp slt i64 %20, %22, !dbg !1096
  br i1 %23, label %4, label %24, !dbg !1097, !llvm.loop !1098

24:                                               ; preds = %18
  %25 = icmp eq i32 %19, 0, !dbg !1101
  br i1 %25, label %31, label %26, !dbg !1102

26:                                               ; preds = %24
  %27 = tail call i32 @Rand_Range(i32 noundef %19) #6, !dbg !1103
  %28 = sext i32 %27 to i64, !dbg !1104
  %29 = getelementptr inbounds i32, ptr %1, i64 %28, !dbg !1104
  %30 = load i32, ptr %29, align 4, !dbg !1104
  br label %31, !dbg !1105

31:                                               ; preds = %0, %24, %26
  %32 = phi i32 [ %30, %26 ], [ -1, %24 ], [ -1, %0 ], !dbg !1106
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !1107
  ret i32 %32, !dbg !1108
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @showCast() unnamed_addr #0 !dbg !1109 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !1116
    #dbg_assign(i1 poison, !1111, !DIExpression(), !1116, ptr %1, !DIExpression(), !1117)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1118
    #dbg_assign(i1 poison, !1112, !DIExpression(), !1118, ptr %2, !DIExpression(), !1117)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1119
    #dbg_assign(i1 poison, !1113, !DIExpression(), !1119, ptr %3, !DIExpression(), !1117)
  %4 = tail call i32 @Battle_IsSplitScreen() #6, !dbg !1120
  %5 = icmp eq i32 %4, 0, !dbg !1122
  br i1 %5, label %6, label %40, !dbg !1123

6:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !1124
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1124
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1124
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %3, ptr noundef nonnull align 4 dereferenceable(16) @__const.placeGuest.rot, i64 16, i1 false), !dbg !1125, !DIAssignID !1126
    #dbg_assign(i1 poison, !1113, !DIExpression(), !1126, ptr %3, !DIExpression(), !1117)
  %7 = load i32, ptr @guest, align 4, !dbg !1127
  %8 = tail call i32 @Port_FighterObjId(i32 noundef %7) #6, !dbg !1128
    #dbg_value(i32 %8, !1114, !DIExpression(), !1117)
  %9 = tail call float @BtlCharApi_GetHeight(i32 noundef %8) #6, !dbg !1129
    #dbg_value(float %9, !1115, !DIExpression(), !1117)
  %10 = fcmp ogt float %9, 1.000000e+00, !dbg !1130
  %11 = fcmp olt float %9, 1.800000e+02
  %12 = and i1 %10, %11, !dbg !1132
  %13 = select i1 %12, float %9, float 2.800000e+01, !dbg !1132
    #dbg_value(float %13, !1115, !DIExpression(), !1117)
  call void @BtlCharApi_GetPos(i32 noundef %8, ptr noundef nonnull %1) #6, !dbg !1133
  %14 = fmul float %13, 0x3FE1999980000000, !dbg !1134
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1135
  %16 = load float, ptr %15, align 4, !dbg !1136
  %17 = fsub float %16, %14, !dbg !1137
  store float %17, ptr %15, align 4, !dbg !1138, !DIAssignID !1139
    #dbg_assign(float %17, !1111, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1139, ptr %15, !DIExpression(), !1117)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) %1, i64 16, i1 false), !dbg !1140, !DIAssignID !1141
    #dbg_assign(i1 poison, !1112, !DIExpression(), !1141, ptr %2, !DIExpression(), !1117)
  %18 = fmul float %13, 1.250000e+00, !dbg !1142
  %19 = load float, ptr %2, align 4, !dbg !1143
  %20 = fadd float %18, %19, !dbg !1144
  store float %20, ptr %2, align 4, !dbg !1145, !DIAssignID !1146
    #dbg_assign(float %20, !1112, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1146, ptr %2, !DIExpression(), !1117)
  %21 = fmul float %13, 0x3FF2666660000000, !dbg !1147
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1148
  %23 = load float, ptr %22, align 4, !dbg !1149
  %24 = fsub float %23, %21, !dbg !1150
  store float %24, ptr %22, align 4, !dbg !1151, !DIAssignID !1152
    #dbg_assign(float %24, !1112, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1152, ptr %22, !DIExpression(), !1117)
  %25 = fmul float %13, 0x3FC0A3D700000000, !dbg !1153
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1154
  %27 = load float, ptr %26, align 4, !dbg !1155
  %28 = fsub float %27, %25, !dbg !1156
  store float %28, ptr %26, align 4, !dbg !1157, !DIAssignID !1158
    #dbg_assign(float %28, !1112, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1158, ptr %26, !DIExpression(), !1117)
  %29 = load float, ptr %1, align 4, !dbg !1159
  %30 = fsub float %29, %20, !dbg !1160
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1161
  %32 = load float, ptr %31, align 4, !dbg !1161
  %33 = fsub float %32, %24, !dbg !1162
  %34 = call float @Port_atan2f(float noundef %30, float noundef %33) #6, !dbg !1163
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1164
  store float %34, ptr %35, align 4, !dbg !1165, !DIAssignID !1166
    #dbg_assign(float %34, !1113, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1166, ptr %35, !DIExpression(), !1117)
  %36 = load float, ptr %15, align 4, !dbg !1167
  %37 = fsub float %28, %36, !dbg !1168
  %38 = fmul float %13, 0x3FFB333320000000, !dbg !1169
  %39 = call float @Port_atan2f(float noundef %37, float noundef %38) #6, !dbg !1170
  store float %39, ptr %3, align 4, !dbg !1171, !DIAssignID !1172
    #dbg_assign(float %39, !1113, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1172, ptr %3, !DIExpression(), !1117)
  call void @BtlFacade_SetFixedCamera(ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !1173
  store i1 true, ptr @cameraOwned, align 4, !dbg !1174
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1175
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !1175
  br label %40, !dbg !1175

40:                                               ; preds = %0, %6
  ret void, !dbg !1176
}

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1180 dso_local i32 @BtlSuper_GetDamage(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @placeGuest(i32 noundef %0, i32 noundef range(i32 0, 2) %1) unnamed_addr #0 !dbg !1181 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1190
    #dbg_assign(i1 poison, !1185, !DIExpression(), !1190, ptr %3, !DIExpression(), !1191)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1192
    #dbg_assign(i1 poison, !1186, !DIExpression(), !1192, ptr %4, !DIExpression(), !1191)
    #dbg_value(i32 %0, !1183, !DIExpression(), !1191)
    #dbg_value(i32 %1, !1184, !DIExpression(), !1191)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #8, !dbg !1193
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #8, !dbg !1193
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) @__const.placeGuest.rot, i64 16, i1 false), !dbg !1194, !DIAssignID !1195
    #dbg_assign(i1 poison, !1186, !DIExpression(), !1195, ptr %4, !DIExpression(), !1191)
    #dbg_value(ptr %3, !1187, !DIExpression(), !1196)
  %5 = tail call i32 @Port_FighterObjId(i32 noundef %0) #6, !dbg !1197
    #dbg_value(i32 %5, !1189, !DIExpression(), !1196)
  call void @BtlCharApi_GetPos(i32 noundef %5, ptr noundef nonnull %3) #6, !dbg !1198
  %6 = icmp eq i32 %1, 0, !dbg !1199
  %7 = select i1 %6, float 7.000000e+01, float 4.500000e+03, !dbg !1199
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1200
  %9 = load float, ptr %8, align 4, !dbg !1201
  %10 = fadd float %7, %9, !dbg !1202
  store float %10, ptr %8, align 4, !dbg !1203, !DIAssignID !1204
    #dbg_assign(float %10, !1185, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1204, ptr %8, !DIExpression(), !1191)
  %11 = select i1 %6, float 1.200000e+01, float 3.000000e+03, !dbg !1205
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1206
  %13 = load float, ptr %12, align 4, !dbg !1207
  %14 = fsub float %13, %11, !dbg !1208
  store float %14, ptr %12, align 4, !dbg !1209, !DIAssignID !1210
    #dbg_assign(float %14, !1185, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1210, ptr %12, !DIExpression(), !1191)
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1211
  store float 0x400921FB40000000, ptr %15, align 4, !dbg !1212, !DIAssignID !1213
    #dbg_assign(float 0x400921FB40000000, !1186, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1213, ptr %15, !DIExpression(), !1191)
  %16 = load i32, ptr @guest, align 4, !dbg !1214
  call void @Port_TeamShotPlace(i32 noundef %16, ptr noundef nonnull %3, ptr noundef nonnull %4) #6, !dbg !1215
  %17 = load i32, ptr @guest, align 4, !dbg !1216
  call void @Port_StoryCommitSampledRoot(i32 noundef %17) #6, !dbg !1217
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #8, !dbg !1218
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #8, !dbg !1218
  ret void, !dbg !1219
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @beginCast() unnamed_addr #0 !dbg !1220 {
  %1 = alloca %struct.Vec4, align 4, !DIAssignID !1227
    #dbg_assign(i1 poison, !1185, !DIExpression(), !1227, ptr %1, !DIExpression(), !1228)
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1230
  %3 = load i32, ptr @guest, align 4, !dbg !1231
  %4 = tail call ptr @BtlChar_Get(i32 noundef %3) #6, !dbg !1232
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1233
    #dbg_value(ptr addrspace(271) %5, !1222, !DIExpression(), !1234)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1235
  br i1 %6, label %38, label %7, !dbg !1237

7:                                                ; preds = %0
  store i1 false, ptr @judged, align 4, !dbg !1238
  store i1 false, ptr @castHit, align 4, !dbg !1239
  %8 = load i32, ptr @marked, align 4, !dbg !1240
  store i32 %8, ptr @castTarget, align 4, !dbg !1241
    #dbg_assign(i1 poison, !1186, !DIExpression(), !1230, ptr %2, !DIExpression(), !1228)
    #dbg_value(i32 %8, !1183, !DIExpression(), !1228)
    #dbg_value(i32 0, !1184, !DIExpression(), !1228)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !1242
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !1242
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) @__const.placeGuest.rot, i64 16, i1 false), !dbg !1243, !DIAssignID !1244
    #dbg_assign(i1 poison, !1186, !DIExpression(), !1244, ptr %2, !DIExpression(), !1228)
    #dbg_value(ptr %1, !1187, !DIExpression(), !1245)
  %9 = tail call i32 @Port_FighterObjId(i32 noundef %8) #6, !dbg !1246
    #dbg_value(i32 %9, !1189, !DIExpression(), !1245)
  call void @BtlCharApi_GetPos(i32 noundef %9, ptr noundef nonnull %1) #6, !dbg !1247
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1248
  %11 = load float, ptr %10, align 4, !dbg !1249
  %12 = fadd float %11, 7.000000e+01, !dbg !1250
  store float %12, ptr %10, align 4, !dbg !1251, !DIAssignID !1252
    #dbg_assign(float %12, !1185, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1252, ptr %10, !DIExpression(), !1228)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1253
  %14 = load float, ptr %13, align 4, !dbg !1254
  %15 = fadd float %14, -1.200000e+01, !dbg !1255
  store float %15, ptr %13, align 4, !dbg !1256, !DIAssignID !1257
    #dbg_assign(float %15, !1185, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1257, ptr %13, !DIExpression(), !1228)
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1258
  store float 0x400921FB40000000, ptr %16, align 4, !dbg !1259, !DIAssignID !1260
    #dbg_assign(float 0x400921FB40000000, !1186, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1260, ptr %16, !DIExpression(), !1228)
  %17 = load i32, ptr @guest, align 4, !dbg !1261
  call void @Port_TeamShotPlace(i32 noundef %17, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1262
  %18 = load i32, ptr @guest, align 4, !dbg !1263
  call void @Port_StoryCommitSampledRoot(i32 noundef %18) #6, !dbg !1264
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !1265
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !1265
  %19 = load i32, ptr @castTarget, align 4, !dbg !1266
  %20 = load i32, ptr @guest, align 4, !dbg !1267
  %21 = sext i32 %20 to i64, !dbg !1268
  %22 = getelementptr inbounds i32, ptr @gPortTarget, i64 %21, !dbg !1268
  store i32 %19, ptr %22, align 4, !dbg !1269
  %23 = call ptr @BtlMember_GetActiveGauge(ptr noundef %4) #6, !dbg !1270
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !1271
    #dbg_value(ptr addrspace(271) %24, !1223, !DIExpression(), !1234)
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 20, !dbg !1272
  store i32 300000, ptr addrspace(271) %25, align 4, !dbg !1273
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !1274
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1275
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !1276
  store i32 %27, ptr addrspace(271) %28, align 4, !dbg !1277
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 28, !dbg !1278
  store i32 30000, ptr addrspace(271) %29, align 4, !dbg !1279
  store i32 120, ptr @castTicks, align 4, !dbg !1280
  %30 = load i32, ptr @guest, align 4, !dbg !1281
  %31 = call i32 @BtlCtrl_UseTechnique(i32 noundef %30, i32 noundef 4) #6, !dbg !1283
  %32 = icmp eq i32 %31, 0, !dbg !1284
  br i1 %32, label %33, label %34, !dbg !1285

33:                                               ; preds = %7
  store i32 0, ptr @castTicks, align 4, !dbg !1286
  store i32 30, ptr @billTime, align 4, !dbg !1288
  br label %38, !dbg !1289

34:                                               ; preds = %7
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 250) #6, !dbg !1290
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 251) #6, !dbg !1291
    #dbg_value(i32 288, !1225, !DIExpression(), !1234)
    #dbg_value(i32 288, !1225, !DIExpression(), !1234)
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 288) #6, !dbg !1292
    #dbg_value(i32 289, !1225, !DIExpression(), !1234)
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 289) #6, !dbg !1292
    #dbg_value(i32 290, !1225, !DIExpression(), !1234)
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 290) #6, !dbg !1292
    #dbg_value(i32 291, !1225, !DIExpression(), !1234)
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 291) #6, !dbg !1292
    #dbg_value(i32 292, !1225, !DIExpression(), !1234)
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 292) #6, !dbg !1292
    #dbg_value(i32 293, !1225, !DIExpression(), !1234)
  call void @BtlChar_ClearFlag(ptr noundef %4, i32 noundef 286) #6, !dbg !1294
  %35 = call i32 @BtlAct_GetTechniqueAction(ptr noundef %4, i32 noundef 4) #6, !dbg !1295
    #dbg_value(i32 %35, !1226, !DIExpression(), !1234)
  call void @BtlAct_Request(ptr noundef %4, i32 noundef %35) #6, !dbg !1296
  call fastcc void @showCast() #7, !dbg !1297
  %36 = load i32, ptr @guest, align 4, !dbg !1298
  %37 = load i32, ptr @castTarget, align 4, !dbg !1299
  call void @Port_Dbg3(ptr noundef nonnull @.str.6, i32 noundef %36, i32 noundef %37, i32 noundef 4, i32 noundef %35) #6, !dbg !1300
  br label %38, !dbg !1301

38:                                               ; preds = %33, %34, %0
  ret void, !dbg !1302
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BulmaHide() local_unnamed_addr #0 !dbg !1303 {
  %1 = load i1, ptr @cameraOwned, align 4, !dbg !1304
  br i1 %1, label %2, label %3, !dbg !1306

2:                                                ; preds = %0
  tail call void @BtlFacade_ClearFixedCamera() #6, !dbg !1307
  store i1 false, ptr @cameraOwned, align 4, !dbg !1308
  br label %3, !dbg !1309

3:                                                ; preds = %0, %2
  tail call void @Port_RulesView(i32 noundef 0, i32 noundef -1, i32 noundef 0, i32 noundef 0, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef 0) #6, !dbg !1310
  ret void, !dbg !1311
}

; Function Attrs: noimplicitfloat
declare !dbg !1312 dso_local void @Port_RulesView(i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @BulmaRotating() local_unnamed_addr #3 !dbg !1317 {
  %1 = load i1, ptr @initialized, align 4, !dbg !1318
  %2 = load i32, ptr @rules, align 4, !dbg !1319
  %3 = and i32 %2, 2, !dbg !1319
  %4 = icmp ne i32 %3, 0, !dbg !1319
  %5 = select i1 %1, i1 %4, i1 false, !dbg !1319
  %6 = zext i1 %5 to i32, !dbg !1320
  ret i32 %6, !dbg !1321
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BulmaEnd() local_unnamed_addr #0 !dbg !1322 {
  %1 = load i1, ptr @cameraOwned, align 4, !dbg !1323
  br i1 %1, label %2, label %3, !dbg !1326

2:                                                ; preds = %0
  tail call void @BtlFacade_ClearFixedCamera() #6, !dbg !1327
  store i1 false, ptr @cameraOwned, align 4, !dbg !1328
  br label %3, !dbg !1329

3:                                                ; preds = %0, %2
  tail call void @Port_RulesView(i32 noundef 0, i32 noundef -1, i32 noundef 0, i32 noundef 0, ptr noundef nonnull @team, ptr noundef nonnull @names, ptr noundef nonnull @health, i32 noundef 0) #6, !dbg !1330
  store i32 0, ptr @count, align 4, !dbg !1331
  store i32 0, ptr @rules, align 4, !dbg !1332
  store i1 false, ptr @initialized, align 4, !dbg !1333
  store i32 0, ptr @eligible, align 4, !dbg !1334
  store i32 -1, ptr @castTarget, align 4, !dbg !1335
  store i32 -1, ptr @marked, align 4, !dbg !1336
  store i32 -1, ptr @guest, align 4, !dbg !1337
  store i32 0, ptr @castTicks, align 4, !dbg !1338
  ret void, !dbg !1339
}

; Function Attrs: noimplicitfloat
declare !dbg !1340 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1341 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1342 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1345 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1348 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1351 dso_local void @BtlFacade_SetFixedCamera(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1354 dso_local void @BtlFacade_ClearFixedCamera() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1355 dso_local void @Port_TeamShotPlace(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1358 dso_local void @Port_StoryCommitSampledRoot(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1361 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1365 dso_local i32 @BtlCtrl_UseTechnique(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1366 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1369 dso_local i32 @BtlAct_GetTechniqueAction(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1372 dso_local void @BtlAct_Request(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!83, !84, !85, !86, !87, !88, !89}
!llvm.ident = !{!90}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "castTicks", scope: !2, file: !7, line: 20, type: !31, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bulma-ref/src/menu/bulma_rules.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !12, !14, !19, !24, !29, !32, !34, !36, !38, !40, !42, !44, !0, !46, !51, !53, !55, !57, !59, !61, !63, !68, !70, !75, !77}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(scope: null, file: !7, line: 36, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "bulma-ref/src/menu/bulma_rules.c", directory: "/tmp")
!8 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !10)
!9 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!10 = !{!11}
!11 = !DISubrange(count: 12)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !7, line: 36, type: !8, isLocal: true, isDefinition: true)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !7, line: 69, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 368, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 46)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !7, line: 199, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 296, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 37)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !7, line: 205, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 336, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 42)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(name: "castHit", scope: !2, file: !7, line: 18, type: !31, isLocal: true, isDefinition: true)
!31 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(name: "judged", scope: !2, file: !7, line: 18, type: !31, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "eligible", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "rules", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "initialized", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "count", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "billTime", scope: !2, file: !7, line: 20, type: !31, isLocal: true, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "swapTime", scope: !2, file: !7, line: 20, type: !31, isLocal: true, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "team", scope: !2, file: !7, line: 20, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 512, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 16)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "names", scope: !2, file: !7, line: 20, type: !48, isLocal: true, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "health", scope: !2, file: !7, line: 20, type: !48, isLocal: true, isDefinition: true)
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "stamp", scope: !2, file: !7, line: 20, type: !31, isLocal: true, isDefinition: true)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "castTarget", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(name: "marked", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "guest", scope: !2, file: !7, line: 19, type: !31, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !7, line: 79, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 312, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 39)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "cameraOwned", scope: !2, file: !7, line: 140, type: !31, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !7, line: 175, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 328, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 41)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !7, line: 124, type: !21, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !7, line: 126, type: !65, isLocal: true, isDefinition: true)
!79 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!80 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!81 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!82 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!83 = !{i32 7, !"Dwarf Version", i32 4}
!84 = !{i32 2, !"Debug Info Version", i32 3}
!85 = !{i32 1, !"wchar_size", i32 2}
!86 = !{i32 8, !"PIC Level", i32 2}
!87 = !{i32 7, !"uwtable", i32 2}
!88 = !{i32 1, !"MaxTLSAlign", i32 65536}
!89 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!90 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!91 = distinct !DISubprogram(name: "__wrap_Port_ExtraSetup", scope: !7, file: !7, line: 29, type: !92, scopeLine: 29, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !94, keyInstructions: true)
!92 = !DISubroutineType(types: !93)
!93 = !{!31, !31, !31, !31, !31, !31, !31}
!94 = !{!95, !96, !97, !98, !99, !100, !101}
!95 = !DILocalVariable(name: "mode", arg: 1, scope: !91, file: !7, line: 29, type: !31)
!96 = !DILocalVariable(name: "a", arg: 2, scope: !91, file: !7, line: 29, type: !31)
!97 = !DILocalVariable(name: "b", arg: 3, scope: !91, file: !7, line: 29, type: !31)
!98 = !DILocalVariable(name: "split", arg: 4, scope: !91, file: !7, line: 29, type: !31)
!99 = !DILocalVariable(name: "replay", arg: 5, scope: !91, file: !7, line: 29, type: !31)
!100 = !DILocalVariable(name: "script", arg: 6, scope: !91, file: !7, line: 29, type: !31)
!101 = !DILocalVariable(name: "result", scope: !91, file: !7, line: 33, type: !31)
!102 = !DILocation(line: 0, scope: !91)
!103 = !DILocation(line: 30, column: 47, scope: !91, atomGroup: 5, atomRank: 1)
!104 = !DILocation(line: 30, column: 37, scope: !91, atomGroup: 4, atomRank: 1)
!105 = !DILocation(line: 30, column: 31, scope: !91, atomGroup: 3, atomRank: 1)
!106 = !DILocation(line: 30, column: 19, scope: !91, atomGroup: 2, atomRank: 1)
!107 = !DILocation(line: 30, column: 13, scope: !91, atomGroup: 1, atomRank: 1)
!108 = !DILocation(line: 31, column: 28, scope: !91, atomGroup: 8, atomRank: 1)
!109 = !DILocation(line: 31, column: 17, scope: !91, atomGroup: 7, atomRank: 1)
!110 = !DILocation(line: 31, column: 10, scope: !91, atomGroup: 6, atomRank: 1)
!111 = !DILocation(line: 27, column: 33, scope: !112, inlinedAt: !115)
!112 = distinct !DISubprogram(name: "publish", scope: !7, file: !7, line: 26, type: !113, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!113 = !DISubroutineType(types: !114)
!114 = !{null}
!115 = distinct !DILocation(line: 32, column: 5, scope: !91)
!116 = !DILocation(line: 27, column: 42, scope: !112, inlinedAt: !115)
!117 = !DILocation(line: 27, column: 5, scope: !112, inlinedAt: !115)
!118 = !DILocation(line: 33, column: 16, scope: !91, atomGroup: 9, atomRank: 2)
!119 = !DILocation(line: 34, column: 22, scope: !91, atomGroup: 11, atomRank: 1)
!120 = !DILocation(line: 34, column: 48, scope: !91)
!121 = !DILocation(line: 34, column: 48, scope: !91, atomGroup: 14, atomRank: 2)
!122 = !DILocation(line: 34, column: 65, scope: !91, atomGroup: 14, atomRank: 1)
!123 = !DILocation(line: 34, column: 69, scope: !91)
!124 = !DILocation(line: 34, column: 69, scope: !91, atomGroup: 15, atomRank: 2)
!125 = !DILocation(line: 34, column: 88, scope: !91, atomGroup: 15, atomRank: 1)
!126 = !DILocation(line: 35, column: 10, scope: !91)
!127 = !DILocation(line: 35, column: 10, scope: !91, atomGroup: 16, atomRank: 2)
!128 = !DILocation(line: 35, column: 32, scope: !91, atomGroup: 16, atomRank: 1)
!129 = !DILocation(line: 35, column: 36, scope: !91)
!130 = !DILocation(line: 35, column: 36, scope: !91, atomGroup: 17, atomRank: 2)
!131 = !DILocation(line: 35, column: 57, scope: !91, atomGroup: 17, atomRank: 1)
!132 = !DILocation(line: 35, column: 61, scope: !91)
!133 = !DILocation(line: 35, column: 60, scope: !91)
!134 = !DILocation(line: 35, column: 57, scope: !91, atomGroup: 10, atomRank: 2)
!135 = !DILocation(line: 34, column: 13, scope: !91, atomGroup: 10, atomRank: 1)
!136 = !DILocation(line: 36, column: 8, scope: !137, atomGroup: 18, atomRank: 1)
!137 = distinct !DILexicalBlock(scope: !91, file: !7, line: 36, column: 8)
!138 = !DILocation(line: 36, column: 23, scope: !137)
!139 = !DILocation(line: 36, column: 54, scope: !137)
!140 = !DILocation(line: 36, column: 83, scope: !137)
!141 = !DILocation(line: 36, column: 52, scope: !137)
!142 = !DILocation(line: 36, column: 87, scope: !137, atomGroup: 19, atomRank: 2)
!143 = !DILocation(line: 36, column: 22, scope: !137, atomGroup: 19, atomRank: 1)
!144 = !DILocation(line: 36, column: 17, scope: !137)
!145 = !DILocation(line: 34, column: 13, scope: !91, atomGroup: 86, atomRank: 1)
!146 = !DILocation(line: 37, column: 5, scope: !91, atomGroup: 21, atomRank: 1)
!147 = !DISubprogram(name: "__real_Port_ExtraSetup", scope: !7, file: !7, line: 21, type: !92, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!148 = !DISubprogram(name: "Port_NetActive", scope: !7, file: !7, line: 5, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!149 = !DISubroutineType(types: !150)
!150 = !{!31}
!151 = !DISubprogram(name: "Port_StoryActive", scope: !7, file: !7, line: 5, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!152 = !DISubprogram(name: "Port_ScenarioActive", scope: !7, file: !7, line: 6, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!153 = !DISubprogram(name: "Port_TagTourActive", scope: !7, file: !7, line: 6, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!154 = !DISubprogram(name: "Grand_Count", scope: !7, file: !7, line: 6, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!155 = !DISubprogram(name: "Port_Setting", scope: !7, file: !7, line: 5, type: !156, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!156 = !DISubroutineType(types: !157)
!157 = !{!31, !158, !31}
!158 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !159, size: 64)
!159 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!160 = distinct !DISubprogram(name: "__wrap_Port_FightExtras", scope: !7, file: !7, line: 39, type: !149, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !161, keyInstructions: true)
!161 = !{!162, !163}
!162 = !DILocalVariable(name: "extra", scope: !160, file: !7, line: 40, type: !31)
!163 = !DILocalVariable(name: "k", scope: !164, file: !7, line: 42, type: !31)
!164 = distinct !DILexicalBlock(scope: !165, file: !7, line: 41, column: 42)
!165 = distinct !DILexicalBlock(scope: !160, file: !7, line: 41, column: 8)
!166 = !DILocation(line: 40, column: 15, scope: !160, atomGroup: 1, atomRank: 2)
!167 = !DILocation(line: 0, scope: !160)
!168 = !DILocation(line: 41, column: 9, scope: !165)
!169 = !DILocation(line: 41, column: 14, scope: !165)
!170 = !DILocation(line: 41, column: 14, scope: !165, atomGroup: 2, atomRank: 2)
!171 = !DILocation(line: 41, column: 18, scope: !165, atomGroup: 2, atomRank: 1)
!172 = !DILocation(line: 0, scope: !164)
!173 = !DILocation(line: 42, column: 22, scope: !174, atomGroup: 87, atomRank: 1)
!174 = distinct !DILexicalBlock(scope: !164, file: !7, line: 42, column: 9)
!175 = !DILocation(line: 42, column: 9, scope: !164, atomGroup: 88, atomRank: 1)
!176 = !DILocation(line: 42, column: 30, scope: !174, atomGroup: 10, atomRank: 2)
!177 = !DILocation(line: 42, column: 22, scope: !174, atomGroup: 6, atomRank: 1)
!178 = !DILocation(line: 42, column: 9, scope: !164, atomGroup: 7, atomRank: 1)
!179 = distinct !{!179, !180, !181}
!180 = !DILocation(line: 42, column: 9, scope: !164)
!181 = !DILocation(line: 42, column: 70, scope: !164)
!182 = !DILocation(line: 42, column: 36, scope: !183)
!183 = distinct !DILexicalBlock(scope: !174, file: !7, line: 42, column: 36)
!184 = !DILocation(line: 42, column: 60, scope: !183, atomGroup: 8, atomRank: 2)
!185 = !DILocation(line: 42, column: 60, scope: !183, atomGroup: 8, atomRank: 1)
!186 = !DILocation(line: 43, column: 16, scope: !164, atomGroup: 12, atomRank: 2)
!187 = !DILocation(line: 43, column: 14, scope: !164, atomGroup: 12, atomRank: 1)
!188 = !DILocation(line: 44, column: 21, scope: !164, atomGroup: 13, atomRank: 2)
!189 = !DILocation(line: 44, column: 9, scope: !164, atomGroup: 13, atomRank: 1)
!190 = !DILocation(line: 47, column: 1, scope: !160, atomGroup: 15, atomRank: 1)
!191 = !DISubprogram(name: "__real_Port_FightExtras", scope: !7, file: !7, line: 21, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!192 = !DISubprogram(name: "__real_Port_FightTeam", scope: !7, file: !7, line: 22, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!193 = !DISubroutineType(types: !194)
!194 = !{!31, !31}
!195 = distinct !DISubprogram(name: "__wrap_Port_FightTeam", scope: !7, file: !7, line: 48, type: !193, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !196, keyInstructions: true)
!196 = !{!197}
!197 = !DILocalVariable(name: "k", arg: 1, scope: !195, file: !7, line: 48, type: !31)
!198 = !DILocation(line: 0, scope: !195)
!199 = !DILocation(line: 48, column: 41, scope: !195)
!200 = !DILocation(line: 48, column: 46, scope: !195, atomGroup: 2, atomRank: 2)
!201 = !DILocation(line: 48, column: 50, scope: !195, atomGroup: 2, atomRank: 1)
!202 = !DILocation(line: 48, column: 70, scope: !195)
!203 = !DILocation(line: 48, column: 41, scope: !195, atomGroup: 1, atomRank: 2)
!204 = !DILocation(line: 48, column: 34, scope: !195, atomGroup: 1, atomRank: 1)
!205 = distinct !DISubprogram(name: "__wrap_Port_FightChara", scope: !7, file: !7, line: 49, type: !193, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !206, keyInstructions: true)
!206 = !{!207}
!207 = !DILocalVariable(name: "k", arg: 1, scope: !205, file: !7, line: 49, type: !31)
!208 = !DILocation(line: 0, scope: !205)
!209 = !DILocation(line: 49, column: 42, scope: !205)
!210 = !DILocation(line: 49, column: 47, scope: !205, atomGroup: 2, atomRank: 2)
!211 = !DILocation(line: 49, column: 51, scope: !205, atomGroup: 2, atomRank: 1)
!212 = !DILocation(line: 49, column: 72, scope: !205)
!213 = !DILocation(line: 49, column: 42, scope: !205, atomGroup: 1, atomRank: 2)
!214 = !DILocation(line: 49, column: 35, scope: !205, atomGroup: 1, atomRank: 1)
!215 = !DISubprogram(name: "__real_Port_FightChara", scope: !7, file: !7, line: 22, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!216 = distinct !DISubprogram(name: "__wrap_Port_FightCostume", scope: !7, file: !7, line: 50, type: !193, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !217, keyInstructions: true)
!217 = !{!218}
!218 = !DILocalVariable(name: "k", arg: 1, scope: !216, file: !7, line: 50, type: !31)
!219 = !DILocation(line: 0, scope: !216)
!220 = !DILocation(line: 50, column: 44, scope: !216)
!221 = !DILocation(line: 50, column: 49, scope: !216, atomGroup: 2, atomRank: 2)
!222 = !DILocation(line: 50, column: 53, scope: !216, atomGroup: 2, atomRank: 1)
!223 = !DILocation(line: 50, column: 73, scope: !216)
!224 = !DILocation(line: 50, column: 44, scope: !216, atomGroup: 1, atomRank: 2)
!225 = !DILocation(line: 50, column: 37, scope: !216, atomGroup: 1, atomRank: 1)
!226 = !DISubprogram(name: "__real_Port_FightCostume", scope: !7, file: !7, line: 22, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!227 = distinct !DISubprogram(name: "__wrap_Port_FightLevel", scope: !7, file: !7, line: 51, type: !193, scopeLine: 51, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !228, keyInstructions: true)
!228 = !{!229}
!229 = !DILocalVariable(name: "k", arg: 1, scope: !227, file: !7, line: 51, type: !31)
!230 = !DILocation(line: 0, scope: !227)
!231 = !DILocation(line: 51, column: 42, scope: !227)
!232 = !DILocation(line: 51, column: 47, scope: !227, atomGroup: 2, atomRank: 2)
!233 = !DILocation(line: 51, column: 51, scope: !227, atomGroup: 2, atomRank: 1)
!234 = !DILocation(line: 51, column: 71, scope: !227)
!235 = !DILocation(line: 51, column: 42, scope: !227, atomGroup: 1, atomRank: 2)
!236 = !DILocation(line: 51, column: 35, scope: !227, atomGroup: 1, atomRank: 1)
!237 = !DISubprogram(name: "__real_Port_FightLevel", scope: !7, file: !7, line: 23, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = distinct !DISubprogram(name: "__wrap_Port_FightMember", scope: !7, file: !7, line: 52, type: !193, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !239, keyInstructions: true)
!239 = !{!240}
!240 = !DILocalVariable(name: "k", arg: 1, scope: !238, file: !7, line: 52, type: !31)
!241 = !DILocation(line: 0, scope: !238)
!242 = !DILocation(line: 52, column: 43, scope: !238)
!243 = !DILocation(line: 52, column: 48, scope: !238, atomGroup: 2, atomRank: 2)
!244 = !DILocation(line: 52, column: 52, scope: !238, atomGroup: 2, atomRank: 1)
!245 = !DILocation(line: 52, column: 73, scope: !238)
!246 = !DILocation(line: 52, column: 43, scope: !238, atomGroup: 1, atomRank: 2)
!247 = !DILocation(line: 52, column: 36, scope: !238, atomGroup: 1, atomRank: 1)
!248 = !DISubprogram(name: "__real_Port_FightMember", scope: !7, file: !7, line: 23, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!249 = distinct !DISubprogram(name: "BulmaGuest", scope: !7, file: !7, line: 53, type: !193, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !250, keyInstructions: true)
!250 = !{!251}
!251 = !DILocalVariable(name: "actor", arg: 1, scope: !249, file: !7, line: 53, type: !31)
!252 = !DILocation(line: 0, scope: !249)
!253 = !DILocation(line: 53, column: 34, scope: !249)
!254 = !DILocation(line: 53, column: 39, scope: !249, atomGroup: 2, atomRank: 2)
!255 = !DILocation(line: 53, column: 43, scope: !249, atomGroup: 2, atomRank: 1)
!256 = !DILocation(line: 53, column: 43, scope: !249, atomGroup: 1, atomRank: 2)
!257 = !DILocation(line: 53, column: 27, scope: !249, atomGroup: 1, atomRank: 1)
!258 = distinct !DISubprogram(name: "__wrap_Port_StoryTeam", scope: !7, file: !7, line: 54, type: !259, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !261, keyInstructions: true)
!259 = !DISubroutineType(types: !260)
!260 = !{!31, !31, !31}
!261 = !{!262, !263}
!262 = !DILocalVariable(name: "actor", arg: 1, scope: !258, file: !7, line: 54, type: !31)
!263 = !DILocalVariable(name: "original", arg: 2, scope: !258, file: !7, line: 54, type: !31)
!264 = !DILocation(line: 0, scope: !258)
!265 = !DILocation(line: 0, scope: !249, inlinedAt: !266)
!266 = distinct !DILocation(line: 55, column: 8, scope: !267)
!267 = distinct !DILexicalBlock(scope: !258, file: !7, line: 55, column: 8)
!268 = !DILocation(line: 53, column: 34, scope: !249, inlinedAt: !266)
!269 = !DILocation(line: 53, column: 39, scope: !249, inlinedAt: !266, atomGroup: 2, atomRank: 2)
!270 = !DILocation(line: 53, column: 43, scope: !249, inlinedAt: !266, atomGroup: 2, atomRank: 1)
!271 = !DILocation(line: 55, column: 8, scope: !267, atomGroup: 1, atomRank: 2)
!272 = !DILocation(line: 55, column: 8, scope: !267, atomGroup: 1, atomRank: 1)
!273 = !DILocation(line: 56, column: 8, scope: !274)
!274 = distinct !DILexicalBlock(scope: !258, file: !7, line: 56, column: 8)
!275 = !DILocation(line: 56, column: 20, scope: !274, atomGroup: 3, atomRank: 1)
!276 = !DILocation(line: 56, column: 51, scope: !274)
!277 = !DILocation(line: 56, column: 56, scope: !274)
!278 = !DILocation(line: 56, column: 56, scope: !274, atomGroup: 6, atomRank: 2)
!279 = !DILocation(line: 56, column: 47, scope: !274, atomGroup: 6, atomRank: 1)
!280 = !DILocation(line: 56, column: 67, scope: !274)
!281 = !DILocation(line: 56, column: 67, scope: !274, atomGroup: 7, atomRank: 2)
!282 = !DILocation(line: 56, column: 60, scope: !274, atomGroup: 7, atomRank: 1)
!283 = !DILocation(line: 57, column: 12, scope: !258, atomGroup: 8, atomRank: 2)
!284 = !DILocation(line: 57, column: 5, scope: !258, atomGroup: 8, atomRank: 1)
!285 = !DILocation(line: 58, column: 1, scope: !258, atomGroup: 9, atomRank: 1)
!286 = !DISubprogram(name: "__real_Port_StoryTeam", scope: !7, file: !7, line: 24, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!287 = distinct !DISubprogram(name: "BulmaGuestOpponent", scope: !7, file: !7, line: 59, type: !259, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !288, keyInstructions: true)
!288 = !{!289, !290}
!289 = !DILocalVariable(name: "a", arg: 1, scope: !287, file: !7, line: 59, type: !31)
!290 = !DILocalVariable(name: "b", arg: 2, scope: !287, file: !7, line: 59, type: !31)
!291 = !DILocation(line: 0, scope: !287)
!292 = !DILocation(line: 60, column: 15, scope: !287)
!293 = !DILocation(line: 60, column: 13, scope: !287, atomGroup: 2, atomRank: 2)
!294 = !DILocation(line: 60, column: 21, scope: !287, atomGroup: 2, atomRank: 1)
!295 = !DILocation(line: 60, column: 5, scope: !287, atomGroup: 1, atomRank: 1)
!296 = distinct !DISubprogram(name: "BulmaTechniqueDamage", scope: !7, file: !7, line: 62, type: !297, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !300, keyInstructions: true)
!297 = !DISubroutineType(types: !298)
!298 = !{!31, !299, !31, !31, !31}
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!300 = !{!301, !302, !303, !304, !305, !424, !425, !426}
!301 = !DILocalVariable(name: "victim", arg: 1, scope: !296, file: !7, line: 62, type: !299)
!302 = !DILocalVariable(name: "damage", arg: 2, scope: !296, file: !7, line: 62, type: !31)
!303 = !DILocalVariable(name: "flags", arg: 3, scope: !296, file: !7, line: 62, type: !31)
!304 = !DILocalVariable(name: "attacker", arg: 4, scope: !296, file: !7, line: 62, type: !31)
!305 = !DILocalVariable(name: "actor", scope: !296, file: !7, line: 63, type: !306)
!306 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !307, size: 32)
!307 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberChr", file: !308, line: 121, baseType: !309)
!308 = !DIFile(filename: "include/battle/btl_char_member.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!309 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberChr", file: !308, line: 97, size: 45056, elements: !310)
!310 = !{!311, !314, !315, !316, !317, !323, !324, !325, !326, !327, !369, !373, !383, !387, !403, !407, !408, !409, !413, !417, !418, !419, !420}
!311 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !309, file: !308, line: 98, baseType: !312, size: 32)
!312 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !313, line: 17, baseType: !31)
!313 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!314 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !309, file: !308, line: 99, baseType: !312, size: 32, offset: 32)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !309, file: !308, line: 100, baseType: !312, size: 32, offset: 64)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !309, file: !308, line: 101, baseType: !312, size: 32, offset: 96)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !309, file: !308, line: 102, baseType: !318, size: 19488, offset: 128)
!318 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 19488, elements: !321)
!319 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !313, line: 14, baseType: !320)
!320 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!321 = !{!322}
!322 = !DISubrange(count: 2436)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !309, file: !308, line: 103, baseType: !312, size: 32, offset: 19616)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !309, file: !308, line: 104, baseType: !312, size: 32, offset: 19648)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "unk99C", scope: !309, file: !308, line: 105, baseType: !312, size: 32, offset: 19680)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "switchTarget", scope: !309, file: !308, line: 106, baseType: !312, size: 32, offset: 19712)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !309, file: !308, line: 107, baseType: !328, size: 6560, offset: 19744)
!328 = !DICompositeType(tag: DW_TAG_array_type, baseType: !329, size: 6560, elements: !367)
!329 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMember", file: !308, line: 68, baseType: !330)
!330 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMember", file: !308, line: 58, size: 1312, elements: !331)
!331 = !{!332, !333, !334, !335, !339, !343, !344, !345, !363}
!332 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !330, file: !308, line: 59, baseType: !312, size: 32)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !330, file: !308, line: 60, baseType: !312, size: 32, offset: 32)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "present", scope: !330, file: !308, line: 61, baseType: !312, size: 32, offset: 64)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !330, file: !308, line: 62, baseType: !336, size: 224, offset: 96)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !312, size: 224, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 7)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !330, file: !308, line: 63, baseType: !340, size: 128, offset: 320)
!340 = !DICompositeType(tag: DW_TAG_array_type, baseType: !312, size: 128, elements: !341)
!341 = !{!342}
!342 = !DISubrange(count: 4)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !330, file: !308, line: 64, baseType: !312, size: 32, offset: 448)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !330, file: !308, line: 65, baseType: !312, size: 32, offset: 480)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "gauge", scope: !330, file: !308, line: 66, baseType: !346, size: 448, offset: 512)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberGauge", file: !308, line: 55, baseType: !347)
!347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberGauge", file: !308, line: 40, size: 448, elements: !348)
!348 = !{!349, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359, !360, !361, !362}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !347, file: !308, line: 41, baseType: !312, size: 32)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !347, file: !308, line: 42, baseType: !312, size: 32, offset: 32)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !347, file: !308, line: 43, baseType: !312, size: 32, offset: 64)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !347, file: !308, line: 44, baseType: !312, size: 32, offset: 96)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !347, file: !308, line: 45, baseType: !312, size: 32, offset: 128)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !347, file: !308, line: 46, baseType: !312, size: 32, offset: 160)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !347, file: !308, line: 47, baseType: !312, size: 32, offset: 192)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "maxPower", scope: !347, file: !308, line: 48, baseType: !312, size: 32, offset: 224)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !347, file: !308, line: 49, baseType: !312, size: 32, offset: 256)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !347, file: !308, line: 50, baseType: !312, size: 32, offset: 288)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !347, file: !308, line: 51, baseType: !312, size: 32, offset: 320)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !347, file: !308, line: 52, baseType: !312, size: 32, offset: 352)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !347, file: !308, line: 53, baseType: !312, size: 32, offset: 384)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "fused", scope: !347, file: !308, line: 54, baseType: !312, size: 32, offset: 416)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !330, file: !308, line: 67, baseType: !364, size: 352, offset: 960)
!364 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 352, elements: !365)
!365 = !{!366}
!366 = !DISubrange(count: 44)
!367 = !{!368}
!368 = !DISubrange(count: 5)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "unkCD8", scope: !309, file: !308, line: 108, baseType: !370, size: 832, offset: 26304)
!370 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 832, elements: !371)
!371 = !{!372}
!372 = !DISubrange(count: 104)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "combo", scope: !309, file: !308, line: 109, baseType: !374, size: 192, offset: 27136)
!374 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberCombo", file: !308, line: 78, baseType: !375)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberCombo", file: !308, line: 71, size: 192, elements: !376)
!376 = !{!377, !378, !379, !380, !381, !382}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !375, file: !308, line: 72, baseType: !312, size: 32)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !375, file: !308, line: 73, baseType: !312, size: 32, offset: 32)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !375, file: !308, line: 74, baseType: !312, size: 32, offset: 64)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "newHit", scope: !375, file: !308, line: 75, baseType: !312, size: 32, offset: 96)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "changed", scope: !375, file: !308, line: 76, baseType: !312, size: 32, offset: 128)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "drain", scope: !375, file: !308, line: 77, baseType: !312, size: 32, offset: 160)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "unkD58", scope: !309, file: !308, line: 110, baseType: !384, size: 480, offset: 27328)
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 480, elements: !385)
!385 = !{!386}
!386 = !DISubrange(count: 60)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "queue", scope: !309, file: !308, line: 111, baseType: !388, size: 384, offset: 27808)
!388 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMemberQueue", file: !308, line: 94, baseType: !389)
!389 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMemberQueue", file: !308, line: 81, size: 384, elements: !390)
!390 = !{!391, !392, !393, !394, !395, !396, !397, !398, !399, !400, !401, !402}
!391 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !389, file: !308, line: 82, baseType: !312, size: 32)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !389, file: !308, line: 83, baseType: !312, size: 32, offset: 32)
!393 = !DIDerivedType(tag: DW_TAG_member, name: "perHit", scope: !389, file: !308, line: 84, baseType: !312, size: 32, offset: 64)
!394 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !389, file: !308, line: 85, baseType: !312, size: 32, offset: 96)
!395 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !389, file: !308, line: 86, baseType: !312, size: 32, offset: 128)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !389, file: !308, line: 87, baseType: !312, size: 32, offset: 160)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealth", scope: !389, file: !308, line: 88, baseType: !312, size: 32, offset: 192)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "drainHealthStep", scope: !389, file: !308, line: 89, baseType: !312, size: 32, offset: 224)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !389, file: !308, line: 90, baseType: !312, size: 32, offset: 256)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "drainKi", scope: !389, file: !308, line: 91, baseType: !312, size: 32, offset: 288)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "drainKiStep", scope: !389, file: !308, line: 92, baseType: !312, size: 32, offset: 320)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "drainFrom", scope: !389, file: !308, line: 93, baseType: !312, size: 32, offset: 352)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "unkDC4", scope: !309, file: !308, line: 112, baseType: !404, size: 4320, offset: 28192)
!404 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 4320, elements: !405)
!405 = !{!406}
!406 = !DISubrange(count: 540)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE0", scope: !309, file: !308, line: 113, baseType: !312, size: 32, offset: 32512)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE4", scope: !309, file: !308, line: 114, baseType: !312, size: 32, offset: 32544)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "unkFE8", scope: !309, file: !308, line: 115, baseType: !410, size: 5072, offset: 32576)
!410 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 5072, elements: !411)
!411 = !{!412}
!412 = !DISubrange(count: 634)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "fxBits", scope: !309, file: !308, line: 116, baseType: !414, size: 72, offset: 37648)
!414 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 72, elements: !415)
!415 = !{!416}
!416 = !DISubrange(count: 9)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "prevFxBits", scope: !309, file: !308, line: 117, baseType: !414, size: 72, offset: 37720)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "unk1274", scope: !309, file: !308, line: 118, baseType: !370, size: 832, offset: 37792)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "unk12DC", scope: !309, file: !308, line: 119, baseType: !312, size: 32, offset: 38624)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "unk12E0", scope: !309, file: !308, line: 120, baseType: !421, size: 6400, offset: 38656)
!421 = !DICompositeType(tag: DW_TAG_array_type, baseType: !319, size: 6400, elements: !422)
!422 = !{!423}
!423 = !DISubrange(count: 800)
!424 = !DILocalVariable(name: "old", scope: !296, file: !7, line: 66, type: !31)
!425 = !DILocalVariable(name: "result", scope: !296, file: !7, line: 67, type: !31)
!426 = !DILocalVariable(name: "after", scope: !296, file: !7, line: 68, type: !31)
!427 = !DILocation(line: 0, scope: !296)
!428 = !DILocation(line: 63, column: 41, scope: !296, atomGroup: 1, atomRank: 2)
!429 = !DILocation(line: 0, scope: !249, inlinedAt: !430)
!430 = distinct !DILocation(line: 64, column: 9, scope: !431)
!431 = distinct !DILexicalBlock(scope: !296, file: !7, line: 64, column: 8)
!432 = !DILocation(line: 53, column: 34, scope: !249, inlinedAt: !430)
!433 = !DILocation(line: 53, column: 39, scope: !249, inlinedAt: !430, atomGroup: 2, atomRank: 2)
!434 = !DILocation(line: 53, column: 43, scope: !249, inlinedAt: !430, atomGroup: 2, atomRank: 1)
!435 = !DILocation(line: 64, column: 9, scope: !431, atomGroup: 2, atomRank: 2)
!436 = !DILocation(line: 64, column: 8, scope: !431, atomGroup: 2, atomRank: 1)
!437 = !DILocation(line: 64, column: 37, scope: !431, atomGroup: 3, atomRank: 2)
!438 = !DILocation(line: 64, column: 30, scope: !431, atomGroup: 3, atomRank: 1)
!439 = !DILocation(line: 65, column: 9, scope: !440)
!440 = distinct !DILexicalBlock(scope: !296, file: !7, line: 65, column: 8)
!441 = !DILocation(line: 65, column: 9, scope: !440, atomGroup: 4, atomRank: 2)
!442 = !DILocation(line: 65, column: 18, scope: !440, atomGroup: 4, atomRank: 1)
!443 = !DILocation(line: 65, column: 35, scope: !440)
!444 = !DILocation(line: 65, column: 41, scope: !440)
!445 = !DILocation(line: 65, column: 39, scope: !440, atomGroup: 6, atomRank: 2)
!446 = !DILocation(line: 65, column: 26, scope: !440, atomGroup: 6, atomRank: 1)
!447 = !DILocation(line: 66, column: 30, scope: !296)
!448 = !DILocation(line: 66, column: 13, scope: !296, atomGroup: 8, atomRank: 2)
!449 = !DILocation(line: 67, column: 16, scope: !296, atomGroup: 9, atomRank: 2)
!450 = !DILocation(line: 68, column: 50, scope: !296)
!451 = !DILocation(line: 68, column: 32, scope: !296)
!452 = !DILocation(line: 68, column: 15, scope: !296, atomGroup: 10, atomRank: 2)
!453 = !DILocation(line: 69, column: 13, scope: !454, atomGroup: 11, atomRank: 2)
!454 = distinct !DILexicalBlock(scope: !296, file: !7, line: 69, column: 8)
!455 = !DILocation(line: 69, column: 13, scope: !454, atomGroup: 11, atomRank: 1)
!456 = !DILocation(line: 69, column: 26, scope: !457, atomGroup: 12, atomRank: 1)
!457 = distinct !DILexicalBlock(scope: !454, file: !7, line: 69, column: 18)
!458 = !DILocation(line: 69, column: 87, scope: !457)
!459 = !DILocation(line: 69, column: 108, scope: !457)
!460 = !DILocation(line: 69, column: 29, scope: !457)
!461 = !DILocation(line: 69, column: 115, scope: !457)
!462 = !DILocation(line: 71, column: 1, scope: !296, atomGroup: 14, atomRank: 1)
!463 = !DISubprogram(name: "BtlMember_Damage", scope: !308, file: !308, line: 210, type: !464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!464 = !DISubroutineType(types: !465)
!465 = !{!312, !466, !312, !312}
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !307, size: 64)
!467 = !DISubprogram(name: "BtlCharApi_GetHp", scope: !7, file: !7, line: 7, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!468 = !DISubprogram(name: "Port_FighterObjId", scope: !7, file: !7, line: 7, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!469 = !DISubprogram(name: "Port_Dbg3", scope: !7, file: !7, line: 15, type: !470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!470 = !DISubroutineType(types: !471)
!471 = !{null, !158, !31, !31, !31, !31}
!472 = distinct !DISubprogram(name: "__wrap_Port_IsEnemy", scope: !7, file: !7, line: 72, type: !259, scopeLine: 72, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !473, keyInstructions: true)
!473 = !{!474, !475}
!474 = !DILocalVariable(name: "a", arg: 1, scope: !472, file: !7, line: 72, type: !31)
!475 = !DILocalVariable(name: "b", arg: 2, scope: !472, file: !7, line: 72, type: !31)
!476 = !DILocation(line: 0, scope: !472)
!477 = !DILocation(line: 0, scope: !249, inlinedAt: !478)
!478 = distinct !DILocation(line: 73, column: 8, scope: !479)
!479 = distinct !DILexicalBlock(scope: !472, file: !7, line: 73, column: 8)
!480 = !DILocation(line: 53, column: 34, scope: !249, inlinedAt: !478)
!481 = !DILocation(line: 53, column: 39, scope: !249, inlinedAt: !478, atomGroup: 2, atomRank: 2)
!482 = !DILocation(line: 53, column: 43, scope: !249, inlinedAt: !478, atomGroup: 2, atomRank: 1)
!483 = !DILocation(line: 0, scope: !249, inlinedAt: !484)
!484 = distinct !DILocation(line: 73, column: 23, scope: !479)
!485 = !DILocation(line: 73, column: 21, scope: !479, atomGroup: 1, atomRank: 1)
!486 = !DILocation(line: 0, scope: !287, inlinedAt: !487)
!487 = distinct !DILocation(line: 73, column: 44, scope: !479)
!488 = !DILocation(line: 60, column: 21, scope: !287, inlinedAt: !487, atomGroup: 2, atomRank: 1)
!489 = !DILocation(line: 73, column: 37, scope: !479, atomGroup: 3, atomRank: 1)
!490 = !DILocation(line: 74, column: 12, scope: !472, atomGroup: 4, atomRank: 2)
!491 = !DILocation(line: 74, column: 5, scope: !472, atomGroup: 4, atomRank: 1)
!492 = !DILocation(line: 75, column: 1, scope: !472, atomGroup: 5, atomRank: 1)
!493 = !DISubprogram(name: "__real_Port_IsEnemy", scope: !7, file: !7, line: 24, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!494 = distinct !DISubprogram(name: "__wrap_Port_StoryAttackContact", scope: !7, file: !7, line: 85, type: !495, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !497, keyInstructions: true)
!495 = !DISubroutineType(types: !496)
!496 = !{null, !31, !31, !31}
!497 = !{!498, !499, !500}
!498 = !DILocalVariable(name: "by", arg: 1, scope: !494, file: !7, line: 85, type: !31)
!499 = !DILocalVariable(name: "to", arg: 2, scope: !494, file: !7, line: 85, type: !31)
!500 = !DILocalVariable(name: "kind", arg: 3, scope: !494, file: !7, line: 85, type: !31)
!501 = !DILocation(line: 0, scope: !494)
!502 = !DILocation(line: 86, column: 5, scope: !494)
!503 = !DILocation(line: 87, column: 5, scope: !494)
!504 = !DILocation(line: 88, column: 1, scope: !494, atomGroup: 1, atomRank: 1)
!505 = distinct !DISubprogram(name: "transfer", scope: !7, file: !7, line: 76, type: !506, scopeLine: 76, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !508, keyInstructions: true)
!506 = !DISubroutineType(types: !507)
!507 = !{null, !31, !31}
!508 = !{!509, !510}
!509 = !DILocalVariable(name: "by", arg: 1, scope: !505, file: !7, line: 76, type: !31)
!510 = !DILocalVariable(name: "to", arg: 2, scope: !505, file: !7, line: 76, type: !31)
!511 = !DILocation(line: 0, scope: !505)
!512 = !DILocation(line: 77, column: 9, scope: !513)
!513 = distinct !DILexicalBlock(scope: !505, file: !7, line: 77, column: 8)
!514 = !DILocation(line: 77, column: 14, scope: !513)
!515 = !DILocation(line: 77, column: 14, scope: !513, atomGroup: 1, atomRank: 2)
!516 = !DILocation(line: 77, column: 18, scope: !513, atomGroup: 1, atomRank: 1)
!517 = !DILocation(line: 77, column: 62, scope: !513)
!518 = !DILocation(line: 77, column: 61, scope: !513, atomGroup: 5, atomRank: 2)
!519 = !DILocation(line: 77, column: 68, scope: !513, atomGroup: 5, atomRank: 1)
!520 = !DILocation(line: 77, column: 71, scope: !513)
!521 = !DILocation(line: 77, column: 77, scope: !513, atomGroup: 6, atomRank: 2)
!522 = !DILocation(line: 77, column: 82, scope: !513, atomGroup: 6, atomRank: 1)
!523 = !DILocation(line: 77, column: 116, scope: !513)
!524 = !DILocation(line: 77, column: 126, scope: !513)
!525 = !DILocation(line: 77, column: 124, scope: !513, atomGroup: 10, atomRank: 2)
!526 = !DILocation(line: 77, column: 113, scope: !513, atomGroup: 10, atomRank: 1)
!527 = !DILocation(line: 78, column: 15, scope: !528, atomGroup: 11, atomRank: 1)
!528 = distinct !DILexicalBlock(scope: !513, file: !7, line: 77, column: 135)
!529 = !DILocation(line: 79, column: 66, scope: !528)
!530 = !DILocation(line: 79, column: 75, scope: !528)
!531 = !DILocation(line: 79, column: 9, scope: !528)
!532 = !DILocation(line: 27, column: 20, scope: !112, inlinedAt: !533)
!533 = distinct !DILocation(line: 80, column: 9, scope: !528)
!534 = !DILocation(line: 27, column: 26, scope: !112, inlinedAt: !533)
!535 = !DILocation(line: 27, column: 33, scope: !112, inlinedAt: !533)
!536 = !DILocation(line: 27, column: 42, scope: !112, inlinedAt: !533)
!537 = !DILocation(line: 27, column: 69, scope: !112, inlinedAt: !533)
!538 = !DILocation(line: 27, column: 5, scope: !112, inlinedAt: !533)
!539 = !DILocation(line: 81, column: 5, scope: !528)
!540 = !DILocation(line: 82, column: 1, scope: !505, atomGroup: 12, atomRank: 1)
!541 = !DISubprogram(name: "__real_Port_StoryAttackContact", scope: !7, file: !7, line: 83, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = distinct !DISubprogram(name: "__wrap_Port_BeamLog", scope: !7, file: !7, line: 89, type: !495, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !543, keyInstructions: true)
!543 = !{!544, !545, !546}
!544 = !DILocalVariable(name: "owner", arg: 1, scope: !542, file: !7, line: 89, type: !31)
!545 = !DILocalVariable(name: "victim", arg: 2, scope: !542, file: !7, line: 89, type: !31)
!546 = !DILocalVariable(name: "primary", arg: 3, scope: !542, file: !7, line: 89, type: !31)
!547 = !DILocation(line: 0, scope: !542)
!548 = !DILocation(line: 91, column: 5, scope: !542)
!549 = !DILocation(line: 92, column: 1, scope: !542, atomGroup: 1, atomRank: 1)
!550 = !DISubprogram(name: "__real_Port_BeamLog", scope: !7, file: !7, line: 83, type: !495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = distinct !DISubprogram(name: "BulmaCombatContact", scope: !7, file: !7, line: 93, type: !506, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !552, keyInstructions: true)
!552 = !{!553, !554}
!553 = !DILocalVariable(name: "by", arg: 1, scope: !551, file: !7, line: 93, type: !31)
!554 = !DILocalVariable(name: "to", arg: 2, scope: !551, file: !7, line: 93, type: !31)
!555 = !DILocation(line: 0, scope: !551)
!556 = !DILocation(line: 93, column: 40, scope: !551)
!557 = !DILocation(line: 93, column: 56, scope: !551, atomGroup: 1, atomRank: 1)
!558 = distinct !DISubprogram(name: "__wrap_Port_ReviveCpuHold", scope: !7, file: !7, line: 95, type: !193, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !559, keyInstructions: true)
!559 = !{!560}
!560 = !DILocalVariable(name: "i", arg: 1, scope: !558, file: !7, line: 95, type: !31)
!561 = !DILocation(line: 0, scope: !558)
!562 = !DILocation(line: 0, scope: !249, inlinedAt: !563)
!563 = distinct !DILocation(line: 95, column: 45, scope: !558)
!564 = !DILocation(line: 53, column: 34, scope: !249, inlinedAt: !563)
!565 = !DILocation(line: 53, column: 39, scope: !249, inlinedAt: !563, atomGroup: 2, atomRank: 2)
!566 = !DILocation(line: 53, column: 43, scope: !249, inlinedAt: !563, atomGroup: 2, atomRank: 1)
!567 = !DILocation(line: 95, column: 45, scope: !558, atomGroup: 2, atomRank: 2)
!568 = !DILocation(line: 95, column: 59, scope: !558, atomGroup: 2, atomRank: 1)
!569 = !DILocation(line: 95, column: 62, scope: !558)
!570 = !DILocation(line: 95, column: 59, scope: !558)
!571 = !DILocation(line: 95, column: 59, scope: !558, atomGroup: 1, atomRank: 2)
!572 = !DILocation(line: 95, column: 38, scope: !558, atomGroup: 1, atomRank: 1)
!573 = !DISubprogram(name: "__real_Port_ReviveCpuHold", scope: !7, file: !7, line: 84, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!574 = distinct !DISubprogram(name: "__wrap_BtlCtrl_UseTechnique", scope: !7, file: !7, line: 96, type: !259, scopeLine: 96, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !575, keyInstructions: true)
!575 = !{!576, !577}
!576 = !DILocalVariable(name: "i", arg: 1, scope: !574, file: !7, line: 96, type: !31)
!577 = !DILocalVariable(name: "slot", arg: 2, scope: !574, file: !7, line: 96, type: !31)
!578 = !DILocation(line: 0, scope: !574)
!579 = !DILocation(line: 0, scope: !249, inlinedAt: !580)
!580 = distinct !DILocation(line: 97, column: 8, scope: !581)
!581 = distinct !DILexicalBlock(scope: !574, file: !7, line: 97, column: 8)
!582 = !DILocation(line: 53, column: 34, scope: !249, inlinedAt: !580)
!583 = !DILocation(line: 53, column: 39, scope: !249, inlinedAt: !580, atomGroup: 2, atomRank: 2)
!584 = !DILocation(line: 53, column: 43, scope: !249, inlinedAt: !580, atomGroup: 2, atomRank: 1)
!585 = !DILocation(line: 97, column: 8, scope: !581, atomGroup: 1, atomRank: 2)
!586 = !DILocation(line: 97, column: 22, scope: !581, atomGroup: 1, atomRank: 1)
!587 = !DILocation(line: 97, column: 27, scope: !581)
!588 = !DILocation(line: 97, column: 36, scope: !581, atomGroup: 2, atomRank: 2)
!589 = !DILocation(line: 97, column: 42, scope: !581, atomGroup: 2, atomRank: 1)
!590 = !DILocation(line: 98, column: 12, scope: !574, atomGroup: 5, atomRank: 2)
!591 = !DILocation(line: 98, column: 5, scope: !574, atomGroup: 5, atomRank: 1)
!592 = !DILocation(line: 99, column: 1, scope: !574, atomGroup: 6, atomRank: 1)
!593 = !DISubprogram(name: "__real_BtlCtrl_UseTechnique", scope: !7, file: !7, line: 84, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!594 = distinct !DISubprogram(name: "BulmaTick", scope: !7, file: !7, line: 177, type: !113, scopeLine: 177, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !595, keyInstructions: true)
!595 = !{!596, !599, !600, !601, !607, !608, !609, !610, !612, !619, !621, !622, !626, !627, !629, !630, !631, !632}
!596 = !DILocalVariable(name: "i", scope: !597, file: !7, line: 182, type: !31)
!597 = distinct !DILexicalBlock(scope: !598, file: !7, line: 179, column: 21)
!598 = distinct !DILexicalBlock(scope: !594, file: !7, line: 179, column: 8)
!599 = !DILocalVariable(name: "alive", scope: !594, file: !7, line: 191, type: !31)
!600 = !DILocalVariable(name: "i", scope: !594, file: !7, line: 192, type: !31)
!601 = !DILocalVariable(name: "__r2l7", scope: !602, file: !7, line: 199, type: !31)
!602 = distinct !DILexicalBlock(scope: !603, file: !7, line: 199, column: 74)
!603 = distinct !DILexicalBlock(scope: !604, file: !7, line: 199, column: 54)
!604 = distinct !DILexicalBlock(scope: !605, file: !7, line: 199, column: 12)
!605 = distinct !DILexicalBlock(scope: !606, file: !7, line: 198, column: 16)
!606 = distinct !DILexicalBlock(scope: !594, file: !7, line: 198, column: 8)
!607 = !DILocalVariable(name: "__r2l8", scope: !602, file: !7, line: 199, type: !31)
!608 = !DILocalVariable(name: "__r2l9", scope: !602, file: !7, line: 199, type: !31)
!609 = !DILocalVariable(name: "__r2l10", scope: !602, file: !7, line: 199, type: !31)
!610 = !DILocalVariable(name: "__r2l11", scope: !602, file: !7, line: 199, type: !611)
!611 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!612 = !DILocalVariable(name: "damage", scope: !613, file: !7, line: 202, type: !31)
!613 = distinct !DILexicalBlock(scope: !614, file: !7, line: 201, column: 159)
!614 = distinct !DILexicalBlock(scope: !615, file: !7, line: 201, column: 108)
!615 = distinct !DILexicalBlock(scope: !616, file: !7, line: 201, column: 26)
!616 = distinct !DILexicalBlock(scope: !617, file: !7, line: 201, column: 16)
!617 = distinct !DILexicalBlock(scope: !618, file: !7, line: 200, column: 34)
!618 = distinct !DILexicalBlock(scope: !605, file: !7, line: 200, column: 12)
!619 = !DILocalVariable(name: "__r2l12", scope: !620, file: !7, line: 202, type: !466)
!620 = distinct !DILexicalBlock(scope: !613, file: !7, line: 202, column: 29)
!621 = !DILocalVariable(name: "before", scope: !613, file: !7, line: 203, type: !31)
!622 = !DILocalVariable(name: "__r2l13", scope: !623, file: !7, line: 204, type: !31)
!623 = distinct !DILexicalBlock(scope: !624, file: !7, line: 204, column: 31)
!624 = distinct !DILexicalBlock(scope: !625, file: !7, line: 204, column: 29)
!625 = distinct !DILexicalBlock(scope: !613, file: !7, line: 204, column: 20)
!626 = !DILocalVariable(name: "__r2l14", scope: !623, file: !7, line: 204, type: !466)
!627 = !DILocalVariable(name: "__r2l15", scope: !628, file: !7, line: 205, type: !31)
!628 = distinct !DILexicalBlock(scope: !613, file: !7, line: 205, column: 18)
!629 = !DILocalVariable(name: "__r2l16", scope: !628, file: !7, line: 205, type: !31)
!630 = !DILocalVariable(name: "__r2l17", scope: !628, file: !7, line: 205, type: !31)
!631 = !DILocalVariable(name: "__r2l18", scope: !628, file: !7, line: 205, type: !31)
!632 = !DILocalVariable(name: "__r2l19", scope: !628, file: !7, line: 205, type: !611)
!633 = distinct !DIAssignID()
!634 = !DILocalVariable(name: "left", scope: !635, file: !7, line: 108, type: !48)
!635 = distinct !DISubprogram(name: "rotate", scope: !7, file: !7, line: 105, type: !113, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !636, keyInstructions: true)
!636 = !{!634, !637, !638, !639, !640, !641, !642, !643, !644, !647, !648, !650, !659, !662, !663, !664, !668, !670, !671, !672, !673, !674}
!637 = !DILocalVariable(name: "right", scope: !635, file: !7, line: 108, type: !48)
!638 = !DILocalVariable(name: "nl", scope: !635, file: !7, line: 108, type: !31)
!639 = !DILocalVariable(name: "nr", scope: !635, file: !7, line: 108, type: !31)
!640 = !DILocalVariable(name: "slot", scope: !635, file: !7, line: 109, type: !31)
!641 = !DILocalVariable(name: "a", scope: !635, file: !7, line: 111, type: !31)
!642 = !DILocalVariable(name: "b", scope: !635, file: !7, line: 111, type: !31)
!643 = !DILocalVariable(name: "i", scope: !635, file: !7, line: 113, type: !31)
!644 = !DILocalVariable(name: "old", scope: !645, file: !7, line: 114, type: !31)
!645 = distinct !DILexicalBlock(scope: !646, file: !7, line: 113, column: 29)
!646 = distinct !DILexicalBlock(scope: !635, file: !7, line: 113, column: 5)
!647 = !DILocalVariable(name: "target", scope: !645, file: !7, line: 117, type: !31)
!648 = !DILocalVariable(name: "near", scope: !645, file: !7, line: 117, type: !649)
!649 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!650 = !DILocalVariable(name: "here", scope: !645, file: !7, line: 118, type: !651)
!651 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !652, line: 13, baseType: !653)
!652 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !652, line: 8, size: 128, elements: !654)
!654 = !{!655, !656, !657, !658}
!655 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !653, file: !652, line: 9, baseType: !649, size: 32)
!656 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !653, file: !652, line: 10, baseType: !649, size: 32, offset: 32)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !653, file: !652, line: 11, baseType: !649, size: 32, offset: 64)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !653, file: !652, line: 12, baseType: !649, size: 32, offset: 96)
!659 = !DILocalVariable(name: "__r2l1", scope: !660, file: !7, line: 118, type: !661)
!660 = distinct !DILexicalBlock(scope: !645, file: !7, line: 118, column: 20)
!661 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !651, size: 64)
!662 = !DILocalVariable(name: "__r2l2", scope: !660, file: !7, line: 118, type: !31)
!663 = !DILocalVariable(name: "j", scope: !645, file: !7, line: 119, type: !31)
!664 = !DILocalVariable(name: "at", scope: !665, file: !7, line: 120, type: !651)
!665 = distinct !DILexicalBlock(scope: !666, file: !7, line: 119, column: 100)
!666 = distinct !DILexicalBlock(scope: !667, file: !7, line: 119, column: 36)
!667 = distinct !DILexicalBlock(scope: !645, file: !7, line: 119, column: 9)
!668 = !DILocalVariable(name: "__r2l3", scope: !669, file: !7, line: 120, type: !661)
!669 = distinct !DILexicalBlock(scope: !665, file: !7, line: 120, column: 22)
!670 = !DILocalVariable(name: "__r2l4", scope: !669, file: !7, line: 120, type: !31)
!671 = !DILocalVariable(name: "x", scope: !665, file: !7, line: 121, type: !649)
!672 = !DILocalVariable(name: "y", scope: !665, file: !7, line: 121, type: !649)
!673 = !DILocalVariable(name: "z", scope: !665, file: !7, line: 121, type: !649)
!674 = !DILocalVariable(name: "dist", scope: !665, file: !7, line: 121, type: !649)
!675 = !DILocation(line: 0, scope: !635, inlinedAt: !676)
!676 = distinct !DILocation(line: 211, column: 36, scope: !677)
!677 = distinct !DILexicalBlock(scope: !678, file: !7, line: 211, column: 35)
!678 = distinct !DILexicalBlock(scope: !594, file: !7, line: 211, column: 8)
!679 = distinct !DIAssignID()
!680 = distinct !DIAssignID()
!681 = !DILocation(line: 0, scope: !645, inlinedAt: !676)
!682 = distinct !DIAssignID()
!683 = distinct !DIAssignID()
!684 = !DILocation(line: 178, column: 9, scope: !685)
!685 = distinct !DILexicalBlock(scope: !594, file: !7, line: 178, column: 8)
!686 = !DILocation(line: 178, column: 9, scope: !685, atomGroup: 1, atomRank: 2)
!687 = !DILocation(line: 178, column: 14, scope: !685, atomGroup: 1, atomRank: 1)
!688 = !DILocation(line: 179, column: 9, scope: !598)
!689 = !DILocation(line: 179, column: 8, scope: !598, atomGroup: 4, atomRank: 1)
!690 = !DILocation(line: 192, column: 19, scope: !691)
!691 = distinct !DILexicalBlock(scope: !594, file: !7, line: 192, column: 5)
!692 = !DILocation(line: 180, column: 15, scope: !597)
!693 = !DILocation(line: 180, column: 35, scope: !597)
!694 = !DILocation(line: 180, column: 40, scope: !597)
!695 = !DILocation(line: 180, column: 33, scope: !597, atomGroup: 5, atomRank: 2)
!696 = !DILocation(line: 180, column: 14, scope: !597, atomGroup: 5, atomRank: 1)
!697 = !DILocation(line: 181, column: 19, scope: !698, atomGroup: 6, atomRank: 1)
!698 = distinct !DILexicalBlock(scope: !597, file: !7, line: 181, column: 12)
!699 = !DILocation(line: 0, scope: !597)
!700 = !DILocation(line: 183, column: 20, scope: !701, atomGroup: 122, atomRank: 1)
!701 = distinct !DILexicalBlock(scope: !702, file: !7, line: 182, column: 33)
!702 = distinct !DILexicalBlock(scope: !597, file: !7, line: 182, column: 9)
!703 = !DILocation(line: 185, column: 42, scope: !701)
!704 = !DILocation(line: 185, column: 22, scope: !701, atomGroup: 124, atomRank: 2)
!705 = !DILocation(line: 185, column: 21, scope: !701, atomGroup: 124, atomRank: 1)
!706 = !DILocation(line: 182, column: 23, scope: !702)
!707 = !DILocation(line: 182, column: 22, scope: !702, atomGroup: 126, atomRank: 1)
!708 = !DILocation(line: 182, column: 9, scope: !597, atomGroup: 127, atomRank: 1)
!709 = !DILocation(line: 181, column: 36, scope: !710, atomGroup: 8, atomRank: 1)
!710 = distinct !DILexicalBlock(scope: !698, file: !7, line: 181, column: 30)
!711 = !DILocation(line: 181, column: 44, scope: !710, atomGroup: 9, atomRank: 1)
!712 = !DILocation(line: 27, column: 26, scope: !112, inlinedAt: !713)
!713 = distinct !DILocation(line: 181, column: 47, scope: !710)
!714 = !DILocation(line: 27, column: 33, scope: !112, inlinedAt: !713)
!715 = !DILocation(line: 27, column: 42, scope: !112, inlinedAt: !713)
!716 = !DILocation(line: 27, column: 5, scope: !112, inlinedAt: !713)
!717 = !DILocation(line: 181, column: 57, scope: !710, atomGroup: 10, atomRank: 1)
!718 = !DILocation(line: 183, column: 27, scope: !701)
!719 = !DILocation(line: 183, column: 13, scope: !701)
!720 = !DILocation(line: 183, column: 20, scope: !701, atomGroup: 14, atomRank: 1)
!721 = !DILocation(line: 184, column: 25, scope: !722, atomGroup: 16, atomRank: 1)
!722 = distinct !DILexicalBlock(scope: !701, file: !7, line: 184, column: 16)
!723 = !DILocation(line: 183, column: 21, scope: !701, atomGroup: 15, atomRank: 1)
!724 = !DILocation(line: 185, column: 22, scope: !701, atomGroup: 21, atomRank: 2)
!725 = !DILocation(line: 185, column: 13, scope: !701)
!726 = !DILocation(line: 185, column: 21, scope: !701, atomGroup: 21, atomRank: 1)
!727 = !DILocation(line: 182, column: 30, scope: !702, atomGroup: 22, atomRank: 2)
!728 = !DILocation(line: 182, column: 22, scope: !702, atomGroup: 12, atomRank: 1)
!729 = !DILocation(line: 182, column: 9, scope: !597, atomGroup: 13, atomRank: 1)
!730 = distinct !{!730, !731, !732, !733}
!731 = !DILocation(line: 182, column: 9, scope: !597)
!732 = !DILocation(line: 186, column: 9, scope: !597)
!733 = !{!"llvm.loop.peeled.count", i32 2}
!734 = !DILocation(line: 187, column: 17, scope: !735, atomGroup: 24, atomRank: 2)
!735 = distinct !DILexicalBlock(scope: !597, file: !7, line: 187, column: 12)
!736 = !DILocation(line: 187, column: 17, scope: !735, atomGroup: 24, atomRank: 1)
!737 = !DILocation(line: 187, column: 25, scope: !735)
!738 = !DILocation(line: 187, column: 25, scope: !735, atomGroup: 25, atomRank: 2)
!739 = !DILocation(line: 187, column: 25, scope: !735, atomGroup: 25, atomRank: 1)
!740 = !DILocation(line: 187, column: 20, scope: !735)
!741 = !DILocation(line: 188, column: 12, scope: !742)
!742 = distinct !DILexicalBlock(scope: !597, file: !7, line: 188, column: 12)
!743 = !DILocation(line: 188, column: 17, scope: !742, atomGroup: 26, atomRank: 2)
!744 = !DILocation(line: 188, column: 17, scope: !742, atomGroup: 26, atomRank: 1)
!745 = !DILocation(line: 188, column: 25, scope: !742)
!746 = !DILocation(line: 188, column: 25, scope: !742, atomGroup: 27, atomRank: 2)
!747 = !DILocation(line: 188, column: 25, scope: !742, atomGroup: 27, atomRank: 1)
!748 = !DILocation(line: 188, column: 20, scope: !742)
!749 = !DILocation(line: 189, column: 20, scope: !597, atomGroup: 28, atomRank: 1)
!750 = !DILocation(line: 189, column: 31, scope: !597, atomGroup: 29, atomRank: 1)
!751 = !DILocation(line: 189, column: 44, scope: !597, atomGroup: 30, atomRank: 1)
!752 = !DILocation(line: 189, column: 54, scope: !597, atomGroup: 31, atomRank: 1)
!753 = !DILocation(line: 184, column: 43, scope: !754, atomGroup: 18, atomRank: 1)
!754 = distinct !DILexicalBlock(scope: !722, file: !7, line: 184, column: 37)
!755 = !DILocation(line: 184, column: 51, scope: !754, atomGroup: 19, atomRank: 1)
!756 = !DILocation(line: 27, column: 26, scope: !112, inlinedAt: !757)
!757 = distinct !DILocation(line: 184, column: 54, scope: !754)
!758 = !DILocation(line: 27, column: 33, scope: !112, inlinedAt: !757)
!759 = !DILocation(line: 27, column: 42, scope: !112, inlinedAt: !757)
!760 = !DILocation(line: 27, column: 5, scope: !112, inlinedAt: !757)
!761 = !DILocation(line: 0, scope: !594)
!762 = !DILocation(line: 192, column: 18, scope: !691, atomGroup: 119, atomRank: 1)
!763 = !DILocation(line: 192, column: 5, scope: !594, atomGroup: 120, atomRank: 1)
!764 = !DILocation(line: 193, column: 36, scope: !765)
!765 = distinct !DILexicalBlock(scope: !691, file: !7, line: 192, column: 29)
!766 = !DILocation(line: 193, column: 19, scope: !765, atomGroup: 36, atomRank: 2)
!767 = !DILocation(line: 193, column: 9, scope: !765)
!768 = !DILocation(line: 193, column: 18, scope: !765, atomGroup: 36, atomRank: 1)
!769 = !DILocation(line: 194, column: 21, scope: !770, atomGroup: 37, atomRank: 2)
!770 = distinct !DILexicalBlock(scope: !765, file: !7, line: 194, column: 12)
!771 = !DILocation(line: 194, column: 23, scope: !770, atomGroup: 37, atomRank: 1)
!772 = !DILocation(line: 194, column: 26, scope: !770)
!773 = !DILocation(line: 194, column: 26, scope: !770, atomGroup: 38, atomRank: 2)
!774 = !DILocation(line: 194, column: 23, scope: !770, atomGroup: 38, atomRank: 1)
!775 = !DILocation(line: 194, column: 64, scope: !770)
!776 = !DILocation(line: 194, column: 62, scope: !770)
!777 = !DILocation(line: 194, column: 59, scope: !770, atomGroup: 39, atomRank: 2)
!778 = !DILocation(line: 194, column: 54, scope: !770)
!779 = !DILocation(line: 192, column: 26, scope: !691, atomGroup: 40, atomRank: 2)
!780 = !DILocation(line: 192, column: 18, scope: !691, atomGroup: 34, atomRank: 1)
!781 = !DILocation(line: 192, column: 5, scope: !594, atomGroup: 35, atomRank: 1)
!782 = distinct !{!782, !783, !784}
!783 = !DILocation(line: 192, column: 5, scope: !594)
!784 = !DILocation(line: 195, column: 5, scope: !594)
!785 = !DILocation(line: 196, column: 13, scope: !786, atomGroup: 42, atomRank: 2)
!786 = distinct !DILexicalBlock(scope: !594, file: !7, line: 196, column: 8)
!787 = !DILocation(line: 102, column: 18, scope: !788, inlinedAt: !794, atomGroup: 89, atomRank: 1)
!788 = distinct !DILexicalBlock(scope: !789, file: !7, line: 102, column: 5)
!789 = distinct !DISubprogram(name: "pickMark", scope: !7, file: !7, line: 100, type: !149, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !790, keyInstructions: true)
!790 = !{!791, !792, !793}
!791 = !DILocalVariable(name: "choices", scope: !789, file: !7, line: 101, type: !48)
!792 = !DILocalVariable(name: "n", scope: !789, file: !7, line: 101, type: !31)
!793 = !DILocalVariable(name: "i", scope: !789, file: !7, line: 102, type: !31)
!794 = distinct !DILocation(line: 199, column: 62, scope: !603)
!795 = !DILocation(line: 196, column: 13, scope: !786, atomGroup: 42, atomRank: 1)
!796 = !DILocation(line: 197, column: 10, scope: !594)
!797 = !DILocation(line: 197, column: 10, scope: !594, atomGroup: 44, atomRank: 2)
!798 = !DILocation(line: 197, column: 10, scope: !594, atomGroup: 44, atomRank: 1)
!799 = !DILocation(line: 198, column: 8, scope: !606)
!800 = !DILocation(line: 198, column: 13, scope: !606)
!801 = !DILocation(line: 198, column: 13, scope: !606, atomGroup: 45, atomRank: 2)
!802 = !DILocation(line: 198, column: 13, scope: !606, atomGroup: 45, atomRank: 1)
!803 = !DILocation(line: 199, column: 12, scope: !604)
!804 = !DILocation(line: 199, column: 18, scope: !604, atomGroup: 46, atomRank: 2)
!805 = !DILocation(line: 199, column: 20, scope: !604, atomGroup: 46, atomRank: 1)
!806 = !DILocation(line: 199, column: 24, scope: !604)
!807 = !DILocation(line: 199, column: 24, scope: !604, atomGroup: 47, atomRank: 2)
!808 = !DILocation(line: 199, column: 33, scope: !604, atomGroup: 47, atomRank: 1)
!809 = !DILocation(line: 199, column: 35, scope: !604)
!810 = !DILocation(line: 199, column: 49, scope: !604, atomGroup: 48, atomRank: 2)
!811 = !DILocation(line: 199, column: 20, scope: !604, atomGroup: 48, atomRank: 1)
!812 = !DILocation(line: 0, scope: !789, inlinedAt: !794)
!813 = !DILocation(line: 101, column: 5, scope: !789, inlinedAt: !794)
!814 = !DILocation(line: 102, column: 5, scope: !789, inlinedAt: !794, atomGroup: 90, atomRank: 1)
!815 = !DILocation(line: 102, column: 32, scope: !816, inlinedAt: !794)
!816 = distinct !DILexicalBlock(scope: !788, file: !7, line: 102, column: 32)
!817 = !DILocation(line: 102, column: 41, scope: !816, inlinedAt: !794, atomGroup: 5, atomRank: 2)
!818 = !DILocation(line: 102, column: 44, scope: !816, inlinedAt: !794, atomGroup: 5, atomRank: 1)
!819 = !DILocation(line: 102, column: 48, scope: !816, inlinedAt: !794)
!820 = !DILocation(line: 102, column: 48, scope: !816, inlinedAt: !794, atomGroup: 6, atomRank: 2)
!821 = !DILocation(line: 102, column: 44, scope: !816, inlinedAt: !794, atomGroup: 6, atomRank: 1)
!822 = !DILocation(line: 102, column: 85, scope: !816, inlinedAt: !794, atomGroup: 8, atomRank: 2)
!823 = !DILocation(line: 102, column: 76, scope: !816, inlinedAt: !794)
!824 = !DILocation(line: 102, column: 88, scope: !816, inlinedAt: !794, atomGroup: 7, atomRank: 1)
!825 = !DILocation(line: 102, column: 26, scope: !788, inlinedAt: !794, atomGroup: 9, atomRank: 2)
!826 = !DILocation(line: 102, column: 19, scope: !788, inlinedAt: !794)
!827 = !DILocation(line: 102, column: 18, scope: !788, inlinedAt: !794, atomGroup: 3, atomRank: 1)
!828 = !DILocation(line: 102, column: 5, scope: !789, inlinedAt: !794, atomGroup: 4, atomRank: 1)
!829 = distinct !{!829, !830, !831}
!830 = !DILocation(line: 102, column: 5, scope: !789, inlinedAt: !794)
!831 = !DILocation(line: 102, column: 89, scope: !789, inlinedAt: !794)
!832 = !DILocation(line: 103, column: 12, scope: !789, inlinedAt: !794, atomGroup: 12, atomRank: 2)
!833 = !DILocation(line: 103, column: 12, scope: !789, inlinedAt: !794, atomGroup: 12, atomRank: 1)
!834 = !DILocation(line: 103, column: 22, scope: !789, inlinedAt: !794)
!835 = !DILocation(line: 103, column: 14, scope: !789, inlinedAt: !794)
!836 = !DILocation(line: 103, column: 12, scope: !789, inlinedAt: !794)
!837 = !DILocation(line: 103, column: 12, scope: !789, inlinedAt: !794, atomGroup: 13, atomRank: 2)
!838 = !DILocation(line: 104, column: 1, scope: !789, inlinedAt: !794)
!839 = !DILocation(line: 199, column: 61, scope: !603, atomGroup: 49, atomRank: 1)
!840 = !DILocation(line: 199, column: 98, scope: !602, atomGroup: 50, atomRank: 2)
!841 = !DILocation(line: 0, scope: !602)
!842 = !DILocation(line: 199, column: 148, scope: !602, atomGroup: 51, atomRank: 2)
!843 = !DILocation(line: 199, column: 178, scope: !602, atomGroup: 52, atomRank: 2)
!844 = !DILocation(line: 199, column: 212, scope: !602, atomGroup: 53, atomRank: 2)
!845 = !DILocation(line: 199, column: 285, scope: !602)
!846 = !DILocation(line: 199, column: 341, scope: !603)
!847 = !DILocation(line: 200, column: 12, scope: !618)
!848 = !DILocation(line: 200, column: 17, scope: !618, atomGroup: 55, atomRank: 2)
!849 = !DILocation(line: 200, column: 21, scope: !618, atomGroup: 55, atomRank: 1)
!850 = !DILocation(line: 201, column: 16, scope: !616)
!851 = !DILocation(line: 201, column: 16, scope: !616, atomGroup: 57, atomRank: 2)
!852 = !DILocation(line: 201, column: 16, scope: !616, atomGroup: 57, atomRank: 1)
!853 = !DILocation(line: 201, column: 46, scope: !615, atomGroup: 58, atomRank: 2)
!854 = !DILocation(line: 201, column: 27, scope: !615)
!855 = !DILocation(line: 201, column: 45, scope: !615, atomGroup: 58, atomRank: 1)
!856 = !DILocation(line: 201, column: 69, scope: !857, atomGroup: 59, atomRank: 2)
!857 = distinct !DILexicalBlock(scope: !615, file: !7, line: 201, column: 60)
!858 = !DILocation(line: 201, column: 69, scope: !857, atomGroup: 59, atomRank: 1)
!859 = !DILocation(line: 201, column: 73, scope: !857)
!860 = !DILocation(line: 142, column: 8, scope: !861, inlinedAt: !863)
!861 = distinct !DILexicalBlock(scope: !862, file: !7, line: 142, column: 8)
!862 = distinct !DISubprogram(name: "releaseCamera", scope: !7, file: !7, line: 141, type: !113, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!863 = distinct !DILocation(line: 201, column: 89, scope: !857)
!864 = !DILocation(line: 142, column: 8, scope: !861, inlinedAt: !863, atomGroup: 1, atomRank: 1)
!865 = !DILocation(line: 142, column: 21, scope: !866, inlinedAt: !863)
!866 = distinct !DILexicalBlock(scope: !861, file: !7, line: 142, column: 20)
!867 = !DILocation(line: 142, column: 61, scope: !866, inlinedAt: !863, atomGroup: 2, atomRank: 1)
!868 = !DILocation(line: 142, column: 64, scope: !866, inlinedAt: !863)
!869 = !DILocation(line: 201, column: 108, scope: !614)
!870 = !DILocation(line: 201, column: 117, scope: !614, atomGroup: 60, atomRank: 2)
!871 = !DILocation(line: 201, column: 123, scope: !614, atomGroup: 60, atomRank: 1)
!872 = !DILocation(line: 201, column: 145, scope: !614)
!873 = !DILocation(line: 201, column: 138, scope: !614)
!874 = !DILocation(line: 201, column: 156, scope: !614, atomGroup: 62, atomRank: 2)
!875 = !DILocation(line: 201, column: 135, scope: !614, atomGroup: 62, atomRank: 1)
!876 = !DILocation(line: 207, column: 16, scope: !877, atomGroup: 130, atomRank: 1)
!877 = distinct !DILexicalBlock(scope: !615, file: !7, line: 207, column: 16)
!878 = !DILocation(line: 207, column: 27, scope: !877, atomGroup: 131, atomRank: 1)
!879 = !DILocation(line: 202, column: 66, scope: !620)
!880 = !DILocation(line: 202, column: 54, scope: !620, atomGroup: 64, atomRank: 2)
!881 = !DILocation(line: 0, scope: !620)
!882 = !DILocation(line: 202, column: 75, scope: !620, atomGroup: 63, atomRank: 2)
!883 = !DILocation(line: 0, scope: !613)
!884 = !DILocation(line: 203, column: 63, scope: !613)
!885 = !DILocation(line: 203, column: 45, scope: !613)
!886 = !DILocation(line: 203, column: 28, scope: !613, atomGroup: 65, atomRank: 2)
!887 = !DILocation(line: 204, column: 26, scope: !625, atomGroup: 66, atomRank: 2)
!888 = !DILocation(line: 204, column: 26, scope: !625, atomGroup: 66, atomRank: 1)
!889 = !DILocation(line: 0, scope: !623)
!890 = !DILocation(line: 204, column: 100, scope: !623)
!891 = !DILocation(line: 204, column: 88, scope: !623, atomGroup: 68, atomRank: 2)
!892 = !DILocation(line: 204, column: 114, scope: !623)
!893 = !DILocation(line: 204, column: 170, scope: !624, atomGroup: 69, atomRank: 1)
!894 = !DILocation(line: 204, column: 173, scope: !624)
!895 = !DILocation(line: 0, scope: !628)
!896 = !DILocation(line: 205, column: 110, scope: !628)
!897 = !DILocation(line: 205, column: 92, scope: !628)
!898 = !DILocation(line: 205, column: 75, scope: !628, atomGroup: 71, atomRank: 2)
!899 = !DILocation(line: 205, column: 180, scope: !628, atomGroup: 73, atomRank: 2)
!900 = !DILocation(line: 205, column: 262, scope: !628)
!901 = !DILocation(line: 207, column: 16, scope: !877)
!902 = !DILocation(line: 206, column: 13, scope: !613)
!903 = !DILocation(line: 207, column: 16, scope: !877, atomGroup: 75, atomRank: 2)
!904 = !DILocation(line: 207, column: 16, scope: !877, atomGroup: 75, atomRank: 1)
!905 = !DILocation(line: 207, column: 27, scope: !877, atomGroup: 76, atomRank: 2)
!906 = !DILocation(line: 207, column: 27, scope: !877, atomGroup: 76, atomRank: 1)
!907 = !DILocation(line: 207, column: 39, scope: !908, atomGroup: 77, atomRank: 2)
!908 = distinct !DILexicalBlock(scope: !877, file: !7, line: 207, column: 31)
!909 = !DILocation(line: 207, column: 38, scope: !908, atomGroup: 77, atomRank: 1)
!910 = !DILocation(line: 207, column: 58, scope: !908, atomGroup: 78, atomRank: 1)
!911 = !DILocation(line: 207, column: 63, scope: !908)
!912 = !DILocation(line: 208, column: 18, scope: !913)
!913 = distinct !DILexicalBlock(scope: !616, file: !7, line: 208, column: 17)
!914 = !DILocation(line: 208, column: 42, scope: !915)
!915 = distinct !DILexicalBlock(scope: !913, file: !7, line: 208, column: 42)
!916 = !DILocation(line: 208, column: 42, scope: !915, atomGroup: 79, atomRank: 2)
!917 = !DILocation(line: 208, column: 42, scope: !915, atomGroup: 79, atomRank: 1)
!918 = !DILocation(line: 208, column: 52, scope: !915, atomGroup: 80, atomRank: 2)
!919 = !DILocation(line: 208, column: 52, scope: !915, atomGroup: 80, atomRank: 1)
!920 = !DILocation(line: 208, column: 56, scope: !915)
!921 = !DILocation(line: 211, column: 9, scope: !678)
!922 = !DILocation(line: 211, column: 14, scope: !678)
!923 = !DILocation(line: 211, column: 14, scope: !678, atomGroup: 81, atomRank: 2)
!924 = !DILocation(line: 27, column: 42, scope: !112, inlinedAt: !925)
!925 = distinct !DILocation(line: 212, column: 5, scope: !594)
!926 = !DILocation(line: 211, column: 18, scope: !678, atomGroup: 81, atomRank: 1)
!927 = !DILocation(line: 211, column: 21, scope: !678, atomGroup: 82, atomRank: 2)
!928 = !DILocation(line: 211, column: 21, scope: !678, atomGroup: 82, atomRank: 1)
!929 = !DILocation(line: 211, column: 31, scope: !678, atomGroup: 83, atomRank: 2)
!930 = !DILocation(line: 211, column: 18, scope: !678, atomGroup: 83, atomRank: 1)
!931 = !DILocation(line: 0, scope: !665, inlinedAt: !676)
!932 = !DILocation(line: 108, column: 5, scope: !635, inlinedAt: !676)
!933 = !DILocation(line: 109, column: 24, scope: !934, inlinedAt: !676, atomGroup: 107, atomRank: 1)
!934 = distinct !DILexicalBlock(scope: !635, file: !7, line: 109, column: 5)
!935 = !DILocation(line: 109, column: 5, scope: !635, inlinedAt: !676, atomGroup: 108, atomRank: 1)
!936 = !DILocation(line: 109, column: 24, scope: !934, inlinedAt: !676, atomGroup: 4, atomRank: 1)
!937 = !DILocation(line: 109, column: 5, scope: !635, inlinedAt: !676)
!938 = !DILocation(line: 109, column: 42, scope: !939, inlinedAt: !676)
!939 = distinct !DILexicalBlock(scope: !940, file: !7, line: 109, column: 42)
!940 = distinct !DILexicalBlock(scope: !934, file: !7, line: 109, column: 38)
!941 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676, atomGroup: 6, atomRank: 2)
!942 = !DILocation(line: 109, scope: !939, inlinedAt: !676, atomGroup: 7, atomRank: 1)
!943 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676, atomGroup: 6, atomRank: 1)
!944 = !DILocation(line: 109, column: 63, scope: !939, inlinedAt: !676, atomGroup: 8, atomRank: 2)
!945 = !DILocation(line: 109, column: 56, scope: !939, inlinedAt: !676)
!946 = !DILocation(line: 109, column: 85, scope: !939, inlinedAt: !676, atomGroup: 10, atomRank: 2)
!947 = !DILocation(line: 109, scope: !939, inlinedAt: !676)
!948 = !DILocation(line: 109, column: 35, scope: !934, inlinedAt: !676, atomGroup: 11, atomRank: 2)
!949 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676, atomGroup: 139, atomRank: 2)
!950 = !DILocation(line: 109, scope: !939, inlinedAt: !676, atomGroup: 140, atomRank: 1)
!951 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676, atomGroup: 139, atomRank: 1)
!952 = !DILocation(line: 109, column: 85, scope: !939, inlinedAt: !676, atomGroup: 141, atomRank: 2)
!953 = !DILocation(line: 109, column: 63, scope: !939, inlinedAt: !676, atomGroup: 142, atomRank: 2)
!954 = !DILocation(line: 109, scope: !939, inlinedAt: !676, atomGroup: 143, atomRank: 1)
!955 = !DILocation(line: 109, column: 35, scope: !934, inlinedAt: !676, atomGroup: 144, atomRank: 2)
!956 = !DILocation(line: 109, column: 5, scope: !635, inlinedAt: !676, atomGroup: 146, atomRank: 1)
!957 = distinct !{!957, !937, !958}
!958 = !DILocation(line: 109, column: 94, scope: !635, inlinedAt: !676)
!959 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676)
!960 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676, atomGroup: 132, atomRank: 2)
!961 = !DILocation(line: 109, scope: !939, inlinedAt: !676, atomGroup: 133, atomRank: 1)
!962 = !DILocation(line: 109, column: 52, scope: !939, inlinedAt: !676, atomGroup: 132, atomRank: 1)
!963 = !DILocation(line: 109, column: 85, scope: !939, inlinedAt: !676, atomGroup: 134, atomRank: 2)
!964 = !DILocation(line: 109, column: 63, scope: !939, inlinedAt: !676, atomGroup: 135, atomRank: 2)
!965 = !DILocation(line: 110, column: 10, scope: !966, inlinedAt: !676, atomGroup: 13, atomRank: 2)
!966 = distinct !DILexicalBlock(scope: !635, file: !7, line: 110, column: 8)
!967 = !DILocation(line: 110, column: 12, scope: !966, inlinedAt: !676, atomGroup: 13, atomRank: 1)
!968 = !DILocation(line: 111, column: 16, scope: !635, inlinedAt: !676)
!969 = !DILocation(line: 111, column: 11, scope: !635, inlinedAt: !676)
!970 = !DILocation(line: 111, column: 11, scope: !635, inlinedAt: !676, atomGroup: 16, atomRank: 2)
!971 = !DILocation(line: 111, column: 40, scope: !635, inlinedAt: !676)
!972 = !DILocation(line: 111, column: 34, scope: !635, inlinedAt: !676)
!973 = !DILocation(line: 111, column: 34, scope: !635, inlinedAt: !676, atomGroup: 17, atomRank: 2)
!974 = !DILocation(line: 112, column: 5, scope: !635, inlinedAt: !676)
!975 = !DILocation(line: 112, column: 12, scope: !635, inlinedAt: !676, atomGroup: 18, atomRank: 1)
!976 = !DILocation(line: 112, column: 15, scope: !635, inlinedAt: !676)
!977 = !DILocation(line: 112, column: 22, scope: !635, inlinedAt: !676, atomGroup: 19, atomRank: 1)
!978 = !DILocation(line: 113, column: 19, scope: !646, inlinedAt: !676)
!979 = !DILocation(line: 113, column: 18, scope: !646, inlinedAt: !676, atomGroup: 111, atomRank: 1)
!980 = !DILocation(line: 113, column: 5, scope: !635, inlinedAt: !676, atomGroup: 112, atomRank: 1)
!981 = !DILocation(line: 114, column: 17, scope: !645, inlinedAt: !676)
!982 = !DILocation(line: 114, column: 17, scope: !645, inlinedAt: !676, atomGroup: 23, atomRank: 2)
!983 = !DILocation(line: 115, column: 12, scope: !984, inlinedAt: !676)
!984 = distinct !DILexicalBlock(scope: !645, file: !7, line: 115, column: 12)
!985 = !DILocation(line: 115, column: 21, scope: !984, inlinedAt: !676, atomGroup: 24, atomRank: 2)
!986 = !DILocation(line: 115, column: 25, scope: !984, inlinedAt: !676, atomGroup: 24, atomRank: 1)
!987 = !DILocation(line: 115, column: 28, scope: !984, inlinedAt: !676)
!988 = !DILocation(line: 115, column: 28, scope: !984, inlinedAt: !676, atomGroup: 25, atomRank: 2)
!989 = !DILocation(line: 115, column: 25, scope: !984, inlinedAt: !676, atomGroup: 25, atomRank: 1)
!990 = !DILocation(line: 116, column: 15, scope: !991, inlinedAt: !676, atomGroup: 27, atomRank: 2)
!991 = distinct !DILexicalBlock(scope: !645, file: !7, line: 116, column: 12)
!992 = !DILocation(line: 116, column: 19, scope: !991, inlinedAt: !676, atomGroup: 27, atomRank: 1)
!993 = !DILocation(line: 116, column: 35, scope: !991, inlinedAt: !676)
!994 = !DILocation(line: 116, column: 46, scope: !991, inlinedAt: !676)
!995 = !DILocation(line: 116, column: 44, scope: !991, inlinedAt: !676, atomGroup: 29, atomRank: 2)
!996 = !DILocation(line: 116, column: 54, scope: !991, inlinedAt: !676, atomGroup: 29, atomRank: 1)
!997 = !DILocation(line: 116, column: 57, scope: !991, inlinedAt: !676)
!998 = !DILocation(line: 116, column: 68, scope: !991, inlinedAt: !676, atomGroup: 30, atomRank: 2)
!999 = !DILocation(line: 116, column: 71, scope: !991, inlinedAt: !676, atomGroup: 30, atomRank: 1)
!1000 = !DILocation(line: 116, column: 75, scope: !991, inlinedAt: !676)
!1001 = !DILocation(line: 116, column: 75, scope: !991, inlinedAt: !676, atomGroup: 31, atomRank: 2)
!1002 = !DILocation(line: 116, column: 71, scope: !991, inlinedAt: !676, atomGroup: 31, atomRank: 1)
!1003 = !DILocation(line: 118, column: 9, scope: !645, inlinedAt: !676)
!1004 = !DILocation(line: 0, scope: !660, inlinedAt: !676)
!1005 = !DILocation(line: 118, column: 74, scope: !660, inlinedAt: !676, atomGroup: 36, atomRank: 2)
!1006 = !DILocation(line: 118, column: 97, scope: !660, inlinedAt: !676)
!1007 = !DILocation(line: 119, column: 23, scope: !667, inlinedAt: !676)
!1008 = !DILocation(line: 119, column: 22, scope: !667, inlinedAt: !676, atomGroup: 109, atomRank: 1)
!1009 = !DILocation(line: 119, column: 9, scope: !645, inlinedAt: !676, atomGroup: 110, atomRank: 1)
!1010 = !DILocation(line: 119, column: 36, scope: !666, inlinedAt: !676)
!1011 = !DILocation(line: 119, column: 45, scope: !666, inlinedAt: !676)
!1012 = !DILocation(line: 119, column: 43, scope: !666, inlinedAt: !676, atomGroup: 40, atomRank: 2)
!1013 = !DILocation(line: 119, column: 53, scope: !666, inlinedAt: !676, atomGroup: 40, atomRank: 1)
!1014 = !DILocation(line: 119, column: 56, scope: !666, inlinedAt: !676)
!1015 = !DILocation(line: 119, column: 65, scope: !666, inlinedAt: !676, atomGroup: 41, atomRank: 2)
!1016 = !DILocation(line: 119, column: 68, scope: !666, inlinedAt: !676, atomGroup: 41, atomRank: 1)
!1017 = !DILocation(line: 119, column: 72, scope: !666, inlinedAt: !676)
!1018 = !DILocation(line: 119, column: 72, scope: !666, inlinedAt: !676, atomGroup: 42, atomRank: 2)
!1019 = !DILocation(line: 119, column: 68, scope: !666, inlinedAt: !676, atomGroup: 42, atomRank: 1)
!1020 = !DILocation(line: 120, column: 13, scope: !665, inlinedAt: !676)
!1021 = !DILocation(line: 0, scope: !669, inlinedAt: !676)
!1022 = !DILocation(line: 120, column: 74, scope: !669, inlinedAt: !676, atomGroup: 44, atomRank: 2)
!1023 = !DILocation(line: 120, column: 97, scope: !669, inlinedAt: !676)
!1024 = !DILocation(line: 121, column: 24, scope: !665, inlinedAt: !676)
!1025 = !DILocation(line: 121, column: 31, scope: !665, inlinedAt: !676)
!1026 = !DILocation(line: 121, column: 25, scope: !665, inlinedAt: !676, atomGroup: 45, atomRank: 2)
!1027 = !DILocation(line: 121, column: 38, scope: !665, inlinedAt: !676)
!1028 = !DILocation(line: 121, column: 45, scope: !665, inlinedAt: !676)
!1029 = !DILocation(line: 121, column: 39, scope: !665, inlinedAt: !676, atomGroup: 46, atomRank: 2)
!1030 = !DILocation(line: 121, column: 52, scope: !665, inlinedAt: !676)
!1031 = !DILocation(line: 121, column: 59, scope: !665, inlinedAt: !676)
!1032 = !DILocation(line: 121, column: 53, scope: !665, inlinedAt: !676, atomGroup: 47, atomRank: 2)
!1033 = !DILocation(line: 121, column: 67, scope: !665, inlinedAt: !676)
!1034 = !DILocation(line: 121, column: 71, scope: !665, inlinedAt: !676)
!1035 = !DILocation(line: 121, column: 69, scope: !665, inlinedAt: !676)
!1036 = !DILocation(line: 121, column: 75, scope: !665, inlinedAt: !676)
!1037 = !DILocation(line: 121, column: 73, scope: !665, inlinedAt: !676, atomGroup: 48, atomRank: 2)
!1038 = !DILocation(line: 122, column: 22, scope: !1039, inlinedAt: !676, atomGroup: 49, atomRank: 2)
!1039 = distinct !DILexicalBlock(scope: !665, file: !7, line: 122, column: 16)
!1040 = !DILocation(line: 122, column: 24, scope: !1039, inlinedAt: !676, atomGroup: 49, atomRank: 1)
!1041 = !DILocation(line: 123, column: 9, scope: !666, inlinedAt: !676)
!1042 = !DILocation(line: 123, column: 9, scope: !665, inlinedAt: !676)
!1043 = !DILocation(line: 119, column: 30, scope: !667, inlinedAt: !676, atomGroup: 53, atomRank: 2)
!1044 = !DILocation(line: 119, column: 22, scope: !667, inlinedAt: !676, atomGroup: 38, atomRank: 1)
!1045 = !DILocation(line: 119, column: 9, scope: !645, inlinedAt: !676, atomGroup: 39, atomRank: 1)
!1046 = distinct !{!1046, !1047, !1048}
!1047 = !DILocation(line: 119, column: 9, scope: !645, inlinedAt: !676)
!1048 = !DILocation(line: 123, column: 9, scope: !645, inlinedAt: !676)
!1049 = !DILocation(line: 124, column: 18, scope: !1050, inlinedAt: !676, atomGroup: 55, atomRank: 2)
!1050 = distinct !DILexicalBlock(scope: !645, file: !7, line: 124, column: 12)
!1051 = !DILocation(line: 124, column: 18, scope: !1050, inlinedAt: !676, atomGroup: 55, atomRank: 1)
!1052 = !DILocation(line: 124, column: 37, scope: !1053, inlinedAt: !676, atomGroup: 56, atomRank: 1)
!1053 = distinct !DILexicalBlock(scope: !1050, file: !7, line: 124, column: 22)
!1054 = !DILocation(line: 124, column: 107, scope: !1053, inlinedAt: !676)
!1055 = !DILocation(line: 124, column: 45, scope: !1053, inlinedAt: !676)
!1056 = !DILocation(line: 124, column: 121, scope: !1053, inlinedAt: !676)
!1057 = !DILocation(line: 125, column: 5, scope: !646, inlinedAt: !676)
!1058 = !DILocation(line: 113, column: 26, scope: !646, inlinedAt: !676, atomGroup: 57, atomRank: 2)
!1059 = !DILocation(line: 113, column: 18, scope: !646, inlinedAt: !676, atomGroup: 21, atomRank: 1)
!1060 = !DILocation(line: 113, column: 5, scope: !635, inlinedAt: !676, atomGroup: 22, atomRank: 1)
!1061 = distinct !{!1061, !1062, !1063}
!1062 = !DILocation(line: 113, column: 5, scope: !635, inlinedAt: !676)
!1063 = !DILocation(line: 125, column: 5, scope: !635, inlinedAt: !676)
!1064 = !DILocation(line: 126, column: 58, scope: !635, inlinedAt: !676)
!1065 = !DILocation(line: 126, column: 70, scope: !635, inlinedAt: !676)
!1066 = !DILocation(line: 126, column: 5, scope: !635, inlinedAt: !676)
!1067 = !DILocation(line: 27, column: 20, scope: !112, inlinedAt: !925)
!1068 = !DILocation(line: 127, column: 1, scope: !635, inlinedAt: !676)
!1069 = !DILocation(line: 211, column: 53, scope: !677, atomGroup: 84, atomRank: 1)
!1070 = !DILocation(line: 211, column: 58, scope: !677)
!1071 = !DILocation(line: 27, column: 26, scope: !112, inlinedAt: !925)
!1072 = !DILocation(line: 27, column: 33, scope: !112, inlinedAt: !925)
!1073 = !DILocation(line: 27, column: 69, scope: !112, inlinedAt: !925)
!1074 = !DILocation(line: 27, column: 5, scope: !112, inlinedAt: !925)
!1075 = !DILocation(line: 213, column: 1, scope: !594)
!1076 = !DILocation(line: 213, column: 1, scope: !594, atomGroup: 85, atomRank: 1)
!1077 = !DISubprogram(name: "BtlChar_GetCount", scope: !7, file: !7, line: 8, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1078 = !DISubprogram(name: "BtlCharApi_GetChara", scope: !7, file: !7, line: 7, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1079 = !DISubprogram(name: "Port_FusionConsumedActor", scope: !7, file: !7, line: 13, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1080 = distinct !DIAssignID()
!1081 = !DILocation(line: 0, scope: !789)
!1082 = !DILocation(line: 101, column: 5, scope: !789)
!1083 = !DILocation(line: 102, column: 19, scope: !788)
!1084 = !DILocation(line: 102, column: 18, scope: !788, atomGroup: 89, atomRank: 1)
!1085 = !DILocation(line: 102, column: 5, scope: !789, atomGroup: 90, atomRank: 1)
!1086 = !DILocation(line: 102, column: 32, scope: !816)
!1087 = !DILocation(line: 102, column: 41, scope: !816, atomGroup: 5, atomRank: 2)
!1088 = !DILocation(line: 102, column: 44, scope: !816, atomGroup: 5, atomRank: 1)
!1089 = !DILocation(line: 102, column: 48, scope: !816)
!1090 = !DILocation(line: 102, column: 48, scope: !816, atomGroup: 6, atomRank: 2)
!1091 = !DILocation(line: 102, column: 44, scope: !816, atomGroup: 6, atomRank: 1)
!1092 = !DILocation(line: 102, column: 85, scope: !816, atomGroup: 8, atomRank: 2)
!1093 = !DILocation(line: 102, column: 76, scope: !816)
!1094 = !DILocation(line: 102, column: 88, scope: !816, atomGroup: 7, atomRank: 1)
!1095 = !DILocation(line: 102, column: 26, scope: !788, atomGroup: 9, atomRank: 2)
!1096 = !DILocation(line: 102, column: 18, scope: !788, atomGroup: 3, atomRank: 1)
!1097 = !DILocation(line: 102, column: 5, scope: !789, atomGroup: 4, atomRank: 1)
!1098 = distinct !{!1098, !1099, !1100}
!1099 = !DILocation(line: 102, column: 5, scope: !789)
!1100 = !DILocation(line: 102, column: 89, scope: !789)
!1101 = !DILocation(line: 103, column: 12, scope: !789, atomGroup: 12, atomRank: 2)
!1102 = !DILocation(line: 103, column: 12, scope: !789, atomGroup: 12, atomRank: 1)
!1103 = !DILocation(line: 103, column: 22, scope: !789)
!1104 = !DILocation(line: 103, column: 14, scope: !789)
!1105 = !DILocation(line: 103, column: 12, scope: !789)
!1106 = !DILocation(line: 103, column: 12, scope: !789, atomGroup: 13, atomRank: 2)
!1107 = !DILocation(line: 104, column: 1, scope: !789)
!1108 = !DILocation(line: 103, column: 5, scope: !789, atomGroup: 13, atomRank: 1)
!1109 = distinct !DISubprogram(name: "showCast", scope: !7, file: !7, line: 144, type: !113, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1110, keyInstructions: true)
!1110 = !{!1111, !1112, !1113, !1114, !1115}
!1111 = !DILocalVariable(name: "focus", scope: !1109, file: !7, line: 146, type: !651)
!1112 = !DILocalVariable(name: "eye", scope: !1109, file: !7, line: 146, type: !651)
!1113 = !DILocalVariable(name: "angle", scope: !1109, file: !7, line: 146, type: !651)
!1114 = !DILocalVariable(name: "object", scope: !1109, file: !7, line: 147, type: !31)
!1115 = !DILocalVariable(name: "h", scope: !1109, file: !7, line: 148, type: !649)
!1116 = distinct !DIAssignID()
!1117 = !DILocation(line: 0, scope: !1109)
!1118 = distinct !DIAssignID()
!1119 = distinct !DIAssignID()
!1120 = !DILocation(line: 145, column: 8, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1109, file: !7, line: 145, column: 8)
!1122 = !DILocation(line: 145, column: 8, scope: !1121, atomGroup: 1, atomRank: 2)
!1123 = !DILocation(line: 145, column: 8, scope: !1121, atomGroup: 1, atomRank: 1)
!1124 = !DILocation(line: 146, column: 5, scope: !1109)
!1125 = !DILocation(line: 146, column: 20, scope: !1109, atomGroup: 3, atomRank: 1)
!1126 = distinct !DIAssignID()
!1127 = !DILocation(line: 147, column: 34, scope: !1109)
!1128 = !DILocation(line: 147, column: 16, scope: !1109, atomGroup: 4, atomRank: 2)
!1129 = !DILocation(line: 148, column: 13, scope: !1109, atomGroup: 5, atomRank: 2)
!1130 = !DILocation(line: 149, column: 11, scope: !1131, atomGroup: 6, atomRank: 2)
!1131 = distinct !DILexicalBlock(scope: !1109, file: !7, line: 149, column: 8)
!1132 = !DILocation(line: 149, column: 14, scope: !1131, atomGroup: 6, atomRank: 1)
!1133 = !DILocation(line: 150, column: 5, scope: !1109)
!1134 = !DILocation(line: 151, column: 15, scope: !1109)
!1135 = !DILocation(line: 151, column: 11, scope: !1109)
!1136 = !DILocation(line: 151, column: 12, scope: !1109)
!1137 = !DILocation(line: 151, column: 12, scope: !1109, atomGroup: 9, atomRank: 2)
!1138 = !DILocation(line: 151, column: 12, scope: !1109, atomGroup: 9, atomRank: 1)
!1139 = distinct !DIAssignID()
!1140 = !DILocation(line: 152, column: 9, scope: !1109, atomGroup: 10, atomRank: 1)
!1141 = distinct !DIAssignID()
!1142 = !DILocation(line: 152, column: 23, scope: !1109)
!1143 = !DILocation(line: 152, column: 20, scope: !1109)
!1144 = !DILocation(line: 152, column: 20, scope: !1109, atomGroup: 11, atomRank: 2)
!1145 = !DILocation(line: 152, column: 20, scope: !1109, atomGroup: 11, atomRank: 1)
!1146 = distinct !DIAssignID()
!1147 = !DILocation(line: 152, column: 46, scope: !1109)
!1148 = !DILocation(line: 152, column: 42, scope: !1109)
!1149 = !DILocation(line: 152, column: 43, scope: !1109)
!1150 = !DILocation(line: 152, column: 43, scope: !1109, atomGroup: 12, atomRank: 2)
!1151 = !DILocation(line: 152, column: 43, scope: !1109, atomGroup: 12, atomRank: 1)
!1152 = distinct !DIAssignID()
!1153 = !DILocation(line: 152, column: 69, scope: !1109)
!1154 = !DILocation(line: 152, column: 65, scope: !1109)
!1155 = !DILocation(line: 152, column: 66, scope: !1109)
!1156 = !DILocation(line: 152, column: 66, scope: !1109, atomGroup: 13, atomRank: 2)
!1157 = !DILocation(line: 152, column: 66, scope: !1109, atomGroup: 13, atomRank: 1)
!1158 = distinct !DIAssignID()
!1159 = !DILocation(line: 153, column: 31, scope: !1109)
!1160 = !DILocation(line: 153, column: 32, scope: !1109)
!1161 = !DILocation(line: 153, column: 45, scope: !1109)
!1162 = !DILocation(line: 153, column: 46, scope: !1109)
!1163 = !DILocation(line: 153, column: 13, scope: !1109, atomGroup: 14, atomRank: 2)
!1164 = !DILocation(line: 153, column: 11, scope: !1109)
!1165 = !DILocation(line: 153, column: 12, scope: !1109, atomGroup: 14, atomRank: 1)
!1166 = distinct !DIAssignID()
!1167 = !DILocation(line: 154, column: 37, scope: !1109)
!1168 = !DILocation(line: 154, column: 30, scope: !1109)
!1169 = !DILocation(line: 154, column: 40, scope: !1109)
!1170 = !DILocation(line: 154, column: 13, scope: !1109, atomGroup: 15, atomRank: 2)
!1171 = !DILocation(line: 154, column: 12, scope: !1109, atomGroup: 15, atomRank: 1)
!1172 = distinct !DIAssignID()
!1173 = !DILocation(line: 155, column: 5, scope: !1109)
!1174 = !DILocation(line: 156, column: 16, scope: !1109, atomGroup: 16, atomRank: 1)
!1175 = !DILocation(line: 157, column: 1, scope: !1109)
!1176 = !DILocation(line: 157, column: 1, scope: !1109, atomGroup: 17, atomRank: 1)
!1177 = !DISubprogram(name: "BtlChar_Get", scope: !7, file: !7, line: 11, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{!466, !31}
!1180 = !DISubprogram(name: "BtlSuper_GetDamage", scope: !7, file: !7, line: 17, type: !297, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1181 = distinct !DISubprogram(name: "placeGuest", scope: !7, file: !7, line: 128, type: !506, scopeLine: 128, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1182, keyInstructions: true)
!1182 = !{!1183, !1184, !1185, !1186, !1187, !1189}
!1183 = !DILocalVariable(name: "target", arg: 1, scope: !1181, file: !7, line: 128, type: !31)
!1184 = !DILocalVariable(name: "park", arg: 2, scope: !1181, file: !7, line: 128, type: !31)
!1185 = !DILocalVariable(name: "pos", scope: !1181, file: !7, line: 129, type: !651)
!1186 = !DILocalVariable(name: "rot", scope: !1181, file: !7, line: 129, type: !651)
!1187 = !DILocalVariable(name: "__r2l5", scope: !1188, file: !7, line: 130, type: !661)
!1188 = distinct !DILexicalBlock(scope: !1181, file: !7, line: 130, column: 6)
!1189 = !DILocalVariable(name: "__r2l6", scope: !1188, file: !7, line: 130, type: !31)
!1190 = distinct !DIAssignID()
!1191 = !DILocation(line: 0, scope: !1181)
!1192 = distinct !DIAssignID()
!1193 = !DILocation(line: 129, column: 5, scope: !1181)
!1194 = !DILocation(line: 129, column: 14, scope: !1181, atomGroup: 1, atomRank: 1)
!1195 = distinct !DIAssignID()
!1196 = !DILocation(line: 0, scope: !1188)
!1197 = !DILocation(line: 130, column: 59, scope: !1188, atomGroup: 3, atomRank: 2)
!1198 = !DILocation(line: 130, column: 87, scope: !1188)
!1199 = !DILocation(line: 131, column: 12, scope: !1181)
!1200 = !DILocation(line: 131, column: 9, scope: !1181)
!1201 = !DILocation(line: 131, column: 10, scope: !1181)
!1202 = !DILocation(line: 131, column: 10, scope: !1181, atomGroup: 4, atomRank: 2)
!1203 = !DILocation(line: 131, column: 10, scope: !1181, atomGroup: 4, atomRank: 1)
!1204 = distinct !DIAssignID()
!1205 = !DILocation(line: 132, column: 12, scope: !1181)
!1206 = !DILocation(line: 132, column: 9, scope: !1181)
!1207 = !DILocation(line: 132, column: 10, scope: !1181)
!1208 = !DILocation(line: 132, column: 10, scope: !1181, atomGroup: 5, atomRank: 2)
!1209 = !DILocation(line: 132, column: 10, scope: !1181, atomGroup: 5, atomRank: 1)
!1210 = distinct !DIAssignID()
!1211 = !DILocation(line: 133, column: 9, scope: !1181)
!1212 = !DILocation(line: 133, column: 10, scope: !1181, atomGroup: 6, atomRank: 1)
!1213 = distinct !DIAssignID()
!1214 = !DILocation(line: 134, column: 24, scope: !1181)
!1215 = !DILocation(line: 134, column: 5, scope: !1181)
!1216 = !DILocation(line: 135, column: 33, scope: !1181)
!1217 = !DILocation(line: 135, column: 5, scope: !1181)
!1218 = !DILocation(line: 136, column: 1, scope: !1181)
!1219 = !DILocation(line: 136, column: 1, scope: !1181, atomGroup: 7, atomRank: 1)
!1220 = distinct !DISubprogram(name: "beginCast", scope: !7, file: !7, line: 158, type: !113, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1221, keyInstructions: true)
!1221 = !{!1222, !1223, !1225, !1226}
!1222 = !DILocalVariable(name: "actor", scope: !1220, file: !7, line: 159, type: !306)
!1223 = !DILocalVariable(name: "g", scope: !1220, file: !7, line: 165, type: !1224)
!1224 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 32)
!1225 = !DILocalVariable(name: "flag", scope: !1220, file: !7, line: 170, type: !31)
!1226 = !DILocalVariable(name: "action", scope: !1220, file: !7, line: 172, type: !31)
!1227 = distinct !DIAssignID()
!1228 = !DILocation(line: 0, scope: !1181, inlinedAt: !1229)
!1229 = distinct !DILocation(line: 163, column: 5, scope: !1220)
!1230 = distinct !DIAssignID()
!1231 = !DILocation(line: 159, column: 53, scope: !1220)
!1232 = !DILocation(line: 159, column: 41, scope: !1220, atomGroup: 1, atomRank: 3)
!1233 = !DILocation(line: 159, column: 41, scope: !1220, atomGroup: 1, atomRank: 2)
!1234 = !DILocation(line: 0, scope: !1220)
!1235 = !DILocation(line: 160, column: 9, scope: !1236, atomGroup: 2, atomRank: 2)
!1236 = distinct !DILexicalBlock(scope: !1220, file: !7, line: 160, column: 8)
!1237 = !DILocation(line: 160, column: 8, scope: !1236, atomGroup: 2, atomRank: 1)
!1238 = !DILocation(line: 161, column: 19, scope: !1220, atomGroup: 5, atomRank: 1)
!1239 = !DILocation(line: 161, column: 12, scope: !1220, atomGroup: 4, atomRank: 1)
!1240 = !DILocation(line: 162, column: 16, scope: !1220, atomGroup: 6, atomRank: 2)
!1241 = !DILocation(line: 162, column: 15, scope: !1220, atomGroup: 6, atomRank: 1)
!1242 = !DILocation(line: 129, column: 5, scope: !1181, inlinedAt: !1229)
!1243 = !DILocation(line: 129, column: 14, scope: !1181, inlinedAt: !1229, atomGroup: 1, atomRank: 1)
!1244 = distinct !DIAssignID()
!1245 = !DILocation(line: 0, scope: !1188, inlinedAt: !1229)
!1246 = !DILocation(line: 130, column: 59, scope: !1188, inlinedAt: !1229, atomGroup: 3, atomRank: 2)
!1247 = !DILocation(line: 130, column: 87, scope: !1188, inlinedAt: !1229)
!1248 = !DILocation(line: 131, column: 9, scope: !1181, inlinedAt: !1229)
!1249 = !DILocation(line: 131, column: 10, scope: !1181, inlinedAt: !1229)
!1250 = !DILocation(line: 131, column: 10, scope: !1181, inlinedAt: !1229, atomGroup: 4, atomRank: 2)
!1251 = !DILocation(line: 131, column: 10, scope: !1181, inlinedAt: !1229, atomGroup: 4, atomRank: 1)
!1252 = distinct !DIAssignID()
!1253 = !DILocation(line: 132, column: 9, scope: !1181, inlinedAt: !1229)
!1254 = !DILocation(line: 132, column: 10, scope: !1181, inlinedAt: !1229)
!1255 = !DILocation(line: 132, column: 10, scope: !1181, inlinedAt: !1229, atomGroup: 5, atomRank: 2)
!1256 = !DILocation(line: 132, column: 10, scope: !1181, inlinedAt: !1229, atomGroup: 5, atomRank: 1)
!1257 = distinct !DIAssignID()
!1258 = !DILocation(line: 133, column: 9, scope: !1181, inlinedAt: !1229)
!1259 = !DILocation(line: 133, column: 10, scope: !1181, inlinedAt: !1229, atomGroup: 6, atomRank: 1)
!1260 = distinct !DIAssignID()
!1261 = !DILocation(line: 134, column: 24, scope: !1181, inlinedAt: !1229)
!1262 = !DILocation(line: 134, column: 5, scope: !1181, inlinedAt: !1229)
!1263 = !DILocation(line: 135, column: 33, scope: !1181, inlinedAt: !1229)
!1264 = !DILocation(line: 135, column: 5, scope: !1181, inlinedAt: !1229)
!1265 = !DILocation(line: 136, column: 1, scope: !1181, inlinedAt: !1229)
!1266 = !DILocation(line: 164, column: 24, scope: !1220, atomGroup: 7, atomRank: 2)
!1267 = !DILocation(line: 164, column: 17, scope: !1220)
!1268 = !DILocation(line: 164, column: 5, scope: !1220)
!1269 = !DILocation(line: 164, column: 23, scope: !1220, atomGroup: 7, atomRank: 1)
!1270 = !DILocation(line: 165, column: 39, scope: !1220, atomGroup: 8, atomRank: 3)
!1271 = !DILocation(line: 165, column: 39, scope: !1220, atomGroup: 8, atomRank: 2)
!1272 = !DILocation(line: 166, column: 8, scope: !1220)
!1273 = !DILocation(line: 166, column: 13, scope: !1220, atomGroup: 9, atomRank: 1)
!1274 = !DILocation(line: 166, column: 30, scope: !1220)
!1275 = !DILocation(line: 166, column: 30, scope: !1220, atomGroup: 10, atomRank: 2)
!1276 = !DILocation(line: 166, column: 24, scope: !1220)
!1277 = !DILocation(line: 166, column: 26, scope: !1220, atomGroup: 10, atomRank: 1)
!1278 = !DILocation(line: 166, column: 39, scope: !1220)
!1279 = !DILocation(line: 166, column: 47, scope: !1220, atomGroup: 11, atomRank: 1)
!1280 = !DILocation(line: 167, column: 14, scope: !1220, atomGroup: 12, atomRank: 1)
!1281 = !DILocation(line: 168, column: 30, scope: !1282)
!1282 = distinct !DILexicalBlock(scope: !1220, file: !7, line: 168, column: 8)
!1283 = !DILocation(line: 168, column: 9, scope: !1282)
!1284 = !DILocation(line: 168, column: 9, scope: !1282, atomGroup: 13, atomRank: 2)
!1285 = !DILocation(line: 168, column: 8, scope: !1282, atomGroup: 13, atomRank: 1)
!1286 = !DILocation(line: 168, column: 49, scope: !1287, atomGroup: 14, atomRank: 1)
!1287 = distinct !DILexicalBlock(scope: !1282, file: !7, line: 168, column: 39)
!1288 = !DILocation(line: 168, column: 60, scope: !1287, atomGroup: 15, atomRank: 1)
!1289 = !DILocation(line: 168, column: 64, scope: !1287, atomGroup: 16, atomRank: 1)
!1290 = !DILocation(line: 169, column: 5, scope: !1220)
!1291 = !DILocation(line: 169, column: 35, scope: !1220)
!1292 = !DILocation(line: 170, column: 43, scope: !1293)
!1293 = distinct !DILexicalBlock(scope: !1220, file: !7, line: 170, column: 5)
!1294 = !DILocation(line: 171, column: 5, scope: !1220)
!1295 = !DILocation(line: 172, column: 16, scope: !1220, atomGroup: 22, atomRank: 2)
!1296 = !DILocation(line: 173, column: 5, scope: !1220)
!1297 = !DILocation(line: 174, column: 5, scope: !1220)
!1298 = !DILocation(line: 175, column: 58, scope: !1220)
!1299 = !DILocation(line: 175, column: 64, scope: !1220)
!1300 = !DILocation(line: 175, column: 5, scope: !1220)
!1301 = !DILocation(line: 176, column: 1, scope: !1220)
!1302 = !DILocation(line: 176, column: 1, scope: !1220, atomGroup: 23, atomRank: 1)
!1303 = distinct !DISubprogram(name: "BulmaHide", scope: !7, file: !7, line: 214, type: !113, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1304 = !DILocation(line: 142, column: 8, scope: !861, inlinedAt: !1305)
!1305 = distinct !DILocation(line: 214, column: 22, scope: !1303)
!1306 = !DILocation(line: 142, column: 8, scope: !861, inlinedAt: !1305, atomGroup: 1, atomRank: 1)
!1307 = !DILocation(line: 142, column: 21, scope: !866, inlinedAt: !1305)
!1308 = !DILocation(line: 142, column: 61, scope: !866, inlinedAt: !1305, atomGroup: 2, atomRank: 1)
!1309 = !DILocation(line: 142, column: 64, scope: !866, inlinedAt: !1305)
!1310 = !DILocation(line: 214, column: 38, scope: !1303)
!1311 = !DILocation(line: 214, column: 83, scope: !1303, atomGroup: 1, atomRank: 1)
!1312 = !DISubprogram(name: "Port_RulesView", scope: !7, file: !7, line: 14, type: !1313, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1313 = !DISubroutineType(types: !1314)
!1314 = !{null, !31, !31, !31, !31, !1315, !1315, !1315, !31}
!1315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1316, size: 64)
!1316 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !31)
!1317 = distinct !DISubprogram(name: "BulmaRotating", scope: !7, file: !7, line: 216, type: !149, scopeLine: 216, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1318 = !DILocation(line: 216, column: 32, scope: !1317)
!1319 = !DILocation(line: 216, column: 44, scope: !1317, atomGroup: 2, atomRank: 1)
!1320 = !DILocation(line: 216, column: 44, scope: !1317, atomGroup: 1, atomRank: 2)
!1321 = !DILocation(line: 216, column: 25, scope: !1317, atomGroup: 1, atomRank: 1)
!1322 = distinct !DISubprogram(name: "BulmaEnd", scope: !7, file: !7, line: 218, type: !113, scopeLine: 218, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1323 = !DILocation(line: 142, column: 8, scope: !861, inlinedAt: !1324)
!1324 = distinct !DILocation(line: 214, column: 22, scope: !1303, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 218, column: 21, scope: !1322)
!1326 = !DILocation(line: 142, column: 8, scope: !861, inlinedAt: !1324, atomGroup: 1, atomRank: 1)
!1327 = !DILocation(line: 142, column: 21, scope: !866, inlinedAt: !1324)
!1328 = !DILocation(line: 142, column: 61, scope: !866, inlinedAt: !1324, atomGroup: 2, atomRank: 1)
!1329 = !DILocation(line: 142, column: 64, scope: !866, inlinedAt: !1324)
!1330 = !DILocation(line: 214, column: 38, scope: !1303, inlinedAt: !1325)
!1331 = !DILocation(line: 218, column: 65, scope: !1322, atomGroup: 4, atomRank: 1)
!1332 = !DILocation(line: 218, column: 59, scope: !1322, atomGroup: 3, atomRank: 1)
!1333 = !DILocation(line: 218, column: 53, scope: !1322, atomGroup: 2, atomRank: 1)
!1334 = !DILocation(line: 218, column: 41, scope: !1322, atomGroup: 1, atomRank: 1)
!1335 = !DILocation(line: 218, column: 91, scope: !1322, atomGroup: 7, atomRank: 1)
!1336 = !DILocation(line: 218, column: 80, scope: !1322, atomGroup: 6, atomRank: 1)
!1337 = !DILocation(line: 218, column: 73, scope: !1322, atomGroup: 5, atomRank: 1)
!1338 = !DILocation(line: 218, column: 104, scope: !1322, atomGroup: 8, atomRank: 1)
!1339 = !DILocation(line: 218, column: 107, scope: !1322, atomGroup: 9, atomRank: 1)
!1340 = !DISubprogram(name: "Rand_Range", scope: !7, file: !7, line: 13, type: !193, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1341 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !7, file: !7, line: 139, type: !149, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1342 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !7, file: !7, line: 138, type: !1343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{!649, !31}
!1345 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !7, file: !7, line: 9, type: !1346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1346 = !DISubroutineType(types: !1347)
!1347 = !{null, !31, !661}
!1348 = !DISubprogram(name: "Port_atan2f", scope: !7, file: !7, line: 138, type: !1349, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1349 = !DISubroutineType(types: !1350)
!1350 = !{!649, !649, !649}
!1351 = !DISubprogram(name: "BtlFacade_SetFixedCamera", scope: !7, file: !7, line: 137, type: !1352, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1352 = !DISubroutineType(types: !1353)
!1353 = !{null, !661, !661}
!1354 = !DISubprogram(name: "BtlFacade_ClearFixedCamera", scope: !7, file: !7, line: 137, type: !113, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1355 = !DISubprogram(name: "Port_TeamShotPlace", scope: !7, file: !7, line: 9, type: !1356, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1356 = !DISubroutineType(types: !1357)
!1357 = !{null, !31, !661, !661}
!1358 = !DISubprogram(name: "Port_StoryCommitSampledRoot", scope: !7, file: !7, line: 10, type: !1359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1359 = !DISubroutineType(types: !1360)
!1360 = !{null, !31}
!1361 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !308, file: !308, line: 200, type: !1362, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1362 = !DISubroutineType(types: !1363)
!1363 = !{!1364, !466}
!1364 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !346, size: 64)
!1365 = !DISubprogram(name: "BtlCtrl_UseTechnique", scope: !7, file: !7, line: 12, type: !259, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1366 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !7, file: !7, line: 10, type: !1367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1367 = !DISubroutineType(types: !1368)
!1368 = !{null, !299, !31}
!1369 = !DISubprogram(name: "BtlAct_GetTechniqueAction", scope: !7, file: !7, line: 12, type: !1370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1370 = !DISubroutineType(types: !1371)
!1371 = !{!31, !299, !31}
!1372 = !DISubprogram(name: "BtlAct_Request", scope: !7, file: !7, line: 10, type: !1367, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
