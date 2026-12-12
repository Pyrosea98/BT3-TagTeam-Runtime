; ModuleID = '/tmp/bt3/src/menu/menu_o_c.c'
source_filename = "/tmp/bt3/src/menu/menu_o_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.UoMember = type { [6 x i32], i32, i32, [8 x i16] }

@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc3 = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ub_SetupTeam() local_unnamed_addr #0 !dbg !68 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !75
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1604, !dbg !76
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !77
    #dbg_value(i32 %3, !74, !DIExpression(), !78)
  tail call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %3, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #2, !dbg !79
    #dbg_value(i32 0, !73, !DIExpression(), !78)
  %4 = icmp sgt i32 %3, 0, !dbg !80
  br i1 %4, label %5, label %18, !dbg !82

5:                                                ; preds = %0, %5
  %6 = phi i32 [ %16, %5 ], [ 0, %0 ]
    #dbg_value(i32 %6, !73, !DIExpression(), !78)
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !83
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1088, !dbg !85
  %9 = getelementptr inbounds nuw %struct.UoMember, ptr addrspace(271) %8, i32 %6, !dbg !86
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !87
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !87
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !88
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !88
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 32, !dbg !89
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !90
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef %6, i32 noundef %11, i32 noundef %13, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef %15) #2, !dbg !91
  %16 = add nuw nsw i32 %6, 1, !dbg !92
    #dbg_value(i32 %16, !73, !DIExpression(), !78)
  %17 = icmp eq i32 %16, %3, !dbg !93
  br i1 %17, label %18, label %5, !dbg !94, !llvm.loop !95

18:                                               ; preds = %5, %0
  tail call void @BattleSetup_Finish() #2, !dbg !98
  ret void, !dbg !99
}

; Function Attrs: noimplicitfloat
declare !dbg !100 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !104 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !109 dso_local void @BattleSetup_Finish() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ub_SetupSolo() local_unnamed_addr #0 !dbg !110 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !111
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1116, !dbg !112
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !112
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1112, !dbg !113
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !113
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120, !dbg !114
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !115
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %3, i32 noundef %5, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef %7) #2, !dbg !116
  tail call void @BattleSetup_Finish() #2, !dbg !117
  ret void, !dbg !118
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Ub_SetupSolo2() local_unnamed_addr #0 !dbg !119 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !120
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1116, !dbg !121
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !121
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1112, !dbg !122
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !122
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1120, !dbg !123
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !124
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %3, i32 noundef %5, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef %7) #2, !dbg !125
  tail call void @BattleSetup_Finish() #2, !dbg !126
  ret void, !dbg !127
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Ub_Main() local_unnamed_addr #0 !dbg !128 {
    #dbg_value(i32 0, !132, !DIExpression(), !135)
    #dbg_value(i32 1, !133, !DIExpression(), !135)
  br label %1, !dbg !136

1:                                                ; preds = %199, %0
  %2 = phi i32 [ 1, %0 ], [ %201, %199 ], !dbg !137
    #dbg_value(i32 %2, !133, !DIExpression(), !135)
    #dbg_value(i32 0, !132, !DIExpression(), !135)
  %3 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !138
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !141
  br i1 %4, label %5, label %12, !dbg !142

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !143
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !145
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !145
  %9 = add nsw i32 %8, 3, !dbg !146
  %10 = tail call ptr @File_LoadSync(i32 noundef %9, ptr noundef null, i32 noundef 0) #2, !dbg !147
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !148
  store ptr addrspace(271) %11, ptr @gMenuArc3, align 4, !dbg !149
  br label %12, !dbg !150

12:                                               ; preds = %5, %1
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !151
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !152
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !153
  switch i32 %15, label %199 [
    i32 13, label %16
    i32 14, label %28
    i32 15, label %34
    i32 16, label %71
    i32 17, label %75
    i32 18, label %81
    i32 19, label %98
    i32 20, label %102
    i32 21, label %110
    i32 22, label %116
    i32 23, label %123
    i32 24, label %134
    i32 25, label %151
    i32 26, label %157
    i32 27, label %164
    i32 28, label %168
    i32 29, label %174
    i32 30, label %191
  ], !dbg !154

16:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !155
  %17 = tail call i32 @UbMenu_Run(i32 noundef 1) #2, !dbg !157
    #dbg_value(i32 %17, !134, !DIExpression(), !135)
  switch i32 %17, label %195 [
    i32 0, label %21
    i32 1, label %22
    i32 2, label %18
    i32 3, label %19
    i32 4, label %20
  ], !dbg !158

18:                                               ; preds = %16
  br label %22, !dbg !160

19:                                               ; preds = %16
  br label %22, !dbg !163

20:                                               ; preds = %16
  br label %22, !dbg !164

21:                                               ; preds = %16
    #dbg_value(i32 0, !133, !DIExpression(), !135)
    #dbg_value(i32 1, !132, !DIExpression(), !135)
  br label %22

22:                                               ; preds = %16, %21, %20, %19, %18
  %23 = phi i32 [ 4, %21 ], [ 14, %18 ], [ 17, %19 ], [ 24, %20 ], [ 20, %16 ]
  %24 = phi i32 [ 1, %21 ], [ 0, %18 ], [ 0, %19 ], [ 0, %20 ], [ 0, %16 ]
  %25 = phi i32 [ 0, %21 ], [ %2, %18 ], [ %2, %19 ], [ %2, %20 ], [ %2, %16 ]
  %26 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !165
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !165
  store i32 %23, ptr addrspace(271) %27, align 4, !dbg !165
  br label %195, !dbg !166

28:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !167
  %29 = tail call i32 @MisSel_Run(i32 noundef 2) #2, !dbg !168
  %30 = icmp eq i32 %29, 0, !dbg !170
  %31 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !171
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !171
  %33 = select i1 %30, i32 13, i32 15
  store i32 %33, ptr addrspace(271) %32, align 4, !dbg !171
  br label %195, !dbg !172

34:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !173
  %35 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !174
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1604, !dbg !176
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !176
  %38 = icmp sgt i32 %37, 1, !dbg !177
  br i1 %38, label %39, label %41, !dbg !178

39:                                               ; preds = %34
  %40 = tail call i32 @UbTeamSel_Run(i32 noundef 4) #2, !dbg !179
    #dbg_value(i32 %40, !134, !DIExpression(), !135)
  br label %43, !dbg !181

41:                                               ; preds = %34
  %42 = tail call i32 @SoloSel_Run(i32 noundef 4) #2, !dbg !182
    #dbg_value(i32 %42, !134, !DIExpression(), !135)
  br label %43

