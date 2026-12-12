; ModuleID = '/src/src/battle/stgm_a_b.c'
source_filename = "/src/src/battle/stgm_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.McCardPort = type { i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.McCardIconSys = type { [4 x i8], i16, i16, i32, i32, [4 x [4 x i32]], [3 x [4 x float]], [3 x [4 x float]], [4 x float], [68 x i8], [64 x i8], [64 x i8], [64 x i8], [512 x i8] }

@gMcCardStep = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMcCardCmd = dso_local local_unnamed_addr global i32 0, align 4, !dbg !11
@gMcCardPort = external global [2 x %struct.McCardPort], align 16
@__const.McCard_CreateSave.bgColor = private unnamed_addr constant [4 x [4 x i32]] [[4 x i32] [i32 255, i32 128, i32 0, i32 0], [4 x i32] [i32 255, i32 128, i32 0, i32 0], [4 x i32] [i32 128, i32 128, i32 128, i32 0], [4 x i32] [i32 128, i32 128, i32 128, i32 0]], align 16
@__const.McCard_CreateSave.lightDir = private unnamed_addr constant [3 x [4 x float]] [[4 x float] [float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 0.000000e+00], [4 x float] [float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 0.000000e+00], [4 x float] [float 5.000000e-01, float 5.000000e-01, float 5.000000e-01, float 0.000000e+00]], align 16
@__const.McCard_CreateSave.lightColor = private unnamed_addr constant [3 x [4 x float]] [[4 x float] [float 0x3FD3333320000000, float 0x3FD3333320000000, float 0x3F9EB851E0000000, float 0.000000e+00], [4 x float] [float 0x3FD3333320000000, float 0x3FC9999980000000, float 0x3FC9999980000000, float 0.000000e+00], [4 x float] [float 0x3FC1EB8500000000, float 0x3FC1EB8500000000, float 0x3FC9999980000000, float 0.000000e+00]], align 16
@__const.McCard_CreateSave.ambient = private unnamed_addr constant [4 x float] [float 2.500000e-01, float 2.500000e-01, float 2.500000e-01, float 0.000000e+00], align 16
@gMcCardIconSys = external global %struct.McCardIconSys, align 4
@.str = private unnamed_addr constant [5 x i8] c"PS2D\00", align 1, !dbg !16
@.str.1 = private unnamed_addr constant [9 x i8] c"%s%s%02d\00", align 1, !dbg !22
@.str.2 = private unnamed_addr constant [13 x i8] c"BASLUS-21678\00", align 1, !dbg !27
@.str.3 = private unnamed_addr constant [5 x i8] c"%s%s\00", align 1, !dbg !32
@.str.4 = private unnamed_addr constant [13 x i8] c"/%s/icon.sys\00", align 1, !dbg !34
@.str.5 = private unnamed_addr constant [14 x i8] c"/%s/dbzsm.ico\00", align 1, !dbg !36
@.str.6 = private unnamed_addr constant [15 x i8] c"/%s/dbzsmr.ico\00", align 1, !dbg !41
@.str.7 = private unnamed_addr constant [7 x i8] c"/%s/%s\00", align 1, !dbg !46
@.str.8 = private unnamed_addr constant [10 x i8] c"dbzsm.ico\00", align 1, !dbg !51
@.str.9 = private unnamed_addr constant [11 x i8] c"dbzsmr.ico\00", align 1, !dbg !56
@.str.10 = private unnamed_addr constant [2 x i8] c"*\00", align 1, !dbg !61
@.str.11 = private unnamed_addr constant [18 x i8] c"BASLUS-21678DBZT3\00", align 1, !dbg !66

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @McCard_GetStep() local_unnamed_addr #0 !dbg !79 {
  %1 = load i32, ptr @gMcCardStep, align 4, !dbg !82
  ret i32 %1, !dbg !83
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @McCard_ResetStep() local_unnamed_addr #1 !dbg !84 {
  store i32 0, ptr @gMcCardStep, align 4, !dbg !87
  ret void, !dbg !88
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @McCard_Init() local_unnamed_addr #2 !dbg !89 {
  %1 = tail call ptr @memset(ptr noundef nonnull @gMcCardPort, i32 noundef 0, i32 noundef 72) #9, !dbg !90
  %2 = tail call i32 @func_002A1A48() #9, !dbg !91
    #dbg_value(i32 0, !92, !DIExpression(), !97)
  store i32 25, ptr @gMcCardCmd, align 4, !dbg !99
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gMcCardPort, i64 8), align 8, !dbg !100
  %3 = tail call i32 @func_002A25B8(i32 noundef 0, i32 noundef 0, ptr noundef null, ptr noundef null, ptr noundef null) #9, !dbg !101
  store i32 %3, ptr getelementptr inbounds nuw (i8, ptr @gMcCardPort, i64 4), align 4, !dbg !102
  %4 = tail call i32 @func_002A2498(i32 noundef 0, ptr noundef null, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardPort, i64 8)) #9, !dbg !103
  ret void, !dbg !104
}

; Function Attrs: noimplicitfloat
declare !dbg !105 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !110 dso_local i32 @func_002A1A48() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @McCard_Probe(i32 noundef %0) local_unnamed_addr #2 !dbg !93 {
    #dbg_value(i32 %0, !92, !DIExpression(), !111)
  store i32 25, ptr @gMcCardCmd, align 4, !dbg !112
  %2 = sext i32 %0 to i64, !dbg !113
  %3 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %2, !dbg !113
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !114
  store i32 0, ptr %4, align 4, !dbg !115
  %5 = tail call i32 @func_002A25B8(i32 noundef %0, i32 noundef 0, ptr noundef null, ptr noundef null, ptr noundef null) #9, !dbg !116
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !117
  store i32 %5, ptr %6, align 4, !dbg !118
  %7 = tail call i32 @func_002A2498(i32 noundef 0, ptr noundef null, ptr noundef nonnull %4) #9, !dbg !119
  ret i32 %7, !dbg !120
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @McCard_GetInfo(i32 noundef %0) local_unnamed_addr #2 !dbg !121 {
    #dbg_value(i32 %0, !123, !DIExpression(), !125)
  %2 = load i32, ptr @gMcCardCmd, align 4, !dbg !126
  %3 = icmp eq i32 %2, 0, !dbg !128
  br i1 %3, label %8, label %4, !dbg !129

4:                                                ; preds = %1
  %5 = icmp eq i32 %2, 10, !dbg !130
  %6 = load i32, ptr @gMcCardStep, align 4, !dbg !132
  %7 = select i1 %5, i32 %6, i32 0, !dbg !132
  store i32 %7, ptr @gMcCardStep, align 4, !dbg !133
  br label %10, !dbg !134

8:                                                ; preds = %1
  %9 = load i32, ptr @gMcCardStep, align 4, !dbg !135
  br label %10, !dbg !135

10:                                               ; preds = %8, %4
  %11 = phi i32 [ %9, %8 ], [ %7, %4 ], !dbg !135
  switch i32 %11, label %38 [
    i32 0, label %12
    i32 1, label %29
  ], !dbg !136

12:                                               ; preds = %10
  %13 = sext i32 %0 to i64, !dbg !137
  %14 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %13, !dbg !137
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !139
  store i32 0, ptr %15, align 4, !dbg !140
  store i32 10, ptr @gMcCardCmd, align 4, !dbg !141
  %16 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !142
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 16, !dbg !143
  %18 = getelementptr inbounds nuw i8, ptr %14, i64 20, !dbg !144
  %19 = tail call i32 @func_002A25B8(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %16, ptr noundef nonnull %17, ptr noundef nonnull %18) #9, !dbg !145
    #dbg_value(i32 %19, !124, !DIExpression(), !125)
  %20 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !146
  store i32 %19, ptr %20, align 4, !dbg !147
  %21 = icmp slt i32 %19, 0, !dbg !148
  br i1 %21, label %22, label %26, !dbg !150

22:                                               ; preds = %12
  %23 = icmp eq i32 %19, -200, !dbg !151
  br i1 %23, label %24, label %38, !dbg !154

24:                                               ; preds = %22
  %25 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !155
  br label %38, !dbg !157

26:                                               ; preds = %12
  %27 = load i32, ptr @gMcCardStep, align 4, !dbg !158
  %28 = add nsw i32 %27, 1, !dbg !159
  store i32 %28, ptr @gMcCardStep, align 4, !dbg !160
  br label %38, !dbg !161

29:                                               ; preds = %10
  %30 = sext i32 %0 to i64, !dbg !162
  %31 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %30, !dbg !162
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8, !dbg !164
  %33 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %32) #9, !dbg !165
  %34 = icmp eq i32 %33, 1, !dbg !166
  br i1 %34, label %35, label %38, !dbg !167

35:                                               ; preds = %29
  %36 = load i32, ptr @gMcCardStep, align 4, !dbg !168
  %37 = add nsw i32 %36, 1, !dbg !170
  store i32 %37, ptr @gMcCardStep, align 4, !dbg !171
  br label %38, !dbg !172

38:                                               ; preds = %10, %29, %22, %24, %35, %26
  %39 = phi i32 [ 0, %29 ], [ 0, %22 ], [ 0, %26 ], [ 1, %35 ], [ 0, %24 ], [ undef, %10 ]
  ret i32 %39, !dbg !173
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat
declare !dbg !174 dso_local i32 @func_002A25B8(i32 noundef, i32 noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !178 dso_local i32 @func_002A2498(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @McCard_GetInfoSync(i32 noundef %0) local_unnamed_addr #2 !dbg !181 {
    #dbg_value(i32 %0, !183, !DIExpression(), !184)
  %2 = sext i32 %0 to i64, !dbg !185
  %3 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %2, !dbg !185
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !186
  store i32 0, ptr %4, align 4, !dbg !187
  store i32 24, ptr @gMcCardCmd, align 4, !dbg !188
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !189
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !190
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !191
  %8 = tail call i32 @func_002A25B8(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %5, ptr noundef nonnull %6, ptr noundef nonnull %7) #9, !dbg !192
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !193
  store i32 %8, ptr %9, align 4, !dbg !194
  %10 = tail call i32 @func_002A2498(i32 noundef 0, ptr noundef null, ptr noundef nonnull %4) #9, !dbg !195
  ret i32 %10, !dbg !196
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @McCard_CheckChange(i32 noundef %0) local_unnamed_addr #2 !dbg !197 {
    #dbg_value(i32 %0, !199, !DIExpression(), !201)
  %2 = load i32, ptr @gMcCardCmd, align 4, !dbg !202
  %3 = icmp eq i32 %2, 0, !dbg !204
  br i1 %3, label %8, label %4, !dbg !205

4:                                                ; preds = %1
  %5 = icmp eq i32 %2, 11, !dbg !206
  %6 = load i32, ptr @gMcCardStep, align 4, !dbg !208
  %7 = select i1 %5, i32 %6, i32 0, !dbg !208
  store i32 %7, ptr @gMcCardStep, align 4, !dbg !209
  br label %10, !dbg !210

8:                                                ; preds = %1
  %9 = load i32, ptr @gMcCardStep, align 4, !dbg !211
  br label %10, !dbg !211

10:                                               ; preds = %8, %4
  %11 = phi i32 [ %9, %8 ], [ %7, %4 ], !dbg !211
  switch i32 %11, label %35 [
    i32 0, label %12
    i32 1, label %26
  ], !dbg !212

12:                                               ; preds = %10
  %13 = sext i32 %0 to i64, !dbg !213
  %14 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %13, !dbg !213
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !215
  store i32 0, ptr %15, align 4, !dbg !216
  store i32 11, ptr @gMcCardCmd, align 4, !dbg !217
  %16 = tail call i32 @func_002A25B8(i32 noundef %0, i32 noundef 0, ptr noundef null, ptr noundef null, ptr noundef null) #9, !dbg !218
    #dbg_value(i32 %16, !200, !DIExpression(), !201)
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !219
  store i32 %16, ptr %17, align 4, !dbg !220
  %18 = icmp slt i32 %16, 0, !dbg !221
  br i1 %18, label %19, label %23, !dbg !223

19:                                               ; preds = %12
  %20 = icmp eq i32 %16, -200, !dbg !224
  br i1 %20, label %21, label %35, !dbg !227

21:                                               ; preds = %19
  %22 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !228
  br label %35, !dbg !230

23:                                               ; preds = %12
  %24 = load i32, ptr @gMcCardStep, align 4, !dbg !231
  %25 = add nsw i32 %24, 1, !dbg !232
  store i32 %25, ptr @gMcCardStep, align 4, !dbg !233
  br label %35, !dbg !234

26:                                               ; preds = %10
  %27 = sext i32 %0 to i64, !dbg !235
  %28 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %27, !dbg !235
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8, !dbg !237
  %30 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %29) #9, !dbg !238
  %31 = icmp eq i32 %30, 0, !dbg !239
  br i1 %31, label %35, label %32, !dbg !240

32:                                               ; preds = %26
  %33 = load i32, ptr @gMcCardStep, align 4, !dbg !241
  %34 = add nsw i32 %33, 1, !dbg !242
  store i32 %34, ptr @gMcCardStep, align 4, !dbg !243
  br label %35, !dbg !244

35:                                               ; preds = %10, %26, %19, %21, %32, %23
  %36 = phi i32 [ 0, %26 ], [ 1, %32 ], [ 0, %23 ], [ 0, %19 ], [ 0, %21 ], [ undef, %10 ]
  ret i32 %36, !dbg !245
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_Format(i32 noundef %0) local_unnamed_addr #2 !dbg !246 {
    #dbg_value(i32 %0, !248, !DIExpression(), !250)
  %2 = load i32, ptr @gMcCardCmd, align 4, !dbg !251
  %3 = icmp eq i32 %2, 0, !dbg !253
  br i1 %3, label %8, label %4, !dbg !254

4:                                                ; preds = %1
  %5 = icmp eq i32 %2, 12, !dbg !255
  %6 = load i32, ptr @gMcCardStep, align 4, !dbg !257
  %7 = select i1 %5, i32 %6, i32 0, !dbg !257
  store i32 %7, ptr @gMcCardStep, align 4, !dbg !258
  br label %10, !dbg !259

8:                                                ; preds = %1
  %9 = load i32, ptr @gMcCardStep, align 4, !dbg !260
  br label %10, !dbg !260

10:                                               ; preds = %8, %4
  %11 = phi i32 [ %9, %8 ], [ %7, %4 ], !dbg !260
  switch i32 %11, label %36 [
    i32 0, label %12
    i32 1, label %26
  ], !dbg !261

12:                                               ; preds = %10
  %13 = sext i32 %0 to i64, !dbg !262
  %14 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %13, !dbg !262
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !264
  store i32 0, ptr %15, align 4, !dbg !265
  store i32 12, ptr @gMcCardCmd, align 4, !dbg !266
  %16 = tail call i32 @func_002A2AC8(i32 noundef %0, i32 noundef 0) #9, !dbg !267
    #dbg_value(i32 %16, !249, !DIExpression(), !250)
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !268
  store i32 %16, ptr %17, align 4, !dbg !269
  %18 = icmp slt i32 %16, 0, !dbg !270
  br i1 %18, label %19, label %23, !dbg !272

19:                                               ; preds = %12
  %20 = icmp eq i32 %16, -200, !dbg !273
  br i1 %20, label %21, label %37, !dbg !276

21:                                               ; preds = %19
  %22 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !277
  br label %37, !dbg !279

23:                                               ; preds = %12
  %24 = load i32, ptr @gMcCardStep, align 4, !dbg !280
  %25 = add nsw i32 %24, 1, !dbg !281
  store i32 %25, ptr @gMcCardStep, align 4, !dbg !282
  br label %37, !dbg !283

26:                                               ; preds = %10
  %27 = sext i32 %0 to i64, !dbg !284
  %28 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %27, !dbg !284
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8, !dbg !286
  %30 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %29) #9, !dbg !287
  %31 = icmp eq i32 %30, 0, !dbg !288
  br i1 %31, label %37, label %32, !dbg !289

32:                                               ; preds = %26
  %33 = load i32, ptr %29, align 4, !dbg !290
  %34 = icmp slt i32 %33, 0, !dbg !292
  br i1 %34, label %37, label %35, !dbg !293

35:                                               ; preds = %32
  store i32 0, ptr @gMcCardStep, align 4, !dbg !294
  store i32 0, ptr @gMcCardCmd, align 4, !dbg !295
  br label %37, !dbg !296

36:                                               ; preds = %10
  store i32 0, ptr @gMcCardStep, align 4, !dbg !297
  store i32 0, ptr @gMcCardCmd, align 4, !dbg !298
  br label %37, !dbg !299

37:                                               ; preds = %32, %26, %19, %21, %36, %35, %23
  %38 = phi i32 [ 1, %36 ], [ 1, %35 ], [ 0, %23 ], [ 0, %19 ], [ 0, %26 ], [ 0, %21 ], [ 0, %32 ], !dbg !300
  ret i32 %38, !dbg !301
}

; Function Attrs: noimplicitfloat
declare !dbg !302 dso_local i32 @func_002A2AC8(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_CreateSave(i32 noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !305 {
  %3 = alloca [4 x [4 x i32]], align 16, !DIAssignID !360
    #dbg_assign(i1 poison, !344, !DIExpression(), !360, ptr %3, !DIExpression(), !361)
  %4 = alloca [3 x [4 x float]], align 16, !DIAssignID !362
    #dbg_assign(i1 poison, !350, !DIExpression(), !362, ptr %4, !DIExpression(), !361)
  %5 = alloca [3 x [4 x float]], align 16, !DIAssignID !363
    #dbg_assign(i1 poison, !357, !DIExpression(), !363, ptr %5, !DIExpression(), !361)
  %6 = alloca [4 x float], align 16, !DIAssignID !364
    #dbg_assign(i1 poison, !358, !DIExpression(), !364, ptr %6, !DIExpression(), !361)
    #dbg_value(i32 %0, !342, !DIExpression(), !361)
    #dbg_value(ptr %1, !343, !DIExpression(), !361)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !365
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %3, ptr noundef nonnull align 16 dereferenceable(64) @__const.McCard_CreateSave.bgColor, i64 64, i1 false), !dbg !366, !DIAssignID !367
    #dbg_assign(i1 poison, !344, !DIExpression(), !367, ptr %3, !DIExpression(), !361)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !368
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %4, ptr noundef nonnull align 16 dereferenceable(48) @__const.McCard_CreateSave.lightDir, i64 48, i1 false), !dbg !369, !DIAssignID !370
    #dbg_assign(i1 poison, !350, !DIExpression(), !370, ptr %4, !DIExpression(), !361)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !371
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) %5, ptr noundef nonnull align 16 dereferenceable(48) @__const.McCard_CreateSave.lightColor, i64 48, i1 false), !dbg !372, !DIAssignID !373
    #dbg_assign(i1 poison, !357, !DIExpression(), !373, ptr %5, !DIExpression(), !361)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !374
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %6, ptr noundef nonnull align 16 dereferenceable(16) @__const.McCard_CreateSave.ambient, i64 16, i1 false), !dbg !375, !DIAssignID !376
    #dbg_assign(i1 poison, !358, !DIExpression(), !376, ptr %6, !DIExpression(), !361)
  %7 = load i32, ptr @gMcCardCmd, align 4, !dbg !377
  %8 = icmp eq i32 %7, 0, !dbg !379
  br i1 %8, label %13, label %9, !dbg !380

9:                                                ; preds = %2
  %10 = icmp eq i32 %7, 14, !dbg !381
  %11 = load i32, ptr @gMcCardStep, align 4, !dbg !383
  %12 = select i1 %10, i32 %11, i32 0, !dbg !383
  store i32 %12, ptr @gMcCardStep, align 4, !dbg !384
  br label %15, !dbg !385

13:                                               ; preds = %2
  %14 = load i32, ptr @gMcCardStep, align 4, !dbg !386
  br label %15, !dbg !386

15:                                               ; preds = %13, %9
  %16 = phi i32 [ %14, %13 ], [ %12, %9 ], !dbg !386
  switch i32 %16, label %205 [
    i32 0, label %17
    i32 1, label %32
    i32 2, label %47
    i32 3, label %57
    i32 4, label %70
    i32 5, label %97
    i32 6, label %109
    i32 7, label %120
    i32 8, label %132
    i32 9, label %142
    i32 10, label %155
    i32 11, label %170
    i32 12, label %182
    i32 13, label %193
  ], !dbg !387

17:                                               ; preds = %15
  %18 = sext i32 %0 to i64, !dbg !388
  %19 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %18, !dbg !388
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !390
  store i32 0, ptr %20, align 4, !dbg !391
  store i32 14, ptr @gMcCardCmd, align 4, !dbg !392
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !393
  %22 = tail call i32 @func_002A1F80(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %21) #9, !dbg !394
    #dbg_value(i32 %22, !359, !DIExpression(), !361)
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !395
  store i32 %22, ptr %23, align 4, !dbg !396
  %24 = icmp slt i32 %22, 0, !dbg !397
  br i1 %24, label %25, label %29, !dbg !399

25:                                               ; preds = %17
  %26 = icmp eq i32 %22, -200, !dbg !400
  br i1 %26, label %27, label %206, !dbg !403

27:                                               ; preds = %25
  %28 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !404
  br label %206, !dbg !406

29:                                               ; preds = %17
  %30 = load i32, ptr @gMcCardStep, align 4, !dbg !407
  %31 = add nsw i32 %30, 1, !dbg !408
  store i32 %31, ptr @gMcCardStep, align 4, !dbg !409
  br label %206, !dbg !410

32:                                               ; preds = %15
  %33 = sext i32 %0 to i64, !dbg !411
  %34 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %33, !dbg !411
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 8, !dbg !413
  %36 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %35) #9, !dbg !414
  %37 = icmp eq i32 %36, 0, !dbg !415
  br i1 %37, label %206, label %38, !dbg !416

38:                                               ; preds = %32
  %39 = load i32, ptr %35, align 4, !dbg !417
  %40 = icmp slt i32 %39, 0, !dbg !419
  br i1 %40, label %41, label %44, !dbg !420

41:                                               ; preds = %38
  %42 = icmp eq i32 %39, -4, !dbg !421
  br i1 %42, label %43, label %206, !dbg !424

43:                                               ; preds = %41
  store i32 0, ptr %35, align 4, !dbg !425
  br label %44, !dbg !426

44:                                               ; preds = %43, %38
  %45 = load i32, ptr @gMcCardStep, align 4, !dbg !427
  %46 = add nsw i32 %45, 1, !dbg !428
  store i32 %46, ptr @gMcCardStep, align 4, !dbg !429
  br label %206, !dbg !430

47:                                               ; preds = %15
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !431
  %49 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %48, i32 noundef 514) #9, !dbg !432
  %50 = sext i32 %0 to i64, !dbg !433
  %51 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %50, !dbg !433
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !434
  store i32 %49, ptr %52, align 4, !dbg !435
  %53 = icmp slt i32 %49, 0, !dbg !436
  br i1 %53, label %206, label %54, !dbg !438

54:                                               ; preds = %47
  %55 = load i32, ptr @gMcCardStep, align 4, !dbg !439
  %56 = add nsw i32 %55, 1, !dbg !440
  store i32 %56, ptr @gMcCardStep, align 4, !dbg !441
  br label %206, !dbg !442

57:                                               ; preds = %15
  %58 = sext i32 %0 to i64, !dbg !443
  %59 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %58, !dbg !443
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8, !dbg !445
  %61 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %60) #9, !dbg !446
  %62 = icmp eq i32 %61, 0, !dbg !447
  br i1 %62, label %206, label %63, !dbg !448

63:                                               ; preds = %57
  %64 = load i32, ptr %60, align 4, !dbg !449
  %65 = icmp slt i32 %64, 0, !dbg !451
  br i1 %65, label %206, label %66, !dbg !452

66:                                               ; preds = %63
  %67 = getelementptr inbounds nuw i8, ptr %59, i64 24, !dbg !453
  store i32 %64, ptr %67, align 4, !dbg !454
  %68 = load i32, ptr @gMcCardStep, align 4, !dbg !455
  %69 = add nsw i32 %68, 1, !dbg !456
  store i32 %69, ptr @gMcCardStep, align 4, !dbg !457
  br label %206, !dbg !458

70:                                               ; preds = %15
  %71 = tail call ptr @memset(ptr noundef nonnull @gMcCardIconSys, i32 noundef 0, i32 noundef 964) #9, !dbg !459
  %72 = tail call ptr @strcpy(ptr noundef nonnull @gMcCardIconSys, ptr noundef nonnull @.str) #9, !dbg !460
  %73 = getelementptr inbounds nuw i8, ptr %1, i64 792, !dbg !461
  %74 = tail call ptr @strcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 192), ptr noundef nonnull %73) #9, !dbg !462
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 1052, !dbg !463
  %76 = load i16, ptr %75, align 4, !dbg !464
  store i16 %76, ptr getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 6), align 2, !dbg !465
  store i32 96, ptr getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 12), align 4, !dbg !466
  %77 = call ptr @memcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 16), ptr noundef nonnull %3, i32 noundef 64) #9, !dbg !467
  %78 = call ptr @memcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 80), ptr noundef nonnull %4, i32 noundef 48) #9, !dbg !468
  %79 = call ptr @memcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 128), ptr noundef nonnull %5, i32 noundef 48) #9, !dbg !469
  %80 = call ptr @memcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 176), ptr noundef nonnull %6, i32 noundef 16) #9, !dbg !470
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 860, !dbg !471
  %82 = call ptr @strcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 260), ptr noundef nonnull %81) #9, !dbg !472
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 924, !dbg !473
  %84 = call ptr @strcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 324), ptr noundef nonnull %83) #9, !dbg !474
  %85 = getelementptr inbounds nuw i8, ptr %1, i64 988, !dbg !475
  %86 = call ptr @strcpy(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @gMcCardIconSys, i64 388), ptr noundef nonnull %85) #9, !dbg !476
  %87 = sext i32 %0 to i64, !dbg !477
  %88 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %87, !dbg !477
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 24, !dbg !478
  %90 = load i32, ptr %89, align 4, !dbg !478
  %91 = call i32 @func_002A2320(i32 noundef %90, ptr noundef nonnull @gMcCardIconSys, i32 noundef 964) #9, !dbg !479
  %92 = getelementptr inbounds nuw i8, ptr %88, i64 4, !dbg !480
  store i32 %91, ptr %92, align 4, !dbg !481
  %93 = icmp slt i32 %91, 0, !dbg !482
  br i1 %93, label %206, label %94, !dbg !484

94:                                               ; preds = %70
  %95 = load i32, ptr @gMcCardStep, align 4, !dbg !485
  %96 = add nsw i32 %95, 1, !dbg !486
  store i32 %96, ptr @gMcCardStep, align 4, !dbg !487
  br label %206, !dbg !488

97:                                               ; preds = %15
  %98 = sext i32 %0 to i64, !dbg !489
  %99 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %98, !dbg !489
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 8, !dbg !491
  %101 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %100) #9, !dbg !492
  %102 = icmp eq i32 %101, 0, !dbg !493
  br i1 %102, label %206, label %103, !dbg !494

103:                                              ; preds = %97
  %104 = load i32, ptr %100, align 4, !dbg !495
  %105 = icmp slt i32 %104, 0, !dbg !497
  br i1 %105, label %206, label %106, !dbg !498

106:                                              ; preds = %103
  %107 = load i32, ptr @gMcCardStep, align 4, !dbg !499
  %108 = add nsw i32 %107, 1, !dbg !500
  store i32 %108, ptr @gMcCardStep, align 4, !dbg !501
  br label %206, !dbg !502

109:                                              ; preds = %15
  %110 = sext i32 %0 to i64, !dbg !503
  %111 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %110, !dbg !503
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 24, !dbg !504
  %113 = load i32, ptr %112, align 4, !dbg !504
  %114 = tail call i32 @func_002A1FB8(i32 noundef %113) #9, !dbg !505
  %115 = getelementptr inbounds nuw i8, ptr %111, i64 4, !dbg !506
  store i32 %114, ptr %115, align 4, !dbg !507
  %116 = icmp slt i32 %114, 0, !dbg !508
  br i1 %116, label %206, label %117, !dbg !510

117:                                              ; preds = %109
  %118 = load i32, ptr @gMcCardStep, align 4, !dbg !511
  %119 = add nsw i32 %118, 1, !dbg !512
  store i32 %119, ptr @gMcCardStep, align 4, !dbg !513
  br label %206, !dbg !514

120:                                              ; preds = %15
  %121 = sext i32 %0 to i64, !dbg !515
  %122 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %121, !dbg !515
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 8, !dbg !517
  %124 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %123) #9, !dbg !518
  %125 = icmp eq i32 %124, 0, !dbg !519
  br i1 %125, label %206, label %126, !dbg !520

126:                                              ; preds = %120
  %127 = load i32, ptr %123, align 4, !dbg !521
  %128 = icmp slt i32 %127, 0, !dbg !523
  br i1 %128, label %206, label %129, !dbg !524

129:                                              ; preds = %126
  %130 = load i32, ptr @gMcCardStep, align 4, !dbg !525
  %131 = add nsw i32 %130, 1, !dbg !526
  store i32 %131, ptr @gMcCardStep, align 4, !dbg !527
  br label %206, !dbg !528

132:                                              ; preds = %15
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !529
  %134 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %133, i32 noundef 514) #9, !dbg !530
  %135 = sext i32 %0 to i64, !dbg !531
  %136 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %135, !dbg !531
  %137 = getelementptr inbounds nuw i8, ptr %136, i64 4, !dbg !532
  store i32 %134, ptr %137, align 4, !dbg !533
  %138 = icmp slt i32 %134, 0, !dbg !534
  br i1 %138, label %206, label %139, !dbg !536

139:                                              ; preds = %132
  %140 = load i32, ptr @gMcCardStep, align 4, !dbg !537
  %141 = add nsw i32 %140, 1, !dbg !538
  store i32 %141, ptr @gMcCardStep, align 4, !dbg !539
  br label %206, !dbg !540

142:                                              ; preds = %15
  %143 = sext i32 %0 to i64, !dbg !541
  %144 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %143, !dbg !541
  %145 = getelementptr inbounds nuw i8, ptr %144, i64 8, !dbg !543
  %146 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %145) #9, !dbg !544
  %147 = icmp eq i32 %146, 0, !dbg !545
  br i1 %147, label %206, label %148, !dbg !546

148:                                              ; preds = %142
  %149 = load i32, ptr %145, align 4, !dbg !547
  %150 = icmp slt i32 %149, 0, !dbg !549
  br i1 %150, label %206, label %151, !dbg !550

151:                                              ; preds = %148
  %152 = getelementptr inbounds nuw i8, ptr %144, i64 24, !dbg !551
  store i32 %149, ptr %152, align 4, !dbg !552
  %153 = load i32, ptr @gMcCardStep, align 4, !dbg !553
  %154 = add nsw i32 %153, 1, !dbg !554
  store i32 %154, ptr @gMcCardStep, align 4, !dbg !555
  br label %206, !dbg !556

155:                                              ; preds = %15
  %156 = sext i32 %0 to i64, !dbg !557
  %157 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %156, !dbg !557
  %158 = getelementptr inbounds nuw i8, ptr %157, i64 24, !dbg !558
  %159 = load i32, ptr %158, align 4, !dbg !558
  %160 = load ptr addrspace(271), ptr %1, align 4, !dbg !559
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !560
  %162 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !561
  %163 = load i32, ptr %162, align 4, !dbg !561
  %164 = tail call i32 @func_002A2320(i32 noundef %159, ptr noundef %161, i32 noundef %163) #9, !dbg !562
  %165 = getelementptr inbounds nuw i8, ptr %157, i64 4, !dbg !563
  store i32 %164, ptr %165, align 4, !dbg !564
  %166 = icmp slt i32 %164, 0, !dbg !565
  br i1 %166, label %206, label %167, !dbg !567

167:                                              ; preds = %155
  %168 = load i32, ptr @gMcCardStep, align 4, !dbg !568
  %169 = add nsw i32 %168, 1, !dbg !569
  store i32 %169, ptr @gMcCardStep, align 4, !dbg !570
  br label %206, !dbg !571

170:                                              ; preds = %15
  %171 = sext i32 %0 to i64, !dbg !572
  %172 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %171, !dbg !572
  %173 = getelementptr inbounds nuw i8, ptr %172, i64 8, !dbg !574
  %174 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %173) #9, !dbg !575
  %175 = icmp eq i32 %174, 0, !dbg !576
  br i1 %175, label %206, label %176, !dbg !577

176:                                              ; preds = %170
  %177 = load i32, ptr %173, align 4, !dbg !578
  %178 = icmp slt i32 %177, 0, !dbg !580
  br i1 %178, label %206, label %179, !dbg !581

179:                                              ; preds = %176
  %180 = load i32, ptr @gMcCardStep, align 4, !dbg !582
  %181 = add nsw i32 %180, 1, !dbg !583
  store i32 %181, ptr @gMcCardStep, align 4, !dbg !584
  br label %206, !dbg !585

182:                                              ; preds = %15
  %183 = sext i32 %0 to i64, !dbg !586
  %184 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %183, !dbg !586
  %185 = getelementptr inbounds nuw i8, ptr %184, i64 24, !dbg !587
  %186 = load i32, ptr %185, align 4, !dbg !587
  %187 = tail call i32 @func_002A1FB8(i32 noundef %186) #9, !dbg !588
  %188 = getelementptr inbounds nuw i8, ptr %184, i64 4, !dbg !589
  store i32 %187, ptr %188, align 4, !dbg !590
  %189 = icmp slt i32 %187, 0, !dbg !591
  br i1 %189, label %206, label %190, !dbg !593

190:                                              ; preds = %182
  %191 = load i32, ptr @gMcCardStep, align 4, !dbg !594
  %192 = add nsw i32 %191, 1, !dbg !595
  store i32 %192, ptr @gMcCardStep, align 4, !dbg !596
  br label %206, !dbg !597

193:                                              ; preds = %15
  %194 = sext i32 %0 to i64, !dbg !598
  %195 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %194, !dbg !598
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 8, !dbg !600
  %197 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %196) #9, !dbg !601
  %198 = icmp eq i32 %197, 0, !dbg !602
  br i1 %198, label %206, label %199, !dbg !603

199:                                              ; preds = %193
  %200 = load i32, ptr %196, align 4, !dbg !604
  %201 = icmp slt i32 %200, 0, !dbg !606
  br i1 %201, label %206, label %202, !dbg !607

202:                                              ; preds = %199
  %203 = load i32, ptr @gMcCardStep, align 4, !dbg !608
  %204 = add nsw i32 %203, 1, !dbg !609
  store i32 %204, ptr @gMcCardStep, align 4, !dbg !610
  br label %206, !dbg !611

205:                                              ; preds = %15
  store i32 0, ptr @gMcCardStep, align 4, !dbg !612
  store i32 0, ptr @gMcCardCmd, align 4, !dbg !613
  br label %206, !dbg !614

206:                                              ; preds = %199, %193, %182, %176, %170, %155, %148, %142, %132, %126, %120, %109, %103, %97, %70, %63, %57, %47, %41, %32, %25, %27, %205, %202, %190, %179, %167, %151, %139, %129, %117, %106, %94, %66, %54, %44, %29
  %207 = phi i32 [ 1, %205 ], [ 1, %202 ], [ 0, %29 ], [ 0, %25 ], [ 0, %32 ], [ 0, %44 ], [ 0, %41 ], [ 0, %54 ], [ 0, %47 ], [ 0, %57 ], [ 0, %66 ], [ 0, %63 ], [ 0, %94 ], [ 0, %70 ], [ 0, %97 ], [ 0, %106 ], [ 0, %103 ], [ 0, %117 ], [ 0, %109 ], [ 0, %120 ], [ 0, %129 ], [ 0, %126 ], [ 0, %139 ], [ 0, %132 ], [ 0, %142 ], [ 0, %151 ], [ 0, %148 ], [ 0, %167 ], [ 0, %155 ], [ 0, %170 ], [ 0, %179 ], [ 0, %176 ], [ 0, %190 ], [ 0, %182 ], [ 0, %193 ], [ 0, %27 ], [ 0, %199 ], !dbg !615
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !616
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !616
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !616
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !616
  ret i32 %207, !dbg !617
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !618 dso_local i32 @func_002A1F80(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !622 dso_local i32 @func_002A1E58(i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !625 dso_local ptr @strcpy(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !630 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !635 dso_local i32 @func_002A2320(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !638 dso_local i32 @func_002A1FB8(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_WriteSave(i32 noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !639 {
    #dbg_value(i32 %0, !643, !DIExpression(), !648)
    #dbg_value(ptr %1, !644, !DIExpression(), !648)
    #dbg_value(i32 %2, !645, !DIExpression(), !648)
    #dbg_value(ptr %3, !646, !DIExpression(), !648)
  %5 = load i32, ptr @gMcCardCmd, align 4, !dbg !649
  %6 = icmp eq i32 %5, 0, !dbg !651
  br i1 %6, label %11, label %7, !dbg !652

7:                                                ; preds = %4
  %8 = icmp eq i32 %5, 15, !dbg !653
  %9 = load i32, ptr @gMcCardStep, align 4, !dbg !655
  %10 = select i1 %8, i32 %9, i32 0, !dbg !655
  store i32 %10, ptr @gMcCardStep, align 4, !dbg !656
  br label %13, !dbg !657

11:                                               ; preds = %4
  %12 = load i32, ptr @gMcCardStep, align 4, !dbg !658
  br label %13, !dbg !658

13:                                               ; preds = %11, %7
  %14 = phi i32 [ %12, %11 ], [ %10, %7 ], !dbg !658
  switch i32 %14, label %266 [
    i32 0, label %15
    i32 1, label %30
    i32 2, label %42
    i32 3, label %56
    i32 4, label %69
    i32 5, label %80
    i32 6, label %95
    i32 7, label %106
    i32 8, label %118
    i32 9, label %128
    i32 10, label %144
    i32 11, label %154
    i32 12, label %165
    i32 13, label %176
    i32 14, label %193
    i32 15, label %204
    i32 16, label %216
    i32 17, label %231
    i32 18, label %243
    i32 19, label %254
  ], !dbg !659

15:                                               ; preds = %13
  %16 = sext i32 %0 to i64, !dbg !660
  %17 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %16, !dbg !660
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !662
  store i32 0, ptr %18, align 4, !dbg !663
  store i32 15, ptr @gMcCardCmd, align 4, !dbg !664
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 664, !dbg !665
  %20 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %19, i32 noundef 514) #9, !dbg !666
    #dbg_value(i32 %20, !647, !DIExpression(), !648)
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !667
  store i32 %20, ptr %21, align 4, !dbg !668
  %22 = icmp slt i32 %20, 0, !dbg !669
  br i1 %22, label %23, label %27, !dbg !671

23:                                               ; preds = %15
  %24 = icmp eq i32 %20, -200, !dbg !672
  br i1 %24, label %25, label %267, !dbg !675

25:                                               ; preds = %23
  %26 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !676
  br label %267, !dbg !678

27:                                               ; preds = %15
  %28 = load i32, ptr @gMcCardStep, align 4, !dbg !679
  %29 = add nsw i32 %28, 1, !dbg !680
  store i32 %29, ptr @gMcCardStep, align 4, !dbg !681
  br label %267, !dbg !682

30:                                               ; preds = %13
  %31 = sext i32 %0 to i64, !dbg !683
  %32 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %31, !dbg !683
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 8, !dbg !685
  %34 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %33) #9, !dbg !686
  %35 = icmp eq i32 %34, 0, !dbg !687
  br i1 %35, label %267, label %36, !dbg !688

36:                                               ; preds = %30
  %37 = load i32, ptr %33, align 4, !dbg !689
  %38 = icmp slt i32 %37, 0, !dbg !691
  br i1 %38, label %39, label %40, !dbg !692

39:                                               ; preds = %36
  store i32 0, ptr %33, align 4, !dbg !693
  store i32 2, ptr @gMcCardStep, align 4, !dbg !695
  br label %267, !dbg !696

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr %32, i64 24, !dbg !697
  store i32 %37, ptr %41, align 4, !dbg !698
  store i32 4, ptr @gMcCardStep, align 4, !dbg !699
  br label %267, !dbg !700

42:                                               ; preds = %13
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 664, !dbg !701
  %44 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %43, i32 noundef 2) #9, !dbg !702
  %45 = sext i32 %0 to i64, !dbg !703
  %46 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %45, !dbg !703
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !704
  store i32 %44, ptr %47, align 4, !dbg !705
  %48 = icmp slt i32 %44, 0, !dbg !706
  br i1 %48, label %49, label %53, !dbg !708

49:                                               ; preds = %42
  %50 = icmp eq i32 %44, -200, !dbg !709
  br i1 %50, label %51, label %267, !dbg !712

51:                                               ; preds = %49
  %52 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !713
  br label %267, !dbg !715

53:                                               ; preds = %42
  %54 = load i32, ptr @gMcCardStep, align 4, !dbg !716
  %55 = add nsw i32 %54, 1, !dbg !717
  store i32 %55, ptr @gMcCardStep, align 4, !dbg !718
  br label %267, !dbg !719

56:                                               ; preds = %13
  %57 = sext i32 %0 to i64, !dbg !720
  %58 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %57, !dbg !720
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 8, !dbg !722
  %60 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %59) #9, !dbg !723
  %61 = icmp eq i32 %60, 0, !dbg !724
  br i1 %61, label %267, label %62, !dbg !725

62:                                               ; preds = %56
  %63 = load i32, ptr %59, align 4, !dbg !726
  %64 = icmp slt i32 %63, 0, !dbg !728
  br i1 %64, label %267, label %65, !dbg !729

65:                                               ; preds = %62
  %66 = getelementptr inbounds nuw i8, ptr %58, i64 24, !dbg !730
  store i32 %63, ptr %66, align 4, !dbg !731
  %67 = load i32, ptr @gMcCardStep, align 4, !dbg !732
  %68 = add nsw i32 %67, 1, !dbg !733
  store i32 %68, ptr @gMcCardStep, align 4, !dbg !734
  br label %267, !dbg !735

69:                                               ; preds = %13
  %70 = sext i32 %0 to i64, !dbg !736
  %71 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %70, !dbg !736
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 24, !dbg !737
  %73 = load i32, ptr %72, align 4, !dbg !737
  %74 = tail call i32 @func_002A2320(i32 noundef %73, ptr noundef %1, i32 noundef %2) #9, !dbg !738
  %75 = getelementptr inbounds nuw i8, ptr %71, i64 4, !dbg !739
  store i32 %74, ptr %75, align 4, !dbg !740
  %76 = icmp slt i32 %74, 0, !dbg !741
  br i1 %76, label %267, label %77, !dbg !743

77:                                               ; preds = %69
  %78 = load i32, ptr @gMcCardStep, align 4, !dbg !744
  %79 = add nsw i32 %78, 1, !dbg !745
  store i32 %79, ptr @gMcCardStep, align 4, !dbg !746
  br label %267, !dbg !747

80:                                               ; preds = %13
  %81 = sext i32 %0 to i64, !dbg !748
  %82 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %81, !dbg !748
  %83 = getelementptr inbounds nuw i8, ptr %82, i64 8, !dbg !750
  %84 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %83) #9, !dbg !751
  %85 = icmp eq i32 %84, 0, !dbg !752
  br i1 %85, label %267, label %86, !dbg !753

86:                                               ; preds = %80
  %87 = load i32, ptr %83, align 4, !dbg !754
  %88 = icmp slt i32 %87, 0, !dbg !756
  br i1 %88, label %267, label %89, !dbg !757

89:                                               ; preds = %86
  %90 = icmp eq i32 %87, %2, !dbg !758
  br i1 %90, label %92, label %91, !dbg !760

91:                                               ; preds = %89
  store i32 -8, ptr %83, align 4, !dbg !761
  br label %267, !dbg !763

92:                                               ; preds = %89
  %93 = load i32, ptr @gMcCardStep, align 4, !dbg !764
  %94 = add nsw i32 %93, 1, !dbg !765
  store i32 %94, ptr @gMcCardStep, align 4, !dbg !766
  br label %267, !dbg !767

95:                                               ; preds = %13
  %96 = sext i32 %0 to i64, !dbg !768
  %97 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %96, !dbg !768
  %98 = getelementptr inbounds nuw i8, ptr %97, i64 24, !dbg !769
  %99 = load i32, ptr %98, align 4, !dbg !769
  %100 = tail call i32 @func_002A1FB8(i32 noundef %99) #9, !dbg !770
  %101 = getelementptr inbounds nuw i8, ptr %97, i64 4, !dbg !771
  store i32 %100, ptr %101, align 4, !dbg !772
  %102 = icmp slt i32 %100, 0, !dbg !773
  br i1 %102, label %267, label %103, !dbg !775

103:                                              ; preds = %95
  %104 = load i32, ptr @gMcCardStep, align 4, !dbg !776
  %105 = add nsw i32 %104, 1, !dbg !777
  store i32 %105, ptr @gMcCardStep, align 4, !dbg !778
  br label %267, !dbg !779

106:                                              ; preds = %13
  %107 = sext i32 %0 to i64, !dbg !780
  %108 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %107, !dbg !780
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 8, !dbg !782
  %110 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %109) #9, !dbg !783
  %111 = icmp eq i32 %110, 0, !dbg !784
  br i1 %111, label %267, label %112, !dbg !785

112:                                              ; preds = %106
  %113 = load i32, ptr %109, align 4, !dbg !786
  %114 = icmp slt i32 %113, 0, !dbg !788
  br i1 %114, label %267, label %115, !dbg !789

115:                                              ; preds = %112
  %116 = load i32, ptr @gMcCardStep, align 4, !dbg !790
  %117 = add nsw i32 %116, 1, !dbg !791
  store i32 %117, ptr @gMcCardStep, align 4, !dbg !792
  br label %267, !dbg !793

118:                                              ; preds = %13
  %119 = getelementptr inbounds nuw i8, ptr %3, i64 280, !dbg !794
  %120 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %119, i32 noundef 3) #9, !dbg !795
  %121 = sext i32 %0 to i64, !dbg !796
  %122 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %121, !dbg !796
  %123 = getelementptr inbounds nuw i8, ptr %122, i64 4, !dbg !797
  store i32 %120, ptr %123, align 4, !dbg !798
  %124 = icmp slt i32 %120, 0, !dbg !799
  br i1 %124, label %267, label %125, !dbg !801

125:                                              ; preds = %118
  %126 = load i32, ptr @gMcCardStep, align 4, !dbg !802
  %127 = add nsw i32 %126, 1, !dbg !803
  store i32 %127, ptr @gMcCardStep, align 4, !dbg !804
  br label %267, !dbg !805

128:                                              ; preds = %13
  %129 = sext i32 %0 to i64, !dbg !806
  %130 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %129, !dbg !806
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 8, !dbg !808
  %132 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %131) #9, !dbg !809
  %133 = icmp eq i32 %132, 0, !dbg !810
  br i1 %133, label %267, label %134, !dbg !811

134:                                              ; preds = %128
  %135 = load i32, ptr %131, align 4, !dbg !812
  %136 = icmp slt i32 %135, 0, !dbg !814
  br i1 %136, label %137, label %142, !dbg !815

137:                                              ; preds = %134
  %138 = icmp eq i32 %135, -4, !dbg !816
  br i1 %138, label %139, label %267, !dbg !819

139:                                              ; preds = %137
  store i32 0, ptr %131, align 4, !dbg !820
  %140 = load i32, ptr @gMcCardStep, align 4, !dbg !822
  %141 = add nsw i32 %140, 1, !dbg !823
  store i32 %141, ptr @gMcCardStep, align 4, !dbg !824
  br label %267, !dbg !825

142:                                              ; preds = %134
  %143 = getelementptr inbounds nuw i8, ptr %130, i64 24, !dbg !826
  store i32 %135, ptr %143, align 4, !dbg !827
  store i32 12, ptr @gMcCardStep, align 4, !dbg !828
  br label %267, !dbg !829

144:                                              ; preds = %13
  %145 = getelementptr inbounds nuw i8, ptr %3, i64 280, !dbg !830
  %146 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %145, i32 noundef 514) #9, !dbg !831
  %147 = sext i32 %0 to i64, !dbg !832
  %148 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %147, !dbg !832
  %149 = getelementptr inbounds nuw i8, ptr %148, i64 4, !dbg !833
  store i32 %146, ptr %149, align 4, !dbg !834
  %150 = icmp slt i32 %146, 0, !dbg !835
  br i1 %150, label %267, label %151, !dbg !837

151:                                              ; preds = %144
  %152 = load i32, ptr @gMcCardStep, align 4, !dbg !838
  %153 = add nsw i32 %152, 1, !dbg !839
  store i32 %153, ptr @gMcCardStep, align 4, !dbg !840
  br label %267, !dbg !841

154:                                              ; preds = %13
  %155 = sext i32 %0 to i64, !dbg !842
  %156 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %155, !dbg !842
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 8, !dbg !844
  %158 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %157) #9, !dbg !845
  %159 = icmp eq i32 %158, 0, !dbg !846
  br i1 %159, label %267, label %160, !dbg !847

160:                                              ; preds = %154
  %161 = load i32, ptr %157, align 4, !dbg !848
  %162 = icmp slt i32 %161, 0, !dbg !850
  br i1 %162, label %267, label %163, !dbg !851

163:                                              ; preds = %160
  %164 = getelementptr inbounds nuw i8, ptr %156, i64 24, !dbg !852
  store i32 %161, ptr %164, align 4, !dbg !853
  store i32 16, ptr @gMcCardStep, align 4, !dbg !854
  br label %267, !dbg !855

165:                                              ; preds = %13
  %166 = sext i32 %0 to i64, !dbg !856
  %167 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %166, !dbg !856
  %168 = getelementptr inbounds nuw i8, ptr %167, i64 24, !dbg !857
  %169 = load i32, ptr %168, align 4, !dbg !857
  %170 = tail call i32 @func_002A2078(i32 noundef %169, i32 noundef 0, i32 noundef 2) #9, !dbg !858
  %171 = getelementptr inbounds nuw i8, ptr %167, i64 4, !dbg !859
  store i32 %170, ptr %171, align 4, !dbg !860
  %172 = icmp slt i32 %170, 0, !dbg !861
  br i1 %172, label %267, label %173, !dbg !863

173:                                              ; preds = %165
  %174 = load i32, ptr @gMcCardStep, align 4, !dbg !864
  %175 = add nsw i32 %174, 1, !dbg !865
  store i32 %175, ptr @gMcCardStep, align 4, !dbg !866
  br label %267, !dbg !867

176:                                              ; preds = %13
  %177 = sext i32 %0 to i64, !dbg !868
  %178 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %177, !dbg !868
  %179 = getelementptr inbounds nuw i8, ptr %178, i64 8, !dbg !870
  %180 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %179) #9, !dbg !871
  %181 = icmp eq i32 %180, 0, !dbg !872
  br i1 %181, label %267, label %182, !dbg !873

182:                                              ; preds = %176
  %183 = load i32, ptr %179, align 4, !dbg !874
  %184 = icmp slt i32 %183, 0, !dbg !876
  br i1 %184, label %267, label %185, !dbg !877

185:                                              ; preds = %182
  %186 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !878
  %187 = load i32, ptr %186, align 4, !dbg !878
  %188 = icmp eq i32 %187, %183, !dbg !880
  br i1 %188, label %192, label %189, !dbg !881

189:                                              ; preds = %185
  %190 = load i32, ptr @gMcCardStep, align 4, !dbg !882
  %191 = add nsw i32 %190, 1, !dbg !884
  store i32 %191, ptr @gMcCardStep, align 4, !dbg !885
  br label %267, !dbg !886

192:                                              ; preds = %185
  store i32 18, ptr @gMcCardStep, align 4, !dbg !887
  br label %267, !dbg !888

193:                                              ; preds = %13
  %194 = sext i32 %0 to i64, !dbg !889
  %195 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %194, !dbg !889
  %196 = getelementptr inbounds nuw i8, ptr %195, i64 24, !dbg !890
  %197 = load i32, ptr %196, align 4, !dbg !890
  %198 = tail call i32 @func_002A2078(i32 noundef %197, i32 noundef 0, i32 noundef 0) #9, !dbg !891
  %199 = getelementptr inbounds nuw i8, ptr %195, i64 4, !dbg !892
  store i32 %198, ptr %199, align 4, !dbg !893
  %200 = icmp slt i32 %198, 0, !dbg !894
  br i1 %200, label %267, label %201, !dbg !896

201:                                              ; preds = %193
  %202 = load i32, ptr @gMcCardStep, align 4, !dbg !897
  %203 = add nsw i32 %202, 1, !dbg !898
  store i32 %203, ptr @gMcCardStep, align 4, !dbg !899
  br label %267, !dbg !900

204:                                              ; preds = %13
  %205 = sext i32 %0 to i64, !dbg !901
  %206 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %205, !dbg !901
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 8, !dbg !903
  %208 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %207) #9, !dbg !904
  %209 = icmp eq i32 %208, 0, !dbg !905
  br i1 %209, label %267, label %210, !dbg !906

210:                                              ; preds = %204
  %211 = load i32, ptr %207, align 4, !dbg !907
  %212 = icmp slt i32 %211, 0, !dbg !909
  br i1 %212, label %267, label %213, !dbg !910

213:                                              ; preds = %210
  %214 = load i32, ptr @gMcCardStep, align 4, !dbg !911
  %215 = add nsw i32 %214, 1, !dbg !912
  store i32 %215, ptr @gMcCardStep, align 4, !dbg !913
  br label %267, !dbg !914

216:                                              ; preds = %13
  %217 = sext i32 %0 to i64, !dbg !915
  %218 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %217, !dbg !915
  %219 = getelementptr inbounds nuw i8, ptr %218, i64 24, !dbg !916
  %220 = load i32, ptr %219, align 4, !dbg !916
  %221 = load ptr addrspace(271), ptr %3, align 4, !dbg !917
  %222 = addrspacecast ptr addrspace(271) %221 to ptr, !dbg !918
  %223 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !919
  %224 = load i32, ptr %223, align 4, !dbg !919
  %225 = tail call i32 @func_002A2320(i32 noundef %220, ptr noundef %222, i32 noundef %224) #9, !dbg !920
  %226 = getelementptr inbounds nuw i8, ptr %218, i64 4, !dbg !921
  store i32 %225, ptr %226, align 4, !dbg !922
  %227 = icmp slt i32 %225, 0, !dbg !923
  br i1 %227, label %267, label %228, !dbg !925

228:                                              ; preds = %216
  %229 = load i32, ptr @gMcCardStep, align 4, !dbg !926
  %230 = add nsw i32 %229, 1, !dbg !927
  store i32 %230, ptr @gMcCardStep, align 4, !dbg !928
  br label %267, !dbg !929

231:                                              ; preds = %13
  %232 = sext i32 %0 to i64, !dbg !930
  %233 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %232, !dbg !930
  %234 = getelementptr inbounds nuw i8, ptr %233, i64 8, !dbg !932
  %235 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %234) #9, !dbg !933
  %236 = icmp eq i32 %235, 0, !dbg !934
  br i1 %236, label %267, label %237, !dbg !935

237:                                              ; preds = %231
  %238 = load i32, ptr %234, align 4, !dbg !936
  %239 = icmp slt i32 %238, 0, !dbg !938
  br i1 %239, label %267, label %240, !dbg !939

240:                                              ; preds = %237
  %241 = load i32, ptr @gMcCardStep, align 4, !dbg !940
  %242 = add nsw i32 %241, 1, !dbg !941
  store i32 %242, ptr @gMcCardStep, align 4, !dbg !942
  br label %267, !dbg !943

243:                                              ; preds = %13
  %244 = sext i32 %0 to i64, !dbg !944
  %245 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %244, !dbg !944
  %246 = getelementptr inbounds nuw i8, ptr %245, i64 24, !dbg !945
  %247 = load i32, ptr %246, align 4, !dbg !945
  %248 = tail call i32 @func_002A1FB8(i32 noundef %247) #9, !dbg !946
  %249 = getelementptr inbounds nuw i8, ptr %245, i64 4, !dbg !947
  store i32 %248, ptr %249, align 4, !dbg !948
  %250 = icmp slt i32 %248, 0, !dbg !949
  br i1 %250, label %267, label %251, !dbg !951

251:                                              ; preds = %243
  %252 = load i32, ptr @gMcCardStep, align 4, !dbg !952
  %253 = add nsw i32 %252, 1, !dbg !953
  store i32 %253, ptr @gMcCardStep, align 4, !dbg !954
  br label %267, !dbg !955

254:                                              ; preds = %13
  %255 = sext i32 %0 to i64, !dbg !956
  %256 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %255, !dbg !956
  %257 = getelementptr inbounds nuw i8, ptr %256, i64 8, !dbg !958
  %258 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %257) #9, !dbg !959
  %259 = icmp eq i32 %258, 0, !dbg !960
  br i1 %259, label %267, label %260, !dbg !961

260:                                              ; preds = %254
  %261 = load i32, ptr %257, align 4, !dbg !962
  %262 = icmp slt i32 %261, 0, !dbg !964
  br i1 %262, label %267, label %263, !dbg !965

263:                                              ; preds = %260
  %264 = load i32, ptr @gMcCardStep, align 4, !dbg !966
  %265 = add nsw i32 %264, 1, !dbg !967
  store i32 %265, ptr @gMcCardStep, align 4, !dbg !968
  br label %267, !dbg !969

266:                                              ; preds = %13
  store i32 0, ptr @gMcCardStep, align 4, !dbg !970
  store i32 0, ptr @gMcCardCmd, align 4, !dbg !971
  br label %267, !dbg !972

267:                                              ; preds = %260, %254, %243, %237, %231, %216, %210, %204, %193, %182, %176, %165, %160, %154, %144, %137, %139, %128, %118, %112, %106, %95, %86, %80, %69, %62, %56, %49, %51, %30, %23, %25, %266, %263, %251, %240, %228, %213, %201, %192, %189, %173, %163, %151, %142, %125, %115, %103, %92, %91, %77, %65, %53, %40, %39, %27
  %268 = phi i32 [ 1, %266 ], [ 1, %263 ], [ 0, %27 ], [ 0, %23 ], [ 0, %39 ], [ 0, %40 ], [ 0, %30 ], [ 0, %53 ], [ 0, %49 ], [ 0, %56 ], [ 0, %65 ], [ 0, %62 ], [ 0, %77 ], [ 0, %69 ], [ 0, %80 ], [ 0, %91 ], [ 0, %92 ], [ 0, %86 ], [ 0, %103 ], [ 0, %95 ], [ 0, %106 ], [ 0, %115 ], [ 0, %112 ], [ 0, %125 ], [ 0, %118 ], [ 0, %128 ], [ 0, %142 ], [ 0, %137 ], [ 0, %151 ], [ 0, %144 ], [ 0, %154 ], [ 0, %163 ], [ 0, %160 ], [ 0, %173 ], [ 0, %165 ], [ 0, %176 ], [ 0, %189 ], [ 0, %192 ], [ 0, %182 ], [ 0, %201 ], [ 0, %193 ], [ 0, %204 ], [ 0, %213 ], [ 0, %210 ], [ 0, %228 ], [ 0, %216 ], [ 0, %231 ], [ 0, %240 ], [ 0, %237 ], [ 0, %251 ], [ 0, %243 ], [ 0, %254 ], [ 0, %25 ], [ 0, %51 ], [ 0, %139 ], [ 0, %260 ], !dbg !973
  ret i32 %268, !dbg !974
}

; Function Attrs: noimplicitfloat
declare !dbg !975 dso_local i32 @func_002A2078(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_ReadFile(i32 noundef %0, ptr noundef %1, i32 noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !978 {
    #dbg_value(i32 %0, !980, !DIExpression(), !985)
    #dbg_value(ptr %1, !981, !DIExpression(), !985)
    #dbg_value(i32 %2, !982, !DIExpression(), !985)
    #dbg_value(ptr %3, !983, !DIExpression(), !985)
  %5 = load i32, ptr @gMcCardCmd, align 4, !dbg !986
  %6 = icmp eq i32 %5, 0, !dbg !988
  br i1 %6, label %11, label %7, !dbg !989

7:                                                ; preds = %4
  %8 = icmp eq i32 %5, 16, !dbg !990
  %9 = load i32, ptr @gMcCardStep, align 4, !dbg !992
  %10 = select i1 %8, i32 %9, i32 0, !dbg !992
  store i32 %10, ptr @gMcCardStep, align 4, !dbg !993
  br label %13, !dbg !994

11:                                               ; preds = %4
  %12 = load i32, ptr @gMcCardStep, align 4, !dbg !995
  br label %13, !dbg !995

13:                                               ; preds = %11, %7
  %14 = phi i32 [ %12, %11 ], [ %10, %7 ], !dbg !995
  switch i32 %14, label %96 [
    i32 0, label %15
    i32 1, label %30
    i32 2, label %44
    i32 3, label %55
    i32 4, label %72
    i32 5, label %83
  ], !dbg !996

15:                                               ; preds = %13
  %16 = sext i32 %0 to i64, !dbg !997
  %17 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %16, !dbg !997
  store i32 0, ptr %17, align 4, !dbg !999
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !1000
  store i32 0, ptr %18, align 4, !dbg !1001
  store i32 16, ptr @gMcCardCmd, align 4, !dbg !1002
  %19 = getelementptr inbounds nuw i8, ptr %3, i64 664, !dbg !1003
  %20 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %19, i32 noundef 1) #9, !dbg !1004
    #dbg_value(i32 %20, !984, !DIExpression(), !985)
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !1005
  store i32 %20, ptr %21, align 4, !dbg !1006
  %22 = icmp slt i32 %20, 0, !dbg !1007
  br i1 %22, label %23, label %27, !dbg !1009

23:                                               ; preds = %15
  %24 = icmp eq i32 %20, -200, !dbg !1010
  br i1 %24, label %25, label %96, !dbg !1013

25:                                               ; preds = %23
  %26 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1014
  br label %96, !dbg !1016

27:                                               ; preds = %15
  %28 = load i32, ptr @gMcCardStep, align 4, !dbg !1017
  %29 = add nsw i32 %28, 1, !dbg !1018
  store i32 %29, ptr @gMcCardStep, align 4, !dbg !1019
  br label %96, !dbg !1020

30:                                               ; preds = %13
  %31 = sext i32 %0 to i64, !dbg !1021
  %32 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %31, !dbg !1021
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 8, !dbg !1023
  %34 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %33) #9, !dbg !1024
  %35 = icmp eq i32 %34, 0, !dbg !1025
  br i1 %35, label %96, label %36, !dbg !1026

36:                                               ; preds = %30
  %37 = load i32, ptr %33, align 4, !dbg !1027
  %38 = icmp slt i32 %37, 0, !dbg !1029
  br i1 %38, label %39, label %40, !dbg !1030

39:                                               ; preds = %36
  store i32 0, ptr @gMcCardStep, align 4, !dbg !1031
  br label %96, !dbg !1033

40:                                               ; preds = %36
  %41 = getelementptr inbounds nuw i8, ptr %32, i64 24, !dbg !1034
  store i32 %37, ptr %41, align 4, !dbg !1035
  %42 = load i32, ptr @gMcCardStep, align 4, !dbg !1036
  %43 = add nsw i32 %42, 1, !dbg !1037
  store i32 %43, ptr @gMcCardStep, align 4, !dbg !1038
  br label %96, !dbg !1039

44:                                               ; preds = %13
  %45 = sext i32 %0 to i64, !dbg !1040
  %46 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %45, !dbg !1040
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 24, !dbg !1041
  %48 = load i32, ptr %47, align 4, !dbg !1041
  %49 = tail call i32 @func_002A2208(i32 noundef %48, ptr noundef %1, i32 noundef %2) #9, !dbg !1042
  %50 = getelementptr inbounds nuw i8, ptr %46, i64 4, !dbg !1043
  store i32 %49, ptr %50, align 4, !dbg !1044
  %51 = icmp slt i32 %49, 0, !dbg !1045
  br i1 %51, label %96, label %52, !dbg !1047

52:                                               ; preds = %44
  %53 = load i32, ptr @gMcCardStep, align 4, !dbg !1048
  %54 = add nsw i32 %53, 1, !dbg !1049
  store i32 %54, ptr @gMcCardStep, align 4, !dbg !1050
  br label %96, !dbg !1051

55:                                               ; preds = %13
  %56 = sext i32 %0 to i64, !dbg !1052
  %57 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %56, !dbg !1052
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 8, !dbg !1054
  %59 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %58) #9, !dbg !1055
  %60 = icmp eq i32 %59, 0, !dbg !1056
  br i1 %60, label %96, label %61, !dbg !1057

61:                                               ; preds = %55
  %62 = load i32, ptr %58, align 4, !dbg !1058
  %63 = icmp slt i32 %62, 0, !dbg !1060
  br i1 %63, label %64, label %65, !dbg !1061

64:                                               ; preds = %61
  store i32 0, ptr @gMcCardStep, align 4, !dbg !1062
  br label %96, !dbg !1064

65:                                               ; preds = %61
  %66 = icmp eq i32 %62, %2, !dbg !1065
  %67 = load i32, ptr %57, align 4, !dbg !1067
  %68 = select i1 %66, i32 2, i32 1
  %69 = or i32 %67, %68, !dbg !1067
  store i32 %69, ptr %57, align 4, !dbg !1067
  %70 = load i32, ptr @gMcCardStep, align 4, !dbg !1068
  %71 = add nsw i32 %70, 1, !dbg !1069
  store i32 %71, ptr @gMcCardStep, align 4, !dbg !1070
  br label %96, !dbg !1071

72:                                               ; preds = %13
  %73 = sext i32 %0 to i64, !dbg !1072
  %74 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %73, !dbg !1072
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 24, !dbg !1073
  %76 = load i32, ptr %75, align 4, !dbg !1073
  %77 = tail call i32 @func_002A1FB8(i32 noundef %76) #9, !dbg !1074
  %78 = getelementptr inbounds nuw i8, ptr %74, i64 4, !dbg !1075
  store i32 %77, ptr %78, align 4, !dbg !1076
  %79 = icmp slt i32 %77, 0, !dbg !1077
  br i1 %79, label %96, label %80, !dbg !1079

80:                                               ; preds = %72
  %81 = load i32, ptr @gMcCardStep, align 4, !dbg !1080
  %82 = add nsw i32 %81, 1, !dbg !1081
  store i32 %82, ptr @gMcCardStep, align 4, !dbg !1082
  br label %96, !dbg !1083

83:                                               ; preds = %13
  %84 = sext i32 %0 to i64, !dbg !1084
  %85 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %84, !dbg !1084
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 8, !dbg !1086
  %87 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %86) #9, !dbg !1087
  %88 = icmp eq i32 %87, 0, !dbg !1088
  br i1 %88, label %96, label %89, !dbg !1089

89:                                               ; preds = %83
  %90 = load i32, ptr %86, align 4, !dbg !1090
  %91 = icmp slt i32 %90, 0, !dbg !1092
  br i1 %91, label %92, label %93, !dbg !1093

92:                                               ; preds = %89
  store i32 0, ptr @gMcCardStep, align 4, !dbg !1094
  br label %96, !dbg !1096

93:                                               ; preds = %89
  %94 = load i32, ptr @gMcCardStep, align 4, !dbg !1097
  %95 = add nsw i32 %94, 1, !dbg !1098
  store i32 %95, ptr @gMcCardStep, align 4, !dbg !1099
  br label %96, !dbg !1100

96:                                               ; preds = %13, %83, %72, %55, %44, %30, %23, %25, %93, %92, %80, %65, %64, %52, %40, %39, %27
  %97 = phi i32 [ 0, %83 ], [ 1, %93 ], [ 0, %27 ], [ 0, %23 ], [ 0, %39 ], [ 0, %40 ], [ 0, %30 ], [ 0, %52 ], [ 0, %44 ], [ 0, %64 ], [ 0, %65 ], [ 0, %55 ], [ 0, %80 ], [ 0, %72 ], [ 0, %92 ], [ 0, %25 ], [ 1, %13 ], !dbg !1101
  ret i32 %97, !dbg !1102
}

; Function Attrs: noimplicitfloat
declare !dbg !1103 dso_local i32 @func_002A2208(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_LoadFile(i32 noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1104 {
    #dbg_value(i32 %0, !1106, !DIExpression(), !1109)
    #dbg_value(ptr %1, !1107, !DIExpression(), !1109)
  %3 = load i32, ptr @gMcCardCmd, align 4, !dbg !1110
  %4 = icmp eq i32 %3, 0, !dbg !1112
  br i1 %4, label %9, label %5, !dbg !1113

5:                                                ; preds = %2
  %6 = icmp eq i32 %3, 17, !dbg !1114
  %7 = load i32, ptr @gMcCardStep, align 4, !dbg !1116
  %8 = select i1 %6, i32 %7, i32 0, !dbg !1116
  store i32 %8, ptr @gMcCardStep, align 4, !dbg !1117
  br label %11, !dbg !1118

9:                                                ; preds = %2
  %10 = load i32, ptr @gMcCardStep, align 4, !dbg !1119
  br label %11, !dbg !1119

11:                                               ; preds = %9, %5
  %12 = phi i32 [ %10, %9 ], [ %8, %5 ], !dbg !1119
  switch i32 %12, label %148 [
    i32 0, label %13
    i32 1, label %29
    i32 2, label %42
    i32 3, label %53
    i32 4, label %66
    i32 5, label %77
    i32 6, label %89
    i32 7, label %106
    i32 8, label %125
    i32 9, label %136
  ], !dbg !1120

13:                                               ; preds = %11
  %14 = sext i32 %0 to i64, !dbg !1121
  %15 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %14, !dbg !1121
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 32, !dbg !1123
  store ptr addrspace(271) null, ptr %16, align 4, !dbg !1124
  store i32 0, ptr %15, align 4, !dbg !1125
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !1126
  store i32 0, ptr %17, align 4, !dbg !1127
  store i32 17, ptr @gMcCardCmd, align 4, !dbg !1128
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 664, !dbg !1129
  %19 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %18, i32 noundef 1) #9, !dbg !1130
    #dbg_value(i32 %19, !1108, !DIExpression(), !1109)
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1131
  store i32 %19, ptr %20, align 4, !dbg !1132
  %21 = icmp slt i32 %19, 0, !dbg !1133
  br i1 %21, label %22, label %26, !dbg !1135

22:                                               ; preds = %13
  %23 = icmp eq i32 %19, -200, !dbg !1136
  br i1 %23, label %24, label %148, !dbg !1139

24:                                               ; preds = %22
  %25 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1140
  br label %148, !dbg !1142

26:                                               ; preds = %13
  %27 = load i32, ptr @gMcCardStep, align 4, !dbg !1143
  %28 = add nsw i32 %27, 1, !dbg !1144
  store i32 %28, ptr @gMcCardStep, align 4, !dbg !1145
  br label %148, !dbg !1146

29:                                               ; preds = %11
  %30 = sext i32 %0 to i64, !dbg !1147
  %31 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %30, !dbg !1147
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8, !dbg !1149
  %33 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %32) #9, !dbg !1150
  %34 = icmp eq i32 %33, 0, !dbg !1151
  br i1 %34, label %148, label %35, !dbg !1152

35:                                               ; preds = %29
  %36 = load i32, ptr %32, align 4, !dbg !1153
  %37 = icmp slt i32 %36, 0, !dbg !1155
  br i1 %37, label %148, label %38, !dbg !1156

38:                                               ; preds = %35
  %39 = getelementptr inbounds nuw i8, ptr %31, i64 24, !dbg !1157
  store i32 %36, ptr %39, align 4, !dbg !1158
  %40 = load i32, ptr @gMcCardStep, align 4, !dbg !1159
  %41 = add nsw i32 %40, 1, !dbg !1160
  store i32 %41, ptr @gMcCardStep, align 4, !dbg !1161
  br label %148, !dbg !1162

42:                                               ; preds = %11
  %43 = sext i32 %0 to i64, !dbg !1163
  %44 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %43, !dbg !1163
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 24, !dbg !1164
  %46 = load i32, ptr %45, align 4, !dbg !1164
  %47 = tail call i32 @func_002A2078(i32 noundef %46, i32 noundef 0, i32 noundef 2) #9, !dbg !1165
  %48 = getelementptr inbounds nuw i8, ptr %44, i64 4, !dbg !1166
  store i32 %47, ptr %48, align 4, !dbg !1167
  %49 = icmp slt i32 %47, 0, !dbg !1168
  br i1 %49, label %148, label %50, !dbg !1170

50:                                               ; preds = %42
  %51 = load i32, ptr @gMcCardStep, align 4, !dbg !1171
  %52 = add nsw i32 %51, 1, !dbg !1172
  store i32 %52, ptr @gMcCardStep, align 4, !dbg !1173
  br label %148, !dbg !1174

53:                                               ; preds = %11
  %54 = sext i32 %0 to i64, !dbg !1175
  %55 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %54, !dbg !1175
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 8, !dbg !1177
  %57 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %56) #9, !dbg !1178
  %58 = icmp eq i32 %57, 0, !dbg !1179
  br i1 %58, label %148, label %59, !dbg !1180

59:                                               ; preds = %53
  %60 = load i32, ptr %56, align 4, !dbg !1181
  %61 = icmp slt i32 %60, 0, !dbg !1183
  br i1 %61, label %148, label %62, !dbg !1184

62:                                               ; preds = %59
  %63 = getelementptr inbounds nuw i8, ptr %55, i64 28, !dbg !1185
  store i32 %60, ptr %63, align 4, !dbg !1186
  %64 = load i32, ptr @gMcCardStep, align 4, !dbg !1187
  %65 = add nsw i32 %64, 1, !dbg !1188
  store i32 %65, ptr @gMcCardStep, align 4, !dbg !1189
  br label %148, !dbg !1190

66:                                               ; preds = %11
  %67 = sext i32 %0 to i64, !dbg !1191
  %68 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %67, !dbg !1191
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 24, !dbg !1192
  %70 = load i32, ptr %69, align 4, !dbg !1192
  %71 = tail call i32 @func_002A2078(i32 noundef %70, i32 noundef 0, i32 noundef 0) #9, !dbg !1193
  %72 = getelementptr inbounds nuw i8, ptr %68, i64 4, !dbg !1194
  store i32 %71, ptr %72, align 4, !dbg !1195
  %73 = icmp slt i32 %71, 0, !dbg !1196
  br i1 %73, label %148, label %74, !dbg !1198

74:                                               ; preds = %66
  %75 = load i32, ptr @gMcCardStep, align 4, !dbg !1199
  %76 = add nsw i32 %75, 1, !dbg !1200
  store i32 %76, ptr @gMcCardStep, align 4, !dbg !1201
  br label %148, !dbg !1202

77:                                               ; preds = %11
  %78 = sext i32 %0 to i64, !dbg !1203
  %79 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %78, !dbg !1203
  %80 = getelementptr inbounds nuw i8, ptr %79, i64 8, !dbg !1205
  %81 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %80) #9, !dbg !1206
  %82 = icmp eq i32 %81, 0, !dbg !1207
  br i1 %82, label %148, label %83, !dbg !1208

83:                                               ; preds = %77
  %84 = load i32, ptr %80, align 4, !dbg !1209
  %85 = icmp slt i32 %84, 0, !dbg !1211
  br i1 %85, label %148, label %86, !dbg !1212

86:                                               ; preds = %83
  %87 = load i32, ptr @gMcCardStep, align 4, !dbg !1213
  %88 = add nsw i32 %87, 1, !dbg !1214
  store i32 %88, ptr @gMcCardStep, align 4, !dbg !1215
  br label %148, !dbg !1216

89:                                               ; preds = %11
  %90 = sext i32 %0 to i64, !dbg !1217
  %91 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %90, !dbg !1217
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 28, !dbg !1218
  %93 = load i32, ptr %92, align 4, !dbg !1218
  %94 = tail call ptr @Heap_Alloc(i32 noundef %93, i32 noundef 32, i32 noundef 0, i32 noundef 2) #9, !dbg !1219
  %95 = addrspacecast ptr %94 to ptr addrspace(271), !dbg !1220
  %96 = getelementptr inbounds nuw i8, ptr %91, i64 32, !dbg !1221
  store ptr addrspace(271) %95, ptr %96, align 4, !dbg !1222
  %97 = getelementptr inbounds nuw i8, ptr %91, i64 24, !dbg !1223
  %98 = load i32, ptr %97, align 4, !dbg !1223
  %99 = load i32, ptr %92, align 4, !dbg !1224
  %100 = tail call i32 @func_002A2208(i32 noundef %98, ptr noundef %94, i32 noundef %99) #9, !dbg !1225
  %101 = getelementptr inbounds nuw i8, ptr %91, i64 4, !dbg !1226
  store i32 %100, ptr %101, align 4, !dbg !1227
  %102 = icmp slt i32 %100, 0, !dbg !1228
  br i1 %102, label %148, label %103, !dbg !1230

103:                                              ; preds = %89
  %104 = load i32, ptr @gMcCardStep, align 4, !dbg !1231
  %105 = add nsw i32 %104, 1, !dbg !1232
  store i32 %105, ptr @gMcCardStep, align 4, !dbg !1233
  br label %148, !dbg !1234

106:                                              ; preds = %11
  %107 = sext i32 %0 to i64, !dbg !1235
  %108 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %107, !dbg !1235
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 8, !dbg !1237
  %110 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %109) #9, !dbg !1238
  %111 = icmp eq i32 %110, 0, !dbg !1239
  br i1 %111, label %148, label %112, !dbg !1240

112:                                              ; preds = %106
  %113 = load i32, ptr %109, align 4, !dbg !1241
  %114 = icmp slt i32 %113, 0, !dbg !1243
  br i1 %114, label %148, label %115, !dbg !1244

115:                                              ; preds = %112
  %116 = getelementptr inbounds nuw i8, ptr %108, i64 28, !dbg !1245
  %117 = load i32, ptr %116, align 4, !dbg !1245
  %118 = icmp eq i32 %113, %117, !dbg !1247
  br i1 %118, label %122, label %119, !dbg !1248

119:                                              ; preds = %115
  %120 = load i32, ptr %108, align 4, !dbg !1249
  %121 = or i32 %120, 1, !dbg !1251
  store i32 %121, ptr %108, align 4, !dbg !1252
  br label %122, !dbg !1253

122:                                              ; preds = %119, %115
  %123 = load i32, ptr @gMcCardStep, align 4, !dbg !1254
  %124 = add nsw i32 %123, 1, !dbg !1255
  store i32 %124, ptr @gMcCardStep, align 4, !dbg !1256
  br label %148, !dbg !1257

125:                                              ; preds = %11
  %126 = sext i32 %0 to i64, !dbg !1258
  %127 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %126, !dbg !1258
  %128 = getelementptr inbounds nuw i8, ptr %127, i64 24, !dbg !1259
  %129 = load i32, ptr %128, align 4, !dbg !1259
  %130 = tail call i32 @func_002A1FB8(i32 noundef %129) #9, !dbg !1260
  %131 = getelementptr inbounds nuw i8, ptr %127, i64 4, !dbg !1261
  store i32 %130, ptr %131, align 4, !dbg !1262
  %132 = icmp slt i32 %130, 0, !dbg !1263
  br i1 %132, label %148, label %133, !dbg !1265

133:                                              ; preds = %125
  %134 = load i32, ptr @gMcCardStep, align 4, !dbg !1266
  %135 = add nsw i32 %134, 1, !dbg !1267
  store i32 %135, ptr @gMcCardStep, align 4, !dbg !1268
  br label %148, !dbg !1269

136:                                              ; preds = %11
  %137 = sext i32 %0 to i64, !dbg !1270
  %138 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %137, !dbg !1270
  %139 = getelementptr inbounds nuw i8, ptr %138, i64 8, !dbg !1272
  %140 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %139) #9, !dbg !1273
  %141 = icmp eq i32 %140, 0, !dbg !1274
  br i1 %141, label %148, label %142, !dbg !1275

142:                                              ; preds = %136
  %143 = load i32, ptr %139, align 4, !dbg !1276
  %144 = icmp slt i32 %143, 0, !dbg !1278
  br i1 %144, label %148, label %145, !dbg !1279

145:                                              ; preds = %142
  %146 = load i32, ptr @gMcCardStep, align 4, !dbg !1280
  %147 = add nsw i32 %146, 1, !dbg !1281
  store i32 %147, ptr @gMcCardStep, align 4, !dbg !1282
  br label %148, !dbg !1283

148:                                              ; preds = %11, %142, %136, %125, %112, %106, %89, %83, %77, %66, %59, %53, %42, %35, %29, %22, %24, %145, %133, %122, %103, %86, %74, %62, %50, %38, %26
  %149 = phi i32 [ 0, %142 ], [ 1, %145 ], [ 0, %26 ], [ 0, %22 ], [ 0, %29 ], [ 0, %38 ], [ 0, %35 ], [ 0, %50 ], [ 0, %42 ], [ 0, %53 ], [ 0, %62 ], [ 0, %59 ], [ 0, %74 ], [ 0, %66 ], [ 0, %77 ], [ 0, %86 ], [ 0, %83 ], [ 0, %103 ], [ 0, %89 ], [ 0, %106 ], [ 0, %122 ], [ 0, %112 ], [ 0, %133 ], [ 0, %125 ], [ 0, %136 ], [ 0, %24 ], [ 1, %11 ], !dbg !1284
  ret i32 %149, !dbg !1285
}

; Function Attrs: noimplicitfloat
declare !dbg !1286 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_CheckFiles(i32 noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1290 {
    #dbg_value(i32 %0, !1292, !DIExpression(), !1296)
    #dbg_value(ptr %1, !1293, !DIExpression(), !1296)
  %3 = load i32, ptr @gMcCardCmd, align 4, !dbg !1297
  %4 = icmp eq i32 %3, 0, !dbg !1299
  br i1 %4, label %9, label %5, !dbg !1300

5:                                                ; preds = %2
  %6 = icmp eq i32 %3, 18, !dbg !1301
  %7 = load i32, ptr @gMcCardStep, align 4, !dbg !1303
  %8 = select i1 %6, i32 %7, i32 0, !dbg !1303
  store i32 %8, ptr @gMcCardStep, align 4, !dbg !1304
  br label %11, !dbg !1305

9:                                                ; preds = %2
  %10 = load i32, ptr @gMcCardStep, align 4, !dbg !1306
  br label %11, !dbg !1306

11:                                               ; preds = %9, %5
  %12 = phi i32 [ %10, %9 ], [ %8, %5 ], !dbg !1306
  switch i32 %12, label %164 [
    i32 0, label %13
    i32 1, label %28
    i32 2, label %41
    i32 3, label %52
    i32 4, label %64
    i32 5, label %78
    i32 6, label %91
    i32 7, label %102
    i32 8, label %114
    i32 9, label %128
    i32 10, label %141
    i32 11, label %152
  ], !dbg !1307

13:                                               ; preds = %11
  %14 = sext i32 %0 to i64, !dbg !1308
  %15 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %14, !dbg !1308
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !1310
  store i32 0, ptr %16, align 4, !dbg !1311
  store i32 18, ptr @gMcCardCmd, align 4, !dbg !1312
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 664, !dbg !1313
  %18 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %17, i32 noundef 1) #9, !dbg !1314
    #dbg_value(i32 %18, !1294, !DIExpression(), !1296)
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1315
  store i32 %18, ptr %19, align 4, !dbg !1316
  %20 = icmp slt i32 %18, 0, !dbg !1317
  br i1 %20, label %21, label %25, !dbg !1319

21:                                               ; preds = %13
  %22 = icmp eq i32 %18, -200, !dbg !1320
  br i1 %22, label %23, label %164, !dbg !1323

23:                                               ; preds = %21
  %24 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1324
  br label %164, !dbg !1326

25:                                               ; preds = %13
  %26 = load i32, ptr @gMcCardStep, align 4, !dbg !1327
  %27 = add nsw i32 %26, 1, !dbg !1328
  store i32 %27, ptr @gMcCardStep, align 4, !dbg !1329
  br label %164, !dbg !1330

28:                                               ; preds = %11
  %29 = sext i32 %0 to i64, !dbg !1331
  %30 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %29, !dbg !1331
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8, !dbg !1333
  %32 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %31) #9, !dbg !1334
  %33 = icmp eq i32 %32, 1, !dbg !1335
  br i1 %33, label %34, label %164, !dbg !1336

34:                                               ; preds = %28
  %35 = load i32, ptr %31, align 4, !dbg !1337
  %36 = icmp slt i32 %35, 0, !dbg !1339
  br i1 %36, label %164, label %37, !dbg !1340

37:                                               ; preds = %34
  %38 = getelementptr inbounds nuw i8, ptr %30, i64 24, !dbg !1341
  store i32 %35, ptr %38, align 4, !dbg !1342
  %39 = load i32, ptr @gMcCardStep, align 4, !dbg !1343
  %40 = add nsw i32 %39, 1, !dbg !1344
  store i32 %40, ptr @gMcCardStep, align 4, !dbg !1345
  br label %164, !dbg !1346

41:                                               ; preds = %11
  %42 = sext i32 %0 to i64, !dbg !1347
  %43 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %42, !dbg !1347
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 24, !dbg !1348
  %45 = load i32, ptr %44, align 4, !dbg !1348
  %46 = tail call i32 @func_002A1FB8(i32 noundef %45) #9, !dbg !1349
  %47 = getelementptr inbounds nuw i8, ptr %43, i64 4, !dbg !1350
  store i32 %46, ptr %47, align 4, !dbg !1351
  %48 = icmp slt i32 %46, 0, !dbg !1352
  br i1 %48, label %164, label %49, !dbg !1354

49:                                               ; preds = %41
  %50 = load i32, ptr @gMcCardStep, align 4, !dbg !1355
  %51 = add nsw i32 %50, 1, !dbg !1356
  store i32 %51, ptr @gMcCardStep, align 4, !dbg !1357
  br label %164, !dbg !1358

52:                                               ; preds = %11
  %53 = sext i32 %0 to i64, !dbg !1359
  %54 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %53, !dbg !1359
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 8, !dbg !1361
  %56 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %55) #9, !dbg !1362
  %57 = icmp eq i32 %56, 0, !dbg !1363
  br i1 %57, label %164, label %58, !dbg !1364

58:                                               ; preds = %52
  %59 = load i32, ptr %55, align 4, !dbg !1365
  %60 = icmp slt i32 %59, 0, !dbg !1367
  br i1 %60, label %164, label %61, !dbg !1368

61:                                               ; preds = %58
  %62 = load i32, ptr @gMcCardStep, align 4, !dbg !1369
  %63 = add nsw i32 %62, 1, !dbg !1370
  store i32 %63, ptr @gMcCardStep, align 4, !dbg !1371
  br label %164, !dbg !1372

64:                                               ; preds = %11
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !1373
  %66 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %65, i32 noundef 1) #9, !dbg !1374
    #dbg_value(i32 %66, !1295, !DIExpression(), !1296)
  %67 = sext i32 %0 to i64, !dbg !1375
  %68 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %67, !dbg !1375
  %69 = getelementptr inbounds nuw i8, ptr %68, i64 4, !dbg !1376
  store i32 %66, ptr %69, align 4, !dbg !1377
  %70 = icmp slt i32 %66, 0, !dbg !1378
  br i1 %70, label %71, label %75, !dbg !1380

71:                                               ; preds = %64
  %72 = icmp eq i32 %66, -200, !dbg !1381
  br i1 %72, label %73, label %164, !dbg !1384

73:                                               ; preds = %71
  %74 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1385
  br label %164, !dbg !1387

75:                                               ; preds = %64
  %76 = load i32, ptr @gMcCardStep, align 4, !dbg !1388
  %77 = add nsw i32 %76, 1, !dbg !1389
  store i32 %77, ptr @gMcCardStep, align 4, !dbg !1390
  br label %164, !dbg !1391

78:                                               ; preds = %11
  %79 = sext i32 %0 to i64, !dbg !1392
  %80 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %79, !dbg !1392
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 8, !dbg !1394
  %82 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %81) #9, !dbg !1395
  %83 = icmp eq i32 %82, 1, !dbg !1396
  br i1 %83, label %84, label %164, !dbg !1397

84:                                               ; preds = %78
  %85 = load i32, ptr %81, align 4, !dbg !1398
  %86 = icmp slt i32 %85, 0, !dbg !1400
  br i1 %86, label %164, label %87, !dbg !1401

87:                                               ; preds = %84
  %88 = getelementptr inbounds nuw i8, ptr %80, i64 24, !dbg !1402
  store i32 %85, ptr %88, align 4, !dbg !1403
  %89 = load i32, ptr @gMcCardStep, align 4, !dbg !1404
  %90 = add nsw i32 %89, 1, !dbg !1405
  store i32 %90, ptr @gMcCardStep, align 4, !dbg !1406
  br label %164, !dbg !1407

91:                                               ; preds = %11
  %92 = sext i32 %0 to i64, !dbg !1408
  %93 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %92, !dbg !1408
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 24, !dbg !1409
  %95 = load i32, ptr %94, align 4, !dbg !1409
  %96 = tail call i32 @func_002A1FB8(i32 noundef %95) #9, !dbg !1410
  %97 = getelementptr inbounds nuw i8, ptr %93, i64 4, !dbg !1411
  store i32 %96, ptr %97, align 4, !dbg !1412
  %98 = icmp slt i32 %96, 0, !dbg !1413
  br i1 %98, label %164, label %99, !dbg !1415

99:                                               ; preds = %91
  %100 = load i32, ptr @gMcCardStep, align 4, !dbg !1416
  %101 = add nsw i32 %100, 1, !dbg !1417
  store i32 %101, ptr @gMcCardStep, align 4, !dbg !1418
  br label %164, !dbg !1419

102:                                              ; preds = %11
  %103 = sext i32 %0 to i64, !dbg !1420
  %104 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %103, !dbg !1420
  %105 = getelementptr inbounds nuw i8, ptr %104, i64 8, !dbg !1422
  %106 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %105) #9, !dbg !1423
  %107 = icmp eq i32 %106, 0, !dbg !1424
  br i1 %107, label %164, label %108, !dbg !1425

108:                                              ; preds = %102
  %109 = load i32, ptr %105, align 4, !dbg !1426
  %110 = icmp slt i32 %109, 0, !dbg !1428
  br i1 %110, label %164, label %111, !dbg !1429

111:                                              ; preds = %108
  %112 = load i32, ptr @gMcCardStep, align 4, !dbg !1430
  %113 = add nsw i32 %112, 1, !dbg !1431
  store i32 %113, ptr @gMcCardStep, align 4, !dbg !1432
  br label %164, !dbg !1433

114:                                              ; preds = %11
  %115 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !1434
  %116 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %115, i32 noundef 1) #9, !dbg !1435
    #dbg_value(i32 %116, !1295, !DIExpression(), !1296)
  %117 = sext i32 %0 to i64, !dbg !1436
  %118 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %117, !dbg !1436
  %119 = getelementptr inbounds nuw i8, ptr %118, i64 4, !dbg !1437
  store i32 %116, ptr %119, align 4, !dbg !1438
  %120 = icmp slt i32 %116, 0, !dbg !1439
  br i1 %120, label %121, label %125, !dbg !1441

121:                                              ; preds = %114
  %122 = icmp eq i32 %116, -200, !dbg !1442
  br i1 %122, label %123, label %164, !dbg !1445

123:                                              ; preds = %121
  %124 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1446
  br label %164, !dbg !1448

125:                                              ; preds = %114
  %126 = load i32, ptr @gMcCardStep, align 4, !dbg !1449
  %127 = add nsw i32 %126, 1, !dbg !1450
  store i32 %127, ptr @gMcCardStep, align 4, !dbg !1451
  br label %164, !dbg !1452

128:                                              ; preds = %11
  %129 = sext i32 %0 to i64, !dbg !1453
  %130 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %129, !dbg !1453
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 8, !dbg !1455
  %132 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %131) #9, !dbg !1456
  %133 = icmp eq i32 %132, 1, !dbg !1457
  br i1 %133, label %134, label %164, !dbg !1458

134:                                              ; preds = %128
  %135 = load i32, ptr %131, align 4, !dbg !1459
  %136 = icmp slt i32 %135, 0, !dbg !1461
  br i1 %136, label %164, label %137, !dbg !1462

137:                                              ; preds = %134
  %138 = getelementptr inbounds nuw i8, ptr %130, i64 24, !dbg !1463
  store i32 %135, ptr %138, align 4, !dbg !1464
  %139 = load i32, ptr @gMcCardStep, align 4, !dbg !1465
  %140 = add nsw i32 %139, 1, !dbg !1466
  store i32 %140, ptr @gMcCardStep, align 4, !dbg !1467
  br label %164, !dbg !1468

141:                                              ; preds = %11
  %142 = sext i32 %0 to i64, !dbg !1469
  %143 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %142, !dbg !1469
  %144 = getelementptr inbounds nuw i8, ptr %143, i64 24, !dbg !1470
  %145 = load i32, ptr %144, align 4, !dbg !1470
  %146 = tail call i32 @func_002A1FB8(i32 noundef %145) #9, !dbg !1471
  %147 = getelementptr inbounds nuw i8, ptr %143, i64 4, !dbg !1472
  store i32 %146, ptr %147, align 4, !dbg !1473
  %148 = icmp slt i32 %146, 0, !dbg !1474
  br i1 %148, label %164, label %149, !dbg !1476

149:                                              ; preds = %141
  %150 = load i32, ptr @gMcCardStep, align 4, !dbg !1477
  %151 = add nsw i32 %150, 1, !dbg !1478
  store i32 %151, ptr @gMcCardStep, align 4, !dbg !1479
  br label %164, !dbg !1480

152:                                              ; preds = %11
  %153 = sext i32 %0 to i64, !dbg !1481
  %154 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %153, !dbg !1481
  %155 = getelementptr inbounds nuw i8, ptr %154, i64 8, !dbg !1483
  %156 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %155) #9, !dbg !1484
  %157 = icmp eq i32 %156, 0, !dbg !1485
  br i1 %157, label %164, label %158, !dbg !1486

158:                                              ; preds = %152
  %159 = load i32, ptr %155, align 4, !dbg !1487
  %160 = icmp slt i32 %159, 0, !dbg !1489
  br i1 %160, label %164, label %161, !dbg !1490

161:                                              ; preds = %158
  %162 = load i32, ptr @gMcCardStep, align 4, !dbg !1491
  %163 = add nsw i32 %162, 1, !dbg !1492
  store i32 %163, ptr @gMcCardStep, align 4, !dbg !1493
  br label %164, !dbg !1494

164:                                              ; preds = %11, %158, %152, %141, %134, %128, %121, %108, %102, %91, %84, %78, %71, %58, %52, %41, %34, %28, %21, %161, %149, %137, %125, %123, %111, %99, %87, %75, %73, %61, %49, %37, %25, %23
  %165 = phi i32 [ 0, %158 ], [ 0, %23 ], [ 1, %161 ], [ 0, %25 ], [ 0, %21 ], [ 0, %28 ], [ 0, %37 ], [ 0, %34 ], [ 0, %49 ], [ 0, %41 ], [ 0, %52 ], [ 0, %61 ], [ 0, %73 ], [ 0, %58 ], [ 0, %75 ], [ 0, %71 ], [ 0, %78 ], [ 0, %87 ], [ 0, %84 ], [ 0, %99 ], [ 0, %91 ], [ 0, %102 ], [ 0, %111 ], [ 0, %123 ], [ 0, %108 ], [ 0, %125 ], [ 0, %121 ], [ 0, %128 ], [ 0, %137 ], [ 0, %134 ], [ 0, %149 ], [ 0, %141 ], [ 0, %152 ], [ 1, %11 ], !dbg !1495
  ret i32 %165, !dbg !1496
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @McCardFile_SetNames(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #2 !dbg !1497 {
    #dbg_value(ptr %0, !1501, !DIExpression(), !1506)
    #dbg_value(ptr %1, !1502, !DIExpression(), !1506)
    #dbg_value(i32 %2, !1503, !DIExpression(), !1506)
    #dbg_value(i32 %3, !1504, !DIExpression(), !1506)
    #dbg_value(i32 %4, !1505, !DIExpression(), !1506)
  %6 = icmp sgt i32 %2, -1, !dbg !1507
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1509
  %8 = tail call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 128) #9, !dbg !1509
  br i1 %6, label %9, label %11, !dbg !1510

9:                                                ; preds = %5
  %10 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.1, ptr noundef nonnull @.str.2, ptr noundef %1, i32 noundef %2) #9, !dbg !1511
  br label %13, !dbg !1513

11:                                               ; preds = %5
  %12 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.3, ptr noundef nonnull @.str.2, ptr noundef %1) #9, !dbg !1514
  br label %13

13:                                               ; preds = %11, %9
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !1516
  %15 = tail call ptr @memset(ptr noundef nonnull %14, i32 noundef 0, i32 noundef 128) #9, !dbg !1517
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !1518
  %17 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %14, ptr noundef nonnull @.str.4, ptr noundef nonnull %16) #9, !dbg !1519
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 280, !dbg !1520
  %19 = tail call ptr @memset(ptr noundef nonnull %18, i32 noundef 0, i32 noundef 128) #9, !dbg !1521
  %20 = icmp eq i32 %4, 0, !dbg !1522
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 408, !dbg !1524
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 536, !dbg !1525
  %23 = select i1 %20, ptr @.str.5, ptr @.str.6
  %24 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %18, ptr noundef nonnull %23, ptr noundef nonnull %16) #9, !dbg !1526
  %25 = tail call ptr @memset(ptr noundef nonnull %21, i32 noundef 0, i32 noundef 128) #9, !dbg !1527
  %26 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %21, ptr noundef nonnull %23, ptr noundef nonnull %16) #9, !dbg !1528
  %27 = tail call ptr @memset(ptr noundef nonnull %22, i32 noundef 0, i32 noundef 128) #9, !dbg !1530
  %28 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %22, ptr noundef nonnull %23, ptr noundef nonnull %16) #9, !dbg !1531
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 664, !dbg !1533
  %30 = tail call ptr @memset(ptr noundef nonnull %29, i32 noundef 0, i32 noundef 128) #9, !dbg !1534
  %31 = tail call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %29, ptr noundef nonnull @.str.7, ptr noundef nonnull %16, ptr noundef nonnull %16) #9, !dbg !1535
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 860, !dbg !1536
  %33 = tail call ptr @memset(ptr noundef nonnull %32, i32 noundef 0, i32 noundef 64) #9, !dbg !1537
  %34 = select i1 %20, ptr @.str.8, ptr @.str.9, !dbg !1538
  %35 = tail call ptr @strcpy(ptr noundef nonnull %32, ptr noundef nonnull %34) #9, !dbg !1540
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 924, !dbg !1541
  %37 = tail call ptr @memset(ptr noundef nonnull %36, i32 noundef 0, i32 noundef 64) #9, !dbg !1542
  %38 = tail call ptr @strcpy(ptr noundef nonnull %36, ptr noundef nonnull %34) #9, !dbg !1543
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 988, !dbg !1545
  %40 = tail call ptr @memset(ptr noundef nonnull %39, i32 noundef 0, i32 noundef 64) #9, !dbg !1546
  %41 = tail call ptr @strcpy(ptr noundef nonnull %39, ptr noundef nonnull %34) #9, !dbg !1547
  ret void, !dbg !1549
}

; Function Attrs: noimplicitfloat
declare !dbg !1550 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @McCard_IsFatalError(i32 noundef %0) local_unnamed_addr #6 !dbg !1553 {
    #dbg_value(i32 %0, !1555, !DIExpression(), !1556)
  %2 = add i32 %0, 19, !dbg !1557
  %3 = icmp ult i32 %2, 9, !dbg !1557
  %4 = add i32 %0, 59, !dbg !1557
  %5 = icmp ult i32 %4, 20, !dbg !1557
  %6 = or i1 %3, %5, !dbg !1557
  %7 = add i32 %0, 79, !dbg !1557
  %8 = icmp ult i32 %7, 10, !dbg !1557
  %9 = or i1 %8, %6, !dbg !1557
  %10 = zext i1 %9 to i32, !dbg !1557
  ret i32 %10, !dbg !1559
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_ReadDir(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !1560 {
    #dbg_value(i32 %0, !1564, !DIExpression(), !1568)
    #dbg_value(i32 %1, !1565, !DIExpression(), !1568)
    #dbg_value(ptr %2, !1566, !DIExpression(), !1568)
  %4 = load i32, ptr @gMcCardCmd, align 4, !dbg !1569
  %5 = icmp eq i32 %4, 0, !dbg !1571
  br i1 %5, label %10, label %6, !dbg !1572

6:                                                ; preds = %3
  %7 = icmp eq i32 %4, 22, !dbg !1573
  %8 = load i32, ptr @gMcCardStep, align 4, !dbg !1575
  %9 = select i1 %7, i32 %8, i32 0, !dbg !1575
  store i32 %9, ptr @gMcCardStep, align 4, !dbg !1576
  br label %12, !dbg !1577

10:                                               ; preds = %3
  %11 = load i32, ptr @gMcCardStep, align 4, !dbg !1578
  br label %12, !dbg !1578

12:                                               ; preds = %10, %6
  %13 = phi i32 [ %11, %10 ], [ %9, %6 ], !dbg !1578
  switch i32 %13, label %35 [
    i32 0, label %14
    i32 1, label %28
  ], !dbg !1579

14:                                               ; preds = %12
  %15 = sext i32 %0 to i64, !dbg !1580
  %16 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %15, !dbg !1580
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !1582
  store i32 0, ptr %17, align 4, !dbg !1583
  store i32 22, ptr @gMcCardCmd, align 4, !dbg !1584
  %18 = tail call i32 @func_002A27A8(i32 noundef %0, i32 noundef 0, ptr noundef nonnull @.str.10, i32 noundef 0, i32 noundef %1, ptr noundef %2) #9, !dbg !1585
    #dbg_value(i32 %18, !1567, !DIExpression(), !1568)
  %19 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !1586
  store i32 %18, ptr %19, align 4, !dbg !1587
  %20 = icmp slt i32 %18, 0, !dbg !1588
  br i1 %20, label %21, label %25, !dbg !1590

21:                                               ; preds = %14
  %22 = icmp eq i32 %18, -200, !dbg !1591
  br i1 %22, label %23, label %36, !dbg !1594

23:                                               ; preds = %21
  %24 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1595
  br label %36, !dbg !1597

25:                                               ; preds = %14
  %26 = load i32, ptr @gMcCardStep, align 4, !dbg !1598
  %27 = add nsw i32 %26, 1, !dbg !1599
  store i32 %27, ptr @gMcCardStep, align 4, !dbg !1600
  br label %36, !dbg !1601

28:                                               ; preds = %12
  %29 = sext i32 %0 to i64, !dbg !1602
  %30 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %29, !dbg !1602
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8, !dbg !1604
  %32 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %31) #9, !dbg !1605
  %33 = icmp eq i32 %32, 0, !dbg !1606
  br i1 %33, label %36, label %34, !dbg !1607

34:                                               ; preds = %28
  store i32 0, ptr @gMcCardStep, align 4, !dbg !1608
  store i32 0, ptr @gMcCardCmd, align 4, !dbg !1609
  br label %36, !dbg !1610

35:                                               ; preds = %12
  store i32 0, ptr @gMcCardStep, align 4, !dbg !1611
  store i32 0, ptr @gMcCardCmd, align 4, !dbg !1612
  br label %36, !dbg !1613

36:                                               ; preds = %28, %21, %35, %34, %25, %23
  %37 = phi i32 [ 1, %35 ], [ 0, %23 ], [ 1, %34 ], [ 0, %25 ], [ 0, %21 ], [ 0, %28 ], !dbg !1614
  ret i32 %37, !dbg !1615
}

; Function Attrs: noimplicitfloat
declare !dbg !1616 dso_local i32 @func_002A27A8(i32 noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @McCard_FindSystemSave(i32 noundef %0) local_unnamed_addr #2 !dbg !1619 {
    #dbg_value(i32 %0, !1621, !DIExpression(), !1623)
  %2 = load i32, ptr @gMcCardCmd, align 4, !dbg !1624
  %3 = icmp eq i32 %2, 0, !dbg !1626
  br i1 %3, label %8, label %4, !dbg !1627

4:                                                ; preds = %1
  %5 = icmp eq i32 %2, 23, !dbg !1628
  %6 = load i32, ptr @gMcCardStep, align 4, !dbg !1630
  %7 = select i1 %5, i32 %6, i32 0, !dbg !1630
  store i32 %7, ptr @gMcCardStep, align 4, !dbg !1631
  br label %10, !dbg !1632

8:                                                ; preds = %1
  %9 = load i32, ptr @gMcCardStep, align 4, !dbg !1633
  br label %10, !dbg !1633

10:                                               ; preds = %8, %4
  %11 = phi i32 [ %9, %8 ], [ %7, %4 ], !dbg !1633
  switch i32 %11, label %35 [
    i32 0, label %12
    i32 1, label %26
  ], !dbg !1634

12:                                               ; preds = %10
  %13 = sext i32 %0 to i64, !dbg !1635
  %14 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %13, !dbg !1635
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !1637
  store i32 0, ptr %15, align 4, !dbg !1638
  store i32 23, ptr @gMcCardCmd, align 4, !dbg !1639
  %16 = tail call i32 @func_002A27A8(i32 noundef %0, i32 noundef 0, ptr noundef nonnull @.str.11, i32 noundef 0, i32 noundef -1, ptr noundef null) #9, !dbg !1640
    #dbg_value(i32 %16, !1622, !DIExpression(), !1623)
  %17 = getelementptr inbounds nuw i8, ptr %14, i64 4, !dbg !1641
  store i32 %16, ptr %17, align 4, !dbg !1642
  %18 = icmp slt i32 %16, 0, !dbg !1643
  br i1 %18, label %19, label %23, !dbg !1645

19:                                               ; preds = %12
  %20 = icmp eq i32 %16, -200, !dbg !1646
  br i1 %20, label %21, label %35, !dbg !1649

21:                                               ; preds = %19
  %22 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1650
  br label %35, !dbg !1652

23:                                               ; preds = %12
  %24 = load i32, ptr @gMcCardStep, align 4, !dbg !1653
  %25 = add nsw i32 %24, 1, !dbg !1654
  store i32 %25, ptr @gMcCardStep, align 4, !dbg !1655
  br label %35, !dbg !1656

26:                                               ; preds = %10
  %27 = sext i32 %0 to i64, !dbg !1657
  %28 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %27, !dbg !1657
  %29 = getelementptr inbounds nuw i8, ptr %28, i64 8, !dbg !1659
  %30 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %29) #9, !dbg !1660
  %31 = icmp eq i32 %30, 1, !dbg !1661
  br i1 %31, label %32, label %35, !dbg !1662

32:                                               ; preds = %26
  %33 = load i32, ptr @gMcCardStep, align 4, !dbg !1663
  %34 = add nsw i32 %33, 1, !dbg !1665
  store i32 %34, ptr @gMcCardStep, align 4, !dbg !1666
  br label %35, !dbg !1667

35:                                               ; preds = %10, %26, %19, %32, %23, %21
  %36 = phi i32 [ 0, %26 ], [ 0, %21 ], [ 0, %19 ], [ 0, %23 ], [ 1, %32 ], [ undef, %10 ]
  ret i32 %36, !dbg !1668
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @McCard_FindSave(i32 noundef %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1669 {
    #dbg_value(i32 %0, !1671, !DIExpression(), !1674)
    #dbg_value(ptr %1, !1672, !DIExpression(), !1674)
  %3 = load i32, ptr @gMcCardCmd, align 4, !dbg !1675
  %4 = icmp eq i32 %3, 0, !dbg !1677
  br i1 %4, label %9, label %5, !dbg !1678

5:                                                ; preds = %2
  %6 = icmp eq i32 %3, 23, !dbg !1679
  %7 = load i32, ptr @gMcCardStep, align 4, !dbg !1681
  %8 = select i1 %6, i32 %7, i32 0, !dbg !1681
  store i32 %8, ptr @gMcCardStep, align 4, !dbg !1682
  br label %11, !dbg !1683

9:                                                ; preds = %2
  %10 = load i32, ptr @gMcCardStep, align 4, !dbg !1684
  br label %11, !dbg !1684

11:                                               ; preds = %9, %5
  %12 = phi i32 [ %10, %9 ], [ %8, %5 ], !dbg !1684
  switch i32 %12, label %37 [
    i32 0, label %13
    i32 1, label %28
  ], !dbg !1685

13:                                               ; preds = %11
  %14 = sext i32 %0 to i64, !dbg !1686
  %15 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %14, !dbg !1686
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 8, !dbg !1688
  store i32 0, ptr %16, align 4, !dbg !1689
  store i32 23, ptr @gMcCardCmd, align 4, !dbg !1690
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !1691
  %18 = tail call i32 @func_002A27A8(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %17, i32 noundef 0, i32 noundef -1, ptr noundef null) #9, !dbg !1692
    #dbg_value(i32 %18, !1673, !DIExpression(), !1674)
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1693
  store i32 %18, ptr %19, align 4, !dbg !1694
  %20 = icmp slt i32 %18, 0, !dbg !1695
  br i1 %20, label %21, label %25, !dbg !1697

21:                                               ; preds = %13
  %22 = icmp eq i32 %18, -200, !dbg !1698
  br i1 %22, label %23, label %37, !dbg !1701

23:                                               ; preds = %21
  %24 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1702
  br label %37, !dbg !1704

25:                                               ; preds = %13
  %26 = load i32, ptr @gMcCardStep, align 4, !dbg !1705
  %27 = add nsw i32 %26, 1, !dbg !1706
  store i32 %27, ptr @gMcCardStep, align 4, !dbg !1707
  br label %37, !dbg !1708

28:                                               ; preds = %11
  %29 = sext i32 %0 to i64, !dbg !1709
  %30 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %29, !dbg !1709
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8, !dbg !1711
  %32 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %31) #9, !dbg !1712
  %33 = icmp eq i32 %32, 1, !dbg !1713
  br i1 %33, label %34, label %37, !dbg !1714

34:                                               ; preds = %28
  %35 = load i32, ptr @gMcCardStep, align 4, !dbg !1715
  %36 = add nsw i32 %35, 1, !dbg !1717
  store i32 %36, ptr @gMcCardStep, align 4, !dbg !1718
  br label %37, !dbg !1719

37:                                               ; preds = %11, %28, %21, %34, %25, %23
  %38 = phi i32 [ 0, %28 ], [ 0, %23 ], [ 0, %21 ], [ 0, %25 ], [ 1, %34 ], [ undef, %11 ]
  ret i32 %38, !dbg !1720
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @McCard_Checksum(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !1721 {
    #dbg_value(ptr %0, !1726, !DIExpression(), !1732)
    #dbg_value(i32 %1, !1727, !DIExpression(), !1732)
    #dbg_value(i32 %2, !1728, !DIExpression(), !1732)
    #dbg_value(i32 0, !1729, !DIExpression(), !1732)
  %4 = icmp slt i32 %1, 1, !dbg !1733
  br i1 %4, label %74, label %5, !dbg !1735

5:                                                ; preds = %3
  %6 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1736
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1737
    #dbg_value(ptr addrspace(271) %7, !1730, !DIExpression(), !1732)
    #dbg_value(i32 %1, !1727, !DIExpression(DW_OP_constu, 8, DW_OP_minus, DW_OP_stack_value), !1732)
  %8 = icmp eq i32 %2, 1, !dbg !1738
  br i1 %8, label %9, label %11, !dbg !1740

9:                                                ; preds = %5
  store i32 0, ptr %0, align 4, !dbg !1741
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1743
  store i32 0, ptr %10, align 4, !dbg !1744
  br label %11, !dbg !1745

11:                                               ; preds = %9, %5
    #dbg_value(i32 0, !1731, !DIExpression(), !1732)
    #dbg_value(ptr addrspace(271) %7, !1730, !DIExpression(), !1732)
    #dbg_value(i32 0, !1729, !DIExpression(), !1732)
  %12 = icmp samesign ugt i32 %1, 8, !dbg !1746
  br i1 %12, label %13, label %58, !dbg !1748

13:                                               ; preds = %11
  %14 = and i32 %1, 1, !dbg !1749
  %15 = icmp eq i32 %1, 9, !dbg !1749
  br i1 %15, label %44, label %16, !dbg !1749

16:                                               ; preds = %13
  %17 = and i32 %1, 2147483646, !dbg !1749
  %18 = add nsw i32 %17, -10
  br label %19, !dbg !1749

19:                                               ; preds = %19, %16
  %20 = phi i32 [ 0, %16 ], [ %39, %19 ]
  %21 = phi ptr addrspace(271) [ %7, %16 ], [ %35, %19 ]
  %22 = phi i32 [ 0, %16 ], [ %38, %19 ]
  %23 = phi i32 [ 0, %16 ], [ %40, %19 ]
    #dbg_value(i32 poison, !1731, !DIExpression(), !1732)
    #dbg_value(ptr addrspace(271) %21, !1730, !DIExpression(), !1732)
    #dbg_value(i32 %22, !1729, !DIExpression(), !1732)
  %24 = load i8, ptr addrspace(271) %21, align 1, !dbg !1750
  %25 = zext i8 %24 to i32, !dbg !1750
  %26 = add i32 %22, %25, !dbg !1750
    #dbg_value(i32 %26, !1729, !DIExpression(), !1732)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 1, !dbg !1753
    #dbg_value(ptr addrspace(271) %27, !1730, !DIExpression(), !1732)
  %28 = icmp ult i32 %26, 65536, !dbg !1754
  %29 = select i1 %28, i32 0, i32 -65536, !dbg !1754
  %30 = add i32 %29, %26, !dbg !1755
    #dbg_value(i32 %30, !1729, !DIExpression(), !1732)
    #dbg_value(i32 %20, !1731, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1732)
  %31 = load i8, ptr addrspace(271) %27, align 1, !dbg !1750
  %32 = zext i8 %31 to i32, !dbg !1750
  %33 = shl nuw nsw i32 %32, 8, !dbg !1756
  %34 = add i32 %33, %30, !dbg !1750
    #dbg_value(i32 %34, !1729, !DIExpression(), !1732)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 2, !dbg !1757
    #dbg_value(ptr addrspace(271) %35, !1730, !DIExpression(), !1732)
  %36 = icmp ult i32 %34, 65536, !dbg !1754
  %37 = select i1 %36, i32 0, i32 -65536, !dbg !1754
  %38 = add i32 %37, %34, !dbg !1758
    #dbg_value(i32 %38, !1729, !DIExpression(), !1732)
  %39 = add nuw nsw i32 %20, 2, !dbg !1759
    #dbg_value(i32 %39, !1731, !DIExpression(), !1732)
  %40 = add i32 %23, 2, !dbg !1760
  %41 = icmp eq i32 %23, %18, !dbg !1760
  br i1 %41, label %42, label %19, !dbg !1760, !llvm.loop !1761

42:                                               ; preds = %19
  %43 = icmp eq i32 %14, 0, !dbg !1749
  br i1 %43, label %58, label %44, !dbg !1749

44:                                               ; preds = %42, %13
  %45 = phi i32 [ 0, %13 ], [ %39, %42 ]
  %46 = phi ptr addrspace(271) [ %7, %13 ], [ %35, %42 ]
  %47 = phi i32 [ 0, %13 ], [ %38, %42 ]
  %48 = icmp ne i32 %14, 0, !dbg !1763
  tail call void @llvm.assume(i1 %48), !dbg !1763
    #dbg_value(i32 %45, !1731, !DIExpression(), !1732)
    #dbg_value(ptr addrspace(271) %46, !1730, !DIExpression(), !1732)
    #dbg_value(i32 %47, !1729, !DIExpression(), !1732)
  %49 = load i8, ptr addrspace(271) %46, align 1, !dbg !1750
  %50 = zext i8 %49 to i32, !dbg !1750
  %51 = shl i32 %45, 3, !dbg !1764
  %52 = and i32 %51, 8, !dbg !1764
  %53 = shl nuw nsw i32 %50, %52, !dbg !1764
  %54 = add i32 %53, %47, !dbg !1750
    #dbg_value(i32 %54, !1729, !DIExpression(), !1732)
    #dbg_value(ptr addrspace(271) %46, !1730, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1732)
  %55 = icmp ult i32 %54, 65536, !dbg !1754
  %56 = select i1 %55, i32 0, i32 -65536, !dbg !1754
  %57 = add i32 %56, %54, !dbg !1765
    #dbg_value(i32 %57, !1729, !DIExpression(), !1732)
    #dbg_value(i32 %45, !1731, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1732)
  br label %58, !dbg !1766

58:                                               ; preds = %44, %42, %11
  %59 = phi i32 [ 0, %11 ], [ %38, %42 ], [ %57, %44 ], !dbg !1732
  br i1 %8, label %60, label %64, !dbg !1766

60:                                               ; preds = %58
  %61 = lshr i32 %59, 8, !dbg !1768
  store i32 %61, ptr %0, align 4, !dbg !1770
  %62 = and i32 %59, 255, !dbg !1771
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1772
  store i32 %62, ptr %63, align 4, !dbg !1773
  br label %73, !dbg !1774

64:                                               ; preds = %58
  %65 = load i32, ptr %0, align 4, !dbg !1775
  %66 = lshr i32 %59, 8, !dbg !1778
  %67 = icmp eq i32 %65, %66, !dbg !1779
  br i1 %67, label %73, label %68, !dbg !1780

68:                                               ; preds = %64
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1781
  %70 = load i32, ptr %69, align 4, !dbg !1781
  %71 = and i32 %59, 255, !dbg !1782
  %72 = icmp eq i32 %70, %71, !dbg !1783
  br i1 %72, label %73, label %74, !dbg !1784

73:                                               ; preds = %64, %68, %60
  br label %74, !dbg !1785

74:                                               ; preds = %68, %3, %73
  %75 = phi i32 [ 1, %3 ], [ 0, %73 ], [ 1, %68 ], !dbg !1732
  ret i32 %75, !dbg !1786
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @McCard_CalcNeed(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !1787 {
    #dbg_value(i32 %0, !1791, !DIExpression(), !1798)
    #dbg_value(ptr %1, !1792, !DIExpression(), !1798)
    #dbg_value(i32 %2, !1793, !DIExpression(), !1798)
  %4 = icmp eq i32 %2, 0, !dbg !1799
    #dbg_value(i32 1, !1796, !DIExpression(), !1798)
  %5 = select i1 %4, i32 16, i32 107
  %6 = select i1 %4, i32 40, i32 48
    #dbg_value(i32 %6, !1797, !DIExpression(), !1798)
    #dbg_value(i32 %5, !1795, !DIExpression(), !1798)
  %7 = load i32, ptr @gMcCardCmd, align 4, !dbg !1801
  %8 = icmp eq i32 %7, 0, !dbg !1803
  br i1 %8, label %13, label %9, !dbg !1804

9:                                                ; preds = %3
  %10 = icmp eq i32 %7, 26, !dbg !1805
  %11 = load i32, ptr @gMcCardStep, align 4, !dbg !1807
  %12 = select i1 %10, i32 %11, i32 0, !dbg !1807
  store i32 %12, ptr @gMcCardStep, align 4, !dbg !1808
  br label %15, !dbg !1809

13:                                               ; preds = %3
  %14 = load i32, ptr @gMcCardStep, align 4, !dbg !1810
  br label %15, !dbg !1810

15:                                               ; preds = %13, %9
  %16 = phi i32 [ %14, %13 ], [ %12, %9 ], !dbg !1810
  switch i32 %16, label %325 [
    i32 0, label %17
    i32 1, label %33
    i32 2, label %46
    i32 3, label %57
    i32 4, label %75
    i32 5, label %86
    i32 6, label %98
    i32 7, label %109
    i32 8, label %121
    i32 9, label %135
    i32 10, label %148
    i32 11, label %159
    i32 12, label %177
    i32 13, label %188
    i32 14, label %200
    i32 15, label %211
    i32 16, label %223
    i32 17, label %237
    i32 18, label %250
    i32 19, label %261
    i32 20, label %279
    i32 21, label %290
    i32 22, label %302
    i32 23, label %313
  ], !dbg !1811

17:                                               ; preds = %15
  %18 = sext i32 %0 to i64, !dbg !1812
  %19 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %18, !dbg !1812
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 28, !dbg !1814
  store i32 0, ptr %20, align 4, !dbg !1815
  %21 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !1816
  store i32 0, ptr %21, align 4, !dbg !1817
  store i32 26, ptr @gMcCardCmd, align 4, !dbg !1818
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 664, !dbg !1819
  %23 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %22, i32 noundef 1) #9, !dbg !1820
    #dbg_value(i32 %23, !1794, !DIExpression(), !1798)
  %24 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !1821
  store i32 %23, ptr %24, align 4, !dbg !1822
  %25 = icmp slt i32 %23, 0, !dbg !1823
  br i1 %25, label %26, label %30, !dbg !1825

26:                                               ; preds = %17
  %27 = icmp eq i32 %23, -200, !dbg !1826
  br i1 %27, label %28, label %325, !dbg !1829

28:                                               ; preds = %26
  %29 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1830
  br label %325, !dbg !1832

30:                                               ; preds = %17
  %31 = load i32, ptr @gMcCardStep, align 4, !dbg !1833
  %32 = add nsw i32 %31, 1, !dbg !1834
  store i32 %32, ptr @gMcCardStep, align 4, !dbg !1835
  br label %325, !dbg !1836

33:                                               ; preds = %15
  %34 = sext i32 %0 to i64, !dbg !1837
  %35 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %34, !dbg !1837
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 8, !dbg !1839
  %37 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %36) #9, !dbg !1840
  %38 = icmp eq i32 %37, 1, !dbg !1841
  br i1 %38, label %39, label %325, !dbg !1842

39:                                               ; preds = %33
  %40 = load i32, ptr %36, align 4, !dbg !1843
  %41 = icmp slt i32 %40, 0, !dbg !1845
  br i1 %41, label %325, label %42, !dbg !1846

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr %35, i64 24, !dbg !1847
  store i32 %40, ptr %43, align 4, !dbg !1848
  %44 = load i32, ptr @gMcCardStep, align 4, !dbg !1849
  %45 = add nsw i32 %44, 1, !dbg !1850
  store i32 %45, ptr @gMcCardStep, align 4, !dbg !1851
  br label %325, !dbg !1852

46:                                               ; preds = %15
  %47 = sext i32 %0 to i64, !dbg !1853
  %48 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %47, !dbg !1853
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 24, !dbg !1854
  %50 = load i32, ptr %49, align 4, !dbg !1854
  %51 = tail call i32 @func_002A2078(i32 noundef %50, i32 noundef 0, i32 noundef 2) #9, !dbg !1855
  %52 = getelementptr inbounds nuw i8, ptr %48, i64 4, !dbg !1856
  store i32 %51, ptr %52, align 4, !dbg !1857
  %53 = icmp slt i32 %51, 0, !dbg !1858
  br i1 %53, label %325, label %54, !dbg !1860

54:                                               ; preds = %46
  %55 = load i32, ptr @gMcCardStep, align 4, !dbg !1861
  %56 = add nsw i32 %55, 1, !dbg !1862
  store i32 %56, ptr @gMcCardStep, align 4, !dbg !1863
  br label %325, !dbg !1864

57:                                               ; preds = %15
  %58 = sext i32 %0 to i64, !dbg !1865
  %59 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %58, !dbg !1865
  %60 = getelementptr inbounds nuw i8, ptr %59, i64 8, !dbg !1867
  %61 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %60) #9, !dbg !1868
  %62 = icmp eq i32 %61, 0, !dbg !1869
  br i1 %62, label %325, label %63, !dbg !1870

63:                                               ; preds = %57
  %64 = load i32, ptr %60, align 4, !dbg !1871
  %65 = icmp slt i32 %64, 0, !dbg !1873
  br i1 %65, label %325, label %66, !dbg !1874

66:                                               ; preds = %63
  %67 = add nuw nsw i32 %64, 1023, !dbg !1875
  %68 = lshr i32 %67, 10, !dbg !1876
  %69 = sub nsw i32 %5, %68, !dbg !1877
  %70 = getelementptr inbounds nuw i8, ptr %59, i64 28, !dbg !1878
  %71 = load i32, ptr %70, align 4, !dbg !1879
  %72 = add nsw i32 %69, %71, !dbg !1880
  store i32 %72, ptr %70, align 4, !dbg !1881
  %73 = load i32, ptr @gMcCardStep, align 4, !dbg !1882
  %74 = add nsw i32 %73, 1, !dbg !1883
  store i32 %74, ptr @gMcCardStep, align 4, !dbg !1884
  br label %325, !dbg !1885

75:                                               ; preds = %15
  %76 = sext i32 %0 to i64, !dbg !1886
  %77 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %76, !dbg !1886
  %78 = getelementptr inbounds nuw i8, ptr %77, i64 24, !dbg !1887
  %79 = load i32, ptr %78, align 4, !dbg !1887
  %80 = tail call i32 @func_002A2078(i32 noundef %79, i32 noundef 0, i32 noundef 0) #9, !dbg !1888
  %81 = getelementptr inbounds nuw i8, ptr %77, i64 4, !dbg !1889
  store i32 %80, ptr %81, align 4, !dbg !1890
  %82 = icmp slt i32 %80, 0, !dbg !1891
  br i1 %82, label %325, label %83, !dbg !1893

83:                                               ; preds = %75
  %84 = load i32, ptr @gMcCardStep, align 4, !dbg !1894
  %85 = add nsw i32 %84, 1, !dbg !1895
  store i32 %85, ptr @gMcCardStep, align 4, !dbg !1896
  br label %325, !dbg !1897

86:                                               ; preds = %15
  %87 = sext i32 %0 to i64, !dbg !1898
  %88 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %87, !dbg !1898
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 8, !dbg !1900
  %90 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %89) #9, !dbg !1901
  %91 = icmp eq i32 %90, 0, !dbg !1902
  br i1 %91, label %325, label %92, !dbg !1903

92:                                               ; preds = %86
  %93 = load i32, ptr %89, align 4, !dbg !1904
  %94 = icmp slt i32 %93, 0, !dbg !1906
  br i1 %94, label %325, label %95, !dbg !1907

95:                                               ; preds = %92
  %96 = load i32, ptr @gMcCardStep, align 4, !dbg !1908
  %97 = add nsw i32 %96, 1, !dbg !1909
  store i32 %97, ptr @gMcCardStep, align 4, !dbg !1910
  br label %325, !dbg !1911

98:                                               ; preds = %15
  %99 = sext i32 %0 to i64, !dbg !1912
  %100 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %99, !dbg !1912
  %101 = getelementptr inbounds nuw i8, ptr %100, i64 24, !dbg !1913
  %102 = load i32, ptr %101, align 4, !dbg !1913
  %103 = tail call i32 @func_002A1FB8(i32 noundef %102) #9, !dbg !1914
  %104 = getelementptr inbounds nuw i8, ptr %100, i64 4, !dbg !1915
  store i32 %103, ptr %104, align 4, !dbg !1916
  %105 = icmp slt i32 %103, 0, !dbg !1917
  br i1 %105, label %325, label %106, !dbg !1919

106:                                              ; preds = %98
  %107 = load i32, ptr @gMcCardStep, align 4, !dbg !1920
  %108 = add nsw i32 %107, 1, !dbg !1921
  store i32 %108, ptr @gMcCardStep, align 4, !dbg !1922
  br label %325, !dbg !1923

109:                                              ; preds = %15
  %110 = sext i32 %0 to i64, !dbg !1924
  %111 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %110, !dbg !1924
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 8, !dbg !1926
  %113 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %112) #9, !dbg !1927
  %114 = icmp eq i32 %113, 0, !dbg !1928
  br i1 %114, label %325, label %115, !dbg !1929

115:                                              ; preds = %109
  %116 = load i32, ptr %112, align 4, !dbg !1930
  %117 = icmp slt i32 %116, 0, !dbg !1932
  br i1 %117, label %325, label %118, !dbg !1933

118:                                              ; preds = %115
  %119 = load i32, ptr @gMcCardStep, align 4, !dbg !1934
  %120 = add nsw i32 %119, 1, !dbg !1935
  store i32 %120, ptr @gMcCardStep, align 4, !dbg !1936
  br label %325, !dbg !1937

121:                                              ; preds = %15
  %122 = getelementptr inbounds nuw i8, ptr %1, i64 152, !dbg !1938
  %123 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %122, i32 noundef 1) #9, !dbg !1939
    #dbg_value(i32 %123, !1794, !DIExpression(), !1798)
  %124 = sext i32 %0 to i64, !dbg !1940
  %125 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %124, !dbg !1940
  %126 = getelementptr inbounds nuw i8, ptr %125, i64 4, !dbg !1941
  store i32 %123, ptr %126, align 4, !dbg !1942
  %127 = icmp slt i32 %123, 0, !dbg !1943
  br i1 %127, label %128, label %132, !dbg !1945

128:                                              ; preds = %121
  %129 = icmp eq i32 %123, -200, !dbg !1946
  br i1 %129, label %130, label %325, !dbg !1949

130:                                              ; preds = %128
  %131 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !1950
  br label %325, !dbg !1952

132:                                              ; preds = %121
  %133 = load i32, ptr @gMcCardStep, align 4, !dbg !1953
  %134 = add nsw i32 %133, 1, !dbg !1954
  store i32 %134, ptr @gMcCardStep, align 4, !dbg !1955
  br label %325, !dbg !1956

135:                                              ; preds = %15
  %136 = sext i32 %0 to i64, !dbg !1957
  %137 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %136, !dbg !1957
  %138 = getelementptr inbounds nuw i8, ptr %137, i64 8, !dbg !1959
  %139 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %138) #9, !dbg !1960
  %140 = icmp eq i32 %139, 1, !dbg !1961
  br i1 %140, label %141, label %325, !dbg !1962

141:                                              ; preds = %135
  %142 = load i32, ptr %138, align 4, !dbg !1963
  %143 = icmp slt i32 %142, 0, !dbg !1965
  br i1 %143, label %325, label %144, !dbg !1966

144:                                              ; preds = %141
  %145 = getelementptr inbounds nuw i8, ptr %137, i64 24, !dbg !1967
  store i32 %142, ptr %145, align 4, !dbg !1968
  %146 = load i32, ptr @gMcCardStep, align 4, !dbg !1969
  %147 = add nsw i32 %146, 1, !dbg !1970
  store i32 %147, ptr @gMcCardStep, align 4, !dbg !1971
  br label %325, !dbg !1972

148:                                              ; preds = %15
  %149 = sext i32 %0 to i64, !dbg !1973
  %150 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %149, !dbg !1973
  %151 = getelementptr inbounds nuw i8, ptr %150, i64 24, !dbg !1974
  %152 = load i32, ptr %151, align 4, !dbg !1974
  %153 = tail call i32 @func_002A2078(i32 noundef %152, i32 noundef 0, i32 noundef 2) #9, !dbg !1975
  %154 = getelementptr inbounds nuw i8, ptr %150, i64 4, !dbg !1976
  store i32 %153, ptr %154, align 4, !dbg !1977
  %155 = icmp slt i32 %153, 0, !dbg !1978
  br i1 %155, label %325, label %156, !dbg !1980

156:                                              ; preds = %148
  %157 = load i32, ptr @gMcCardStep, align 4, !dbg !1981
  %158 = add nsw i32 %157, 1, !dbg !1982
  store i32 %158, ptr @gMcCardStep, align 4, !dbg !1983
  br label %325, !dbg !1984

159:                                              ; preds = %15
  %160 = sext i32 %0 to i64, !dbg !1985
  %161 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %160, !dbg !1985
  %162 = getelementptr inbounds nuw i8, ptr %161, i64 8, !dbg !1987
  %163 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %162) #9, !dbg !1988
  %164 = icmp eq i32 %163, 0, !dbg !1989
  br i1 %164, label %325, label %165, !dbg !1990

165:                                              ; preds = %159
  %166 = load i32, ptr %162, align 4, !dbg !1991
  %167 = icmp slt i32 %166, 0, !dbg !1993
  br i1 %167, label %325, label %168, !dbg !1994

168:                                              ; preds = %165
  %169 = add nuw nsw i32 %166, 1023, !dbg !1995
  %170 = lshr i32 %169, 10, !dbg !1996
  %171 = getelementptr inbounds nuw i8, ptr %161, i64 28, !dbg !1997
  %172 = load i32, ptr %171, align 4, !dbg !1998
  %173 = sub i32 %172, %170, !dbg !1999
  %174 = add i32 %173, 1, !dbg !1999
  store i32 %174, ptr %171, align 4, !dbg !2000
  %175 = load i32, ptr @gMcCardStep, align 4, !dbg !2001
  %176 = add nsw i32 %175, 1, !dbg !2002
  store i32 %176, ptr @gMcCardStep, align 4, !dbg !2003
  br label %325, !dbg !2004

177:                                              ; preds = %15
  %178 = sext i32 %0 to i64, !dbg !2005
  %179 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %178, !dbg !2005
  %180 = getelementptr inbounds nuw i8, ptr %179, i64 24, !dbg !2006
  %181 = load i32, ptr %180, align 4, !dbg !2006
  %182 = tail call i32 @func_002A2078(i32 noundef %181, i32 noundef 0, i32 noundef 0) #9, !dbg !2007
  %183 = getelementptr inbounds nuw i8, ptr %179, i64 4, !dbg !2008
  store i32 %182, ptr %183, align 4, !dbg !2009
  %184 = icmp slt i32 %182, 0, !dbg !2010
  br i1 %184, label %325, label %185, !dbg !2012

185:                                              ; preds = %177
  %186 = load i32, ptr @gMcCardStep, align 4, !dbg !2013
  %187 = add nsw i32 %186, 1, !dbg !2014
  store i32 %187, ptr @gMcCardStep, align 4, !dbg !2015
  br label %325, !dbg !2016

188:                                              ; preds = %15
  %189 = sext i32 %0 to i64, !dbg !2017
  %190 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %189, !dbg !2017
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 8, !dbg !2019
  %192 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %191) #9, !dbg !2020
  %193 = icmp eq i32 %192, 0, !dbg !2021
  br i1 %193, label %325, label %194, !dbg !2022

194:                                              ; preds = %188
  %195 = load i32, ptr %191, align 4, !dbg !2023
  %196 = icmp slt i32 %195, 0, !dbg !2025
  br i1 %196, label %325, label %197, !dbg !2026

197:                                              ; preds = %194
  %198 = load i32, ptr @gMcCardStep, align 4, !dbg !2027
  %199 = add nsw i32 %198, 1, !dbg !2028
  store i32 %199, ptr @gMcCardStep, align 4, !dbg !2029
  br label %325, !dbg !2030

200:                                              ; preds = %15
  %201 = sext i32 %0 to i64, !dbg !2031
  %202 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %201, !dbg !2031
  %203 = getelementptr inbounds nuw i8, ptr %202, i64 24, !dbg !2032
  %204 = load i32, ptr %203, align 4, !dbg !2032
  %205 = tail call i32 @func_002A1FB8(i32 noundef %204) #9, !dbg !2033
  %206 = getelementptr inbounds nuw i8, ptr %202, i64 4, !dbg !2034
  store i32 %205, ptr %206, align 4, !dbg !2035
  %207 = icmp slt i32 %205, 0, !dbg !2036
  br i1 %207, label %325, label %208, !dbg !2038

208:                                              ; preds = %200
  %209 = load i32, ptr @gMcCardStep, align 4, !dbg !2039
  %210 = add nsw i32 %209, 1, !dbg !2040
  store i32 %210, ptr @gMcCardStep, align 4, !dbg !2041
  br label %325, !dbg !2042

211:                                              ; preds = %15
  %212 = sext i32 %0 to i64, !dbg !2043
  %213 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %212, !dbg !2043
  %214 = getelementptr inbounds nuw i8, ptr %213, i64 8, !dbg !2045
  %215 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %214) #9, !dbg !2046
  %216 = icmp eq i32 %215, 0, !dbg !2047
  br i1 %216, label %325, label %217, !dbg !2048

217:                                              ; preds = %211
  %218 = load i32, ptr %214, align 4, !dbg !2049
  %219 = icmp slt i32 %218, 0, !dbg !2051
  br i1 %219, label %325, label %220, !dbg !2052

220:                                              ; preds = %217
  %221 = load i32, ptr @gMcCardStep, align 4, !dbg !2053
  %222 = add nsw i32 %221, 1, !dbg !2054
  store i32 %222, ptr @gMcCardStep, align 4, !dbg !2055
  br label %325, !dbg !2056

223:                                              ; preds = %15
  %224 = getelementptr inbounds nuw i8, ptr %1, i64 280, !dbg !2057
  %225 = tail call i32 @func_002A1E58(i32 noundef %0, i32 noundef 0, ptr noundef nonnull %224, i32 noundef 1) #9, !dbg !2058
    #dbg_value(i32 %225, !1794, !DIExpression(), !1798)
  %226 = sext i32 %0 to i64, !dbg !2059
  %227 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %226, !dbg !2059
  %228 = getelementptr inbounds nuw i8, ptr %227, i64 4, !dbg !2060
  store i32 %225, ptr %228, align 4, !dbg !2061
  %229 = icmp slt i32 %225, 0, !dbg !2062
  br i1 %229, label %230, label %234, !dbg !2064

230:                                              ; preds = %223
  %231 = icmp eq i32 %225, -200, !dbg !2065
  br i1 %231, label %232, label %325, !dbg !2068

232:                                              ; preds = %230
  %233 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef null) #9, !dbg !2069
  br label %325, !dbg !2071

234:                                              ; preds = %223
  %235 = load i32, ptr @gMcCardStep, align 4, !dbg !2072
  %236 = add nsw i32 %235, 1, !dbg !2073
  store i32 %236, ptr @gMcCardStep, align 4, !dbg !2074
  br label %325, !dbg !2075

237:                                              ; preds = %15
  %238 = sext i32 %0 to i64, !dbg !2076
  %239 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %238, !dbg !2076
  %240 = getelementptr inbounds nuw i8, ptr %239, i64 8, !dbg !2078
  %241 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %240) #9, !dbg !2079
  %242 = icmp eq i32 %241, 1, !dbg !2080
  br i1 %242, label %243, label %325, !dbg !2081

243:                                              ; preds = %237
  %244 = load i32, ptr %240, align 4, !dbg !2082
  %245 = icmp slt i32 %244, 0, !dbg !2084
  br i1 %245, label %325, label %246, !dbg !2085

246:                                              ; preds = %243
  %247 = getelementptr inbounds nuw i8, ptr %239, i64 24, !dbg !2086
  store i32 %244, ptr %247, align 4, !dbg !2087
  %248 = load i32, ptr @gMcCardStep, align 4, !dbg !2088
  %249 = add nsw i32 %248, 1, !dbg !2089
  store i32 %249, ptr @gMcCardStep, align 4, !dbg !2090
  br label %325, !dbg !2091

250:                                              ; preds = %15
  %251 = sext i32 %0 to i64, !dbg !2092
  %252 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %251, !dbg !2092
  %253 = getelementptr inbounds nuw i8, ptr %252, i64 24, !dbg !2093
  %254 = load i32, ptr %253, align 4, !dbg !2093
  %255 = tail call i32 @func_002A2078(i32 noundef %254, i32 noundef 0, i32 noundef 2) #9, !dbg !2094
  %256 = getelementptr inbounds nuw i8, ptr %252, i64 4, !dbg !2095
  store i32 %255, ptr %256, align 4, !dbg !2096
  %257 = icmp slt i32 %255, 0, !dbg !2097
  br i1 %257, label %325, label %258, !dbg !2099

258:                                              ; preds = %250
  %259 = load i32, ptr @gMcCardStep, align 4, !dbg !2100
  %260 = add nsw i32 %259, 1, !dbg !2101
  store i32 %260, ptr @gMcCardStep, align 4, !dbg !2102
  br label %325, !dbg !2103

261:                                              ; preds = %15
  %262 = sext i32 %0 to i64, !dbg !2104
  %263 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %262, !dbg !2104
  %264 = getelementptr inbounds nuw i8, ptr %263, i64 8, !dbg !2106
  %265 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %264) #9, !dbg !2107
  %266 = icmp eq i32 %265, 0, !dbg !2108
  br i1 %266, label %325, label %267, !dbg !2109

267:                                              ; preds = %261
  %268 = load i32, ptr %264, align 4, !dbg !2110
  %269 = icmp slt i32 %268, 0, !dbg !2112
  br i1 %269, label %325, label %270, !dbg !2113

270:                                              ; preds = %267
  %271 = add nuw nsw i32 %268, 1023, !dbg !2114
  %272 = lshr i32 %271, 10, !dbg !2115
  %273 = sub nsw i32 %6, %272, !dbg !2116
  %274 = getelementptr inbounds nuw i8, ptr %263, i64 28, !dbg !2117
  %275 = load i32, ptr %274, align 4, !dbg !2118
  %276 = add nsw i32 %273, %275, !dbg !2119
  store i32 %276, ptr %274, align 4, !dbg !2120
  %277 = load i32, ptr @gMcCardStep, align 4, !dbg !2121
  %278 = add nsw i32 %277, 1, !dbg !2122
  store i32 %278, ptr @gMcCardStep, align 4, !dbg !2123
  br label %325, !dbg !2124

279:                                              ; preds = %15
  %280 = sext i32 %0 to i64, !dbg !2125
  %281 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %280, !dbg !2125
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 24, !dbg !2126
  %283 = load i32, ptr %282, align 4, !dbg !2126
  %284 = tail call i32 @func_002A2078(i32 noundef %283, i32 noundef 0, i32 noundef 0) #9, !dbg !2127
  %285 = getelementptr inbounds nuw i8, ptr %281, i64 4, !dbg !2128
  store i32 %284, ptr %285, align 4, !dbg !2129
  %286 = icmp slt i32 %284, 0, !dbg !2130
  br i1 %286, label %325, label %287, !dbg !2132

287:                                              ; preds = %279
  %288 = load i32, ptr @gMcCardStep, align 4, !dbg !2133
  %289 = add nsw i32 %288, 1, !dbg !2134
  store i32 %289, ptr @gMcCardStep, align 4, !dbg !2135
  br label %325, !dbg !2136

290:                                              ; preds = %15
  %291 = sext i32 %0 to i64, !dbg !2137
  %292 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %291, !dbg !2137
  %293 = getelementptr inbounds nuw i8, ptr %292, i64 8, !dbg !2139
  %294 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %293) #9, !dbg !2140
  %295 = icmp eq i32 %294, 0, !dbg !2141
  br i1 %295, label %325, label %296, !dbg !2142

296:                                              ; preds = %290
  %297 = load i32, ptr %293, align 4, !dbg !2143
  %298 = icmp slt i32 %297, 0, !dbg !2145
  br i1 %298, label %325, label %299, !dbg !2146

299:                                              ; preds = %296
  %300 = load i32, ptr @gMcCardStep, align 4, !dbg !2147
  %301 = add nsw i32 %300, 1, !dbg !2148
  store i32 %301, ptr @gMcCardStep, align 4, !dbg !2149
  br label %325, !dbg !2150

302:                                              ; preds = %15
  %303 = sext i32 %0 to i64, !dbg !2151
  %304 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %303, !dbg !2151
  %305 = getelementptr inbounds nuw i8, ptr %304, i64 24, !dbg !2152
  %306 = load i32, ptr %305, align 4, !dbg !2152
  %307 = tail call i32 @func_002A1FB8(i32 noundef %306) #9, !dbg !2153
  %308 = getelementptr inbounds nuw i8, ptr %304, i64 4, !dbg !2154
  store i32 %307, ptr %308, align 4, !dbg !2155
  %309 = icmp slt i32 %307, 0, !dbg !2156
  br i1 %309, label %325, label %310, !dbg !2158

310:                                              ; preds = %302
  %311 = load i32, ptr @gMcCardStep, align 4, !dbg !2159
  %312 = add nsw i32 %311, 1, !dbg !2160
  store i32 %312, ptr @gMcCardStep, align 4, !dbg !2161
  br label %325, !dbg !2162

313:                                              ; preds = %15
  %314 = sext i32 %0 to i64, !dbg !2163
  %315 = getelementptr inbounds %struct.McCardPort, ptr @gMcCardPort, i64 %314, !dbg !2163
  %316 = getelementptr inbounds nuw i8, ptr %315, i64 8, !dbg !2165
  %317 = tail call i32 @func_002A2498(i32 noundef 1, ptr noundef null, ptr noundef nonnull %316) #9, !dbg !2166
  %318 = icmp eq i32 %317, 0, !dbg !2167
  br i1 %318, label %325, label %319, !dbg !2168

319:                                              ; preds = %313
  %320 = load i32, ptr %316, align 4, !dbg !2169
  %321 = icmp slt i32 %320, 0, !dbg !2171
  br i1 %321, label %325, label %322, !dbg !2172

322:                                              ; preds = %319
  %323 = load i32, ptr @gMcCardStep, align 4, !dbg !2173
  %324 = add nsw i32 %323, 1, !dbg !2174
  store i32 %324, ptr @gMcCardStep, align 4, !dbg !2175
  br label %325, !dbg !2176

325:                                              ; preds = %15, %319, %313, %302, %296, %290, %279, %267, %261, %250, %243, %237, %230, %217, %211, %200, %194, %188, %177, %165, %159, %148, %141, %135, %128, %115, %109, %98, %92, %86, %75, %63, %57, %46, %39, %33, %26, %322, %310, %299, %287, %270, %258, %246, %234, %232, %220, %208, %197, %185, %168, %156, %144, %132, %130, %118, %106, %95, %83, %66, %54, %42, %30, %28
  %326 = phi i32 [ 0, %319 ], [ 0, %28 ], [ 1, %322 ], [ 0, %30 ], [ 0, %26 ], [ 0, %33 ], [ 0, %42 ], [ 0, %39 ], [ 0, %54 ], [ 0, %46 ], [ 0, %57 ], [ 0, %66 ], [ 0, %63 ], [ 0, %83 ], [ 0, %75 ], [ 0, %86 ], [ 0, %95 ], [ 0, %92 ], [ 0, %106 ], [ 0, %98 ], [ 0, %109 ], [ 0, %118 ], [ 0, %130 ], [ 0, %115 ], [ 0, %132 ], [ 0, %128 ], [ 0, %135 ], [ 0, %144 ], [ 0, %141 ], [ 0, %156 ], [ 0, %148 ], [ 0, %159 ], [ 0, %168 ], [ 0, %165 ], [ 0, %185 ], [ 0, %177 ], [ 0, %188 ], [ 0, %197 ], [ 0, %194 ], [ 0, %208 ], [ 0, %200 ], [ 0, %211 ], [ 0, %220 ], [ 0, %232 ], [ 0, %217 ], [ 0, %234 ], [ 0, %230 ], [ 0, %237 ], [ 0, %246 ], [ 0, %243 ], [ 0, %258 ], [ 0, %250 ], [ 0, %261 ], [ 0, %270 ], [ 0, %267 ], [ 0, %287 ], [ 0, %279 ], [ 0, %290 ], [ 0, %299 ], [ 0, %296 ], [ 0, %310 ], [ 0, %302 ], [ 0, %313 ], [ 1, %15 ], !dbg !2177
  ret i32 %326, !dbg !2178
}

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!71, !72, !73, !74, !75, !76, !77}
!llvm.ident = !{!78}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gMcCardStep", scope: !2, file: !13, line: 57, type: !14, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/stgm_a_b.c", directory: "/src")
!4 = !{!5, !6}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !{!0, !11, !16, !22, !27, !32, !34, !36, !41, !46, !51, !56, !61, !66}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(name: "gMcCardCmd", scope: !2, file: !13, line: 58, type: !14, isLocal: false, isDefinition: true)
!13 = !DIFile(filename: "src/battle/stgm_a_b.c", directory: "/src")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !15)
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !DIGlobalVariableExpression(var: !17, expr: !DIExpression())
!17 = distinct !DIGlobalVariable(scope: null, file: !13, line: 263, type: !18, isLocal: true, isDefinition: true)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 40, elements: !20)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !{!21}
!21 = !DISubrange(count: 5)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !13, line: 770, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 72, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 9)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !13, line: 770, type: !29, isLocal: true, isDefinition: true)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 104, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 13)
!32 = !DIGlobalVariableExpression(var: !33, expr: !DIExpression())
!33 = distinct !DIGlobalVariable(scope: null, file: !13, line: 773, type: !18, isLocal: true, isDefinition: true)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !13, line: 776, type: !29, isLocal: true, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !13, line: 779, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 112, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 14)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !13, line: 781, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 120, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 15)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !13, line: 796, type: !48, isLocal: true, isDefinition: true)
!48 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 56, elements: !49)
!49 = !{!50}
!50 = !DISubrange(count: 7)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(scope: null, file: !13, line: 799, type: !53, isLocal: true, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 80, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 10)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !13, line: 801, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 88, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 11)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !13, line: 843, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 16, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 2)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !13, line: 877, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 144, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 18)
!71 = !{i32 7, !"Dwarf Version", i32 4}
!72 = !{i32 2, !"Debug Info Version", i32 3}
!73 = !{i32 1, !"wchar_size", i32 2}
!74 = !{i32 8, !"PIC Level", i32 2}
!75 = !{i32 7, !"uwtable", i32 2}
!76 = !{i32 1, !"MaxTLSAlign", i32 65536}
!77 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!78 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!79 = distinct !DISubprogram(name: "McCard_GetStep", scope: !13, file: !13, line: 74, type: !80, scopeLine: 74, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!80 = !DISubroutineType(types: !81)
!81 = !{!14}
!82 = !DILocation(line: 75, column: 12, scope: !79, atomGroup: 1, atomRank: 2)
!83 = !DILocation(line: 75, column: 5, scope: !79, atomGroup: 1, atomRank: 1)
!84 = distinct !DISubprogram(name: "McCard_ResetStep", scope: !13, file: !13, line: 79, type: !85, scopeLine: 79, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!85 = !DISubroutineType(types: !86)
!86 = !{null}
!87 = !DILocation(line: 80, column: 17, scope: !84, atomGroup: 1, atomRank: 1)
!88 = !DILocation(line: 81, column: 1, scope: !84, atomGroup: 2, atomRank: 1)
!89 = distinct !DISubprogram(name: "McCard_Init", scope: !13, file: !13, line: 84, type: !85, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!90 = !DILocation(line: 85, column: 5, scope: !89)
!91 = !DILocation(line: 86, column: 5, scope: !89)
!92 = !DILocalVariable(name: "port", arg: 1, scope: !93, file: !13, line: 129, type: !14)
!93 = distinct !DISubprogram(name: "McCard_Probe", scope: !13, file: !13, line: 129, type: !94, scopeLine: 129, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !96, keyInstructions: true)
!94 = !DISubroutineType(types: !95)
!95 = !{!14, !14}
!96 = !{!92}
!97 = !DILocation(line: 0, scope: !93, inlinedAt: !98)
!98 = distinct !DILocation(line: 87, column: 5, scope: !89)
!99 = !DILocation(line: 130, column: 16, scope: !93, inlinedAt: !98, atomGroup: 1, atomRank: 1)
!100 = !DILocation(line: 131, column: 30, scope: !93, inlinedAt: !98, atomGroup: 2, atomRank: 1)
!101 = !DILocation(line: 132, column: 29, scope: !93, inlinedAt: !98, atomGroup: 3, atomRank: 2)
!102 = !DILocation(line: 132, column: 27, scope: !93, inlinedAt: !98, atomGroup: 3, atomRank: 1)
!103 = !DILocation(line: 133, column: 12, scope: !93, inlinedAt: !98, atomGroup: 4, atomRank: 2)
!104 = !DILocation(line: 88, column: 1, scope: !89, atomGroup: 1, atomRank: 1)
!105 = !DISubprogram(name: "memset", scope: !13, file: !13, line: 27, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!106 = !DISubroutineType(types: !107)
!107 = !{!5, !5, !14, !108}
!108 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !109)
!109 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!110 = !DISubprogram(name: "func_002A1A48", scope: !13, file: !13, line: 32, type: !80, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!111 = !DILocation(line: 0, scope: !93)
!112 = !DILocation(line: 130, column: 16, scope: !93, atomGroup: 1, atomRank: 1)
!113 = !DILocation(line: 131, column: 5, scope: !93)
!114 = !DILocation(line: 131, column: 23, scope: !93)
!115 = !DILocation(line: 131, column: 30, scope: !93, atomGroup: 2, atomRank: 1)
!116 = !DILocation(line: 132, column: 29, scope: !93, atomGroup: 3, atomRank: 2)
!117 = !DILocation(line: 132, column: 23, scope: !93)
!118 = !DILocation(line: 132, column: 27, scope: !93, atomGroup: 3, atomRank: 1)
!119 = !DILocation(line: 133, column: 12, scope: !93, atomGroup: 4, atomRank: 2)
!120 = !DILocation(line: 133, column: 5, scope: !93, atomGroup: 4, atomRank: 1)
!121 = distinct !DISubprogram(name: "McCard_GetInfo", scope: !13, file: !13, line: 91, type: !94, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !122, keyInstructions: true)
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "port", arg: 1, scope: !121, file: !13, line: 91, type: !14)
!124 = !DILocalVariable(name: "ret", scope: !121, file: !13, line: 92, type: !14)
!125 = !DILocation(line: 0, scope: !121)
!126 = !DILocation(line: 94, column: 9, scope: !127)
!127 = distinct !DILexicalBlock(scope: !121, file: !13, line: 94, column: 9)
!128 = !DILocation(line: 94, column: 20, scope: !127, atomGroup: 1, atomRank: 2)
!129 = !DILocation(line: 94, column: 20, scope: !127, atomGroup: 1, atomRank: 1)
!130 = !DILocation(line: 94, column: 54, scope: !131, atomGroup: 3, atomRank: 2)
!131 = distinct !DILexicalBlock(scope: !127, file: !13, line: 94, column: 26)
!132 = !DILocation(line: 94, column: 42, scope: !131, atomGroup: 3, atomRank: 1)
!133 = !DILocation(line: 94, column: 40, scope: !131, atomGroup: 2, atomRank: 1)
!134 = !DILocation(line: 94, column: 82, scope: !131)
!135 = !DILocation(line: 95, column: 13, scope: !121, atomGroup: 4, atomRank: 2)
!136 = !DILocation(line: 95, column: 5, scope: !121, atomGroup: 4, atomRank: 1)
!137 = !DILocation(line: 97, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !121, file: !13, line: 95, column: 26)
!139 = !DILocation(line: 97, column: 27, scope: !138)
!140 = !DILocation(line: 97, column: 34, scope: !138, atomGroup: 5, atomRank: 1)
!141 = !DILocation(line: 98, column: 20, scope: !138, atomGroup: 6, atomRank: 1)
!142 = !DILocation(line: 99, column: 57, scope: !138)
!143 = !DILocation(line: 99, column: 82, scope: !138)
!144 = !DILocation(line: 99, column: 107, scope: !138)
!145 = !DILocation(line: 99, column: 15, scope: !138, atomGroup: 7, atomRank: 2)
!146 = !DILocation(line: 100, column: 27, scope: !138)
!147 = !DILocation(line: 100, column: 31, scope: !138, atomGroup: 8, atomRank: 1)
!148 = !DILocation(line: 101, column: 17, scope: !149, atomGroup: 9, atomRank: 2)
!149 = distinct !DILexicalBlock(scope: !138, file: !13, line: 101, column: 13)
!150 = !DILocation(line: 101, column: 17, scope: !149, atomGroup: 9, atomRank: 1)
!151 = !DILocation(line: 102, column: 21, scope: !152, atomGroup: 10, atomRank: 2)
!152 = distinct !DILexicalBlock(scope: !153, file: !13, line: 102, column: 17)
!153 = distinct !DILexicalBlock(scope: !149, file: !13, line: 101, column: 22)
!154 = !DILocation(line: 102, column: 21, scope: !152, atomGroup: 10, atomRank: 1)
!155 = !DILocation(line: 103, column: 17, scope: !156)
!156 = distinct !DILexicalBlock(scope: !152, file: !13, line: 102, column: 30)
!157 = !DILocation(line: 104, column: 13, scope: !156)
!158 = !DILocation(line: 107, column: 20, scope: !138)
!159 = !DILocation(line: 107, column: 20, scope: !138, atomGroup: 12, atomRank: 2)
!160 = !DILocation(line: 107, column: 20, scope: !138, atomGroup: 12, atomRank: 1)
!161 = !DILocation(line: 108, column: 9, scope: !138, atomGroup: 13, atomRank: 1)
!162 = !DILocation(line: 110, column: 34, scope: !163)
!163 = distinct !DILexicalBlock(scope: !138, file: !13, line: 110, column: 13)
!164 = !DILocation(line: 110, column: 52, scope: !163)
!165 = !DILocation(line: 110, column: 13, scope: !163)
!166 = !DILocation(line: 110, column: 60, scope: !163, atomGroup: 14, atomRank: 2)
!167 = !DILocation(line: 110, column: 60, scope: !163, atomGroup: 14, atomRank: 1)
!168 = !DILocation(line: 111, column: 24, scope: !169)
!169 = distinct !DILexicalBlock(scope: !163, file: !13, line: 110, column: 66)
!170 = !DILocation(line: 111, column: 24, scope: !169, atomGroup: 15, atomRank: 2)
!171 = !DILocation(line: 111, column: 24, scope: !169, atomGroup: 15, atomRank: 1)
!172 = !DILocation(line: 112, column: 13, scope: !169, atomGroup: 16, atomRank: 1)
!173 = !DILocation(line: 117, column: 1, scope: !121, atomGroup: 18, atomRank: 1)
!174 = !DISubprogram(name: "func_002A25B8", scope: !13, file: !13, line: 40, type: !175, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!175 = !DISubroutineType(types: !176)
!176 = !{!14, !14, !14, !177, !177, !177}
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!178 = !DISubprogram(name: "func_002A2498", scope: !13, file: !13, line: 39, type: !179, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!179 = !DISubroutineType(types: !180)
!180 = !{!14, !14, !177, !177}
!181 = distinct !DISubprogram(name: "McCard_GetInfoSync", scope: !13, file: !13, line: 120, type: !94, scopeLine: 120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !182, keyInstructions: true)
!182 = !{!183}
!183 = !DILocalVariable(name: "port", arg: 1, scope: !181, file: !13, line: 120, type: !14)
!184 = !DILocation(line: 0, scope: !181)
!185 = !DILocation(line: 121, column: 5, scope: !181)
!186 = !DILocation(line: 121, column: 23, scope: !181)
!187 = !DILocation(line: 121, column: 30, scope: !181, atomGroup: 1, atomRank: 1)
!188 = !DILocation(line: 122, column: 16, scope: !181, atomGroup: 2, atomRank: 1)
!189 = !DILocation(line: 123, column: 71, scope: !181)
!190 = !DILocation(line: 123, column: 96, scope: !181)
!191 = !DILocation(line: 124, column: 61, scope: !181)
!192 = !DILocation(line: 123, column: 29, scope: !181, atomGroup: 3, atomRank: 2)
!193 = !DILocation(line: 123, column: 23, scope: !181)
!194 = !DILocation(line: 123, column: 27, scope: !181, atomGroup: 3, atomRank: 1)
!195 = !DILocation(line: 125, column: 12, scope: !181, atomGroup: 4, atomRank: 2)
!196 = !DILocation(line: 125, column: 5, scope: !181, atomGroup: 4, atomRank: 1)
!197 = distinct !DISubprogram(name: "McCard_CheckChange", scope: !13, file: !13, line: 137, type: !94, scopeLine: 137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !198, keyInstructions: true)
!198 = !{!199, !200}
!199 = !DILocalVariable(name: "port", arg: 1, scope: !197, file: !13, line: 137, type: !14)
!200 = !DILocalVariable(name: "ret", scope: !197, file: !13, line: 138, type: !14)
!201 = !DILocation(line: 0, scope: !197)
!202 = !DILocation(line: 140, column: 9, scope: !203)
!203 = distinct !DILexicalBlock(scope: !197, file: !13, line: 140, column: 9)
!204 = !DILocation(line: 140, column: 20, scope: !203, atomGroup: 1, atomRank: 2)
!205 = !DILocation(line: 140, column: 20, scope: !203, atomGroup: 1, atomRank: 1)
!206 = !DILocation(line: 140, column: 54, scope: !207, atomGroup: 3, atomRank: 2)
!207 = distinct !DILexicalBlock(scope: !203, file: !13, line: 140, column: 26)
!208 = !DILocation(line: 140, column: 42, scope: !207, atomGroup: 3, atomRank: 1)
!209 = !DILocation(line: 140, column: 40, scope: !207, atomGroup: 2, atomRank: 1)
!210 = !DILocation(line: 140, column: 82, scope: !207)
!211 = !DILocation(line: 141, column: 13, scope: !197, atomGroup: 4, atomRank: 2)
!212 = !DILocation(line: 141, column: 5, scope: !197, atomGroup: 4, atomRank: 1)
!213 = !DILocation(line: 143, column: 9, scope: !214)
!214 = distinct !DILexicalBlock(scope: !197, file: !13, line: 141, column: 26)
!215 = !DILocation(line: 143, column: 27, scope: !214)
!216 = !DILocation(line: 143, column: 34, scope: !214, atomGroup: 5, atomRank: 1)
!217 = !DILocation(line: 144, column: 20, scope: !214, atomGroup: 6, atomRank: 1)
!218 = !DILocation(line: 145, column: 15, scope: !214, atomGroup: 7, atomRank: 2)
!219 = !DILocation(line: 146, column: 27, scope: !214)
!220 = !DILocation(line: 146, column: 31, scope: !214, atomGroup: 8, atomRank: 1)
!221 = !DILocation(line: 147, column: 17, scope: !222, atomGroup: 9, atomRank: 2)
!222 = distinct !DILexicalBlock(scope: !214, file: !13, line: 147, column: 13)
!223 = !DILocation(line: 147, column: 17, scope: !222, atomGroup: 9, atomRank: 1)
!224 = !DILocation(line: 148, column: 21, scope: !225, atomGroup: 10, atomRank: 2)
!225 = distinct !DILexicalBlock(scope: !226, file: !13, line: 148, column: 17)
!226 = distinct !DILexicalBlock(scope: !222, file: !13, line: 147, column: 22)
!227 = !DILocation(line: 148, column: 21, scope: !225, atomGroup: 10, atomRank: 1)
!228 = !DILocation(line: 149, column: 17, scope: !229)
!229 = distinct !DILexicalBlock(scope: !225, file: !13, line: 148, column: 30)
!230 = !DILocation(line: 150, column: 13, scope: !229)
!231 = !DILocation(line: 153, column: 20, scope: !214)
!232 = !DILocation(line: 153, column: 20, scope: !214, atomGroup: 12, atomRank: 2)
!233 = !DILocation(line: 153, column: 20, scope: !214, atomGroup: 12, atomRank: 1)
!234 = !DILocation(line: 154, column: 9, scope: !214, atomGroup: 13, atomRank: 1)
!235 = !DILocation(line: 156, column: 34, scope: !236)
!236 = distinct !DILexicalBlock(scope: !214, file: !13, line: 156, column: 13)
!237 = !DILocation(line: 156, column: 52, scope: !236)
!238 = !DILocation(line: 156, column: 13, scope: !236)
!239 = !DILocation(line: 156, column: 60, scope: !236, atomGroup: 14, atomRank: 2)
!240 = !DILocation(line: 156, column: 60, scope: !236, atomGroup: 14, atomRank: 1)
!241 = !DILocation(line: 159, column: 20, scope: !214)
!242 = !DILocation(line: 159, column: 20, scope: !214, atomGroup: 16, atomRank: 2)
!243 = !DILocation(line: 159, column: 20, scope: !214, atomGroup: 16, atomRank: 1)
!244 = !DILocation(line: 160, column: 9, scope: !214, atomGroup: 17, atomRank: 1)
!245 = !DILocation(line: 162, column: 1, scope: !197, atomGroup: 18, atomRank: 1)
!246 = distinct !DISubprogram(name: "McCard_Format", scope: !13, file: !13, line: 165, type: !94, scopeLine: 165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !247, keyInstructions: true)
!247 = !{!248, !249}
!248 = !DILocalVariable(name: "port", arg: 1, scope: !246, file: !13, line: 165, type: !14)
!249 = !DILocalVariable(name: "ret", scope: !246, file: !13, line: 166, type: !14)
!250 = !DILocation(line: 0, scope: !246)
!251 = !DILocation(line: 168, column: 9, scope: !252)
!252 = distinct !DILexicalBlock(scope: !246, file: !13, line: 168, column: 9)
!253 = !DILocation(line: 168, column: 20, scope: !252, atomGroup: 1, atomRank: 2)
!254 = !DILocation(line: 168, column: 20, scope: !252, atomGroup: 1, atomRank: 1)
!255 = !DILocation(line: 168, column: 54, scope: !256, atomGroup: 3, atomRank: 2)
!256 = distinct !DILexicalBlock(scope: !252, file: !13, line: 168, column: 26)
!257 = !DILocation(line: 168, column: 42, scope: !256, atomGroup: 3, atomRank: 1)
!258 = !DILocation(line: 168, column: 40, scope: !256, atomGroup: 2, atomRank: 1)
!259 = !DILocation(line: 168, column: 82, scope: !256)
!260 = !DILocation(line: 169, column: 13, scope: !246, atomGroup: 4, atomRank: 2)
!261 = !DILocation(line: 169, column: 5, scope: !246, atomGroup: 4, atomRank: 1)
!262 = !DILocation(line: 171, column: 9, scope: !263)
!263 = distinct !DILexicalBlock(scope: !246, file: !13, line: 169, column: 26)
!264 = !DILocation(line: 171, column: 27, scope: !263)
!265 = !DILocation(line: 171, column: 34, scope: !263, atomGroup: 5, atomRank: 1)
!266 = !DILocation(line: 172, column: 20, scope: !263, atomGroup: 6, atomRank: 1)
!267 = !DILocation(line: 173, column: 15, scope: !263, atomGroup: 7, atomRank: 2)
!268 = !DILocation(line: 174, column: 27, scope: !263)
!269 = !DILocation(line: 174, column: 31, scope: !263, atomGroup: 8, atomRank: 1)
!270 = !DILocation(line: 175, column: 17, scope: !271, atomGroup: 9, atomRank: 2)
!271 = distinct !DILexicalBlock(scope: !263, file: !13, line: 175, column: 13)
!272 = !DILocation(line: 175, column: 17, scope: !271, atomGroup: 9, atomRank: 1)
!273 = !DILocation(line: 176, column: 21, scope: !274, atomGroup: 10, atomRank: 2)
!274 = distinct !DILexicalBlock(scope: !275, file: !13, line: 176, column: 17)
!275 = distinct !DILexicalBlock(scope: !271, file: !13, line: 175, column: 22)
!276 = !DILocation(line: 176, column: 21, scope: !274, atomGroup: 10, atomRank: 1)
!277 = !DILocation(line: 177, column: 17, scope: !278)
!278 = distinct !DILexicalBlock(scope: !274, file: !13, line: 176, column: 30)
!279 = !DILocation(line: 178, column: 13, scope: !278)
!280 = !DILocation(line: 181, column: 20, scope: !263)
!281 = !DILocation(line: 181, column: 20, scope: !263, atomGroup: 12, atomRank: 2)
!282 = !DILocation(line: 181, column: 20, scope: !263, atomGroup: 12, atomRank: 1)
!283 = !DILocation(line: 182, column: 9, scope: !263, atomGroup: 13, atomRank: 1)
!284 = !DILocation(line: 184, column: 34, scope: !285)
!285 = distinct !DILexicalBlock(scope: !263, file: !13, line: 184, column: 13)
!286 = !DILocation(line: 184, column: 52, scope: !285)
!287 = !DILocation(line: 184, column: 13, scope: !285)
!288 = !DILocation(line: 184, column: 60, scope: !285, atomGroup: 14, atomRank: 2)
!289 = !DILocation(line: 184, column: 60, scope: !285, atomGroup: 14, atomRank: 1)
!290 = !DILocation(line: 187, column: 31, scope: !291)
!291 = distinct !DILexicalBlock(scope: !263, file: !13, line: 187, column: 13)
!292 = !DILocation(line: 187, column: 38, scope: !291, atomGroup: 16, atomRank: 2)
!293 = !DILocation(line: 187, column: 38, scope: !291, atomGroup: 16, atomRank: 1)
!294 = !DILocation(line: 190, column: 21, scope: !263, atomGroup: 18, atomRank: 1)
!295 = !DILocation(line: 191, column: 20, scope: !263, atomGroup: 19, atomRank: 1)
!296 = !DILocation(line: 192, column: 9, scope: !263, atomGroup: 20, atomRank: 1)
!297 = !DILocation(line: 194, column: 21, scope: !263, atomGroup: 21, atomRank: 1)
!298 = !DILocation(line: 195, column: 20, scope: !263, atomGroup: 22, atomRank: 1)
!299 = !DILocation(line: 196, column: 9, scope: !263, atomGroup: 23, atomRank: 1)
!300 = !DILocation(line: 0, scope: !263)
!301 = !DILocation(line: 198, column: 1, scope: !246, atomGroup: 24, atomRank: 1)
!302 = !DISubprogram(name: "func_002A2AC8", scope: !13, file: !13, line: 42, type: !303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!303 = !DISubroutineType(types: !304)
!304 = !{!14, !14, !14}
!305 = distinct !DISubprogram(name: "McCard_CreateSave", scope: !13, file: !13, line: 204, type: !306, scopeLine: 204, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !341, keyInstructions: true)
!306 = !DISubroutineType(types: !307)
!307 = !{!14, !14, !308}
!308 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !309, size: 64)
!309 = !DIDerivedType(tag: DW_TAG_typedef, name: "McCardFile", file: !310, line: 61, baseType: !311)
!310 = !DIFile(filename: "include/battle/stgm_a_b.h", directory: "/src")
!311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "McCardFile", file: !310, line: 47, size: 8448, elements: !312)
!312 = !{!313, !315, !316, !317, !318, !319, !320, !324, !325, !329, !330, !334, !338}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "icon", scope: !311, file: !310, line: 48, baseType: !314, size: 32)
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !311, file: !310, line: 49, baseType: !14, size: 32, offset: 32)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !311, file: !310, line: 50, baseType: !14, size: 32, offset: 64)
!317 = !DIDerivedType(tag: DW_TAG_member, name: "iconSize", scope: !311, file: !310, line: 51, baseType: !14, size: 32, offset: 96)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !311, file: !310, line: 52, baseType: !14, size: 32, offset: 128)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !311, file: !310, line: 53, baseType: !14, size: 32, offset: 160)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !311, file: !310, line: 54, baseType: !321, size: 1024, offset: 192)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1024, elements: !322)
!322 = !{!323}
!323 = !DISubrange(count: 128)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "sysPath", scope: !311, file: !310, line: 55, baseType: !321, size: 1024, offset: 1216)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "iconPath", scope: !311, file: !310, line: 56, baseType: !326, size: 3072, offset: 2240)
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 3072, elements: !327)
!327 = !{!328, !323}
!328 = !DISubrange(count: 3)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "dataPath", scope: !311, file: !310, line: 57, baseType: !321, size: 1024, offset: 5312)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "title", scope: !311, file: !310, line: 58, baseType: !331, size: 544, offset: 6336)
!331 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 544, elements: !332)
!332 = !{!333}
!333 = !DISubrange(count: 68)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "iconName", scope: !311, file: !310, line: 59, baseType: !335, size: 1536, offset: 6880)
!335 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 1536, elements: !336)
!336 = !{!328, !337}
!337 = !DISubrange(count: 64)
!338 = !DIDerivedType(tag: DW_TAG_member, name: "titleBreak", scope: !311, file: !310, line: 60, baseType: !339, size: 16, offset: 8416)
!339 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !8, line: 16, baseType: !340)
!340 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!341 = !{!342, !343, !344, !350, !357, !358, !359}
!342 = !DILocalVariable(name: "port", arg: 1, scope: !305, file: !13, line: 204, type: !14)
!343 = !DILocalVariable(name: "file", arg: 2, scope: !305, file: !13, line: 204, type: !308)
!344 = !DILocalVariable(name: "bgColor", scope: !305, file: !13, line: 205, type: !345)
!345 = !DICompositeType(tag: DW_TAG_array_type, baseType: !346, size: 512, align: 128, elements: !348)
!346 = !DIDerivedType(tag: DW_TAG_typedef, name: "McCardIVec", file: !13, line: 64, baseType: !347, align: 128)
!347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 128, elements: !348)
!348 = !{!349}
!349 = !DISubrange(count: 4)
!350 = !DILocalVariable(name: "lightDir", scope: !305, file: !13, line: 208, type: !351)
!351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !352, size: 384, align: 128, elements: !356)
!352 = !DIDerivedType(tag: DW_TAG_typedef, name: "McCardFVec", file: !13, line: 65, baseType: !353, align: 128)
!353 = !DICompositeType(tag: DW_TAG_array_type, baseType: !354, size: 128, elements: !348)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !8, line: 21, baseType: !355)
!355 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!356 = !{!328}
!357 = !DILocalVariable(name: "lightColor", scope: !305, file: !13, line: 211, type: !351)
!358 = !DILocalVariable(name: "ambient", scope: !305, file: !13, line: 214, type: !352)
!359 = !DILocalVariable(name: "ret", scope: !305, file: !13, line: 215, type: !14)
!360 = distinct !DIAssignID()
!361 = !DILocation(line: 0, scope: !305)
!362 = distinct !DIAssignID()
!363 = distinct !DIAssignID()
!364 = distinct !DIAssignID()
!365 = !DILocation(line: 205, column: 5, scope: !305)
!366 = !DILocation(line: 205, column: 16, scope: !305, atomGroup: 1, atomRank: 1)
!367 = distinct !DIAssignID()
!368 = !DILocation(line: 208, column: 5, scope: !305)
!369 = !DILocation(line: 208, column: 16, scope: !305, atomGroup: 2, atomRank: 1)
!370 = distinct !DIAssignID()
!371 = !DILocation(line: 211, column: 5, scope: !305)
!372 = !DILocation(line: 211, column: 16, scope: !305, atomGroup: 3, atomRank: 1)
!373 = distinct !DIAssignID()
!374 = !DILocation(line: 214, column: 5, scope: !305)
!375 = !DILocation(line: 214, column: 16, scope: !305, atomGroup: 4, atomRank: 1)
!376 = distinct !DIAssignID()
!377 = !DILocation(line: 217, column: 9, scope: !378)
!378 = distinct !DILexicalBlock(scope: !305, file: !13, line: 217, column: 9)
!379 = !DILocation(line: 217, column: 20, scope: !378, atomGroup: 5, atomRank: 2)
!380 = !DILocation(line: 217, column: 20, scope: !378, atomGroup: 5, atomRank: 1)
!381 = !DILocation(line: 217, column: 54, scope: !382, atomGroup: 7, atomRank: 2)
!382 = distinct !DILexicalBlock(scope: !378, file: !13, line: 217, column: 26)
!383 = !DILocation(line: 217, column: 42, scope: !382, atomGroup: 7, atomRank: 1)
!384 = !DILocation(line: 217, column: 40, scope: !382, atomGroup: 6, atomRank: 1)
!385 = !DILocation(line: 217, column: 82, scope: !382)
!386 = !DILocation(line: 218, column: 13, scope: !305, atomGroup: 8, atomRank: 2)
!387 = !DILocation(line: 218, column: 5, scope: !305, atomGroup: 8, atomRank: 1)
!388 = !DILocation(line: 220, column: 9, scope: !389)
!389 = distinct !DILexicalBlock(scope: !305, file: !13, line: 218, column: 26)
!390 = !DILocation(line: 220, column: 27, scope: !389)
!391 = !DILocation(line: 220, column: 34, scope: !389, atomGroup: 9, atomRank: 1)
!392 = !DILocation(line: 221, column: 20, scope: !389, atomGroup: 10, atomRank: 1)
!393 = !DILocation(line: 222, column: 44, scope: !389)
!394 = !DILocation(line: 222, column: 15, scope: !389, atomGroup: 11, atomRank: 2)
!395 = !DILocation(line: 223, column: 27, scope: !389)
!396 = !DILocation(line: 223, column: 31, scope: !389, atomGroup: 12, atomRank: 1)
!397 = !DILocation(line: 224, column: 17, scope: !398, atomGroup: 13, atomRank: 2)
!398 = distinct !DILexicalBlock(scope: !389, file: !13, line: 224, column: 13)
!399 = !DILocation(line: 224, column: 17, scope: !398, atomGroup: 13, atomRank: 1)
!400 = !DILocation(line: 225, column: 21, scope: !401, atomGroup: 14, atomRank: 2)
!401 = distinct !DILexicalBlock(scope: !402, file: !13, line: 225, column: 17)
!402 = distinct !DILexicalBlock(scope: !398, file: !13, line: 224, column: 22)
!403 = !DILocation(line: 225, column: 21, scope: !401, atomGroup: 14, atomRank: 1)
!404 = !DILocation(line: 226, column: 17, scope: !405)
!405 = distinct !DILexicalBlock(scope: !401, file: !13, line: 225, column: 30)
!406 = !DILocation(line: 227, column: 13, scope: !405)
!407 = !DILocation(line: 230, column: 20, scope: !389)
!408 = !DILocation(line: 230, column: 20, scope: !389, atomGroup: 16, atomRank: 2)
!409 = !DILocation(line: 230, column: 20, scope: !389, atomGroup: 16, atomRank: 1)
!410 = !DILocation(line: 231, column: 9, scope: !389, atomGroup: 17, atomRank: 1)
!411 = !DILocation(line: 233, column: 34, scope: !412)
!412 = distinct !DILexicalBlock(scope: !389, file: !13, line: 233, column: 13)
!413 = !DILocation(line: 233, column: 52, scope: !412)
!414 = !DILocation(line: 233, column: 13, scope: !412)
!415 = !DILocation(line: 233, column: 60, scope: !412, atomGroup: 18, atomRank: 2)
!416 = !DILocation(line: 233, column: 60, scope: !412, atomGroup: 18, atomRank: 1)
!417 = !DILocation(line: 236, column: 31, scope: !418)
!418 = distinct !DILexicalBlock(scope: !389, file: !13, line: 236, column: 13)
!419 = !DILocation(line: 236, column: 38, scope: !418, atomGroup: 20, atomRank: 2)
!420 = !DILocation(line: 236, column: 38, scope: !418, atomGroup: 20, atomRank: 1)
!421 = !DILocation(line: 237, column: 42, scope: !422, atomGroup: 21, atomRank: 2)
!422 = distinct !DILexicalBlock(scope: !423, file: !13, line: 237, column: 17)
!423 = distinct !DILexicalBlock(scope: !418, file: !13, line: 236, column: 43)
!424 = !DILocation(line: 237, column: 42, scope: !422, atomGroup: 21, atomRank: 1)
!425 = !DILocation(line: 240, column: 38, scope: !423, atomGroup: 23, atomRank: 1)
!426 = !DILocation(line: 241, column: 9, scope: !423)
!427 = !DILocation(line: 242, column: 20, scope: !389)
!428 = !DILocation(line: 242, column: 20, scope: !389, atomGroup: 24, atomRank: 2)
!429 = !DILocation(line: 242, column: 20, scope: !389, atomGroup: 24, atomRank: 1)
!430 = !DILocation(line: 243, column: 9, scope: !389, atomGroup: 25, atomRank: 1)
!431 = !DILocation(line: 245, column: 62, scope: !389)
!432 = !DILocation(line: 245, column: 33, scope: !389, atomGroup: 26, atomRank: 2)
!433 = !DILocation(line: 245, column: 9, scope: !389)
!434 = !DILocation(line: 245, column: 27, scope: !389)
!435 = !DILocation(line: 245, column: 31, scope: !389, atomGroup: 26, atomRank: 1)
!436 = !DILocation(line: 246, column: 35, scope: !437, atomGroup: 27, atomRank: 2)
!437 = distinct !DILexicalBlock(scope: !389, file: !13, line: 246, column: 13)
!438 = !DILocation(line: 246, column: 35, scope: !437, atomGroup: 27, atomRank: 1)
!439 = !DILocation(line: 249, column: 20, scope: !389)
!440 = !DILocation(line: 249, column: 20, scope: !389, atomGroup: 29, atomRank: 2)
!441 = !DILocation(line: 249, column: 20, scope: !389, atomGroup: 29, atomRank: 1)
!442 = !DILocation(line: 250, column: 9, scope: !389, atomGroup: 30, atomRank: 1)
!443 = !DILocation(line: 252, column: 34, scope: !444)
!444 = distinct !DILexicalBlock(scope: !389, file: !13, line: 252, column: 13)
!445 = !DILocation(line: 252, column: 52, scope: !444)
!446 = !DILocation(line: 252, column: 13, scope: !444)
!447 = !DILocation(line: 252, column: 60, scope: !444, atomGroup: 31, atomRank: 2)
!448 = !DILocation(line: 252, column: 60, scope: !444, atomGroup: 31, atomRank: 1)
!449 = !DILocation(line: 255, column: 31, scope: !450)
!450 = distinct !DILexicalBlock(scope: !389, file: !13, line: 255, column: 13)
!451 = !DILocation(line: 255, column: 38, scope: !450, atomGroup: 33, atomRank: 2)
!452 = !DILocation(line: 255, column: 38, scope: !450, atomGroup: 33, atomRank: 1)
!453 = !DILocation(line: 258, column: 27, scope: !389)
!454 = !DILocation(line: 258, column: 30, scope: !389, atomGroup: 35, atomRank: 1)
!455 = !DILocation(line: 259, column: 20, scope: !389)
!456 = !DILocation(line: 259, column: 20, scope: !389, atomGroup: 36, atomRank: 2)
!457 = !DILocation(line: 259, column: 20, scope: !389, atomGroup: 36, atomRank: 1)
!458 = !DILocation(line: 260, column: 9, scope: !389, atomGroup: 37, atomRank: 1)
!459 = !DILocation(line: 262, column: 9, scope: !389)
!460 = !DILocation(line: 263, column: 9, scope: !389)
!461 = !DILocation(line: 264, column: 44, scope: !389)
!462 = !DILocation(line: 264, column: 9, scope: !389)
!463 = !DILocation(line: 265, column: 43, scope: !389)
!464 = !DILocation(line: 265, column: 43, scope: !389, atomGroup: 38, atomRank: 2)
!465 = !DILocation(line: 265, column: 35, scope: !389, atomGroup: 38, atomRank: 1)
!466 = !DILocation(line: 266, column: 34, scope: !389, atomGroup: 39, atomRank: 1)
!467 = !DILocation(line: 267, column: 9, scope: !389)
!468 = !DILocation(line: 268, column: 9, scope: !389)
!469 = !DILocation(line: 269, column: 9, scope: !389)
!470 = !DILocation(line: 270, column: 9, scope: !389)
!471 = !DILocation(line: 271, column: 47, scope: !389)
!472 = !DILocation(line: 271, column: 9, scope: !389)
!473 = !DILocation(line: 272, column: 41, scope: !389)
!474 = !DILocation(line: 272, column: 9, scope: !389)
!475 = !DILocation(line: 273, column: 40, scope: !389)
!476 = !DILocation(line: 273, column: 9, scope: !389)
!477 = !DILocation(line: 274, column: 47, scope: !389)
!478 = !DILocation(line: 274, column: 65, scope: !389)
!479 = !DILocation(line: 274, column: 33, scope: !389, atomGroup: 40, atomRank: 2)
!480 = !DILocation(line: 274, column: 27, scope: !389)
!481 = !DILocation(line: 274, column: 31, scope: !389, atomGroup: 40, atomRank: 1)
!482 = !DILocation(line: 275, column: 35, scope: !483, atomGroup: 41, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !389, file: !13, line: 275, column: 13)
!484 = !DILocation(line: 275, column: 35, scope: !483, atomGroup: 41, atomRank: 1)
!485 = !DILocation(line: 278, column: 20, scope: !389)
!486 = !DILocation(line: 278, column: 20, scope: !389, atomGroup: 43, atomRank: 2)
!487 = !DILocation(line: 278, column: 20, scope: !389, atomGroup: 43, atomRank: 1)
!488 = !DILocation(line: 279, column: 9, scope: !389, atomGroup: 44, atomRank: 1)
!489 = !DILocation(line: 281, column: 34, scope: !490)
!490 = distinct !DILexicalBlock(scope: !389, file: !13, line: 281, column: 13)
!491 = !DILocation(line: 281, column: 52, scope: !490)
!492 = !DILocation(line: 281, column: 13, scope: !490)
!493 = !DILocation(line: 281, column: 60, scope: !490, atomGroup: 45, atomRank: 2)
!494 = !DILocation(line: 281, column: 60, scope: !490, atomGroup: 45, atomRank: 1)
!495 = !DILocation(line: 284, column: 31, scope: !496)
!496 = distinct !DILexicalBlock(scope: !389, file: !13, line: 284, column: 13)
!497 = !DILocation(line: 284, column: 38, scope: !496, atomGroup: 47, atomRank: 2)
!498 = !DILocation(line: 284, column: 38, scope: !496, atomGroup: 47, atomRank: 1)
!499 = !DILocation(line: 287, column: 20, scope: !389)
!500 = !DILocation(line: 287, column: 20, scope: !389, atomGroup: 49, atomRank: 2)
!501 = !DILocation(line: 287, column: 20, scope: !389, atomGroup: 49, atomRank: 1)
!502 = !DILocation(line: 288, column: 9, scope: !389, atomGroup: 50, atomRank: 1)
!503 = !DILocation(line: 290, column: 47, scope: !389)
!504 = !DILocation(line: 290, column: 65, scope: !389)
!505 = !DILocation(line: 290, column: 33, scope: !389, atomGroup: 51, atomRank: 2)
!506 = !DILocation(line: 290, column: 27, scope: !389)
!507 = !DILocation(line: 290, column: 31, scope: !389, atomGroup: 51, atomRank: 1)
!508 = !DILocation(line: 291, column: 35, scope: !509, atomGroup: 52, atomRank: 2)
!509 = distinct !DILexicalBlock(scope: !389, file: !13, line: 291, column: 13)
!510 = !DILocation(line: 291, column: 35, scope: !509, atomGroup: 52, atomRank: 1)
!511 = !DILocation(line: 294, column: 20, scope: !389)
!512 = !DILocation(line: 294, column: 20, scope: !389, atomGroup: 54, atomRank: 2)
!513 = !DILocation(line: 294, column: 20, scope: !389, atomGroup: 54, atomRank: 1)
!514 = !DILocation(line: 295, column: 9, scope: !389, atomGroup: 55, atomRank: 1)
!515 = !DILocation(line: 297, column: 34, scope: !516)
!516 = distinct !DILexicalBlock(scope: !389, file: !13, line: 297, column: 13)
!517 = !DILocation(line: 297, column: 52, scope: !516)
!518 = !DILocation(line: 297, column: 13, scope: !516)
!519 = !DILocation(line: 297, column: 60, scope: !516, atomGroup: 56, atomRank: 2)
!520 = !DILocation(line: 297, column: 60, scope: !516, atomGroup: 56, atomRank: 1)
!521 = !DILocation(line: 300, column: 31, scope: !522)
!522 = distinct !DILexicalBlock(scope: !389, file: !13, line: 300, column: 13)
!523 = !DILocation(line: 300, column: 38, scope: !522, atomGroup: 58, atomRank: 2)
!524 = !DILocation(line: 300, column: 38, scope: !522, atomGroup: 58, atomRank: 1)
!525 = !DILocation(line: 303, column: 20, scope: !389)
!526 = !DILocation(line: 303, column: 20, scope: !389, atomGroup: 60, atomRank: 2)
!527 = !DILocation(line: 303, column: 20, scope: !389, atomGroup: 60, atomRank: 1)
!528 = !DILocation(line: 304, column: 9, scope: !389, atomGroup: 61, atomRank: 1)
!529 = !DILocation(line: 306, column: 62, scope: !389)
!530 = !DILocation(line: 306, column: 33, scope: !389, atomGroup: 62, atomRank: 2)
!531 = !DILocation(line: 306, column: 9, scope: !389)
!532 = !DILocation(line: 306, column: 27, scope: !389)
!533 = !DILocation(line: 306, column: 31, scope: !389, atomGroup: 62, atomRank: 1)
!534 = !DILocation(line: 307, column: 35, scope: !535, atomGroup: 63, atomRank: 2)
!535 = distinct !DILexicalBlock(scope: !389, file: !13, line: 307, column: 13)
!536 = !DILocation(line: 307, column: 35, scope: !535, atomGroup: 63, atomRank: 1)
!537 = !DILocation(line: 310, column: 20, scope: !389)
!538 = !DILocation(line: 310, column: 20, scope: !389, atomGroup: 65, atomRank: 2)
!539 = !DILocation(line: 310, column: 20, scope: !389, atomGroup: 65, atomRank: 1)
!540 = !DILocation(line: 311, column: 9, scope: !389, atomGroup: 66, atomRank: 1)
!541 = !DILocation(line: 313, column: 34, scope: !542)
!542 = distinct !DILexicalBlock(scope: !389, file: !13, line: 313, column: 13)
!543 = !DILocation(line: 313, column: 52, scope: !542)
!544 = !DILocation(line: 313, column: 13, scope: !542)
!545 = !DILocation(line: 313, column: 60, scope: !542, atomGroup: 67, atomRank: 2)
!546 = !DILocation(line: 313, column: 60, scope: !542, atomGroup: 67, atomRank: 1)
!547 = !DILocation(line: 316, column: 31, scope: !548)
!548 = distinct !DILexicalBlock(scope: !389, file: !13, line: 316, column: 13)
!549 = !DILocation(line: 316, column: 38, scope: !548, atomGroup: 69, atomRank: 2)
!550 = !DILocation(line: 316, column: 38, scope: !548, atomGroup: 69, atomRank: 1)
!551 = !DILocation(line: 319, column: 27, scope: !389)
!552 = !DILocation(line: 319, column: 30, scope: !389, atomGroup: 71, atomRank: 1)
!553 = !DILocation(line: 320, column: 20, scope: !389)
!554 = !DILocation(line: 320, column: 20, scope: !389, atomGroup: 72, atomRank: 2)
!555 = !DILocation(line: 320, column: 20, scope: !389, atomGroup: 72, atomRank: 1)
!556 = !DILocation(line: 321, column: 9, scope: !389, atomGroup: 73, atomRank: 1)
!557 = !DILocation(line: 323, column: 47, scope: !389)
!558 = !DILocation(line: 323, column: 65, scope: !389)
!559 = !DILocation(line: 323, column: 75, scope: !389)
!560 = !DILocation(line: 323, column: 69, scope: !389)
!561 = !DILocation(line: 323, column: 87, scope: !389)
!562 = !DILocation(line: 323, column: 33, scope: !389, atomGroup: 74, atomRank: 2)
!563 = !DILocation(line: 323, column: 27, scope: !389)
!564 = !DILocation(line: 323, column: 31, scope: !389, atomGroup: 74, atomRank: 1)
!565 = !DILocation(line: 324, column: 35, scope: !566, atomGroup: 75, atomRank: 2)
!566 = distinct !DILexicalBlock(scope: !389, file: !13, line: 324, column: 13)
!567 = !DILocation(line: 324, column: 35, scope: !566, atomGroup: 75, atomRank: 1)
!568 = !DILocation(line: 327, column: 20, scope: !389)
!569 = !DILocation(line: 327, column: 20, scope: !389, atomGroup: 77, atomRank: 2)
!570 = !DILocation(line: 327, column: 20, scope: !389, atomGroup: 77, atomRank: 1)
!571 = !DILocation(line: 328, column: 9, scope: !389, atomGroup: 78, atomRank: 1)
!572 = !DILocation(line: 330, column: 34, scope: !573)
!573 = distinct !DILexicalBlock(scope: !389, file: !13, line: 330, column: 13)
!574 = !DILocation(line: 330, column: 52, scope: !573)
!575 = !DILocation(line: 330, column: 13, scope: !573)
!576 = !DILocation(line: 330, column: 60, scope: !573, atomGroup: 79, atomRank: 2)
!577 = !DILocation(line: 330, column: 60, scope: !573, atomGroup: 79, atomRank: 1)
!578 = !DILocation(line: 333, column: 31, scope: !579)
!579 = distinct !DILexicalBlock(scope: !389, file: !13, line: 333, column: 13)
!580 = !DILocation(line: 333, column: 38, scope: !579, atomGroup: 81, atomRank: 2)
!581 = !DILocation(line: 333, column: 38, scope: !579, atomGroup: 81, atomRank: 1)
!582 = !DILocation(line: 336, column: 20, scope: !389)
!583 = !DILocation(line: 336, column: 20, scope: !389, atomGroup: 83, atomRank: 2)
!584 = !DILocation(line: 336, column: 20, scope: !389, atomGroup: 83, atomRank: 1)
!585 = !DILocation(line: 337, column: 9, scope: !389, atomGroup: 84, atomRank: 1)
!586 = !DILocation(line: 339, column: 47, scope: !389)
!587 = !DILocation(line: 339, column: 65, scope: !389)
!588 = !DILocation(line: 339, column: 33, scope: !389, atomGroup: 85, atomRank: 2)
!589 = !DILocation(line: 339, column: 27, scope: !389)
!590 = !DILocation(line: 339, column: 31, scope: !389, atomGroup: 85, atomRank: 1)
!591 = !DILocation(line: 340, column: 35, scope: !592, atomGroup: 86, atomRank: 2)
!592 = distinct !DILexicalBlock(scope: !389, file: !13, line: 340, column: 13)
!593 = !DILocation(line: 340, column: 35, scope: !592, atomGroup: 86, atomRank: 1)
!594 = !DILocation(line: 343, column: 20, scope: !389)
!595 = !DILocation(line: 343, column: 20, scope: !389, atomGroup: 88, atomRank: 2)
!596 = !DILocation(line: 343, column: 20, scope: !389, atomGroup: 88, atomRank: 1)
!597 = !DILocation(line: 344, column: 9, scope: !389, atomGroup: 89, atomRank: 1)
!598 = !DILocation(line: 346, column: 34, scope: !599)
!599 = distinct !DILexicalBlock(scope: !389, file: !13, line: 346, column: 13)
!600 = !DILocation(line: 346, column: 52, scope: !599)
!601 = !DILocation(line: 346, column: 13, scope: !599)
!602 = !DILocation(line: 346, column: 60, scope: !599, atomGroup: 90, atomRank: 2)
!603 = !DILocation(line: 346, column: 60, scope: !599, atomGroup: 90, atomRank: 1)
!604 = !DILocation(line: 349, column: 31, scope: !605)
!605 = distinct !DILexicalBlock(scope: !389, file: !13, line: 349, column: 13)
!606 = !DILocation(line: 349, column: 38, scope: !605, atomGroup: 92, atomRank: 2)
!607 = !DILocation(line: 349, column: 38, scope: !605, atomGroup: 92, atomRank: 1)
!608 = !DILocation(line: 352, column: 20, scope: !389)
!609 = !DILocation(line: 352, column: 20, scope: !389, atomGroup: 94, atomRank: 2)
!610 = !DILocation(line: 352, column: 20, scope: !389, atomGroup: 94, atomRank: 1)
!611 = !DILocation(line: 353, column: 9, scope: !389, atomGroup: 95, atomRank: 1)
!612 = !DILocation(line: 355, column: 21, scope: !389, atomGroup: 96, atomRank: 1)
!613 = !DILocation(line: 356, column: 20, scope: !389, atomGroup: 97, atomRank: 1)
!614 = !DILocation(line: 357, column: 9, scope: !389, atomGroup: 98, atomRank: 1)
!615 = !DILocation(line: 0, scope: !389)
!616 = !DILocation(line: 359, column: 1, scope: !305)
!617 = !DILocation(line: 359, column: 1, scope: !305, atomGroup: 99, atomRank: 1)
!618 = !DISubprogram(name: "func_002A1F80", scope: !13, file: !13, line: 34, type: !619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!619 = !DISubroutineType(types: !620)
!620 = !{!14, !14, !14, !621}
!621 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!622 = !DISubprogram(name: "func_002A1E58", scope: !13, file: !13, line: 33, type: !623, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!623 = !DISubroutineType(types: !624)
!624 = !{!14, !14, !14, !621, !14}
!625 = !DISubprogram(name: "strcpy", scope: !13, file: !13, line: 29, type: !626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!626 = !DISubroutineType(types: !627)
!627 = !{!621, !621, !628}
!628 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !629, size: 64)
!629 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!630 = !DISubprogram(name: "memcpy", scope: !13, file: !13, line: 28, type: !631, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!631 = !DISubroutineType(types: !632)
!632 = !{!5, !5, !633, !108}
!633 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !634, size: 64)
!634 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!635 = !DISubprogram(name: "func_002A2320", scope: !13, file: !13, line: 38, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!636 = !DISubroutineType(types: !637)
!637 = !{!14, !14, !5, !14}
!638 = !DISubprogram(name: "func_002A1FB8", scope: !13, file: !13, line: 35, type: !94, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!639 = distinct !DISubprogram(name: "McCard_WriteSave", scope: !13, file: !13, line: 385, type: !640, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !642, keyInstructions: true)
!640 = !DISubroutineType(types: !641)
!641 = !{!14, !14, !5, !14, !308}
!642 = !{!643, !644, !645, !646, !647}
!643 = !DILocalVariable(name: "port", arg: 1, scope: !639, file: !13, line: 385, type: !14)
!644 = !DILocalVariable(name: "data", arg: 2, scope: !639, file: !13, line: 385, type: !5)
!645 = !DILocalVariable(name: "size", arg: 3, scope: !639, file: !13, line: 385, type: !14)
!646 = !DILocalVariable(name: "file", arg: 4, scope: !639, file: !13, line: 385, type: !308)
!647 = !DILocalVariable(name: "ret", scope: !639, file: !13, line: 386, type: !14)
!648 = !DILocation(line: 0, scope: !639)
!649 = !DILocation(line: 388, column: 9, scope: !650)
!650 = distinct !DILexicalBlock(scope: !639, file: !13, line: 388, column: 9)
!651 = !DILocation(line: 388, column: 20, scope: !650, atomGroup: 1, atomRank: 2)
!652 = !DILocation(line: 388, column: 20, scope: !650, atomGroup: 1, atomRank: 1)
!653 = !DILocation(line: 388, column: 54, scope: !654, atomGroup: 3, atomRank: 2)
!654 = distinct !DILexicalBlock(scope: !650, file: !13, line: 388, column: 26)
!655 = !DILocation(line: 388, column: 42, scope: !654, atomGroup: 3, atomRank: 1)
!656 = !DILocation(line: 388, column: 40, scope: !654, atomGroup: 2, atomRank: 1)
!657 = !DILocation(line: 388, column: 82, scope: !654)
!658 = !DILocation(line: 389, column: 13, scope: !639, atomGroup: 4, atomRank: 2)
!659 = !DILocation(line: 389, column: 5, scope: !639, atomGroup: 4, atomRank: 1)
!660 = !DILocation(line: 391, column: 9, scope: !661)
!661 = distinct !DILexicalBlock(scope: !639, file: !13, line: 389, column: 26)
!662 = !DILocation(line: 391, column: 27, scope: !661)
!663 = !DILocation(line: 391, column: 34, scope: !661, atomGroup: 5, atomRank: 1)
!664 = !DILocation(line: 392, column: 20, scope: !661, atomGroup: 6, atomRank: 1)
!665 = !DILocation(line: 393, column: 44, scope: !661)
!666 = !DILocation(line: 393, column: 15, scope: !661, atomGroup: 7, atomRank: 2)
!667 = !DILocation(line: 394, column: 27, scope: !661)
!668 = !DILocation(line: 394, column: 31, scope: !661, atomGroup: 8, atomRank: 1)
!669 = !DILocation(line: 395, column: 17, scope: !670, atomGroup: 9, atomRank: 2)
!670 = distinct !DILexicalBlock(scope: !661, file: !13, line: 395, column: 13)
!671 = !DILocation(line: 395, column: 17, scope: !670, atomGroup: 9, atomRank: 1)
!672 = !DILocation(line: 396, column: 21, scope: !673, atomGroup: 10, atomRank: 2)
!673 = distinct !DILexicalBlock(scope: !674, file: !13, line: 396, column: 17)
!674 = distinct !DILexicalBlock(scope: !670, file: !13, line: 395, column: 22)
!675 = !DILocation(line: 396, column: 21, scope: !673, atomGroup: 10, atomRank: 1)
!676 = !DILocation(line: 397, column: 17, scope: !677)
!677 = distinct !DILexicalBlock(scope: !673, file: !13, line: 396, column: 30)
!678 = !DILocation(line: 398, column: 13, scope: !677)
!679 = !DILocation(line: 401, column: 20, scope: !661)
!680 = !DILocation(line: 401, column: 20, scope: !661, atomGroup: 12, atomRank: 2)
!681 = !DILocation(line: 401, column: 20, scope: !661, atomGroup: 12, atomRank: 1)
!682 = !DILocation(line: 402, column: 9, scope: !661, atomGroup: 13, atomRank: 1)
!683 = !DILocation(line: 404, column: 34, scope: !684)
!684 = distinct !DILexicalBlock(scope: !661, file: !13, line: 404, column: 13)
!685 = !DILocation(line: 404, column: 52, scope: !684)
!686 = !DILocation(line: 404, column: 13, scope: !684)
!687 = !DILocation(line: 404, column: 60, scope: !684, atomGroup: 14, atomRank: 2)
!688 = !DILocation(line: 404, column: 60, scope: !684, atomGroup: 14, atomRank: 1)
!689 = !DILocation(line: 405, column: 31, scope: !690)
!690 = distinct !DILexicalBlock(scope: !661, file: !13, line: 405, column: 13)
!691 = !DILocation(line: 405, column: 38, scope: !690, atomGroup: 16, atomRank: 2)
!692 = !DILocation(line: 405, column: 38, scope: !690, atomGroup: 16, atomRank: 1)
!693 = !DILocation(line: 406, column: 38, scope: !694, atomGroup: 17, atomRank: 1)
!694 = distinct !DILexicalBlock(scope: !690, file: !13, line: 405, column: 43)
!695 = !DILocation(line: 407, column: 25, scope: !694, atomGroup: 18, atomRank: 1)
!696 = !DILocation(line: 408, column: 13, scope: !694, atomGroup: 19, atomRank: 1)
!697 = !DILocation(line: 410, column: 27, scope: !661)
!698 = !DILocation(line: 410, column: 30, scope: !661, atomGroup: 20, atomRank: 1)
!699 = !DILocation(line: 411, column: 21, scope: !661, atomGroup: 21, atomRank: 1)
!700 = !DILocation(line: 412, column: 9, scope: !661, atomGroup: 22, atomRank: 1)
!701 = !DILocation(line: 414, column: 62, scope: !661)
!702 = !DILocation(line: 414, column: 33, scope: !661, atomGroup: 23, atomRank: 2)
!703 = !DILocation(line: 414, column: 9, scope: !661)
!704 = !DILocation(line: 414, column: 27, scope: !661)
!705 = !DILocation(line: 414, column: 31, scope: !661, atomGroup: 23, atomRank: 1)
!706 = !DILocation(line: 415, column: 35, scope: !707, atomGroup: 24, atomRank: 2)
!707 = distinct !DILexicalBlock(scope: !661, file: !13, line: 415, column: 13)
!708 = !DILocation(line: 415, column: 35, scope: !707, atomGroup: 24, atomRank: 1)
!709 = !DILocation(line: 416, column: 39, scope: !710, atomGroup: 25, atomRank: 2)
!710 = distinct !DILexicalBlock(scope: !711, file: !13, line: 416, column: 17)
!711 = distinct !DILexicalBlock(scope: !707, file: !13, line: 415, column: 40)
!712 = !DILocation(line: 416, column: 39, scope: !710, atomGroup: 25, atomRank: 1)
!713 = !DILocation(line: 417, column: 17, scope: !714)
!714 = distinct !DILexicalBlock(scope: !710, file: !13, line: 416, column: 48)
!715 = !DILocation(line: 418, column: 13, scope: !714)
!716 = !DILocation(line: 421, column: 20, scope: !661)
!717 = !DILocation(line: 421, column: 20, scope: !661, atomGroup: 27, atomRank: 2)
!718 = !DILocation(line: 421, column: 20, scope: !661, atomGroup: 27, atomRank: 1)
!719 = !DILocation(line: 422, column: 9, scope: !661, atomGroup: 28, atomRank: 1)
!720 = !DILocation(line: 424, column: 34, scope: !721)
!721 = distinct !DILexicalBlock(scope: !661, file: !13, line: 424, column: 13)
!722 = !DILocation(line: 424, column: 52, scope: !721)
!723 = !DILocation(line: 424, column: 13, scope: !721)
!724 = !DILocation(line: 424, column: 60, scope: !721, atomGroup: 29, atomRank: 2)
!725 = !DILocation(line: 424, column: 60, scope: !721, atomGroup: 29, atomRank: 1)
!726 = !DILocation(line: 424, column: 103, scope: !727)
!727 = distinct !DILexicalBlock(scope: !661, file: !13, line: 424, column: 85)
!728 = !DILocation(line: 424, column: 110, scope: !727, atomGroup: 31, atomRank: 2)
!729 = !DILocation(line: 424, column: 110, scope: !727, atomGroup: 31, atomRank: 1)
!730 = !DILocation(line: 425, column: 27, scope: !661)
!731 = !DILocation(line: 425, column: 30, scope: !661, atomGroup: 33, atomRank: 1)
!732 = !DILocation(line: 426, column: 20, scope: !661)
!733 = !DILocation(line: 426, column: 20, scope: !661, atomGroup: 34, atomRank: 2)
!734 = !DILocation(line: 426, column: 20, scope: !661, atomGroup: 34, atomRank: 1)
!735 = !DILocation(line: 427, column: 9, scope: !661, atomGroup: 35, atomRank: 1)
!736 = !DILocation(line: 429, column: 48, scope: !661)
!737 = !DILocation(line: 429, column: 66, scope: !661)
!738 = !DILocation(line: 429, column: 34, scope: !661, atomGroup: 36, atomRank: 2)
!739 = !DILocation(line: 429, column: 27, scope: !661)
!740 = !DILocation(line: 429, column: 31, scope: !661, atomGroup: 36, atomRank: 1)
!741 = !DILocation(line: 429, column: 110, scope: !742, atomGroup: 37, atomRank: 2)
!742 = distinct !DILexicalBlock(scope: !661, file: !13, line: 429, column: 88)
!743 = !DILocation(line: 429, column: 110, scope: !742, atomGroup: 37, atomRank: 1)
!744 = !DILocation(line: 430, column: 20, scope: !661)
!745 = !DILocation(line: 430, column: 20, scope: !661, atomGroup: 39, atomRank: 2)
!746 = !DILocation(line: 430, column: 20, scope: !661, atomGroup: 39, atomRank: 1)
!747 = !DILocation(line: 431, column: 9, scope: !661, atomGroup: 40, atomRank: 1)
!748 = !DILocation(line: 433, column: 34, scope: !749)
!749 = distinct !DILexicalBlock(scope: !661, file: !13, line: 433, column: 13)
!750 = !DILocation(line: 433, column: 52, scope: !749)
!751 = !DILocation(line: 433, column: 13, scope: !749)
!752 = !DILocation(line: 433, column: 60, scope: !749, atomGroup: 41, atomRank: 2)
!753 = !DILocation(line: 433, column: 60, scope: !749, atomGroup: 41, atomRank: 1)
!754 = !DILocation(line: 433, column: 103, scope: !755)
!755 = distinct !DILexicalBlock(scope: !661, file: !13, line: 433, column: 85)
!756 = !DILocation(line: 433, column: 110, scope: !755, atomGroup: 43, atomRank: 2)
!757 = !DILocation(line: 433, column: 110, scope: !755, atomGroup: 43, atomRank: 1)
!758 = !DILocation(line: 434, column: 38, scope: !759, atomGroup: 45, atomRank: 2)
!759 = distinct !DILexicalBlock(scope: !661, file: !13, line: 434, column: 13)
!760 = !DILocation(line: 434, column: 38, scope: !759, atomGroup: 45, atomRank: 1)
!761 = !DILocation(line: 435, column: 38, scope: !762, atomGroup: 46, atomRank: 1)
!762 = distinct !DILexicalBlock(scope: !759, file: !13, line: 434, column: 47)
!763 = !DILocation(line: 436, column: 13, scope: !762, atomGroup: 47, atomRank: 1)
!764 = !DILocation(line: 438, column: 20, scope: !661)
!765 = !DILocation(line: 438, column: 20, scope: !661, atomGroup: 48, atomRank: 2)
!766 = !DILocation(line: 438, column: 20, scope: !661, atomGroup: 48, atomRank: 1)
!767 = !DILocation(line: 439, column: 9, scope: !661, atomGroup: 49, atomRank: 1)
!768 = !DILocation(line: 441, column: 48, scope: !661)
!769 = !DILocation(line: 441, column: 66, scope: !661)
!770 = !DILocation(line: 441, column: 34, scope: !661, atomGroup: 50, atomRank: 2)
!771 = !DILocation(line: 441, column: 27, scope: !661)
!772 = !DILocation(line: 441, column: 31, scope: !661, atomGroup: 50, atomRank: 1)
!773 = !DILocation(line: 441, column: 98, scope: !774, atomGroup: 51, atomRank: 2)
!774 = distinct !DILexicalBlock(scope: !661, file: !13, line: 441, column: 76)
!775 = !DILocation(line: 441, column: 98, scope: !774, atomGroup: 51, atomRank: 1)
!776 = !DILocation(line: 442, column: 20, scope: !661)
!777 = !DILocation(line: 442, column: 20, scope: !661, atomGroup: 53, atomRank: 2)
!778 = !DILocation(line: 442, column: 20, scope: !661, atomGroup: 53, atomRank: 1)
!779 = !DILocation(line: 443, column: 9, scope: !661, atomGroup: 54, atomRank: 1)
!780 = !DILocation(line: 445, column: 34, scope: !781)
!781 = distinct !DILexicalBlock(scope: !661, file: !13, line: 445, column: 13)
!782 = !DILocation(line: 445, column: 52, scope: !781)
!783 = !DILocation(line: 445, column: 13, scope: !781)
!784 = !DILocation(line: 445, column: 60, scope: !781, atomGroup: 55, atomRank: 2)
!785 = !DILocation(line: 445, column: 60, scope: !781, atomGroup: 55, atomRank: 1)
!786 = !DILocation(line: 445, column: 103, scope: !787)
!787 = distinct !DILexicalBlock(scope: !661, file: !13, line: 445, column: 85)
!788 = !DILocation(line: 445, column: 110, scope: !787, atomGroup: 57, atomRank: 2)
!789 = !DILocation(line: 445, column: 110, scope: !787, atomGroup: 57, atomRank: 1)
!790 = !DILocation(line: 446, column: 20, scope: !661)
!791 = !DILocation(line: 446, column: 20, scope: !661, atomGroup: 59, atomRank: 2)
!792 = !DILocation(line: 446, column: 20, scope: !661, atomGroup: 59, atomRank: 1)
!793 = !DILocation(line: 447, column: 9, scope: !661, atomGroup: 60, atomRank: 1)
!794 = !DILocation(line: 449, column: 63, scope: !661)
!795 = !DILocation(line: 449, column: 34, scope: !661, atomGroup: 61, atomRank: 2)
!796 = !DILocation(line: 449, column: 9, scope: !661)
!797 = !DILocation(line: 449, column: 27, scope: !661)
!798 = !DILocation(line: 449, column: 31, scope: !661, atomGroup: 61, atomRank: 1)
!799 = !DILocation(line: 449, column: 107, scope: !800, atomGroup: 62, atomRank: 2)
!800 = distinct !DILexicalBlock(scope: !661, file: !13, line: 449, column: 85)
!801 = !DILocation(line: 449, column: 107, scope: !800, atomGroup: 62, atomRank: 1)
!802 = !DILocation(line: 450, column: 20, scope: !661)
!803 = !DILocation(line: 450, column: 20, scope: !661, atomGroup: 64, atomRank: 2)
!804 = !DILocation(line: 450, column: 20, scope: !661, atomGroup: 64, atomRank: 1)
!805 = !DILocation(line: 451, column: 9, scope: !661, atomGroup: 65, atomRank: 1)
!806 = !DILocation(line: 453, column: 34, scope: !807)
!807 = distinct !DILexicalBlock(scope: !661, file: !13, line: 453, column: 13)
!808 = !DILocation(line: 453, column: 52, scope: !807)
!809 = !DILocation(line: 453, column: 13, scope: !807)
!810 = !DILocation(line: 453, column: 60, scope: !807, atomGroup: 66, atomRank: 2)
!811 = !DILocation(line: 453, column: 60, scope: !807, atomGroup: 66, atomRank: 1)
!812 = !DILocation(line: 454, column: 31, scope: !813)
!813 = distinct !DILexicalBlock(scope: !661, file: !13, line: 454, column: 13)
!814 = !DILocation(line: 454, column: 38, scope: !813, atomGroup: 68, atomRank: 2)
!815 = !DILocation(line: 454, column: 38, scope: !813, atomGroup: 68, atomRank: 1)
!816 = !DILocation(line: 455, column: 42, scope: !817, atomGroup: 69, atomRank: 2)
!817 = distinct !DILexicalBlock(scope: !818, file: !13, line: 455, column: 17)
!818 = distinct !DILexicalBlock(scope: !813, file: !13, line: 454, column: 43)
!819 = !DILocation(line: 455, column: 42, scope: !817, atomGroup: 69, atomRank: 1)
!820 = !DILocation(line: 456, column: 42, scope: !821, atomGroup: 70, atomRank: 1)
!821 = distinct !DILexicalBlock(scope: !817, file: !13, line: 455, column: 49)
!822 = !DILocation(line: 457, column: 28, scope: !821)
!823 = !DILocation(line: 457, column: 28, scope: !821, atomGroup: 71, atomRank: 2)
!824 = !DILocation(line: 457, column: 28, scope: !821, atomGroup: 71, atomRank: 1)
!825 = !DILocation(line: 458, column: 13, scope: !821)
!826 = !DILocation(line: 461, column: 27, scope: !661)
!827 = !DILocation(line: 461, column: 30, scope: !661, atomGroup: 73, atomRank: 1)
!828 = !DILocation(line: 462, column: 21, scope: !661, atomGroup: 74, atomRank: 1)
!829 = !DILocation(line: 463, column: 9, scope: !661, atomGroup: 75, atomRank: 1)
!830 = !DILocation(line: 465, column: 63, scope: !661)
!831 = !DILocation(line: 465, column: 34, scope: !661, atomGroup: 76, atomRank: 2)
!832 = !DILocation(line: 465, column: 9, scope: !661)
!833 = !DILocation(line: 465, column: 27, scope: !661)
!834 = !DILocation(line: 465, column: 31, scope: !661, atomGroup: 76, atomRank: 1)
!835 = !DILocation(line: 465, column: 111, scope: !836, atomGroup: 77, atomRank: 2)
!836 = distinct !DILexicalBlock(scope: !661, file: !13, line: 465, column: 89)
!837 = !DILocation(line: 465, column: 111, scope: !836, atomGroup: 77, atomRank: 1)
!838 = !DILocation(line: 466, column: 20, scope: !661)
!839 = !DILocation(line: 466, column: 20, scope: !661, atomGroup: 79, atomRank: 2)
!840 = !DILocation(line: 466, column: 20, scope: !661, atomGroup: 79, atomRank: 1)
!841 = !DILocation(line: 467, column: 9, scope: !661, atomGroup: 80, atomRank: 1)
!842 = !DILocation(line: 469, column: 34, scope: !843)
!843 = distinct !DILexicalBlock(scope: !661, file: !13, line: 469, column: 13)
!844 = !DILocation(line: 469, column: 52, scope: !843)
!845 = !DILocation(line: 469, column: 13, scope: !843)
!846 = !DILocation(line: 469, column: 60, scope: !843, atomGroup: 81, atomRank: 2)
!847 = !DILocation(line: 469, column: 60, scope: !843, atomGroup: 81, atomRank: 1)
!848 = !DILocation(line: 469, column: 103, scope: !849)
!849 = distinct !DILexicalBlock(scope: !661, file: !13, line: 469, column: 85)
!850 = !DILocation(line: 469, column: 110, scope: !849, atomGroup: 83, atomRank: 2)
!851 = !DILocation(line: 469, column: 110, scope: !849, atomGroup: 83, atomRank: 1)
!852 = !DILocation(line: 470, column: 27, scope: !661)
!853 = !DILocation(line: 470, column: 30, scope: !661, atomGroup: 85, atomRank: 1)
!854 = !DILocation(line: 471, column: 21, scope: !661, atomGroup: 86, atomRank: 1)
!855 = !DILocation(line: 472, column: 9, scope: !661, atomGroup: 87, atomRank: 1)
!856 = !DILocation(line: 474, column: 48, scope: !661)
!857 = !DILocation(line: 474, column: 66, scope: !661)
!858 = !DILocation(line: 474, column: 34, scope: !661, atomGroup: 88, atomRank: 2)
!859 = !DILocation(line: 474, column: 27, scope: !661)
!860 = !DILocation(line: 474, column: 31, scope: !661, atomGroup: 88, atomRank: 1)
!861 = !DILocation(line: 474, column: 104, scope: !862, atomGroup: 89, atomRank: 2)
!862 = distinct !DILexicalBlock(scope: !661, file: !13, line: 474, column: 82)
!863 = !DILocation(line: 474, column: 104, scope: !862, atomGroup: 89, atomRank: 1)
!864 = !DILocation(line: 475, column: 20, scope: !661)
!865 = !DILocation(line: 475, column: 20, scope: !661, atomGroup: 91, atomRank: 2)
!866 = !DILocation(line: 475, column: 20, scope: !661, atomGroup: 91, atomRank: 1)
!867 = !DILocation(line: 476, column: 9, scope: !661, atomGroup: 92, atomRank: 1)
!868 = !DILocation(line: 478, column: 34, scope: !869)
!869 = distinct !DILexicalBlock(scope: !661, file: !13, line: 478, column: 13)
!870 = !DILocation(line: 478, column: 52, scope: !869)
!871 = !DILocation(line: 478, column: 13, scope: !869)
!872 = !DILocation(line: 478, column: 60, scope: !869, atomGroup: 93, atomRank: 2)
!873 = !DILocation(line: 478, column: 60, scope: !869, atomGroup: 93, atomRank: 1)
!874 = !DILocation(line: 478, column: 103, scope: !875)
!875 = distinct !DILexicalBlock(scope: !661, file: !13, line: 478, column: 85)
!876 = !DILocation(line: 478, column: 110, scope: !875, atomGroup: 95, atomRank: 2)
!877 = !DILocation(line: 478, column: 110, scope: !875, atomGroup: 95, atomRank: 1)
!878 = !DILocation(line: 479, column: 19, scope: !879)
!879 = distinct !DILexicalBlock(scope: !661, file: !13, line: 479, column: 13)
!880 = !DILocation(line: 479, column: 28, scope: !879, atomGroup: 97, atomRank: 2)
!881 = !DILocation(line: 479, column: 28, scope: !879, atomGroup: 97, atomRank: 1)
!882 = !DILocation(line: 480, column: 24, scope: !883)
!883 = distinct !DILexicalBlock(scope: !879, file: !13, line: 479, column: 57)
!884 = !DILocation(line: 480, column: 24, scope: !883, atomGroup: 98, atomRank: 2)
!885 = !DILocation(line: 480, column: 24, scope: !883, atomGroup: 98, atomRank: 1)
!886 = !DILocation(line: 481, column: 13, scope: !883, atomGroup: 99, atomRank: 1)
!887 = !DILocation(line: 483, column: 21, scope: !661, atomGroup: 100, atomRank: 1)
!888 = !DILocation(line: 484, column: 9, scope: !661, atomGroup: 101, atomRank: 1)
!889 = !DILocation(line: 486, column: 48, scope: !661)
!890 = !DILocation(line: 486, column: 66, scope: !661)
!891 = !DILocation(line: 486, column: 34, scope: !661, atomGroup: 102, atomRank: 2)
!892 = !DILocation(line: 486, column: 27, scope: !661)
!893 = !DILocation(line: 486, column: 31, scope: !661, atomGroup: 102, atomRank: 1)
!894 = !DILocation(line: 486, column: 104, scope: !895, atomGroup: 103, atomRank: 2)
!895 = distinct !DILexicalBlock(scope: !661, file: !13, line: 486, column: 82)
!896 = !DILocation(line: 486, column: 104, scope: !895, atomGroup: 103, atomRank: 1)
!897 = !DILocation(line: 487, column: 20, scope: !661)
!898 = !DILocation(line: 487, column: 20, scope: !661, atomGroup: 105, atomRank: 2)
!899 = !DILocation(line: 487, column: 20, scope: !661, atomGroup: 105, atomRank: 1)
!900 = !DILocation(line: 488, column: 9, scope: !661, atomGroup: 106, atomRank: 1)
!901 = !DILocation(line: 490, column: 34, scope: !902)
!902 = distinct !DILexicalBlock(scope: !661, file: !13, line: 490, column: 13)
!903 = !DILocation(line: 490, column: 52, scope: !902)
!904 = !DILocation(line: 490, column: 13, scope: !902)
!905 = !DILocation(line: 490, column: 60, scope: !902, atomGroup: 107, atomRank: 2)
!906 = !DILocation(line: 490, column: 60, scope: !902, atomGroup: 107, atomRank: 1)
!907 = !DILocation(line: 490, column: 103, scope: !908)
!908 = distinct !DILexicalBlock(scope: !661, file: !13, line: 490, column: 85)
!909 = !DILocation(line: 490, column: 110, scope: !908, atomGroup: 109, atomRank: 2)
!910 = !DILocation(line: 490, column: 110, scope: !908, atomGroup: 109, atomRank: 1)
!911 = !DILocation(line: 491, column: 20, scope: !661)
!912 = !DILocation(line: 491, column: 20, scope: !661, atomGroup: 111, atomRank: 2)
!913 = !DILocation(line: 491, column: 20, scope: !661, atomGroup: 111, atomRank: 1)
!914 = !DILocation(line: 492, column: 9, scope: !661, atomGroup: 112, atomRank: 1)
!915 = !DILocation(line: 494, column: 48, scope: !661)
!916 = !DILocation(line: 494, column: 66, scope: !661)
!917 = !DILocation(line: 494, column: 76, scope: !661)
!918 = !DILocation(line: 494, column: 70, scope: !661)
!919 = !DILocation(line: 494, column: 88, scope: !661)
!920 = !DILocation(line: 494, column: 34, scope: !661, atomGroup: 113, atomRank: 2)
!921 = !DILocation(line: 494, column: 27, scope: !661)
!922 = !DILocation(line: 494, column: 31, scope: !661, atomGroup: 113, atomRank: 1)
!923 = !DILocation(line: 494, column: 126, scope: !924, atomGroup: 114, atomRank: 2)
!924 = distinct !DILexicalBlock(scope: !661, file: !13, line: 494, column: 104)
!925 = !DILocation(line: 494, column: 126, scope: !924, atomGroup: 114, atomRank: 1)
!926 = !DILocation(line: 495, column: 20, scope: !661)
!927 = !DILocation(line: 495, column: 20, scope: !661, atomGroup: 116, atomRank: 2)
!928 = !DILocation(line: 495, column: 20, scope: !661, atomGroup: 116, atomRank: 1)
!929 = !DILocation(line: 496, column: 9, scope: !661, atomGroup: 117, atomRank: 1)
!930 = !DILocation(line: 498, column: 34, scope: !931)
!931 = distinct !DILexicalBlock(scope: !661, file: !13, line: 498, column: 13)
!932 = !DILocation(line: 498, column: 52, scope: !931)
!933 = !DILocation(line: 498, column: 13, scope: !931)
!934 = !DILocation(line: 498, column: 60, scope: !931, atomGroup: 118, atomRank: 2)
!935 = !DILocation(line: 498, column: 60, scope: !931, atomGroup: 118, atomRank: 1)
!936 = !DILocation(line: 498, column: 103, scope: !937)
!937 = distinct !DILexicalBlock(scope: !661, file: !13, line: 498, column: 85)
!938 = !DILocation(line: 498, column: 110, scope: !937, atomGroup: 120, atomRank: 2)
!939 = !DILocation(line: 498, column: 110, scope: !937, atomGroup: 120, atomRank: 1)
!940 = !DILocation(line: 499, column: 20, scope: !661)
!941 = !DILocation(line: 499, column: 20, scope: !661, atomGroup: 122, atomRank: 2)
!942 = !DILocation(line: 499, column: 20, scope: !661, atomGroup: 122, atomRank: 1)
!943 = !DILocation(line: 500, column: 9, scope: !661, atomGroup: 123, atomRank: 1)
!944 = !DILocation(line: 502, column: 48, scope: !661)
!945 = !DILocation(line: 502, column: 66, scope: !661)
!946 = !DILocation(line: 502, column: 34, scope: !661, atomGroup: 124, atomRank: 2)
!947 = !DILocation(line: 502, column: 27, scope: !661)
!948 = !DILocation(line: 502, column: 31, scope: !661, atomGroup: 124, atomRank: 1)
!949 = !DILocation(line: 502, column: 98, scope: !950, atomGroup: 125, atomRank: 2)
!950 = distinct !DILexicalBlock(scope: !661, file: !13, line: 502, column: 76)
!951 = !DILocation(line: 502, column: 98, scope: !950, atomGroup: 125, atomRank: 1)
!952 = !DILocation(line: 503, column: 20, scope: !661)
!953 = !DILocation(line: 503, column: 20, scope: !661, atomGroup: 127, atomRank: 2)
!954 = !DILocation(line: 503, column: 20, scope: !661, atomGroup: 127, atomRank: 1)
!955 = !DILocation(line: 504, column: 9, scope: !661, atomGroup: 128, atomRank: 1)
!956 = !DILocation(line: 506, column: 34, scope: !957)
!957 = distinct !DILexicalBlock(scope: !661, file: !13, line: 506, column: 13)
!958 = !DILocation(line: 506, column: 52, scope: !957)
!959 = !DILocation(line: 506, column: 13, scope: !957)
!960 = !DILocation(line: 506, column: 60, scope: !957, atomGroup: 129, atomRank: 2)
!961 = !DILocation(line: 506, column: 60, scope: !957, atomGroup: 129, atomRank: 1)
!962 = !DILocation(line: 506, column: 103, scope: !963)
!963 = distinct !DILexicalBlock(scope: !661, file: !13, line: 506, column: 85)
!964 = !DILocation(line: 506, column: 110, scope: !963, atomGroup: 131, atomRank: 2)
!965 = !DILocation(line: 506, column: 110, scope: !963, atomGroup: 131, atomRank: 1)
!966 = !DILocation(line: 507, column: 20, scope: !661)
!967 = !DILocation(line: 507, column: 20, scope: !661, atomGroup: 133, atomRank: 2)
!968 = !DILocation(line: 507, column: 20, scope: !661, atomGroup: 133, atomRank: 1)
!969 = !DILocation(line: 508, column: 9, scope: !661, atomGroup: 134, atomRank: 1)
!970 = !DILocation(line: 510, column: 21, scope: !661, atomGroup: 135, atomRank: 1)
!971 = !DILocation(line: 511, column: 20, scope: !661, atomGroup: 136, atomRank: 1)
!972 = !DILocation(line: 512, column: 9, scope: !661, atomGroup: 137, atomRank: 1)
!973 = !DILocation(line: 0, scope: !661)
!974 = !DILocation(line: 514, column: 1, scope: !639, atomGroup: 138, atomRank: 1)
!975 = !DISubprogram(name: "func_002A2078", scope: !13, file: !13, line: 36, type: !976, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!976 = !DISubroutineType(types: !977)
!977 = !{!14, !14, !14, !14}
!978 = distinct !DISubprogram(name: "McCard_ReadFile", scope: !13, file: !13, line: 520, type: !640, scopeLine: 520, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !979, keyInstructions: true)
!979 = !{!980, !981, !982, !983, !984}
!980 = !DILocalVariable(name: "port", arg: 1, scope: !978, file: !13, line: 520, type: !14)
!981 = !DILocalVariable(name: "buf", arg: 2, scope: !978, file: !13, line: 520, type: !5)
!982 = !DILocalVariable(name: "size", arg: 3, scope: !978, file: !13, line: 520, type: !14)
!983 = !DILocalVariable(name: "file", arg: 4, scope: !978, file: !13, line: 520, type: !308)
!984 = !DILocalVariable(name: "ret", scope: !978, file: !13, line: 521, type: !14)
!985 = !DILocation(line: 0, scope: !978)
!986 = !DILocation(line: 523, column: 9, scope: !987)
!987 = distinct !DILexicalBlock(scope: !978, file: !13, line: 523, column: 9)
!988 = !DILocation(line: 523, column: 20, scope: !987, atomGroup: 1, atomRank: 2)
!989 = !DILocation(line: 523, column: 20, scope: !987, atomGroup: 1, atomRank: 1)
!990 = !DILocation(line: 523, column: 54, scope: !991, atomGroup: 3, atomRank: 2)
!991 = distinct !DILexicalBlock(scope: !987, file: !13, line: 523, column: 26)
!992 = !DILocation(line: 523, column: 42, scope: !991, atomGroup: 3, atomRank: 1)
!993 = !DILocation(line: 523, column: 40, scope: !991, atomGroup: 2, atomRank: 1)
!994 = !DILocation(line: 523, column: 82, scope: !991)
!995 = !DILocation(line: 524, column: 13, scope: !978, atomGroup: 4, atomRank: 2)
!996 = !DILocation(line: 524, column: 5, scope: !978, atomGroup: 4, atomRank: 1)
!997 = !DILocation(line: 526, column: 9, scope: !998)
!998 = distinct !DILexicalBlock(scope: !978, file: !13, line: 524, column: 26)
!999 = !DILocation(line: 526, column: 33, scope: !998, atomGroup: 5, atomRank: 1)
!1000 = !DILocation(line: 527, column: 27, scope: !998)
!1001 = !DILocation(line: 527, column: 34, scope: !998, atomGroup: 6, atomRank: 1)
!1002 = !DILocation(line: 528, column: 20, scope: !998, atomGroup: 7, atomRank: 1)
!1003 = !DILocation(line: 529, column: 44, scope: !998)
!1004 = !DILocation(line: 529, column: 15, scope: !998, atomGroup: 8, atomRank: 2)
!1005 = !DILocation(line: 530, column: 27, scope: !998)
!1006 = !DILocation(line: 530, column: 31, scope: !998, atomGroup: 9, atomRank: 1)
!1007 = !DILocation(line: 531, column: 17, scope: !1008, atomGroup: 10, atomRank: 2)
!1008 = distinct !DILexicalBlock(scope: !998, file: !13, line: 531, column: 13)
!1009 = !DILocation(line: 531, column: 17, scope: !1008, atomGroup: 10, atomRank: 1)
!1010 = !DILocation(line: 532, column: 21, scope: !1011, atomGroup: 11, atomRank: 2)
!1011 = distinct !DILexicalBlock(scope: !1012, file: !13, line: 532, column: 17)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !13, line: 531, column: 22)
!1013 = !DILocation(line: 532, column: 21, scope: !1011, atomGroup: 11, atomRank: 1)
!1014 = !DILocation(line: 533, column: 17, scope: !1015)
!1015 = distinct !DILexicalBlock(scope: !1011, file: !13, line: 532, column: 30)
!1016 = !DILocation(line: 534, column: 13, scope: !1015)
!1017 = !DILocation(line: 537, column: 20, scope: !998)
!1018 = !DILocation(line: 537, column: 20, scope: !998, atomGroup: 13, atomRank: 2)
!1019 = !DILocation(line: 537, column: 20, scope: !998, atomGroup: 13, atomRank: 1)
!1020 = !DILocation(line: 538, column: 9, scope: !998, atomGroup: 14, atomRank: 1)
!1021 = !DILocation(line: 540, column: 34, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !998, file: !13, line: 540, column: 13)
!1023 = !DILocation(line: 540, column: 52, scope: !1022)
!1024 = !DILocation(line: 540, column: 13, scope: !1022)
!1025 = !DILocation(line: 540, column: 60, scope: !1022, atomGroup: 15, atomRank: 2)
!1026 = !DILocation(line: 540, column: 60, scope: !1022, atomGroup: 15, atomRank: 1)
!1027 = !DILocation(line: 541, column: 31, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !998, file: !13, line: 541, column: 13)
!1029 = !DILocation(line: 541, column: 38, scope: !1028, atomGroup: 17, atomRank: 2)
!1030 = !DILocation(line: 541, column: 38, scope: !1028, atomGroup: 17, atomRank: 1)
!1031 = !DILocation(line: 542, column: 25, scope: !1032, atomGroup: 18, atomRank: 1)
!1032 = distinct !DILexicalBlock(scope: !1028, file: !13, line: 541, column: 43)
!1033 = !DILocation(line: 543, column: 13, scope: !1032, atomGroup: 19, atomRank: 1)
!1034 = !DILocation(line: 545, column: 27, scope: !998)
!1035 = !DILocation(line: 545, column: 30, scope: !998, atomGroup: 20, atomRank: 1)
!1036 = !DILocation(line: 546, column: 20, scope: !998)
!1037 = !DILocation(line: 546, column: 20, scope: !998, atomGroup: 21, atomRank: 2)
!1038 = !DILocation(line: 546, column: 20, scope: !998, atomGroup: 21, atomRank: 1)
!1039 = !DILocation(line: 547, column: 9, scope: !998, atomGroup: 22, atomRank: 1)
!1040 = !DILocation(line: 549, column: 48, scope: !998)
!1041 = !DILocation(line: 549, column: 66, scope: !998)
!1042 = !DILocation(line: 549, column: 34, scope: !998, atomGroup: 23, atomRank: 2)
!1043 = !DILocation(line: 549, column: 27, scope: !998)
!1044 = !DILocation(line: 549, column: 31, scope: !998, atomGroup: 23, atomRank: 1)
!1045 = !DILocation(line: 549, column: 109, scope: !1046, atomGroup: 24, atomRank: 2)
!1046 = distinct !DILexicalBlock(scope: !998, file: !13, line: 549, column: 87)
!1047 = !DILocation(line: 549, column: 109, scope: !1046, atomGroup: 24, atomRank: 1)
!1048 = !DILocation(line: 550, column: 20, scope: !998)
!1049 = !DILocation(line: 550, column: 20, scope: !998, atomGroup: 26, atomRank: 2)
!1050 = !DILocation(line: 550, column: 20, scope: !998, atomGroup: 26, atomRank: 1)
!1051 = !DILocation(line: 551, column: 9, scope: !998, atomGroup: 27, atomRank: 1)
!1052 = !DILocation(line: 553, column: 34, scope: !1053)
!1053 = distinct !DILexicalBlock(scope: !998, file: !13, line: 553, column: 13)
!1054 = !DILocation(line: 553, column: 52, scope: !1053)
!1055 = !DILocation(line: 553, column: 13, scope: !1053)
!1056 = !DILocation(line: 553, column: 60, scope: !1053, atomGroup: 28, atomRank: 2)
!1057 = !DILocation(line: 553, column: 60, scope: !1053, atomGroup: 28, atomRank: 1)
!1058 = !DILocation(line: 554, column: 31, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !998, file: !13, line: 554, column: 13)
!1060 = !DILocation(line: 554, column: 38, scope: !1059, atomGroup: 30, atomRank: 2)
!1061 = !DILocation(line: 554, column: 38, scope: !1059, atomGroup: 30, atomRank: 1)
!1062 = !DILocation(line: 555, column: 25, scope: !1063, atomGroup: 31, atomRank: 1)
!1063 = distinct !DILexicalBlock(scope: !1059, file: !13, line: 554, column: 43)
!1064 = !DILocation(line: 556, column: 13, scope: !1063, atomGroup: 32, atomRank: 1)
!1065 = !DILocation(line: 558, column: 38, scope: !1066, atomGroup: 33, atomRank: 2)
!1066 = distinct !DILexicalBlock(scope: !998, file: !13, line: 558, column: 13)
!1067 = !DILocation(line: 0, scope: !1066)
!1068 = !DILocation(line: 563, column: 20, scope: !998)
!1069 = !DILocation(line: 563, column: 20, scope: !998, atomGroup: 36, atomRank: 2)
!1070 = !DILocation(line: 563, column: 20, scope: !998, atomGroup: 36, atomRank: 1)
!1071 = !DILocation(line: 564, column: 9, scope: !998, atomGroup: 37, atomRank: 1)
!1072 = !DILocation(line: 566, column: 48, scope: !998)
!1073 = !DILocation(line: 566, column: 66, scope: !998)
!1074 = !DILocation(line: 566, column: 34, scope: !998, atomGroup: 38, atomRank: 2)
!1075 = !DILocation(line: 566, column: 27, scope: !998)
!1076 = !DILocation(line: 566, column: 31, scope: !998, atomGroup: 38, atomRank: 1)
!1077 = !DILocation(line: 566, column: 98, scope: !1078, atomGroup: 39, atomRank: 2)
!1078 = distinct !DILexicalBlock(scope: !998, file: !13, line: 566, column: 76)
!1079 = !DILocation(line: 566, column: 98, scope: !1078, atomGroup: 39, atomRank: 1)
!1080 = !DILocation(line: 567, column: 20, scope: !998)
!1081 = !DILocation(line: 567, column: 20, scope: !998, atomGroup: 41, atomRank: 2)
!1082 = !DILocation(line: 567, column: 20, scope: !998, atomGroup: 41, atomRank: 1)
!1083 = !DILocation(line: 568, column: 9, scope: !998, atomGroup: 42, atomRank: 1)
!1084 = !DILocation(line: 570, column: 34, scope: !1085)
!1085 = distinct !DILexicalBlock(scope: !998, file: !13, line: 570, column: 13)
!1086 = !DILocation(line: 570, column: 52, scope: !1085)
!1087 = !DILocation(line: 570, column: 13, scope: !1085)
!1088 = !DILocation(line: 570, column: 60, scope: !1085, atomGroup: 43, atomRank: 2)
!1089 = !DILocation(line: 570, column: 60, scope: !1085, atomGroup: 43, atomRank: 1)
!1090 = !DILocation(line: 571, column: 31, scope: !1091)
!1091 = distinct !DILexicalBlock(scope: !998, file: !13, line: 571, column: 13)
!1092 = !DILocation(line: 571, column: 38, scope: !1091, atomGroup: 45, atomRank: 2)
!1093 = !DILocation(line: 571, column: 38, scope: !1091, atomGroup: 45, atomRank: 1)
!1094 = !DILocation(line: 572, column: 25, scope: !1095, atomGroup: 46, atomRank: 1)
!1095 = distinct !DILexicalBlock(scope: !1091, file: !13, line: 571, column: 43)
!1096 = !DILocation(line: 573, column: 13, scope: !1095, atomGroup: 47, atomRank: 1)
!1097 = !DILocation(line: 575, column: 20, scope: !998)
!1098 = !DILocation(line: 575, column: 20, scope: !998, atomGroup: 48, atomRank: 2)
!1099 = !DILocation(line: 575, column: 20, scope: !998, atomGroup: 48, atomRank: 1)
!1100 = !DILocation(line: 576, column: 9, scope: !998, atomGroup: 49, atomRank: 1)
!1101 = !DILocation(line: 0, scope: !998)
!1102 = !DILocation(line: 580, column: 1, scope: !978, atomGroup: 51, atomRank: 1)
!1103 = !DISubprogram(name: "func_002A2208", scope: !13, file: !13, line: 37, type: !636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1104 = distinct !DISubprogram(name: "McCard_LoadFile", scope: !13, file: !13, line: 586, type: !306, scopeLine: 586, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1105, keyInstructions: true)
!1105 = !{!1106, !1107, !1108}
!1106 = !DILocalVariable(name: "port", arg: 1, scope: !1104, file: !13, line: 586, type: !14)
!1107 = !DILocalVariable(name: "file", arg: 2, scope: !1104, file: !13, line: 586, type: !308)
!1108 = !DILocalVariable(name: "ret", scope: !1104, file: !13, line: 587, type: !14)
!1109 = !DILocation(line: 0, scope: !1104)
!1110 = !DILocation(line: 589, column: 9, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !1104, file: !13, line: 589, column: 9)
!1112 = !DILocation(line: 589, column: 20, scope: !1111, atomGroup: 1, atomRank: 2)
!1113 = !DILocation(line: 589, column: 20, scope: !1111, atomGroup: 1, atomRank: 1)
!1114 = !DILocation(line: 589, column: 54, scope: !1115, atomGroup: 3, atomRank: 2)
!1115 = distinct !DILexicalBlock(scope: !1111, file: !13, line: 589, column: 26)
!1116 = !DILocation(line: 589, column: 42, scope: !1115, atomGroup: 3, atomRank: 1)
!1117 = !DILocation(line: 589, column: 40, scope: !1115, atomGroup: 2, atomRank: 1)
!1118 = !DILocation(line: 589, column: 82, scope: !1115)
!1119 = !DILocation(line: 590, column: 13, scope: !1104, atomGroup: 4, atomRank: 2)
!1120 = !DILocation(line: 590, column: 5, scope: !1104, atomGroup: 4, atomRank: 1)
!1121 = !DILocation(line: 592, column: 9, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1104, file: !13, line: 590, column: 26)
!1123 = !DILocation(line: 592, column: 27, scope: !1122)
!1124 = !DILocation(line: 592, column: 31, scope: !1122, atomGroup: 5, atomRank: 1)
!1125 = !DILocation(line: 593, column: 33, scope: !1122, atomGroup: 6, atomRank: 1)
!1126 = !DILocation(line: 594, column: 27, scope: !1122)
!1127 = !DILocation(line: 594, column: 34, scope: !1122, atomGroup: 7, atomRank: 1)
!1128 = !DILocation(line: 595, column: 20, scope: !1122, atomGroup: 8, atomRank: 1)
!1129 = !DILocation(line: 596, column: 44, scope: !1122)
!1130 = !DILocation(line: 596, column: 15, scope: !1122, atomGroup: 9, atomRank: 2)
!1131 = !DILocation(line: 597, column: 27, scope: !1122)
!1132 = !DILocation(line: 597, column: 31, scope: !1122, atomGroup: 10, atomRank: 1)
!1133 = !DILocation(line: 598, column: 17, scope: !1134, atomGroup: 11, atomRank: 2)
!1134 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 598, column: 13)
!1135 = !DILocation(line: 598, column: 17, scope: !1134, atomGroup: 11, atomRank: 1)
!1136 = !DILocation(line: 599, column: 21, scope: !1137, atomGroup: 12, atomRank: 2)
!1137 = distinct !DILexicalBlock(scope: !1138, file: !13, line: 599, column: 17)
!1138 = distinct !DILexicalBlock(scope: !1134, file: !13, line: 598, column: 22)
!1139 = !DILocation(line: 599, column: 21, scope: !1137, atomGroup: 12, atomRank: 1)
!1140 = !DILocation(line: 600, column: 17, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1137, file: !13, line: 599, column: 30)
!1142 = !DILocation(line: 601, column: 13, scope: !1141)
!1143 = !DILocation(line: 604, column: 20, scope: !1122)
!1144 = !DILocation(line: 604, column: 20, scope: !1122, atomGroup: 14, atomRank: 2)
!1145 = !DILocation(line: 604, column: 20, scope: !1122, atomGroup: 14, atomRank: 1)
!1146 = !DILocation(line: 605, column: 9, scope: !1122, atomGroup: 15, atomRank: 1)
!1147 = !DILocation(line: 607, column: 34, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 607, column: 13)
!1149 = !DILocation(line: 607, column: 52, scope: !1148)
!1150 = !DILocation(line: 607, column: 13, scope: !1148)
!1151 = !DILocation(line: 607, column: 60, scope: !1148, atomGroup: 16, atomRank: 2)
!1152 = !DILocation(line: 607, column: 60, scope: !1148, atomGroup: 16, atomRank: 1)
!1153 = !DILocation(line: 607, column: 103, scope: !1154)
!1154 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 607, column: 85)
!1155 = !DILocation(line: 607, column: 110, scope: !1154, atomGroup: 18, atomRank: 2)
!1156 = !DILocation(line: 607, column: 110, scope: !1154, atomGroup: 18, atomRank: 1)
!1157 = !DILocation(line: 608, column: 27, scope: !1122)
!1158 = !DILocation(line: 608, column: 30, scope: !1122, atomGroup: 20, atomRank: 1)
!1159 = !DILocation(line: 609, column: 20, scope: !1122)
!1160 = !DILocation(line: 609, column: 20, scope: !1122, atomGroup: 21, atomRank: 2)
!1161 = !DILocation(line: 609, column: 20, scope: !1122, atomGroup: 21, atomRank: 1)
!1162 = !DILocation(line: 610, column: 9, scope: !1122, atomGroup: 22, atomRank: 1)
!1163 = !DILocation(line: 612, column: 48, scope: !1122)
!1164 = !DILocation(line: 612, column: 66, scope: !1122)
!1165 = !DILocation(line: 612, column: 34, scope: !1122, atomGroup: 23, atomRank: 2)
!1166 = !DILocation(line: 612, column: 27, scope: !1122)
!1167 = !DILocation(line: 612, column: 31, scope: !1122, atomGroup: 23, atomRank: 1)
!1168 = !DILocation(line: 612, column: 104, scope: !1169, atomGroup: 24, atomRank: 2)
!1169 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 612, column: 82)
!1170 = !DILocation(line: 612, column: 104, scope: !1169, atomGroup: 24, atomRank: 1)
!1171 = !DILocation(line: 613, column: 20, scope: !1122)
!1172 = !DILocation(line: 613, column: 20, scope: !1122, atomGroup: 26, atomRank: 2)
!1173 = !DILocation(line: 613, column: 20, scope: !1122, atomGroup: 26, atomRank: 1)
!1174 = !DILocation(line: 614, column: 9, scope: !1122, atomGroup: 27, atomRank: 1)
!1175 = !DILocation(line: 616, column: 34, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 616, column: 13)
!1177 = !DILocation(line: 616, column: 52, scope: !1176)
!1178 = !DILocation(line: 616, column: 13, scope: !1176)
!1179 = !DILocation(line: 616, column: 60, scope: !1176, atomGroup: 28, atomRank: 2)
!1180 = !DILocation(line: 616, column: 60, scope: !1176, atomGroup: 28, atomRank: 1)
!1181 = !DILocation(line: 616, column: 103, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 616, column: 85)
!1183 = !DILocation(line: 616, column: 110, scope: !1182, atomGroup: 30, atomRank: 2)
!1184 = !DILocation(line: 616, column: 110, scope: !1182, atomGroup: 30, atomRank: 1)
!1185 = !DILocation(line: 617, column: 27, scope: !1122)
!1186 = !DILocation(line: 617, column: 32, scope: !1122, atomGroup: 32, atomRank: 1)
!1187 = !DILocation(line: 618, column: 20, scope: !1122)
!1188 = !DILocation(line: 618, column: 20, scope: !1122, atomGroup: 33, atomRank: 2)
!1189 = !DILocation(line: 618, column: 20, scope: !1122, atomGroup: 33, atomRank: 1)
!1190 = !DILocation(line: 619, column: 9, scope: !1122, atomGroup: 34, atomRank: 1)
!1191 = !DILocation(line: 621, column: 48, scope: !1122)
!1192 = !DILocation(line: 621, column: 66, scope: !1122)
!1193 = !DILocation(line: 621, column: 34, scope: !1122, atomGroup: 35, atomRank: 2)
!1194 = !DILocation(line: 621, column: 27, scope: !1122)
!1195 = !DILocation(line: 621, column: 31, scope: !1122, atomGroup: 35, atomRank: 1)
!1196 = !DILocation(line: 621, column: 104, scope: !1197, atomGroup: 36, atomRank: 2)
!1197 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 621, column: 82)
!1198 = !DILocation(line: 621, column: 104, scope: !1197, atomGroup: 36, atomRank: 1)
!1199 = !DILocation(line: 622, column: 20, scope: !1122)
!1200 = !DILocation(line: 622, column: 20, scope: !1122, atomGroup: 38, atomRank: 2)
!1201 = !DILocation(line: 622, column: 20, scope: !1122, atomGroup: 38, atomRank: 1)
!1202 = !DILocation(line: 623, column: 9, scope: !1122, atomGroup: 39, atomRank: 1)
!1203 = !DILocation(line: 625, column: 34, scope: !1204)
!1204 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 625, column: 13)
!1205 = !DILocation(line: 625, column: 52, scope: !1204)
!1206 = !DILocation(line: 625, column: 13, scope: !1204)
!1207 = !DILocation(line: 625, column: 60, scope: !1204, atomGroup: 40, atomRank: 2)
!1208 = !DILocation(line: 625, column: 60, scope: !1204, atomGroup: 40, atomRank: 1)
!1209 = !DILocation(line: 625, column: 103, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 625, column: 85)
!1211 = !DILocation(line: 625, column: 110, scope: !1210, atomGroup: 42, atomRank: 2)
!1212 = !DILocation(line: 625, column: 110, scope: !1210, atomGroup: 42, atomRank: 1)
!1213 = !DILocation(line: 626, column: 20, scope: !1122)
!1214 = !DILocation(line: 626, column: 20, scope: !1122, atomGroup: 44, atomRank: 2)
!1215 = !DILocation(line: 626, column: 20, scope: !1122, atomGroup: 44, atomRank: 1)
!1216 = !DILocation(line: 627, column: 9, scope: !1122, atomGroup: 45, atomRank: 1)
!1217 = !DILocation(line: 629, column: 44, scope: !1122)
!1218 = !DILocation(line: 629, column: 62, scope: !1122)
!1219 = !DILocation(line: 629, column: 33, scope: !1122, atomGroup: 46, atomRank: 3)
!1220 = !DILocation(line: 629, column: 33, scope: !1122, atomGroup: 46, atomRank: 2)
!1221 = !DILocation(line: 629, column: 27, scope: !1122)
!1222 = !DILocation(line: 629, column: 31, scope: !1122, atomGroup: 46, atomRank: 1)
!1223 = !DILocation(line: 630, column: 66, scope: !1122)
!1224 = !DILocation(line: 630, column: 111, scope: !1122)
!1225 = !DILocation(line: 630, column: 34, scope: !1122, atomGroup: 47, atomRank: 2)
!1226 = !DILocation(line: 630, column: 27, scope: !1122)
!1227 = !DILocation(line: 630, column: 31, scope: !1122, atomGroup: 47, atomRank: 1)
!1228 = !DILocation(line: 630, column: 145, scope: !1229, atomGroup: 48, atomRank: 2)
!1229 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 630, column: 123)
!1230 = !DILocation(line: 630, column: 145, scope: !1229, atomGroup: 48, atomRank: 1)
!1231 = !DILocation(line: 631, column: 20, scope: !1122)
!1232 = !DILocation(line: 631, column: 20, scope: !1122, atomGroup: 50, atomRank: 2)
!1233 = !DILocation(line: 631, column: 20, scope: !1122, atomGroup: 50, atomRank: 1)
!1234 = !DILocation(line: 632, column: 9, scope: !1122, atomGroup: 51, atomRank: 1)
!1235 = !DILocation(line: 634, column: 34, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 634, column: 13)
!1237 = !DILocation(line: 634, column: 52, scope: !1236)
!1238 = !DILocation(line: 634, column: 13, scope: !1236)
!1239 = !DILocation(line: 634, column: 60, scope: !1236, atomGroup: 52, atomRank: 2)
!1240 = !DILocation(line: 634, column: 60, scope: !1236, atomGroup: 52, atomRank: 1)
!1241 = !DILocation(line: 634, column: 103, scope: !1242)
!1242 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 634, column: 85)
!1243 = !DILocation(line: 634, column: 110, scope: !1242, atomGroup: 54, atomRank: 2)
!1244 = !DILocation(line: 634, column: 110, scope: !1242, atomGroup: 54, atomRank: 1)
!1245 = !DILocation(line: 635, column: 59, scope: !1246)
!1246 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 635, column: 13)
!1247 = !DILocation(line: 635, column: 38, scope: !1246, atomGroup: 56, atomRank: 2)
!1248 = !DILocation(line: 635, column: 38, scope: !1246, atomGroup: 56, atomRank: 1)
!1249 = !DILocation(line: 636, column: 37, scope: !1250)
!1250 = distinct !DILexicalBlock(scope: !1246, file: !13, line: 635, column: 65)
!1251 = !DILocation(line: 636, column: 37, scope: !1250, atomGroup: 57, atomRank: 2)
!1252 = !DILocation(line: 636, column: 37, scope: !1250, atomGroup: 57, atomRank: 1)
!1253 = !DILocation(line: 637, column: 9, scope: !1250)
!1254 = !DILocation(line: 638, column: 20, scope: !1122)
!1255 = !DILocation(line: 638, column: 20, scope: !1122, atomGroup: 58, atomRank: 2)
!1256 = !DILocation(line: 638, column: 20, scope: !1122, atomGroup: 58, atomRank: 1)
!1257 = !DILocation(line: 639, column: 9, scope: !1122, atomGroup: 59, atomRank: 1)
!1258 = !DILocation(line: 641, column: 48, scope: !1122)
!1259 = !DILocation(line: 641, column: 66, scope: !1122)
!1260 = !DILocation(line: 641, column: 34, scope: !1122, atomGroup: 60, atomRank: 2)
!1261 = !DILocation(line: 641, column: 27, scope: !1122)
!1262 = !DILocation(line: 641, column: 31, scope: !1122, atomGroup: 60, atomRank: 1)
!1263 = !DILocation(line: 641, column: 98, scope: !1264, atomGroup: 61, atomRank: 2)
!1264 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 641, column: 76)
!1265 = !DILocation(line: 641, column: 98, scope: !1264, atomGroup: 61, atomRank: 1)
!1266 = !DILocation(line: 642, column: 20, scope: !1122)
!1267 = !DILocation(line: 642, column: 20, scope: !1122, atomGroup: 63, atomRank: 2)
!1268 = !DILocation(line: 642, column: 20, scope: !1122, atomGroup: 63, atomRank: 1)
!1269 = !DILocation(line: 643, column: 9, scope: !1122, atomGroup: 64, atomRank: 1)
!1270 = !DILocation(line: 645, column: 34, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 645, column: 13)
!1272 = !DILocation(line: 645, column: 52, scope: !1271)
!1273 = !DILocation(line: 645, column: 13, scope: !1271)
!1274 = !DILocation(line: 645, column: 60, scope: !1271, atomGroup: 65, atomRank: 2)
!1275 = !DILocation(line: 645, column: 60, scope: !1271, atomGroup: 65, atomRank: 1)
!1276 = !DILocation(line: 645, column: 103, scope: !1277)
!1277 = distinct !DILexicalBlock(scope: !1122, file: !13, line: 645, column: 85)
!1278 = !DILocation(line: 645, column: 110, scope: !1277, atomGroup: 67, atomRank: 2)
!1279 = !DILocation(line: 645, column: 110, scope: !1277, atomGroup: 67, atomRank: 1)
!1280 = !DILocation(line: 646, column: 20, scope: !1122)
!1281 = !DILocation(line: 646, column: 20, scope: !1122, atomGroup: 69, atomRank: 2)
!1282 = !DILocation(line: 646, column: 20, scope: !1122, atomGroup: 69, atomRank: 1)
!1283 = !DILocation(line: 647, column: 9, scope: !1122, atomGroup: 70, atomRank: 1)
!1284 = !DILocation(line: 0, scope: !1122)
!1285 = !DILocation(line: 651, column: 1, scope: !1104, atomGroup: 72, atomRank: 1)
!1286 = !DISubprogram(name: "Heap_Alloc", scope: !1287, file: !1287, line: 23, type: !1288, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1287 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!1288 = !DISubroutineType(types: !1289)
!1289 = !{!5, !14, !108, !14, !14}
!1290 = distinct !DISubprogram(name: "McCard_CheckFiles", scope: !13, file: !13, line: 660, type: !306, scopeLine: 660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1291, keyInstructions: true)
!1291 = !{!1292, !1293, !1294, !1295}
!1292 = !DILocalVariable(name: "port", arg: 1, scope: !1290, file: !13, line: 660, type: !14)
!1293 = !DILocalVariable(name: "file", arg: 2, scope: !1290, file: !13, line: 660, type: !308)
!1294 = !DILocalVariable(name: "ret", scope: !1290, file: !13, line: 661, type: !14)
!1295 = !DILocalVariable(name: "r", scope: !1290, file: !13, line: 662, type: !14)
!1296 = !DILocation(line: 0, scope: !1290)
!1297 = !DILocation(line: 664, column: 9, scope: !1298)
!1298 = distinct !DILexicalBlock(scope: !1290, file: !13, line: 664, column: 9)
!1299 = !DILocation(line: 664, column: 20, scope: !1298, atomGroup: 1, atomRank: 2)
!1300 = !DILocation(line: 664, column: 20, scope: !1298, atomGroup: 1, atomRank: 1)
!1301 = !DILocation(line: 664, column: 54, scope: !1302, atomGroup: 3, atomRank: 2)
!1302 = distinct !DILexicalBlock(scope: !1298, file: !13, line: 664, column: 26)
!1303 = !DILocation(line: 664, column: 42, scope: !1302, atomGroup: 3, atomRank: 1)
!1304 = !DILocation(line: 664, column: 40, scope: !1302, atomGroup: 2, atomRank: 1)
!1305 = !DILocation(line: 664, column: 82, scope: !1302)
!1306 = !DILocation(line: 665, column: 13, scope: !1290, atomGroup: 4, atomRank: 2)
!1307 = !DILocation(line: 665, column: 5, scope: !1290, atomGroup: 4, atomRank: 1)
!1308 = !DILocation(line: 667, column: 9, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !1290, file: !13, line: 665, column: 26)
!1310 = !DILocation(line: 667, column: 27, scope: !1309)
!1311 = !DILocation(line: 667, column: 34, scope: !1309, atomGroup: 5, atomRank: 1)
!1312 = !DILocation(line: 668, column: 20, scope: !1309, atomGroup: 6, atomRank: 1)
!1313 = !DILocation(line: 669, column: 44, scope: !1309)
!1314 = !DILocation(line: 669, column: 15, scope: !1309, atomGroup: 7, atomRank: 2)
!1315 = !DILocation(line: 670, column: 27, scope: !1309)
!1316 = !DILocation(line: 670, column: 31, scope: !1309, atomGroup: 8, atomRank: 1)
!1317 = !DILocation(line: 671, column: 17, scope: !1318, atomGroup: 9, atomRank: 2)
!1318 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 671, column: 13)
!1319 = !DILocation(line: 671, column: 17, scope: !1318, atomGroup: 9, atomRank: 1)
!1320 = !DILocation(line: 672, column: 21, scope: !1321, atomGroup: 10, atomRank: 2)
!1321 = distinct !DILexicalBlock(scope: !1322, file: !13, line: 672, column: 17)
!1322 = distinct !DILexicalBlock(scope: !1318, file: !13, line: 671, column: 22)
!1323 = !DILocation(line: 672, column: 21, scope: !1321, atomGroup: 10, atomRank: 1)
!1324 = !DILocation(line: 673, column: 17, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1321, file: !13, line: 672, column: 30)
!1326 = !DILocation(line: 674, column: 17, scope: !1325, atomGroup: 11, atomRank: 1)
!1327 = !DILocation(line: 678, column: 20, scope: !1309)
!1328 = !DILocation(line: 678, column: 20, scope: !1309, atomGroup: 13, atomRank: 2)
!1329 = !DILocation(line: 678, column: 20, scope: !1309, atomGroup: 13, atomRank: 1)
!1330 = !DILocation(line: 679, column: 9, scope: !1309, atomGroup: 14, atomRank: 1)
!1331 = !DILocation(line: 681, column: 34, scope: !1332)
!1332 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 681, column: 13)
!1333 = !DILocation(line: 681, column: 52, scope: !1332)
!1334 = !DILocation(line: 681, column: 13, scope: !1332)
!1335 = !DILocation(line: 681, column: 60, scope: !1332, atomGroup: 15, atomRank: 2)
!1336 = !DILocation(line: 681, column: 60, scope: !1332, atomGroup: 15, atomRank: 1)
!1337 = !DILocation(line: 684, column: 31, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 684, column: 13)
!1339 = !DILocation(line: 684, column: 38, scope: !1338, atomGroup: 17, atomRank: 2)
!1340 = !DILocation(line: 684, column: 38, scope: !1338, atomGroup: 17, atomRank: 1)
!1341 = !DILocation(line: 687, column: 27, scope: !1309)
!1342 = !DILocation(line: 687, column: 30, scope: !1309, atomGroup: 19, atomRank: 1)
!1343 = !DILocation(line: 688, column: 20, scope: !1309)
!1344 = !DILocation(line: 688, column: 20, scope: !1309, atomGroup: 20, atomRank: 2)
!1345 = !DILocation(line: 688, column: 20, scope: !1309, atomGroup: 20, atomRank: 1)
!1346 = !DILocation(line: 689, column: 9, scope: !1309, atomGroup: 21, atomRank: 1)
!1347 = !DILocation(line: 691, column: 48, scope: !1309)
!1348 = !DILocation(line: 691, column: 66, scope: !1309)
!1349 = !DILocation(line: 691, column: 34, scope: !1309, atomGroup: 22, atomRank: 2)
!1350 = !DILocation(line: 691, column: 27, scope: !1309)
!1351 = !DILocation(line: 691, column: 31, scope: !1309, atomGroup: 22, atomRank: 1)
!1352 = !DILocation(line: 691, column: 98, scope: !1353, atomGroup: 23, atomRank: 2)
!1353 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 691, column: 76)
!1354 = !DILocation(line: 691, column: 98, scope: !1353, atomGroup: 23, atomRank: 1)
!1355 = !DILocation(line: 692, column: 20, scope: !1309)
!1356 = !DILocation(line: 692, column: 20, scope: !1309, atomGroup: 25, atomRank: 2)
!1357 = !DILocation(line: 692, column: 20, scope: !1309, atomGroup: 25, atomRank: 1)
!1358 = !DILocation(line: 693, column: 9, scope: !1309, atomGroup: 26, atomRank: 1)
!1359 = !DILocation(line: 695, column: 34, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 695, column: 13)
!1361 = !DILocation(line: 695, column: 52, scope: !1360)
!1362 = !DILocation(line: 695, column: 13, scope: !1360)
!1363 = !DILocation(line: 695, column: 60, scope: !1360, atomGroup: 27, atomRank: 2)
!1364 = !DILocation(line: 695, column: 60, scope: !1360, atomGroup: 27, atomRank: 1)
!1365 = !DILocation(line: 695, column: 103, scope: !1366)
!1366 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 695, column: 85)
!1367 = !DILocation(line: 695, column: 110, scope: !1366, atomGroup: 29, atomRank: 2)
!1368 = !DILocation(line: 695, column: 110, scope: !1366, atomGroup: 29, atomRank: 1)
!1369 = !DILocation(line: 696, column: 20, scope: !1309)
!1370 = !DILocation(line: 696, column: 20, scope: !1309, atomGroup: 31, atomRank: 2)
!1371 = !DILocation(line: 696, column: 20, scope: !1309, atomGroup: 31, atomRank: 1)
!1372 = !DILocation(line: 697, column: 9, scope: !1309, atomGroup: 32, atomRank: 1)
!1373 = !DILocation(line: 699, column: 66, scope: !1309)
!1374 = !DILocation(line: 699, column: 37, scope: !1309, atomGroup: 33, atomRank: 2)
!1375 = !DILocation(line: 699, column: 9, scope: !1309)
!1376 = !DILocation(line: 699, column: 27, scope: !1309)
!1377 = !DILocation(line: 699, column: 31, scope: !1309, atomGroup: 33, atomRank: 1)
!1378 = !DILocation(line: 700, column: 15, scope: !1379, atomGroup: 35, atomRank: 2)
!1379 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 700, column: 13)
!1380 = !DILocation(line: 700, column: 15, scope: !1379, atomGroup: 35, atomRank: 1)
!1381 = !DILocation(line: 701, column: 19, scope: !1382, atomGroup: 36, atomRank: 2)
!1382 = distinct !DILexicalBlock(scope: !1383, file: !13, line: 701, column: 17)
!1383 = distinct !DILexicalBlock(scope: !1379, file: !13, line: 700, column: 20)
!1384 = !DILocation(line: 701, column: 19, scope: !1382, atomGroup: 36, atomRank: 1)
!1385 = !DILocation(line: 702, column: 17, scope: !1386)
!1386 = distinct !DILexicalBlock(scope: !1382, file: !13, line: 701, column: 28)
!1387 = !DILocation(line: 703, column: 17, scope: !1386, atomGroup: 37, atomRank: 1)
!1388 = !DILocation(line: 707, column: 20, scope: !1309)
!1389 = !DILocation(line: 707, column: 20, scope: !1309, atomGroup: 39, atomRank: 2)
!1390 = !DILocation(line: 707, column: 20, scope: !1309, atomGroup: 39, atomRank: 1)
!1391 = !DILocation(line: 708, column: 9, scope: !1309, atomGroup: 40, atomRank: 1)
!1392 = !DILocation(line: 710, column: 34, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 710, column: 13)
!1394 = !DILocation(line: 710, column: 52, scope: !1393)
!1395 = !DILocation(line: 710, column: 13, scope: !1393)
!1396 = !DILocation(line: 710, column: 60, scope: !1393, atomGroup: 41, atomRank: 2)
!1397 = !DILocation(line: 710, column: 60, scope: !1393, atomGroup: 41, atomRank: 1)
!1398 = !DILocation(line: 713, column: 31, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 713, column: 13)
!1400 = !DILocation(line: 713, column: 38, scope: !1399, atomGroup: 43, atomRank: 2)
!1401 = !DILocation(line: 713, column: 38, scope: !1399, atomGroup: 43, atomRank: 1)
!1402 = !DILocation(line: 716, column: 27, scope: !1309)
!1403 = !DILocation(line: 716, column: 30, scope: !1309, atomGroup: 45, atomRank: 1)
!1404 = !DILocation(line: 717, column: 20, scope: !1309)
!1405 = !DILocation(line: 717, column: 20, scope: !1309, atomGroup: 46, atomRank: 2)
!1406 = !DILocation(line: 717, column: 20, scope: !1309, atomGroup: 46, atomRank: 1)
!1407 = !DILocation(line: 718, column: 9, scope: !1309, atomGroup: 47, atomRank: 1)
!1408 = !DILocation(line: 720, column: 48, scope: !1309)
!1409 = !DILocation(line: 720, column: 66, scope: !1309)
!1410 = !DILocation(line: 720, column: 34, scope: !1309, atomGroup: 48, atomRank: 2)
!1411 = !DILocation(line: 720, column: 27, scope: !1309)
!1412 = !DILocation(line: 720, column: 31, scope: !1309, atomGroup: 48, atomRank: 1)
!1413 = !DILocation(line: 720, column: 98, scope: !1414, atomGroup: 49, atomRank: 2)
!1414 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 720, column: 76)
!1415 = !DILocation(line: 720, column: 98, scope: !1414, atomGroup: 49, atomRank: 1)
!1416 = !DILocation(line: 721, column: 20, scope: !1309)
!1417 = !DILocation(line: 721, column: 20, scope: !1309, atomGroup: 51, atomRank: 2)
!1418 = !DILocation(line: 721, column: 20, scope: !1309, atomGroup: 51, atomRank: 1)
!1419 = !DILocation(line: 722, column: 9, scope: !1309, atomGroup: 52, atomRank: 1)
!1420 = !DILocation(line: 724, column: 34, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 724, column: 13)
!1422 = !DILocation(line: 724, column: 52, scope: !1421)
!1423 = !DILocation(line: 724, column: 13, scope: !1421)
!1424 = !DILocation(line: 724, column: 60, scope: !1421, atomGroup: 53, atomRank: 2)
!1425 = !DILocation(line: 724, column: 60, scope: !1421, atomGroup: 53, atomRank: 1)
!1426 = !DILocation(line: 724, column: 103, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 724, column: 85)
!1428 = !DILocation(line: 724, column: 110, scope: !1427, atomGroup: 55, atomRank: 2)
!1429 = !DILocation(line: 724, column: 110, scope: !1427, atomGroup: 55, atomRank: 1)
!1430 = !DILocation(line: 725, column: 20, scope: !1309)
!1431 = !DILocation(line: 725, column: 20, scope: !1309, atomGroup: 57, atomRank: 2)
!1432 = !DILocation(line: 725, column: 20, scope: !1309, atomGroup: 57, atomRank: 1)
!1433 = !DILocation(line: 726, column: 9, scope: !1309, atomGroup: 58, atomRank: 1)
!1434 = !DILocation(line: 728, column: 42, scope: !1309)
!1435 = !DILocation(line: 728, column: 13, scope: !1309, atomGroup: 59, atomRank: 2)
!1436 = !DILocation(line: 729, column: 9, scope: !1309)
!1437 = !DILocation(line: 729, column: 27, scope: !1309)
!1438 = !DILocation(line: 729, column: 31, scope: !1309, atomGroup: 60, atomRank: 1)
!1439 = !DILocation(line: 730, column: 15, scope: !1440, atomGroup: 61, atomRank: 2)
!1440 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 730, column: 13)
!1441 = !DILocation(line: 730, column: 15, scope: !1440, atomGroup: 61, atomRank: 1)
!1442 = !DILocation(line: 731, column: 19, scope: !1443, atomGroup: 62, atomRank: 2)
!1443 = distinct !DILexicalBlock(scope: !1444, file: !13, line: 731, column: 17)
!1444 = distinct !DILexicalBlock(scope: !1440, file: !13, line: 730, column: 20)
!1445 = !DILocation(line: 731, column: 19, scope: !1443, atomGroup: 62, atomRank: 1)
!1446 = !DILocation(line: 732, column: 17, scope: !1447)
!1447 = distinct !DILexicalBlock(scope: !1443, file: !13, line: 731, column: 28)
!1448 = !DILocation(line: 733, column: 17, scope: !1447, atomGroup: 63, atomRank: 1)
!1449 = !DILocation(line: 737, column: 20, scope: !1309)
!1450 = !DILocation(line: 737, column: 20, scope: !1309, atomGroup: 65, atomRank: 2)
!1451 = !DILocation(line: 737, column: 20, scope: !1309, atomGroup: 65, atomRank: 1)
!1452 = !DILocation(line: 738, column: 9, scope: !1309, atomGroup: 66, atomRank: 1)
!1453 = !DILocation(line: 740, column: 34, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 740, column: 13)
!1455 = !DILocation(line: 740, column: 52, scope: !1454)
!1456 = !DILocation(line: 740, column: 13, scope: !1454)
!1457 = !DILocation(line: 740, column: 60, scope: !1454, atomGroup: 67, atomRank: 2)
!1458 = !DILocation(line: 740, column: 60, scope: !1454, atomGroup: 67, atomRank: 1)
!1459 = !DILocation(line: 743, column: 31, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 743, column: 13)
!1461 = !DILocation(line: 743, column: 38, scope: !1460, atomGroup: 69, atomRank: 2)
!1462 = !DILocation(line: 743, column: 38, scope: !1460, atomGroup: 69, atomRank: 1)
!1463 = !DILocation(line: 746, column: 27, scope: !1309)
!1464 = !DILocation(line: 746, column: 30, scope: !1309, atomGroup: 71, atomRank: 1)
!1465 = !DILocation(line: 747, column: 20, scope: !1309)
!1466 = !DILocation(line: 747, column: 20, scope: !1309, atomGroup: 72, atomRank: 2)
!1467 = !DILocation(line: 747, column: 20, scope: !1309, atomGroup: 72, atomRank: 1)
!1468 = !DILocation(line: 748, column: 9, scope: !1309, atomGroup: 73, atomRank: 1)
!1469 = !DILocation(line: 750, column: 48, scope: !1309)
!1470 = !DILocation(line: 750, column: 66, scope: !1309)
!1471 = !DILocation(line: 750, column: 34, scope: !1309, atomGroup: 74, atomRank: 2)
!1472 = !DILocation(line: 750, column: 27, scope: !1309)
!1473 = !DILocation(line: 750, column: 31, scope: !1309, atomGroup: 74, atomRank: 1)
!1474 = !DILocation(line: 750, column: 98, scope: !1475, atomGroup: 75, atomRank: 2)
!1475 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 750, column: 76)
!1476 = !DILocation(line: 750, column: 98, scope: !1475, atomGroup: 75, atomRank: 1)
!1477 = !DILocation(line: 751, column: 20, scope: !1309)
!1478 = !DILocation(line: 751, column: 20, scope: !1309, atomGroup: 77, atomRank: 2)
!1479 = !DILocation(line: 751, column: 20, scope: !1309, atomGroup: 77, atomRank: 1)
!1480 = !DILocation(line: 752, column: 9, scope: !1309, atomGroup: 78, atomRank: 1)
!1481 = !DILocation(line: 754, column: 34, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 754, column: 13)
!1483 = !DILocation(line: 754, column: 52, scope: !1482)
!1484 = !DILocation(line: 754, column: 13, scope: !1482)
!1485 = !DILocation(line: 754, column: 60, scope: !1482, atomGroup: 79, atomRank: 2)
!1486 = !DILocation(line: 754, column: 60, scope: !1482, atomGroup: 79, atomRank: 1)
!1487 = !DILocation(line: 754, column: 103, scope: !1488)
!1488 = distinct !DILexicalBlock(scope: !1309, file: !13, line: 754, column: 85)
!1489 = !DILocation(line: 754, column: 110, scope: !1488, atomGroup: 81, atomRank: 2)
!1490 = !DILocation(line: 754, column: 110, scope: !1488, atomGroup: 81, atomRank: 1)
!1491 = !DILocation(line: 755, column: 20, scope: !1309)
!1492 = !DILocation(line: 755, column: 20, scope: !1309, atomGroup: 83, atomRank: 2)
!1493 = !DILocation(line: 755, column: 20, scope: !1309, atomGroup: 83, atomRank: 1)
!1494 = !DILocation(line: 756, column: 9, scope: !1309, atomGroup: 84, atomRank: 1)
!1495 = !DILocation(line: 0, scope: !1309)
!1496 = !DILocation(line: 760, column: 1, scope: !1290, atomGroup: 86, atomRank: 1)
!1497 = distinct !DISubprogram(name: "McCardFile_SetNames", scope: !13, file: !13, line: 767, type: !1498, scopeLine: 767, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1500, keyInstructions: true)
!1498 = !DISubroutineType(types: !1499)
!1499 = !{null, !308, !621, !14, !14, !14}
!1500 = !{!1501, !1502, !1503, !1504, !1505}
!1501 = !DILocalVariable(name: "file", arg: 1, scope: !1497, file: !13, line: 767, type: !308)
!1502 = !DILocalVariable(name: "name", arg: 2, scope: !1497, file: !13, line: 767, type: !621)
!1503 = !DILocalVariable(name: "num", arg: 3, scope: !1497, file: !13, line: 767, type: !14)
!1504 = !DILocalVariable(name: "unused", arg: 4, scope: !1497, file: !13, line: 767, type: !14)
!1505 = !DILocalVariable(name: "replay", arg: 5, scope: !1497, file: !13, line: 767, type: !14)
!1506 = !DILocation(line: 0, scope: !1497)
!1507 = !DILocation(line: 768, column: 13, scope: !1508, atomGroup: 1, atomRank: 2)
!1508 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 768, column: 9)
!1509 = !DILocation(line: 0, scope: !1508)
!1510 = !DILocation(line: 768, column: 13, scope: !1508, atomGroup: 1, atomRank: 1)
!1511 = !DILocation(line: 770, column: 9, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1508, file: !13, line: 768, column: 19)
!1513 = !DILocation(line: 771, column: 5, scope: !1512)
!1514 = !DILocation(line: 773, column: 9, scope: !1515)
!1515 = distinct !DILexicalBlock(scope: !1508, file: !13, line: 771, column: 12)
!1516 = !DILocation(line: 775, column: 18, scope: !1497)
!1517 = !DILocation(line: 775, column: 5, scope: !1497)
!1518 = !DILocation(line: 776, column: 68, scope: !1497)
!1519 = !DILocation(line: 776, column: 5, scope: !1497)
!1520 = !DILocation(line: 777, column: 18, scope: !1497)
!1521 = !DILocation(line: 777, column: 5, scope: !1497)
!1522 = !DILocation(line: 778, column: 16, scope: !1523, atomGroup: 2, atomRank: 2)
!1523 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 778, column: 9)
!1524 = !DILocation(line: 783, column: 12, scope: !1497)
!1525 = !DILocation(line: 789, column: 12, scope: !1497)
!1526 = !DILocation(line: 0, scope: !1523)
!1527 = !DILocation(line: 783, column: 5, scope: !1497)
!1528 = !DILocation(line: 0, scope: !1529)
!1529 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 784, column: 9)
!1530 = !DILocation(line: 789, column: 5, scope: !1497)
!1531 = !DILocation(line: 0, scope: !1532)
!1532 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 790, column: 9)
!1533 = !DILocation(line: 795, column: 18, scope: !1497)
!1534 = !DILocation(line: 795, column: 5, scope: !1497)
!1535 = !DILocation(line: 796, column: 5, scope: !1497)
!1536 = !DILocation(line: 797, column: 18, scope: !1497)
!1537 = !DILocation(line: 797, column: 5, scope: !1497)
!1538 = !DILocation(line: 798, column: 16, scope: !1539, atomGroup: 5, atomRank: 1)
!1539 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 798, column: 9)
!1540 = !DILocation(line: 0, scope: !1539)
!1541 = !DILocation(line: 803, column: 12, scope: !1497)
!1542 = !DILocation(line: 803, column: 5, scope: !1497)
!1543 = !DILocation(line: 0, scope: !1544)
!1544 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 804, column: 9)
!1545 = !DILocation(line: 809, column: 12, scope: !1497)
!1546 = !DILocation(line: 809, column: 5, scope: !1497)
!1547 = !DILocation(line: 0, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1497, file: !13, line: 810, column: 9)
!1549 = !DILocation(line: 815, column: 1, scope: !1497, atomGroup: 8, atomRank: 1)
!1550 = !DISubprogram(name: "sprintf", scope: !13, file: !13, line: 30, type: !1551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1551 = !DISubroutineType(types: !1552)
!1552 = !{!14, !621, !628, null}
!1553 = distinct !DISubprogram(name: "McCard_IsFatalError", scope: !13, file: !13, line: 818, type: !94, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1554, keyInstructions: true)
!1554 = !{!1555}
!1555 = !DILocalVariable(name: "code", arg: 1, scope: !1553, file: !13, line: 818, type: !14)
!1556 = !DILocation(line: 0, scope: !1553)
!1557 = !DILocation(line: 819, column: 21, scope: !1558, atomGroup: 1, atomRank: 1)
!1558 = distinct !DILexicalBlock(scope: !1553, file: !13, line: 819, column: 9)
!1559 = !DILocation(line: 832, column: 1, scope: !1553, atomGroup: 14, atomRank: 1)
!1560 = distinct !DISubprogram(name: "McCard_ReadDir", scope: !13, file: !13, line: 835, type: !1561, scopeLine: 835, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1563, keyInstructions: true)
!1561 = !DISubroutineType(types: !1562)
!1562 = !{!14, !14, !14, !5}
!1563 = !{!1564, !1565, !1566, !1567}
!1564 = !DILocalVariable(name: "port", arg: 1, scope: !1560, file: !13, line: 835, type: !14)
!1565 = !DILocalVariable(name: "maxEntries", arg: 2, scope: !1560, file: !13, line: 835, type: !14)
!1566 = !DILocalVariable(name: "table", arg: 3, scope: !1560, file: !13, line: 835, type: !5)
!1567 = !DILocalVariable(name: "ret", scope: !1560, file: !13, line: 836, type: !14)
!1568 = !DILocation(line: 0, scope: !1560)
!1569 = !DILocation(line: 838, column: 9, scope: !1570)
!1570 = distinct !DILexicalBlock(scope: !1560, file: !13, line: 838, column: 9)
!1571 = !DILocation(line: 838, column: 20, scope: !1570, atomGroup: 1, atomRank: 2)
!1572 = !DILocation(line: 838, column: 20, scope: !1570, atomGroup: 1, atomRank: 1)
!1573 = !DILocation(line: 838, column: 54, scope: !1574, atomGroup: 3, atomRank: 2)
!1574 = distinct !DILexicalBlock(scope: !1570, file: !13, line: 838, column: 26)
!1575 = !DILocation(line: 838, column: 42, scope: !1574, atomGroup: 3, atomRank: 1)
!1576 = !DILocation(line: 838, column: 40, scope: !1574, atomGroup: 2, atomRank: 1)
!1577 = !DILocation(line: 838, column: 82, scope: !1574)
!1578 = !DILocation(line: 839, column: 13, scope: !1560, atomGroup: 4, atomRank: 2)
!1579 = !DILocation(line: 839, column: 5, scope: !1560, atomGroup: 4, atomRank: 1)
!1580 = !DILocation(line: 841, column: 9, scope: !1581)
!1581 = distinct !DILexicalBlock(scope: !1560, file: !13, line: 839, column: 26)
!1582 = !DILocation(line: 841, column: 27, scope: !1581)
!1583 = !DILocation(line: 841, column: 34, scope: !1581, atomGroup: 5, atomRank: 1)
!1584 = !DILocation(line: 842, column: 20, scope: !1581, atomGroup: 6, atomRank: 1)
!1585 = !DILocation(line: 843, column: 15, scope: !1581, atomGroup: 7, atomRank: 2)
!1586 = !DILocation(line: 844, column: 27, scope: !1581)
!1587 = !DILocation(line: 844, column: 31, scope: !1581, atomGroup: 8, atomRank: 1)
!1588 = !DILocation(line: 845, column: 17, scope: !1589, atomGroup: 9, atomRank: 2)
!1589 = distinct !DILexicalBlock(scope: !1581, file: !13, line: 845, column: 13)
!1590 = !DILocation(line: 845, column: 17, scope: !1589, atomGroup: 9, atomRank: 1)
!1591 = !DILocation(line: 846, column: 21, scope: !1592, atomGroup: 10, atomRank: 2)
!1592 = distinct !DILexicalBlock(scope: !1593, file: !13, line: 846, column: 17)
!1593 = distinct !DILexicalBlock(scope: !1589, file: !13, line: 845, column: 22)
!1594 = !DILocation(line: 846, column: 21, scope: !1592, atomGroup: 10, atomRank: 1)
!1595 = !DILocation(line: 847, column: 17, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1592, file: !13, line: 846, column: 30)
!1597 = !DILocation(line: 848, column: 17, scope: !1596, atomGroup: 11, atomRank: 1)
!1598 = !DILocation(line: 852, column: 20, scope: !1581)
!1599 = !DILocation(line: 852, column: 20, scope: !1581, atomGroup: 13, atomRank: 2)
!1600 = !DILocation(line: 852, column: 20, scope: !1581, atomGroup: 13, atomRank: 1)
!1601 = !DILocation(line: 853, column: 9, scope: !1581, atomGroup: 14, atomRank: 1)
!1602 = !DILocation(line: 855, column: 34, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1581, file: !13, line: 855, column: 13)
!1604 = !DILocation(line: 855, column: 52, scope: !1603)
!1605 = !DILocation(line: 855, column: 13, scope: !1603)
!1606 = !DILocation(line: 855, column: 60, scope: !1603, atomGroup: 15, atomRank: 2)
!1607 = !DILocation(line: 855, column: 60, scope: !1603, atomGroup: 15, atomRank: 1)
!1608 = !DILocation(line: 858, column: 21, scope: !1581, atomGroup: 17, atomRank: 1)
!1609 = !DILocation(line: 859, column: 20, scope: !1581, atomGroup: 18, atomRank: 1)
!1610 = !DILocation(line: 860, column: 9, scope: !1581, atomGroup: 19, atomRank: 1)
!1611 = !DILocation(line: 862, column: 21, scope: !1581, atomGroup: 20, atomRank: 1)
!1612 = !DILocation(line: 863, column: 20, scope: !1581, atomGroup: 21, atomRank: 1)
!1613 = !DILocation(line: 864, column: 9, scope: !1581, atomGroup: 22, atomRank: 1)
!1614 = !DILocation(line: 0, scope: !1581)
!1615 = !DILocation(line: 866, column: 1, scope: !1560, atomGroup: 23, atomRank: 1)
!1616 = !DISubprogram(name: "func_002A27A8", scope: !13, file: !13, line: 41, type: !1617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1617 = !DISubroutineType(types: !1618)
!1618 = !{!14, !14, !14, !621, !14, !14, !5}
!1619 = distinct !DISubprogram(name: "McCard_FindSystemSave", scope: !13, file: !13, line: 869, type: !94, scopeLine: 869, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1620, keyInstructions: true)
!1620 = !{!1621, !1622}
!1621 = !DILocalVariable(name: "port", arg: 1, scope: !1619, file: !13, line: 869, type: !14)
!1622 = !DILocalVariable(name: "ret", scope: !1619, file: !13, line: 870, type: !14)
!1623 = !DILocation(line: 0, scope: !1619)
!1624 = !DILocation(line: 872, column: 9, scope: !1625)
!1625 = distinct !DILexicalBlock(scope: !1619, file: !13, line: 872, column: 9)
!1626 = !DILocation(line: 872, column: 20, scope: !1625, atomGroup: 1, atomRank: 2)
!1627 = !DILocation(line: 872, column: 20, scope: !1625, atomGroup: 1, atomRank: 1)
!1628 = !DILocation(line: 872, column: 54, scope: !1629, atomGroup: 3, atomRank: 2)
!1629 = distinct !DILexicalBlock(scope: !1625, file: !13, line: 872, column: 26)
!1630 = !DILocation(line: 872, column: 42, scope: !1629, atomGroup: 3, atomRank: 1)
!1631 = !DILocation(line: 872, column: 40, scope: !1629, atomGroup: 2, atomRank: 1)
!1632 = !DILocation(line: 872, column: 82, scope: !1629)
!1633 = !DILocation(line: 873, column: 13, scope: !1619, atomGroup: 4, atomRank: 2)
!1634 = !DILocation(line: 873, column: 5, scope: !1619, atomGroup: 4, atomRank: 1)
!1635 = !DILocation(line: 875, column: 9, scope: !1636)
!1636 = distinct !DILexicalBlock(scope: !1619, file: !13, line: 873, column: 26)
!1637 = !DILocation(line: 875, column: 27, scope: !1636)
!1638 = !DILocation(line: 875, column: 34, scope: !1636, atomGroup: 5, atomRank: 1)
!1639 = !DILocation(line: 876, column: 20, scope: !1636, atomGroup: 6, atomRank: 1)
!1640 = !DILocation(line: 877, column: 15, scope: !1636, atomGroup: 7, atomRank: 2)
!1641 = !DILocation(line: 878, column: 27, scope: !1636)
!1642 = !DILocation(line: 878, column: 31, scope: !1636, atomGroup: 8, atomRank: 1)
!1643 = !DILocation(line: 879, column: 17, scope: !1644, atomGroup: 9, atomRank: 2)
!1644 = distinct !DILexicalBlock(scope: !1636, file: !13, line: 879, column: 13)
!1645 = !DILocation(line: 879, column: 17, scope: !1644, atomGroup: 9, atomRank: 1)
!1646 = !DILocation(line: 880, column: 21, scope: !1647, atomGroup: 10, atomRank: 2)
!1647 = distinct !DILexicalBlock(scope: !1648, file: !13, line: 880, column: 17)
!1648 = distinct !DILexicalBlock(scope: !1644, file: !13, line: 879, column: 22)
!1649 = !DILocation(line: 880, column: 21, scope: !1647, atomGroup: 10, atomRank: 1)
!1650 = !DILocation(line: 881, column: 17, scope: !1651)
!1651 = distinct !DILexicalBlock(scope: !1647, file: !13, line: 880, column: 30)
!1652 = !DILocation(line: 882, column: 17, scope: !1651, atomGroup: 11, atomRank: 1)
!1653 = !DILocation(line: 886, column: 20, scope: !1636)
!1654 = !DILocation(line: 886, column: 20, scope: !1636, atomGroup: 13, atomRank: 2)
!1655 = !DILocation(line: 886, column: 20, scope: !1636, atomGroup: 13, atomRank: 1)
!1656 = !DILocation(line: 887, column: 9, scope: !1636, atomGroup: 14, atomRank: 1)
!1657 = !DILocation(line: 889, column: 34, scope: !1658)
!1658 = distinct !DILexicalBlock(scope: !1636, file: !13, line: 889, column: 13)
!1659 = !DILocation(line: 889, column: 52, scope: !1658)
!1660 = !DILocation(line: 889, column: 13, scope: !1658)
!1661 = !DILocation(line: 889, column: 60, scope: !1658, atomGroup: 15, atomRank: 2)
!1662 = !DILocation(line: 889, column: 60, scope: !1658, atomGroup: 15, atomRank: 1)
!1663 = !DILocation(line: 890, column: 24, scope: !1664)
!1664 = distinct !DILexicalBlock(scope: !1658, file: !13, line: 889, column: 66)
!1665 = !DILocation(line: 890, column: 24, scope: !1664, atomGroup: 16, atomRank: 2)
!1666 = !DILocation(line: 890, column: 24, scope: !1664, atomGroup: 16, atomRank: 1)
!1667 = !DILocation(line: 891, column: 13, scope: !1664, atomGroup: 17, atomRank: 1)
!1668 = !DILocation(line: 896, column: 1, scope: !1619, atomGroup: 19, atomRank: 1)
!1669 = distinct !DISubprogram(name: "McCard_FindSave", scope: !13, file: !13, line: 899, type: !306, scopeLine: 899, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1670, keyInstructions: true)
!1670 = !{!1671, !1672, !1673}
!1671 = !DILocalVariable(name: "port", arg: 1, scope: !1669, file: !13, line: 899, type: !14)
!1672 = !DILocalVariable(name: "file", arg: 2, scope: !1669, file: !13, line: 899, type: !308)
!1673 = !DILocalVariable(name: "ret", scope: !1669, file: !13, line: 900, type: !14)
!1674 = !DILocation(line: 0, scope: !1669)
!1675 = !DILocation(line: 902, column: 9, scope: !1676)
!1676 = distinct !DILexicalBlock(scope: !1669, file: !13, line: 902, column: 9)
!1677 = !DILocation(line: 902, column: 20, scope: !1676, atomGroup: 1, atomRank: 2)
!1678 = !DILocation(line: 902, column: 20, scope: !1676, atomGroup: 1, atomRank: 1)
!1679 = !DILocation(line: 902, column: 54, scope: !1680, atomGroup: 3, atomRank: 2)
!1680 = distinct !DILexicalBlock(scope: !1676, file: !13, line: 902, column: 26)
!1681 = !DILocation(line: 902, column: 42, scope: !1680, atomGroup: 3, atomRank: 1)
!1682 = !DILocation(line: 902, column: 40, scope: !1680, atomGroup: 2, atomRank: 1)
!1683 = !DILocation(line: 902, column: 82, scope: !1680)
!1684 = !DILocation(line: 903, column: 13, scope: !1669, atomGroup: 4, atomRank: 2)
!1685 = !DILocation(line: 903, column: 5, scope: !1669, atomGroup: 4, atomRank: 1)
!1686 = !DILocation(line: 905, column: 9, scope: !1687)
!1687 = distinct !DILexicalBlock(scope: !1669, file: !13, line: 903, column: 26)
!1688 = !DILocation(line: 905, column: 27, scope: !1687)
!1689 = !DILocation(line: 905, column: 34, scope: !1687, atomGroup: 5, atomRank: 1)
!1690 = !DILocation(line: 906, column: 20, scope: !1687, atomGroup: 6, atomRank: 1)
!1691 = !DILocation(line: 907, column: 44, scope: !1687)
!1692 = !DILocation(line: 907, column: 15, scope: !1687, atomGroup: 7, atomRank: 2)
!1693 = !DILocation(line: 908, column: 27, scope: !1687)
!1694 = !DILocation(line: 908, column: 31, scope: !1687, atomGroup: 8, atomRank: 1)
!1695 = !DILocation(line: 909, column: 17, scope: !1696, atomGroup: 9, atomRank: 2)
!1696 = distinct !DILexicalBlock(scope: !1687, file: !13, line: 909, column: 13)
!1697 = !DILocation(line: 909, column: 17, scope: !1696, atomGroup: 9, atomRank: 1)
!1698 = !DILocation(line: 910, column: 21, scope: !1699, atomGroup: 10, atomRank: 2)
!1699 = distinct !DILexicalBlock(scope: !1700, file: !13, line: 910, column: 17)
!1700 = distinct !DILexicalBlock(scope: !1696, file: !13, line: 909, column: 22)
!1701 = !DILocation(line: 910, column: 21, scope: !1699, atomGroup: 10, atomRank: 1)
!1702 = !DILocation(line: 911, column: 17, scope: !1703)
!1703 = distinct !DILexicalBlock(scope: !1699, file: !13, line: 910, column: 30)
!1704 = !DILocation(line: 912, column: 17, scope: !1703, atomGroup: 11, atomRank: 1)
!1705 = !DILocation(line: 916, column: 20, scope: !1687)
!1706 = !DILocation(line: 916, column: 20, scope: !1687, atomGroup: 13, atomRank: 2)
!1707 = !DILocation(line: 916, column: 20, scope: !1687, atomGroup: 13, atomRank: 1)
!1708 = !DILocation(line: 917, column: 9, scope: !1687, atomGroup: 14, atomRank: 1)
!1709 = !DILocation(line: 919, column: 34, scope: !1710)
!1710 = distinct !DILexicalBlock(scope: !1687, file: !13, line: 919, column: 13)
!1711 = !DILocation(line: 919, column: 52, scope: !1710)
!1712 = !DILocation(line: 919, column: 13, scope: !1710)
!1713 = !DILocation(line: 919, column: 60, scope: !1710, atomGroup: 15, atomRank: 2)
!1714 = !DILocation(line: 919, column: 60, scope: !1710, atomGroup: 15, atomRank: 1)
!1715 = !DILocation(line: 920, column: 24, scope: !1716)
!1716 = distinct !DILexicalBlock(scope: !1710, file: !13, line: 919, column: 66)
!1717 = !DILocation(line: 920, column: 24, scope: !1716, atomGroup: 16, atomRank: 2)
!1718 = !DILocation(line: 920, column: 24, scope: !1716, atomGroup: 16, atomRank: 1)
!1719 = !DILocation(line: 921, column: 13, scope: !1716, atomGroup: 17, atomRank: 1)
!1720 = !DILocation(line: 926, column: 1, scope: !1669, atomGroup: 19, atomRank: 1)
!1721 = distinct !DISubprogram(name: "McCard_Checksum", scope: !13, file: !13, line: 934, type: !1722, scopeLine: 934, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1725, keyInstructions: true)
!1722 = !DISubroutineType(types: !1723)
!1723 = !{!14, !1724, !14, !14}
!1724 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!1725 = !{!1726, !1727, !1728, !1729, !1730, !1731}
!1726 = !DILocalVariable(name: "buf", arg: 1, scope: !1721, file: !13, line: 934, type: !1724)
!1727 = !DILocalVariable(name: "size", arg: 2, scope: !1721, file: !13, line: 934, type: !14)
!1728 = !DILocalVariable(name: "write", arg: 3, scope: !1721, file: !13, line: 934, type: !14)
!1729 = !DILocalVariable(name: "sum", scope: !1721, file: !13, line: 935, type: !108)
!1730 = !DILocalVariable(name: "p", scope: !1721, file: !13, line: 936, type: !6)
!1731 = !DILocalVariable(name: "i", scope: !1721, file: !13, line: 937, type: !14)
!1732 = !DILocation(line: 0, scope: !1721)
!1733 = !DILocation(line: 939, column: 14, scope: !1734, atomGroup: 2, atomRank: 2)
!1734 = distinct !DILexicalBlock(scope: !1721, file: !13, line: 939, column: 9)
!1735 = !DILocation(line: 939, column: 14, scope: !1734, atomGroup: 2, atomRank: 1)
!1736 = !DILocation(line: 942, column: 9, scope: !1721)
!1737 = !DILocation(line: 942, column: 35, scope: !1721, atomGroup: 4, atomRank: 2)
!1738 = !DILocation(line: 944, column: 15, scope: !1739, atomGroup: 6, atomRank: 2)
!1739 = distinct !DILexicalBlock(scope: !1721, file: !13, line: 944, column: 9)
!1740 = !DILocation(line: 944, column: 15, scope: !1739, atomGroup: 6, atomRank: 1)
!1741 = !DILocation(line: 945, column: 16, scope: !1742, atomGroup: 7, atomRank: 1)
!1742 = distinct !DILexicalBlock(scope: !1739, file: !13, line: 944, column: 21)
!1743 = !DILocation(line: 946, column: 9, scope: !1742)
!1744 = !DILocation(line: 946, column: 16, scope: !1742, atomGroup: 8, atomRank: 1)
!1745 = !DILocation(line: 947, column: 5, scope: !1742)
!1746 = !DILocation(line: 948, column: 19, scope: !1747, atomGroup: 164, atomRank: 1)
!1747 = distinct !DILexicalBlock(scope: !1721, file: !13, line: 948, column: 5)
!1748 = !DILocation(line: 948, column: 5, scope: !1721, atomGroup: 165, atomRank: 1)
!1749 = !DILocation(line: 948, column: 5, scope: !1721)
!1750 = !DILocation(line: 0, scope: !1751)
!1751 = distinct !DILexicalBlock(scope: !1752, file: !13, line: 949, column: 13)
!1752 = distinct !DILexicalBlock(scope: !1747, file: !13, line: 948, column: 32)
!1753 = !DILocation(line: 954, column: 10, scope: !1752, atomGroup: 15, atomRank: 2)
!1754 = !DILocation(line: 955, column: 31, scope: !1752)
!1755 = !DILocation(line: 955, column: 13, scope: !1752, atomGroup: 16, atomRank: 2)
!1756 = !DILocation(line: 949, column: 15, scope: !1751, atomGroup: 172, atomRank: 1)
!1757 = !DILocation(line: 954, column: 10, scope: !1752, atomGroup: 173, atomRank: 2)
!1758 = !DILocation(line: 955, column: 13, scope: !1752, atomGroup: 174, atomRank: 2)
!1759 = !DILocation(line: 948, column: 28, scope: !1747, atomGroup: 175, atomRank: 2)
!1760 = !DILocation(line: 948, column: 5, scope: !1721, atomGroup: 177, atomRank: 1)
!1761 = distinct !{!1761, !1749, !1762}
!1762 = !DILocation(line: 956, column: 5, scope: !1721)
!1763 = !DILocation(line: 948, column: 5, scope: !1721, atomGroup: 11, atomRank: 1)
!1764 = !DILocation(line: 949, column: 15, scope: !1751, atomGroup: 166, atomRank: 1)
!1765 = !DILocation(line: 955, column: 13, scope: !1752, atomGroup: 168, atomRank: 2)
!1766 = !DILocation(line: 957, column: 15, scope: !1767, atomGroup: 19, atomRank: 1)
!1767 = distinct !DILexicalBlock(scope: !1721, file: !13, line: 957, column: 9)
!1768 = !DILocation(line: 958, column: 22, scope: !1769, atomGroup: 20, atomRank: 2)
!1769 = distinct !DILexicalBlock(scope: !1767, file: !13, line: 957, column: 21)
!1770 = !DILocation(line: 958, column: 16, scope: !1769, atomGroup: 20, atomRank: 1)
!1771 = !DILocation(line: 959, column: 22, scope: !1769, atomGroup: 21, atomRank: 2)
!1772 = !DILocation(line: 959, column: 9, scope: !1769)
!1773 = !DILocation(line: 959, column: 16, scope: !1769, atomGroup: 21, atomRank: 1)
!1774 = !DILocation(line: 960, column: 5, scope: !1769)
!1775 = !DILocation(line: 961, column: 13, scope: !1776)
!1776 = distinct !DILexicalBlock(scope: !1777, file: !13, line: 961, column: 13)
!1777 = distinct !DILexicalBlock(scope: !1767, file: !13, line: 960, column: 12)
!1778 = !DILocation(line: 961, column: 27, scope: !1776)
!1779 = !DILocation(line: 961, column: 20, scope: !1776, atomGroup: 22, atomRank: 2)
!1780 = !DILocation(line: 961, column: 32, scope: !1776, atomGroup: 22, atomRank: 1)
!1781 = !DILocation(line: 961, column: 35, scope: !1776)
!1782 = !DILocation(line: 961, column: 50, scope: !1776)
!1783 = !DILocation(line: 961, column: 42, scope: !1776, atomGroup: 23, atomRank: 2)
!1784 = !DILocation(line: 961, column: 32, scope: !1776, atomGroup: 23, atomRank: 1)
!1785 = !DILocation(line: 965, column: 5, scope: !1721, atomGroup: 25, atomRank: 1)
!1786 = !DILocation(line: 966, column: 1, scope: !1721, atomGroup: 26, atomRank: 1)
!1787 = distinct !DISubprogram(name: "McCard_CalcNeed", scope: !13, file: !13, line: 974, type: !1788, scopeLine: 974, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1790, keyInstructions: true)
!1788 = !DISubroutineType(types: !1789)
!1789 = !{!14, !14, !308, !14}
!1790 = !{!1791, !1792, !1793, !1794, !1795, !1796, !1797}
!1791 = !DILocalVariable(name: "port", arg: 1, scope: !1787, file: !13, line: 974, type: !14)
!1792 = !DILocalVariable(name: "file", arg: 2, scope: !1787, file: !13, line: 974, type: !308)
!1793 = !DILocalVariable(name: "replay", arg: 3, scope: !1787, file: !13, line: 974, type: !14)
!1794 = !DILocalVariable(name: "ret", scope: !1787, file: !13, line: 975, type: !14)
!1795 = !DILocalVariable(name: "needData", scope: !1787, file: !13, line: 976, type: !14)
!1796 = !DILocalVariable(name: "needSys", scope: !1787, file: !13, line: 977, type: !14)
!1797 = !DILocalVariable(name: "needIcon", scope: !1787, file: !13, line: 978, type: !14)
!1798 = !DILocation(line: 0, scope: !1787)
!1799 = !DILocation(line: 980, column: 16, scope: !1800, atomGroup: 1, atomRank: 2)
!1800 = distinct !DILexicalBlock(scope: !1787, file: !13, line: 980, column: 9)
!1801 = !DILocation(line: 989, column: 9, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1787, file: !13, line: 989, column: 9)
!1803 = !DILocation(line: 989, column: 20, scope: !1802, atomGroup: 8, atomRank: 2)
!1804 = !DILocation(line: 989, column: 20, scope: !1802, atomGroup: 8, atomRank: 1)
!1805 = !DILocation(line: 989, column: 54, scope: !1806, atomGroup: 10, atomRank: 2)
!1806 = distinct !DILexicalBlock(scope: !1802, file: !13, line: 989, column: 26)
!1807 = !DILocation(line: 989, column: 42, scope: !1806, atomGroup: 10, atomRank: 1)
!1808 = !DILocation(line: 989, column: 40, scope: !1806, atomGroup: 9, atomRank: 1)
!1809 = !DILocation(line: 989, column: 82, scope: !1806)
!1810 = !DILocation(line: 990, column: 13, scope: !1787, atomGroup: 11, atomRank: 2)
!1811 = !DILocation(line: 990, column: 5, scope: !1787, atomGroup: 11, atomRank: 1)
!1812 = !DILocation(line: 992, column: 9, scope: !1813)
!1813 = distinct !DILexicalBlock(scope: !1787, file: !13, line: 990, column: 26)
!1814 = !DILocation(line: 992, column: 27, scope: !1813)
!1815 = !DILocation(line: 992, column: 32, scope: !1813, atomGroup: 12, atomRank: 1)
!1816 = !DILocation(line: 993, column: 27, scope: !1813)
!1817 = !DILocation(line: 993, column: 34, scope: !1813, atomGroup: 13, atomRank: 1)
!1818 = !DILocation(line: 994, column: 20, scope: !1813, atomGroup: 14, atomRank: 1)
!1819 = !DILocation(line: 995, column: 44, scope: !1813)
!1820 = !DILocation(line: 995, column: 15, scope: !1813, atomGroup: 15, atomRank: 2)
!1821 = !DILocation(line: 996, column: 27, scope: !1813)
!1822 = !DILocation(line: 996, column: 31, scope: !1813, atomGroup: 16, atomRank: 1)
!1823 = !DILocation(line: 997, column: 17, scope: !1824, atomGroup: 17, atomRank: 2)
!1824 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 997, column: 13)
!1825 = !DILocation(line: 997, column: 17, scope: !1824, atomGroup: 17, atomRank: 1)
!1826 = !DILocation(line: 998, column: 21, scope: !1827, atomGroup: 18, atomRank: 2)
!1827 = distinct !DILexicalBlock(scope: !1828, file: !13, line: 998, column: 17)
!1828 = distinct !DILexicalBlock(scope: !1824, file: !13, line: 997, column: 22)
!1829 = !DILocation(line: 998, column: 21, scope: !1827, atomGroup: 18, atomRank: 1)
!1830 = !DILocation(line: 999, column: 17, scope: !1831)
!1831 = distinct !DILexicalBlock(scope: !1827, file: !13, line: 998, column: 30)
!1832 = !DILocation(line: 1000, column: 17, scope: !1831, atomGroup: 19, atomRank: 1)
!1833 = !DILocation(line: 1004, column: 20, scope: !1813)
!1834 = !DILocation(line: 1004, column: 20, scope: !1813, atomGroup: 21, atomRank: 2)
!1835 = !DILocation(line: 1004, column: 20, scope: !1813, atomGroup: 21, atomRank: 1)
!1836 = !DILocation(line: 1005, column: 9, scope: !1813, atomGroup: 22, atomRank: 1)
!1837 = !DILocation(line: 1007, column: 34, scope: !1838)
!1838 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1007, column: 13)
!1839 = !DILocation(line: 1007, column: 52, scope: !1838)
!1840 = !DILocation(line: 1007, column: 13, scope: !1838)
!1841 = !DILocation(line: 1007, column: 60, scope: !1838, atomGroup: 23, atomRank: 2)
!1842 = !DILocation(line: 1007, column: 60, scope: !1838, atomGroup: 23, atomRank: 1)
!1843 = !DILocation(line: 1010, column: 31, scope: !1844)
!1844 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1010, column: 13)
!1845 = !DILocation(line: 1010, column: 38, scope: !1844, atomGroup: 25, atomRank: 2)
!1846 = !DILocation(line: 1010, column: 38, scope: !1844, atomGroup: 25, atomRank: 1)
!1847 = !DILocation(line: 1013, column: 27, scope: !1813)
!1848 = !DILocation(line: 1013, column: 30, scope: !1813, atomGroup: 27, atomRank: 1)
!1849 = !DILocation(line: 1014, column: 20, scope: !1813)
!1850 = !DILocation(line: 1014, column: 20, scope: !1813, atomGroup: 28, atomRank: 2)
!1851 = !DILocation(line: 1014, column: 20, scope: !1813, atomGroup: 28, atomRank: 1)
!1852 = !DILocation(line: 1015, column: 9, scope: !1813, atomGroup: 29, atomRank: 1)
!1853 = !DILocation(line: 1017, column: 48, scope: !1813)
!1854 = !DILocation(line: 1017, column: 66, scope: !1813)
!1855 = !DILocation(line: 1017, column: 34, scope: !1813, atomGroup: 30, atomRank: 2)
!1856 = !DILocation(line: 1017, column: 27, scope: !1813)
!1857 = !DILocation(line: 1017, column: 31, scope: !1813, atomGroup: 30, atomRank: 1)
!1858 = !DILocation(line: 1017, column: 104, scope: !1859, atomGroup: 31, atomRank: 2)
!1859 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1017, column: 82)
!1860 = !DILocation(line: 1017, column: 104, scope: !1859, atomGroup: 31, atomRank: 1)
!1861 = !DILocation(line: 1018, column: 20, scope: !1813)
!1862 = !DILocation(line: 1018, column: 20, scope: !1813, atomGroup: 33, atomRank: 2)
!1863 = !DILocation(line: 1018, column: 20, scope: !1813, atomGroup: 33, atomRank: 1)
!1864 = !DILocation(line: 1019, column: 9, scope: !1813, atomGroup: 34, atomRank: 1)
!1865 = !DILocation(line: 1021, column: 34, scope: !1866)
!1866 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1021, column: 13)
!1867 = !DILocation(line: 1021, column: 52, scope: !1866)
!1868 = !DILocation(line: 1021, column: 13, scope: !1866)
!1869 = !DILocation(line: 1021, column: 60, scope: !1866, atomGroup: 35, atomRank: 2)
!1870 = !DILocation(line: 1021, column: 60, scope: !1866, atomGroup: 35, atomRank: 1)
!1871 = !DILocation(line: 1021, column: 103, scope: !1872)
!1872 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1021, column: 85)
!1873 = !DILocation(line: 1021, column: 110, scope: !1872, atomGroup: 37, atomRank: 2)
!1874 = !DILocation(line: 1021, column: 110, scope: !1872, atomGroup: 37, atomRank: 1)
!1875 = !DILocation(line: 1022, column: 72, scope: !1813)
!1876 = !DILocation(line: 1022, column: 81, scope: !1813)
!1877 = !DILocation(line: 1022, column: 44, scope: !1813)
!1878 = !DILocation(line: 1022, column: 27, scope: !1813)
!1879 = !DILocation(line: 1022, column: 32, scope: !1813)
!1880 = !DILocation(line: 1022, column: 32, scope: !1813, atomGroup: 39, atomRank: 2)
!1881 = !DILocation(line: 1022, column: 32, scope: !1813, atomGroup: 39, atomRank: 1)
!1882 = !DILocation(line: 1023, column: 20, scope: !1813)
!1883 = !DILocation(line: 1023, column: 20, scope: !1813, atomGroup: 40, atomRank: 2)
!1884 = !DILocation(line: 1023, column: 20, scope: !1813, atomGroup: 40, atomRank: 1)
!1885 = !DILocation(line: 1024, column: 9, scope: !1813, atomGroup: 41, atomRank: 1)
!1886 = !DILocation(line: 1026, column: 48, scope: !1813)
!1887 = !DILocation(line: 1026, column: 66, scope: !1813)
!1888 = !DILocation(line: 1026, column: 34, scope: !1813, atomGroup: 42, atomRank: 2)
!1889 = !DILocation(line: 1026, column: 27, scope: !1813)
!1890 = !DILocation(line: 1026, column: 31, scope: !1813, atomGroup: 42, atomRank: 1)
!1891 = !DILocation(line: 1026, column: 104, scope: !1892, atomGroup: 43, atomRank: 2)
!1892 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1026, column: 82)
!1893 = !DILocation(line: 1026, column: 104, scope: !1892, atomGroup: 43, atomRank: 1)
!1894 = !DILocation(line: 1027, column: 20, scope: !1813)
!1895 = !DILocation(line: 1027, column: 20, scope: !1813, atomGroup: 45, atomRank: 2)
!1896 = !DILocation(line: 1027, column: 20, scope: !1813, atomGroup: 45, atomRank: 1)
!1897 = !DILocation(line: 1028, column: 9, scope: !1813, atomGroup: 46, atomRank: 1)
!1898 = !DILocation(line: 1030, column: 34, scope: !1899)
!1899 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1030, column: 13)
!1900 = !DILocation(line: 1030, column: 52, scope: !1899)
!1901 = !DILocation(line: 1030, column: 13, scope: !1899)
!1902 = !DILocation(line: 1030, column: 60, scope: !1899, atomGroup: 47, atomRank: 2)
!1903 = !DILocation(line: 1030, column: 60, scope: !1899, atomGroup: 47, atomRank: 1)
!1904 = !DILocation(line: 1030, column: 103, scope: !1905)
!1905 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1030, column: 85)
!1906 = !DILocation(line: 1030, column: 110, scope: !1905, atomGroup: 49, atomRank: 2)
!1907 = !DILocation(line: 1030, column: 110, scope: !1905, atomGroup: 49, atomRank: 1)
!1908 = !DILocation(line: 1031, column: 20, scope: !1813)
!1909 = !DILocation(line: 1031, column: 20, scope: !1813, atomGroup: 51, atomRank: 2)
!1910 = !DILocation(line: 1031, column: 20, scope: !1813, atomGroup: 51, atomRank: 1)
!1911 = !DILocation(line: 1032, column: 9, scope: !1813, atomGroup: 52, atomRank: 1)
!1912 = !DILocation(line: 1034, column: 48, scope: !1813)
!1913 = !DILocation(line: 1034, column: 66, scope: !1813)
!1914 = !DILocation(line: 1034, column: 34, scope: !1813, atomGroup: 53, atomRank: 2)
!1915 = !DILocation(line: 1034, column: 27, scope: !1813)
!1916 = !DILocation(line: 1034, column: 31, scope: !1813, atomGroup: 53, atomRank: 1)
!1917 = !DILocation(line: 1034, column: 98, scope: !1918, atomGroup: 54, atomRank: 2)
!1918 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1034, column: 76)
!1919 = !DILocation(line: 1034, column: 98, scope: !1918, atomGroup: 54, atomRank: 1)
!1920 = !DILocation(line: 1035, column: 20, scope: !1813)
!1921 = !DILocation(line: 1035, column: 20, scope: !1813, atomGroup: 56, atomRank: 2)
!1922 = !DILocation(line: 1035, column: 20, scope: !1813, atomGroup: 56, atomRank: 1)
!1923 = !DILocation(line: 1036, column: 9, scope: !1813, atomGroup: 57, atomRank: 1)
!1924 = !DILocation(line: 1038, column: 34, scope: !1925)
!1925 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1038, column: 13)
!1926 = !DILocation(line: 1038, column: 52, scope: !1925)
!1927 = !DILocation(line: 1038, column: 13, scope: !1925)
!1928 = !DILocation(line: 1038, column: 60, scope: !1925, atomGroup: 58, atomRank: 2)
!1929 = !DILocation(line: 1038, column: 60, scope: !1925, atomGroup: 58, atomRank: 1)
!1930 = !DILocation(line: 1038, column: 103, scope: !1931)
!1931 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1038, column: 85)
!1932 = !DILocation(line: 1038, column: 110, scope: !1931, atomGroup: 60, atomRank: 2)
!1933 = !DILocation(line: 1038, column: 110, scope: !1931, atomGroup: 60, atomRank: 1)
!1934 = !DILocation(line: 1039, column: 20, scope: !1813)
!1935 = !DILocation(line: 1039, column: 20, scope: !1813, atomGroup: 62, atomRank: 2)
!1936 = !DILocation(line: 1039, column: 20, scope: !1813, atomGroup: 62, atomRank: 1)
!1937 = !DILocation(line: 1040, column: 9, scope: !1813, atomGroup: 63, atomRank: 1)
!1938 = !DILocation(line: 1042, column: 44, scope: !1813)
!1939 = !DILocation(line: 1042, column: 15, scope: !1813, atomGroup: 64, atomRank: 2)
!1940 = !DILocation(line: 1043, column: 9, scope: !1813)
!1941 = !DILocation(line: 1043, column: 27, scope: !1813)
!1942 = !DILocation(line: 1043, column: 31, scope: !1813, atomGroup: 65, atomRank: 1)
!1943 = !DILocation(line: 1044, column: 17, scope: !1944, atomGroup: 66, atomRank: 2)
!1944 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1044, column: 13)
!1945 = !DILocation(line: 1044, column: 17, scope: !1944, atomGroup: 66, atomRank: 1)
!1946 = !DILocation(line: 1045, column: 21, scope: !1947, atomGroup: 67, atomRank: 2)
!1947 = distinct !DILexicalBlock(scope: !1948, file: !13, line: 1045, column: 17)
!1948 = distinct !DILexicalBlock(scope: !1944, file: !13, line: 1044, column: 22)
!1949 = !DILocation(line: 1045, column: 21, scope: !1947, atomGroup: 67, atomRank: 1)
!1950 = !DILocation(line: 1046, column: 17, scope: !1951)
!1951 = distinct !DILexicalBlock(scope: !1947, file: !13, line: 1045, column: 30)
!1952 = !DILocation(line: 1047, column: 17, scope: !1951, atomGroup: 68, atomRank: 1)
!1953 = !DILocation(line: 1051, column: 20, scope: !1813)
!1954 = !DILocation(line: 1051, column: 20, scope: !1813, atomGroup: 70, atomRank: 2)
!1955 = !DILocation(line: 1051, column: 20, scope: !1813, atomGroup: 70, atomRank: 1)
!1956 = !DILocation(line: 1052, column: 9, scope: !1813, atomGroup: 71, atomRank: 1)
!1957 = !DILocation(line: 1054, column: 34, scope: !1958)
!1958 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1054, column: 13)
!1959 = !DILocation(line: 1054, column: 52, scope: !1958)
!1960 = !DILocation(line: 1054, column: 13, scope: !1958)
!1961 = !DILocation(line: 1054, column: 60, scope: !1958, atomGroup: 72, atomRank: 2)
!1962 = !DILocation(line: 1054, column: 60, scope: !1958, atomGroup: 72, atomRank: 1)
!1963 = !DILocation(line: 1057, column: 31, scope: !1964)
!1964 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1057, column: 13)
!1965 = !DILocation(line: 1057, column: 38, scope: !1964, atomGroup: 74, atomRank: 2)
!1966 = !DILocation(line: 1057, column: 38, scope: !1964, atomGroup: 74, atomRank: 1)
!1967 = !DILocation(line: 1060, column: 27, scope: !1813)
!1968 = !DILocation(line: 1060, column: 30, scope: !1813, atomGroup: 76, atomRank: 1)
!1969 = !DILocation(line: 1061, column: 20, scope: !1813)
!1970 = !DILocation(line: 1061, column: 20, scope: !1813, atomGroup: 77, atomRank: 2)
!1971 = !DILocation(line: 1061, column: 20, scope: !1813, atomGroup: 77, atomRank: 1)
!1972 = !DILocation(line: 1062, column: 9, scope: !1813, atomGroup: 78, atomRank: 1)
!1973 = !DILocation(line: 1064, column: 48, scope: !1813)
!1974 = !DILocation(line: 1064, column: 66, scope: !1813)
!1975 = !DILocation(line: 1064, column: 34, scope: !1813, atomGroup: 79, atomRank: 2)
!1976 = !DILocation(line: 1064, column: 27, scope: !1813)
!1977 = !DILocation(line: 1064, column: 31, scope: !1813, atomGroup: 79, atomRank: 1)
!1978 = !DILocation(line: 1064, column: 104, scope: !1979, atomGroup: 80, atomRank: 2)
!1979 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1064, column: 82)
!1980 = !DILocation(line: 1064, column: 104, scope: !1979, atomGroup: 80, atomRank: 1)
!1981 = !DILocation(line: 1065, column: 20, scope: !1813)
!1982 = !DILocation(line: 1065, column: 20, scope: !1813, atomGroup: 82, atomRank: 2)
!1983 = !DILocation(line: 1065, column: 20, scope: !1813, atomGroup: 82, atomRank: 1)
!1984 = !DILocation(line: 1066, column: 9, scope: !1813, atomGroup: 83, atomRank: 1)
!1985 = !DILocation(line: 1068, column: 34, scope: !1986)
!1986 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1068, column: 13)
!1987 = !DILocation(line: 1068, column: 52, scope: !1986)
!1988 = !DILocation(line: 1068, column: 13, scope: !1986)
!1989 = !DILocation(line: 1068, column: 60, scope: !1986, atomGroup: 84, atomRank: 2)
!1990 = !DILocation(line: 1068, column: 60, scope: !1986, atomGroup: 84, atomRank: 1)
!1991 = !DILocation(line: 1068, column: 103, scope: !1992)
!1992 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1068, column: 85)
!1993 = !DILocation(line: 1068, column: 110, scope: !1992, atomGroup: 86, atomRank: 2)
!1994 = !DILocation(line: 1068, column: 110, scope: !1992, atomGroup: 86, atomRank: 1)
!1995 = !DILocation(line: 1069, column: 71, scope: !1813)
!1996 = !DILocation(line: 1069, column: 80, scope: !1813)
!1997 = !DILocation(line: 1069, column: 27, scope: !1813)
!1998 = !DILocation(line: 1069, column: 32, scope: !1813)
!1999 = !DILocation(line: 1069, column: 32, scope: !1813, atomGroup: 88, atomRank: 2)
!2000 = !DILocation(line: 1069, column: 32, scope: !1813, atomGroup: 88, atomRank: 1)
!2001 = !DILocation(line: 1070, column: 20, scope: !1813)
!2002 = !DILocation(line: 1070, column: 20, scope: !1813, atomGroup: 89, atomRank: 2)
!2003 = !DILocation(line: 1070, column: 20, scope: !1813, atomGroup: 89, atomRank: 1)
!2004 = !DILocation(line: 1071, column: 9, scope: !1813, atomGroup: 90, atomRank: 1)
!2005 = !DILocation(line: 1073, column: 48, scope: !1813)
!2006 = !DILocation(line: 1073, column: 66, scope: !1813)
!2007 = !DILocation(line: 1073, column: 34, scope: !1813, atomGroup: 91, atomRank: 2)
!2008 = !DILocation(line: 1073, column: 27, scope: !1813)
!2009 = !DILocation(line: 1073, column: 31, scope: !1813, atomGroup: 91, atomRank: 1)
!2010 = !DILocation(line: 1073, column: 104, scope: !2011, atomGroup: 92, atomRank: 2)
!2011 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1073, column: 82)
!2012 = !DILocation(line: 1073, column: 104, scope: !2011, atomGroup: 92, atomRank: 1)
!2013 = !DILocation(line: 1074, column: 20, scope: !1813)
!2014 = !DILocation(line: 1074, column: 20, scope: !1813, atomGroup: 94, atomRank: 2)
!2015 = !DILocation(line: 1074, column: 20, scope: !1813, atomGroup: 94, atomRank: 1)
!2016 = !DILocation(line: 1075, column: 9, scope: !1813, atomGroup: 95, atomRank: 1)
!2017 = !DILocation(line: 1077, column: 34, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1077, column: 13)
!2019 = !DILocation(line: 1077, column: 52, scope: !2018)
!2020 = !DILocation(line: 1077, column: 13, scope: !2018)
!2021 = !DILocation(line: 1077, column: 60, scope: !2018, atomGroup: 96, atomRank: 2)
!2022 = !DILocation(line: 1077, column: 60, scope: !2018, atomGroup: 96, atomRank: 1)
!2023 = !DILocation(line: 1077, column: 103, scope: !2024)
!2024 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1077, column: 85)
!2025 = !DILocation(line: 1077, column: 110, scope: !2024, atomGroup: 98, atomRank: 2)
!2026 = !DILocation(line: 1077, column: 110, scope: !2024, atomGroup: 98, atomRank: 1)
!2027 = !DILocation(line: 1078, column: 20, scope: !1813)
!2028 = !DILocation(line: 1078, column: 20, scope: !1813, atomGroup: 100, atomRank: 2)
!2029 = !DILocation(line: 1078, column: 20, scope: !1813, atomGroup: 100, atomRank: 1)
!2030 = !DILocation(line: 1079, column: 9, scope: !1813, atomGroup: 101, atomRank: 1)
!2031 = !DILocation(line: 1081, column: 48, scope: !1813)
!2032 = !DILocation(line: 1081, column: 66, scope: !1813)
!2033 = !DILocation(line: 1081, column: 34, scope: !1813, atomGroup: 102, atomRank: 2)
!2034 = !DILocation(line: 1081, column: 27, scope: !1813)
!2035 = !DILocation(line: 1081, column: 31, scope: !1813, atomGroup: 102, atomRank: 1)
!2036 = !DILocation(line: 1081, column: 98, scope: !2037, atomGroup: 103, atomRank: 2)
!2037 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1081, column: 76)
!2038 = !DILocation(line: 1081, column: 98, scope: !2037, atomGroup: 103, atomRank: 1)
!2039 = !DILocation(line: 1082, column: 20, scope: !1813)
!2040 = !DILocation(line: 1082, column: 20, scope: !1813, atomGroup: 105, atomRank: 2)
!2041 = !DILocation(line: 1082, column: 20, scope: !1813, atomGroup: 105, atomRank: 1)
!2042 = !DILocation(line: 1083, column: 9, scope: !1813, atomGroup: 106, atomRank: 1)
!2043 = !DILocation(line: 1085, column: 34, scope: !2044)
!2044 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1085, column: 13)
!2045 = !DILocation(line: 1085, column: 52, scope: !2044)
!2046 = !DILocation(line: 1085, column: 13, scope: !2044)
!2047 = !DILocation(line: 1085, column: 60, scope: !2044, atomGroup: 107, atomRank: 2)
!2048 = !DILocation(line: 1085, column: 60, scope: !2044, atomGroup: 107, atomRank: 1)
!2049 = !DILocation(line: 1085, column: 103, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1085, column: 85)
!2051 = !DILocation(line: 1085, column: 110, scope: !2050, atomGroup: 109, atomRank: 2)
!2052 = !DILocation(line: 1085, column: 110, scope: !2050, atomGroup: 109, atomRank: 1)
!2053 = !DILocation(line: 1086, column: 20, scope: !1813)
!2054 = !DILocation(line: 1086, column: 20, scope: !1813, atomGroup: 111, atomRank: 2)
!2055 = !DILocation(line: 1086, column: 20, scope: !1813, atomGroup: 111, atomRank: 1)
!2056 = !DILocation(line: 1087, column: 9, scope: !1813, atomGroup: 112, atomRank: 1)
!2057 = !DILocation(line: 1089, column: 44, scope: !1813)
!2058 = !DILocation(line: 1089, column: 15, scope: !1813, atomGroup: 113, atomRank: 2)
!2059 = !DILocation(line: 1090, column: 9, scope: !1813)
!2060 = !DILocation(line: 1090, column: 27, scope: !1813)
!2061 = !DILocation(line: 1090, column: 31, scope: !1813, atomGroup: 114, atomRank: 1)
!2062 = !DILocation(line: 1091, column: 17, scope: !2063, atomGroup: 115, atomRank: 2)
!2063 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1091, column: 13)
!2064 = !DILocation(line: 1091, column: 17, scope: !2063, atomGroup: 115, atomRank: 1)
!2065 = !DILocation(line: 1092, column: 21, scope: !2066, atomGroup: 116, atomRank: 2)
!2066 = distinct !DILexicalBlock(scope: !2067, file: !13, line: 1092, column: 17)
!2067 = distinct !DILexicalBlock(scope: !2063, file: !13, line: 1091, column: 22)
!2068 = !DILocation(line: 1092, column: 21, scope: !2066, atomGroup: 116, atomRank: 1)
!2069 = !DILocation(line: 1093, column: 17, scope: !2070)
!2070 = distinct !DILexicalBlock(scope: !2066, file: !13, line: 1092, column: 30)
!2071 = !DILocation(line: 1094, column: 17, scope: !2070, atomGroup: 117, atomRank: 1)
!2072 = !DILocation(line: 1098, column: 20, scope: !1813)
!2073 = !DILocation(line: 1098, column: 20, scope: !1813, atomGroup: 119, atomRank: 2)
!2074 = !DILocation(line: 1098, column: 20, scope: !1813, atomGroup: 119, atomRank: 1)
!2075 = !DILocation(line: 1099, column: 9, scope: !1813, atomGroup: 120, atomRank: 1)
!2076 = !DILocation(line: 1101, column: 34, scope: !2077)
!2077 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1101, column: 13)
!2078 = !DILocation(line: 1101, column: 52, scope: !2077)
!2079 = !DILocation(line: 1101, column: 13, scope: !2077)
!2080 = !DILocation(line: 1101, column: 60, scope: !2077, atomGroup: 121, atomRank: 2)
!2081 = !DILocation(line: 1101, column: 60, scope: !2077, atomGroup: 121, atomRank: 1)
!2082 = !DILocation(line: 1104, column: 31, scope: !2083)
!2083 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1104, column: 13)
!2084 = !DILocation(line: 1104, column: 38, scope: !2083, atomGroup: 123, atomRank: 2)
!2085 = !DILocation(line: 1104, column: 38, scope: !2083, atomGroup: 123, atomRank: 1)
!2086 = !DILocation(line: 1107, column: 27, scope: !1813)
!2087 = !DILocation(line: 1107, column: 30, scope: !1813, atomGroup: 125, atomRank: 1)
!2088 = !DILocation(line: 1108, column: 20, scope: !1813)
!2089 = !DILocation(line: 1108, column: 20, scope: !1813, atomGroup: 126, atomRank: 2)
!2090 = !DILocation(line: 1108, column: 20, scope: !1813, atomGroup: 126, atomRank: 1)
!2091 = !DILocation(line: 1109, column: 9, scope: !1813, atomGroup: 127, atomRank: 1)
!2092 = !DILocation(line: 1111, column: 48, scope: !1813)
!2093 = !DILocation(line: 1111, column: 66, scope: !1813)
!2094 = !DILocation(line: 1111, column: 34, scope: !1813, atomGroup: 128, atomRank: 2)
!2095 = !DILocation(line: 1111, column: 27, scope: !1813)
!2096 = !DILocation(line: 1111, column: 31, scope: !1813, atomGroup: 128, atomRank: 1)
!2097 = !DILocation(line: 1111, column: 104, scope: !2098, atomGroup: 129, atomRank: 2)
!2098 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1111, column: 82)
!2099 = !DILocation(line: 1111, column: 104, scope: !2098, atomGroup: 129, atomRank: 1)
!2100 = !DILocation(line: 1112, column: 20, scope: !1813)
!2101 = !DILocation(line: 1112, column: 20, scope: !1813, atomGroup: 131, atomRank: 2)
!2102 = !DILocation(line: 1112, column: 20, scope: !1813, atomGroup: 131, atomRank: 1)
!2103 = !DILocation(line: 1113, column: 9, scope: !1813, atomGroup: 132, atomRank: 1)
!2104 = !DILocation(line: 1115, column: 34, scope: !2105)
!2105 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1115, column: 13)
!2106 = !DILocation(line: 1115, column: 52, scope: !2105)
!2107 = !DILocation(line: 1115, column: 13, scope: !2105)
!2108 = !DILocation(line: 1115, column: 60, scope: !2105, atomGroup: 133, atomRank: 2)
!2109 = !DILocation(line: 1115, column: 60, scope: !2105, atomGroup: 133, atomRank: 1)
!2110 = !DILocation(line: 1115, column: 103, scope: !2111)
!2111 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1115, column: 85)
!2112 = !DILocation(line: 1115, column: 110, scope: !2111, atomGroup: 135, atomRank: 2)
!2113 = !DILocation(line: 1115, column: 110, scope: !2111, atomGroup: 135, atomRank: 1)
!2114 = !DILocation(line: 1116, column: 72, scope: !1813)
!2115 = !DILocation(line: 1116, column: 81, scope: !1813)
!2116 = !DILocation(line: 1116, column: 44, scope: !1813)
!2117 = !DILocation(line: 1116, column: 27, scope: !1813)
!2118 = !DILocation(line: 1116, column: 32, scope: !1813)
!2119 = !DILocation(line: 1116, column: 32, scope: !1813, atomGroup: 137, atomRank: 2)
!2120 = !DILocation(line: 1116, column: 32, scope: !1813, atomGroup: 137, atomRank: 1)
!2121 = !DILocation(line: 1117, column: 20, scope: !1813)
!2122 = !DILocation(line: 1117, column: 20, scope: !1813, atomGroup: 138, atomRank: 2)
!2123 = !DILocation(line: 1117, column: 20, scope: !1813, atomGroup: 138, atomRank: 1)
!2124 = !DILocation(line: 1118, column: 9, scope: !1813, atomGroup: 139, atomRank: 1)
!2125 = !DILocation(line: 1120, column: 48, scope: !1813)
!2126 = !DILocation(line: 1120, column: 66, scope: !1813)
!2127 = !DILocation(line: 1120, column: 34, scope: !1813, atomGroup: 140, atomRank: 2)
!2128 = !DILocation(line: 1120, column: 27, scope: !1813)
!2129 = !DILocation(line: 1120, column: 31, scope: !1813, atomGroup: 140, atomRank: 1)
!2130 = !DILocation(line: 1120, column: 104, scope: !2131, atomGroup: 141, atomRank: 2)
!2131 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1120, column: 82)
!2132 = !DILocation(line: 1120, column: 104, scope: !2131, atomGroup: 141, atomRank: 1)
!2133 = !DILocation(line: 1121, column: 20, scope: !1813)
!2134 = !DILocation(line: 1121, column: 20, scope: !1813, atomGroup: 143, atomRank: 2)
!2135 = !DILocation(line: 1121, column: 20, scope: !1813, atomGroup: 143, atomRank: 1)
!2136 = !DILocation(line: 1122, column: 9, scope: !1813, atomGroup: 144, atomRank: 1)
!2137 = !DILocation(line: 1124, column: 34, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1124, column: 13)
!2139 = !DILocation(line: 1124, column: 52, scope: !2138)
!2140 = !DILocation(line: 1124, column: 13, scope: !2138)
!2141 = !DILocation(line: 1124, column: 60, scope: !2138, atomGroup: 145, atomRank: 2)
!2142 = !DILocation(line: 1124, column: 60, scope: !2138, atomGroup: 145, atomRank: 1)
!2143 = !DILocation(line: 1124, column: 103, scope: !2144)
!2144 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1124, column: 85)
!2145 = !DILocation(line: 1124, column: 110, scope: !2144, atomGroup: 147, atomRank: 2)
!2146 = !DILocation(line: 1124, column: 110, scope: !2144, atomGroup: 147, atomRank: 1)
!2147 = !DILocation(line: 1125, column: 20, scope: !1813)
!2148 = !DILocation(line: 1125, column: 20, scope: !1813, atomGroup: 149, atomRank: 2)
!2149 = !DILocation(line: 1125, column: 20, scope: !1813, atomGroup: 149, atomRank: 1)
!2150 = !DILocation(line: 1126, column: 9, scope: !1813, atomGroup: 150, atomRank: 1)
!2151 = !DILocation(line: 1128, column: 48, scope: !1813)
!2152 = !DILocation(line: 1128, column: 66, scope: !1813)
!2153 = !DILocation(line: 1128, column: 34, scope: !1813, atomGroup: 151, atomRank: 2)
!2154 = !DILocation(line: 1128, column: 27, scope: !1813)
!2155 = !DILocation(line: 1128, column: 31, scope: !1813, atomGroup: 151, atomRank: 1)
!2156 = !DILocation(line: 1128, column: 98, scope: !2157, atomGroup: 152, atomRank: 2)
!2157 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1128, column: 76)
!2158 = !DILocation(line: 1128, column: 98, scope: !2157, atomGroup: 152, atomRank: 1)
!2159 = !DILocation(line: 1129, column: 20, scope: !1813)
!2160 = !DILocation(line: 1129, column: 20, scope: !1813, atomGroup: 154, atomRank: 2)
!2161 = !DILocation(line: 1129, column: 20, scope: !1813, atomGroup: 154, atomRank: 1)
!2162 = !DILocation(line: 1130, column: 9, scope: !1813, atomGroup: 155, atomRank: 1)
!2163 = !DILocation(line: 1132, column: 34, scope: !2164)
!2164 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1132, column: 13)
!2165 = !DILocation(line: 1132, column: 52, scope: !2164)
!2166 = !DILocation(line: 1132, column: 13, scope: !2164)
!2167 = !DILocation(line: 1132, column: 60, scope: !2164, atomGroup: 156, atomRank: 2)
!2168 = !DILocation(line: 1132, column: 60, scope: !2164, atomGroup: 156, atomRank: 1)
!2169 = !DILocation(line: 1132, column: 103, scope: !2170)
!2170 = distinct !DILexicalBlock(scope: !1813, file: !13, line: 1132, column: 85)
!2171 = !DILocation(line: 1132, column: 110, scope: !2170, atomGroup: 158, atomRank: 2)
!2172 = !DILocation(line: 1132, column: 110, scope: !2170, atomGroup: 158, atomRank: 1)
!2173 = !DILocation(line: 1133, column: 20, scope: !1813)
!2174 = !DILocation(line: 1133, column: 20, scope: !1813, atomGroup: 160, atomRank: 2)
!2175 = !DILocation(line: 1133, column: 20, scope: !1813, atomGroup: 160, atomRank: 1)
!2176 = !DILocation(line: 1134, column: 9, scope: !1813, atomGroup: 161, atomRank: 1)
!2177 = !DILocation(line: 0, scope: !1813)
!2178 = !DILocation(line: 1138, column: 1, scope: !1787, atomGroup: 163, atomRank: 1)