43:                                               ; preds = %41, %39
  %44 = phi i32 [ %40, %39 ], [ %42, %41 ], !dbg !184
    #dbg_value(i32 %44, !134, !DIExpression(), !135)
  %45 = icmp eq i32 %44, 0, !dbg !185
  %46 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !187
  br i1 %45, label %66, label %47, !dbg !188

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1604, !dbg !189
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !192
    #dbg_value(i32 %49, !74, !DIExpression(), !193)
  tail call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef %49, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #2, !dbg !194
    #dbg_value(i32 0, !73, !DIExpression(), !193)
  %50 = icmp sgt i32 %49, 0, !dbg !195
  br i1 %50, label %51, label %64, !dbg !196

51:                                               ; preds = %47, %51
  %52 = phi i32 [ %62, %51 ], [ 0, %47 ]
    #dbg_value(i32 %52, !73, !DIExpression(), !193)
  %53 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !197
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 1088, !dbg !198
  %55 = getelementptr inbounds nuw %struct.UoMember, ptr addrspace(271) %54, i32 %52, !dbg !199
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 28, !dbg !200
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !200
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 24, !dbg !201
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !201
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 32, !dbg !202
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !203
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef %52, i32 noundef %57, i32 noundef %59, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef %61) #2, !dbg !204
  %62 = add nuw nsw i32 %52, 1, !dbg !205
    #dbg_value(i32 %62, !73, !DIExpression(), !193)
  %63 = icmp eq i32 %62, %49, !dbg !206
  br i1 %63, label %64, label %51, !dbg !207, !llvm.loop !208

64:                                               ; preds = %51, %47
  tail call void @BattleSetup_Finish() #2, !dbg !211
    #dbg_value(i32 1, !132, !DIExpression(), !135)
  %65 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !212
  br label %66, !dbg !213

66:                                               ; preds = %43, %64
  %67 = phi ptr addrspace(271) [ %65, %64 ], [ %46, %43 ]
  %68 = phi i32 [ 16, %64 ], [ 14, %43 ]
  %69 = phi i32 [ 1, %64 ], [ 0, %43 ], !dbg !135
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 24, !dbg !187
  store i32 %68, ptr addrspace(271) %70, align 4, !dbg !187
    #dbg_value(i32 %69, !132, !DIExpression(), !135)
  br label %195, !dbg !214

71:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !215
  %72 = tail call i32 @MisResult_Run(i32 noundef 3) #2, !dbg !216
  %73 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !217
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 24, !dbg !218
  store i32 14, ptr addrspace(271) %74, align 4, !dbg !219
  br label %195, !dbg !220

75:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !221
  %76 = tail call i32 @SurvSel_Run(i32 noundef 2) #2, !dbg !222
  %77 = icmp eq i32 %76, 0, !dbg !224
  %78 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !225
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 24, !dbg !225
  %80 = select i1 %77, i32 13, i32 18
  store i32 %80, ptr addrspace(271) %79, align 4, !dbg !225
  br label %195, !dbg !226

81:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !227
  %82 = tail call i32 @SoloSel_Run(i32 noundef 4) #2, !dbg !228
  %83 = icmp eq i32 %82, 0, !dbg !230
  %84 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !231
  br i1 %83, label %93, label %85, !dbg !232

85:                                               ; preds = %81
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1116, !dbg !233
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !233
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1112, !dbg !236
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !236
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 1120, !dbg !237
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !238
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %87, i32 noundef %89, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef %91) #2, !dbg !239
  tail call void @BattleSetup_Finish() #2, !dbg !240
    #dbg_value(i32 1, !132, !DIExpression(), !135)
  %92 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !241
  br label %93, !dbg !242

93:                                               ; preds = %81, %85
  %94 = phi ptr addrspace(271) [ %92, %85 ], [ %84, %81 ]
  %95 = phi i32 [ 19, %85 ], [ 17, %81 ]
  %96 = phi i32 [ 1, %85 ], [ 0, %81 ], !dbg !135
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 24, !dbg !231
  store i32 %95, ptr addrspace(271) %97, align 4, !dbg !231
    #dbg_value(i32 %96, !132, !DIExpression(), !135)
  br label %195, !dbg !243

98:                                               ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !244
  %99 = tail call i32 @SurvResult_Run(i32 noundef 3) #2, !dbg !245
  %100 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !246
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 24, !dbg !247
  store i32 17, ptr addrspace(271) %101, align 4, !dbg !248
  br label %195, !dbg !249

102:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !250
  %103 = tail call i32 @SimTop_Run(i32 noundef 5) #2, !dbg !251
    #dbg_value(i32 %103, !134, !DIExpression(), !135)
  %104 = icmp eq i32 %103, 0, !dbg !252
  %105 = icmp eq i32 %103, 2, !dbg !254
  %106 = select i1 %105, i32 22, i32 21, !dbg !254
  %107 = select i1 %104, i32 13, i32 %106, !dbg !254
  %108 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !255
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 24, !dbg !255
  store i32 %107, ptr addrspace(271) %109, align 4, !dbg !255
  br label %195, !dbg !256

110:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !257
  %111 = tail call i32 @SoloSel_Run(i32 noundef 4) #2, !dbg !258
  %112 = icmp eq i32 %111, 0, !dbg !260
  %113 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !261
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 24, !dbg !261
  %115 = select i1 %112, i32 20, i32 22
  store i32 %115, ptr addrspace(271) %114, align 4, !dbg !261
  br label %195, !dbg !262

116:                                              ; preds = %12
  %117 = tail call i32 @SimDay_Run(i32 noundef 0) #2, !dbg !263
  %118 = icmp ne i32 %117, 0, !dbg !265
  %119 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !266
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 24, !dbg !266
  %121 = select i1 %118, i32 23, i32 13
  %122 = zext i1 %118 to i32
  store i32 %121, ptr addrspace(271) %120, align 4, !dbg !266
    #dbg_value(i32 %122, !132, !DIExpression(), !135)
  br label %195, !dbg !267

123:                                              ; preds = %12
  %124 = tail call i32 @SimResult_Run(i32 noundef 3) #2, !dbg !268
  %125 = icmp eq i32 %124, 0, !dbg !270
  %126 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !271
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 24, !dbg !271
  br i1 %125, label %129, label %128, !dbg !272

128:                                              ; preds = %123
  store i32 20, ptr addrspace(271) %127, align 4, !dbg !273
  br label %195, !dbg !275

129:                                              ; preds = %123
  store i32 22, ptr addrspace(271) %127, align 4, !dbg !276
  %130 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !278
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1652, !dbg !279
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !280
  %133 = add nsw i32 %132, 1, !dbg !281
  store i32 %133, ptr addrspace(271) %131, align 4, !dbg !282
  br label %195

134:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !283
  %135 = tail call i32 @DiscFusion_Run(i32 noundef 6) #2, !dbg !284
  %136 = icmp eq i32 %135, 0, !dbg !286
  %137 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !287
  br i1 %136, label %147, label %138, !dbg !288

138:                                              ; preds = %134
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1600, !dbg !289
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !289
  %141 = icmp eq i32 %140, 0, !dbg !292
  br i1 %141, label %142, label %147, !dbg !293

142:                                              ; preds = %138
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 1604, !dbg !294
  store i32 1, ptr addrspace(271) %143, align 4, !dbg !296
  %144 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !297
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 1608, !dbg !298
  store i32 0, ptr addrspace(271) %145, align 4, !dbg !299
  %146 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !300
  br label %147, !dbg !301

147:                                              ; preds = %134, %138, %142
  %148 = phi ptr addrspace(271) [ %146, %142 ], [ %137, %138 ], [ %137, %134 ]
  %149 = phi i32 [ 25, %142 ], [ 28, %138 ], [ 13, %134 ]
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 24, !dbg !287
  store i32 %149, ptr addrspace(271) %150, align 4, !dbg !287
  br label %195, !dbg !302

151:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !303
  %152 = tail call i32 @SoloSel_Run(i32 noundef 4) #2, !dbg !304
  %153 = icmp eq i32 %152, 0, !dbg !306
  %154 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !307
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 24, !dbg !307
  %156 = select i1 %153, i32 24, i32 26
  store i32 %156, ptr addrspace(271) %155, align 4, !dbg !307
  br label %195, !dbg !308

157:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !309
  %158 = tail call i32 @UbRank_Run(i32 noundef 0) #2, !dbg !310
  %159 = icmp ne i32 %158, 0, !dbg !312
  %160 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !313
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 24, !dbg !313
  %162 = select i1 %159, i32 27, i32 24
  %163 = zext i1 %159 to i32
  store i32 %162, ptr addrspace(271) %161, align 4, !dbg !313
    #dbg_value(i32 %163, !132, !DIExpression(), !135)
  br label %195, !dbg !314

164:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !315
  %165 = tail call i32 @UbResult_Run(i32 noundef 3) #2, !dbg !316
  %166 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !317
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 24, !dbg !318
  store i32 26, ptr addrspace(271) %167, align 4, !dbg !319
  br label %195, !dbg !320

168:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !321
  %169 = tail call i32 @UbzSel_Run(i32 noundef 0) #2, !dbg !322
  %170 = icmp eq i32 %169, 0, !dbg !324
  %171 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !325
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 24, !dbg !325
  %173 = select i1 %170, i32 24, i32 29
  store i32 %173, ptr addrspace(271) %172, align 4, !dbg !325
  br label %195, !dbg !326

174:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !327
  %175 = tail call i32 @SoloSel_Run(i32 noundef 4) #2, !dbg !328
  %176 = icmp eq i32 %175, 0, !dbg !330
  %177 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !331
  br i1 %176, label %186, label %178, !dbg !332

178:                                              ; preds = %174
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1116, !dbg !333
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !333
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1112, !dbg !336
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !336
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1120, !dbg !337
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !338
  tail call void @BattleSetup_SetMember(i32 noundef 0, i32 noundef 0, i32 noundef %180, i32 noundef %182, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef %184) #2, !dbg !339
  tail call void @BattleSetup_Finish() #2, !dbg !340
    #dbg_value(i32 1, !132, !DIExpression(), !135)
  %185 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !341
  br label %186, !dbg !342

186:                                              ; preds = %174, %178
  %187 = phi ptr addrspace(271) [ %185, %178 ], [ %177, %174 ]
  %188 = phi i32 [ 30, %178 ], [ 28, %174 ]
  %189 = phi i32 [ 1, %178 ], [ 0, %174 ], !dbg !135
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 24, !dbg !331
  store i32 %188, ptr addrspace(271) %190, align 4, !dbg !331
    #dbg_value(i32 %189, !132, !DIExpression(), !135)
  br label %195, !dbg !343

191:                                              ; preds = %12
  tail call void @Bgm_Play(i32 noundef 68379) #2, !dbg !344
  %192 = tail call i32 @UbResult_Run(i32 noundef 3) #2, !dbg !345
  %193 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !346
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 24, !dbg !347
  store i32 28, ptr addrspace(271) %194, align 4, !dbg !348
  br label %195, !dbg !349

195:                                              ; preds = %128, %129, %16, %22, %28, %66, %71, %75, %93, %98, %102, %110, %116, %147, %151, %157, %164, %168, %186, %191
  %196 = phi i32 [ 0, %191 ], [ %189, %186 ], [ 0, %168 ], [ 0, %164 ], [ %163, %157 ], [ 0, %151 ], [ 0, %147 ], [ %24, %22 ], [ %122, %116 ], [ 0, %110 ], [ 0, %102 ], [ 0, %98 ], [ %96, %93 ], [ 0, %75 ], [ 0, %71 ], [ %69, %66 ], [ 0, %28 ], [ 0, %16 ], [ 0, %129 ], [ 0, %128 ]
  %197 = phi i32 [ %2, %191 ], [ %2, %186 ], [ %2, %168 ], [ %2, %164 ], [ %2, %157 ], [ %2, %151 ], [ %2, %147 ], [ %25, %22 ], [ %2, %116 ], [ %2, %110 ], [ %2, %102 ], [ %2, %98 ], [ %2, %93 ], [ %2, %75 ], [ %2, %71 ], [ %2, %66 ], [ %2, %28 ], [ %2, %16 ], [ %2, %129 ], [ %2, %128 ]
  tail call void @Adx_StopAll() #2, !dbg !350
  %198 = icmp eq i32 %196, 0, !dbg !351
  br label %199, !dbg !352

199:                                              ; preds = %195, %12
  %200 = phi i1 [ true, %12 ], [ %198, %195 ], !dbg !135
  %201 = phi i32 [ %2, %12 ], [ %197, %195 ], !dbg !137
    #dbg_value(i32 %201, !133, !DIExpression(), !135)
    #dbg_value(i32 poison, !132, !DIExpression(), !135)
  %202 = tail call i32 @sceGsSyncPath(i32 noundef 0, i16 noundef 0) #2, !dbg !352
  br i1 %200, label %1, label %203, !dbg !353, !llvm.loop !354

203:                                              ; preds = %199
  %204 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !356
  %205 = icmp eq ptr addrspace(271) %204, null, !dbg !358
  br i1 %205, label %208, label %206, !dbg !359

206:                                              ; preds = %203
  %207 = addrspacecast ptr addrspace(271) %204 to ptr, !dbg !360
  tail call void @Heap_Free(ptr noundef %207) #2, !dbg !362
  store ptr addrspace(271) null, ptr @gMenuArc3, align 4, !dbg !363
  br label %208, !dbg !364

208:                                              ; preds = %206, %203
  ret i32 %201, !dbg !365
}

; Function Attrs: noimplicitfloat
declare !dbg !366 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !370 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !373 dso_local i32 @UbMenu_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !376 dso_local void @Adx_StopAll() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !377 dso_local i32 @MisSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local i32 @UbTeamSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !379 dso_local i32 @SoloSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !380 dso_local i32 @MisResult_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local i32 @SurvSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !382 dso_local i32 @SurvResult_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !383 dso_local i32 @SimTop_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !384 dso_local i32 @SimDay_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !385 dso_local i32 @SimResult_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local i32 @DiscFusion_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !387 dso_local i32 @UbRank_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !388 dso_local i32 @UbResult_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local i32 @UbzSel_Run(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local i32 @sceGsSyncPath(i32 noundef, i16 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !393 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!60, !61, !62, !63, !64, !65, !66}
!llvm.ident = !{!67}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3/src/menu/menu_o_c.c", directory: "/tmp/bt3")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoProgress", file: !5, line: 95, baseType: !6)
!5 = !DIFile(filename: "include/menu/menu_o.h", directory: "/tmp/bt3")
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoProgress", file: !5, line: 75, size: 13408, elements: !7)
!7 = !{!8, !12, !13, !17, !18, !19, !25, !44, !48, !49, !50, !51, !52, !56, !57, !58, !59}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !6, file: !5, line: 76, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !6, file: !5, line: 77, baseType: !9, size: 32, offset: 32)
!13 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !6, file: !5, line: 78, baseType: !14, size: 96, offset: 64)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 96, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 3)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !6, file: !5, line: 79, baseType: !9, size: 32, offset: 160)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !6, file: !5, line: 80, baseType: !9, size: 32, offset: 192)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !6, file: !5, line: 81, baseType: !20, size: 8480, offset: 224)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 8480, elements: !23)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !22)
!22 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 1060)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !6, file: !5, line: 82, baseType: !26, size: 1920, offset: 8704)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 1920, elements: !42)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoMember", file: !5, line: 73, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoMember", file: !5, line: 68, size: 384, elements: !29)
!29 = !{!30, !34, !35, !36}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !28, file: !5, line: 69, baseType: !31, size: 192)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 6)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !28, file: !5, line: 70, baseType: !9, size: 32, offset: 192)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !28, file: !5, line: 71, baseType: !9, size: 32, offset: 224)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !28, file: !5, line: 72, baseType: !37, size: 128, offset: 256)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 128, elements: !40)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !39)
!39 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!40 = !{!41}
!41 = !DISubrange(count: 8)
!42 = !{!43}
!43 = !DISubrange(count: 5)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk530", scope: !6, file: !5, line: 83, baseType: !45, size: 2144, offset: 10624)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 2144, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 268)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "missionPage", scope: !6, file: !5, line: 84, baseType: !9, size: 32, offset: 12768)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !6, file: !5, line: 85, baseType: !9, size: 32, offset: 12800)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !6, file: !5, line: 87, baseType: !9, size: 32, offset: 12832)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !6, file: !5, line: 88, baseType: !9, size: 32, offset: 12864)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk64C", scope: !6, file: !5, line: 89, baseType: !53, size: 320, offset: 12896)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 320, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 40)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk674", scope: !6, file: !5, line: 90, baseType: !9, size: 32, offset: 13216)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk678", scope: !6, file: !5, line: 91, baseType: !14, size: 96, offset: 13248)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "discFlags", scope: !6, file: !5, line: 92, baseType: !9, size: 32, offset: 13344)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "course", scope: !6, file: !5, line: 94, baseType: !9, size: 32, offset: 13376)
!60 = !{i32 7, !"Dwarf Version", i32 4}
!61 = !{i32 2, !"Debug Info Version", i32 3}
!62 = !{i32 1, !"wchar_size", i32 2}
!63 = !{i32 8, !"PIC Level", i32 2}
!64 = !{i32 7, !"uwtable", i32 2}
!65 = !{i32 1, !"MaxTLSAlign", i32 65536}
!66 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!67 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!68 = distinct !DISubprogram(name: "Ub_SetupTeam", scope: !69, file: !69, line: 28, type: !70, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !72, keyInstructions: true)
!69 = !DIFile(filename: "src/menu/menu_o_c.c", directory: "/tmp/bt3")
!70 = !DISubroutineType(types: !71)
!71 = !{null}
!72 = !{!73, !74}
!73 = !DILocalVariable(name: "i", scope: !68, file: !69, line: 29, type: !9)
!74 = !DILocalVariable(name: "count", scope: !68, file: !69, line: 30, type: !9)
!75 = !DILocation(line: 30, column: 48, scope: !68)
!76 = !DILocation(line: 30, column: 60, scope: !68)
!77 = !DILocation(line: 30, column: 60, scope: !68, atomGroup: 1, atomRank: 2)
!78 = !DILocation(line: 0, scope: !68)
!79 = !DILocation(line: 32, column: 5, scope: !68)
!80 = !DILocation(line: 33, column: 19, scope: !81, atomGroup: 101, atomRank: 1)
!81 = distinct !DILexicalBlock(scope: !68, file: !69, line: 33, column: 5)
!82 = !DILocation(line: 33, column: 5, scope: !68, atomGroup: 102, atomRank: 1)
!83 = !DILocation(line: 34, column: 68, scope: !84)
!84 = distinct !DILexicalBlock(scope: !81, file: !69, line: 33, column: 33)
!85 = !DILocation(line: 34, column: 80, scope: !84)
!86 = !DILocation(line: 34, column: 37, scope: !84)
!87 = !DILocation(line: 34, column: 88, scope: !84)
!88 = !DILocation(line: 34, column: 146, scope: !84)
!89 = !DILocation(line: 35, column: 82, scope: !84)
!90 = !DILocation(line: 35, column: 31, scope: !84)
!91 = !DILocation(line: 34, column: 9, scope: !84)
!92 = !DILocation(line: 33, column: 29, scope: !81, atomGroup: 5, atomRank: 2)
!93 = !DILocation(line: 33, column: 19, scope: !81, atomGroup: 3, atomRank: 1)
!94 = !DILocation(line: 33, column: 5, scope: !68, atomGroup: 4, atomRank: 1)
!95 = distinct !{!95, !96, !97}
!96 = !DILocation(line: 33, column: 5, scope: !68)
!97 = !DILocation(line: 36, column: 5, scope: !68)
!98 = !DILocation(line: 37, column: 5, scope: !68)
!99 = !DILocation(line: 38, column: 1, scope: !68, atomGroup: 7, atomRank: 1)
!100 = !DISubprogram(name: "BattleSetup_SetSide", scope: !5, file: !5, line: 49, type: !101, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!101 = !DISubroutineType(types: !102)
!102 = !{null, !9, !9, !9, !9, !9, !9, !9, !103}
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!104 = !DISubprogram(name: "BattleSetup_SetMember", scope: !5, file: !5, line: 51, type: !105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!105 = !DISubroutineType(types: !106)
!106 = !{null, !9, !9, !9, !9, !9, !9, !107, !103}
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !108)
!108 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!109 = !DISubprogram(name: "BattleSetup_Finish", scope: !5, file: !5, line: 53, type: !70, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!110 = distinct !DISubprogram(name: "Ub_SetupSolo", scope: !69, file: !69, line: 41, type: !70, scopeLine: 41, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!111 = !DILocation(line: 42, column: 64, scope: !110)
!112 = !DILocation(line: 42, column: 84, scope: !110)
!113 = !DILocation(line: 42, column: 142, scope: !110)
!114 = !DILocation(line: 42, column: 221, scope: !110)
!115 = !DILocation(line: 42, column: 170, scope: !110)
!116 = !DILocation(line: 42, column: 5, scope: !110)
!117 = !DILocation(line: 43, column: 5, scope: !110)
!118 = !DILocation(line: 44, column: 1, scope: !110, atomGroup: 1, atomRank: 1)
!119 = distinct !DISubprogram(name: "Ub_SetupSolo2", scope: !69, file: !69, line: 47, type: !70, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!120 = !DILocation(line: 48, column: 64, scope: !119)
!121 = !DILocation(line: 48, column: 84, scope: !119)
!122 = !DILocation(line: 48, column: 142, scope: !119)
!123 = !DILocation(line: 48, column: 221, scope: !119)
!124 = !DILocation(line: 48, column: 170, scope: !119)
!125 = !DILocation(line: 48, column: 5, scope: !119)
!126 = !DILocation(line: 49, column: 5, scope: !119)
!127 = !DILocation(line: 50, column: 1, scope: !119, atomGroup: 1, atomRank: 1)
!128 = distinct !DISubprogram(name: "Ub_Main", scope: !69, file: !69, line: 56, type: !129, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !131, keyInstructions: true)
!129 = !DISubroutineType(types: !130)
!130 = !{!9}
!131 = !{!132, !133, !134}
!132 = !DILocalVariable(name: "done", scope: !128, file: !69, line: 57, type: !9)
!133 = !DILocalVariable(name: "result", scope: !128, file: !69, line: 58, type: !9)
!134 = !DILocalVariable(name: "r", scope: !128, file: !69, line: 59, type: !9)
!135 = !DILocation(line: 0, scope: !128)
!136 = !DILocation(line: 61, column: 5, scope: !128)
!137 = !DILocation(line: 58, column: 9, scope: !128, atomGroup: 2, atomRank: 1)
!138 = !DILocation(line: 62, column: 13, scope: !139)
!139 = distinct !DILexicalBlock(scope: !140, file: !69, line: 62, column: 13)
!140 = distinct !DILexicalBlock(scope: !128, file: !69, line: 61, column: 8)
!141 = !DILocation(line: 62, column: 23, scope: !139, atomGroup: 3, atomRank: 2)
!142 = !DILocation(line: 62, column: 23, scope: !139, atomGroup: 3, atomRank: 1)
!143 = !DILocation(line: 63, column: 70, scope: !144)
!144 = distinct !DILexicalBlock(scope: !139, file: !69, line: 62, column: 29)
!145 = !DILocation(line: 63, column: 82, scope: !144)
!146 = !DILocation(line: 63, column: 91, scope: !144)
!147 = !DILocation(line: 63, column: 25, scope: !144, atomGroup: 4, atomRank: 3)
!148 = !DILocation(line: 63, column: 25, scope: !144, atomGroup: 4, atomRank: 2)
!149 = !DILocation(line: 63, column: 23, scope: !144, atomGroup: 4, atomRank: 1)
!150 = !DILocation(line: 64, column: 9, scope: !144)
!151 = !DILocation(line: 65, column: 48, scope: !140)
!152 = !DILocation(line: 65, column: 60, scope: !140)
!153 = !DILocation(line: 65, column: 60, scope: !140, atomGroup: 5, atomRank: 2)
!154 = !DILocation(line: 65, column: 9, scope: !140, atomGroup: 5, atomRank: 1)
!155 = !DILocation(line: 67, column: 13, scope: !156)
!156 = distinct !DILexicalBlock(scope: !140, file: !69, line: 65, column: 66)
!157 = !DILocation(line: 68, column: 17, scope: !156, atomGroup: 6, atomRank: 2)
!158 = !DILocation(line: 69, column: 17, scope: !159, atomGroup: 7, atomRank: 1)
!159 = distinct !DILexicalBlock(scope: !156, file: !69, line: 69, column: 17)
!160 = !DILocation(line: 76, column: 21, scope: !161, atomGroup: 12, atomRank: 1)
!161 = distinct !DILexicalBlock(scope: !162, file: !69, line: 70, column: 28)
!162 = distinct !DILexicalBlock(scope: !159, file: !69, line: 69, column: 20)
!163 = !DILocation(line: 79, column: 21, scope: !161, atomGroup: 14, atomRank: 1)
!164 = !DILocation(line: 82, column: 21, scope: !161, atomGroup: 16, atomRank: 1)
!165 = !DILocation(line: 0, scope: !159)
!166 = !DILocation(line: 89, column: 13, scope: !156)
!167 = !DILocation(line: 92, column: 13, scope: !156)
!168 = !DILocation(line: 93, column: 17, scope: !169)
!169 = distinct !DILexicalBlock(scope: !156, file: !69, line: 93, column: 17)
!170 = !DILocation(line: 93, column: 17, scope: !169, atomGroup: 21, atomRank: 2)
!171 = !DILocation(line: 0, scope: !169)
!172 = !DILocation(line: 99, column: 13, scope: !156, atomGroup: 24, atomRank: 1)
!173 = !DILocation(line: 101, column: 13, scope: !156)
!174 = !DILocation(line: 102, column: 48, scope: !175)
!175 = distinct !DILexicalBlock(scope: !156, file: !69, line: 102, column: 17)
!176 = !DILocation(line: 102, column: 60, scope: !175)
!177 = !DILocation(line: 102, column: 69, scope: !175, atomGroup: 25, atomRank: 2)
!178 = !DILocation(line: 102, column: 69, scope: !175, atomGroup: 25, atomRank: 1)
!179 = !DILocation(line: 103, column: 21, scope: !180, atomGroup: 26, atomRank: 2)
!180 = distinct !DILexicalBlock(scope: !175, file: !69, line: 102, column: 75)
!181 = !DILocation(line: 104, column: 13, scope: !180)
!182 = !DILocation(line: 105, column: 21, scope: !183, atomGroup: 27, atomRank: 2)
!183 = distinct !DILexicalBlock(scope: !175, file: !69, line: 104, column: 20)
!184 = !DILocation(line: 0, scope: !175)
!185 = !DILocation(line: 107, column: 17, scope: !186, atomGroup: 28, atomRank: 2)
!186 = distinct !DILexicalBlock(scope: !156, file: !69, line: 107, column: 17)
!187 = !DILocation(line: 0, scope: !186)
!188 = !DILocation(line: 107, column: 17, scope: !186, atomGroup: 28, atomRank: 1)
!189 = !DILocation(line: 30, column: 60, scope: !68, inlinedAt: !190)
!190 = distinct !DILocation(line: 108, column: 17, scope: !191)
!191 = distinct !DILexicalBlock(scope: !186, file: !69, line: 107, column: 20)
!192 = !DILocation(line: 30, column: 60, scope: !68, inlinedAt: !190, atomGroup: 1, atomRank: 2)
!193 = !DILocation(line: 0, scope: !68, inlinedAt: !190)
!194 = !DILocation(line: 32, column: 5, scope: !68, inlinedAt: !190)
!195 = !DILocation(line: 33, column: 19, scope: !81, inlinedAt: !190, atomGroup: 101, atomRank: 1)
!196 = !DILocation(line: 33, column: 5, scope: !68, inlinedAt: !190, atomGroup: 102, atomRank: 1)
!197 = !DILocation(line: 34, column: 68, scope: !84, inlinedAt: !190)
!198 = !DILocation(line: 34, column: 80, scope: !84, inlinedAt: !190)
!199 = !DILocation(line: 34, column: 37, scope: !84, inlinedAt: !190)
!200 = !DILocation(line: 34, column: 88, scope: !84, inlinedAt: !190)
!201 = !DILocation(line: 34, column: 146, scope: !84, inlinedAt: !190)
!202 = !DILocation(line: 35, column: 82, scope: !84, inlinedAt: !190)
!203 = !DILocation(line: 35, column: 31, scope: !84, inlinedAt: !190)
!204 = !DILocation(line: 34, column: 9, scope: !84, inlinedAt: !190)
!205 = !DILocation(line: 33, column: 29, scope: !81, inlinedAt: !190, atomGroup: 5, atomRank: 2)
!206 = !DILocation(line: 33, column: 19, scope: !81, inlinedAt: !190, atomGroup: 3, atomRank: 1)
!207 = !DILocation(line: 33, column: 5, scope: !68, inlinedAt: !190, atomGroup: 4, atomRank: 1)
!208 = distinct !{!208, !209, !210}
!209 = !DILocation(line: 33, column: 5, scope: !68, inlinedAt: !190)
!210 = !DILocation(line: 36, column: 5, scope: !68, inlinedAt: !190)
!211 = !DILocation(line: 37, column: 5, scope: !68, inlinedAt: !190)
!212 = !DILocation(line: 110, column: 48, scope: !191)
!213 = !DILocation(line: 111, column: 13, scope: !191)
!214 = !DILocation(line: 115, column: 13, scope: !156, atomGroup: 32, atomRank: 1)
!215 = !DILocation(line: 117, column: 13, scope: !156)
!216 = !DILocation(line: 118, column: 13, scope: !156)
!217 = !DILocation(line: 119, column: 44, scope: !156)
!218 = !DILocation(line: 119, column: 56, scope: !156)
!219 = !DILocation(line: 119, column: 61, scope: !156, atomGroup: 33, atomRank: 1)
!220 = !DILocation(line: 121, column: 13, scope: !156, atomGroup: 34, atomRank: 1)
!221 = !DILocation(line: 123, column: 13, scope: !156)
!222 = !DILocation(line: 124, column: 17, scope: !223)
!223 = distinct !DILexicalBlock(scope: !156, file: !69, line: 124, column: 17)
!224 = !DILocation(line: 124, column: 17, scope: !223, atomGroup: 35, atomRank: 2)
!225 = !DILocation(line: 0, scope: !223)
!226 = !DILocation(line: 130, column: 13, scope: !156, atomGroup: 38, atomRank: 1)
!227 = !DILocation(line: 132, column: 13, scope: !156)
!228 = !DILocation(line: 133, column: 17, scope: !229)
!229 = distinct !DILexicalBlock(scope: !156, file: !69, line: 133, column: 17)
!230 = !DILocation(line: 133, column: 17, scope: !229, atomGroup: 39, atomRank: 2)
!231 = !DILocation(line: 0, scope: !229)
!232 = !DILocation(line: 133, column: 17, scope: !229, atomGroup: 39, atomRank: 1)
!233 = !DILocation(line: 42, column: 84, scope: !110, inlinedAt: !234)
!234 = distinct !DILocation(line: 134, column: 17, scope: !235)
!235 = distinct !DILexicalBlock(scope: !229, file: !69, line: 133, column: 33)
!236 = !DILocation(line: 42, column: 142, scope: !110, inlinedAt: !234)
!237 = !DILocation(line: 42, column: 221, scope: !110, inlinedAt: !234)
!238 = !DILocation(line: 42, column: 170, scope: !110, inlinedAt: !234)
!239 = !DILocation(line: 42, column: 5, scope: !110, inlinedAt: !234)
!240 = !DILocation(line: 43, column: 5, scope: !110, inlinedAt: !234)
!241 = !DILocation(line: 136, column: 48, scope: !235)
!242 = !DILocation(line: 137, column: 13, scope: !235)
!243 = !DILocation(line: 141, column: 13, scope: !156, atomGroup: 43, atomRank: 1)
!244 = !DILocation(line: 143, column: 13, scope: !156)
!245 = !DILocation(line: 144, column: 13, scope: !156)
!246 = !DILocation(line: 145, column: 44, scope: !156)
!247 = !DILocation(line: 145, column: 56, scope: !156)
!248 = !DILocation(line: 145, column: 61, scope: !156, atomGroup: 44, atomRank: 1)
!249 = !DILocation(line: 147, column: 13, scope: !156, atomGroup: 45, atomRank: 1)
!250 = !DILocation(line: 149, column: 13, scope: !156)
!251 = !DILocation(line: 150, column: 17, scope: !156, atomGroup: 46, atomRank: 2)
!252 = !DILocation(line: 151, column: 17, scope: !253, atomGroup: 47, atomRank: 2)
!253 = distinct !DILexicalBlock(scope: !156, file: !69, line: 151, column: 17)
!254 = !DILocation(line: 151, column: 17, scope: !253, atomGroup: 47, atomRank: 1)
!255 = !DILocation(line: 0, scope: !253)
!256 = !DILocation(line: 157, column: 13, scope: !156, atomGroup: 50, atomRank: 1)
!257 = !DILocation(line: 159, column: 13, scope: !156)
!258 = !DILocation(line: 160, column: 17, scope: !259)
!259 = distinct !DILexicalBlock(scope: !156, file: !69, line: 160, column: 17)
!260 = !DILocation(line: 160, column: 17, scope: !259, atomGroup: 51, atomRank: 2)
!261 = !DILocation(line: 0, scope: !259)
!262 = !DILocation(line: 166, column: 13, scope: !156, atomGroup: 54, atomRank: 1)
!263 = !DILocation(line: 168, column: 17, scope: !264)
!264 = distinct !DILexicalBlock(scope: !156, file: !69, line: 168, column: 17)
!265 = !DILocation(line: 168, column: 17, scope: !264, atomGroup: 55, atomRank: 2)
!266 = !DILocation(line: 0, scope: !264)
!267 = !DILocation(line: 175, column: 13, scope: !156, atomGroup: 59, atomRank: 1)
!268 = !DILocation(line: 177, column: 17, scope: !269)
!269 = distinct !DILexicalBlock(scope: !156, file: !69, line: 177, column: 17)
!270 = !DILocation(line: 177, column: 17, scope: !269, atomGroup: 60, atomRank: 2)
!271 = !DILocation(line: 0, scope: !269)
!272 = !DILocation(line: 177, column: 17, scope: !269, atomGroup: 60, atomRank: 1)
!273 = !DILocation(line: 178, column: 65, scope: !274, atomGroup: 61, atomRank: 1)
!274 = distinct !DILexicalBlock(scope: !269, file: !69, line: 177, column: 35)
!275 = !DILocation(line: 179, column: 13, scope: !274)
!276 = !DILocation(line: 180, column: 65, scope: !277, atomGroup: 62, atomRank: 1)
!277 = distinct !DILexicalBlock(scope: !269, file: !69, line: 179, column: 20)
!278 = !DILocation(line: 181, column: 48, scope: !277)
!279 = !DILocation(line: 181, column: 60, scope: !277)
!280 = !DILocation(line: 181, column: 66, scope: !277)
!281 = !DILocation(line: 181, column: 66, scope: !277, atomGroup: 63, atomRank: 2)
!282 = !DILocation(line: 181, column: 66, scope: !277, atomGroup: 63, atomRank: 1)
!283 = !DILocation(line: 186, column: 13, scope: !156)
!284 = !DILocation(line: 187, column: 17, scope: !285)
!285 = distinct !DILexicalBlock(scope: !156, file: !69, line: 187, column: 17)
!286 = !DILocation(line: 187, column: 17, scope: !285, atomGroup: 65, atomRank: 2)
!287 = !DILocation(line: 0, scope: !285)
!288 = !DILocation(line: 187, column: 17, scope: !285, atomGroup: 65, atomRank: 1)
!289 = !DILocation(line: 188, column: 64, scope: !290)
!290 = distinct !DILexicalBlock(scope: !291, file: !69, line: 188, column: 21)
!291 = distinct !DILexicalBlock(scope: !285, file: !69, line: 187, column: 36)
!292 = !DILocation(line: 188, column: 71, scope: !290, atomGroup: 66, atomRank: 2)
!293 = !DILocation(line: 188, column: 71, scope: !290, atomGroup: 66, atomRank: 1)
!294 = !DILocation(line: 189, column: 64, scope: !295)
!295 = distinct !DILexicalBlock(scope: !290, file: !69, line: 188, column: 77)
!296 = !DILocation(line: 189, column: 73, scope: !295, atomGroup: 67, atomRank: 1)
!297 = !DILocation(line: 190, column: 52, scope: !295)
!298 = !DILocation(line: 190, column: 64, scope: !295)
!299 = !DILocation(line: 190, column: 71, scope: !295, atomGroup: 68, atomRank: 1)
!300 = !DILocation(line: 191, column: 52, scope: !295)
!301 = !DILocation(line: 192, column: 17, scope: !295)
!302 = !DILocation(line: 199, column: 13, scope: !156, atomGroup: 72, atomRank: 1)
!303 = !DILocation(line: 201, column: 13, scope: !156)
!304 = !DILocation(line: 202, column: 17, scope: !305)
!305 = distinct !DILexicalBlock(scope: !156, file: !69, line: 202, column: 17)
!306 = !DILocation(line: 202, column: 17, scope: !305, atomGroup: 73, atomRank: 2)
!307 = !DILocation(line: 0, scope: !305)
!308 = !DILocation(line: 208, column: 13, scope: !156, atomGroup: 76, atomRank: 1)
!309 = !DILocation(line: 210, column: 13, scope: !156)
!310 = !DILocation(line: 211, column: 17, scope: !311)
!311 = distinct !DILexicalBlock(scope: !156, file: !69, line: 211, column: 17)
!312 = !DILocation(line: 211, column: 17, scope: !311, atomGroup: 77, atomRank: 2)
!313 = !DILocation(line: 0, scope: !311)
!314 = !DILocation(line: 218, column: 13, scope: !156, atomGroup: 81, atomRank: 1)
!315 = !DILocation(line: 220, column: 13, scope: !156)
!316 = !DILocation(line: 221, column: 13, scope: !156)
!317 = !DILocation(line: 222, column: 44, scope: !156)
!318 = !DILocation(line: 222, column: 56, scope: !156)
!319 = !DILocation(line: 222, column: 61, scope: !156, atomGroup: 82, atomRank: 1)
!320 = !DILocation(line: 224, column: 13, scope: !156, atomGroup: 83, atomRank: 1)
!321 = !DILocation(line: 226, column: 13, scope: !156)
!322 = !DILocation(line: 227, column: 17, scope: !323)
!323 = distinct !DILexicalBlock(scope: !156, file: !69, line: 227, column: 17)
!324 = !DILocation(line: 227, column: 17, scope: !323, atomGroup: 84, atomRank: 2)
!325 = !DILocation(line: 0, scope: !323)
!326 = !DILocation(line: 233, column: 13, scope: !156, atomGroup: 87, atomRank: 1)
!327 = !DILocation(line: 235, column: 13, scope: !156)
!328 = !DILocation(line: 236, column: 17, scope: !329)
!329 = distinct !DILexicalBlock(scope: !156, file: !69, line: 236, column: 17)
!330 = !DILocation(line: 236, column: 17, scope: !329, atomGroup: 88, atomRank: 2)
!331 = !DILocation(line: 0, scope: !329)
!332 = !DILocation(line: 236, column: 17, scope: !329, atomGroup: 88, atomRank: 1)
!333 = !DILocation(line: 48, column: 84, scope: !119, inlinedAt: !334)
!334 = distinct !DILocation(line: 237, column: 17, scope: !335)
!335 = distinct !DILexicalBlock(scope: !329, file: !69, line: 236, column: 33)
!336 = !DILocation(line: 48, column: 142, scope: !119, inlinedAt: !334)
!337 = !DILocation(line: 48, column: 221, scope: !119, inlinedAt: !334)
!338 = !DILocation(line: 48, column: 170, scope: !119, inlinedAt: !334)
!339 = !DILocation(line: 48, column: 5, scope: !119, inlinedAt: !334)
!340 = !DILocation(line: 49, column: 5, scope: !119, inlinedAt: !334)
!341 = !DILocation(line: 239, column: 48, scope: !335)
!342 = !DILocation(line: 240, column: 13, scope: !335)
!343 = !DILocation(line: 244, column: 13, scope: !156, atomGroup: 92, atomRank: 1)
!344 = !DILocation(line: 246, column: 13, scope: !156)
!345 = !DILocation(line: 247, column: 13, scope: !156)
!346 = !DILocation(line: 248, column: 44, scope: !156)
!347 = !DILocation(line: 248, column: 56, scope: !156)
!348 = !DILocation(line: 248, column: 61, scope: !156, atomGroup: 93, atomRank: 1)
!349 = !DILocation(line: 250, column: 13, scope: !156, atomGroup: 94, atomRank: 1)
!350 = !DILocation(line: 0, scope: !156)
!351 = !DILocation(line: 253, column: 14, scope: !128)
!352 = !DILocation(line: 252, column: 9, scope: !140)
!353 = !DILocation(line: 253, column: 5, scope: !140, atomGroup: 96, atomRank: 1)
!354 = distinct !{!354, !136, !355}
!355 = !DILocation(line: 253, column: 19, scope: !128)
!356 = !DILocation(line: 254, column: 9, scope: !357)
!357 = distinct !DILexicalBlock(scope: !128, file: !69, line: 254, column: 9)
!358 = !DILocation(line: 254, column: 19, scope: !357, atomGroup: 97, atomRank: 2)
!359 = !DILocation(line: 254, column: 19, scope: !357, atomGroup: 97, atomRank: 1)
!360 = !DILocation(line: 255, column: 19, scope: !361)
!361 = distinct !DILexicalBlock(scope: !357, file: !69, line: 254, column: 25)
!362 = !DILocation(line: 255, column: 9, scope: !361)
!363 = !DILocation(line: 256, column: 19, scope: !361, atomGroup: 98, atomRank: 1)
!364 = !DILocation(line: 257, column: 5, scope: !361)
!365 = !DILocation(line: 258, column: 5, scope: !128, atomGroup: 100, atomRank: 1)
!366 = !DISubprogram(name: "File_LoadSync", scope: !367, file: !367, line: 89, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!367 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!368 = !DISubroutineType(types: !369)
!369 = !{!103, !9, !103, !9}
!370 = !DISubprogram(name: "Bgm_Play", scope: !367, file: !367, line: 163, type: !371, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!371 = !DISubroutineType(types: !372)
!372 = !{null, !9}
!373 = !DISubprogram(name: "UbMenu_Run", scope: !69, file: !69, line: 17, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!374 = !DISubroutineType(types: !375)
!375 = !{!9, !9}
!376 = !DISubprogram(name: "Adx_StopAll", scope: !367, file: !367, line: 164, type: !70, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!377 = !DISubprogram(name: "MisSel_Run", scope: !69, file: !69, line: 15, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!378 = !DISubprogram(name: "UbTeamSel_Run", scope: !69, file: !69, line: 12, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubprogram(name: "SoloSel_Run", scope: !69, file: !69, line: 11, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!380 = !DISubprogram(name: "MisResult_Run", scope: !69, file: !69, line: 16, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!381 = !DISubprogram(name: "SurvSel_Run", scope: !69, file: !69, line: 21, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubprogram(name: "SurvResult_Run", scope: !69, file: !69, line: 22, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!383 = !DISubprogram(name: "SimTop_Run", scope: !69, file: !69, line: 20, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!384 = !DISubprogram(name: "SimDay_Run", scope: !69, file: !69, line: 18, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!385 = !DISubprogram(name: "SimResult_Run", scope: !69, file: !69, line: 19, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!386 = !DISubprogram(name: "DiscFusion_Run", scope: !5, file: !5, line: 330, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubprogram(name: "UbRank_Run", scope: !69, file: !69, line: 14, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!388 = !DISubprogram(name: "UbResult_Run", scope: !5, file: !5, line: 253, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!389 = !DISubprogram(name: "UbzSel_Run", scope: !69, file: !69, line: 13, type: !374, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubprogram(name: "sceGsSyncPath", scope: !367, file: !367, line: 138, type: !391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubroutineType(types: !392)
!392 = !{!9, !9, !38}
!393 = !DISubprogram(name: "Heap_Free", scope: !367, file: !367, line: 91, type: !394, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!394 = !DISubroutineType(types: !395)
!395 = !{null, !103}
