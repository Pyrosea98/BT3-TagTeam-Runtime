; ModuleID = '/src/port/build/gen/src/src/battle/col_a.c'
source_filename = "/src/port/build/gen/src/src/battle/col_a.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.ColMesh = type { i32, i32, i32, i32, i32, i32 }
%struct.ColVec = type { float, float, float, float }
%struct.ColPoly = type { i32, [3 x i32], %struct.ColVec }
%struct.TdState = type { i32, i32, i32, i32, [64 x %struct.TdScar] }
%struct.TdScar = type { float, float, float, float, float, float, float, float, float, i32, i32, i32 }
%struct.ColNode = type { %struct.ColBox, i32, i32 }
%struct.ColBox = type { [3 x float], [3 x float] }
%struct.ColMat3 = type { [3 x [3 x float]], [12 x i8] }
%struct.ColVecA = type { [4 x float] }

@sTdCollisionMesh = internal global %struct.ColMesh zeroinitializer, align 4, !dbg !0
@sTdCollisionVertices = internal global [3 x %struct.ColVec] zeroinitializer, align 16, !dbg !54
@gColMeshBase = external local_unnamed_addr global i32, align 4
@sTdCollisionPoly = internal global %struct.ColPoly zeroinitializer, align 16, !dbg !51
@gColWalkBuf = external local_unnamed_addr global i32, align 4
@gColWalkCount = external local_unnamed_addr global i32, align 4
@gColWalkMax = external local_unnamed_addr global i32, align 4
@gColWalkCb = external local_unnamed_addr global i32, align 4
@gColWalkCtx = external local_unnamed_addr global i32, align 4
@sTdCollisionState = internal global %struct.TdState zeroinitializer, align 4, !dbg !57
@sTdQueryBox = internal unnamed_addr global i32 0, align 4, !dbg !94
@sTdCollisionCb = internal unnamed_addr global i32 0, align 4, !dbg !86
@sTdCollisionCtx = internal unnamed_addr global i32 0, align 4, !dbg !89
@sTdCollisionHit = internal unnamed_addr global i32 0, align 4, !dbg !92
@gPortTerrainStaticWalk = common dso_local local_unnamed_addr global i32 0, align 4, !dbg !97
@gStgColMesh = external local_unnamed_addr global i32, align 4
@gColWalkBox = external local_unnamed_addr global i32, align 4
@D_002FEBA8 = external local_unnamed_addr global [0 x float], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColBox_SetCenterHalf(ptr noundef writeonly captures(none) initializes((0, 24)) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !116 {
    #dbg_value(ptr %0, !122, !DIExpression(), !125)
    #dbg_value(ptr %1, !123, !DIExpression(), !125)
    #dbg_value(ptr %2, !124, !DIExpression(), !125)
  %4 = load float, ptr %1, align 16, !dbg !126
  %5 = load float, ptr %2, align 16, !dbg !127
  %6 = fsub float %4, %5, !dbg !128
  store float %6, ptr %0, align 4, !dbg !129
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !130
  %8 = load float, ptr %7, align 4, !dbg !130
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !131
  %10 = load float, ptr %9, align 4, !dbg !131
  %11 = fsub float %8, %10, !dbg !132
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !133
  store float %11, ptr %12, align 4, !dbg !134
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !135
  %14 = load float, ptr %13, align 8, !dbg !135
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !136
  %16 = load float, ptr %15, align 8, !dbg !136
  %17 = fsub float %14, %16, !dbg !137
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !138
  store float %17, ptr %18, align 4, !dbg !139
  %19 = load float, ptr %1, align 16, !dbg !140
  %20 = load float, ptr %2, align 16, !dbg !141
  %21 = fadd float %19, %20, !dbg !142
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !143
  store float %21, ptr %22, align 4, !dbg !144
  %23 = load float, ptr %7, align 4, !dbg !145
  %24 = load float, ptr %9, align 4, !dbg !146
  %25 = fadd float %23, %24, !dbg !147
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !148
  store float %25, ptr %26, align 4, !dbg !149
  %27 = load float, ptr %13, align 8, !dbg !150
  %28 = load float, ptr %15, align 8, !dbg !151
  %29 = fadd float %27, %28, !dbg !152
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !153
  store float %29, ptr %30, align 4, !dbg !154
  ret void, !dbg !155
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColBox_AddPoint(ptr noundef captures(none) %0, ptr noundef captures(none) initializes((12, 16)) %1) local_unnamed_addr #0 !dbg !156 {
    #dbg_value(ptr %0, !160, !DIExpression(), !162)
    #dbg_value(ptr %1, !161, !DIExpression(), !162)
  %3 = load float, ptr %1, align 16, !dbg !163
  %4 = load float, ptr %0, align 4, !dbg !165
  %5 = fcmp olt float %3, %4, !dbg !166
  br i1 %5, label %6, label %8, !dbg !167

6:                                                ; preds = %2
  store float %3, ptr %0, align 4, !dbg !168
  %7 = load float, ptr %1, align 16, !dbg !170
  br label %8, !dbg !172

8:                                                ; preds = %6, %2
  %9 = phi float [ %7, %6 ], [ %3, %2 ], !dbg !170
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !173
  %11 = load float, ptr %10, align 4, !dbg !174
  %12 = fcmp olt float %11, %9, !dbg !175
  br i1 %12, label %13, label %14, !dbg !176

13:                                               ; preds = %8
  store float %9, ptr %10, align 4, !dbg !177
  br label %14, !dbg !179

14:                                               ; preds = %13, %8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !180
  %16 = load float, ptr %15, align 4, !dbg !180
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !182
  %18 = load float, ptr %17, align 4, !dbg !182
  %19 = fcmp olt float %16, %18, !dbg !183
  br i1 %19, label %20, label %22, !dbg !184

20:                                               ; preds = %14
  store float %16, ptr %17, align 4, !dbg !185
  %21 = load float, ptr %15, align 4, !dbg !187
  br label %22, !dbg !189

22:                                               ; preds = %20, %14
  %23 = phi float [ %21, %20 ], [ %16, %14 ], !dbg !187
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !190
  %25 = load float, ptr %24, align 4, !dbg !190
  %26 = fcmp olt float %25, %23, !dbg !191
  br i1 %26, label %27, label %28, !dbg !192

27:                                               ; preds = %22
  store float %23, ptr %24, align 4, !dbg !193
  br label %28, !dbg !195

28:                                               ; preds = %27, %22
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !196
  %30 = load float, ptr %29, align 8, !dbg !196
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !198
  %32 = load float, ptr %31, align 4, !dbg !198
  %33 = fcmp olt float %30, %32, !dbg !199
  br i1 %33, label %34, label %36, !dbg !200

34:                                               ; preds = %28
  store float %30, ptr %31, align 4, !dbg !201
  %35 = load float, ptr %29, align 8, !dbg !203
  br label %36, !dbg !205

36:                                               ; preds = %34, %28
  %37 = phi float [ %35, %34 ], [ %30, %28 ], !dbg !203
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !206
  %39 = load float, ptr %38, align 4, !dbg !206
  %40 = fcmp olt float %39, %37, !dbg !207
  br i1 %40, label %41, label %42, !dbg !208

41:                                               ; preds = %36
  store float %37, ptr %38, align 4, !dbg !209
  br label %42, !dbg !211

42:                                               ; preds = %41, %36
  %43 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !212
  store float 1.000000e+00, ptr %43, align 4, !dbg !213
  ret void, !dbg !214
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColBox_AddPointKeepW(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !215 {
    #dbg_value(ptr %0, !217, !DIExpression(), !219)
    #dbg_value(ptr %1, !218, !DIExpression(), !219)
  %3 = load float, ptr %1, align 16, !dbg !220
  %4 = load float, ptr %0, align 4, !dbg !222
  %5 = fcmp olt float %3, %4, !dbg !223
  br i1 %5, label %6, label %8, !dbg !224

6:                                                ; preds = %2
  store float %3, ptr %0, align 4, !dbg !225
  %7 = load float, ptr %1, align 16, !dbg !227
  br label %8, !dbg !229

8:                                                ; preds = %6, %2
  %9 = phi float [ %7, %6 ], [ %3, %2 ], !dbg !227
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !230
  %11 = load float, ptr %10, align 4, !dbg !231
  %12 = fcmp olt float %11, %9, !dbg !232
  br i1 %12, label %13, label %14, !dbg !233

13:                                               ; preds = %8
  store float %9, ptr %10, align 4, !dbg !234
  br label %14, !dbg !236

14:                                               ; preds = %13, %8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !237
  %16 = load float, ptr %15, align 4, !dbg !237
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !239
  %18 = load float, ptr %17, align 4, !dbg !239
  %19 = fcmp olt float %16, %18, !dbg !240
  br i1 %19, label %20, label %22, !dbg !241

20:                                               ; preds = %14
  store float %16, ptr %17, align 4, !dbg !242
  %21 = load float, ptr %15, align 4, !dbg !244
  br label %22, !dbg !246

22:                                               ; preds = %20, %14
  %23 = phi float [ %21, %20 ], [ %16, %14 ], !dbg !244
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !247
  %25 = load float, ptr %24, align 4, !dbg !247
  %26 = fcmp olt float %25, %23, !dbg !248
  br i1 %26, label %27, label %28, !dbg !249

27:                                               ; preds = %22
  store float %23, ptr %24, align 4, !dbg !250
  br label %28, !dbg !252

28:                                               ; preds = %27, %22
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !253
  %30 = load float, ptr %29, align 8, !dbg !253
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !255
  %32 = load float, ptr %31, align 4, !dbg !255
  %33 = fcmp olt float %30, %32, !dbg !256
  br i1 %33, label %34, label %36, !dbg !257

34:                                               ; preds = %28
  store float %30, ptr %31, align 4, !dbg !258
  %35 = load float, ptr %29, align 8, !dbg !260
  br label %36, !dbg !262

36:                                               ; preds = %34, %28
  %37 = phi float [ %35, %34 ], [ %30, %28 ], !dbg !260
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !263
  %39 = load float, ptr %38, align 4, !dbg !263
  %40 = fcmp olt float %39, %37, !dbg !264
  br i1 %40, label %41, label %42, !dbg !265

41:                                               ; preds = %36
  store float %37, ptr %38, align 4, !dbg !266
  br label %42, !dbg !268

42:                                               ; preds = %41, %36
  ret void, !dbg !269
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColBox_GetCenter(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) initializes((0, 16)) %1) local_unnamed_addr #0 !dbg !270 {
    #dbg_value(ptr %0, !272, !DIExpression(), !274)
    #dbg_value(ptr %1, !273, !DIExpression(), !274)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !275
  %4 = load float, ptr %3, align 4, !dbg !276
  %5 = load float, ptr %0, align 4, !dbg !277
  %6 = fadd float %4, %5, !dbg !278
  %7 = fmul float %6, 5.000000e-01, !dbg !279
  store float %7, ptr %1, align 16, !dbg !280
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !281
  %9 = load float, ptr %8, align 4, !dbg !281
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !282
  %11 = load float, ptr %10, align 4, !dbg !282
  %12 = fadd float %9, %11, !dbg !283
  %13 = fmul float %12, 5.000000e-01, !dbg !284
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !285
  store float %13, ptr %14, align 4, !dbg !286
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !287
  %16 = load float, ptr %15, align 4, !dbg !287
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !288
  %18 = load float, ptr %17, align 4, !dbg !288
  %19 = fadd float %16, %18, !dbg !289
  %20 = fmul float %19, 5.000000e-01, !dbg !290
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !291
  store float %20, ptr %21, align 8, !dbg !292
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !293
  store float 1.000000e+00, ptr %22, align 4, !dbg !294
  ret void, !dbg !295
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColBox_GetHalf(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) initializes((0, 16)) %1) local_unnamed_addr #0 !dbg !296 {
    #dbg_value(ptr %0, !298, !DIExpression(), !300)
    #dbg_value(ptr %1, !299, !DIExpression(), !300)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !301
  %4 = load float, ptr %3, align 4, !dbg !302
  %5 = load float, ptr %0, align 4, !dbg !303
  %6 = fsub float %4, %5, !dbg !304
  %7 = fmul float %6, 5.000000e-01, !dbg !305
  store float %7, ptr %1, align 16, !dbg !306
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !307
  %9 = load float, ptr %8, align 4, !dbg !307
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !308
  %11 = load float, ptr %10, align 4, !dbg !308
  %12 = fsub float %9, %11, !dbg !309
  %13 = fmul float %12, 5.000000e-01, !dbg !310
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !311
  store float %13, ptr %14, align 4, !dbg !312
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !313
  %16 = load float, ptr %15, align 4, !dbg !313
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !314
  %18 = load float, ptr %17, align 4, !dbg !314
  %19 = fsub float %16, %18, !dbg !315
  %20 = fmul float %19, 5.000000e-01, !dbg !316
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !317
  store float %20, ptr %21, align 8, !dbg !318
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !319
  store float 1.000000e+00, ptr %22, align 4, !dbg !320
  ret void, !dbg !321
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColBox_GetSize(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) initializes((0, 16)) %1) local_unnamed_addr #0 !dbg !322 {
    #dbg_value(ptr %0, !324, !DIExpression(), !326)
    #dbg_value(ptr %1, !325, !DIExpression(), !326)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !327
  %4 = load float, ptr %3, align 4, !dbg !328
  %5 = load float, ptr %0, align 4, !dbg !329
  %6 = fsub float %4, %5, !dbg !330
  store float %6, ptr %1, align 16, !dbg !331
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !332
  %8 = load float, ptr %7, align 4, !dbg !332
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !333
  %10 = load float, ptr %9, align 4, !dbg !333
  %11 = fsub float %8, %10, !dbg !334
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !335
  store float %11, ptr %12, align 4, !dbg !336
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !337
  %14 = load float, ptr %13, align 4, !dbg !337
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !338
  %16 = load float, ptr %15, align 4, !dbg !338
  %17 = fsub float %14, %16, !dbg !339
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !340
  store float %17, ptr %18, align 8, !dbg !341
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !342
  store float 1.000000e+00, ptr %19, align 4, !dbg !343
  ret void, !dbg !344
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ColBox_HasVolume(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !345 {
    #dbg_value(ptr %0, !349, !DIExpression(), !350)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !351
  %3 = load float, ptr %2, align 4, !dbg !353
  %4 = load float, ptr %0, align 4, !dbg !354
  %5 = fadd float %4, 0x3EB0C6F7A0000000, !dbg !355
  %6 = fcmp olt float %3, %5, !dbg !356
  br i1 %6, label %22, label %7, !dbg !357

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !358
  %9 = load float, ptr %8, align 4, !dbg !358
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !359
  %11 = load float, ptr %10, align 4, !dbg !359
  %12 = fadd float %11, 0x3EB0C6F7A0000000, !dbg !360
  %13 = fcmp olt float %9, %12, !dbg !361
  br i1 %13, label %22, label %14, !dbg !362

14:                                               ; preds = %7
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !363
  %16 = load float, ptr %15, align 4, !dbg !363
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !364
  %18 = load float, ptr %17, align 4, !dbg !364
  %19 = fadd float %18, 0x3EB0C6F7A0000000, !dbg !365
  %20 = fcmp olt float %16, %19, !dbg !366
  br i1 %20, label %22, label %21, !dbg !367

21:                                               ; preds = %14
  br label %22, !dbg !368

22:                                               ; preds = %1, %7, %14, %21
  %23 = phi i32 [ 1, %21 ], [ 0, %14 ], [ 0, %7 ], [ 0, %1 ], !dbg !350
  ret i32 %23, !dbg !369
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ColBox_ContainsPoint(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !370 {
    #dbg_value(ptr %0, !374, !DIExpression(), !377)
    #dbg_value(ptr %1, !375, !DIExpression(), !377)
    #dbg_value(i32 0, !376, !DIExpression(), !377)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !378
  %4 = load float, ptr %3, align 4, !dbg !380
  %5 = load float, ptr %1, align 16, !dbg !381
  %6 = fcmp olt float %4, %5, !dbg !382
  br i1 %6, label %31, label %7, !dbg !383

7:                                                ; preds = %2
  %8 = load float, ptr %0, align 4, !dbg !384
  %9 = fcmp olt float %5, %8, !dbg !385
  br i1 %9, label %31, label %10, !dbg !386

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !387
  %12 = load float, ptr %11, align 4, !dbg !387
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !388
  %14 = load float, ptr %13, align 4, !dbg !388
  %15 = fcmp olt float %12, %14, !dbg !389
  br i1 %15, label %31, label %16, !dbg !390

16:                                               ; preds = %10
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !391
  %18 = load float, ptr %17, align 4, !dbg !391
  %19 = fcmp olt float %14, %18, !dbg !392
  br i1 %19, label %31, label %20, !dbg !393

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !394
  %22 = load float, ptr %21, align 4, !dbg !394
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !395
  %24 = load float, ptr %23, align 8, !dbg !395
  %25 = fcmp olt float %22, %24, !dbg !396
  br i1 %25, label %31, label %26, !dbg !397

26:                                               ; preds = %20
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !398
  %28 = load float, ptr %27, align 4, !dbg !398
  %29 = fcmp olt float %24, %28, !dbg !399
  br i1 %29, label %31, label %30, !dbg !400

30:                                               ; preds = %26
    #dbg_value(i32 1, !376, !DIExpression(), !377)
  br label %31, !dbg !401

31:                                               ; preds = %30, %26, %20, %16, %10, %7, %2
  %32 = phi i32 [ 0, %2 ], [ 0, %7 ], [ 0, %10 ], [ 0, %16 ], [ 0, %20 ], [ 0, %26 ], [ 1, %30 ], !dbg !377
    #dbg_value(i32 %32, !376, !DIExpression(), !377)
  ret i32 %32, !dbg !403
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ColNode_IsLeaf(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !404 {
    #dbg_value(ptr %0, !408, !DIExpression(), !409)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !410
  %3 = load i32, ptr %2, align 4, !dbg !410
  %4 = icmp eq i32 %3, -1, !dbg !411
  %5 = zext i1 %4 to i32, !dbg !412
  ret i32 %5, !dbg !413
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ColNode_IsEmptyLeaf(ptr noundef readonly captures(none) %0) local_unnamed_addr #1 !dbg !414 {
    #dbg_value(ptr %0, !416, !DIExpression(), !418)
    #dbg_value(i32 0, !417, !DIExpression(), !418)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !419
  %3 = load i32, ptr %2, align 4, !dbg !419
  %4 = icmp eq i32 %3, -1, !dbg !421
  br i1 %4, label %5, label %10, !dbg !422

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !423
  %7 = load i32, ptr %6, align 4, !dbg !423
  %8 = icmp eq i32 %7, -1, !dbg !425
  %9 = zext i1 %8 to i32, !dbg !426
    #dbg_value(i32 %9, !417, !DIExpression(), !418)
  br label %10, !dbg !427

10:                                               ; preds = %5, %1
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !418
    #dbg_value(i32 %11, !417, !DIExpression(), !418)
  ret i32 %11, !dbg !428
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColMesh_GetPolyVerts(ptr noundef readonly captures(address) %0, ptr noundef readonly captures(none) %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) local_unnamed_addr #3 !dbg !429 {
    #dbg_value(ptr %0, !435, !DIExpression(), !441)
    #dbg_value(ptr %1, !436, !DIExpression(), !441)
    #dbg_value(ptr %2, !437, !DIExpression(), !441)
    #dbg_value(ptr %3, !438, !DIExpression(), !441)
    #dbg_value(ptr %4, !439, !DIExpression(), !441)
  %6 = icmp eq ptr %0, @sTdCollisionMesh, !dbg !442
  br i1 %6, label %7, label %8, !dbg !444

7:                                                ; preds = %5
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef nonnull @sTdCollisionVertices) #14, !dbg !445
  tail call void @Vec4_Copy(ptr noundef %3, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 16)) #14, !dbg !447
  br label %25, !dbg !448

8:                                                ; preds = %5
  %9 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !449
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !450
  %11 = load i32, ptr %10, align 4, !dbg !450
  %12 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %11, !dbg !451
    #dbg_value(ptr addrspace(271) %12, !440, !DIExpression(), !441)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !452
  %14 = load i32, ptr %13, align 4, !dbg !453
  %15 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %12, i32 %14, !dbg !454
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !455
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %16) #14, !dbg !456
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !457
  %18 = load i32, ptr %17, align 4, !dbg !457
  %19 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %12, i32 %18, !dbg !458
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !459
  tail call void @Vec4_Copy(ptr noundef %3, ptr noundef %20) #14, !dbg !460
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !461
  %22 = load i32, ptr %21, align 4, !dbg !461
  %23 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %12, i32 %22, !dbg !462
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !463
  br label %25, !dbg !464

25:                                               ; preds = %8, %7
  %26 = phi ptr [ %24, %8 ], [ getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 32), %7 ]
  tail call void @Vec4_Copy(ptr noundef %4, ptr noundef %26) #14, !dbg !441
  ret void, !dbg !465
}

; Function Attrs: noimplicitfloat
declare !dbg !466 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @ColMesh_GetPoly(ptr noundef readonly captures(address) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !469 {
    #dbg_value(ptr %0, !473, !DIExpression(), !476)
    #dbg_value(i32 %1, !474, !DIExpression(), !476)
  %3 = icmp eq ptr %0, @sTdCollisionMesh, !dbg !477
  br i1 %3, label %11, label %4, !dbg !479

4:                                                ; preds = %2
  %5 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !480
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !481
  %7 = load i32, ptr %6, align 4, !dbg !481
  %8 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %7, !dbg !482
    #dbg_value(ptr addrspace(271) %8, !475, !DIExpression(), !476)
  %9 = getelementptr inbounds %struct.ColPoly, ptr addrspace(271) %8, i32 %1, !dbg !483
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !484
  br label %11, !dbg !485

11:                                               ; preds = %2, %4
  %12 = phi ptr [ %10, %4 ], [ @sTdCollisionPoly, %2 ], !dbg !476
  ret ptr %12, !dbg !486
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ColMesh_SetBase(ptr noundef %0) local_unnamed_addr #6 !dbg !487 {
    #dbg_value(ptr %0, !492, !DIExpression(), !493)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !494
  store ptr addrspace(271) %2, ptr @gColMeshBase, align 4, !dbg !495
  ret void, !dbg !496
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @ColObb_Init(ptr noundef writeonly captures(none) initializes((0, 32), (144, 272)) %0, ptr noundef readonly captures(none) %1, float noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !497 {
    #dbg_value(ptr %0, !517, !DIExpression(), !522)
    #dbg_value(ptr %1, !518, !DIExpression(), !522)
    #dbg_value(float %2, !519, !DIExpression(), !522)
    #dbg_value(float %3, !520, !DIExpression(), !522)
    #dbg_value(float %4, !521, !DIExpression(), !522)
  %6 = load float, ptr %1, align 16, !dbg !523
  store float %6, ptr %0, align 16, !dbg !524
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !525
  %8 = load float, ptr %7, align 4, !dbg !526
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !527
  store float %8, ptr %9, align 4, !dbg !528
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !529
  %11 = load float, ptr %10, align 8, !dbg !530
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !531
  store float %11, ptr %12, align 8, !dbg !532
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !533
  store float 1.000000e+00, ptr %13, align 4, !dbg !534
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !535
  store float %2, ptr %14, align 16, !dbg !536
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !537
  store float %3, ptr %15, align 4, !dbg !538
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !539
  store float %4, ptr %16, align 8, !dbg !540
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !541
  store float 1.000000e+00, ptr %17, align 4, !dbg !542
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !543
  store float %2, ptr %18, align 16, !dbg !544
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 148, !dbg !545
  store float %3, ptr %19, align 4, !dbg !546
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 152, !dbg !547
  store float %4, ptr %20, align 8, !dbg !548
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !549
  store float 1.000000e+00, ptr %21, align 4, !dbg !550
  %22 = fneg float %2, !dbg !551
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !552
  store float %22, ptr %23, align 16, !dbg !553
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !554
  store float %3, ptr %24, align 4, !dbg !555
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !556
  store float %4, ptr %25, align 8, !dbg !557
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 172, !dbg !558
  store float 1.000000e+00, ptr %26, align 4, !dbg !559
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !560
  store float %2, ptr %27, align 16, !dbg !561
  %28 = fneg float %3, !dbg !562
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !563
  store float %28, ptr %29, align 4, !dbg !564
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !565
  store float %4, ptr %30, align 8, !dbg !566
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !567
  store float 1.000000e+00, ptr %31, align 4, !dbg !568
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !569
  store float %22, ptr %32, align 16, !dbg !570
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 196, !dbg !571
  store float %28, ptr %33, align 4, !dbg !572
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 200, !dbg !573
  store float %4, ptr %34, align 8, !dbg !574
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 204, !dbg !575
  store float 1.000000e+00, ptr %35, align 4, !dbg !576
  %36 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !577
  store float %2, ptr %36, align 16, !dbg !578
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 212, !dbg !579
  store float %3, ptr %37, align 4, !dbg !580
  %38 = fneg float %4, !dbg !581
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !582
  store float %38, ptr %39, align 8, !dbg !583
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !584
  store float 1.000000e+00, ptr %40, align 4, !dbg !585
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !586
  store float %22, ptr %41, align 16, !dbg !587
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 228, !dbg !588
  store float %3, ptr %42, align 4, !dbg !589
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 232, !dbg !590
  store float %38, ptr %43, align 8, !dbg !591
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 236, !dbg !592
  store float 1.000000e+00, ptr %44, align 4, !dbg !593
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !594
  store float %2, ptr %45, align 16, !dbg !595
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 244, !dbg !596
  store float %28, ptr %46, align 4, !dbg !597
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 248, !dbg !598
  store float %38, ptr %47, align 8, !dbg !599
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 252, !dbg !600
  store float 1.000000e+00, ptr %48, align 4, !dbg !601
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !602
  store float %22, ptr %49, align 16, !dbg !603
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 260, !dbg !604
  store float %28, ptr %50, align 4, !dbg !605
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 264, !dbg !606
  store float %38, ptr %51, align 8, !dbg !607
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !608
  store float 1.000000e+00, ptr %52, align 4, !dbg !609
  ret void, !dbg !610
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColObb_Update(ptr noundef %0, ptr noundef %1) local_unnamed_addr #3 !dbg !611 {
    #dbg_value(ptr %0, !615, !DIExpression(), !617)
    #dbg_value(ptr %1, !616, !DIExpression(), !617)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !618
  tail call void @Mtx_Copy(ptr noundef nonnull %3, ptr noundef %1) #14, !dbg !619
  %4 = load float, ptr %3, align 16, !dbg !620
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !621
  store float %4, ptr %5, align 16, !dbg !622
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !623
  %7 = load float, ptr %6, align 4, !dbg !624
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !625
  store float %7, ptr %8, align 4, !dbg !626
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !627
  %10 = load float, ptr %9, align 8, !dbg !628
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !629
  store float %10, ptr %11, align 8, !dbg !630
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !631
  %13 = load float, ptr %12, align 16, !dbg !632
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !633
  store float %13, ptr %14, align 16, !dbg !634
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !635
  %16 = load float, ptr %15, align 4, !dbg !636
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !637
  store float %16, ptr %17, align 4, !dbg !638
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !639
  %19 = load float, ptr %18, align 8, !dbg !640
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !641
  store float %19, ptr %20, align 8, !dbg !642
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !643
  %22 = load float, ptr %21, align 16, !dbg !644
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !645
  store float %22, ptr %23, align 16, !dbg !646
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !647
  %25 = load float, ptr %24, align 4, !dbg !648
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !649
  store float %25, ptr %26, align 4, !dbg !650
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !651
  %28 = load float, ptr %27, align 8, !dbg !652
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !653
  store float %28, ptr %29, align 8, !dbg !654
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 128, !dbg !655
  %31 = load float, ptr %30, align 16, !dbg !656
  store float %31, ptr %0, align 16, !dbg !657
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 132, !dbg !658
  %33 = load float, ptr %32, align 4, !dbg !659
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !660
  store float %33, ptr %34, align 4, !dbg !661
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 136, !dbg !662
  %36 = load float, ptr %35, align 8, !dbg !663
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !664
  store float %36, ptr %37, align 8, !dbg !665
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 272, !dbg !666
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 144, !dbg !667
  tail call void @Mtx_MulVec4(ptr noundef nonnull %38, ptr noundef nonnull %3, ptr noundef nonnull %39) #14, !dbg !668
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 288, !dbg !669
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !670
  tail call void @Mtx_MulVec4(ptr noundef nonnull %40, ptr noundef nonnull %3, ptr noundef nonnull %41) #14, !dbg !671
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 304, !dbg !672
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !673
  tail call void @Mtx_MulVec4(ptr noundef nonnull %42, ptr noundef nonnull %3, ptr noundef nonnull %43) #14, !dbg !674
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !675
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !676
  tail call void @Mtx_MulVec4(ptr noundef nonnull %44, ptr noundef nonnull %3, ptr noundef nonnull %45) #14, !dbg !677
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 336, !dbg !678
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 208, !dbg !679
  tail call void @Mtx_MulVec4(ptr noundef nonnull %46, ptr noundef nonnull %3, ptr noundef nonnull %47) #14, !dbg !680
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 352, !dbg !681
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !682
  tail call void @Mtx_MulVec4(ptr noundef nonnull %48, ptr noundef nonnull %3, ptr noundef nonnull %49) #14, !dbg !683
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 368, !dbg !684
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 240, !dbg !685
  tail call void @Mtx_MulVec4(ptr noundef nonnull %50, ptr noundef nonnull %3, ptr noundef nonnull %51) #14, !dbg !686
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 384, !dbg !687
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 256, !dbg !688
  tail call void @Mtx_MulVec4(ptr noundef nonnull %52, ptr noundef nonnull %3, ptr noundef nonnull %53) #14, !dbg !689
  ret void, !dbg !690
}

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !694 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ColBox_Overlaps(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !697 {
    #dbg_value(ptr %0, !701, !DIExpression(), !704)
    #dbg_value(ptr %1, !702, !DIExpression(), !704)
    #dbg_value(i32 0, !703, !DIExpression(), !704)
  %3 = load float, ptr %0, align 4, !dbg !705
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !707
  %5 = load float, ptr %4, align 4, !dbg !708
  %6 = fcmp ogt float %3, %5, !dbg !709
  br i1 %6, label %37, label %7, !dbg !710

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !711
  %9 = load float, ptr %8, align 4, !dbg !712
  %10 = load float, ptr %1, align 4, !dbg !713
  %11 = fcmp olt float %9, %10, !dbg !714
  br i1 %11, label %37, label %12, !dbg !715

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !716
  %14 = load float, ptr %13, align 4, !dbg !716
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !717
  %16 = load float, ptr %15, align 4, !dbg !717
  %17 = fcmp ogt float %14, %16, !dbg !718
  br i1 %17, label %37, label %18, !dbg !719

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !720
  %20 = load float, ptr %19, align 4, !dbg !720
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !721
  %22 = load float, ptr %21, align 4, !dbg !721
  %23 = fcmp olt float %20, %22, !dbg !722
  br i1 %23, label %37, label %24, !dbg !723

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !724
  %26 = load float, ptr %25, align 4, !dbg !724
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !725
  %28 = load float, ptr %27, align 4, !dbg !725
  %29 = fcmp ogt float %26, %28, !dbg !726
  br i1 %29, label %37, label %30, !dbg !727

30:                                               ; preds = %24
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !728
  %32 = load float, ptr %31, align 4, !dbg !728
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !729
  %34 = load float, ptr %33, align 4, !dbg !729
  %35 = fcmp olt float %32, %34, !dbg !730
  br i1 %35, label %37, label %36, !dbg !731

36:                                               ; preds = %30
    #dbg_value(i32 1, !703, !DIExpression(), !704)
  br label %37, !dbg !732

37:                                               ; preds = %36, %30, %24, %18, %12, %7, %2
  %38 = phi i32 [ 0, %2 ], [ 0, %7 ], [ 0, %12 ], [ 0, %18 ], [ 0, %24 ], [ 0, %30 ], [ 1, %36 ], !dbg !704
    #dbg_value(i32 %38, !703, !DIExpression(), !704)
  ret i32 %38, !dbg !734
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local range(i32 0, 2) i32 @ColBox_ClipRay(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !735 {
  %4 = alloca [3 x float], align 4, !DIAssignID !764
    #dbg_assign(i1 poison, !759, !DIExpression(), !764, ptr %4, !DIExpression(), !765)
    #dbg_value(ptr %0, !752, !DIExpression(), !765)
    #dbg_value(ptr %1, !753, !DIExpression(), !765)
    #dbg_value(ptr %2, !754, !DIExpression(), !765)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !766
    #dbg_value(i32 1, !761, !DIExpression(), !765)
    #dbg_value(i32 0, !762, !DIExpression(), !765)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 12
    #dbg_value(i64 0, !762, !DIExpression(), !765)
  %6 = load float, ptr %1, align 4, !dbg !767
  %7 = load float, ptr %0, align 4, !dbg !771
  %8 = fcmp olt float %6, %7, !dbg !772
  br i1 %8, label %13, label %9, !dbg !773

9:                                                ; preds = %3
  %10 = load float, ptr %5, align 4, !dbg !774
  %11 = fcmp olt float %10, %6, !dbg !776
  br i1 %11, label %13, label %12, !dbg !777

12:                                               ; preds = %9
    #dbg_value(i8 2, !755, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !765)
  br label %13

13:                                               ; preds = %9, %3, %12
  %14 = phi i1 [ true, %12 ], [ false, %3 ], [ false, %9 ], !dbg !778
  %15 = phi float [ undef, %12 ], [ %7, %3 ], [ %10, %9 ]
  %16 = phi i1 [ false, %12 ], [ true, %3 ], [ true, %9 ], !dbg !765
    #dbg_value(float %15, !760, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !765)
    #dbg_value(i8 poison, !755, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !765)
    #dbg_value(i32 poison, !761, !DIExpression(), !765)
    #dbg_value(i64 1, !762, !DIExpression(), !765)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !767
  %18 = load float, ptr %17, align 4, !dbg !767
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !771
  %20 = load float, ptr %19, align 4, !dbg !771
  %21 = fcmp olt float %18, %20, !dbg !779
  br i1 %21, label %27, label %22, !dbg !780

22:                                               ; preds = %13
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !774
  %24 = load float, ptr %23, align 4, !dbg !774
  %25 = fcmp olt float %24, %18, !dbg !781
  br i1 %25, label %26, label %27, !dbg !782

26:                                               ; preds = %22
    #dbg_value(i8 0, !755, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !765)
    #dbg_value(float %24, !760, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !765)
    #dbg_value(i32 0, !761, !DIExpression(), !765)
  br label %27, !dbg !783

27:                                               ; preds = %13, %22, %26
  %28 = phi i1 [ true, %22 ], [ false, %26 ], [ false, %13 ], !dbg !778
  %29 = phi float [ undef, %22 ], [ %24, %26 ], [ %20, %13 ]
  %30 = phi i1 [ %16, %22 ], [ true, %26 ], [ true, %13 ], !dbg !765
    #dbg_value(float %29, !760, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !765)
    #dbg_value(i8 poison, !755, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !765)
    #dbg_value(i32 poison, !761, !DIExpression(), !765)
    #dbg_value(i64 2, !762, !DIExpression(), !765)
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !767
  %32 = load float, ptr %31, align 4, !dbg !767
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !771
  %34 = load float, ptr %33, align 4, !dbg !771
  %35 = fcmp olt float %32, %34, !dbg !785
  br i1 %35, label %42, label %36, !dbg !786

36:                                               ; preds = %27
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !774
  %38 = load float, ptr %37, align 4, !dbg !774
  %39 = fcmp olt float %38, %32, !dbg !787
  %40 = or i1 %39, %30, !dbg !788
  %41 = xor i1 %39, true, !dbg !788
  br i1 %40, label %42, label %46, !dbg !788

42:                                               ; preds = %36, %27
  %43 = phi float [ %38, %36 ], [ %34, %27 ]
  %44 = phi i1 [ %41, %36 ], [ false, %27 ]
    #dbg_value(i32 0, !762, !DIExpression(), !765)
  %45 = getelementptr inbounds nuw i8, ptr %1, i64 16
    #dbg_value(i64 0, !762, !DIExpression(), !765)
  br i1 %14, label %58, label %52, !dbg !789

46:                                               ; preds = %36
  store float %6, ptr %2, align 16, !dbg !793
  %47 = load float, ptr %17, align 4, !dbg !796
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !797
  store float %47, ptr %48, align 4, !dbg !798
  %49 = load float, ptr %31, align 8, !dbg !799
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !800
  store float %49, ptr %50, align 8, !dbg !801
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !802
  store float 1.000000e+00, ptr %51, align 4, !dbg !803
  br label %160, !dbg !804

52:                                               ; preds = %42
  %53 = load float, ptr %45, align 4, !dbg !805
  %54 = fcmp une float %53, 0.000000e+00, !dbg !806
  br i1 %54, label %55, label %58, !dbg !807

55:                                               ; preds = %52
  %56 = fsub float %15, %6, !dbg !808
  %57 = fdiv float %56, %53, !dbg !810
  br label %58, !dbg !811

58:                                               ; preds = %42, %52, %55
  %59 = phi float [ %57, %55 ], [ -1.000000e+00, %52 ], [ -1.000000e+00, %42 ]
  store float %59, ptr %4, align 4, !dbg !812
    #dbg_value(i64 1, !762, !DIExpression(), !765)
  br i1 %28, label %67, label %60, !dbg !813

60:                                               ; preds = %58
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !805
  %62 = load float, ptr %61, align 4, !dbg !805
  %63 = fcmp une float %62, 0.000000e+00, !dbg !814
  br i1 %63, label %64, label %67, !dbg !815

64:                                               ; preds = %60
  %65 = fsub float %29, %18, !dbg !808
  %66 = fdiv float %65, %62, !dbg !816
  br label %67, !dbg !811

67:                                               ; preds = %58, %60, %64
  %68 = phi float [ %66, %64 ], [ -1.000000e+00, %60 ], [ -1.000000e+00, %58 ]
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !812
  store float %68, ptr %69, align 4, !dbg !812
    #dbg_value(i64 2, !762, !DIExpression(), !765)
  br i1 %44, label %77, label %70, !dbg !817

70:                                               ; preds = %67
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !805
  %72 = load float, ptr %71, align 4, !dbg !805
  %73 = fcmp une float %72, 0.000000e+00, !dbg !818
  br i1 %73, label %74, label %77, !dbg !819

74:                                               ; preds = %70
  %75 = fsub float %43, %32, !dbg !808
  %76 = fdiv float %75, %72, !dbg !820
  br label %77, !dbg !811

77:                                               ; preds = %67, %70, %74
  %78 = phi float [ %76, %74 ], [ -1.000000e+00, %70 ], [ -1.000000e+00, %67 ]
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !812
  store float %78, ptr %79, align 4, !dbg !812
    #dbg_value(i32 0, !763, !DIExpression(), !765)
    #dbg_value(i64 1, !762, !DIExpression(), !765)
  %80 = fcmp olt float %59, %68, !dbg !821
    #dbg_value(i1 %80, !763, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !765)
    #dbg_value(i64 2, !762, !DIExpression(), !765)
  %81 = select i1 %80, i64 4, i64 0, !dbg !825
  %82 = getelementptr inbounds nuw i8, ptr %4, i64 %81, !dbg !825
  %83 = load float, ptr %82, align 4, !dbg !825
  %84 = fcmp uge float %83, %78, !dbg !826
    #dbg_value(i32 poison, !763, !DIExpression(), !765)
    #dbg_value(i64 3, !762, !DIExpression(), !765)
  %85 = zext i1 %80 to i64, !dbg !827
  %86 = select i1 %84, i64 %85, i64 2, !dbg !829
  %87 = getelementptr inbounds nuw float, ptr %4, i64 %86, !dbg !827
  %88 = load float, ptr %87, align 4, !dbg !827
  %89 = fcmp olt float %88, 0.000000e+00, !dbg !830
  br i1 %89, label %160, label %90, !dbg !831

90:                                               ; preds = %77
    #dbg_value(i64 0, !762, !DIExpression(), !765)
  %91 = icmp eq i64 %86, 0, !dbg !832
  br i1 %91, label %109, label %92, !dbg !836

92:                                               ; preds = %90
  %93 = load float, ptr %45, align 4, !dbg !837
  %94 = fmul float %88, %93, !dbg !839
  %95 = fadd float %6, %94, !dbg !840
  store float %95, ptr %2, align 4, !dbg !841
  %96 = load float, ptr %0, align 4, !dbg !842
  %97 = fcmp olt float %95, %96, !dbg !844
  br i1 %97, label %98, label %102, !dbg !845

98:                                               ; preds = %92
  %99 = fsub float %96, %95, !dbg !846
  %100 = tail call float @llvm.fabs.f32(float %99), !dbg !847
  %101 = fcmp ogt float %100, 0x3F50624DC0000000, !dbg !848
  br i1 %101, label %160, label %102, !dbg !849

102:                                              ; preds = %98, %92
  %103 = load float, ptr %5, align 4, !dbg !850
  %104 = fcmp ogt float %95, %103, !dbg !852
  br i1 %104, label %105, label %110, !dbg !853

105:                                              ; preds = %102
  %106 = fsub float %95, %103, !dbg !854
  %107 = tail call float @llvm.fabs.f32(float %106), !dbg !855
  %108 = fcmp ogt float %107, 0x3F50624DC0000000, !dbg !856
  br i1 %108, label %160, label %110, !dbg !857

109:                                              ; preds = %90
  store float %15, ptr %2, align 4, !dbg !858
  br label %110

110:                                              ; preds = %109, %105, %102
    #dbg_value(i64 1, !762, !DIExpression(), !765)
  %111 = and i1 %84, %80, !dbg !860
  br i1 %111, label %133, label %112, !dbg !861

112:                                              ; preds = %110
  %113 = load float, ptr %17, align 4, !dbg !862
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !837
  %115 = load float, ptr %114, align 4, !dbg !837
  %116 = fmul float %88, %115, !dbg !839
  %117 = fadd float %113, %116, !dbg !863
  %118 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !864
  store float %117, ptr %118, align 4, !dbg !865
  %119 = load float, ptr %19, align 4, !dbg !842
  %120 = fcmp olt float %117, %119, !dbg !866
  br i1 %120, label %121, label %125, !dbg !867

121:                                              ; preds = %112
  %122 = fsub float %119, %117, !dbg !846
  %123 = tail call float @llvm.fabs.f32(float %122), !dbg !847
  %124 = fcmp ogt float %123, 0x3F50624DC0000000, !dbg !868
  br i1 %124, label %160, label %125, !dbg !869

125:                                              ; preds = %121, %112
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !850
  %127 = load float, ptr %126, align 4, !dbg !850
  %128 = fcmp ogt float %117, %127, !dbg !870
  br i1 %128, label %129, label %135, !dbg !871

129:                                              ; preds = %125
  %130 = fsub float %117, %127, !dbg !854
  %131 = tail call float @llvm.fabs.f32(float %130), !dbg !855
  %132 = fcmp ogt float %131, 0x3F50624DC0000000, !dbg !872
  br i1 %132, label %160, label %135, !dbg !873

133:                                              ; preds = %110
  %134 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !874
  store float %29, ptr %134, align 4, !dbg !875
  br label %135

135:                                              ; preds = %133, %129, %125
    #dbg_value(i64 2, !762, !DIExpression(), !765)
  br i1 %84, label %136, label %157, !dbg !876

136:                                              ; preds = %135
  %137 = load float, ptr %31, align 4, !dbg !862
  %138 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !837
  %139 = load float, ptr %138, align 4, !dbg !837
  %140 = fmul float %88, %139, !dbg !839
  %141 = fadd float %137, %140, !dbg !877
  %142 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !864
  store float %141, ptr %142, align 4, !dbg !878
  %143 = load float, ptr %33, align 4, !dbg !842
  %144 = fcmp olt float %141, %143, !dbg !879
  br i1 %144, label %145, label %149, !dbg !880

145:                                              ; preds = %136
  %146 = fsub float %143, %141, !dbg !846
  %147 = tail call float @llvm.fabs.f32(float %146), !dbg !847
  %148 = fcmp ogt float %147, 0x3F50624DC0000000, !dbg !881
  br i1 %148, label %160, label %149, !dbg !882

149:                                              ; preds = %145, %136
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !850
  %151 = load float, ptr %150, align 4, !dbg !850
  %152 = fcmp ogt float %141, %151, !dbg !883
  br i1 %152, label %153, label %159, !dbg !884

153:                                              ; preds = %149
  %154 = fsub float %141, %151, !dbg !854
  %155 = tail call float @llvm.fabs.f32(float %154), !dbg !855
  %156 = fcmp ogt float %155, 0x3F50624DC0000000, !dbg !885
  br i1 %156, label %160, label %159, !dbg !886

157:                                              ; preds = %135
  %158 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !874
  store float %43, ptr %158, align 4, !dbg !887
  br label %159

159:                                              ; preds = %157, %153, %149
    #dbg_value(i64 3, !762, !DIExpression(), !765)
  br label %160, !dbg !888

160:                                              ; preds = %105, %98, %121, %129, %145, %153, %159, %77, %46
  %161 = phi i32 [ 1, %46 ], [ 0, %77 ], [ 0, %105 ], [ 0, %98 ], [ 1, %159 ], [ 0, %121 ], [ 0, %129 ], [ 0, %153 ], [ 0, %145 ], !dbg !765
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !889
  ret i32 %161, !dbg !890
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #7

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColBox_TestSegment(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #3 !dbg !891 {
  %3 = alloca %struct.ColVec, align 16, !DIAssignID !910
    #dbg_assign(i1 poison, !903, !DIExpression(), !910, ptr %3, !DIExpression(), !911)
    #dbg_value(ptr poison, !299, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !912)
    #dbg_value(ptr poison, !299, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !912)
  %4 = alloca %struct.ColVec, align 16, !DIAssignID !914
    #dbg_assign(i1 poison, !905, !DIExpression(), !914, ptr %4, !DIExpression(), !911)
  %5 = alloca %struct.ColVec, align 16, !DIAssignID !915
    #dbg_assign(i1 poison, !906, !DIExpression(), !915, ptr %5, !DIExpression(), !911)
    #dbg_value(ptr %0, !901, !DIExpression(), !911)
    #dbg_value(ptr %1, !902, !DIExpression(), !911)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !916
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !917
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !918
    #dbg_value(ptr %0, !272, !DIExpression(), !919)
    #dbg_value(ptr %3, !273, !DIExpression(), !919)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !921
  %7 = load float, ptr %6, align 4, !dbg !922
  %8 = load float, ptr %0, align 4, !dbg !923
  %9 = fadd float %7, %8, !dbg !924
  %10 = fmul float %9, 5.000000e-01, !dbg !925
  store float %10, ptr %3, align 16, !dbg !926, !DIAssignID !927
    #dbg_assign(float %10, !903, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !927, ptr %3, !DIExpression(), !911)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !928
  %12 = load float, ptr %11, align 4, !dbg !928
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !929
  %14 = load float, ptr %13, align 4, !dbg !929
  %15 = fadd float %12, %14, !dbg !930
  %16 = fmul float %15, 5.000000e-01, !dbg !931
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !932
  store float %16, ptr %17, align 4, !dbg !933, !DIAssignID !934
    #dbg_assign(float %16, !903, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !934, ptr %17, !DIExpression(), !911)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !935
  %19 = load float, ptr %18, align 4, !dbg !935
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !936
  %21 = load float, ptr %20, align 4, !dbg !936
  %22 = fadd float %19, %21, !dbg !937
  %23 = fmul float %22, 5.000000e-01, !dbg !938
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !939
  store float %23, ptr %24, align 8, !dbg !940, !DIAssignID !941
    #dbg_assign(float %23, !903, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !941, ptr %24, !DIExpression(), !911)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !942
  store float 1.000000e+00, ptr %25, align 4, !dbg !943, !DIAssignID !944
    #dbg_assign(float 1.000000e+00, !903, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !944, ptr %25, !DIExpression(), !911)
    #dbg_value(ptr %0, !298, !DIExpression(), !912)
    #dbg_value(ptr undef, !299, !DIExpression(), !912)
  %26 = fsub float %7, %8, !dbg !945
  %27 = fmul float %26, 5.000000e-01, !dbg !946
    #dbg_value(float %27, !904, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !911)
  %28 = fsub float %12, %14, !dbg !947
  %29 = fmul float %28, 5.000000e-01, !dbg !948
    #dbg_value(float %29, !904, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !911)
  %30 = fsub float %19, %21, !dbg !949
  %31 = fmul float %30, 5.000000e-01, !dbg !950
    #dbg_value(float %31, !904, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !911)
    #dbg_value(float 1.000000e+00, !904, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !911)
  call void @ColSeg_GetMidpoint(ptr noundef %1, ptr noundef nonnull %4) #14, !dbg !951
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !952
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %32, ptr noundef nonnull %4) #14, !dbg !953
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %4, ptr noundef nonnull %3) #14, !dbg !954
  %33 = load float, ptr %5, align 16, !dbg !955
  %34 = call float @llvm.fabs.f32(float %33), !dbg !956
    #dbg_value(float %34, !907, !DIExpression(), !911)
  %35 = load float, ptr %4, align 16, !dbg !957
  %36 = call float @llvm.fabs.f32(float %35), !dbg !959
  %37 = fadd float %27, %34, !dbg !960
  %38 = fcmp ogt float %36, %37, !dbg !961
  br i1 %38, label %88, label %39, !dbg !962

39:                                               ; preds = %2
  %40 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !963
  %41 = load float, ptr %40, align 4, !dbg !963
  %42 = call float @llvm.fabs.f32(float %41), !dbg !964
    #dbg_value(float %42, !908, !DIExpression(), !911)
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !965
  %44 = load float, ptr %43, align 4, !dbg !965
  %45 = call float @llvm.fabs.f32(float %44), !dbg !967
  %46 = fadd float %29, %42, !dbg !968
  %47 = fcmp ogt float %45, %46, !dbg !969
  br i1 %47, label %88, label %48, !dbg !970

48:                                               ; preds = %39
  %49 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !971
  %50 = load float, ptr %49, align 8, !dbg !971
  %51 = call float @llvm.fabs.f32(float %50), !dbg !972
    #dbg_value(float %51, !909, !DIExpression(), !911)
  %52 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !973
  %53 = load float, ptr %52, align 8, !dbg !973
  %54 = call float @llvm.fabs.f32(float %53), !dbg !975
  %55 = fadd float %31, %51, !dbg !976
  %56 = fcmp ogt float %54, %55, !dbg !977
  br i1 %56, label %88, label %57, !dbg !978

57:                                               ; preds = %48
  %58 = fadd float %34, 0x3879000000000000, !dbg !979
    #dbg_value(float %58, !907, !DIExpression(), !911)
  %59 = fadd float %42, 0x3879000000000000, !dbg !980
    #dbg_value(float %59, !908, !DIExpression(), !911)
  %60 = fadd float %51, 0x3879000000000000, !dbg !981
    #dbg_value(float %60, !909, !DIExpression(), !911)
  %61 = fmul float %44, %50, !dbg !982
  %62 = fmul float %41, %53, !dbg !984
  %63 = fsub float %61, %62, !dbg !985
  %64 = call float @llvm.fabs.f32(float %63), !dbg !986
  %65 = fmul float %29, %60, !dbg !987
  %66 = fmul float %31, %59, !dbg !988
  %67 = fadd float %66, %65, !dbg !989
  %68 = fcmp ogt float %64, %67, !dbg !990
  br i1 %68, label %88, label %69, !dbg !991

69:                                               ; preds = %57
  %70 = fmul float %33, %53, !dbg !992
  %71 = fmul float %35, %50, !dbg !994
  %72 = fsub float %70, %71, !dbg !995
  %73 = call float @llvm.fabs.f32(float %72), !dbg !996
  %74 = fmul float %27, %60, !dbg !997
  %75 = fmul float %31, %58, !dbg !998
  %76 = fadd float %75, %74, !dbg !999
  %77 = fcmp ogt float %73, %76, !dbg !1000
  br i1 %77, label %88, label %78, !dbg !1001

78:                                               ; preds = %69
  %79 = fmul float %35, %41, !dbg !1002
  %80 = fmul float %33, %44, !dbg !1004
  %81 = fsub float %79, %80, !dbg !1005
  %82 = call float @llvm.fabs.f32(float %81), !dbg !1006
  %83 = fmul float %27, %59, !dbg !1007
  %84 = fmul float %29, %58, !dbg !1008
  %85 = fadd float %84, %83, !dbg !1009
  %86 = fcmp ule float %82, %85, !dbg !1010
  %87 = zext i1 %86 to i32, !dbg !911
  br label %88, !dbg !911

88:                                               ; preds = %78, %69, %57, %48, %39, %2
  %89 = phi i32 [ 0, %69 ], [ 0, %2 ], [ 0, %39 ], [ 0, %48 ], [ 0, %57 ], [ %87, %78 ], !dbg !911
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1011
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1011
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1011
  ret i32 %89, !dbg !1012
}

; Function Attrs: noimplicitfloat
declare !dbg !1013 dso_local void @ColSeg_GetMidpoint(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1016 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @ColNode_TestBox(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #1 !dbg !1019 {
    #dbg_value(ptr %0, !1023, !DIExpression(), !1025)
    #dbg_value(ptr %1, !1024, !DIExpression(), !1025)
    #dbg_value(ptr %1, !701, !DIExpression(), !1026)
    #dbg_value(ptr %0, !702, !DIExpression(), !1026)
    #dbg_value(i32 0, !703, !DIExpression(), !1026)
  %3 = load float, ptr %1, align 4, !dbg !1028
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1029
  %5 = load float, ptr %4, align 4, !dbg !1030
  %6 = fcmp ogt float %3, %5, !dbg !1031
  br i1 %6, label %37, label %7, !dbg !1032

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1033
  %9 = load float, ptr %8, align 4, !dbg !1034
  %10 = load float, ptr %0, align 4, !dbg !1035
  %11 = fcmp olt float %9, %10, !dbg !1036
  br i1 %11, label %37, label %12, !dbg !1037

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1038
  %14 = load float, ptr %13, align 4, !dbg !1038
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1039
  %16 = load float, ptr %15, align 4, !dbg !1039
  %17 = fcmp ogt float %14, %16, !dbg !1040
  br i1 %17, label %37, label %18, !dbg !1041

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !1042
  %20 = load float, ptr %19, align 4, !dbg !1042
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1043
  %22 = load float, ptr %21, align 4, !dbg !1043
  %23 = fcmp olt float %20, %22, !dbg !1044
  br i1 %23, label %37, label %24, !dbg !1045

24:                                               ; preds = %18
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1046
  %26 = load float, ptr %25, align 4, !dbg !1046
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1047
  %28 = load float, ptr %27, align 4, !dbg !1047
  %29 = fcmp ogt float %26, %28, !dbg !1048
  br i1 %29, label %37, label %30, !dbg !1049

30:                                               ; preds = %24
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !1050
  %32 = load float, ptr %31, align 4, !dbg !1050
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1051
  %34 = load float, ptr %33, align 4, !dbg !1051
  %35 = fcmp olt float %32, %34, !dbg !1052
  br i1 %35, label %37, label %36, !dbg !1053

36:                                               ; preds = %30
    #dbg_value(i32 1, !703, !DIExpression(), !1026)
  br label %37, !dbg !1054

37:                                               ; preds = %2, %7, %12, %18, %24, %30, %36
  %38 = phi i32 [ 0, %2 ], [ 0, %7 ], [ 0, %12 ], [ 0, %18 ], [ 0, %24 ], [ 0, %30 ], [ 1, %36 ], !dbg !1026
    #dbg_value(i32 %38, !703, !DIExpression(), !1026)
  ret i32 %38, !dbg !1055
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ColMesh_CollectNode(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #8 !dbg !1056 {
    #dbg_value(ptr %0, !1060, !DIExpression(), !1064)
    #dbg_value(ptr %1, !1061, !DIExpression(), !1064)
    #dbg_value(i32 %2, !1062, !DIExpression(), !1064)
  %4 = sext i32 %2 to i64, !dbg !1065
  %5 = getelementptr inbounds %struct.ColNode, ptr %0, i64 %4, !dbg !1066
  %6 = load float, ptr %1, align 4, !dbg !1067
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1071
  %8 = load float, ptr %7, align 4, !dbg !1072
  %9 = fcmp ogt float %6, %8, !dbg !1073
  br i1 %9, label %72, label %10, !dbg !1074

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 20
  br label %16, !dbg !1074

16:                                               ; preds = %10, %61
  %17 = phi ptr [ %5, %10 ], [ %67, %61 ]
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1075
  %19 = load float, ptr %11, align 4, !dbg !1076
  %20 = load float, ptr %17, align 4, !dbg !1077
  %21 = fcmp olt float %19, %20, !dbg !1078
  br i1 %21, label %72, label %22, !dbg !1079

22:                                               ; preds = %16
  %23 = load float, ptr %12, align 4, !dbg !1080
  %24 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !1081
  %25 = load float, ptr %24, align 4, !dbg !1081
  %26 = fcmp ogt float %23, %25, !dbg !1082
  br i1 %26, label %72, label %27, !dbg !1083

27:                                               ; preds = %22
  %28 = load float, ptr %13, align 4, !dbg !1084
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !1085
  %30 = load float, ptr %29, align 4, !dbg !1085
  %31 = fcmp olt float %28, %30, !dbg !1086
  br i1 %31, label %72, label %32, !dbg !1087

32:                                               ; preds = %27
  %33 = load float, ptr %14, align 4, !dbg !1088
  %34 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !1089
  %35 = load float, ptr %34, align 4, !dbg !1089
  %36 = fcmp ogt float %33, %35, !dbg !1090
  br i1 %36, label %72, label %37, !dbg !1091

37:                                               ; preds = %32
  %38 = load float, ptr %15, align 4, !dbg !1092
  %39 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !1093
  %40 = load float, ptr %39, align 4, !dbg !1093
  %41 = fcmp olt float %38, %40, !dbg !1094
  br i1 %41, label %72, label %42, !dbg !1095

42:                                               ; preds = %37
    #dbg_value(i32 1, !703, !DIExpression(), !1096)
    #dbg_value(ptr %17, !408, !DIExpression(), !1097)
  %43 = getelementptr inbounds nuw i8, ptr %17, i64 28, !dbg !1101
  %44 = load i32, ptr %43, align 4, !dbg !1101
  %45 = icmp eq i32 %44, -1, !dbg !1102
  br i1 %45, label %46, label %61, !dbg !1103

46:                                               ; preds = %42
  %47 = load ptr addrspace(271), ptr @gColWalkBuf, align 4, !dbg !1104
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !1107
  br i1 %48, label %58, label %49, !dbg !1108

49:                                               ; preds = %46
  %50 = load i32, ptr @gColWalkCount, align 4, !dbg !1109
  %51 = load i32, ptr @gColWalkMax, align 4, !dbg !1112
  %52 = icmp slt i32 %50, %51, !dbg !1113
  br i1 %52, label %53, label %72, !dbg !1114

53:                                               ; preds = %49
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !1115
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1116
  %56 = trunc i32 %55 to i16, !dbg !1117
  %57 = getelementptr inbounds i16, ptr addrspace(271) %47, i32 %50, !dbg !1118
  store i16 %56, ptr addrspace(271) %57, align 2, !dbg !1119
  br label %58, !dbg !1120

58:                                               ; preds = %53, %46
  %59 = load i32, ptr @gColWalkCount, align 4, !dbg !1121
  %60 = add nsw i32 %59, 1, !dbg !1122
  store i32 %60, ptr @gColWalkCount, align 4, !dbg !1123
  br label %72, !dbg !1124

61:                                               ; preds = %42
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !1125
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1125
  tail call void @ColMesh_CollectNode(ptr noundef nonnull %0, ptr noundef nonnull %1, i32 noundef %63) #16, !dbg !1127
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 28, !dbg !1128
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1128
    #dbg_value(ptr %0, !1060, !DIExpression(), !1064)
    #dbg_value(ptr %1, !1061, !DIExpression(), !1064)
    #dbg_value(i32 %65, !1062, !DIExpression(), !1064)
  %66 = sext i32 %65 to i64, !dbg !1065
  %67 = getelementptr inbounds %struct.ColNode, ptr %0, i64 %66, !dbg !1129
    #dbg_value(ptr addrspace(271) poison, !1063, !DIExpression(), !1064)
    #dbg_value(ptr %67, !1023, !DIExpression(), !1130)
    #dbg_value(ptr %1, !1024, !DIExpression(), !1130)
    #dbg_value(ptr %1, !701, !DIExpression(), !1096)
    #dbg_value(ptr %67, !702, !DIExpression(), !1096)
    #dbg_value(i32 0, !703, !DIExpression(), !1096)
  %68 = load float, ptr %1, align 4, !dbg !1067
  %69 = getelementptr inbounds nuw i8, ptr %67, i64 12, !dbg !1071
  %70 = load float, ptr %69, align 4, !dbg !1072
  %71 = fcmp ogt float %68, %70, !dbg !1131
  br i1 %71, label %72, label %16, !dbg !1132

72:                                               ; preds = %61, %16, %22, %27, %32, %37, %3, %58, %49
  ret void, !dbg !1133
}

; Function Attrs: nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @ColMesh_CollectBox(i32 noundef %0, ptr noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #8 !dbg !1134 {
    #dbg_value(i32 %0, !1141, !DIExpression(), !1146)
    #dbg_value(ptr %1, !1142, !DIExpression(), !1146)
    #dbg_value(ptr %2, !1143, !DIExpression(), !1146)
    #dbg_value(ptr %3, !1144, !DIExpression(), !1146)
  %5 = load i32, ptr %2, align 4, !dbg !1147
  %6 = icmp slt i32 %5, 1, !dbg !1149
  br i1 %6, label %15, label %7, !dbg !1150

7:                                                ; preds = %4
  %8 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !1151
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1152
  %10 = load i32, ptr %9, align 4, !dbg !1152
  %11 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %10, !dbg !1153
    #dbg_value(ptr addrspace(271) %11, !1145, !DIExpression(), !1146)
  store i32 %0, ptr @gColWalkMax, align 4, !dbg !1154
  %12 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1155
  store ptr addrspace(271) %12, ptr @gColWalkBuf, align 4, !dbg !1156
  store i32 0, ptr @gColWalkCount, align 4, !dbg !1157
  %13 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1158
  tail call void @ColMesh_CollectNode(ptr noundef %13, ptr noundef %3, i32 noundef 0) #16, !dbg !1159
  store ptr addrspace(271) null, ptr @gColWalkBuf, align 4, !dbg !1160
  %14 = load i32, ptr @gColWalkCount, align 4, !dbg !1161
  br label %15, !dbg !1162

15:                                               ; preds = %4, %7
  %16 = phi i32 [ %14, %7 ], [ 0, %4 ], !dbg !1146
  ret i32 %16, !dbg !1163
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ColMesh_WalkNode(ptr noundef %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #3 !dbg !1164 {
    #dbg_value(ptr %0, !1166, !DIExpression(), !1175)
    #dbg_value(ptr %1, !1167, !DIExpression(), !1175)
    #dbg_value(i32 %2, !1168, !DIExpression(), !1175)
  %4 = sext i32 %2 to i64, !dbg !1176
  %5 = getelementptr inbounds %struct.ColNode, ptr %0, i64 %4, !dbg !1177
  %6 = load float, ptr %1, align 4, !dbg !1178
  %7 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1181
  %8 = load float, ptr %7, align 4, !dbg !1182
  %9 = fcmp ogt float %6, %8, !dbg !1183
  br i1 %9, label %64, label %10, !dbg !1184

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 20
  br label %16, !dbg !1184

16:                                               ; preds = %10, %53
  %17 = phi ptr [ %5, %10 ], [ %59, %53 ]
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !1185
  %19 = load float, ptr %11, align 4, !dbg !1186
  %20 = load float, ptr %17, align 4, !dbg !1187
  %21 = fcmp olt float %19, %20, !dbg !1188
  br i1 %21, label %64, label %22, !dbg !1189

22:                                               ; preds = %16
  %23 = load float, ptr %12, align 4, !dbg !1190
  %24 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !1191
  %25 = load float, ptr %24, align 4, !dbg !1191
  %26 = fcmp ogt float %23, %25, !dbg !1192
  br i1 %26, label %64, label %27, !dbg !1193

27:                                               ; preds = %22
  %28 = load float, ptr %13, align 4, !dbg !1194
  %29 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !1195
  %30 = load float, ptr %29, align 4, !dbg !1195
  %31 = fcmp olt float %28, %30, !dbg !1196
  br i1 %31, label %64, label %32, !dbg !1197

32:                                               ; preds = %27
  %33 = load float, ptr %14, align 4, !dbg !1198
  %34 = getelementptr inbounds nuw i8, ptr %17, i64 20, !dbg !1199
  %35 = load float, ptr %34, align 4, !dbg !1199
  %36 = fcmp ogt float %33, %35, !dbg !1200
  br i1 %36, label %64, label %37, !dbg !1201

37:                                               ; preds = %32
  %38 = load float, ptr %15, align 4, !dbg !1202
  %39 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !1203
  %40 = load float, ptr %39, align 4, !dbg !1203
  %41 = fcmp olt float %38, %40, !dbg !1204
  br i1 %41, label %64, label %42, !dbg !1205

42:                                               ; preds = %37
    #dbg_value(i32 1, !703, !DIExpression(), !1206)
    #dbg_value(ptr %17, !408, !DIExpression(), !1207)
  %43 = getelementptr inbounds nuw i8, ptr %17, i64 28, !dbg !1209
  %44 = load i32, ptr %43, align 4, !dbg !1209
  %45 = icmp eq i32 %44, -1, !dbg !1210
  br i1 %45, label %46, label %53, !dbg !1211

46:                                               ; preds = %42
  %47 = load ptr addrspace(271), ptr @gColWalkCb, align 4, !dbg !1212
  %48 = load ptr addrspace(271), ptr @gColWalkCtx, align 4, !dbg !1213
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1213
  %p32fix.1 = addrspacecast ptr addrspace(271) %47 to ptr
  %50 = tail call i32 %p32fix.1(ptr noundef nonnull %17, ptr noundef %49) #14, !dbg !1214
    #dbg_value(i32 %50, !1170, !DIExpression(), !1215)
  %51 = load i32, ptr @gColWalkCount, align 4, !dbg !1216
  %52 = or i32 %51, %50, !dbg !1217
  store i32 %52, ptr @gColWalkCount, align 4, !dbg !1218
  br label %64

53:                                               ; preds = %42
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !1219
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1219
  tail call void @ColMesh_WalkNode(ptr noundef nonnull %0, ptr noundef nonnull %1, i32 noundef %55) #16, !dbg !1220
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 28, !dbg !1221
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1221
    #dbg_value(ptr %0, !1166, !DIExpression(), !1175)
    #dbg_value(ptr %1, !1167, !DIExpression(), !1175)
    #dbg_value(i32 %57, !1168, !DIExpression(), !1175)
  %58 = sext i32 %57 to i64, !dbg !1176
  %59 = getelementptr inbounds %struct.ColNode, ptr %0, i64 %58, !dbg !1222
    #dbg_value(ptr addrspace(271) poison, !1169, !DIExpression(), !1175)
    #dbg_value(ptr %59, !1023, !DIExpression(), !1223)
    #dbg_value(ptr %1, !1024, !DIExpression(), !1223)
    #dbg_value(ptr %1, !701, !DIExpression(), !1206)
    #dbg_value(ptr %59, !702, !DIExpression(), !1206)
    #dbg_value(i32 0, !703, !DIExpression(), !1206)
  %60 = load float, ptr %1, align 4, !dbg !1178
  %61 = getelementptr inbounds nuw i8, ptr %59, i64 12, !dbg !1181
  %62 = load float, ptr %61, align 4, !dbg !1182
  %63 = fcmp ogt float %60, %62, !dbg !1224
  br i1 %63, label %64, label %16, !dbg !1225

64:                                               ; preds = %53, %16, %22, %27, %32, %37, %3, %46
  ret void, !dbg !1226
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TerrainCollectMesh(ptr noundef %0, ptr noundef %1, ptr noundef readonly captures(address) %2) local_unnamed_addr #3 !dbg !1227 {
  %4 = alloca [3 x %struct.ColVec], align 16, !DIAssignID !1246
    #dbg_assign(i1 poison, !1241, !DIExpression(), !1246, ptr %4, !DIExpression(), !1247)
  %5 = alloca [9 x float], align 16, !DIAssignID !1248
    #dbg_assign(i1 poison, !1242, !DIExpression(), !1248, ptr %5, !DIExpression(), !1247)
    #dbg_value(ptr %0, !1231, !DIExpression(), !1249)
    #dbg_value(ptr %1, !1232, !DIExpression(), !1249)
    #dbg_value(ptr %2, !1233, !DIExpression(), !1249)
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1250
    #dbg_value(ptr addrspace(271) %6, !1234, !DIExpression(), !1249)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1251
  br i1 %7, label %84, label %8, !dbg !1253

8:                                                ; preds = %3
  %9 = load i32, ptr addrspace(271) %6, align 4, !dbg !1254
  %10 = icmp slt i32 %9, 1, !dbg !1255
  br i1 %10, label %84, label %11, !dbg !1256

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !1257
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1257
    #dbg_value(i32 0, !1236, !DIExpression(), !1249)
  %14 = add i32 %13, -200001, !dbg !1258
  %15 = icmp ult i32 %14, -200000, !dbg !1258
  br i1 %15, label %84, label %16, !dbg !1258

16:                                               ; preds = %11
  %17 = icmp eq ptr %2, @sTdCollisionMesh
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %24 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %29 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %31 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %32 = getelementptr inbounds nuw i8, ptr %4, i64 36
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %34 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 32
  br label %36, !dbg !1259

36:                                               ; preds = %16, %80
  %37 = phi i32 [ %13, %16 ], [ %81, %80 ]
  %38 = phi i32 [ 0, %16 ], [ %82, %80 ]
    #dbg_value(i32 %38, !1236, !DIExpression(), !1249)
    #dbg_value(ptr %2, !473, !DIExpression(), !1260)
    #dbg_value(i32 %38, !474, !DIExpression(), !1260)
  br i1 %17, label %39, label %43, !dbg !1262

39:                                               ; preds = %36
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @sTdCollisionPoly to ptr addrspace(271)), !1238, !DIExpression(), !1247)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1263
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1264
  %40 = load i32, ptr addrspace(271) addrspacecast (ptr @sTdCollisionPoly to ptr addrspace(271)), align 16, !dbg !1265
  %41 = and i32 %40, 134217728, !dbg !1267
  %42 = icmp eq i32 %41, 0, !dbg !1268
  br i1 %42, label %51, label %80, !dbg !1269

43:                                               ; preds = %36
  %44 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !1270
  %45 = load i32, ptr %18, align 4, !dbg !1271
  %46 = getelementptr inbounds i32, ptr addrspace(271) %44, i32 %45, !dbg !1272
    #dbg_value(ptr addrspace(271) %46, !475, !DIExpression(), !1260)
  %47 = getelementptr inbounds nuw %struct.ColPoly, ptr addrspace(271) %46, i32 %38, !dbg !1273
    #dbg_value(ptr addrspace(271) %47, !1238, !DIExpression(), !1247)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1263
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1264
  %48 = load i32, ptr addrspace(271) %47, align 16, !dbg !1265
  %49 = and i32 %48, 134217728, !dbg !1267
  %50 = icmp eq i32 %49, 0, !dbg !1274
  br i1 %50, label %52, label %80, !dbg !1275

51:                                               ; preds = %39
    #dbg_value(ptr %2, !435, !DIExpression(), !1276)
    #dbg_value(ptr @sTdCollisionPoly, !436, !DIExpression(), !1276)
    #dbg_value(ptr %4, !437, !DIExpression(), !1276)
    #dbg_value(ptr %19, !438, !DIExpression(), !1276)
    #dbg_value(ptr %20, !439, !DIExpression(), !1276)
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull @sTdCollisionVertices) #14, !dbg !1278
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 16)) #14, !dbg !1279
  br label %68, !dbg !1280

52:                                               ; preds = %43
  %53 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1281
    #dbg_value(ptr %2, !435, !DIExpression(), !1276)
    #dbg_value(ptr %53, !436, !DIExpression(), !1276)
    #dbg_value(ptr %4, !437, !DIExpression(), !1276)
    #dbg_value(ptr %19, !438, !DIExpression(), !1276)
    #dbg_value(ptr %20, !439, !DIExpression(), !1276)
  %54 = load i32, ptr %21, align 4, !dbg !1282
  %55 = getelementptr inbounds i32, ptr addrspace(271) %44, i32 %54, !dbg !1283
    #dbg_value(ptr addrspace(271) %55, !440, !DIExpression(), !1276)
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 4, !dbg !1284
  %57 = load i32, ptr %56, align 4, !dbg !1285
  %58 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %55, i32 %57, !dbg !1286
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !1287
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %59) #14, !dbg !1288
  %60 = getelementptr inbounds nuw i8, ptr %53, i64 8, !dbg !1289
  %61 = load i32, ptr %60, align 4, !dbg !1289
  %62 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %55, i32 %61, !dbg !1290
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1291
  call void @Vec4_Copy(ptr noundef nonnull %19, ptr noundef %63) #14, !dbg !1292
  %64 = getelementptr inbounds nuw i8, ptr %53, i64 12, !dbg !1293
  %65 = load i32, ptr %64, align 4, !dbg !1293
  %66 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %55, i32 %65, !dbg !1294
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1295
  br label %68, !dbg !1296

68:                                               ; preds = %51, %52
  %69 = phi ptr [ %67, %52 ], [ getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 32), %51 ]
  call void @Vec4_Copy(ptr noundef nonnull %20, ptr noundef nonnull %69) #14, !dbg !1276
    #dbg_value(i64 0, !1237, !DIExpression(), !1249)
  %70 = load float, ptr %4, align 16, !dbg !1297
  store float %70, ptr %5, align 16, !dbg !1300
  %71 = load float, ptr %22, align 4, !dbg !1301
  store float %71, ptr %23, align 4, !dbg !1302
  %72 = load float, ptr %24, align 8, !dbg !1303
  store float %72, ptr %25, align 8, !dbg !1304
    #dbg_value(i64 1, !1237, !DIExpression(), !1249)
  %73 = load float, ptr %19, align 16, !dbg !1305
  store float %73, ptr %26, align 4, !dbg !1306
  %74 = load float, ptr %27, align 4, !dbg !1307
  store float %74, ptr %28, align 16, !dbg !1308
  %75 = load float, ptr %29, align 8, !dbg !1309
  store float %75, ptr %30, align 4, !dbg !1310
    #dbg_value(i64 2, !1237, !DIExpression(), !1249)
  %76 = load float, ptr %20, align 16, !dbg !1311
  store float %76, ptr %31, align 8, !dbg !1312
  %77 = load float, ptr %32, align 4, !dbg !1313
  store float %77, ptr %33, align 4, !dbg !1314
  %78 = load float, ptr %34, align 8, !dbg !1315
  store float %78, ptr %35, align 16, !dbg !1316
    #dbg_value(i64 3, !1237, !DIExpression(), !1249)
  call void @Port_TerrainCollectTriangle(ptr noundef %1, ptr noundef %0, ptr noundef nonnull %5) #14, !dbg !1317
  %79 = load i32, ptr addrspace(271) %12, align 4, !dbg !1318
  br label %80, !dbg !1319

80:                                               ; preds = %43, %39, %68
  %81 = phi i32 [ %37, %43 ], [ %37, %39 ], [ %79, %68 ], !dbg !1318
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1319
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1319
  %82 = add nuw nsw i32 %38, 1, !dbg !1320
    #dbg_value(i32 %82, !1236, !DIExpression(), !1249)
  %83 = icmp slt i32 %82, %81, !dbg !1321
  br i1 %83, label %36, label %84, !dbg !1322, !llvm.loop !1323

84:                                               ; preds = %80, %3, %8, %11
  ret void, !dbg !1326
}

; Function Attrs: noimplicitfloat
declare !dbg !1327 dso_local void @Port_TerrainCollectTriangle(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TerrainMeshIntersects(ptr noundef readonly captures(address_is_null) %0, ptr noundef readonly captures(address) %1) local_unnamed_addr #3 !dbg !1333 {
  %3 = alloca [8 x [3 x float]], align 16, !DIAssignID !1347
    #dbg_assign(i1 poison, !1348, !DIExpression(), !1347, ptr %3, !DIExpression(), !1379)
  %4 = alloca [8 x [3 x float]], align 16, !DIAssignID !1382
    #dbg_assign(i1 poison, !1367, !DIExpression(), !1382, ptr %4, !DIExpression(), !1379)
    #dbg_value(ptr poison, !1383, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1389)
    #dbg_value(ptr poison, !1383, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1389)
  %5 = alloca %struct.TdScar, align 4, !DIAssignID !1391
  %6 = alloca [3 x %struct.ColVec], align 16, !DIAssignID !1392
    #dbg_assign(i1 poison, !1345, !DIExpression(), !1392, ptr %6, !DIExpression(), !1393)
    #dbg_value(ptr poison, !1361, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1394)
    #dbg_value(ptr poison, !1361, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1394)
    #dbg_value(ptr %0, !1337, !DIExpression(), !1395)
    #dbg_value(ptr %1, !1338, !DIExpression(), !1395)
  %7 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1396
    #dbg_value(ptr addrspace(271) %7, !1339, !DIExpression(), !1395)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1397
  br i1 %8, label %328, label %9, !dbg !1399

9:                                                ; preds = %2
  %10 = load i32, ptr addrspace(271) %7, align 4, !dbg !1400
  %11 = icmp slt i32 %10, 1, !dbg !1401
  br i1 %11, label %328, label %12, !dbg !1402

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !1403
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1403
    #dbg_value(i32 0, !1340, !DIExpression(), !1395)
  %15 = add i32 %14, -200001, !dbg !1404
  %16 = icmp ult i32 %15, -200000, !dbg !1404
  br i1 %16, label %328, label %17, !dbg !1404

17:                                               ; preds = %12
  %18 = icmp eq ptr %1, @sTdCollisionMesh
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %20 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %21 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %23 = icmp eq ptr %0, null
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %29 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 5
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 6
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 7
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 9
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 10
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 11
  %37 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 13
  %39 = getelementptr inbounds nuw i8, ptr %3, i64 14
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 15
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %42 = getelementptr inbounds nuw i8, ptr %3, i64 17
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 18
  %44 = getelementptr inbounds nuw i8, ptr %3, i64 19
  %45 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 21
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 22
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 23
  %49 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 25
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 26
  %52 = getelementptr inbounds nuw i8, ptr %3, i64 27
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 29
  %55 = getelementptr inbounds nuw i8, ptr %3, i64 30
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 31
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 33
  %59 = getelementptr inbounds nuw i8, ptr %3, i64 34
  %60 = getelementptr inbounds nuw i8, ptr %3, i64 35
  %61 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %62 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %63 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %64 = getelementptr inbounds nuw i8, ptr %6, i64 20
  %65 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %66 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %67 = getelementptr inbounds nuw i8, ptr %6, i64 40
  br label %68, !dbg !1405

68:                                               ; preds = %17, %324
  %69 = phi i32 [ 0, %17 ], [ %325, %324 ]
    #dbg_value(i32 %69, !1340, !DIExpression(), !1395)
    #dbg_value(ptr %1, !473, !DIExpression(), !1406)
    #dbg_value(i32 %69, !474, !DIExpression(), !1406)
  br i1 %18, label %70, label %74, !dbg !1408

70:                                               ; preds = %68
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @sTdCollisionPoly to ptr addrspace(271)), !1342, !DIExpression(), !1393)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !1409
  %71 = load i32, ptr addrspace(271) addrspacecast (ptr @sTdCollisionPoly to ptr addrspace(271)), align 16, !dbg !1410
  %72 = and i32 %71, 134217728, !dbg !1412
  %73 = icmp eq i32 %72, 0, !dbg !1413
  br i1 %73, label %82, label %324, !dbg !1414

74:                                               ; preds = %68
  %75 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !1415
  %76 = load i32, ptr %19, align 4, !dbg !1416
  %77 = getelementptr inbounds i32, ptr addrspace(271) %75, i32 %76, !dbg !1417
    #dbg_value(ptr addrspace(271) %77, !475, !DIExpression(), !1406)
  %78 = getelementptr inbounds nuw %struct.ColPoly, ptr addrspace(271) %77, i32 %69, !dbg !1418
    #dbg_value(ptr addrspace(271) %78, !1342, !DIExpression(), !1393)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !1409
  %79 = load i32, ptr addrspace(271) %78, align 16, !dbg !1410
  %80 = and i32 %79, 134217728, !dbg !1412
  %81 = icmp eq i32 %80, 0, !dbg !1419
  br i1 %81, label %83, label %324, !dbg !1420

82:                                               ; preds = %70
    #dbg_value(ptr %1, !435, !DIExpression(), !1421)
    #dbg_value(ptr @sTdCollisionPoly, !436, !DIExpression(), !1421)
    #dbg_value(ptr %6, !437, !DIExpression(), !1421)
    #dbg_value(ptr %20, !438, !DIExpression(), !1421)
    #dbg_value(ptr %21, !439, !DIExpression(), !1421)
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull @sTdCollisionVertices) #14, !dbg !1423
  call void @Vec4_Copy(ptr noundef nonnull %20, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 16)) #14, !dbg !1424
  br label %99, !dbg !1425

83:                                               ; preds = %74
  %84 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1426
    #dbg_value(ptr %1, !435, !DIExpression(), !1421)
    #dbg_value(ptr %84, !436, !DIExpression(), !1421)
    #dbg_value(ptr %6, !437, !DIExpression(), !1421)
    #dbg_value(ptr %20, !438, !DIExpression(), !1421)
    #dbg_value(ptr %21, !439, !DIExpression(), !1421)
  %85 = load i32, ptr %22, align 4, !dbg !1427
  %86 = getelementptr inbounds i32, ptr addrspace(271) %75, i32 %85, !dbg !1428
    #dbg_value(ptr addrspace(271) %86, !440, !DIExpression(), !1421)
  %87 = getelementptr inbounds nuw i8, ptr %84, i64 4, !dbg !1429
  %88 = load i32, ptr %87, align 4, !dbg !1430
  %89 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %86, i32 %88, !dbg !1431
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1432
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef %90) #14, !dbg !1433
  %91 = getelementptr inbounds nuw i8, ptr %84, i64 8, !dbg !1434
  %92 = load i32, ptr %91, align 4, !dbg !1434
  %93 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %86, i32 %92, !dbg !1435
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !1436
  call void @Vec4_Copy(ptr noundef nonnull %20, ptr noundef %94) #14, !dbg !1437
  %95 = getelementptr inbounds nuw i8, ptr %84, i64 12, !dbg !1438
  %96 = load i32, ptr %95, align 4, !dbg !1438
  %97 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %86, i32 %96, !dbg !1439
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !1440
  br label %99, !dbg !1441

99:                                               ; preds = %82, %83
  %100 = phi ptr [ %98, %83 ], [ getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 32), %82 ]
  call void @Vec4_Copy(ptr noundef nonnull %21, ptr noundef nonnull %100) #14, !dbg !1421
    #dbg_value(i64 0, !1341, !DIExpression(), !1395)
  %101 = load float, ptr %6, align 16, !dbg !1442
    #dbg_value(float %101, !1346, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1393)
  %102 = load i32, ptr %62, align 4, !dbg !1445
    #dbg_value(float poison, !1346, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1393)
  %103 = load float, ptr %63, align 8, !dbg !1446
    #dbg_value(float %103, !1346, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1393)
    #dbg_value(i64 1, !1341, !DIExpression(), !1395)
  %104 = load float, ptr %20, align 16, !dbg !1447
    #dbg_value(float %104, !1346, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1393)
  %105 = load i32, ptr %64, align 4, !dbg !1448
    #dbg_value(float poison, !1346, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1393)
  %106 = load float, ptr %65, align 8, !dbg !1449
    #dbg_value(float %106, !1346, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1393)
    #dbg_value(i64 2, !1341, !DIExpression(), !1395)
  %107 = load float, ptr %21, align 16, !dbg !1450
    #dbg_value(float %107, !1346, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1393)
  %108 = load i32, ptr %66, align 4, !dbg !1451
    #dbg_value(float poison, !1346, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1393)
  %109 = load float, ptr %67, align 8, !dbg !1452
    #dbg_value(float %109, !1346, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1393)
    #dbg_value(i64 3, !1341, !DIExpression(), !1395)
    #dbg_assign(i1 poison, !1373, !DIExpression(), !1391, ptr %5, !DIExpression(), !1453)
    #dbg_value(ptr %0, !1360, !DIExpression(), !1394)
    #dbg_value(ptr undef, !1361, !DIExpression(), !1394)
  br i1 %23, label %324, label %110, !dbg !1454

110:                                              ; preds = %99
  %111 = load i32, ptr %0, align 4, !dbg !1456
  %112 = icmp eq i32 %111, 0, !dbg !1457
  br i1 %112, label %324, label %113, !dbg !1458

113:                                              ; preds = %110
    #dbg_value(i32 0, !1362, !DIExpression(), !1394)
  %114 = load i32, ptr %24, align 4, !dbg !1459
  %115 = icmp sgt i32 %114, 0, !dbg !1460
  br i1 %115, label %116, label %324, !dbg !1461

116:                                              ; preds = %113
  %117 = fcmp olt float %104, %107
  %118 = select i1 %117, float %104, float %107
  %119 = fcmp olt float %101, %118
  %120 = select i1 %119, float %101, float %118
  %121 = fcmp ogt float %104, %107
  %122 = select i1 %121, float %104, float %107
  %123 = fcmp ogt float %101, %122
  %124 = select i1 %123, float %101, float %122
  %125 = fcmp olt float %106, %109
  %126 = select i1 %125, float %106, float %109
  %127 = fcmp olt float %103, %126
  %128 = select i1 %127, float %103, float %126
  %129 = bitcast float %103 to i32
  %130 = trunc i32 %129 to i8
  %131 = lshr i32 %129, 8
  %132 = trunc i32 %131 to i8
  %133 = lshr i32 %129, 16
  %134 = trunc i32 %133 to i8
  %135 = fcmp ogt float %106, %109
  %136 = select i1 %135, float %106, float %109
  %137 = fcmp ogt float %103, %136
  %138 = select i1 %137, float %103, float %136
  %139 = trunc i32 %102 to i8
  %140 = lshr i32 %102, 8
  %141 = trunc i32 %140 to i8
  %142 = lshr i32 %102, 16
  %143 = trunc i32 %142 to i8
  %144 = lshr i32 %102, 24
  %145 = trunc nuw i32 %144 to i8
  %146 = lshr i32 %129, 24
  %147 = trunc nuw i32 %146 to i8
  %148 = bitcast float %104 to i32
  %149 = trunc i32 %148 to i8
  %150 = lshr i32 %148, 8
  %151 = trunc i32 %150 to i8
  %152 = lshr i32 %148, 16
  %153 = trunc i32 %152 to i8
  %154 = lshr i32 %148, 24
  %155 = trunc nuw i32 %154 to i8
  %156 = trunc i32 %105 to i8
  %157 = lshr i32 %105, 8
  %158 = trunc i32 %157 to i8
  %159 = lshr i32 %105, 16
  %160 = trunc i32 %159 to i8
  %161 = lshr i32 %105, 24
  %162 = trunc nuw i32 %161 to i8
  %163 = bitcast float %106 to i32
  %164 = trunc i32 %163 to i8
  %165 = lshr i32 %163, 8
  %166 = trunc i32 %165 to i8
  %167 = lshr i32 %163, 16
  %168 = trunc i32 %167 to i8
  %169 = lshr i32 %163, 24
  %170 = trunc nuw i32 %169 to i8
  %171 = bitcast float %107 to i32
  %172 = trunc i32 %171 to i8
  %173 = lshr i32 %171, 8
  %174 = trunc i32 %173 to i8
  %175 = lshr i32 %171, 16
  %176 = trunc i32 %175 to i8
  %177 = lshr i32 %171, 24
  %178 = trunc nuw i32 %177 to i8
  %179 = trunc i32 %108 to i8
  %180 = lshr i32 %108, 8
  %181 = trunc i32 %180 to i8
  %182 = lshr i32 %108, 16
  %183 = trunc i32 %182 to i8
  %184 = lshr i32 %108, 24
  %185 = trunc nuw i32 %184 to i8
  %186 = bitcast float %109 to i32
  %187 = trunc i32 %186 to i8
  %188 = lshr i32 %186, 8
  %189 = trunc i32 %188 to i8
  %190 = lshr i32 %186, 16
  %191 = trunc i32 %190 to i8
  %192 = lshr i32 %186, 24
  %193 = trunc nuw i32 %192 to i8
  br label %194, !dbg !1461

194:                                              ; preds = %318, %116
  %195 = phi i32 [ %114, %116 ], [ %319, %318 ]
  %196 = phi i64 [ 0, %116 ], [ %320, %318 ]
    #dbg_value(i64 %196, !1362, !DIExpression(), !1394)
  %197 = getelementptr inbounds nuw %struct.TdScar, ptr %25, i64 %196, !dbg !1462
    #dbg_value(ptr %197, !1364, !DIExpression(), !1379)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1463
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1463
    #dbg_value(ptr %197, !1388, !DIExpression(), !1389)
    #dbg_value(ptr undef, !1383, !DIExpression(), !1389)
  %198 = load float, ptr %197, align 4, !dbg !1464
  %199 = getelementptr inbounds nuw i8, ptr %197, i64 12, !dbg !1465
  %200 = load float, ptr %199, align 4, !dbg !1465
    #dbg_value(float %198, !1466, !DIExpression(), !1472)
    #dbg_value(float %200, !1471, !DIExpression(), !1472)
  %201 = getelementptr inbounds nuw i8, ptr %197, i64 20, !dbg !1474
  %202 = load float, ptr %201, align 4, !dbg !1474
    #dbg_value(float poison, !1370, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1379)
  %203 = getelementptr inbounds nuw i8, ptr %197, i64 8, !dbg !1475
  %204 = getelementptr inbounds nuw i8, ptr %197, i64 16, !dbg !1476
    #dbg_value(float poison, !1466, !DIExpression(), !1477)
    #dbg_value(float poison, !1471, !DIExpression(), !1477)
    #dbg_value(float poison, !1370, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1379)
    #dbg_value(float %198, !1479, !DIExpression(), !1483)
    #dbg_value(float %200, !1482, !DIExpression(), !1483)
  %205 = fcmp ogt float %198, %200, !dbg !1485
  %206 = select i1 %205, float %198, float %200, !dbg !1486
  %207 = fadd float %202, %206, !dbg !1487
    #dbg_value(float %207, !1370, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1379)
    #dbg_value(float poison, !1479, !DIExpression(), !1488)
    #dbg_value(float poison, !1482, !DIExpression(), !1488)
    #dbg_value(float poison, !1370, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1379)
    #dbg_value(float %104, !1466, !DIExpression(), !1490)
    #dbg_value(float %107, !1471, !DIExpression(), !1490)
    #dbg_value(float %101, !1466, !DIExpression(), !1493)
    #dbg_value(float %118, !1471, !DIExpression(), !1493)
  %208 = fcmp ogt float %120, %207, !dbg !1495
  br i1 %208, label %318, label %209, !dbg !1496

209:                                              ; preds = %194
  %210 = load float, ptr %203, align 4, !dbg !1475
    #dbg_value(float %210, !1466, !DIExpression(), !1477)
    #dbg_value(float %210, !1479, !DIExpression(), !1488)
  %211 = load float, ptr %204, align 4, !dbg !1476
    #dbg_value(float %211, !1471, !DIExpression(), !1477)
    #dbg_value(float %211, !1482, !DIExpression(), !1488)
  %212 = fcmp ogt float %210, %211, !dbg !1497
  %213 = select i1 %212, float %210, float %211, !dbg !1498
  %214 = fadd float %202, %213, !dbg !1499
    #dbg_value(float %214, !1370, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1379)
  %215 = fcmp olt float %210, %211, !dbg !1500
  %216 = select i1 %215, float %210, float %211, !dbg !1501
  %217 = fsub float %216, %202, !dbg !1502
    #dbg_value(float %217, !1370, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1379)
  %218 = fcmp olt float %198, %200, !dbg !1503
  %219 = select i1 %218, float %198, float %200, !dbg !1504
  %220 = fsub float %219, %202, !dbg !1505
    #dbg_value(float %220, !1370, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1379)
    #dbg_value(float %104, !1479, !DIExpression(), !1506)
    #dbg_value(float %107, !1482, !DIExpression(), !1506)
    #dbg_value(float %101, !1479, !DIExpression(), !1508)
    #dbg_value(float %122, !1482, !DIExpression(), !1508)
  %221 = fcmp olt float %124, %220, !dbg !1510
    #dbg_value(float %106, !1466, !DIExpression(), !1511)
    #dbg_value(float %109, !1471, !DIExpression(), !1511)
    #dbg_value(float %103, !1466, !DIExpression(), !1513)
    #dbg_value(float %126, !1471, !DIExpression(), !1513)
  %222 = fcmp ogt float %128, %214
  %223 = select i1 %221, i1 true, i1 %222, !dbg !1515
    #dbg_value(float %106, !1479, !DIExpression(), !1516)
    #dbg_value(float %109, !1482, !DIExpression(), !1516)
    #dbg_value(float %103, !1479, !DIExpression(), !1518)
    #dbg_value(float %136, !1482, !DIExpression(), !1518)
  %224 = fcmp olt float %138, %217
  %225 = select i1 %223, i1 true, i1 %224, !dbg !1515
  br i1 %225, label %318, label %226, !dbg !1515

226:                                              ; preds = %209
    #dbg_value(i32 poison, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1533)
    #dbg_value(ptr undef, !1530, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1533)
    #dbg_value(ptr %3, !1527, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1533)
  store float %101, ptr %3, align 16, !dbg !1535
    #dbg_value(ptr undef, !1530, !DIExpression(), !1533)
    #dbg_value(ptr %30, !1527, !DIExpression(), !1533)
  store i8 %139, ptr %29, align 4, !dbg !1536
    #dbg_value(ptr %31, !1527, !DIExpression(), !1533)
  store i8 %141, ptr %30, align 1, !dbg !1537
    #dbg_value(ptr %32, !1527, !DIExpression(), !1533)
  store i8 %143, ptr %31, align 2, !dbg !1538
    #dbg_value(ptr undef, !1530, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !1533)
    #dbg_value(ptr %33, !1527, !DIExpression(), !1533)
  store i8 %145, ptr %32, align 1, !dbg !1539
    #dbg_value(ptr undef, !1530, !DIExpression(DW_OP_plus_uconst, 9, DW_OP_stack_value), !1533)
    #dbg_value(ptr %34, !1527, !DIExpression(), !1533)
  store i8 %130, ptr %33, align 8, !dbg !1540
    #dbg_value(ptr undef, !1530, !DIExpression(DW_OP_plus_uconst, 10, DW_OP_stack_value), !1533)
    #dbg_value(ptr %35, !1527, !DIExpression(), !1533)
  store i8 %132, ptr %34, align 1, !dbg !1541
    #dbg_value(ptr undef, !1530, !DIExpression(), !1533)
    #dbg_value(ptr %36, !1527, !DIExpression(), !1533)
  store i8 %134, ptr %35, align 2, !dbg !1542
    #dbg_value(ptr %37, !1527, !DIExpression(), !1533)
  store i8 %147, ptr %36, align 1, !dbg !1543
    #dbg_value(ptr %38, !1527, !DIExpression(), !1533)
  store i8 %149, ptr %37, align 4, !dbg !1544
    #dbg_value(ptr %39, !1527, !DIExpression(), !1533)
  store i8 %151, ptr %38, align 1, !dbg !1545
    #dbg_value(ptr %40, !1527, !DIExpression(), !1533)
  store i8 %153, ptr %39, align 2, !dbg !1546
    #dbg_value(ptr %41, !1527, !DIExpression(), !1533)
  store i8 %155, ptr %40, align 1, !dbg !1547
    #dbg_value(ptr %42, !1527, !DIExpression(), !1533)
  store i8 %156, ptr %41, align 16, !dbg !1548
    #dbg_value(ptr %43, !1527, !DIExpression(), !1533)
  store i8 %158, ptr %42, align 1, !dbg !1549
    #dbg_value(ptr %44, !1527, !DIExpression(), !1533)
  store i8 %160, ptr %43, align 2, !dbg !1550
    #dbg_value(ptr %45, !1527, !DIExpression(), !1533)
  store i8 %162, ptr %44, align 1, !dbg !1551
    #dbg_value(ptr %46, !1527, !DIExpression(), !1533)
  store i8 %164, ptr %45, align 4, !dbg !1552
    #dbg_value(ptr %47, !1527, !DIExpression(), !1533)
  store i8 %166, ptr %46, align 1, !dbg !1553
    #dbg_value(ptr %48, !1527, !DIExpression(), !1533)
  store i8 %168, ptr %47, align 2, !dbg !1554
    #dbg_value(ptr %49, !1527, !DIExpression(), !1533)
  store i8 %170, ptr %48, align 1, !dbg !1555
    #dbg_value(ptr %50, !1527, !DIExpression(), !1533)
  store i8 %172, ptr %49, align 8, !dbg !1556
    #dbg_value(ptr %51, !1527, !DIExpression(), !1533)
  store i8 %174, ptr %50, align 1, !dbg !1557
    #dbg_value(ptr %52, !1527, !DIExpression(), !1533)
  store i8 %176, ptr %51, align 2, !dbg !1558
    #dbg_value(ptr %53, !1527, !DIExpression(), !1533)
  store i8 %178, ptr %52, align 1, !dbg !1559
    #dbg_value(ptr %54, !1527, !DIExpression(), !1533)
  store i8 %179, ptr %53, align 4, !dbg !1560
    #dbg_value(ptr %55, !1527, !DIExpression(), !1533)
  store i8 %181, ptr %54, align 1, !dbg !1561
    #dbg_value(ptr %56, !1527, !DIExpression(), !1533)
  store i8 %183, ptr %55, align 2, !dbg !1562
    #dbg_value(ptr %57, !1527, !DIExpression(), !1533)
  store i8 %185, ptr %56, align 1, !dbg !1563
    #dbg_value(ptr %58, !1527, !DIExpression(), !1533)
  store i8 %187, ptr %57, align 16, !dbg !1564
    #dbg_value(ptr %59, !1527, !DIExpression(), !1533)
  store i8 %189, ptr %58, align 1, !dbg !1565
    #dbg_value(ptr %60, !1527, !DIExpression(), !1533)
  store i8 %191, ptr %59, align 2, !dbg !1566
    #dbg_value(ptr undef, !1530, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1533)
    #dbg_value(ptr %60, !1527, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1533)
  store i8 %193, ptr %60, align 1, !dbg !1567
    #dbg_value(i32 poison, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !1533)
  %227 = call fastcc i32 @ts_clip(ptr noundef %4, ptr noundef %3, i32 noundef 3, ptr noundef readonly %197, i32 noundef 0) #16, !dbg !1568
    #dbg_value(i32 %227, !1372, !DIExpression(), !1379)
  %228 = icmp slt i32 %227, 1, !dbg !1569
  br i1 %228, label %318, label %229, !dbg !1571

229:                                              ; preds = %226
  %230 = call fastcc i32 @ts_clip(ptr noundef %3, ptr noundef %4, i32 noundef %227, ptr noundef readonly %197, i32 noundef 1) #16, !dbg !1572
    #dbg_value(i32 %230, !1372, !DIExpression(), !1379)
  %231 = icmp slt i32 %230, 1, !dbg !1573
  br i1 %231, label %318, label %232, !dbg !1575

232:                                              ; preds = %229
  %233 = zext nneg i32 %230 to i64, !dbg !1576
  br label %234, !dbg !1577

234:                                              ; preds = %299, %232
  %235 = phi float [ %202, %232 ], [ %302, %299 ]
  %236 = phi i64 [ 0, %232 ], [ %240, %299 ], !dbg !1578
    #dbg_value(i64 %236, !1363, !DIExpression(), !1394)
  %237 = icmp eq i64 %236, %233, !dbg !1576
  br i1 %237, label %305, label %238, !dbg !1577

238:                                              ; preds = %234
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1579
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(44) %61, i8 0, i64 44, i1 false), !dbg !1580, !DIAssignID !1581
    #dbg_assign(i8 0, !1373, !DIExpression(), !1581, ptr %5, !DIExpression(), !1453)
    #dbg_assign(i8 0, !1373, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1582, ptr poison, !DIExpression(), !1453)
  %239 = getelementptr inbounds nuw [3 x float], ptr %3, i64 %236, !dbg !1583
    #dbg_value(ptr %239, !1376, !DIExpression(), !1453)
  %240 = add nuw nsw i64 %236, 1, !dbg !1584
    #dbg_value(!DIArgList(ptr poison, i32 poison), !1378, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 12, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1453)
  %241 = load float, ptr %239, align 4, !dbg !1585
  %242 = getelementptr inbounds nuw i8, ptr %239, i64 8, !dbg !1587
  %243 = load float, ptr %242, align 4, !dbg !1587
  %244 = call fastcc float @td_dist2(ptr noundef readonly %197, float noundef %241, float noundef %243) #16, !dbg !1588
  %245 = fmul float %235, %235, !dbg !1589
  %246 = fadd float %245, 0x3F1A36E2E0000000, !dbg !1590
  %247 = fcmp ugt float %244, %246, !dbg !1591
  br i1 %247, label %248, label %317, !dbg !1592

248:                                              ; preds = %238
  %249 = trunc nuw i64 %240 to i32, !dbg !1593
  %250 = urem i32 %249, %230, !dbg !1593
    #dbg_value(!DIArgList(ptr %3, i32 %250), !1378, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_constu, 12, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1453)
  %251 = zext nneg i32 %250 to i64, !dbg !1594
    #dbg_value(!DIArgList(ptr %3, i64 %251), !1378, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_constu, 12, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1453)
  %252 = getelementptr inbounds nuw [3 x float], ptr %3, i64 %251, !dbg !1594
    #dbg_value(ptr %252, !1378, !DIExpression(), !1453)
  store float %241, ptr %5, align 4, !dbg !1595, !DIAssignID !1596
    #dbg_assign(float %241, !1373, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1596, ptr %5, !DIExpression(), !1453)
  store float %243, ptr %26, align 4, !dbg !1597, !DIAssignID !1598
    #dbg_assign(float %243, !1373, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1598, ptr %26, !DIExpression(), !1453)
  %253 = load float, ptr %252, align 4, !dbg !1599
  store float %253, ptr %27, align 4, !dbg !1600, !DIAssignID !1601
    #dbg_assign(float %253, !1373, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1601, ptr %27, !DIExpression(), !1453)
  %254 = getelementptr inbounds nuw i8, ptr %252, i64 8, !dbg !1602
  %255 = load float, ptr %254, align 4, !dbg !1603
  store float %255, ptr %28, align 4, !dbg !1604, !DIAssignID !1605
    #dbg_assign(float %255, !1373, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1605, ptr %28, !DIExpression(), !1453)
    #dbg_value(ptr %197, !1606, !DIExpression(), !1624)
    #dbg_value(ptr %5, !1611, !DIExpression(), !1624)
    #dbg_value(float %244, !1612, !DIExpression(), !1624)
  %256 = call fastcc float @td_dist2(ptr noundef nonnull readonly %197, float noundef %253, float noundef %255) #16, !dbg !1627
    #dbg_value(float %256, !1613, !DIExpression(), !1624)
  %257 = fcmp olt float %256, %244, !dbg !1628
  %258 = select i1 %257, float %256, float %244, !dbg !1630
    #dbg_value(float %258, !1612, !DIExpression(), !1624)
  %259 = load float, ptr %197, align 4, !dbg !1631
  %260 = load float, ptr %203, align 4, !dbg !1632
  %261 = call fastcc float @td_dist2(ptr noundef nonnull readonly %5, float noundef %259, float noundef %260) #16, !dbg !1633
    #dbg_value(float %261, !1613, !DIExpression(), !1624)
  %262 = fcmp olt float %261, %258, !dbg !1634
  %263 = select i1 %262, float %261, float %258, !dbg !1636
    #dbg_value(float %263, !1612, !DIExpression(), !1624)
  %264 = load float, ptr %199, align 4, !dbg !1637
  %265 = load float, ptr %204, align 4, !dbg !1638
  %266 = call fastcc float @td_dist2(ptr noundef nonnull readonly %5, float noundef %264, float noundef %265) #16, !dbg !1639
    #dbg_value(float %266, !1613, !DIExpression(), !1624)
  %267 = fcmp olt float %266, %263, !dbg !1640
  %268 = select i1 %267, float %266, float %263, !dbg !1642
    #dbg_value(float %268, !1612, !DIExpression(), !1624)
  %269 = fsub float %264, %259, !dbg !1643
    #dbg_value(float %269, !1614, !DIExpression(), !1644)
  %270 = fsub float %265, %260, !dbg !1645
    #dbg_value(float %270, !1616, !DIExpression(), !1644)
  %271 = fsub float %253, %241, !dbg !1646
    #dbg_value(float %271, !1617, !DIExpression(), !1644)
  %272 = fsub float %255, %243, !dbg !1647
    #dbg_value(float %272, !1618, !DIExpression(), !1644)
  %273 = fmul float %272, %269, !dbg !1648
  %274 = fmul float %271, %270, !dbg !1649
  %275 = fsub float %273, %274, !dbg !1650
    #dbg_value(float %275, !1619, !DIExpression(), !1644)
  %276 = call float @Port_fabsf(float noundef %275) #14, !dbg !1651
  %277 = fcmp ogt float %276, 0x3F1A36E2E0000000, !dbg !1652
  br i1 %277, label %278, label %299, !dbg !1653

278:                                              ; preds = %248
  %279 = load float, ptr %197, align 4, !dbg !1654
  %280 = fsub float %241, %279, !dbg !1655
  %281 = fmul float %272, %280, !dbg !1656
  %282 = load float, ptr %203, align 4, !dbg !1657
  %283 = fsub float %243, %282, !dbg !1658
  %284 = fmul float %271, %283, !dbg !1659
  %285 = fsub float %281, %284, !dbg !1660
  %286 = fdiv float %285, %275, !dbg !1661
    #dbg_value(float %286, !1620, !DIExpression(), !1662)
  %287 = fmul float %270, %280, !dbg !1663
  %288 = fmul float %269, %283, !dbg !1664
  %289 = fsub float %287, %288, !dbg !1665
  %290 = fdiv float %289, %275, !dbg !1666
    #dbg_value(float %290, !1623, !DIExpression(), !1662)
  %291 = fcmp oge float %286, 0.000000e+00, !dbg !1667
  %292 = fcmp ole float %286, 1.000000e+00
  %293 = and i1 %291, %292, !dbg !1669
  %294 = fcmp oge float %290, 0.000000e+00
  %295 = and i1 %294, %293, !dbg !1669
  %296 = fcmp ole float %290, 1.000000e+00
  %297 = and i1 %296, %295, !dbg !1669
  %298 = select i1 %297, float 0.000000e+00, float %268, !dbg !1669
    #dbg_value(float %298, !1612, !DIExpression(), !1624)
  br label %299, !dbg !1670

299:                                              ; preds = %278, %248
  %300 = phi float [ %298, %278 ], [ %268, %248 ], !dbg !1624
    #dbg_value(float %300, !1612, !DIExpression(), !1624)
  %301 = call float @Port_sqrtf(float noundef %300) #14, !dbg !1671
  %302 = load float, ptr %201, align 4, !dbg !1672
  %303 = fadd float %302, 0x3F1A36E2E0000000, !dbg !1673
  %304 = fcmp ugt float %301, %303, !dbg !1674
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1675
  br i1 %304, label %234, label %323

305:                                              ; preds = %234
  %306 = load float, ptr %197, align 4, !dbg !1676
  %307 = load float, ptr %203, align 4, !dbg !1678
  %308 = call fastcc i32 @ts_inside(ptr noundef %3, i32 noundef %230, float noundef %306, float noundef %307) #16, !dbg !1679
  %309 = icmp eq i32 %308, 0, !dbg !1680
  br i1 %309, label %310, label %323, !dbg !1681

310:                                              ; preds = %305
  %311 = load float, ptr %199, align 4, !dbg !1682
  %312 = load float, ptr %204, align 4, !dbg !1683
  %313 = call fastcc i32 @ts_inside(ptr noundef %3, i32 noundef %230, float noundef %311, float noundef %312) #16, !dbg !1684
  %314 = icmp eq i32 %313, 0, !dbg !1685
  br i1 %314, label %315, label %323, !dbg !1686

315:                                              ; preds = %310
  %316 = load i32, ptr %24, align 4, !dbg !1459
  br label %318, !dbg !1686

317:                                              ; preds = %238
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !1675
  br label %323

318:                                              ; preds = %315, %229, %226, %209, %194
  %319 = phi i32 [ %316, %315 ], [ %195, %229 ], [ %195, %226 ], [ %195, %209 ], [ %195, %194 ], !dbg !1459
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1687
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1687
  %320 = add nuw nsw i64 %196, 1, !dbg !1688
    #dbg_value(i64 %320, !1362, !DIExpression(), !1394)
  %321 = sext i32 %319 to i64, !dbg !1689
  %322 = icmp slt i64 %320, %321, !dbg !1689
  br i1 %322, label %194, label %324, !dbg !1690, !llvm.loop !1691

323:                                              ; preds = %310, %305, %299, %317
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1687
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !1687
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !1694
  br label %328

324:                                              ; preds = %318, %70, %74, %99, %110, %113
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !1694
  %325 = add nuw nsw i32 %69, 1, !dbg !1695
    #dbg_value(i32 %325, !1340, !DIExpression(), !1395)
  %326 = load i32, ptr addrspace(271) %13, align 4, !dbg !1696
  %327 = icmp slt i32 %325, %326, !dbg !1697
  br i1 %327, label %68, label %328, !dbg !1698, !llvm.loop !1699

328:                                              ; preds = %324, %323, %2, %9, %12
  %329 = phi i32 [ 0, %2 ], [ 1, %323 ], [ 0, %12 ], [ 0, %9 ], [ 0, %324 ]
  ret i32 %329, !dbg !1702
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ColMesh_TerrainWalls(ptr noundef %0, ptr noundef %1, ptr addrspace(271) noundef %2) local_unnamed_addr #3 !dbg !1703 {
  %4 = alloca [4 x float], align 16, !DIAssignID !1712
    #dbg_assign(i1 poison, !1710, !DIExpression(), !1712, ptr %4, !DIExpression(), !1713)
    #dbg_value(ptr %0, !1707, !DIExpression(), !1713)
    #dbg_value(ptr %1, !1708, !DIExpression(), !1713)
    #dbg_value(ptr addrspace(271) %2, !1709, !DIExpression(), !1713)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1714
  %5 = load float, ptr %0, align 4, !dbg !1715
  store float %5, ptr %4, align 16, !dbg !1716, !DIAssignID !1717
    #dbg_assign(float %5, !1710, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1717, ptr %4, !DIExpression(), !1713)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1718
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1719
  %8 = load float, ptr %7, align 4, !dbg !1720
  store float %8, ptr %6, align 4, !dbg !1716, !DIAssignID !1721
    #dbg_assign(float %8, !1710, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1721, ptr %6, !DIExpression(), !1713)
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1718
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1722
  %11 = load float, ptr %10, align 4, !dbg !1723
  store float %11, ptr %9, align 8, !dbg !1716, !DIAssignID !1724
    #dbg_assign(float %11, !1710, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1724, ptr %9, !DIExpression(), !1713)
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1718
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1725
  %14 = load float, ptr %13, align 4, !dbg !1726
  store float %14, ptr %12, align 4, !dbg !1716, !DIAssignID !1727
    #dbg_assign(float %14, !1710, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1727, ptr %12, !DIExpression(), !1713)
  %15 = tail call i32 @Port_TerrainSnapshot(ptr noundef nonnull @sTdCollisionState) #14, !dbg !1728
  %16 = icmp eq i32 %15, 0, !dbg !1730
  br i1 %16, label %23, label %17, !dbg !1731

17:                                               ; preds = %3
  %18 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1732
  store ptr addrspace(271) %18, ptr @sTdQueryBox, align 4, !dbg !1733
  store ptr addrspace(271) %2, ptr @sTdCollisionCb, align 4, !dbg !1734
  %19 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1735
  store ptr addrspace(271) %19, ptr @sTdCollisionCtx, align 4, !dbg !1736
  store i32 0, ptr @sTdCollisionHit, align 4, !dbg !1737
  store i32 16, ptr @sTdCollisionPoly, align 16, !dbg !1738
  %20 = tail call i32 @Port_TerrainProfNow() #14, !dbg !1739
    #dbg_value(i32 %20, !1711, !DIExpression(), !1713)
  %21 = call i32 @Port_TerrainWalls(ptr noundef nonnull @sTdCollisionState, ptr noundef nonnull %4, ptr noundef nonnull @td_collision_emit, ptr noundef null) #14, !dbg !1740
  call void @Port_TerrainProfAdd(i32 noundef 3, i32 noundef %20) #14, !dbg !1741
  %22 = load i32, ptr @sTdCollisionHit, align 4, !dbg !1742
  br label %23, !dbg !1743

23:                                               ; preds = %3, %17
  %24 = phi i32 [ %22, %17 ], [ 0, %3 ], !dbg !1713
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !1744
  ret i32 %24, !dbg !1745
}

; Function Attrs: noimplicitfloat
declare !dbg !1746 dso_local i32 @Port_TerrainSnapshot(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1749 dso_local i32 @Port_TerrainProfNow() local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !1752 dso_local i32 @Port_TerrainWalls(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @td_collision_emit(ptr noundef %0, ptr readnone captures(none) %1) #3 !dbg !1758 {
  %3 = alloca %struct.ColNode, align 4, !DIAssignID !1795
    #dbg_assign(i1 poison, !1762, !DIExpression(), !1795, ptr %3, !DIExpression(), !1796)
  %4 = alloca [10 x float], align 16, !DIAssignID !1797
    #dbg_assign(i1 poison, !1772, !DIExpression(), !1797, ptr %4, !DIExpression(), !1796)
  %5 = alloca [6 x float], align 16, !DIAssignID !1798
    #dbg_assign(i1 poison, !1779, !DIExpression(), !1798, ptr %5, !DIExpression(), !1796)
    #dbg_value(ptr %0, !1760, !DIExpression(), !1796)
    #dbg_value(ptr poison, !1761, !DIExpression(), !1796)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !1799
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), !1763, !DIExpression(), !1796)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 16), !1764, !DIExpression(), !1796)
    #dbg_value(ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 32), !1765, !DIExpression(), !1796)
  %6 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !1800
    #dbg_value(ptr addrspace(271) %6, !1766, !DIExpression(), !1796)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !1801
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(40) %4, i8 0, i64 40, i1 false), !dbg !1802, !DIAssignID !1803
    #dbg_assign(i8 0, !1772, !DIExpression(), !1803, ptr %4, !DIExpression(), !1796)
    #dbg_value(i32 0, !1771, !DIExpression(), !1796)
    #dbg_value(i64 0, !1771, !DIExpression(), !1796)
  %7 = load float, ptr %0, align 4, !dbg !1804
  store float %7, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), align 16, !dbg !1807
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1808
  %9 = load float, ptr %8, align 4, !dbg !1809
  store float %9, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 4), align 4, !dbg !1810
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1811
  %11 = load float, ptr %10, align 4, !dbg !1812
  store float %11, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 8), align 8, !dbg !1813
  store float 1.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 12), align 4, !dbg !1814
    #dbg_value(i64 1, !1771, !DIExpression(), !1796)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1815
  %13 = load float, ptr %12, align 4, !dbg !1816
  store float %13, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 16), align 16, !dbg !1817
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !1808
  %15 = load float, ptr %14, align 4, !dbg !1818
  store float %15, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 20), align 4, !dbg !1819
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !1811
  %17 = load float, ptr %16, align 4, !dbg !1820
  store float %17, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 24), align 8, !dbg !1821
  store float 1.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 28), align 4, !dbg !1822
    #dbg_value(i64 2, !1771, !DIExpression(), !1796)
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !1815
  %19 = load float, ptr %18, align 4, !dbg !1823
  store float %19, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 32), align 16, !dbg !1824
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !1808
  %21 = load float, ptr %20, align 4, !dbg !1825
  store float %21, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 36), align 4, !dbg !1826
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !1811
  %23 = load float, ptr %22, align 4, !dbg !1827
  store float %23, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 40), align 8, !dbg !1828
  store float 1.000000e+00, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 44), align 4, !dbg !1829
    #dbg_value(i64 3, !1771, !DIExpression(), !1796)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !1830
  %24 = load ptr addrspace(271), ptr @sTdQueryBox, align 4, !dbg !1831
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1831
  %26 = call i32 @Port_TerrainNativeBoxAdmit(ptr noundef nonnull %0, ptr noundef %25, ptr noundef nonnull %5) #14, !dbg !1832
    #dbg_value(i32 %26, !1778, !DIExpression(), !1796)
  %27 = icmp eq i32 %26, 0, !dbg !1833
  br i1 %27, label %203, label %28, !dbg !1835

28:                                               ; preds = %2
  %29 = load ptr addrspace(271), ptr @sTdCollisionCb, align 4, !dbg !1836
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1837
  %31 = icmp eq ptr %30, @StgCol_SegCb, !dbg !1838
  br i1 %31, label %32, label %37, !dbg !1839

32:                                               ; preds = %28
  %33 = load ptr addrspace(271), ptr @sTdCollisionCtx, align 4, !dbg !1840
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1840
  %35 = call i32 @Port_TerrainSegmentMaySkip(ptr noundef %34, ptr noundef nonnull %0, ptr noundef nonnull %5) #14, !dbg !1841
  %36 = icmp eq i32 %35, 0, !dbg !1842
    #dbg_value(i1 %36, !1777, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1796)
  br i1 %36, label %37, label %203, !dbg !1843

37:                                               ; preds = %28, %32
  %38 = call i32 @Port_TerrainPreparedGet(ptr noundef nonnull %0, ptr noundef nonnull %4) #14, !dbg !1845
    #dbg_value(i32 %38, !1776, !DIExpression(), !1796)
  %39 = icmp eq i32 %38, 0, !dbg !1846
  %40 = getelementptr inbounds nuw i8, ptr %3, i64 12
  br i1 %39, label %57, label %41, !dbg !1847

41:                                               ; preds = %37
    #dbg_value(i32 0, !1771, !DIExpression(), !1796)
    #dbg_value(i64 0, !1771, !DIExpression(), !1796)
  %42 = load float, ptr %4, align 16, !dbg !1848
  store float %42, ptr %3, align 4, !dbg !1852
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1853
  %44 = load float, ptr %43, align 4, !dbg !1854
  store float %44, ptr %40, align 4, !dbg !1855
    #dbg_value(i64 1, !1771, !DIExpression(), !1796)
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1856
  %46 = load float, ptr %45, align 4, !dbg !1857
  %47 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1858
  store float %46, ptr %47, align 4, !dbg !1859
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1853
  %49 = load float, ptr %48, align 16, !dbg !1860
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1861
  store float %49, ptr %50, align 4, !dbg !1862
    #dbg_value(i64 2, !1771, !DIExpression(), !1796)
  %51 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1856
  %52 = load float, ptr %51, align 8, !dbg !1863
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1858
  store float %52, ptr %53, align 4, !dbg !1864
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !1853
  %55 = load float, ptr %54, align 4, !dbg !1865
  %56 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1861
  store float %55, ptr %56, align 4, !dbg !1866
    #dbg_value(i64 3, !1771, !DIExpression(), !1796)
  br label %100, !dbg !1867

57:                                               ; preds = %37
    #dbg_value(i32 0, !1771, !DIExpression(), !1796)
    #dbg_value(i64 0, !1771, !DIExpression(), !1796)
  %58 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 16), align 4, !dbg !1869
  %59 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 32), align 4, !dbg !1870
    #dbg_value(float %58, !1466, !DIExpression(), !1871)
    #dbg_value(float %59, !1471, !DIExpression(), !1871)
  %60 = fcmp olt float %58, %59, !dbg !1873
  %61 = select i1 %60, float %58, float %59, !dbg !1874
    #dbg_value(float %61, !1783, !DIExpression(), !1875)
  %62 = load float, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), align 4, !dbg !1876
    #dbg_value(float %62, !1789, !DIExpression(), !1875)
    #dbg_value(float %62, !1466, !DIExpression(), !1877)
    #dbg_value(float %61, !1471, !DIExpression(), !1877)
  %63 = fcmp olt float %62, %61, !dbg !1879
  %64 = select i1 %63, float %62, float %61, !dbg !1880
  store float %64, ptr %3, align 4, !dbg !1881
    #dbg_value(float %58, !1479, !DIExpression(), !1882)
    #dbg_value(float %59, !1482, !DIExpression(), !1882)
  %65 = fcmp ogt float %58, %59, !dbg !1884
  %66 = select i1 %65, float %58, float %59, !dbg !1885
    #dbg_value(float %66, !1790, !DIExpression(), !1886)
    #dbg_value(float %62, !1792, !DIExpression(), !1886)
    #dbg_value(float %62, !1479, !DIExpression(), !1887)
    #dbg_value(float %66, !1482, !DIExpression(), !1887)
  %67 = fcmp ogt float %62, %66, !dbg !1889
  %68 = select i1 %67, float %62, float %66, !dbg !1890
  store float %68, ptr %40, align 4, !dbg !1891
    #dbg_value(i64 1, !1771, !DIExpression(), !1796)
  %69 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 20), align 4, !dbg !1869
  %70 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 36), align 4, !dbg !1870
    #dbg_value(float %69, !1466, !DIExpression(), !1871)
    #dbg_value(float %70, !1471, !DIExpression(), !1871)
  %71 = fcmp olt float %69, %70, !dbg !1892
  %72 = select i1 %71, float %69, float %70, !dbg !1893
    #dbg_value(float %72, !1783, !DIExpression(), !1875)
  %73 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 4), align 4, !dbg !1894
    #dbg_value(float %73, !1789, !DIExpression(), !1875)
    #dbg_value(float %73, !1466, !DIExpression(), !1877)
    #dbg_value(float %72, !1471, !DIExpression(), !1877)
  %74 = fcmp olt float %73, %72, !dbg !1895
  %75 = select i1 %74, float %73, float %72, !dbg !1896
  %76 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1897
  store float %75, ptr %76, align 4, !dbg !1898
    #dbg_value(float %69, !1479, !DIExpression(), !1882)
    #dbg_value(float %70, !1482, !DIExpression(), !1882)
  %77 = fcmp ogt float %69, %70, !dbg !1899
  %78 = select i1 %77, float %69, float %70, !dbg !1900
    #dbg_value(float %78, !1790, !DIExpression(), !1886)
    #dbg_value(float %73, !1792, !DIExpression(), !1886)
    #dbg_value(float %73, !1479, !DIExpression(), !1887)
    #dbg_value(float %78, !1482, !DIExpression(), !1887)
  %79 = fcmp ogt float %73, %78, !dbg !1901
  %80 = select i1 %79, float %73, float %78, !dbg !1902
  %81 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !1903
  store float %80, ptr %81, align 4, !dbg !1904
    #dbg_value(i64 2, !1771, !DIExpression(), !1796)
  %82 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 24), align 4, !dbg !1869
  %83 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 40), align 4, !dbg !1870
    #dbg_value(float %82, !1466, !DIExpression(), !1871)
    #dbg_value(float %83, !1471, !DIExpression(), !1871)
  %84 = fcmp olt float %82, %83, !dbg !1905
  %85 = select i1 %84, float %82, float %83, !dbg !1906
    #dbg_value(float %85, !1783, !DIExpression(), !1875)
  %86 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 8), align 4, !dbg !1907
    #dbg_value(float %86, !1789, !DIExpression(), !1875)
    #dbg_value(float %86, !1466, !DIExpression(), !1877)
    #dbg_value(float %85, !1471, !DIExpression(), !1877)
  %87 = fcmp olt float %86, %85, !dbg !1908
  %88 = select i1 %87, float %86, float %85, !dbg !1909
  %89 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !1897
  store float %88, ptr %89, align 4, !dbg !1910
    #dbg_value(float %82, !1479, !DIExpression(), !1882)
    #dbg_value(float %83, !1482, !DIExpression(), !1882)
  %90 = fcmp ogt float %82, %83, !dbg !1911
  %91 = select i1 %90, float %82, float %83, !dbg !1912
    #dbg_value(float %91, !1790, !DIExpression(), !1886)
    #dbg_value(float %86, !1792, !DIExpression(), !1886)
    #dbg_value(float %86, !1479, !DIExpression(), !1887)
    #dbg_value(float %91, !1482, !DIExpression(), !1887)
  %92 = fcmp ogt float %86, %91, !dbg !1913
  %93 = select i1 %92, float %86, float %91, !dbg !1914
  %94 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !1903
  store float %93, ptr %94, align 4, !dbg !1915
    #dbg_value(i64 3, !1771, !DIExpression(), !1796)
    #dbg_value(i32 0, !1771, !DIExpression(), !1796)
    #dbg_value(i64 0, !1771, !DIExpression(), !1796)
  store float %64, ptr %4, align 16, !dbg !1916
  %95 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1919
  store float %68, ptr %95, align 4, !dbg !1920
    #dbg_value(i64 1, !1771, !DIExpression(), !1796)
  %96 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !1921
  store float %75, ptr %96, align 4, !dbg !1922
  %97 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1919
  store float %80, ptr %97, align 16, !dbg !1923
    #dbg_value(i64 2, !1771, !DIExpression(), !1796)
  %98 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1921
  store float %88, ptr %98, align 8, !dbg !1924
  %99 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !1919
  store float %93, ptr %99, align 4, !dbg !1925
    #dbg_value(i64 3, !1771, !DIExpression(), !1796)
  call void @Port_TerrainPreparedPut(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef 1) #14, !dbg !1926
  br label %100

100:                                              ; preds = %41, %57
  %101 = phi float [ %52, %41 ], [ %88, %57 ]
  %102 = phi float [ %55, %41 ], [ %93, %57 ]
  %103 = phi float [ %46, %41 ], [ %75, %57 ]
  %104 = phi float [ %49, %41 ], [ %80, %57 ]
  %105 = phi float [ %42, %41 ], [ %64, %57 ]
  %106 = phi float [ %44, %41 ], [ %68, %57 ]
  %107 = load ptr addrspace(271), ptr @sTdQueryBox, align 4, !dbg !1867
  %108 = icmp eq ptr addrspace(271) %107, null, !dbg !1927
  br i1 %108, label %133, label %109, !dbg !1928

109:                                              ; preds = %100
  %110 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !1929
    #dbg_value(ptr %3, !1023, !DIExpression(), !1930)
    #dbg_value(ptr %110, !1024, !DIExpression(), !1930)
    #dbg_value(ptr %110, !701, !DIExpression(), !1932)
    #dbg_value(ptr %3, !702, !DIExpression(), !1932)
    #dbg_value(i32 0, !703, !DIExpression(), !1932)
  %111 = load float, ptr %110, align 4, !dbg !1934
  %112 = fcmp ogt float %111, %106, !dbg !1935
  br i1 %112, label %203, label %113, !dbg !1936

113:                                              ; preds = %109
  %114 = getelementptr inbounds nuw i8, ptr %110, i64 12, !dbg !1937
  %115 = load float, ptr %114, align 4, !dbg !1938
  %116 = fcmp olt float %115, %105, !dbg !1939
  br i1 %116, label %203, label %117, !dbg !1940

117:                                              ; preds = %113
  %118 = getelementptr inbounds nuw i8, ptr %110, i64 4, !dbg !1941
  %119 = load float, ptr %118, align 4, !dbg !1941
  %120 = fcmp ogt float %119, %104, !dbg !1942
  br i1 %120, label %203, label %121, !dbg !1943

121:                                              ; preds = %117
  %122 = getelementptr inbounds nuw i8, ptr %110, i64 16, !dbg !1944
  %123 = load float, ptr %122, align 4, !dbg !1944
  %124 = fcmp olt float %123, %103, !dbg !1945
  br i1 %124, label %203, label %125, !dbg !1946

125:                                              ; preds = %121
  %126 = getelementptr inbounds nuw i8, ptr %110, i64 8, !dbg !1947
  %127 = load float, ptr %126, align 4, !dbg !1947
  %128 = fcmp ogt float %127, %102, !dbg !1948
  br i1 %128, label %203, label %129, !dbg !1949

129:                                              ; preds = %125
  %130 = getelementptr inbounds nuw i8, ptr %110, i64 20, !dbg !1950
  %131 = load float, ptr %130, align 4, !dbg !1950
  %132 = fcmp olt float %131, %101, !dbg !1951
  br i1 %132, label %203, label %133, !dbg !1952

133:                                              ; preds = %129, %100
  switch i32 %38, label %143 [
    i32 3, label %203
    i32 2, label %134
  ], !dbg !1953

134:                                              ; preds = %133
  %135 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !1955
  %136 = load float, ptr %135, align 8, !dbg !1957
  %137 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !1958
  %138 = load float, ptr %137, align 4, !dbg !1959
  %139 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !1960
  %140 = load float, ptr %139, align 16, !dbg !1961
  %141 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !1962
  %142 = load float, ptr %141, align 4, !dbg !1963
  store float %136, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 16), align 16, !dbg !1964
  store float %138, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 20), align 4, !dbg !1964
  store float %140, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 24), align 8, !dbg !1964
  store float %142, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 28), align 4, !dbg !1964
  br label %193, !dbg !1965

143:                                              ; preds = %133
  %144 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 20), align 4, !dbg !1966
  %145 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 4), align 4, !dbg !1968
  %146 = fsub float %144, %145, !dbg !1969
  %147 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 40), align 8, !dbg !1970
  %148 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 8), align 8, !dbg !1971
  %149 = fsub float %147, %148, !dbg !1972
  %150 = fmul float %146, %149, !dbg !1973
  %151 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 24), align 8, !dbg !1974
  %152 = fsub float %151, %148, !dbg !1975
  %153 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 36), align 4, !dbg !1976
  %154 = fsub float %153, %145, !dbg !1977
  %155 = fmul float %152, %154, !dbg !1978
  %156 = fsub float %150, %155, !dbg !1979
    #dbg_value(float %156, !1767, !DIExpression(), !1796)
  %157 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 32), align 16, !dbg !1980
  %158 = load float, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), align 16, !dbg !1981
  %159 = fsub float %157, %158, !dbg !1982
  %160 = fmul float %152, %159, !dbg !1983
  %161 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 16), align 16, !dbg !1984
  %162 = fsub float %161, %158, !dbg !1985
  %163 = fmul float %149, %162, !dbg !1986
  %164 = fsub float %160, %163, !dbg !1987
    #dbg_value(float %164, !1768, !DIExpression(), !1796)
  %165 = fmul float %154, %162, !dbg !1988
  %166 = fmul float %146, %159, !dbg !1989
  %167 = fsub float %165, %166, !dbg !1990
    #dbg_value(float %167, !1769, !DIExpression(), !1796)
  %168 = fmul float %156, %156, !dbg !1991
  %169 = fmul float %164, %164, !dbg !1992
  %170 = fadd float %168, %169, !dbg !1993
  %171 = fmul float %167, %167, !dbg !1994
  %172 = fadd float %171, %170, !dbg !1995
  %173 = call float @Port_sqrtf(float noundef %172) #14, !dbg !1996
    #dbg_value(float %173, !1770, !DIExpression(), !1796)
  %174 = fcmp olt float %173, 0x3EB0C6F7A0000000, !dbg !1997
  br i1 %174, label %175, label %176, !dbg !1999

175:                                              ; preds = %143
  call void @Port_TerrainPreparedPut(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef 3) #14, !dbg !2000
  br label %203, !dbg !2002

176:                                              ; preds = %143
  %177 = fdiv float %156, %173, !dbg !2003
  %178 = fdiv float %164, %173, !dbg !2004
  %179 = fdiv float %167, %173, !dbg !2005
  %180 = load float, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), align 16, !dbg !2006
  %181 = fmul float %156, %180, !dbg !2007
  %182 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 4), align 4, !dbg !2008
  %183 = fmul float %164, %182, !dbg !2009
  %184 = fadd float %181, %183, !dbg !2010
  %185 = load float, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @sTdCollisionVertices to ptr addrspace(271)), i32 8), align 8, !dbg !2011
  %186 = fmul float %167, %185, !dbg !2012
  %187 = fadd float %184, %186, !dbg !2013
  %188 = fdiv float %187, %173, !dbg !2014
  store float %177, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 16), align 16, !dbg !2015
  store float %178, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 20), align 4, !dbg !2015
  store float %179, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 24), align 8, !dbg !2015
  store float %188, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionPoly, i64 28), align 4, !dbg !2015
  %189 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !2016
  store float %177, ptr %189, align 8, !dbg !2017, !DIAssignID !2018
    #dbg_assign(float %177, !1772, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2018, ptr %189, !DIExpression(), !1796)
  %190 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !2019
  store float %178, ptr %190, align 4, !dbg !2020, !DIAssignID !2021
    #dbg_assign(float %178, !1772, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2021, ptr %190, !DIExpression(), !1796)
  %191 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2022
  store float %179, ptr %191, align 16, !dbg !2023, !DIAssignID !2024
    #dbg_assign(float %179, !1772, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2024, ptr %191, !DIExpression(), !1796)
  %192 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !2025
  store float %188, ptr %192, align 4, !dbg !2026, !DIAssignID !2027
    #dbg_assign(float %188, !1772, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2027, ptr %192, !DIExpression(), !1796)
  call void @Port_TerrainPreparedPut(ptr noundef nonnull %0, ptr noundef nonnull %4, i32 noundef 2) #14, !dbg !2028
  br label %193

193:                                              ; preds = %176, %134
  %194 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2029
  store i32 0, ptr %194, align 4, !dbg !2030, !DIAssignID !2031
    #dbg_assign(i32 0, !1762, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2031, ptr %194, !DIExpression(), !1796)
  %195 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !2032
  store i32 -1, ptr %195, align 4, !dbg !2033, !DIAssignID !2034
    #dbg_assign(i32 -1, !1762, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2034, ptr %195, !DIExpression(), !1796)
  store ptr addrspace(271) addrspacecast (ptr @sTdCollisionMesh to ptr addrspace(271)), ptr @gStgColMesh, align 4, !dbg !2035
  %196 = call i32 @Port_TerrainProfNow() #14, !dbg !2036
    #dbg_value(i32 %196, !1793, !DIExpression(), !2037)
  %197 = load ptr addrspace(271), ptr @sTdCollisionCb, align 4, !dbg !2038
  %198 = load ptr addrspace(271), ptr @sTdCollisionCtx, align 4, !dbg !2039
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !2039
  %p32fix.2 = addrspacecast ptr addrspace(271) %197 to ptr
  %200 = call i32 %p32fix.2(ptr noundef nonnull %3, ptr noundef %199) #14, !dbg !2040
  %201 = load i32, ptr @sTdCollisionHit, align 4, !dbg !2041
  %202 = or i32 %201, %200, !dbg !2042
  store i32 %202, ptr @sTdCollisionHit, align 4, !dbg !2043
  call void @Port_TerrainProfAdd(i32 noundef 8, i32 noundef %196) #14, !dbg !2044
  store ptr addrspace(271) %6, ptr @gStgColMesh, align 4, !dbg !2045
  br label %203, !dbg !2046

203:                                              ; preds = %129, %125, %121, %117, %113, %109, %133, %32, %2, %193, %175
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !2046
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !2046
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !2046
  ret void, !dbg !2047
}

; Function Attrs: noimplicitfloat
declare !dbg !2048 dso_local void @Port_TerrainProfAdd(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ColMesh_WalkBox(ptr noundef readonly captures(address) %0, ptr noundef %1, ptr noundef %2, ptr addrspace(271) noundef %3) local_unnamed_addr #3 !dbg !2051 {
  %5 = alloca %struct.ColBox, align 4, !DIAssignID !2069
    #dbg_assign(i1 poison, !2060, !DIExpression(), !2069, ptr %5, !DIExpression(), !2070)
    #dbg_value(ptr %0, !2055, !DIExpression(), !2070)
    #dbg_value(ptr %1, !2056, !DIExpression(), !2070)
    #dbg_value(ptr %2, !2057, !DIExpression(), !2070)
    #dbg_value(ptr addrspace(271) %3, !2058, !DIExpression(), !2070)
  %6 = load i32, ptr %0, align 4, !dbg !2071
  %7 = icmp slt i32 %6, 1, !dbg !2073
  %8 = icmp eq ptr addrspace(271) %3, null
  %9 = or i1 %8, %7, !dbg !2074
  br i1 %9, label %113, label %10, !dbg !2074

10:                                               ; preds = %4
  %11 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !2075
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2076
  %13 = load i32, ptr %12, align 4, !dbg !2076
  %14 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %13, !dbg !2077
    #dbg_value(ptr addrspace(271) %14, !2059, !DIExpression(), !2070)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !2078
    #dbg_value(i32 0, !2061, !DIExpression(), !2070)
    #dbg_value(i32 0, !2062, !DIExpression(), !2070)
  %15 = load i32, ptr @gPortTerrainStaticWalk, align 4, !dbg !2079
  %16 = icmp eq i32 %15, 0, !dbg !2080
  br i1 %16, label %107, label %17, !dbg !2081

17:                                               ; preds = %10
  %18 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !2082
  %19 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !2083
  %20 = icmp eq ptr addrspace(271) %18, %19, !dbg !2084
  br i1 %20, label %21, label %107, !dbg !2085

21:                                               ; preds = %17
  %22 = tail call i32 @Port_TerrainSnapshot(ptr noundef nonnull @sTdCollisionState) #14, !dbg !2086
  %23 = icmp eq i32 %22, 0, !dbg !2087
  br i1 %23, label %107, label %24, !dbg !2088

24:                                               ; preds = %21
  %25 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionState, i64 4), align 4
    #dbg_value(float 0.000000e+00, !2066, !DIExpression(), !2089)
    #dbg_value(i32 0, !2063, !DIExpression(), !2089)
  %26 = icmp sgt i32 %25, 0, !dbg !2090
  br i1 %26, label %27, label %81, !dbg !2092

27:                                               ; preds = %24
  %28 = zext nneg i32 %25 to i64, !dbg !2093
  %29 = and i64 %28, 3, !dbg !2094
  %30 = icmp ult i32 %25, 4, !dbg !2094
  br i1 %30, label %62, label %31, !dbg !2094

31:                                               ; preds = %27
  %32 = and i64 %28, 2147483644, !dbg !2094
  br label %33, !dbg !2094

33:                                               ; preds = %33, %31
  %34 = phi i64 [ 0, %31 ], [ %57, %33 ]
  %35 = phi float [ 0.000000e+00, %31 ], [ %56, %33 ]
  %36 = phi i64 [ 0, %31 ], [ %58, %33 ]
    #dbg_value(float %35, !2066, !DIExpression(), !2089)
    #dbg_value(i64 %34, !2063, !DIExpression(), !2089)
  %37 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionState, i64 16), i64 %34, !dbg !2095
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 24, !dbg !2097
  %39 = load float, ptr %38, align 4, !dbg !2097
  %40 = fcmp ogt float %39, %35, !dbg !2098
  %41 = select i1 %40, float %39, float %35, !dbg !2099
    #dbg_value(float %41, !2066, !DIExpression(), !2089)
    #dbg_value(i64 %34, !2063, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !2089)
  %42 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionState, i64 16), i64 %34, !dbg !2095
  %43 = getelementptr inbounds nuw i8, ptr %42, i64 72, !dbg !2097
  %44 = load float, ptr %43, align 4, !dbg !2097
  %45 = fcmp ogt float %44, %41, !dbg !2100
  %46 = select i1 %45, float %44, float %41, !dbg !2101
    #dbg_value(float %46, !2066, !DIExpression(), !2089)
    #dbg_value(i64 %34, !2063, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !2089)
  %47 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionState, i64 16), i64 %34, !dbg !2095
  %48 = getelementptr inbounds nuw i8, ptr %47, i64 120, !dbg !2097
  %49 = load float, ptr %48, align 4, !dbg !2097
  %50 = fcmp ogt float %49, %46, !dbg !2102
  %51 = select i1 %50, float %49, float %46, !dbg !2103
    #dbg_value(float %51, !2066, !DIExpression(), !2089)
    #dbg_value(i64 %34, !2063, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !2089)
  %52 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionState, i64 16), i64 %34, !dbg !2095
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 168, !dbg !2097
  %54 = load float, ptr %53, align 4, !dbg !2097
  %55 = fcmp ogt float %54, %51, !dbg !2104
  %56 = select i1 %55, float %54, float %51, !dbg !2105
    #dbg_value(float %56, !2066, !DIExpression(), !2089)
  %57 = add nuw nsw i64 %34, 4, !dbg !2106
    #dbg_value(i64 %57, !2063, !DIExpression(), !2089)
  %58 = add i64 %36, 4, !dbg !2107
  %59 = icmp eq i64 %58, %32, !dbg !2107
  br i1 %59, label %60, label %33, !dbg !2107, !llvm.loop !2108

60:                                               ; preds = %33
  %61 = icmp eq i64 %29, 0, !dbg !2094
  br i1 %61, label %78, label %62, !dbg !2094

62:                                               ; preds = %60, %27
  %63 = phi i64 [ 0, %27 ], [ %57, %60 ]
  %64 = phi float [ 0.000000e+00, %27 ], [ %56, %60 ]
  %65 = icmp ne i64 %29, 0, !dbg !2110
  tail call void @llvm.assume(i1 %65), !dbg !2110
  br label %66, !dbg !2110

66:                                               ; preds = %66, %62
  %67 = phi i64 [ %63, %62 ], [ %75, %66 ]
  %68 = phi float [ %64, %62 ], [ %74, %66 ]
  %69 = phi i64 [ 0, %62 ], [ %76, %66 ]
    #dbg_value(float %68, !2066, !DIExpression(), !2089)
    #dbg_value(i64 %67, !2063, !DIExpression(), !2089)
  %70 = getelementptr inbounds nuw %struct.TdScar, ptr getelementptr inbounds nuw (i8, ptr @sTdCollisionState, i64 16), i64 %67, !dbg !2095
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 24, !dbg !2097
  %72 = load float, ptr %71, align 4, !dbg !2097
  %73 = fcmp ogt float %72, %68, !dbg !2111
  %74 = select i1 %73, float %72, float %68, !dbg !2112
    #dbg_value(float %74, !2066, !DIExpression(), !2089)
  %75 = add nuw nsw i64 %67, 1, !dbg !2113
    #dbg_value(i64 %75, !2063, !DIExpression(), !2089)
  %76 = add i64 %69, 1, !dbg !2114
  %77 = icmp eq i64 %76, %29, !dbg !2114
  br i1 %77, label %78, label %66, !dbg !2114, !llvm.loop !2115

78:                                               ; preds = %66, %60
  %79 = phi float [ %56, %60 ], [ %74, %66 ], !dbg !2099
  %80 = fadd float %79, 2.000000e+00, !dbg !2117
  br label %81, !dbg !2118

81:                                               ; preds = %78, %24
  %82 = phi float [ 2.000000e+00, %24 ], [ %80, %78 ], !dbg !2119
  %83 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2118
  store ptr addrspace(271) %83, ptr @sTdQueryBox, align 4, !dbg !2120
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %5, ptr noundef nonnull align 4 dereferenceable(24) %1, i64 24, i1 false), !dbg !2121, !DIAssignID !2122
    #dbg_assign(i1 poison, !2060, !DIExpression(), !2122, ptr %5, !DIExpression(), !2070)
  %84 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2123
  %85 = load float, ptr %84, align 4, !dbg !2124
  %86 = fsub float %85, %82, !dbg !2125
  store float %86, ptr %84, align 4, !dbg !2126, !DIAssignID !2127
    #dbg_assign(float %86, !2060, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2127, ptr %84, !DIExpression(), !2070)
  %87 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !2128
  %88 = load float, ptr %87, align 4, !dbg !2129
  %89 = fadd float %82, %88, !dbg !2130
  store float %89, ptr %87, align 4, !dbg !2131, !DIAssignID !2132
    #dbg_assign(float %89, !2060, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2132, ptr %87, !DIExpression(), !2070)
    #dbg_value(ptr %5, !2056, !DIExpression(), !2070)
  store ptr addrspace(271) %3, ptr @sTdCollisionCb, align 4, !dbg !2133
  %90 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2134
  store ptr addrspace(271) %90, ptr @sTdCollisionCtx, align 4, !dbg !2135
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @td_collision_leaf to ptr addrspace(271)), !2058, !DIExpression(), !2070)
    #dbg_value(i32 1, !2062, !DIExpression(), !2070)
  %91 = tail call i32 @Port_TerrainProfNow() #14, !dbg !2136
    #dbg_value(i32 %91, !2061, !DIExpression(), !2070)
  %92 = load ptr addrspace(271), ptr @sTdQueryBox, align 4, !dbg !2137
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 12, !dbg !2138
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !2137
  %95 = load float, ptr addrspace(271) %92, align 4, !dbg !2139
  %96 = fsub float %94, %95, !dbg !2140
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 20, !dbg !2141
  %98 = load float, ptr addrspace(271) %97, align 4, !dbg !2141
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !2142
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !2142
  %101 = fsub float %98, %100, !dbg !2143
    #dbg_value(float %96, !1479, !DIExpression(), !2144)
    #dbg_value(float %101, !1482, !DIExpression(), !2144)
  %102 = fcmp ogt float %96, %101, !dbg !2146
  %103 = select i1 %102, float %96, float %101, !dbg !2147
  %104 = fptoui float %103 to i32, !dbg !2148
    #dbg_value(i32 %104, !2067, !DIExpression(), !2149)
  tail call void @Port_TerrainProfValue(i32 noundef 9, i32 noundef %104) #14, !dbg !2150
    #dbg_value(i32 poison, !2062, !DIExpression(), !2070)
    #dbg_value(i32 %91, !2061, !DIExpression(), !2070)
    #dbg_value(ptr %5, !2056, !DIExpression(), !2070)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @td_collision_leaf to ptr addrspace(271)), !2058, !DIExpression(), !2070)
  %105 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2151
  store ptr addrspace(271) %105, ptr @gColWalkBox, align 4, !dbg !2152
  store ptr addrspace(271) addrspacecast (ptr @td_collision_leaf to ptr addrspace(271)), ptr @gColWalkCb, align 4, !dbg !2153
  store ptr addrspace(271) %90, ptr @gColWalkCtx, align 4, !dbg !2154
  store i32 0, ptr @gColWalkCount, align 4, !dbg !2155
  %106 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2156
  call void @ColMesh_WalkNode(ptr noundef %106, ptr noundef nonnull %5, i32 noundef 0) #16, !dbg !2157
  call void @Port_TerrainProfAdd(i32 noundef 2, i32 noundef %91) #14, !dbg !2158
  br label %111, !dbg !2158

107:                                              ; preds = %10, %17, %21
    #dbg_value(i32 poison, !2062, !DIExpression(), !2070)
    #dbg_value(i32 %91, !2061, !DIExpression(), !2070)
    #dbg_value(ptr %5, !2056, !DIExpression(), !2070)
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @td_collision_leaf to ptr addrspace(271)), !2058, !DIExpression(), !2070)
  %108 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2160
  store ptr addrspace(271) %108, ptr @gColWalkBox, align 4, !dbg !2161
  store ptr addrspace(271) %3, ptr @gColWalkCb, align 4, !dbg !2162
  %109 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2163
  store ptr addrspace(271) %109, ptr @gColWalkCtx, align 4, !dbg !2164
  store i32 0, ptr @gColWalkCount, align 4, !dbg !2165
  %110 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !2156
  tail call void @ColMesh_WalkNode(ptr noundef %110, ptr noundef %1, i32 noundef 0) #16, !dbg !2157
  br label %111, !dbg !2166

111:                                              ; preds = %107, %81
  %112 = load i32, ptr @gColWalkCount, align 4, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !2168
  br label %113

113:                                              ; preds = %4, %111
  %114 = phi i32 [ %112, %111 ], [ 0, %4 ], !dbg !2070
  ret i32 %114, !dbg !2169
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #9

; Function Attrs: noimplicitfloat nounwind uwtable
define internal i32 @td_collision_leaf(ptr noundef %0, ptr readnone captures(none) %1) #3 !dbg !2170 {
  %3 = alloca [3 x %struct.ColVec], align 16, !DIAssignID !2186
    #dbg_assign(i1 poison, !2176, !DIExpression(), !2186, ptr %3, !DIExpression(), !2187)
  %4 = alloca [36 x float], align 16, !DIAssignID !2188
    #dbg_assign(i1 poison, !2177, !DIExpression(), !2188, ptr %4, !DIExpression(), !2187)
  %5 = alloca [4 x float], align 16, !DIAssignID !2189
    #dbg_assign(i1 poison, !2182, !DIExpression(), !2189, ptr %5, !DIExpression(), !2190)
    #dbg_value(ptr %0, !2172, !DIExpression(), !2187)
    #dbg_value(ptr poison, !2173, !DIExpression(), !2187)
  %6 = load ptr addrspace(271), ptr @gStgColMesh, align 4, !dbg !2191
    #dbg_value(ptr addrspace(271) %6, !2174, !DIExpression(), !2187)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2192
    #dbg_value(ptr %7, !473, !DIExpression(), !2193)
    #dbg_value(i32 poison, !474, !DIExpression(), !2193)
  %8 = icmp eq ptr %7, @sTdCollisionMesh, !dbg !2195
  br i1 %8, label %18, label %9, !dbg !2196

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2197
  %11 = load i32, ptr %10, align 4, !dbg !2197
    #dbg_value(i32 %11, !474, !DIExpression(), !2193)
  %12 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !2198
  %13 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !2199
  %14 = load i32, ptr %13, align 4, !dbg !2199
  %15 = getelementptr inbounds i32, ptr addrspace(271) %12, i32 %14, !dbg !2200
    #dbg_value(ptr addrspace(271) %15, !475, !DIExpression(), !2193)
  %16 = getelementptr inbounds %struct.ColPoly, ptr addrspace(271) %15, i32 %11, !dbg !2201
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2202
  br label %18, !dbg !2203

18:                                               ; preds = %2, %9
  %19 = phi ptr [ %17, %9 ], [ @sTdCollisionPoly, %2 ], !dbg !2193
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !2204
    #dbg_value(ptr addrspace(271) %20, !2175, !DIExpression(), !2187)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !2205
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !2206
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2207
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(128) %21, i8 0, i64 128, i1 false), !dbg !2207, !DIAssignID !2208
    #dbg_assign(i8 0, !2177, !DIExpression(), !2208, ptr %4, !DIExpression(), !2187)
    #dbg_assign(i8 0, !2177, !DIExpression(DW_OP_LLVM_fragment, 0, 128), !2209, ptr poison, !DIExpression(), !2187)
  tail call void @Port_TerrainProfCount(i32 noundef 7) #14, !dbg !2210
  %22 = load i32, ptr addrspace(271) %20, align 16, !dbg !2211
  %23 = and i32 %22, 134217728, !dbg !2213
  %24 = icmp eq i32 %23, 0, !dbg !2214
  br i1 %24, label %30, label %25, !dbg !2215

25:                                               ; preds = %18
  %26 = load ptr addrspace(271), ptr @sTdCollisionCb, align 4, !dbg !2216
  %27 = load ptr addrspace(271), ptr @sTdCollisionCtx, align 4, !dbg !2217
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !2217
  %p32fix.3 = addrspacecast ptr addrspace(271) %26 to ptr
  %29 = tail call i32 %p32fix.3(ptr noundef nonnull %0, ptr noundef %28) #14, !dbg !2218
  br label %100, !dbg !2219

30:                                               ; preds = %18
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !2220
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !2221
    #dbg_value(ptr %7, !435, !DIExpression(), !2222)
    #dbg_value(ptr %19, !436, !DIExpression(), !2222)
    #dbg_value(ptr %3, !437, !DIExpression(), !2222)
    #dbg_value(ptr %31, !438, !DIExpression(), !2222)
    #dbg_value(ptr %32, !439, !DIExpression(), !2222)
  br i1 %8, label %33, label %34, !dbg !2224

33:                                               ; preds = %30
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull @sTdCollisionVertices) #14, !dbg !2225
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 16)) #14, !dbg !2226
  br label %51, !dbg !2227

34:                                               ; preds = %30
  %35 = load ptr addrspace(271), ptr @gColMeshBase, align 4, !dbg !2228
  %36 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !2229
  %37 = load i32, ptr %36, align 4, !dbg !2229
  %38 = getelementptr inbounds i32, ptr addrspace(271) %35, i32 %37, !dbg !2230
    #dbg_value(ptr addrspace(271) %38, !440, !DIExpression(), !2222)
  %39 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !2231
  %40 = load i32, ptr %39, align 4, !dbg !2232
  %41 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %38, i32 %40, !dbg !2233
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !2234
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %42) #14, !dbg !2235
  %43 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !2236
  %44 = load i32, ptr %43, align 4, !dbg !2236
  %45 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %38, i32 %44, !dbg !2237
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2238
  call void @Vec4_Copy(ptr noundef nonnull %31, ptr noundef %46) #14, !dbg !2239
  %47 = getelementptr inbounds nuw i8, ptr %19, i64 12, !dbg !2240
  %48 = load i32, ptr %47, align 4, !dbg !2240
  %49 = getelementptr inbounds %struct.ColVec, ptr addrspace(271) %38, i32 %48, !dbg !2241
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !2242
  br label %51, !dbg !2243

51:                                               ; preds = %33, %34
  %52 = phi ptr [ %50, %34 ], [ getelementptr inbounds nuw (i8, ptr @sTdCollisionVertices, i64 32), %33 ]
  call void @Vec4_Copy(ptr noundef nonnull %32, ptr noundef %52) #14, !dbg !2222
    #dbg_value(i32 0, !2181, !DIExpression(), !2187)
    #dbg_value(i64 0, !2181, !DIExpression(), !2187)
  %53 = load float, ptr %3, align 16, !dbg !2244
  store float %53, ptr %4, align 16, !dbg !2247
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2248
  %55 = load float, ptr %54, align 4, !dbg !2249
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2250
  store float %55, ptr %56, align 4, !dbg !2251
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2252
  %58 = load float, ptr %57, align 8, !dbg !2253
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2254
  store float %58, ptr %59, align 8, !dbg !2255
  %60 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2256
  store float 1.000000e+00, ptr %60, align 4, !dbg !2257
    #dbg_value(i64 1, !2181, !DIExpression(), !2187)
  %61 = load float, ptr %31, align 16, !dbg !2258
  %62 = getelementptr inbounds nuw i8, ptr %4, i64 48, !dbg !2259
  store float %61, ptr %62, align 16, !dbg !2260
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !2248
  %64 = load float, ptr %63, align 4, !dbg !2261
  %65 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2250
  store float %64, ptr %65, align 4, !dbg !2262
  %66 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !2252
  %67 = load float, ptr %66, align 8, !dbg !2263
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2254
  store float %67, ptr %68, align 8, !dbg !2264
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !2256
  store float 1.000000e+00, ptr %69, align 4, !dbg !2265
    #dbg_value(i64 2, !2181, !DIExpression(), !2187)
  %70 = load float, ptr %32, align 16, !dbg !2266
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !2259
  store float %70, ptr %71, align 16, !dbg !2267
  %72 = getelementptr inbounds nuw i8, ptr %3, i64 36, !dbg !2248
  %73 = load float, ptr %72, align 4, !dbg !2268
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 100, !dbg !2250
  store float %73, ptr %74, align 4, !dbg !2269
  %75 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !2252
  %76 = load float, ptr %75, align 8, !dbg !2270
  %77 = getelementptr inbounds nuw i8, ptr %4, i64 104, !dbg !2254
  store float %76, ptr %77, align 8, !dbg !2271
  %78 = getelementptr inbounds nuw i8, ptr %4, i64 108, !dbg !2256
  store float 1.000000e+00, ptr %78, align 4, !dbg !2272
    #dbg_value(i64 3, !2181, !DIExpression(), !2187)
  %79 = load i32, ptr addrspace(271) %20, align 16, !dbg !2273
  store i32 %79, ptr @sTdCollisionPoly, align 16, !dbg !2274
  store i32 0, ptr @sTdCollisionHit, align 4, !dbg !2275
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !2276
  %80 = load ptr addrspace(271), ptr @sTdQueryBox, align 4, !dbg !2277
  %81 = load float, ptr addrspace(271) %80, align 4, !dbg !2278
  store float %81, ptr %5, align 16, !dbg !2279, !DIAssignID !2280
    #dbg_assign(float %81, !2182, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2280, ptr %5, !DIExpression(), !2190)
  %82 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !2281
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 8, !dbg !2282
  %84 = load float, ptr addrspace(271) %83, align 4, !dbg !2283
  store float %84, ptr %82, align 4, !dbg !2279, !DIAssignID !2284
    #dbg_assign(float %84, !2182, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2284, ptr %82, !DIExpression(), !2190)
  %85 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !2281
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 12, !dbg !2285
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !2286
  store float %87, ptr %85, align 8, !dbg !2279, !DIAssignID !2287
    #dbg_assign(float %87, !2182, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2287, ptr %85, !DIExpression(), !2190)
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !2281
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 20, !dbg !2288
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !2289
  store float %90, ptr %88, align 4, !dbg !2279, !DIAssignID !2290
    #dbg_assign(float %90, !2182, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2290, ptr %88, !DIExpression(), !2190)
  %91 = call i32 @Port_TerrainProfNow() #14, !dbg !2291
    #dbg_value(i32 %91, !2184, !DIExpression(), !2190)
  %92 = call i32 @Port_TerrainRemeshBox(ptr noundef nonnull @sTdCollisionState, ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull @td_collision_emit, ptr noundef null) #14, !dbg !2292
    #dbg_value(i32 %92, !2185, !DIExpression(), !2190)
  call void @Port_TerrainProfAdd(i32 noundef 1, i32 noundef %91) #14, !dbg !2293
  %93 = icmp eq i32 %92, 0, !dbg !2294
  %94 = load i32, ptr @sTdCollisionHit, align 4, !dbg !2296
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !2297
  br i1 %93, label %95, label %100

95:                                               ; preds = %51
  %96 = load ptr addrspace(271), ptr @sTdCollisionCb, align 4, !dbg !2298
  %97 = load ptr addrspace(271), ptr @sTdCollisionCtx, align 4, !dbg !2299
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !2299
  %p32fix.4 = addrspacecast ptr addrspace(271) %96 to ptr
  %99 = call i32 %p32fix.4(ptr noundef %0, ptr noundef %98) #14, !dbg !2300
  br label %100, !dbg !2301

100:                                              ; preds = %51, %95, %25
  %101 = phi i32 [ %29, %25 ], [ %99, %95 ], [ %94, %51 ], !dbg !2187
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !2302
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !2302
  ret i32 %101, !dbg !2303
}

; Function Attrs: noimplicitfloat
declare !dbg !2304 dso_local void @Port_TerrainProfValue(i32 noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @Col_NearEq(float noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #10 !dbg !2305 {
    #dbg_value(float %0, !2309, !DIExpression(), !2312)
    #dbg_value(float %1, !2310, !DIExpression(), !2312)
    #dbg_value(float %2, !2311, !DIExpression(), !2312)
  %4 = fsub float %0, %1, !dbg !2313
  %5 = tail call float @llvm.fabs.f32(float %4), !dbg !2315
  %6 = fcmp ole float %5, %2, !dbg !2316
  %7 = zext i1 %6 to i32, !dbg !2312
  ret i32 %7, !dbg !2317
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Col_LineLineParams(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5) local_unnamed_addr #3 !dbg !2318 {
  %7 = alloca %struct.ColVec, align 16, !DIAssignID !2345
    #dbg_assign(i1 poison, !2329, !DIExpression(), !2345, ptr %7, !DIExpression(), !2346)
    #dbg_value(ptr %0, !2323, !DIExpression(), !2346)
    #dbg_value(ptr %1, !2324, !DIExpression(), !2346)
    #dbg_value(ptr %2, !2325, !DIExpression(), !2346)
    #dbg_value(ptr %3, !2326, !DIExpression(), !2346)
    #dbg_value(ptr %4, !2327, !DIExpression(), !2346)
    #dbg_value(ptr %5, !2328, !DIExpression(), !2346)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #15, !dbg !2347
    #dbg_value(float 0x3EB0C6F7A0000000, !2335, !DIExpression(), !2348)
    #dbg_value(float 1.000000e+00, !2338, !DIExpression(), !2348)
  %8 = tail call float @Vec3_LengthSq(ptr noundef %3) #14, !dbg !2349
    #dbg_value(float %8, !2339, !DIExpression(), !2348)
    #dbg_value(float %8, !2309, !DIExpression(), !2350)
    #dbg_value(float 1.000000e+00, !2310, !DIExpression(), !2350)
    #dbg_value(float 0x3EB0C6F7A0000000, !2311, !DIExpression(), !2350)
  %9 = fadd float %8, -1.000000e+00, !dbg !2352
  %10 = tail call float @llvm.fabs.f32(float %9), !dbg !2353
  %11 = fcmp ugt float %10, 0x3EB0C6F7A0000000, !dbg !2354
  br i1 %11, label %12, label %32, !dbg !2355

12:                                               ; preds = %6
    #dbg_value(float 0x3EB0C6F7A0000000, !2340, !DIExpression(), !2356)
    #dbg_value(float 1.000000e+00, !2343, !DIExpression(), !2356)
  %13 = tail call float @Vec3_LengthSq(ptr noundef %5) #14, !dbg !2357
    #dbg_value(float %13, !2344, !DIExpression(), !2356)
    #dbg_value(float %13, !2309, !DIExpression(), !2358)
    #dbg_value(float 1.000000e+00, !2310, !DIExpression(), !2358)
    #dbg_value(float 0x3EB0C6F7A0000000, !2311, !DIExpression(), !2358)
  %14 = fadd float %13, -1.000000e+00, !dbg !2360
  %15 = tail call float @llvm.fabs.f32(float %14), !dbg !2361
  %16 = fcmp ugt float %15, 0x3EB0C6F7A0000000, !dbg !2362
  br i1 %16, label %17, label %32, !dbg !2363

17:                                               ; preds = %12
  call void @Vec4_Sub(ptr noundef nonnull %7, ptr noundef %4, ptr noundef %2) #14, !dbg !2364
  %18 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef %3) #14, !dbg !2365
    #dbg_value(float %18, !2330, !DIExpression(), !2346)
  %19 = call float @Vec3_Dot(ptr noundef nonnull %7, ptr noundef %5) #14, !dbg !2366
    #dbg_value(float %19, !2331, !DIExpression(), !2346)
  %20 = call float @Vec3_Dot(ptr noundef %3, ptr noundef %5) #14, !dbg !2367
    #dbg_value(float %20, !2332, !DIExpression(), !2346)
  %21 = fmul float %20, %20, !dbg !2368
  %22 = fadd float %21, -1.000000e+00, !dbg !2369
    #dbg_value(float %22, !2333, !DIExpression(), !2346)
  %23 = fcmp olt float %22, 0xBEB0C6F7A0000000, !dbg !2370
  br i1 %23, label %24, label %32, !dbg !2372

24:                                               ; preds = %17
  %25 = fdiv float 1.000000e+00, %22, !dbg !2373
    #dbg_value(float %25, !2334, !DIExpression(), !2346)
  %26 = fmul float %19, %20, !dbg !2375
  %27 = fsub float %26, %18, !dbg !2376
  %28 = fmul float %27, %25, !dbg !2377
  %29 = fmul float %18, %20, !dbg !2378
  %30 = fsub float %19, %29, !dbg !2379
  %31 = fmul float %30, %25, !dbg !2380
  br label %32, !dbg !2381

32:                                               ; preds = %24, %17, %12, %6
  %33 = phi float [ 0.000000e+00, %12 ], [ 0.000000e+00, %6 ], [ %28, %24 ], [ 0.000000e+00, %17 ]
  %34 = phi float [ 0.000000e+00, %12 ], [ 0.000000e+00, %6 ], [ %31, %24 ], [ 0.000000e+00, %17 ]
  store float %33, ptr %0, align 4, !dbg !2346
  store float %34, ptr %1, align 4, !dbg !2346
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #15, !dbg !2382
  ret void, !dbg !2383
}

; Function Attrs: noimplicitfloat
declare !dbg !2384 dso_local float @Vec3_LengthSq(ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !2387 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColObb_Overlaps(ptr noundef %0, ptr noundef %1) local_unnamed_addr #3 !dbg !2390 {
  %3 = alloca %struct.ColVec, align 16, !DIAssignID !2412
    #dbg_assign(i1 poison, !2396, !DIExpression(), !2412, ptr %3, !DIExpression(), !2413)
  %4 = alloca %struct.ColVec, align 16, !DIAssignID !2414
    #dbg_assign(i1 poison, !2397, !DIExpression(), !2414, ptr %4, !DIExpression(), !2413)
  %5 = alloca %struct.ColVec, align 16, !DIAssignID !2415
    #dbg_assign(i1 poison, !2398, !DIExpression(), !2415, ptr %5, !DIExpression(), !2413)
    #dbg_value(ptr %0, !2394, !DIExpression(), !2413)
    #dbg_value(ptr %1, !2395, !DIExpression(), !2413)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #15, !dbg !2416
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #15, !dbg !2417
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #15, !dbg !2418
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2419
  call void @Vec3_Copy(ptr noundef nonnull %3, ptr noundef nonnull %6) #14, !dbg !2420
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2421
  call void @Vec3_Copy(ptr noundef nonnull %4, ptr noundef nonnull %7) #14, !dbg !2422
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef %0, ptr noundef %1) #14, !dbg !2423
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2424
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !2425
  %10 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %9) #14, !dbg !2426
    #dbg_value(float %10, !2399, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2413)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2427
  %12 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %11) #14, !dbg !2428
    #dbg_value(float %12, !2399, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2413)
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2429
  %14 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %13) #14, !dbg !2430
    #dbg_value(float %14, !2399, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2413)
  %15 = call float @Vec3_Dot(ptr noundef nonnull %8, ptr noundef nonnull %5) #14, !dbg !2431
    #dbg_value(float %15, !2407, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2413)
  %16 = call float @llvm.fabs.f32(float %10), !dbg !2432
    #dbg_value(float %16, !2406, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2413)
  %17 = call float @llvm.fabs.f32(float %12), !dbg !2433
    #dbg_value(float %17, !2406, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2413)
  %18 = call float @llvm.fabs.f32(float %14), !dbg !2434
    #dbg_value(float %18, !2406, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2413)
  %19 = call float @llvm.fabs.f32(float %15), !dbg !2435
    #dbg_value(float %19, !2408, !DIExpression(), !2413)
  %20 = load float, ptr %4, align 16, !dbg !2436
  %21 = fmul float %16, %20, !dbg !2437
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !2438
  %23 = load float, ptr %22, align 4, !dbg !2438
  %24 = fmul float %17, %23, !dbg !2439
  %25 = fadd float %21, %24, !dbg !2440
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !2441
  %27 = load float, ptr %26, align 8, !dbg !2441
  %28 = fmul float %18, %27, !dbg !2442
  %29 = fadd float %25, %28, !dbg !2443
    #dbg_value(float %29, !2409, !DIExpression(), !2413)
  %30 = load float, ptr %3, align 16, !dbg !2444
  %31 = fadd float %30, %29, !dbg !2445
    #dbg_value(float %31, !2410, !DIExpression(), !2413)
  %32 = fcmp ogt float %19, %31, !dbg !2446
  br i1 %32, label %239, label %33, !dbg !2448

33:                                               ; preds = %2
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2449
  %35 = call float @Vec3_Dot(ptr noundef nonnull %34, ptr noundef nonnull %9) #14, !dbg !2450
    #dbg_value(float %35, !2399, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2413)
  %36 = call float @Vec3_Dot(ptr noundef nonnull %34, ptr noundef nonnull %11) #14, !dbg !2451
    #dbg_value(float %36, !2399, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2413)
  %37 = call float @Vec3_Dot(ptr noundef nonnull %34, ptr noundef nonnull %13) #14, !dbg !2452
    #dbg_value(float %37, !2399, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2413)
  %38 = call float @Vec3_Dot(ptr noundef nonnull %34, ptr noundef nonnull %5) #14, !dbg !2453
    #dbg_value(float %38, !2407, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2413)
  %39 = call float @llvm.fabs.f32(float %35), !dbg !2454
    #dbg_value(float %39, !2406, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2413)
  %40 = call float @llvm.fabs.f32(float %36), !dbg !2455
    #dbg_value(float %40, !2406, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2413)
  %41 = call float @llvm.fabs.f32(float %37), !dbg !2456
    #dbg_value(float %41, !2406, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2413)
  %42 = call float @llvm.fabs.f32(float %38), !dbg !2457
    #dbg_value(float %42, !2408, !DIExpression(), !2413)
  %43 = load float, ptr %4, align 16, !dbg !2458
  %44 = fmul float %39, %43, !dbg !2459
  %45 = load float, ptr %22, align 4, !dbg !2460
  %46 = fmul float %40, %45, !dbg !2461
  %47 = fadd float %44, %46, !dbg !2462
  %48 = load float, ptr %26, align 8, !dbg !2463
  %49 = fmul float %41, %48, !dbg !2464
  %50 = fadd float %47, %49, !dbg !2465
    #dbg_value(float %50, !2409, !DIExpression(), !2413)
  %51 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2466
  %52 = load float, ptr %51, align 4, !dbg !2466
  %53 = fadd float %52, %50, !dbg !2467
    #dbg_value(float %53, !2410, !DIExpression(), !2413)
  %54 = fcmp ogt float %42, %53, !dbg !2468
  br i1 %54, label %239, label %55, !dbg !2470

55:                                               ; preds = %33
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2471
  %57 = call float @Vec3_Dot(ptr noundef nonnull %56, ptr noundef nonnull %9) #14, !dbg !2472
    #dbg_value(float %57, !2399, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2413)
  %58 = call float @Vec3_Dot(ptr noundef nonnull %56, ptr noundef nonnull %11) #14, !dbg !2473
    #dbg_value(float %58, !2399, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2413)
  %59 = call float @Vec3_Dot(ptr noundef nonnull %56, ptr noundef nonnull %13) #14, !dbg !2474
    #dbg_value(float %59, !2399, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2413)
  %60 = call float @Vec3_Dot(ptr noundef nonnull %56, ptr noundef nonnull %5) #14, !dbg !2475
    #dbg_value(float %60, !2407, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2413)
  %61 = call float @llvm.fabs.f32(float %57), !dbg !2476
    #dbg_value(float %61, !2406, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2413)
  %62 = call float @llvm.fabs.f32(float %58), !dbg !2477
    #dbg_value(float %62, !2406, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2413)
  %63 = call float @llvm.fabs.f32(float %59), !dbg !2478
    #dbg_value(float %63, !2406, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2413)
  %64 = call float @llvm.fabs.f32(float %60), !dbg !2479
    #dbg_value(float %64, !2408, !DIExpression(), !2413)
  %65 = load float, ptr %4, align 16, !dbg !2480
  %66 = fmul float %61, %65, !dbg !2481
  %67 = load float, ptr %22, align 4, !dbg !2482
  %68 = fmul float %62, %67, !dbg !2483
  %69 = fadd float %66, %68, !dbg !2484
  %70 = load float, ptr %26, align 8, !dbg !2485
  %71 = fmul float %63, %70, !dbg !2486
  %72 = fadd float %69, %71, !dbg !2487
    #dbg_value(float %72, !2409, !DIExpression(), !2413)
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !2488
  %74 = load float, ptr %73, align 8, !dbg !2488
  %75 = fadd float %74, %72, !dbg !2489
    #dbg_value(float %75, !2410, !DIExpression(), !2413)
  %76 = fcmp ogt float %64, %75, !dbg !2490
  br i1 %76, label %239, label %77, !dbg !2492

77:                                               ; preds = %55
  %78 = call float @Vec3_Dot(ptr noundef nonnull %9, ptr noundef nonnull %5) #14, !dbg !2493
  %79 = call float @llvm.fabs.f32(float %78), !dbg !2494
    #dbg_value(float %79, !2408, !DIExpression(), !2413)
  %80 = load float, ptr %3, align 16, !dbg !2495
  %81 = fmul float %16, %80, !dbg !2496
  %82 = load float, ptr %51, align 4, !dbg !2497
  %83 = fmul float %39, %82, !dbg !2498
  %84 = fadd float %81, %83, !dbg !2499
  %85 = load float, ptr %73, align 8, !dbg !2500
  %86 = fmul float %61, %85, !dbg !2501
  %87 = fadd float %84, %86, !dbg !2502
    #dbg_value(float %87, !2411, !DIExpression(), !2413)
  %88 = load float, ptr %4, align 16, !dbg !2503
  %89 = fadd float %88, %87, !dbg !2504
    #dbg_value(float %89, !2410, !DIExpression(), !2413)
  %90 = fcmp ogt float %79, %89, !dbg !2505
  br i1 %90, label %239, label %91, !dbg !2507

91:                                               ; preds = %77
  %92 = call float @Vec3_Dot(ptr noundef nonnull %11, ptr noundef nonnull %5) #14, !dbg !2508
  %93 = call float @llvm.fabs.f32(float %92), !dbg !2509
    #dbg_value(float %93, !2408, !DIExpression(), !2413)
  %94 = load float, ptr %3, align 16, !dbg !2510
  %95 = fmul float %17, %94, !dbg !2511
  %96 = load float, ptr %51, align 4, !dbg !2512
  %97 = fmul float %40, %96, !dbg !2513
  %98 = fadd float %95, %97, !dbg !2514
  %99 = load float, ptr %73, align 8, !dbg !2515
  %100 = fmul float %62, %99, !dbg !2516
  %101 = fadd float %98, %100, !dbg !2517
    #dbg_value(float %101, !2411, !DIExpression(), !2413)
  %102 = load float, ptr %22, align 4, !dbg !2518
  %103 = fadd float %102, %101, !dbg !2519
    #dbg_value(float %103, !2410, !DIExpression(), !2413)
  %104 = fcmp ogt float %93, %103, !dbg !2520
  br i1 %104, label %239, label %105, !dbg !2522

105:                                              ; preds = %91
  %106 = call float @Vec3_Dot(ptr noundef nonnull %13, ptr noundef nonnull %5) #14, !dbg !2523
  %107 = call float @llvm.fabs.f32(float %106), !dbg !2524
    #dbg_value(float %107, !2408, !DIExpression(), !2413)
  %108 = load float, ptr %3, align 16, !dbg !2525
  %109 = fmul float %18, %108, !dbg !2526
  %110 = load float, ptr %51, align 4, !dbg !2527
  %111 = fmul float %41, %110, !dbg !2528
  %112 = fadd float %109, %111, !dbg !2529
  %113 = load float, ptr %73, align 8, !dbg !2530
  %114 = fmul float %63, %113, !dbg !2531
  %115 = fadd float %112, %114, !dbg !2532
    #dbg_value(float %115, !2411, !DIExpression(), !2413)
  %116 = load float, ptr %26, align 8, !dbg !2533
  %117 = fadd float %116, %115, !dbg !2534
    #dbg_value(float %117, !2410, !DIExpression(), !2413)
  %118 = fcmp ogt float %107, %117, !dbg !2535
  br i1 %118, label %239, label %119, !dbg !2537

119:                                              ; preds = %105
  %120 = fmul float %35, %60, !dbg !2538
  %121 = fmul float %38, %57, !dbg !2539
  %122 = fsub float %120, %121, !dbg !2540
  %123 = call float @llvm.fabs.f32(float %122), !dbg !2541
    #dbg_value(float %123, !2408, !DIExpression(), !2413)
  %124 = fmul float %61, %110, !dbg !2542
  %125 = fmul float %39, %113, !dbg !2543
  %126 = fadd float %124, %125, !dbg !2544
    #dbg_value(float %126, !2411, !DIExpression(), !2413)
  %127 = load float, ptr %22, align 4, !dbg !2545
  %128 = fmul float %18, %127, !dbg !2546
  %129 = fmul float %17, %116, !dbg !2547
  %130 = fadd float %129, %128, !dbg !2548
    #dbg_value(float %130, !2409, !DIExpression(), !2413)
  %131 = fadd float %126, %130, !dbg !2549
    #dbg_value(float %131, !2410, !DIExpression(), !2413)
  %132 = fcmp ogt float %123, %131, !dbg !2550
  br i1 %132, label %239, label %133, !dbg !2552

133:                                              ; preds = %119
  %134 = fmul float %36, %60, !dbg !2553
  %135 = fmul float %38, %58, !dbg !2554
  %136 = fsub float %134, %135, !dbg !2555
  %137 = call float @llvm.fabs.f32(float %136), !dbg !2556
    #dbg_value(float %137, !2408, !DIExpression(), !2413)
  %138 = fmul float %62, %110, !dbg !2557
  %139 = fmul float %40, %113, !dbg !2558
  %140 = fadd float %138, %139, !dbg !2559
    #dbg_value(float %140, !2411, !DIExpression(), !2413)
  %141 = load float, ptr %4, align 16, !dbg !2560
  %142 = fmul float %18, %141, !dbg !2561
  %143 = fmul float %16, %116, !dbg !2562
  %144 = fadd float %143, %142, !dbg !2563
    #dbg_value(float %144, !2409, !DIExpression(), !2413)
  %145 = fadd float %140, %144, !dbg !2564
    #dbg_value(float %145, !2410, !DIExpression(), !2413)
  %146 = fcmp ogt float %137, %145, !dbg !2565
  br i1 %146, label %239, label %147, !dbg !2567

147:                                              ; preds = %133
  %148 = fmul float %37, %60, !dbg !2568
  %149 = fmul float %38, %59, !dbg !2569
  %150 = fsub float %148, %149, !dbg !2570
  %151 = call float @llvm.fabs.f32(float %150), !dbg !2571
    #dbg_value(float %151, !2408, !DIExpression(), !2413)
  %152 = fmul float %63, %110, !dbg !2572
  %153 = fmul float %41, %113, !dbg !2573
  %154 = fadd float %152, %153, !dbg !2574
    #dbg_value(float %154, !2411, !DIExpression(), !2413)
  %155 = fmul float %17, %141, !dbg !2575
  %156 = fmul float %16, %127, !dbg !2576
  %157 = fadd float %156, %155, !dbg !2577
    #dbg_value(float %157, !2409, !DIExpression(), !2413)
  %158 = fadd float %154, %157, !dbg !2578
    #dbg_value(float %158, !2410, !DIExpression(), !2413)
  %159 = fcmp ogt float %151, %158, !dbg !2579
  br i1 %159, label %239, label %160, !dbg !2581

160:                                              ; preds = %147
  %161 = fmul float %15, %57, !dbg !2582
  %162 = fmul float %10, %60, !dbg !2583
  %163 = fsub float %161, %162, !dbg !2584
  %164 = call float @llvm.fabs.f32(float %163), !dbg !2585
    #dbg_value(float %164, !2408, !DIExpression(), !2413)
  %165 = fmul float %61, %108, !dbg !2586
  %166 = fmul float %16, %113, !dbg !2587
  %167 = fadd float %165, %166, !dbg !2588
    #dbg_value(float %167, !2411, !DIExpression(), !2413)
  %168 = fmul float %41, %127, !dbg !2589
  %169 = fmul float %40, %116, !dbg !2590
  %170 = fadd float %169, %168, !dbg !2591
    #dbg_value(float %170, !2409, !DIExpression(), !2413)
  %171 = fadd float %167, %170, !dbg !2592
    #dbg_value(float %171, !2410, !DIExpression(), !2413)
  %172 = fcmp ogt float %164, %171, !dbg !2593
  br i1 %172, label %239, label %173, !dbg !2595

173:                                              ; preds = %160
  %174 = fmul float %15, %58, !dbg !2596
  %175 = fmul float %12, %60, !dbg !2597
  %176 = fsub float %174, %175, !dbg !2598
  %177 = call float @llvm.fabs.f32(float %176), !dbg !2599
    #dbg_value(float %177, !2408, !DIExpression(), !2413)
  %178 = fmul float %62, %108, !dbg !2600
  %179 = fmul float %17, %113, !dbg !2601
  %180 = fadd float %178, %179, !dbg !2602
    #dbg_value(float %180, !2411, !DIExpression(), !2413)
  %181 = fmul float %41, %141, !dbg !2603
  %182 = fmul float %39, %116, !dbg !2604
  %183 = fadd float %182, %181, !dbg !2605
    #dbg_value(float %183, !2409, !DIExpression(), !2413)
  %184 = fadd float %180, %183, !dbg !2606
    #dbg_value(float %184, !2410, !DIExpression(), !2413)
  %185 = fcmp ogt float %177, %184, !dbg !2607
  br i1 %185, label %239, label %186, !dbg !2609

186:                                              ; preds = %173
  %187 = fmul float %15, %59, !dbg !2610
  %188 = fmul float %14, %60, !dbg !2611
  %189 = fsub float %187, %188, !dbg !2612
  %190 = call float @llvm.fabs.f32(float %189), !dbg !2613
    #dbg_value(float %190, !2408, !DIExpression(), !2413)
  %191 = fmul float %63, %108, !dbg !2614
  %192 = fmul float %18, %113, !dbg !2615
  %193 = fadd float %191, %192, !dbg !2616
    #dbg_value(float %193, !2411, !DIExpression(), !2413)
  %194 = fmul float %40, %141, !dbg !2617
  %195 = fmul float %39, %127, !dbg !2618
  %196 = fadd float %195, %194, !dbg !2619
    #dbg_value(float %196, !2409, !DIExpression(), !2413)
  %197 = fadd float %193, %196, !dbg !2620
    #dbg_value(float %197, !2410, !DIExpression(), !2413)
  %198 = fcmp ogt float %190, %197, !dbg !2621
  br i1 %198, label %239, label %199, !dbg !2623

199:                                              ; preds = %186
  %200 = fmul float %10, %38, !dbg !2624
  %201 = fmul float %15, %35, !dbg !2625
  %202 = fsub float %200, %201, !dbg !2626
  %203 = call float @llvm.fabs.f32(float %202), !dbg !2627
    #dbg_value(float %203, !2408, !DIExpression(), !2413)
  %204 = fmul float %39, %108, !dbg !2628
  %205 = fmul float %16, %110, !dbg !2629
  %206 = fadd float %204, %205, !dbg !2630
    #dbg_value(float %206, !2411, !DIExpression(), !2413)
  %207 = fmul float %63, %127, !dbg !2631
  %208 = fmul float %62, %116, !dbg !2632
  %209 = fadd float %208, %207, !dbg !2633
    #dbg_value(float %209, !2409, !DIExpression(), !2413)
  %210 = fadd float %206, %209, !dbg !2634
    #dbg_value(float %210, !2410, !DIExpression(), !2413)
  %211 = fcmp ogt float %203, %210, !dbg !2635
  br i1 %211, label %239, label %212, !dbg !2637

212:                                              ; preds = %199
  %213 = fmul float %12, %38, !dbg !2638
  %214 = fmul float %15, %36, !dbg !2639
  %215 = fsub float %213, %214, !dbg !2640
  %216 = call float @llvm.fabs.f32(float %215), !dbg !2641
    #dbg_value(float %216, !2408, !DIExpression(), !2413)
  %217 = fmul float %40, %108, !dbg !2642
  %218 = fmul float %17, %110, !dbg !2643
  %219 = fadd float %217, %218, !dbg !2644
    #dbg_value(float %219, !2411, !DIExpression(), !2413)
  %220 = fmul float %63, %141, !dbg !2645
  %221 = fmul float %61, %116, !dbg !2646
  %222 = fadd float %221, %220, !dbg !2647
    #dbg_value(float %222, !2409, !DIExpression(), !2413)
  %223 = fadd float %219, %222, !dbg !2648
    #dbg_value(float %223, !2410, !DIExpression(), !2413)
  %224 = fcmp ogt float %216, %223, !dbg !2649
  br i1 %224, label %239, label %225, !dbg !2651

225:                                              ; preds = %212
  %226 = fmul float %14, %38, !dbg !2652
  %227 = fmul float %15, %37, !dbg !2653
  %228 = fsub float %226, %227, !dbg !2654
  %229 = call float @llvm.fabs.f32(float %228), !dbg !2655
    #dbg_value(float %229, !2408, !DIExpression(), !2413)
  %230 = fmul float %41, %108, !dbg !2656
  %231 = fmul float %18, %110, !dbg !2657
  %232 = fadd float %230, %231, !dbg !2658
    #dbg_value(float %232, !2411, !DIExpression(), !2413)
  %233 = fmul float %62, %141, !dbg !2659
  %234 = fmul float %61, %127, !dbg !2660
  %235 = fadd float %234, %233, !dbg !2661
    #dbg_value(float %235, !2409, !DIExpression(), !2413)
  %236 = fadd float %232, %235, !dbg !2662
    #dbg_value(float %236, !2410, !DIExpression(), !2413)
  %237 = fcmp ule float %229, %236, !dbg !2663
  %238 = zext i1 %237 to i32, !dbg !2413
  br label %239, !dbg !2413

239:                                              ; preds = %225, %212, %199, %186, %173, %160, %147, %133, %119, %105, %91, %77, %55, %33, %2
  %240 = phi i32 [ 0, %212 ], [ 0, %2 ], [ 0, %33 ], [ 0, %55 ], [ 0, %77 ], [ 0, %91 ], [ 0, %105 ], [ 0, %119 ], [ 0, %133 ], [ 0, %147 ], [ 0, %160 ], [ 0, %173 ], [ 0, %186 ], [ 0, %199 ], [ %238, %225 ], !dbg !2413
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #15, !dbg !2665
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #15, !dbg !2665
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #15, !dbg !2665
  ret i32 %240, !dbg !2666
}

; Function Attrs: noimplicitfloat
declare !dbg !2667 dso_local void @Vec3_Copy(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @ColObb_Contact(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef writeonly captures(none) %3, ptr noundef captures(none) initializes((0, 4)) %4) local_unnamed_addr #3 !dbg !2668 {
  %6 = alloca %struct.ColVec, align 16, !DIAssignID !2728
    #dbg_assign(i1 poison, !2677, !DIExpression(), !2728, ptr %6, !DIExpression(), !2729)
  %7 = alloca %struct.ColMat3, align 16, !DIAssignID !2730
    #dbg_assign(i1 poison, !2678, !DIExpression(), !2730, ptr %7, !DIExpression(), !2729)
  %8 = alloca %struct.ColMat3, align 16, !DIAssignID !2731
    #dbg_assign(i1 poison, !2679, !DIExpression(), !2731, ptr %8, !DIExpression(), !2729)
  %9 = alloca %struct.ColVecA, align 16, !DIAssignID !2732
    #dbg_assign(i1 poison, !2680, !DIExpression(), !2732, ptr %9, !DIExpression(), !2729)
  %10 = alloca %struct.ColVecA, align 16, !DIAssignID !2733
    #dbg_assign(i1 poison, !2681, !DIExpression(), !2733, ptr %10, !DIExpression(), !2729)
  %11 = alloca %struct.ColVecA, align 16, !DIAssignID !2734
    #dbg_assign(i1 poison, !2682, !DIExpression(), !2734, ptr %11, !DIExpression(), !2729)
  %12 = alloca %struct.ColVecA, align 16, !DIAssignID !2735
    #dbg_assign(i1 poison, !2683, !DIExpression(), !2735, ptr %12, !DIExpression(), !2729)
  %13 = alloca %struct.ColVec, align 16, !DIAssignID !2736
    #dbg_assign(i1 poison, !2684, !DIExpression(), !2736, ptr %13, !DIExpression(), !2729)
  %14 = alloca float, align 4, !DIAssignID !2737
    #dbg_assign(i1 poison, !2686, !DIExpression(), !2737, ptr %14, !DIExpression(), !2729)
  %15 = alloca float, align 4, !DIAssignID !2738
    #dbg_assign(i1 poison, !2687, !DIExpression(), !2738, ptr %15, !DIExpression(), !2729)
    #dbg_value(ptr %0, !2672, !DIExpression(), !2729)
    #dbg_value(ptr %1, !2673, !DIExpression(), !2729)
    #dbg_value(ptr %2, !2674, !DIExpression(), !2729)
    #dbg_value(ptr %3, !2675, !DIExpression(), !2729)
    #dbg_value(ptr %4, !2676, !DIExpression(), !2729)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #15, !dbg !2739
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #15, !dbg !2740
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #15, !dbg !2741
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #15, !dbg !2742
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #15, !dbg !2743
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #15, !dbg !2744
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #15, !dbg !2745
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #15, !dbg !2746
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #15, !dbg !2747
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #15, !dbg !2748
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2749
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !2750
    #dbg_value(ptr addrspace(271) %17, !2695, !DIExpression(), !2729)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !2751
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !2752
    #dbg_value(ptr addrspace(271) %19, !2697, !DIExpression(), !2729)
    #dbg_value(i32 -1, !2698, !DIExpression(), !2729)
  %20 = load float, ptr @D_002FEBA8, align 4, !dbg !2753
  store float %20, ptr %4, align 4, !dbg !2754
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %1, ptr noundef %0) #14, !dbg !2755
    #dbg_value(i32 0, !2699, !DIExpression(), !2729)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 48
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8
    #dbg_value(i64 0, !2699, !DIExpression(), !2729)
  %27 = call float @Vec3_Dot(ptr noundef nonnull %21, ptr noundef nonnull %22) #14, !dbg !2756
  store float %27, ptr %7, align 16, !dbg !2759
  %28 = call float @Vec3_Dot(ptr noundef nonnull %21, ptr noundef nonnull %23) #14, !dbg !2760
  %29 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !2761
  store float %28, ptr %29, align 4, !dbg !2762
  %30 = call float @Vec3_Dot(ptr noundef nonnull %21, ptr noundef nonnull %24) #14, !dbg !2763
  %31 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !2764
  store float %30, ptr %31, align 8, !dbg !2765
  %32 = call float @Vec3_Dot(ptr noundef nonnull %21, ptr noundef nonnull %6) #14, !dbg !2766
  store float %32, ptr %9, align 16, !dbg !2767
  %33 = call float @llvm.fabs.f32(float %27), !dbg !2768
  store float %33, ptr %8, align 16, !dbg !2769
  %34 = call float @llvm.fabs.f32(float %28), !dbg !2770
  %35 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !2771
  store float %34, ptr %35, align 4, !dbg !2772
  %36 = call float @llvm.fabs.f32(float %30), !dbg !2773
  %37 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !2774
  store float %36, ptr %37, align 8, !dbg !2775
  %38 = call float @llvm.fabs.f32(float %32), !dbg !2776
    #dbg_value(float %38, !2688, !DIExpression(), !2729)
  %39 = load float, ptr addrspace(271) %19, align 4, !dbg !2777
  %40 = fmul float %33, %39, !dbg !2778
  %41 = load float, ptr addrspace(271) %25, align 4, !dbg !2779
  %42 = fmul float %34, %41, !dbg !2780
  %43 = fadd float %40, %42, !dbg !2781
  %44 = load float, ptr addrspace(271) %26, align 4, !dbg !2782
  %45 = fmul float %36, %44, !dbg !2783
  %46 = fadd float %43, %45, !dbg !2784
    #dbg_value(float %46, !2690, !DIExpression(), !2729)
  %47 = load float, ptr addrspace(271) %17, align 4, !dbg !2785
  %48 = fadd float %47, %46, !dbg !2786
    #dbg_value(float %48, !2691, !DIExpression(), !2729)
  %49 = fsub float %48, %38, !dbg !2787
    #dbg_value(float %49, !2692, !DIExpression(), !2729)
  %50 = fcmp olt float %49, 0.000000e+00, !dbg !2788
  br i1 %50, label %965, label %51, !dbg !2790

51:                                               ; preds = %5
  %52 = load float, ptr %4, align 4, !dbg !2791
  %53 = fcmp olt float %49, %52, !dbg !2793
  br i1 %53, label %54, label %55, !dbg !2794

54:                                               ; preds = %51
  store float %49, ptr %4, align 4, !dbg !2795
    #dbg_value(i64 0, !2698, !DIExpression(), !2729)
  br label %55, !dbg !2797

55:                                               ; preds = %51, %54
  %56 = phi i32 [ 0, %54 ], [ -1, %51 ], !dbg !2729
    #dbg_value(i32 %56, !2698, !DIExpression(), !2729)
    #dbg_value(i64 1, !2699, !DIExpression(), !2729)
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2798
  %58 = call float @Vec3_Dot(ptr noundef nonnull %57, ptr noundef nonnull %22) #14, !dbg !2799
  %59 = getelementptr inbounds nuw i8, ptr %7, i64 12, !dbg !2800
  store float %58, ptr %59, align 4, !dbg !2801
  %60 = call float @Vec3_Dot(ptr noundef nonnull %57, ptr noundef nonnull %23) #14, !dbg !2802
  %61 = getelementptr inbounds nuw i8, ptr %7, i64 16, !dbg !2761
  store float %60, ptr %61, align 16, !dbg !2803
  %62 = call float @Vec3_Dot(ptr noundef nonnull %57, ptr noundef nonnull %24) #14, !dbg !2804
  %63 = getelementptr inbounds nuw i8, ptr %7, i64 20, !dbg !2764
  store float %62, ptr %63, align 4, !dbg !2805
  %64 = call float @Vec3_Dot(ptr noundef nonnull %57, ptr noundef nonnull %6) #14, !dbg !2806
  %65 = getelementptr inbounds nuw i8, ptr %9, i64 4, !dbg !2807
  store float %64, ptr %65, align 4, !dbg !2808
  %66 = call float @llvm.fabs.f32(float %58), !dbg !2809
  %67 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !2810
  store float %66, ptr %67, align 4, !dbg !2811
  %68 = call float @llvm.fabs.f32(float %60), !dbg !2812
  %69 = getelementptr inbounds nuw i8, ptr %8, i64 16, !dbg !2771
  store float %68, ptr %69, align 16, !dbg !2813
  %70 = call float @llvm.fabs.f32(float %62), !dbg !2814
  %71 = getelementptr inbounds nuw i8, ptr %8, i64 20, !dbg !2774
  store float %70, ptr %71, align 4, !dbg !2815
  %72 = call float @llvm.fabs.f32(float %64), !dbg !2816
    #dbg_value(float %72, !2688, !DIExpression(), !2729)
  %73 = load float, ptr addrspace(271) %19, align 4, !dbg !2777
  %74 = fmul float %66, %73, !dbg !2778
  %75 = load float, ptr addrspace(271) %25, align 4, !dbg !2779
  %76 = fmul float %68, %75, !dbg !2780
  %77 = fadd float %74, %76, !dbg !2781
  %78 = load float, ptr addrspace(271) %26, align 4, !dbg !2782
  %79 = fmul float %70, %78, !dbg !2783
  %80 = fadd float %77, %79, !dbg !2817
    #dbg_value(float %80, !2690, !DIExpression(), !2729)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !2785
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !2785
  %83 = fadd float %82, %80, !dbg !2818
    #dbg_value(float %83, !2691, !DIExpression(), !2729)
  %84 = fsub float %83, %72, !dbg !2819
    #dbg_value(float %84, !2692, !DIExpression(), !2729)
  %85 = fcmp olt float %84, 0.000000e+00, !dbg !2820
  br i1 %85, label %965, label %86, !dbg !2821

86:                                               ; preds = %55
  %87 = load float, ptr %4, align 4, !dbg !2791
  %88 = fcmp olt float %84, %87, !dbg !2822
  br i1 %88, label %89, label %90, !dbg !2823

89:                                               ; preds = %86
  store float %84, ptr %4, align 4, !dbg !2824
    #dbg_value(i64 1, !2698, !DIExpression(), !2729)
  br label %90, !dbg !2797

90:                                               ; preds = %89, %86
  %91 = phi i32 [ 1, %89 ], [ %56, %86 ], !dbg !2729
    #dbg_value(i32 %91, !2698, !DIExpression(), !2729)
    #dbg_value(i64 2, !2699, !DIExpression(), !2729)
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2798
  %93 = call float @Vec3_Dot(ptr noundef nonnull %92, ptr noundef nonnull %22) #14, !dbg !2825
  %94 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !2800
  store float %93, ptr %94, align 8, !dbg !2826
  %95 = call float @Vec3_Dot(ptr noundef nonnull %92, ptr noundef nonnull %23) #14, !dbg !2827
  %96 = getelementptr inbounds nuw i8, ptr %7, i64 28, !dbg !2761
  store float %95, ptr %96, align 4, !dbg !2828
  %97 = call float @Vec3_Dot(ptr noundef nonnull %92, ptr noundef nonnull %24) #14, !dbg !2829
  %98 = getelementptr inbounds nuw i8, ptr %7, i64 32, !dbg !2764
  store float %97, ptr %98, align 16, !dbg !2830
  %99 = call float @Vec3_Dot(ptr noundef nonnull %92, ptr noundef nonnull %6) #14, !dbg !2831
  %100 = getelementptr inbounds nuw i8, ptr %9, i64 8, !dbg !2807
  store float %99, ptr %100, align 8, !dbg !2832
  %101 = call float @llvm.fabs.f32(float %93), !dbg !2833
  %102 = getelementptr inbounds nuw i8, ptr %8, i64 24, !dbg !2810
  store float %101, ptr %102, align 8, !dbg !2834
  %103 = call float @llvm.fabs.f32(float %95), !dbg !2835
  %104 = getelementptr inbounds nuw i8, ptr %8, i64 28, !dbg !2771
  store float %103, ptr %104, align 4, !dbg !2836
  %105 = call float @llvm.fabs.f32(float %97), !dbg !2837
  %106 = getelementptr inbounds nuw i8, ptr %8, i64 32, !dbg !2774
  store float %105, ptr %106, align 16, !dbg !2838
  %107 = call float @llvm.fabs.f32(float %99), !dbg !2839
    #dbg_value(float %107, !2688, !DIExpression(), !2729)
  %108 = load float, ptr addrspace(271) %19, align 4, !dbg !2777
  %109 = fmul float %101, %108, !dbg !2778
  %110 = load float, ptr addrspace(271) %25, align 4, !dbg !2779
  %111 = fmul float %103, %110, !dbg !2780
  %112 = fadd float %109, %111, !dbg !2781
  %113 = load float, ptr addrspace(271) %26, align 4, !dbg !2782
  %114 = fmul float %105, %113, !dbg !2783
  %115 = fadd float %112, %114, !dbg !2840
    #dbg_value(float %115, !2690, !DIExpression(), !2729)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !2785
  %117 = load float, ptr addrspace(271) %116, align 4, !dbg !2785
  %118 = fadd float %117, %115, !dbg !2841
    #dbg_value(float %118, !2691, !DIExpression(), !2729)
  %119 = fsub float %118, %107, !dbg !2842
    #dbg_value(float %119, !2692, !DIExpression(), !2729)
  %120 = fcmp olt float %119, 0.000000e+00, !dbg !2843
  br i1 %120, label %965, label %121, !dbg !2844

121:                                              ; preds = %90
  %122 = load float, ptr %4, align 4, !dbg !2791
  %123 = fcmp olt float %119, %122, !dbg !2845
  br i1 %123, label %124, label %125, !dbg !2846

124:                                              ; preds = %121
  store float %119, ptr %4, align 4, !dbg !2847
    #dbg_value(i64 2, !2698, !DIExpression(), !2729)
  br label %125, !dbg !2797

125:                                              ; preds = %124, %121
  %126 = phi i32 [ 2, %124 ], [ %91, %121 ], !dbg !2729
    #dbg_value(i64 3, !2699, !DIExpression(), !2729)
    #dbg_value(i32 %126, !2698, !DIExpression(), !2729)
    #dbg_value(i64 0, !2700, !DIExpression(), !2729)
  %127 = call float @Vec3_Dot(ptr noundef nonnull %22, ptr noundef nonnull %6) #14, !dbg !2848
  store float %127, ptr %10, align 16, !dbg !2851
  %128 = call float @llvm.fabs.f32(float %127), !dbg !2852
    #dbg_value(float %128, !2688, !DIExpression(), !2729)
  %129 = load float, ptr addrspace(271) %17, align 4, !dbg !2853
  %130 = fmul float %129, %33, !dbg !2854
  %131 = load float, ptr addrspace(271) %81, align 4, !dbg !2855
  %132 = fmul float %131, %66, !dbg !2856
  %133 = fadd float %130, %132, !dbg !2857
  %134 = load float, ptr addrspace(271) %116, align 4, !dbg !2858
  %135 = fmul float %134, %101, !dbg !2859
  %136 = fadd float %133, %135, !dbg !2860
    #dbg_value(float %136, !2689, !DIExpression(), !2729)
  %137 = load float, ptr addrspace(271) %19, align 4, !dbg !2861
  %138 = fadd float %137, %136, !dbg !2862
    #dbg_value(float %138, !2691, !DIExpression(), !2729)
  %139 = fsub float %138, %128, !dbg !2863
    #dbg_value(float %139, !2692, !DIExpression(), !2729)
  %140 = fcmp olt float %139, 0.000000e+00, !dbg !2864
  br i1 %140, label %965, label %141, !dbg !2866

141:                                              ; preds = %125
  %142 = load float, ptr %4, align 4, !dbg !2867
  %143 = fcmp olt float %139, %142, !dbg !2869
  br i1 %143, label %144, label %145, !dbg !2870

144:                                              ; preds = %141
  store float %139, ptr %4, align 4, !dbg !2871
    #dbg_value(i64 3, !2698, !DIExpression(), !2729)
  br label %145, !dbg !2873

145:                                              ; preds = %141, %144
  %146 = phi i32 [ 3, %144 ], [ %126, %141 ], !dbg !2729
    #dbg_value(i32 %146, !2698, !DIExpression(), !2729)
    #dbg_value(i64 1, !2700, !DIExpression(), !2729)
  %147 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !2874
  %148 = call float @Vec3_Dot(ptr noundef nonnull %147, ptr noundef nonnull %6) #14, !dbg !2875
  %149 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !2876
  store float %148, ptr %149, align 4, !dbg !2877
  %150 = call float @llvm.fabs.f32(float %148), !dbg !2878
    #dbg_value(float %150, !2688, !DIExpression(), !2729)
  %151 = load float, ptr addrspace(271) %17, align 4, !dbg !2853
  %152 = fmul float %151, %34, !dbg !2854
  %153 = load float, ptr addrspace(271) %81, align 4, !dbg !2855
  %154 = fmul float %153, %68, !dbg !2856
  %155 = fadd float %152, %154, !dbg !2857
  %156 = load float, ptr addrspace(271) %116, align 4, !dbg !2858
  %157 = fmul float %156, %103, !dbg !2859
  %158 = fadd float %155, %157, !dbg !2879
    #dbg_value(float %158, !2689, !DIExpression(), !2729)
  %159 = load float, ptr addrspace(271) %25, align 4, !dbg !2861
  %160 = fadd float %159, %158, !dbg !2880
    #dbg_value(float %160, !2691, !DIExpression(), !2729)
  %161 = fsub float %160, %150, !dbg !2881
    #dbg_value(float %161, !2692, !DIExpression(), !2729)
  %162 = fcmp olt float %161, 0.000000e+00, !dbg !2882
  br i1 %162, label %965, label %163, !dbg !2883

163:                                              ; preds = %145
  %164 = load float, ptr %4, align 4, !dbg !2867
  %165 = fcmp olt float %161, %164, !dbg !2884
  br i1 %165, label %166, label %167, !dbg !2885

166:                                              ; preds = %163
  store float %161, ptr %4, align 4, !dbg !2886
    #dbg_value(i64 4, !2698, !DIExpression(), !2729)
  br label %167, !dbg !2873

167:                                              ; preds = %166, %163
  %168 = phi i32 [ 4, %166 ], [ %146, %163 ], !dbg !2729
    #dbg_value(i32 %168, !2698, !DIExpression(), !2729)
    #dbg_value(i64 2, !2700, !DIExpression(), !2729)
  %169 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2874
  %170 = call float @Vec3_Dot(ptr noundef nonnull %169, ptr noundef nonnull %6) #14, !dbg !2887
  %171 = getelementptr inbounds nuw i8, ptr %10, i64 8, !dbg !2876
  store float %170, ptr %171, align 8, !dbg !2888
  %172 = call float @llvm.fabs.f32(float %170), !dbg !2889
    #dbg_value(float %172, !2688, !DIExpression(), !2729)
  %173 = load float, ptr addrspace(271) %17, align 4, !dbg !2853
  %174 = fmul float %173, %36, !dbg !2854
  %175 = load float, ptr addrspace(271) %81, align 4, !dbg !2855
  %176 = fmul float %175, %70, !dbg !2856
  %177 = fadd float %174, %176, !dbg !2857
  %178 = load float, ptr addrspace(271) %116, align 4, !dbg !2858
  %179 = fmul float %178, %105, !dbg !2859
  %180 = fadd float %177, %179, !dbg !2890
    #dbg_value(float %180, !2689, !DIExpression(), !2729)
  %181 = load float, ptr addrspace(271) %26, align 4, !dbg !2861
  %182 = fadd float %181, %180, !dbg !2891
    #dbg_value(float %182, !2691, !DIExpression(), !2729)
  %183 = fsub float %182, %172, !dbg !2892
    #dbg_value(float %183, !2692, !DIExpression(), !2729)
  %184 = fcmp olt float %183, 0.000000e+00, !dbg !2893
  br i1 %184, label %965, label %185, !dbg !2894

185:                                              ; preds = %167
  %186 = load float, ptr %4, align 4, !dbg !2867
  %187 = fcmp olt float %183, %186, !dbg !2895
  br i1 %187, label %188, label %189, !dbg !2896

188:                                              ; preds = %185
  store float %183, ptr %4, align 4, !dbg !2897
    #dbg_value(i64 5, !2698, !DIExpression(), !2729)
  br label %189, !dbg !2873

189:                                              ; preds = %188, %185
  %190 = phi i32 [ 5, %188 ], [ %168, %185 ], !dbg !2729
    #dbg_value(i32 %190, !2698, !DIExpression(), !2729)
    #dbg_value(i64 3, !2700, !DIExpression(), !2729)
  %191 = fmul float %30, %30
  %192 = fmul float %28, %28
  %193 = fadd float %191, %192
    #dbg_value(i32 0, !2699, !DIExpression(), !2729)
  br label %194, !dbg !2898

194:                                              ; preds = %189, %311
  %195 = phi i64 [ 0, %189 ], [ %312, %311 ]
  %196 = phi i32 [ %190, %189 ], [ %308, %311 ]
    #dbg_value(i32 %196, !2698, !DIExpression(), !2729)
    #dbg_value(i64 %195, !2699, !DIExpression(), !2729)
  %197 = icmp eq i64 %195, 0, !dbg !2899
    #dbg_value(i1 %197, !2701, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2729)
  %198 = icmp eq i64 %195, 2, !dbg !2900
  %199 = select i1 %198, i32 1, i32 2, !dbg !2901
    #dbg_value(i32 %199, !2702, !DIExpression(), !2729)
    #dbg_value(i32 0, !2700, !DIExpression(), !2729)
  %200 = zext nneg i32 %199 to i64
  %201 = getelementptr inbounds nuw [3 x float], ptr %7, i64 %200
  %202 = select i1 %197, ptr %59, ptr %7
  %203 = getelementptr inbounds nuw float, ptr %9, i64 %200
  %204 = getelementptr inbounds nuw [3 x float], ptr %7, i64 %195
  %205 = getelementptr inbounds nuw i8, ptr %204, i64 4
  %206 = getelementptr inbounds nuw i8, ptr %204, i64 8
  %207 = zext i1 %197 to i32
  %208 = getelementptr inbounds nuw float, ptr addrspace(271) %17, i32 %207
  %209 = getelementptr inbounds nuw [3 x float], ptr %8, i64 %200
  %210 = getelementptr inbounds nuw float, ptr addrspace(271) %17, i32 %199
  %211 = select i1 %197, ptr %67, ptr %8
  %212 = getelementptr inbounds nuw [3 x float], ptr %8, i64 %195
  %213 = getelementptr inbounds nuw i8, ptr %212, i64 4
  %214 = getelementptr inbounds nuw i8, ptr %212, i64 8
  %215 = mul nuw nsw i64 %195, 3
  %216 = add nuw nsw i64 %215, 6
  %217 = select i1 %197, float %64, float %32
  br label %218, !dbg !2902

218:                                              ; preds = %194, %307
  %219 = phi i64 [ 0, %194 ], [ %309, %307 ]
  %220 = phi i32 [ %196, %194 ], [ %308, %307 ]
    #dbg_value(i32 %220, !2698, !DIExpression(), !2729)
    #dbg_value(i64 %219, !2700, !DIExpression(), !2729)
  %221 = icmp eq i64 %219, 0, !dbg !2903
    #dbg_value(i1 %221, !2703, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2729)
  %222 = icmp eq i64 %219, 2, !dbg !2904
    #dbg_value(i32 poison, !2704, !DIExpression(), !2729)
  %223 = or i64 %219, %195, !dbg !2905
  %224 = and i64 %223, 4294967295, !dbg !2905
  %225 = icmp eq i64 %224, 0, !dbg !2905
  br i1 %225, label %226, label %230, !dbg !2905

226:                                              ; preds = %218
  %227 = call float @Port_sqrtf(float noundef %193) #14, !dbg !2907
    #dbg_value(float %227, !2693, !DIExpression(), !2729)
  %228 = getelementptr inbounds nuw float, ptr %201, i64 %219
  %229 = load float, ptr %228, align 4, !dbg !2909
  br label %239, !dbg !2910

230:                                              ; preds = %218
  %231 = getelementptr inbounds nuw float, ptr %201, i64 %219, !dbg !2911
  %232 = load float, ptr %231, align 4, !dbg !2911
  %233 = fmul float %232, %232, !dbg !2913
  %234 = getelementptr inbounds nuw float, ptr %202, i64 %219, !dbg !2914
  %235 = load float, ptr %234, align 4, !dbg !2914
  %236 = fmul float %235, %235, !dbg !2915
  %237 = fadd float %233, %236, !dbg !2916
  %238 = call float @Port_sqrtf(float noundef %237) #14, !dbg !2917
    #dbg_value(float %238, !2693, !DIExpression(), !2729)
  br label %239

239:                                              ; preds = %230, %226
  %240 = phi float [ %229, %226 ], [ %232, %230 ], !dbg !2909
  %241 = phi float [ %227, %226 ], [ %238, %230 ], !dbg !2918
    #dbg_value(float %241, !2693, !DIExpression(), !2729)
  %242 = load float, ptr %203, align 4, !dbg !2919
  %243 = getelementptr inbounds nuw float, ptr %202, i64 %219, !dbg !2920
  %244 = load float, ptr %243, align 4, !dbg !2920
  %245 = fmul float %242, %244, !dbg !2921
  %246 = fmul float %217, %240, !dbg !2922
  %247 = fsub float %245, %246, !dbg !2923
  %248 = call float @llvm.fabs.f32(float %247), !dbg !2924
    #dbg_value(float %248, !2688, !DIExpression(), !2729)
    #dbg_value(float 0x3EB0C6F7A0000000, !2708, !DIExpression(), !2925)
    #dbg_value(float %248, !2714, !DIExpression(), !2925)
  %249 = select i1 %221, float %148, float %127, !dbg !2926
  %250 = select i1 %222, ptr %205, ptr %206, !dbg !2927
  %251 = load float, ptr %250, align 4, !dbg !2927
  %252 = fmul float %249, %251, !dbg !2928
  %253 = select i1 %222, float %148, float %170, !dbg !2929
  %254 = select i1 %221, ptr %205, ptr %204, !dbg !2930
  %255 = load float, ptr %254, align 4, !dbg !2930
  %256 = fmul float %253, %255, !dbg !2931
  %257 = fsub float %252, %256, !dbg !2932
  %258 = call float @llvm.fabs.f32(float %257), !dbg !2933
    #dbg_value(float %258, !2715, !DIExpression(), !2925)
    #dbg_value(float %258, !2309, !DIExpression(), !2934)
    #dbg_value(float %248, !2310, !DIExpression(), !2934)
    #dbg_value(float 0x3EB0C6F7A0000000, !2311, !DIExpression(), !2934)
  %259 = fsub float %258, %248, !dbg !2936
  %260 = call float @llvm.fabs.f32(float %259), !dbg !2937
  %261 = fcmp ugt float %260, 0x3EB0C6F7A0000000, !dbg !2938
    #dbg_value(i1 %261, !2707, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2729)
    #dbg_value(float 0x3EB0C6F7A0000000, !2716, !DIExpression(), !2939)
  %262 = fmul float %251, %251, !dbg !2940
  %263 = fmul float %255, %255, !dbg !2941
  %264 = fadd float %262, %263, !dbg !2942
  %265 = call float @Port_sqrtf(float noundef %264) #14, !dbg !2943
    #dbg_value(float %265, !2718, !DIExpression(), !2939)
    #dbg_value(float %241, !2719, !DIExpression(), !2939)
    #dbg_value(float %241, !2309, !DIExpression(), !2944)
    #dbg_value(float %265, !2310, !DIExpression(), !2944)
    #dbg_value(float 0x3EB0C6F7A0000000, !2311, !DIExpression(), !2944)
  %266 = fsub float %241, %265, !dbg !2946
  %267 = call float @llvm.fabs.f32(float %266), !dbg !2947
  %268 = fcmp ugt float %267, 0x3EB0C6F7A0000000, !dbg !2948
  %269 = and i1 %268, %261, !dbg !2949
    #dbg_value(i1 %269, !2707, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2729)
  br i1 %269, label %270, label %307, !dbg !2951

270:                                              ; preds = %239
  %271 = load float, ptr addrspace(271) %208, align 4, !dbg !2952
  %272 = getelementptr inbounds nuw float, ptr %209, i64 %219, !dbg !2954
  %273 = load float, ptr %272, align 4, !dbg !2954
  %274 = fmul float %271, %273, !dbg !2955
  %275 = load float, ptr addrspace(271) %210, align 4, !dbg !2956
  %276 = getelementptr inbounds nuw float, ptr %211, i64 %219, !dbg !2957
  %277 = load float, ptr %276, align 4, !dbg !2957
  %278 = fmul float %275, %277, !dbg !2958
  %279 = fadd float %274, %278, !dbg !2959
    #dbg_value(float %279, !2689, !DIExpression(), !2729)
  %280 = zext i1 %221 to i32, !dbg !2960
  %281 = getelementptr inbounds nuw float, ptr addrspace(271) %19, i32 %280, !dbg !2960
  %282 = load float, ptr addrspace(271) %281, align 4, !dbg !2960
  %283 = select i1 %222, ptr %213, ptr %214, !dbg !2961
  %284 = load float, ptr %283, align 4, !dbg !2961
  %285 = fmul float %282, %284, !dbg !2962
  %286 = select i1 %222, i32 1, i32 2, !dbg !2963
  %287 = getelementptr inbounds nuw float, ptr addrspace(271) %19, i32 %286, !dbg !2964
  %288 = load float, ptr addrspace(271) %287, align 4, !dbg !2964
  %289 = select i1 %221, ptr %213, ptr %212, !dbg !2965
  %290 = load float, ptr %289, align 4, !dbg !2965
  %291 = fmul float %288, %290, !dbg !2966
  %292 = fadd float %285, %291, !dbg !2967
    #dbg_value(float %292, !2690, !DIExpression(), !2729)
  %293 = fadd float %279, %292, !dbg !2968
    #dbg_value(float %293, !2691, !DIExpression(), !2729)
  %294 = fcmp oeq float %241, 0.000000e+00, !dbg !2969
  %295 = select i1 %294, float 0x3EB0C6F7A0000000, float %241, !dbg !2971
    #dbg_value(float %295, !2693, !DIExpression(), !2729)
  %296 = fsub float %293, %248, !dbg !2972
  %297 = fdiv float %296, %295, !dbg !2973
    #dbg_value(float %297, !2692, !DIExpression(), !2729)
  %298 = fcmp une float %297, 0.000000e+00, !dbg !2974
  br i1 %298, label %299, label %307, !dbg !2976

299:                                              ; preds = %270
  %300 = fcmp olt float %297, 0.000000e+00, !dbg !2977
  br i1 %300, label %965, label %301, !dbg !2980

301:                                              ; preds = %299
  %302 = load float, ptr %4, align 4, !dbg !2981
  %303 = fcmp olt float %297, %302, !dbg !2983
  br i1 %303, label %304, label %307, !dbg !2984

304:                                              ; preds = %301
  store float %297, ptr %4, align 4, !dbg !2985
  %305 = add nuw nsw i64 %216, %219, !dbg !2987
    #dbg_value(i64 %305, !2698, !DIExpression(), !2729)
  %306 = trunc nuw nsw i64 %305 to i32, !dbg !2988
  br label %307, !dbg !2988

307:                                              ; preds = %239, %301, %304, %270
  %308 = phi i32 [ %306, %304 ], [ %220, %301 ], [ %220, %270 ], [ %220, %239 ], !dbg !2729
    #dbg_value(i32 %308, !2698, !DIExpression(), !2729)
  %309 = add nuw nsw i64 %219, 1, !dbg !2989
    #dbg_value(i64 %309, !2700, !DIExpression(), !2729)
  %310 = icmp eq i64 %309, 3, !dbg !2990
  br i1 %310, label %311, label %218, !dbg !2991, !llvm.loop !2992

311:                                              ; preds = %307
  %312 = add nuw nsw i64 %195, 1, !dbg !2995
    #dbg_value(i32 %308, !2698, !DIExpression(), !2729)
    #dbg_value(i64 %312, !2699, !DIExpression(), !2729)
  %313 = icmp eq i64 %312, 3, !dbg !2996
  br i1 %313, label %314, label %194, !dbg !2997, !llvm.loop !2998

314:                                              ; preds = %311
  %315 = icmp slt i32 %308, 3, !dbg !3001
  br i1 %315, label %316, label %474, !dbg !3002

316:                                              ; preds = %314
  %317 = sext i32 %308 to i64, !dbg !3003
  %318 = getelementptr inbounds [3 x float], ptr %7, i64 %317, !dbg !3003
  %319 = load float, ptr %318, align 4, !dbg !3003
  %320 = fcmp ogt float %319, 0xBEE4F8B580000000, !dbg !3005
  %321 = select i1 %320, i32 1, i32 -1, !dbg !3006
    #dbg_value(i32 %321, !2685, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2729)
  %322 = getelementptr inbounds nuw i8, ptr %318, i64 4, !dbg !3007
  %323 = load float, ptr %322, align 4, !dbg !3007
  %324 = fcmp ogt float %323, 0xBEE4F8B580000000, !dbg !3008
  %325 = select i1 %324, i32 1, i32 -1, !dbg !3009
    #dbg_value(i32 %325, !2685, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2729)
  %326 = getelementptr inbounds nuw i8, ptr %318, i64 8, !dbg !3010
  %327 = load float, ptr %326, align 4, !dbg !3010
  %328 = fcmp ogt float %327, 0xBEE4F8B580000000, !dbg !3011
  %329 = select i1 %328, i32 1, i32 -1, !dbg !3012
    #dbg_value(i32 %329, !2685, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2729)
  %330 = getelementptr inbounds float, ptr %9, i64 %317, !dbg !3013
  %331 = load float, ptr %330, align 4, !dbg !3013
  %332 = fcmp ogt float %331, 0.000000e+00, !dbg !3015
  %333 = getelementptr inbounds %struct.ColVec, ptr %21, i64 %317, !dbg !3016
  %334 = load float, ptr %333, align 16, !dbg !3016
  br i1 %332, label %403, label %335, !dbg !3017

335:                                              ; preds = %316
  store float %334, ptr %2, align 16, !dbg !3018
  %336 = getelementptr inbounds nuw i8, ptr %333, i64 4, !dbg !3020
  %337 = load float, ptr %336, align 4, !dbg !3021
  %338 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3022
  store float %337, ptr %338, align 4, !dbg !3023
  %339 = getelementptr inbounds nuw i8, ptr %333, i64 8, !dbg !3024
  %340 = load float, ptr %339, align 8, !dbg !3025
  %341 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3026
  store float %340, ptr %341, align 8, !dbg !3027
  %342 = load float, ptr %1, align 16, !dbg !3028
  %343 = sitofp i32 %321 to float, !dbg !3029
  %344 = load float, ptr %22, align 16, !dbg !3030
  %345 = fmul float %344, %343, !dbg !3031
  %346 = load float, ptr addrspace(271) %19, align 16, !dbg !3032
  %347 = fmul float %345, %346, !dbg !3033
  %348 = fadd float %342, %347, !dbg !3034
  %349 = sitofp i32 %325 to float, !dbg !3035
  %350 = load float, ptr %23, align 16, !dbg !3036
  %351 = fmul float %350, %349, !dbg !3037
  %352 = load float, ptr addrspace(271) %25, align 4, !dbg !3038
  %353 = fmul float %351, %352, !dbg !3039
  %354 = fadd float %348, %353, !dbg !3040
  %355 = sitofp i32 %329 to float, !dbg !3041
  %356 = load float, ptr %24, align 16, !dbg !3042
  %357 = fmul float %356, %355, !dbg !3043
  %358 = load float, ptr addrspace(271) %26, align 8, !dbg !3044
  %359 = fmul float %357, %358, !dbg !3045
  %360 = fadd float %354, %359, !dbg !3046
  store float %360, ptr %3, align 16, !dbg !3047
  %361 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3048
  %362 = load float, ptr %361, align 4, !dbg !3048
  %363 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3049
  %364 = load float, ptr %363, align 4, !dbg !3049
  %365 = fmul float %364, %343, !dbg !3050
  %366 = load float, ptr addrspace(271) %19, align 16, !dbg !3051
  %367 = fmul float %365, %366, !dbg !3052
  %368 = fadd float %362, %367, !dbg !3053
  %369 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3054
  %370 = load float, ptr %369, align 4, !dbg !3054
  %371 = fmul float %370, %349, !dbg !3055
  %372 = load float, ptr addrspace(271) %25, align 4, !dbg !3056
  %373 = fmul float %371, %372, !dbg !3057
  %374 = fadd float %368, %373, !dbg !3058
  %375 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !3059
  %376 = load float, ptr %375, align 4, !dbg !3059
  %377 = fmul float %376, %355, !dbg !3060
  %378 = load float, ptr addrspace(271) %26, align 8, !dbg !3061
  %379 = fmul float %377, %378, !dbg !3062
  %380 = fadd float %374, %379, !dbg !3063
  %381 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3064
  store float %380, ptr %381, align 4, !dbg !3065
  %382 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3066
  %383 = load float, ptr %382, align 8, !dbg !3066
  %384 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3067
  %385 = load float, ptr %384, align 8, !dbg !3067
  %386 = fmul float %385, %343, !dbg !3068
  %387 = load float, ptr addrspace(271) %19, align 16, !dbg !3069
  %388 = fmul float %386, %387, !dbg !3070
  %389 = fadd float %383, %388, !dbg !3071
  %390 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3072
  %391 = load float, ptr %390, align 8, !dbg !3072
  %392 = fmul float %391, %349, !dbg !3073
  %393 = load float, ptr addrspace(271) %25, align 4, !dbg !3074
  %394 = fmul float %392, %393, !dbg !3075
  %395 = fadd float %389, %394, !dbg !3076
  %396 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !3077
  %397 = load float, ptr %396, align 8, !dbg !3077
  %398 = fmul float %397, %355, !dbg !3078
  %399 = load float, ptr addrspace(271) %26, align 8, !dbg !3079
  %400 = fmul float %398, %399, !dbg !3080
  %401 = fadd float %395, %400, !dbg !3081
  %402 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3082
  store float %401, ptr %402, align 8, !dbg !3083
  br label %965, !dbg !3084

403:                                              ; preds = %316
  %404 = fneg float %334, !dbg !3085
  store float %404, ptr %2, align 16, !dbg !3087
  %405 = getelementptr inbounds nuw i8, ptr %333, i64 4, !dbg !3088
  %406 = load float, ptr %405, align 4, !dbg !3088
  %407 = fneg float %406, !dbg !3089
  %408 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3090
  store float %407, ptr %408, align 4, !dbg !3091
  %409 = getelementptr inbounds nuw i8, ptr %333, i64 8, !dbg !3092
  %410 = load float, ptr %409, align 8, !dbg !3092
  %411 = fneg float %410, !dbg !3093
  %412 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3094
  store float %411, ptr %412, align 8, !dbg !3095
  %413 = load float, ptr %1, align 16, !dbg !3096
  %414 = sitofp i32 %321 to float, !dbg !3097
  %415 = load float, ptr %22, align 16, !dbg !3098
  %416 = fmul float %415, %414, !dbg !3099
  %417 = load float, ptr addrspace(271) %19, align 16, !dbg !3100
  %418 = fmul float %416, %417, !dbg !3101
  %419 = fsub float %413, %418, !dbg !3102
  %420 = sitofp i32 %325 to float, !dbg !3103
  %421 = load float, ptr %23, align 16, !dbg !3104
  %422 = fmul float %421, %420, !dbg !3105
  %423 = load float, ptr addrspace(271) %25, align 4, !dbg !3106
  %424 = fmul float %422, %423, !dbg !3107
  %425 = fsub float %419, %424, !dbg !3108
  %426 = sitofp i32 %329 to float, !dbg !3109
  %427 = load float, ptr %24, align 16, !dbg !3110
  %428 = fmul float %427, %426, !dbg !3111
  %429 = load float, ptr addrspace(271) %26, align 8, !dbg !3112
  %430 = fmul float %428, %429, !dbg !3113
  %431 = fsub float %425, %430, !dbg !3114
  store float %431, ptr %3, align 16, !dbg !3115
  %432 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3116
  %433 = load float, ptr %432, align 4, !dbg !3116
  %434 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3117
  %435 = load float, ptr %434, align 4, !dbg !3117
  %436 = fmul float %435, %414, !dbg !3118
  %437 = load float, ptr addrspace(271) %19, align 16, !dbg !3119
  %438 = fmul float %436, %437, !dbg !3120
  %439 = fsub float %433, %438, !dbg !3121
  %440 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3122
  %441 = load float, ptr %440, align 4, !dbg !3122
  %442 = fmul float %441, %420, !dbg !3123
  %443 = load float, ptr addrspace(271) %25, align 4, !dbg !3124
  %444 = fmul float %442, %443, !dbg !3125
  %445 = fsub float %439, %444, !dbg !3126
  %446 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !3127
  %447 = load float, ptr %446, align 4, !dbg !3127
  %448 = fmul float %447, %426, !dbg !3128
  %449 = load float, ptr addrspace(271) %26, align 8, !dbg !3129
  %450 = fmul float %448, %449, !dbg !3130
  %451 = fsub float %445, %450, !dbg !3131
  %452 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3132
  store float %451, ptr %452, align 4, !dbg !3133
  %453 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3134
  %454 = load float, ptr %453, align 8, !dbg !3134
  %455 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3135
  %456 = load float, ptr %455, align 8, !dbg !3135
  %457 = fmul float %456, %414, !dbg !3136
  %458 = load float, ptr addrspace(271) %19, align 16, !dbg !3137
  %459 = fmul float %457, %458, !dbg !3138
  %460 = fsub float %454, %459, !dbg !3139
  %461 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3140
  %462 = load float, ptr %461, align 8, !dbg !3140
  %463 = fmul float %462, %420, !dbg !3141
  %464 = load float, ptr addrspace(271) %25, align 4, !dbg !3142
  %465 = fmul float %463, %464, !dbg !3143
  %466 = fsub float %460, %465, !dbg !3144
  %467 = getelementptr inbounds nuw i8, ptr %1, i64 72, !dbg !3145
  %468 = load float, ptr %467, align 8, !dbg !3145
  %469 = fmul float %468, %426, !dbg !3146
  %470 = load float, ptr addrspace(271) %26, align 8, !dbg !3147
  %471 = fmul float %469, %470, !dbg !3148
  %472 = fsub float %466, %471, !dbg !3149
  %473 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3150
  store float %472, ptr %473, align 8, !dbg !3151
  br label %965

474:                                              ; preds = %314
  %475 = icmp samesign ult i32 %308, 6, !dbg !3152
  br i1 %475, label %476, label %638, !dbg !3153

476:                                              ; preds = %474
  %477 = add nsw i32 %308, -3, !dbg !3154
    #dbg_value(i32 %477, !2705, !DIExpression(), !2729)
  %478 = zext nneg i32 %477 to i64, !dbg !3156
  %479 = getelementptr inbounds nuw float, ptr %7, i64 %478, !dbg !3156
  %480 = load float, ptr %479, align 4, !dbg !3156
  %481 = fcmp ogt float %480, 0xBEE4F8B580000000, !dbg !3157
  %482 = select i1 %481, i32 1, i32 -1, !dbg !3158
    #dbg_value(i32 %482, !2685, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2729)
  %483 = getelementptr inbounds nuw float, ptr %59, i64 %478, !dbg !3159
  %484 = load float, ptr %483, align 4, !dbg !3159
  %485 = fcmp ogt float %484, 0xBEE4F8B580000000, !dbg !3160
  %486 = select i1 %485, i32 1, i32 -1, !dbg !3161
    #dbg_value(i32 %486, !2685, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2729)
  %487 = getelementptr inbounds nuw float, ptr %94, i64 %478, !dbg !3162
  %488 = load float, ptr %487, align 4, !dbg !3162
  %489 = fcmp ogt float %488, 0xBEE4F8B580000000, !dbg !3163
  %490 = select i1 %489, i32 1, i32 -1, !dbg !3164
    #dbg_value(i32 %490, !2685, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2729)
  %491 = getelementptr inbounds nuw %struct.ColVec, ptr %22, i64 %478, !dbg !3165
  %492 = call float @Vec3_Dot(ptr noundef nonnull %491, ptr noundef nonnull %6) #14, !dbg !3167
  %493 = fcmp ogt float %492, 0.000000e+00, !dbg !3168
  %494 = load float, ptr %491, align 16, !dbg !3169
  br i1 %493, label %565, label %495, !dbg !3170

495:                                              ; preds = %476
  store float %494, ptr %2, align 16, !dbg !3171
  %496 = getelementptr inbounds nuw i8, ptr %491, i64 4, !dbg !3173
  %497 = load float, ptr %496, align 4, !dbg !3174
  %498 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3175
  store float %497, ptr %498, align 4, !dbg !3176
  %499 = getelementptr inbounds nuw i8, ptr %491, i64 8, !dbg !3177
  %500 = load float, ptr %499, align 8, !dbg !3178
  %501 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3179
  store float %500, ptr %501, align 8, !dbg !3180
  %502 = load float, ptr %0, align 16, !dbg !3181
  %503 = sitofp i32 %482 to float, !dbg !3182
  %504 = load float, ptr %21, align 16, !dbg !3183
  %505 = fmul float %504, %503, !dbg !3184
  %506 = load float, ptr addrspace(271) %17, align 16, !dbg !3185
  %507 = fmul float %505, %506, !dbg !3186
  %508 = fsub float %502, %507, !dbg !3187
  %509 = sitofp i32 %486 to float, !dbg !3188
  %510 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3189
  %511 = load float, ptr %510, align 16, !dbg !3190
  %512 = fmul float %511, %509, !dbg !3191
  %513 = load float, ptr addrspace(271) %81, align 4, !dbg !3192
  %514 = fmul float %512, %513, !dbg !3193
  %515 = fsub float %508, %514, !dbg !3194
  %516 = sitofp i32 %490 to float, !dbg !3195
  %517 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3196
  %518 = load float, ptr %517, align 16, !dbg !3197
  %519 = fmul float %518, %516, !dbg !3198
  %520 = load float, ptr addrspace(271) %116, align 8, !dbg !3199
  %521 = fmul float %519, %520, !dbg !3200
  %522 = fsub float %515, %521, !dbg !3201
  store float %522, ptr %3, align 16, !dbg !3202
  %523 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3203
  %524 = load float, ptr %523, align 4, !dbg !3203
  %525 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3204
  %526 = load float, ptr %525, align 4, !dbg !3204
  %527 = fmul float %526, %503, !dbg !3205
  %528 = load float, ptr addrspace(271) %17, align 16, !dbg !3206
  %529 = fmul float %527, %528, !dbg !3207
  %530 = fsub float %524, %529, !dbg !3208
  %531 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3209
  %532 = load float, ptr %531, align 4, !dbg !3209
  %533 = fmul float %532, %509, !dbg !3210
  %534 = load float, ptr addrspace(271) %81, align 4, !dbg !3211
  %535 = fmul float %533, %534, !dbg !3212
  %536 = fsub float %530, %535, !dbg !3213
  %537 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3214
  %538 = load float, ptr %537, align 4, !dbg !3214
  %539 = fmul float %538, %516, !dbg !3215
  %540 = load float, ptr addrspace(271) %116, align 8, !dbg !3216
  %541 = fmul float %539, %540, !dbg !3217
  %542 = fsub float %536, %541, !dbg !3218
  %543 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3219
  store float %542, ptr %543, align 4, !dbg !3220
  %544 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3221
  %545 = load float, ptr %544, align 8, !dbg !3221
  %546 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3222
  %547 = load float, ptr %546, align 8, !dbg !3222
  %548 = fmul float %547, %503, !dbg !3223
  %549 = load float, ptr addrspace(271) %17, align 16, !dbg !3224
  %550 = fmul float %548, %549, !dbg !3225
  %551 = fsub float %545, %550, !dbg !3226
  %552 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3227
  %553 = load float, ptr %552, align 8, !dbg !3227
  %554 = fmul float %553, %509, !dbg !3228
  %555 = load float, ptr addrspace(271) %81, align 4, !dbg !3229
  %556 = fmul float %554, %555, !dbg !3230
  %557 = fsub float %551, %556, !dbg !3231
  %558 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !3232
  %559 = load float, ptr %558, align 8, !dbg !3232
  %560 = fmul float %559, %516, !dbg !3233
  %561 = load float, ptr addrspace(271) %116, align 8, !dbg !3234
  %562 = fmul float %560, %561, !dbg !3235
  %563 = fsub float %557, %562, !dbg !3236
  %564 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3237
  store float %563, ptr %564, align 8, !dbg !3238
  br label %965, !dbg !3239

565:                                              ; preds = %476
  %566 = fneg float %494, !dbg !3240
  store float %566, ptr %2, align 16, !dbg !3242
  %567 = getelementptr inbounds nuw i8, ptr %491, i64 4, !dbg !3243
  %568 = load float, ptr %567, align 4, !dbg !3243
  %569 = fneg float %568, !dbg !3244
  %570 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3245
  store float %569, ptr %570, align 4, !dbg !3246
  %571 = getelementptr inbounds nuw i8, ptr %491, i64 8, !dbg !3247
  %572 = load float, ptr %571, align 8, !dbg !3247
  %573 = fneg float %572, !dbg !3248
  %574 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3249
  store float %573, ptr %574, align 8, !dbg !3250
  %575 = load float, ptr %0, align 16, !dbg !3251
  %576 = sitofp i32 %482 to float, !dbg !3252
  %577 = load float, ptr %21, align 16, !dbg !3253
  %578 = fmul float %577, %576, !dbg !3254
  %579 = load float, ptr addrspace(271) %17, align 16, !dbg !3255
  %580 = fmul float %578, %579, !dbg !3256
  %581 = fadd float %575, %580, !dbg !3257
  %582 = sitofp i32 %486 to float, !dbg !3258
  %583 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3259
  %584 = load float, ptr %583, align 16, !dbg !3260
  %585 = fmul float %584, %582, !dbg !3261
  %586 = load float, ptr addrspace(271) %81, align 4, !dbg !3262
  %587 = fmul float %585, %586, !dbg !3263
  %588 = fadd float %581, %587, !dbg !3264
  %589 = sitofp i32 %490 to float, !dbg !3265
  %590 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3266
  %591 = load float, ptr %590, align 16, !dbg !3267
  %592 = fmul float %591, %589, !dbg !3268
  %593 = load float, ptr addrspace(271) %116, align 8, !dbg !3269
  %594 = fmul float %592, %593, !dbg !3270
  %595 = fadd float %588, %594, !dbg !3271
  store float %595, ptr %3, align 16, !dbg !3272
  %596 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3273
  %597 = load float, ptr %596, align 4, !dbg !3273
  %598 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3274
  %599 = load float, ptr %598, align 4, !dbg !3274
  %600 = fmul float %599, %576, !dbg !3275
  %601 = load float, ptr addrspace(271) %17, align 16, !dbg !3276
  %602 = fmul float %600, %601, !dbg !3277
  %603 = fadd float %597, %602, !dbg !3278
  %604 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3279
  %605 = load float, ptr %604, align 4, !dbg !3279
  %606 = fmul float %605, %582, !dbg !3280
  %607 = load float, ptr addrspace(271) %81, align 4, !dbg !3281
  %608 = fmul float %606, %607, !dbg !3282
  %609 = fadd float %603, %608, !dbg !3283
  %610 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3284
  %611 = load float, ptr %610, align 4, !dbg !3284
  %612 = fmul float %611, %589, !dbg !3285
  %613 = load float, ptr addrspace(271) %116, align 8, !dbg !3286
  %614 = fmul float %612, %613, !dbg !3287
  %615 = fadd float %609, %614, !dbg !3288
  %616 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3289
  store float %615, ptr %616, align 4, !dbg !3290
  %617 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3291
  %618 = load float, ptr %617, align 8, !dbg !3291
  %619 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3292
  %620 = load float, ptr %619, align 8, !dbg !3292
  %621 = fmul float %620, %576, !dbg !3293
  %622 = load float, ptr addrspace(271) %17, align 16, !dbg !3294
  %623 = fmul float %621, %622, !dbg !3295
  %624 = fadd float %618, %623, !dbg !3296
  %625 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3297
  %626 = load float, ptr %625, align 8, !dbg !3297
  %627 = fmul float %626, %582, !dbg !3298
  %628 = load float, ptr addrspace(271) %81, align 4, !dbg !3299
  %629 = fmul float %627, %628, !dbg !3300
  %630 = fadd float %624, %629, !dbg !3301
  %631 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !3302
  %632 = load float, ptr %631, align 8, !dbg !3302
  %633 = fmul float %632, %589, !dbg !3303
  %634 = load float, ptr addrspace(271) %116, align 8, !dbg !3304
  %635 = fmul float %633, %634, !dbg !3305
  %636 = fadd float %630, %635, !dbg !3306
  %637 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3307
  store float %636, ptr %637, align 8, !dbg !3308
  br label %965

638:                                              ; preds = %474
  %639 = icmp samesign ult i32 %308, 15, !dbg !3309
  br i1 %639, label %640, label %965, !dbg !3310

640:                                              ; preds = %638
  %641 = trunc nuw nsw i32 %308 to i8, !dbg !3311
  %642 = add nsw i8 %641, -6, !dbg !3311
  %643 = udiv i8 %642, 3, !dbg !3311
  %644 = zext nneg i8 %643 to i32, !dbg !3311
    #dbg_value(i32 %644, !2699, !DIExpression(), !2729)
  %645 = urem i8 %642, 3, !dbg !3312
  %646 = zext nneg i8 %645 to i32, !dbg !3312
    #dbg_value(i32 %646, !2700, !DIExpression(), !2729)
  %647 = icmp slt i32 %308, 12, !dbg !3313
  %648 = select i1 %647, i32 1, i32 -2, !dbg !3313
  %649 = add nsw i32 %648, %644, !dbg !3313
    #dbg_value(i32 %649, !2701, !DIExpression(), !2729)
  %650 = icmp slt i32 %308, 9, !dbg !3314
  %651 = select i1 %650, i32 2, i32 -1, !dbg !3314
  %652 = add nsw i32 %651, %644, !dbg !3314
    #dbg_value(i32 %652, !2702, !DIExpression(), !2729)
  %653 = add nuw nsw i32 %646, 1, !dbg !3315
  %654 = icmp eq i32 %653, 3, !dbg !3316
  %655 = select i1 %654, i32 0, i32 %653, !dbg !3316
    #dbg_value(i32 %655, !2703, !DIExpression(), !2729)
  %656 = add nsw i32 %646, -1, !dbg !3317
  %657 = icmp eq i8 %645, 0, !dbg !3317
  %658 = select i1 %657, i32 2, i32 %656, !dbg !3317
    #dbg_value(i32 %658, !2704, !DIExpression(), !2729)
  %659 = zext nneg i32 %652 to i64, !dbg !3318
  %660 = getelementptr inbounds nuw [3 x float], ptr %7, i64 %659, !dbg !3318
  %661 = zext nneg i8 %645 to i64, !dbg !3318
  %662 = getelementptr inbounds nuw float, ptr %660, i64 %661, !dbg !3318
  %663 = load float, ptr %662, align 4, !dbg !3318
  %664 = fcmp olt float %663, 0.000000e+00, !dbg !3319
  %665 = select i1 %664, float 1.000000e+00, float -1.000000e+00, !dbg !3320
    #dbg_value(float %665, !2720, !DIExpression(), !3321)
  %666 = zext nneg i32 %649 to i64, !dbg !3322
  %667 = getelementptr inbounds nuw [3 x float], ptr %7, i64 %666, !dbg !3322
  %668 = getelementptr inbounds nuw float, ptr %667, i64 %661, !dbg !3322
  %669 = load float, ptr %668, align 4, !dbg !3322
  %670 = fcmp ogt float %669, 0.000000e+00, !dbg !3323
  %671 = select i1 %670, float 1.000000e+00, float -1.000000e+00, !dbg !3324
    #dbg_value(float %671, !2725, !DIExpression(), !3321)
  %672 = zext nneg i8 %643 to i64, !dbg !3325
  %673 = getelementptr inbounds nuw [3 x float], ptr %7, i64 %672, !dbg !3325
  %674 = zext nneg i32 %658 to i64, !dbg !3325
  %675 = getelementptr inbounds nuw float, ptr %673, i64 %674, !dbg !3325
  %676 = load float, ptr %675, align 4, !dbg !3325
  %677 = fcmp olt float %676, 0.000000e+00, !dbg !3326
  %678 = select i1 %677, float 1.000000e+00, float -1.000000e+00, !dbg !3327
    #dbg_value(float %678, !2726, !DIExpression(), !3321)
  %679 = zext nneg i32 %655 to i64, !dbg !3328
  %680 = getelementptr inbounds nuw float, ptr %673, i64 %679, !dbg !3328
  %681 = load float, ptr %680, align 4, !dbg !3328
  %682 = fcmp ogt float %681, 0.000000e+00, !dbg !3329
  %683 = select i1 %682, float 1.000000e+00, float -1.000000e+00, !dbg !3330
    #dbg_value(float %683, !2727, !DIExpression(), !3321)
  %684 = fneg float %663, !dbg !3331
  %685 = getelementptr inbounds nuw float, ptr %9, i64 %666, !dbg !3332
  %686 = load float, ptr %685, align 4, !dbg !3332
  %687 = getelementptr inbounds nuw float, ptr %9, i64 %659, !dbg !3333
  %688 = load float, ptr %687, align 4, !dbg !3333
  %689 = fmul float %669, %688, !dbg !3334
  %690 = fmul float %663, %686, !dbg !3335
  %691 = fsub float %689, %690, !dbg !3335
    #dbg_value(float %691, !2694, !DIExpression(), !2729)
  %692 = getelementptr inbounds nuw float, ptr addrspace(271) %17, i32 %649, !dbg !3336
  %693 = load float, ptr addrspace(271) %692, align 4, !dbg !3336
  %694 = fmul float %665, %693, !dbg !3338
  %695 = fmul float %691, %684, !dbg !3339
  %696 = fmul float %694, %695, !dbg !3340
  %697 = getelementptr inbounds nuw float, ptr addrspace(271) %17, i32 %652, !dbg !3341
  %698 = load float, ptr addrspace(271) %697, align 4, !dbg !3341
  %699 = fmul float %671, %698, !dbg !3342
  %700 = fmul float %669, %691, !dbg !3343
  %701 = fmul float %699, %700, !dbg !3344
  %702 = fadd float %696, %701, !dbg !3345
  %703 = fcmp ogt float %702, 0xBEE4F8B580000000, !dbg !3346
  %704 = getelementptr inbounds nuw %struct.ColVec, ptr %21, i64 %672
  %705 = getelementptr inbounds nuw float, ptr addrspace(271) %17, i32 %644
  %706 = load float, ptr addrspace(271) %705, align 4
  %707 = getelementptr inbounds nuw %struct.ColVec, ptr %21, i64 %666
  %708 = getelementptr inbounds nuw %struct.ColVec, ptr %21, i64 %659
    #dbg_value(i64 0, !2706, !DIExpression(), !2729)
  %709 = load float, ptr %0, align 4, !dbg !3347
  %710 = load float, ptr %704, align 4, !dbg !3347
  %711 = fmul float %710, %706, !dbg !3347
  %712 = fsub float %709, %711, !dbg !3347
  %713 = load float, ptr %707, align 4, !dbg !3347
  br i1 %703, label %758, label %714, !dbg !3348

714:                                              ; preds = %640
  %715 = fneg float %713, !dbg !3349
  %716 = fmul float %693, %715, !dbg !3353
  %717 = fmul float %665, %716, !dbg !3354
  %718 = fadd float %712, %717, !dbg !3355
  %719 = load float, ptr %708, align 4, !dbg !3356
  %720 = fneg float %719, !dbg !3357
  %721 = fmul float %698, %720, !dbg !3358
  %722 = fmul float %671, %721, !dbg !3359
  %723 = fadd float %718, %722, !dbg !3360
  store float %723, ptr %11, align 16, !dbg !3361
    #dbg_value(i64 1, !2706, !DIExpression(), !2729)
  %724 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3362
  %725 = load float, ptr %724, align 4, !dbg !3362
  %726 = getelementptr inbounds nuw i8, ptr %704, i64 4, !dbg !3363
  %727 = load float, ptr %726, align 4, !dbg !3363
  %728 = fmul float %727, %706, !dbg !3364
  %729 = fsub float %725, %728, !dbg !3364
  %730 = getelementptr inbounds nuw i8, ptr %707, i64 4, !dbg !3365
  %731 = load float, ptr %730, align 4, !dbg !3365
  %732 = fneg float %731, !dbg !3349
  %733 = fmul float %693, %732, !dbg !3353
  %734 = fmul float %665, %733, !dbg !3354
  %735 = fadd float %729, %734, !dbg !3355
  %736 = getelementptr inbounds nuw i8, ptr %708, i64 4, !dbg !3356
  %737 = load float, ptr %736, align 4, !dbg !3356
  %738 = fneg float %737, !dbg !3357
  %739 = fmul float %698, %738, !dbg !3358
  %740 = fmul float %671, %739, !dbg !3359
  %741 = fadd float %735, %740, !dbg !3366
  %742 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !3367
  store float %741, ptr %742, align 4, !dbg !3368
    #dbg_value(i64 2, !2706, !DIExpression(), !2729)
  %743 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3362
  %744 = load float, ptr %743, align 4, !dbg !3362
  %745 = getelementptr inbounds nuw i8, ptr %704, i64 8, !dbg !3363
  %746 = load float, ptr %745, align 4, !dbg !3363
  %747 = fmul float %746, %706, !dbg !3364
  %748 = fsub float %744, %747, !dbg !3364
  %749 = getelementptr inbounds nuw i8, ptr %707, i64 8, !dbg !3365
  %750 = load float, ptr %749, align 4, !dbg !3365
  %751 = fneg float %750, !dbg !3349
  %752 = fmul float %693, %751, !dbg !3353
  %753 = fmul float %665, %752, !dbg !3354
  %754 = fadd float %748, %753, !dbg !3355
  %755 = getelementptr inbounds nuw i8, ptr %708, i64 8, !dbg !3356
  %756 = load float, ptr %755, align 4, !dbg !3356
  %757 = fneg float %756, !dbg !3357
    #dbg_value(i64 3, !2706, !DIExpression(), !2729)
  br label %796, !dbg !3369

758:                                              ; preds = %640
  %759 = fmul float %693, %713, !dbg !3370
  %760 = fmul float %665, %759, !dbg !3374
  %761 = fadd float %712, %760, !dbg !3375
  %762 = load float, ptr %708, align 4, !dbg !3376
  %763 = fmul float %698, %762, !dbg !3377
  %764 = fmul float %671, %763, !dbg !3378
  %765 = fadd float %761, %764, !dbg !3379
  store float %765, ptr %11, align 16, !dbg !3380
    #dbg_value(i64 1, !2706, !DIExpression(), !2729)
  %766 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3381
  %767 = load float, ptr %766, align 4, !dbg !3381
  %768 = getelementptr inbounds nuw i8, ptr %704, i64 4, !dbg !3382
  %769 = load float, ptr %768, align 4, !dbg !3382
  %770 = fmul float %769, %706, !dbg !3383
  %771 = fsub float %767, %770, !dbg !3383
  %772 = getelementptr inbounds nuw i8, ptr %707, i64 4, !dbg !3384
  %773 = load float, ptr %772, align 4, !dbg !3384
  %774 = fmul float %693, %773, !dbg !3370
  %775 = fmul float %665, %774, !dbg !3374
  %776 = fadd float %771, %775, !dbg !3375
  %777 = getelementptr inbounds nuw i8, ptr %708, i64 4, !dbg !3376
  %778 = load float, ptr %777, align 4, !dbg !3376
  %779 = fmul float %698, %778, !dbg !3377
  %780 = fmul float %671, %779, !dbg !3378
  %781 = fadd float %776, %780, !dbg !3385
  %782 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !3386
  store float %781, ptr %782, align 4, !dbg !3387
    #dbg_value(i64 2, !2706, !DIExpression(), !2729)
  %783 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3381
  %784 = load float, ptr %783, align 4, !dbg !3381
  %785 = getelementptr inbounds nuw i8, ptr %704, i64 8, !dbg !3382
  %786 = load float, ptr %785, align 4, !dbg !3382
  %787 = fmul float %786, %706, !dbg !3383
  %788 = fsub float %784, %787, !dbg !3383
  %789 = getelementptr inbounds nuw i8, ptr %707, i64 8, !dbg !3384
  %790 = load float, ptr %789, align 4, !dbg !3384
  %791 = fmul float %693, %790, !dbg !3370
  %792 = fmul float %665, %791, !dbg !3374
  %793 = fadd float %788, %792, !dbg !3375
  %794 = getelementptr inbounds nuw i8, ptr %708, i64 8, !dbg !3376
  %795 = load float, ptr %794, align 4, !dbg !3376
    #dbg_value(i64 3, !2706, !DIExpression(), !2729)
  br label %796, !dbg !3369

796:                                              ; preds = %714, %758
  %797 = phi float [ %757, %714 ], [ %795, %758 ]
  %798 = phi float [ %754, %714 ], [ %793, %758 ]
  %799 = fmul float %698, %797, !dbg !3347
  %800 = fmul float %671, %799, !dbg !3347
  %801 = fadd float %798, %800, !dbg !3347
  %802 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !3347
  store float %801, ptr %802, align 8, !dbg !3347
  %803 = fneg float %676, !dbg !3369
  %804 = getelementptr inbounds nuw float, ptr %10, i64 %679, !dbg !3388
  %805 = load float, ptr %804, align 4, !dbg !3388
  %806 = getelementptr inbounds nuw float, ptr %10, i64 %674, !dbg !3389
  %807 = load float, ptr %806, align 4, !dbg !3389
  %808 = fmul float %681, %807, !dbg !3390
  %809 = fmul float %676, %805, !dbg !3391
  %810 = fsub float %808, %809, !dbg !3391
    #dbg_value(float %810, !2694, !DIExpression(), !2729)
  %811 = getelementptr inbounds nuw float, ptr addrspace(271) %19, i32 %655, !dbg !3392
  %812 = load float, ptr addrspace(271) %811, align 4, !dbg !3392
  %813 = fmul float %678, %812, !dbg !3394
  %814 = fmul float %810, %803, !dbg !3395
  %815 = fmul float %813, %814, !dbg !3396
  %816 = getelementptr inbounds nuw float, ptr addrspace(271) %19, i32 %658, !dbg !3397
  %817 = load float, ptr addrspace(271) %816, align 4, !dbg !3397
  %818 = fmul float %683, %817, !dbg !3398
  %819 = fmul float %681, %810, !dbg !3399
  %820 = fmul float %818, %819, !dbg !3400
  %821 = fadd float %815, %820, !dbg !3401
  %822 = fcmp ogt float %821, 0xBEE4F8B580000000, !dbg !3402
  %823 = getelementptr inbounds nuw %struct.ColVec, ptr %22, i64 %661
  %824 = getelementptr inbounds nuw float, ptr addrspace(271) %19, i32 %646
  %825 = load float, ptr addrspace(271) %824, align 4
  %826 = getelementptr inbounds nuw %struct.ColVec, ptr %22, i64 %679
  %827 = getelementptr inbounds nuw %struct.ColVec, ptr %22, i64 %674
    #dbg_value(i64 0, !2706, !DIExpression(), !2729)
  %828 = load float, ptr %1, align 4, !dbg !3403
  %829 = load float, ptr %823, align 4, !dbg !3403
  %830 = fmul float %829, %825, !dbg !3403
  %831 = fsub float %828, %830, !dbg !3403
  %832 = load float, ptr %826, align 4, !dbg !3403
  br i1 %822, label %871, label %833, !dbg !3404

833:                                              ; preds = %796
  %834 = fmul float %812, %832, !dbg !3405
  %835 = fmul float %678, %834, !dbg !3409
  %836 = fadd float %831, %835, !dbg !3410
  %837 = load float, ptr %827, align 4, !dbg !3411
  %838 = fmul float %817, %837, !dbg !3412
  %839 = fmul float %683, %838, !dbg !3413
  %840 = fadd float %836, %839, !dbg !3414
  store float %840, ptr %12, align 16, !dbg !3415
    #dbg_value(i64 1, !2706, !DIExpression(), !2729)
  %841 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3416
  %842 = load float, ptr %841, align 4, !dbg !3416
  %843 = getelementptr inbounds nuw i8, ptr %823, i64 4, !dbg !3417
  %844 = load float, ptr %843, align 4, !dbg !3417
  %845 = fmul float %844, %825, !dbg !3418
  %846 = fsub float %842, %845, !dbg !3418
  %847 = getelementptr inbounds nuw i8, ptr %826, i64 4, !dbg !3419
  %848 = load float, ptr %847, align 4, !dbg !3419
  %849 = fmul float %812, %848, !dbg !3405
  %850 = fmul float %678, %849, !dbg !3409
  %851 = fadd float %846, %850, !dbg !3410
  %852 = getelementptr inbounds nuw i8, ptr %827, i64 4, !dbg !3411
  %853 = load float, ptr %852, align 4, !dbg !3411
  %854 = fmul float %817, %853, !dbg !3412
  %855 = fmul float %683, %854, !dbg !3413
  %856 = fadd float %851, %855, !dbg !3420
  %857 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !3421
  store float %856, ptr %857, align 4, !dbg !3422
    #dbg_value(i64 2, !2706, !DIExpression(), !2729)
  %858 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3416
  %859 = load float, ptr %858, align 4, !dbg !3416
  %860 = getelementptr inbounds nuw i8, ptr %823, i64 8, !dbg !3417
  %861 = load float, ptr %860, align 4, !dbg !3417
  %862 = fmul float %861, %825, !dbg !3418
  %863 = fsub float %859, %862, !dbg !3418
  %864 = getelementptr inbounds nuw i8, ptr %826, i64 8, !dbg !3419
  %865 = load float, ptr %864, align 4, !dbg !3419
  %866 = fmul float %812, %865, !dbg !3405
  %867 = fmul float %678, %866, !dbg !3409
  %868 = fadd float %863, %867, !dbg !3410
  %869 = getelementptr inbounds nuw i8, ptr %827, i64 8, !dbg !3411
  %870 = load float, ptr %869, align 4, !dbg !3411
    #dbg_value(i64 3, !2706, !DIExpression(), !2729)
  br label %915, !dbg !3423

871:                                              ; preds = %796
  %872 = fneg float %832, !dbg !3424
  %873 = fmul float %812, %872, !dbg !3428
  %874 = fmul float %678, %873, !dbg !3429
  %875 = fadd float %831, %874, !dbg !3430
  %876 = load float, ptr %827, align 4, !dbg !3431
  %877 = fneg float %876, !dbg !3432
  %878 = fmul float %817, %877, !dbg !3433
  %879 = fmul float %683, %878, !dbg !3434
  %880 = fadd float %875, %879, !dbg !3435
  store float %880, ptr %12, align 16, !dbg !3436
    #dbg_value(i64 1, !2706, !DIExpression(), !2729)
  %881 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3437
  %882 = load float, ptr %881, align 4, !dbg !3437
  %883 = getelementptr inbounds nuw i8, ptr %823, i64 4, !dbg !3438
  %884 = load float, ptr %883, align 4, !dbg !3438
  %885 = fmul float %884, %825, !dbg !3439
  %886 = fsub float %882, %885, !dbg !3439
  %887 = getelementptr inbounds nuw i8, ptr %826, i64 4, !dbg !3440
  %888 = load float, ptr %887, align 4, !dbg !3440
  %889 = fneg float %888, !dbg !3424
  %890 = fmul float %812, %889, !dbg !3428
  %891 = fmul float %678, %890, !dbg !3429
  %892 = fadd float %886, %891, !dbg !3430
  %893 = getelementptr inbounds nuw i8, ptr %827, i64 4, !dbg !3431
  %894 = load float, ptr %893, align 4, !dbg !3431
  %895 = fneg float %894, !dbg !3432
  %896 = fmul float %817, %895, !dbg !3433
  %897 = fmul float %683, %896, !dbg !3434
  %898 = fadd float %892, %897, !dbg !3441
  %899 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !3442
  store float %898, ptr %899, align 4, !dbg !3443
    #dbg_value(i64 2, !2706, !DIExpression(), !2729)
  %900 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3437
  %901 = load float, ptr %900, align 4, !dbg !3437
  %902 = getelementptr inbounds nuw i8, ptr %823, i64 8, !dbg !3438
  %903 = load float, ptr %902, align 4, !dbg !3438
  %904 = fmul float %903, %825, !dbg !3439
  %905 = fsub float %901, %904, !dbg !3439
  %906 = getelementptr inbounds nuw i8, ptr %826, i64 8, !dbg !3440
  %907 = load float, ptr %906, align 4, !dbg !3440
  %908 = fneg float %907, !dbg !3424
  %909 = fmul float %812, %908, !dbg !3428
  %910 = fmul float %678, %909, !dbg !3429
  %911 = fadd float %905, %910, !dbg !3430
  %912 = getelementptr inbounds nuw i8, ptr %827, i64 8, !dbg !3431
  %913 = load float, ptr %912, align 4, !dbg !3431
  %914 = fneg float %913, !dbg !3432
    #dbg_value(i64 3, !2706, !DIExpression(), !2729)
  br label %915, !dbg !3423

915:                                              ; preds = %833, %871
  %916 = phi float [ %870, %833 ], [ %914, %871 ]
  %917 = phi float [ %868, %833 ], [ %911, %871 ]
  %918 = fmul float %817, %916, !dbg !3403
  %919 = fmul float %683, %918, !dbg !3403
  %920 = fadd float %917, %919, !dbg !3403
  %921 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !3403
  store float %920, ptr %921, align 8, !dbg !3403
  %922 = getelementptr inbounds nuw %struct.ColVec, ptr %21, i64 %672, !dbg !3444
  %923 = getelementptr inbounds nuw %struct.ColVec, ptr %22, i64 %661, !dbg !3445
  call void @Col_LineLineParams(ptr noundef nonnull %14, ptr noundef nonnull %15, ptr noundef nonnull %11, ptr noundef nonnull %922, ptr noundef nonnull %12, ptr noundef nonnull %923) #16, !dbg !3446
  %924 = load float, ptr %11, align 16, !dbg !3447
  %925 = load float, ptr %922, align 16, !dbg !3448
  %926 = load float, ptr %14, align 4, !dbg !3449
  %927 = fmul float %925, %926, !dbg !3450
  %928 = fadd float %924, %927, !dbg !3451
  store float %928, ptr %3, align 16, !dbg !3452
  %929 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !3453
  %930 = load float, ptr %929, align 4, !dbg !3453
  %931 = getelementptr inbounds nuw i8, ptr %922, i64 4, !dbg !3454
  %932 = load float, ptr %931, align 4, !dbg !3454
  %933 = fmul float %926, %932, !dbg !3455
  %934 = fadd float %930, %933, !dbg !3456
  %935 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !3457
  store float %934, ptr %935, align 4, !dbg !3458
  %936 = getelementptr inbounds nuw i8, ptr %11, i64 8, !dbg !3459
  %937 = load float, ptr %936, align 8, !dbg !3459
  %938 = getelementptr inbounds nuw i8, ptr %922, i64 8, !dbg !3460
  %939 = load float, ptr %938, align 8, !dbg !3460
  %940 = fmul float %926, %939, !dbg !3461
  %941 = fadd float %937, %940, !dbg !3462
  %942 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3463
  store float %941, ptr %942, align 8, !dbg !3464
  %943 = load float, ptr %12, align 16, !dbg !3465
  %944 = load float, ptr %923, align 16, !dbg !3466
  %945 = load float, ptr %15, align 4, !dbg !3467
  %946 = fmul float %944, %945, !dbg !3468
  %947 = fadd float %943, %946, !dbg !3469
  %948 = fsub float %947, %928, !dbg !3470
  store float %948, ptr %13, align 16, !dbg !3471, !DIAssignID !3472
    #dbg_assign(float %948, !2684, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3472, ptr %13, !DIExpression(), !2729)
  %949 = getelementptr inbounds nuw i8, ptr %12, i64 4, !dbg !3473
  %950 = load float, ptr %949, align 4, !dbg !3473
  %951 = getelementptr inbounds nuw i8, ptr %923, i64 4, !dbg !3474
  %952 = load float, ptr %951, align 4, !dbg !3474
  %953 = fmul float %945, %952, !dbg !3475
  %954 = fadd float %950, %953, !dbg !3476
  %955 = fsub float %954, %934, !dbg !3477
  %956 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !3478
  store float %955, ptr %956, align 4, !dbg !3479, !DIAssignID !3480
    #dbg_assign(float %955, !2684, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3480, ptr %956, !DIExpression(), !2729)
  %957 = getelementptr inbounds nuw i8, ptr %12, i64 8, !dbg !3481
  %958 = load float, ptr %957, align 8, !dbg !3481
  %959 = getelementptr inbounds nuw i8, ptr %923, i64 8, !dbg !3482
  %960 = load float, ptr %959, align 8, !dbg !3482
  %961 = fmul float %945, %960, !dbg !3483
  %962 = fadd float %958, %961, !dbg !3484
  %963 = fsub float %962, %941, !dbg !3485
  %964 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !3486
  store float %963, ptr %964, align 8, !dbg !3487, !DIAssignID !3488
    #dbg_assign(float %963, !2684, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3488, ptr %964, !DIExpression(), !2729)
  call void @Vec3_Normalize(ptr noundef %2, ptr noundef nonnull %13) #14, !dbg !3489
  br label %965, !dbg !3490

965:                                              ; preds = %299, %5, %55, %90, %125, %145, %167, %403, %335, %638, %915, %495, %565
  %966 = phi i32 [ 1, %403 ], [ 0, %5 ], [ 0, %125 ], [ 1, %565 ], [ 1, %495 ], [ 1, %915 ], [ 1, %638 ], [ 1, %335 ], [ 0, %167 ], [ 0, %145 ], [ 0, %90 ], [ 0, %55 ], [ 0, %299 ], !dbg !2729
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #15, !dbg !3491
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #15, !dbg !3491
  ret i32 %966, !dbg !3492
}

; Function Attrs: noimplicitfloat
declare !dbg !3493 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3496 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define internal fastcc i32 @ts_clip(ptr noundef nonnull writeonly captures(none) %0, ptr noundef nonnull readonly captures(none) %1, i32 noundef range(i32 1, -2147483648) %2, ptr noundef nonnull readonly captures(none) %3, i32 noundef range(i32 0, 2) %4) unnamed_addr #11 !dbg !3497 {
    #dbg_value(ptr %0, !3503, !DIExpression(), !3522)
    #dbg_value(ptr %1, !3504, !DIExpression(), !3522)
    #dbg_value(i32 %2, !3505, !DIExpression(), !3522)
    #dbg_value(ptr %3, !3506, !DIExpression(), !3522)
    #dbg_value(i32 %4, !3507, !DIExpression(), !3522)
    #dbg_value(i32 0, !3510, !DIExpression(), !3522)
    #dbg_value(i32 0, !3508, !DIExpression(), !3522)
  %6 = icmp eq i32 %4, 0
    #dbg_value(i32 0, !3508, !DIExpression(), !3522)
    #dbg_value(i32 0, !3510, !DIExpression(), !3522)
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 32
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %12 = zext nneg i32 %2 to i64, !dbg !3523
  br label %13, !dbg !3523

13:                                               ; preds = %5, %173
  %14 = phi i64 [ 0, %5 ], [ %17, %173 ]
  %15 = phi i32 [ 0, %5 ], [ %174, %173 ]
    #dbg_value(i64 %14, !3508, !DIExpression(), !3522)
    #dbg_value(i32 %15, !3510, !DIExpression(), !3522)
  %16 = getelementptr inbounds nuw [3 x float], ptr %1, i64 %14, !dbg !3524
    #dbg_value(ptr %16, !3511, !DIExpression(), !3525)
  %17 = add nuw nsw i64 %14, 1, !dbg !3526
  %18 = icmp eq i64 %17, %12, !dbg !3527
  %19 = shl i64 %17, 32, !dbg !3528
  %20 = ashr exact i64 %19, 32, !dbg !3528
  %21 = select i1 %18, i64 0, i64 %20, !dbg !3527
  %22 = getelementptr inbounds [3 x float], ptr %1, i64 %21, !dbg !3528
    #dbg_value(ptr %22, !3514, !DIExpression(), !3525)
  br i1 %6, label %56, label %23, !dbg !3529

23:                                               ; preds = %13
  %24 = load float, ptr %7, align 4, !dbg !3530
    #dbg_value(ptr %3, !3531, !DIExpression(), !3537)
    #dbg_value(ptr %16, !3536, !DIExpression(), !3537)
  %25 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !3539
  %26 = load float, ptr %25, align 4, !dbg !3539
  %27 = load float, ptr %8, align 4, !dbg !3540
  %28 = fsub float %26, %27, !dbg !3541
  %29 = load float, ptr %9, align 4, !dbg !3542
  %30 = load float, ptr %16, align 4, !dbg !3543
  %31 = load float, ptr %3, align 4, !dbg !3544
  %32 = fsub float %30, %31, !dbg !3545
  %33 = fmul float %29, %32, !dbg !3546
  %34 = fsub float %28, %33, !dbg !3547
  %35 = load float, ptr %10, align 4, !dbg !3548
  %36 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !3549
  %37 = load float, ptr %36, align 4, !dbg !3549
  %38 = load float, ptr %11, align 4, !dbg !3550
  %39 = fsub float %37, %38, !dbg !3551
  %40 = fmul float %35, %39, !dbg !3552
  %41 = fsub float %34, %40, !dbg !3553
  %42 = fsub float %24, %41, !dbg !3554
    #dbg_value(float %42, !3515, !DIExpression(), !3525)
    #dbg_value(ptr %3, !3531, !DIExpression(), !3555)
    #dbg_value(ptr %22, !3536, !DIExpression(), !3555)
  %43 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !3557
  %44 = load float, ptr %43, align 4, !dbg !3557
  %45 = fsub float %44, %27, !dbg !3558
  %46 = load float, ptr %22, align 4, !dbg !3559
  %47 = fsub float %46, %31, !dbg !3560
  %48 = fmul float %29, %47, !dbg !3561
  %49 = fsub float %45, %48, !dbg !3562
  %50 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !3563
  %51 = load float, ptr %50, align 4, !dbg !3563
  %52 = fsub float %51, %38, !dbg !3564
  %53 = fmul float %35, %52, !dbg !3565
  %54 = fsub float %49, %53, !dbg !3566
  %55 = fsub float %24, %54, !dbg !3567
  br label %90, !dbg !3568

56:                                               ; preds = %13
    #dbg_value(ptr %3, !3531, !DIExpression(), !3569)
    #dbg_value(ptr %16, !3536, !DIExpression(), !3569)
  %57 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !3571
  %58 = load float, ptr %57, align 4, !dbg !3571
  %59 = load float, ptr %8, align 4, !dbg !3572
  %60 = fsub float %58, %59, !dbg !3573
  %61 = load float, ptr %9, align 4, !dbg !3574
  %62 = load float, ptr %16, align 4, !dbg !3575
  %63 = load float, ptr %3, align 4, !dbg !3576
  %64 = fsub float %62, %63, !dbg !3577
  %65 = fmul float %61, %64, !dbg !3578
  %66 = fsub float %60, %65, !dbg !3579
  %67 = load float, ptr %10, align 4, !dbg !3580
  %68 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !3581
  %69 = load float, ptr %68, align 4, !dbg !3581
  %70 = load float, ptr %11, align 4, !dbg !3582
  %71 = fsub float %69, %70, !dbg !3583
  %72 = fmul float %67, %71, !dbg !3584
  %73 = fsub float %66, %72, !dbg !3585
  %74 = load float, ptr %7, align 4, !dbg !3586
  %75 = fmul float %74, 0x3FC1EB8500000000, !dbg !3587
  %76 = fadd float %75, %73, !dbg !3588
    #dbg_value(float %76, !3515, !DIExpression(), !3525)
    #dbg_value(ptr %3, !3531, !DIExpression(), !3589)
    #dbg_value(ptr %22, !3536, !DIExpression(), !3589)
  %77 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !3591
  %78 = load float, ptr %77, align 4, !dbg !3591
  %79 = fsub float %78, %59, !dbg !3592
  %80 = load float, ptr %22, align 4, !dbg !3593
  %81 = fsub float %80, %63, !dbg !3594
  %82 = fmul float %61, %81, !dbg !3595
  %83 = fsub float %79, %82, !dbg !3596
  %84 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !3597
  %85 = load float, ptr %84, align 4, !dbg !3597
  %86 = fsub float %85, %70, !dbg !3598
  %87 = fmul float %67, %86, !dbg !3599
  %88 = fsub float %83, %87, !dbg !3600
  %89 = fadd float %75, %88, !dbg !3601
  br label %90, !dbg !3568

90:                                               ; preds = %56, %23
  %91 = phi float [ %46, %23 ], [ %80, %56 ]
  %92 = phi float [ %30, %23 ], [ %62, %56 ]
  %93 = phi float [ %42, %23 ], [ %76, %56 ]
  %94 = phi float [ %55, %23 ], [ %89, %56 ], !dbg !3602
    #dbg_value(float %94, !3516, !DIExpression(), !3525)
  %95 = fcmp ult float %93, 0xBF1A36E2E0000000, !dbg !3603
    #dbg_value(i1 %95, !3517, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3525)
    #dbg_value(i1 poison, !3518, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3525)
  br i1 %95, label %96, label %98, !dbg !3604

96:                                               ; preds = %90
    #dbg_value(i32 %15, !3510, !DIExpression(), !3522)
  %97 = fcmp ult float %94, 0xBF1A36E2E0000000, !dbg !3606
  br i1 %97, label %173, label %141, !dbg !3607

98:                                               ; preds = %90
  %99 = bitcast float %92 to i32, !dbg !3568
  %100 = trunc i32 %99 to i8, !dbg !3568
    #dbg_value(i32 %136, !3510, !DIExpression(), !3522)
  %101 = sext i32 %15 to i64, !dbg !3608
  %102 = getelementptr inbounds [3 x float], ptr %0, i64 %101, !dbg !3608
    #dbg_value(ptr %102, !1525, !DIExpression(), !3609)
    #dbg_value(ptr %16, !1526, !DIExpression(), !3609)
    #dbg_value(ptr %102, !1527, !DIExpression(), !3609)
    #dbg_value(ptr %16, !1530, !DIExpression(), !3609)
    #dbg_value(i32 12, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(ptr %16, !1530, !DIExpression(), !3609)
    #dbg_value(ptr %102, !1527, !DIExpression(), !3609)
    #dbg_value(i32 12, !1520, !DIExpression(), !3609)
    #dbg_value(i32 11, !1520, !DIExpression(), !3609)
  %103 = getelementptr inbounds nuw i8, ptr %16, i64 1, !dbg !3611
    #dbg_value(ptr %103, !1530, !DIExpression(), !3609)
  %104 = getelementptr inbounds nuw i8, ptr %102, i64 1, !dbg !3612
    #dbg_value(ptr %104, !1527, !DIExpression(), !3609)
  store i8 %100, ptr %102, align 1, !dbg !3613
    #dbg_value(i32 11, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 11, !1520, !DIExpression(), !3609)
    #dbg_value(i32 10, !1520, !DIExpression(), !3609)
  %105 = getelementptr inbounds nuw i8, ptr %16, i64 2, !dbg !3614
    #dbg_value(ptr %105, !1530, !DIExpression(), !3609)
  %106 = load i8, ptr %103, align 1, !dbg !3615
  %107 = getelementptr inbounds nuw i8, ptr %102, i64 2, !dbg !3616
    #dbg_value(ptr %107, !1527, !DIExpression(), !3609)
  store i8 %106, ptr %104, align 1, !dbg !3617
    #dbg_value(i32 10, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 10, !1520, !DIExpression(), !3609)
    #dbg_value(i32 9, !1520, !DIExpression(), !3609)
  %108 = getelementptr inbounds nuw i8, ptr %16, i64 3, !dbg !3618
    #dbg_value(ptr %108, !1530, !DIExpression(), !3609)
  %109 = load i8, ptr %105, align 1, !dbg !3619
  %110 = getelementptr inbounds nuw i8, ptr %102, i64 3, !dbg !3620
    #dbg_value(ptr %110, !1527, !DIExpression(), !3609)
  store i8 %109, ptr %107, align 1, !dbg !3621
    #dbg_value(i32 9, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 9, !1520, !DIExpression(), !3609)
    #dbg_value(i32 8, !1520, !DIExpression(), !3609)
  %111 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !3622
    #dbg_value(ptr %111, !1530, !DIExpression(), !3609)
  %112 = load i8, ptr %108, align 1, !dbg !3623
  %113 = getelementptr inbounds nuw i8, ptr %102, i64 4, !dbg !3624
    #dbg_value(ptr %113, !1527, !DIExpression(), !3609)
  store i8 %112, ptr %110, align 1, !dbg !3625
    #dbg_value(i32 8, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 8, !1520, !DIExpression(), !3609)
    #dbg_value(i32 7, !1520, !DIExpression(), !3609)
  %114 = getelementptr inbounds nuw i8, ptr %16, i64 5, !dbg !3626
    #dbg_value(ptr %114, !1530, !DIExpression(), !3609)
  %115 = load i8, ptr %111, align 1, !dbg !3627
  %116 = getelementptr inbounds nuw i8, ptr %102, i64 5, !dbg !3628
    #dbg_value(ptr %116, !1527, !DIExpression(), !3609)
  store i8 %115, ptr %113, align 1, !dbg !3629
    #dbg_value(i32 7, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 7, !1520, !DIExpression(), !3609)
    #dbg_value(i32 6, !1520, !DIExpression(), !3609)
  %117 = getelementptr inbounds nuw i8, ptr %16, i64 6, !dbg !3630
    #dbg_value(ptr %117, !1530, !DIExpression(), !3609)
  %118 = load i8, ptr %114, align 1, !dbg !3631
  %119 = getelementptr inbounds nuw i8, ptr %102, i64 6, !dbg !3632
    #dbg_value(ptr %119, !1527, !DIExpression(), !3609)
  store i8 %118, ptr %116, align 1, !dbg !3633
    #dbg_value(i32 6, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 6, !1520, !DIExpression(), !3609)
    #dbg_value(i32 5, !1520, !DIExpression(), !3609)
  %120 = getelementptr inbounds nuw i8, ptr %16, i64 7, !dbg !3634
    #dbg_value(ptr %120, !1530, !DIExpression(), !3609)
  %121 = load i8, ptr %117, align 1, !dbg !3635
  %122 = getelementptr inbounds nuw i8, ptr %102, i64 7, !dbg !3636
    #dbg_value(ptr %122, !1527, !DIExpression(), !3609)
  store i8 %121, ptr %119, align 1, !dbg !3637
    #dbg_value(i32 5, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 5, !1520, !DIExpression(), !3609)
    #dbg_value(i32 4, !1520, !DIExpression(), !3609)
  %123 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !3638
    #dbg_value(ptr %123, !1530, !DIExpression(), !3609)
  %124 = load i8, ptr %120, align 1, !dbg !3639
  %125 = getelementptr inbounds nuw i8, ptr %102, i64 8, !dbg !3640
    #dbg_value(ptr %125, !1527, !DIExpression(), !3609)
  store i8 %124, ptr %122, align 1, !dbg !3641
    #dbg_value(i32 4, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 4, !1520, !DIExpression(), !3609)
    #dbg_value(i32 3, !1520, !DIExpression(), !3609)
  %126 = getelementptr inbounds nuw i8, ptr %16, i64 9, !dbg !3642
    #dbg_value(ptr %126, !1530, !DIExpression(), !3609)
  %127 = load i8, ptr %123, align 1, !dbg !3643
  %128 = getelementptr inbounds nuw i8, ptr %102, i64 9, !dbg !3644
    #dbg_value(ptr %128, !1527, !DIExpression(), !3609)
  store i8 %127, ptr %125, align 1, !dbg !3645
    #dbg_value(i32 3, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 3, !1520, !DIExpression(), !3609)
    #dbg_value(i32 2, !1520, !DIExpression(), !3609)
  %129 = getelementptr inbounds nuw i8, ptr %16, i64 10, !dbg !3646
    #dbg_value(ptr %129, !1530, !DIExpression(), !3609)
  %130 = load i8, ptr %126, align 1, !dbg !3647
  %131 = getelementptr inbounds nuw i8, ptr %102, i64 10, !dbg !3648
    #dbg_value(ptr %131, !1527, !DIExpression(), !3609)
  store i8 %130, ptr %128, align 1, !dbg !3649
    #dbg_value(i32 2, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 2, !1520, !DIExpression(), !3609)
    #dbg_value(i32 1, !1520, !DIExpression(), !3609)
  %132 = getelementptr inbounds nuw i8, ptr %16, i64 11, !dbg !3650
    #dbg_value(ptr %132, !1530, !DIExpression(), !3609)
  %133 = load i8, ptr %129, align 1, !dbg !3651
  %134 = getelementptr inbounds nuw i8, ptr %102, i64 11, !dbg !3652
    #dbg_value(ptr %134, !1527, !DIExpression(), !3609)
  store i8 %133, ptr %131, align 1, !dbg !3653
    #dbg_value(i32 1, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
    #dbg_value(i32 1, !1520, !DIExpression(), !3609)
    #dbg_value(i32 0, !1520, !DIExpression(), !3609)
    #dbg_value(ptr %132, !1530, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3609)
  %135 = load i8, ptr %132, align 1, !dbg !3654
    #dbg_value(ptr %134, !1527, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3609)
  store i8 %135, ptr %134, align 1, !dbg !3655
    #dbg_value(i32 0, !1520, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3609)
  %136 = add nsw i32 %15, 1, !dbg !3656
    #dbg_value(i32 %136, !3510, !DIExpression(), !3522)
  %137 = fcmp ult float %94, 0xBF1A36E2E0000000, !dbg !3657
  br i1 %137, label %138, label %173, !dbg !3658

138:                                              ; preds = %98
  %139 = load float, ptr %16, align 4, !dbg !3659
  %140 = load float, ptr %22, align 4, !dbg !3661
  br label %141, !dbg !3658

141:                                              ; preds = %138, %96
  %142 = phi float [ %91, %96 ], [ %140, %138 ], !dbg !3661
  %143 = phi float [ %92, %96 ], [ %139, %138 ], !dbg !3659
  %144 = phi i32 [ %15, %96 ], [ %136, %138 ]
  %145 = fsub float %93, %94, !dbg !3662
  %146 = fdiv float %93, %145, !dbg !3663
    #dbg_value(float %146, !3664, !DIExpression(), !3671)
    #dbg_value(float 0.000000e+00, !3669, !DIExpression(), !3671)
    #dbg_value(float 1.000000e+00, !3670, !DIExpression(), !3671)
  %147 = fcmp olt float %146, 0.000000e+00, !dbg !3673
  %148 = fcmp ogt float %146, 1.000000e+00, !dbg !3674
  %149 = select i1 %148, float 1.000000e+00, float %146, !dbg !3674
  %150 = select i1 %147, float 0.000000e+00, float %149, !dbg !3674
    #dbg_value(float %150, !3519, !DIExpression(), !3675)
    #dbg_value(i32 0, !3509, !DIExpression(), !3522)
  %151 = sext i32 %144 to i64
  %152 = getelementptr inbounds [3 x float], ptr %0, i64 %151
    #dbg_value(i32 0, !3509, !DIExpression(), !3522)
    #dbg_value(i64 0, !3509, !DIExpression(), !3522)
  %153 = fsub float %142, %143, !dbg !3676
  %154 = fmul float %150, %153, !dbg !3677
  %155 = fadd float %143, %154, !dbg !3678
  store float %155, ptr %152, align 4, !dbg !3679
    #dbg_value(i64 1, !3509, !DIExpression(), !3522)
  %156 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !3659
  %157 = load float, ptr %156, align 4, !dbg !3659
  %158 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !3661
  %159 = load float, ptr %158, align 4, !dbg !3661
  %160 = fsub float %159, %157, !dbg !3676
  %161 = fmul float %150, %160, !dbg !3677
  %162 = fadd float %157, %161, !dbg !3680
  %163 = getelementptr inbounds nuw i8, ptr %152, i64 4, !dbg !3681
  store float %162, ptr %163, align 4, !dbg !3682
    #dbg_value(i64 2, !3509, !DIExpression(), !3522)
  %164 = getelementptr inbounds nuw i8, ptr %16, i64 8, !dbg !3659
  %165 = load float, ptr %164, align 4, !dbg !3659
  %166 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !3661
  %167 = load float, ptr %166, align 4, !dbg !3661
  %168 = fsub float %167, %165, !dbg !3676
  %169 = fmul float %150, %168, !dbg !3677
  %170 = fadd float %165, %169, !dbg !3683
  %171 = getelementptr inbounds nuw i8, ptr %152, i64 8, !dbg !3681
  store float %170, ptr %171, align 4, !dbg !3684
    #dbg_value(i64 3, !3509, !DIExpression(), !3522)
  %172 = add nsw i32 %144, 1, !dbg !3685
    #dbg_value(i32 %172, !3510, !DIExpression(), !3522)
  br label %173, !dbg !3686

173:                                              ; preds = %96, %141, %98
  %174 = phi i32 [ %172, %141 ], [ %136, %98 ], [ %15, %96 ], !dbg !3687
    #dbg_value(i64 %17, !3508, !DIExpression(), !3522)
    #dbg_value(i32 %174, !3510, !DIExpression(), !3522)
  %175 = icmp eq i64 %17, %12, !dbg !3688
  br i1 %175, label %176, label %13, !dbg !3689, !llvm.loop !3690

176:                                              ; preds = %173
  ret i32 %174, !dbg !3693
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #12

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define internal fastcc float @td_dist2(ptr noundef nonnull readonly captures(none) %0, float noundef %1, float noundef %2) unnamed_addr #1 !dbg !3694 {
    #dbg_value(ptr %0, !3698, !DIExpression(), !3705)
    #dbg_value(float %1, !3699, !DIExpression(), !3705)
    #dbg_value(float %2, !3700, !DIExpression(), !3705)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3706
  %5 = load float, ptr %4, align 4, !dbg !3706
  %6 = load float, ptr %0, align 4, !dbg !3707
  %7 = fsub float %5, %6, !dbg !3708
    #dbg_value(float %7, !3701, !DIExpression(), !3705)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3709
  %9 = load float, ptr %8, align 4, !dbg !3709
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3710
  %11 = load float, ptr %10, align 4, !dbg !3710
  %12 = fsub float %9, %11, !dbg !3711
    #dbg_value(float %12, !3702, !DIExpression(), !3705)
  %13 = fmul float %7, %7, !dbg !3712
  %14 = fmul float %12, %12, !dbg !3713
  %15 = fadd float %13, %14, !dbg !3714
    #dbg_value(float %15, !3703, !DIExpression(), !3705)
  %16 = fcmp ogt float %15, 0x3F50624DC0000000, !dbg !3715
  br i1 %16, label %17, label %28, !dbg !3716

17:                                               ; preds = %3
  %18 = fsub float %1, %6, !dbg !3717
  %19 = fmul float %18, %7, !dbg !3718
  %20 = fsub float %2, %11, !dbg !3719
  %21 = fmul float %20, %12, !dbg !3720
  %22 = fadd float %19, %21, !dbg !3721
  %23 = fdiv float %22, %15, !dbg !3722
    #dbg_value(float %23, !3664, !DIExpression(), !3723)
    #dbg_value(float 0.000000e+00, !3669, !DIExpression(), !3723)
    #dbg_value(float 1.000000e+00, !3670, !DIExpression(), !3723)
  %24 = fcmp olt float %23, 0.000000e+00, !dbg !3725
  %25 = fcmp ogt float %23, 1.000000e+00, !dbg !3726
  %26 = select i1 %25, float 1.000000e+00, float %23, !dbg !3726
  %27 = select i1 %24, float 0.000000e+00, float %26, !dbg !3726
  br label %28, !dbg !3727

28:                                               ; preds = %3, %17
  %29 = phi float [ %27, %17 ], [ 0.000000e+00, %3 ], !dbg !3728
    #dbg_value(float %29, !3704, !DIExpression(), !3705)
  %30 = fmul float %7, %29, !dbg !3729
  %31 = fadd float %6, %30, !dbg !3730
  %32 = fsub float %1, %31, !dbg !3731
    #dbg_value(float %32, !3699, !DIExpression(), !3705)
  %33 = fmul float %12, %29, !dbg !3732
  %34 = fadd float %11, %33, !dbg !3733
  %35 = fsub float %2, %34, !dbg !3734
    #dbg_value(float %35, !3700, !DIExpression(), !3705)
  %36 = fmul float %32, %32, !dbg !3735
  %37 = fmul float %35, %35, !dbg !3736
  %38 = fadd float %36, %37, !dbg !3737
  ret float %38, !dbg !3738
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @ts_inside(ptr noundef nonnull readonly captures(none) %0, i32 noundef range(i32 1, -2147483648) %1, float noundef %2, float noundef %3) unnamed_addr #3 !dbg !3739 {
    #dbg_value(ptr %0, !3743, !DIExpression(), !3756)
    #dbg_value(i32 %1, !3744, !DIExpression(), !3756)
    #dbg_value(float %2, !3745, !DIExpression(), !3756)
    #dbg_value(float %3, !3746, !DIExpression(), !3756)
    #dbg_value(i32 0, !3748, !DIExpression(), !3756)
    #dbg_value(i32 0, !3749, !DIExpression(), !3756)
    #dbg_value(float 0.000000e+00, !3750, !DIExpression(), !3756)
    #dbg_value(i32 0, !3747, !DIExpression(), !3756)
  %5 = zext nneg i32 %1 to i64, !dbg !3757
  %6 = icmp eq i32 %1, 1, !dbg !3758
  br i1 %6, label %44, label %7, !dbg !3758

7:                                                ; preds = %4
  %8 = add nsw i64 %5, -2
  br label %9, !dbg !3757

9:                                                ; preds = %7, %9
  %10 = phi i64 [ 0, %7 ], [ %15, %9 ]
  %11 = phi i32 [ 0, %7 ], [ %33, %9 ]
  %12 = phi i32 [ 0, %7 ], [ %35, %9 ]
  %13 = phi float [ 0.000000e+00, %7 ], [ %39, %9 ]
    #dbg_value(i64 %10, !3747, !DIExpression(), !3756)
    #dbg_value(i32 %11, !3748, !DIExpression(), !3756)
    #dbg_value(i32 %12, !3749, !DIExpression(), !3756)
    #dbg_value(float %13, !3750, !DIExpression(), !3756)
  %14 = getelementptr inbounds nuw [3 x float], ptr %0, i64 %10, !dbg !3759
    #dbg_value(ptr %14, !3751, !DIExpression(), !3760)
  %15 = add nuw nsw i64 %10, 1, !dbg !3761
  %16 = shl i64 %15, 32, !dbg !3762
  %17 = ashr exact i64 %16, 32, !dbg !3762
  %18 = getelementptr inbounds [3 x float], ptr %0, i64 %17, !dbg !3762
    #dbg_value(ptr %18, !3754, !DIExpression(), !3760)
  %19 = load float, ptr %18, align 4, !dbg !3763
  %20 = load float, ptr %14, align 4, !dbg !3764
  %21 = fsub float %19, %20, !dbg !3765
  %22 = getelementptr inbounds nuw i8, ptr %14, i64 8, !dbg !3766
  %23 = load float, ptr %22, align 4, !dbg !3766
  %24 = fsub float %3, %23, !dbg !3767
  %25 = fmul float %21, %24, !dbg !3768
  %26 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !3769
  %27 = load float, ptr %26, align 4, !dbg !3769
  %28 = fsub float %27, %23, !dbg !3770
  %29 = fsub float %2, %20, !dbg !3771
  %30 = fmul float %29, %28, !dbg !3772
  %31 = fsub float %25, %30, !dbg !3773
    #dbg_value(float %31, !3755, !DIExpression(), !3760)
  %32 = fcmp ogt float %31, 0x3F1A36E2E0000000, !dbg !3774
  %33 = select i1 %32, i32 1, i32 %11, !dbg !3776
    #dbg_value(i32 %33, !3748, !DIExpression(), !3756)
  %34 = fcmp olt float %31, 0xBF1A36E2E0000000, !dbg !3777
  %35 = select i1 %34, i32 1, i32 %12, !dbg !3779
    #dbg_value(i32 %35, !3749, !DIExpression(), !3756)
  %36 = fmul float %20, %27, !dbg !3780
  %37 = fmul float %19, %23, !dbg !3781
  %38 = fsub float %36, %37, !dbg !3782
  %39 = fadd float %13, %38, !dbg !3783
    #dbg_value(i64 %15, !3747, !DIExpression(), !3756)
    #dbg_value(float %39, !3750, !DIExpression(), !3756)
  %40 = icmp eq i64 %10, %8, !dbg !3784
  br i1 %40, label %41, label %9, !dbg !3785, !llvm.loop !3786

41:                                               ; preds = %9
  %42 = icmp eq i32 %33, 0, !dbg !3789
  %43 = icmp eq i32 %35, 0, !dbg !3789
  br label %44, !dbg !3790

44:                                               ; preds = %4, %41
  %45 = phi i64 [ 0, %4 ], [ %15, %41 ], !dbg !3790
  %46 = phi i1 [ true, %4 ], [ %42, %41 ], !dbg !3790
  %47 = phi i1 [ true, %4 ], [ %43, %41 ], !dbg !3790
  %48 = phi float [ 0.000000e+00, %4 ], [ %39, %41 ], !dbg !3790
    #dbg_value(i64 %45, !3747, !DIExpression(), !3756)
    #dbg_value(i1 %46, !3748, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3756)
    #dbg_value(i1 %47, !3749, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !3756)
    #dbg_value(float %48, !3750, !DIExpression(), !3756)
  %49 = getelementptr inbounds nuw [3 x float], ptr %0, i64 %45, !dbg !3759
    #dbg_value(ptr %49, !3751, !DIExpression(), !3760)
  %50 = add nuw nsw i64 %45, 1, !dbg !3761
  %51 = icmp eq i64 %50, %5, !dbg !3791
  %52 = shl i64 %50, 32, !dbg !3762
  %53 = ashr exact i64 %52, 32, !dbg !3762
  %54 = select i1 %51, i64 0, i64 %53, !dbg !3791
  %55 = getelementptr inbounds [3 x float], ptr %0, i64 %54, !dbg !3762
    #dbg_value(ptr %55, !3754, !DIExpression(), !3760)
  %56 = load float, ptr %55, align 4, !dbg !3763
  %57 = load float, ptr %49, align 4, !dbg !3764
  %58 = getelementptr inbounds nuw i8, ptr %49, i64 8, !dbg !3766
  %59 = load float, ptr %58, align 4, !dbg !3766
  %60 = getelementptr inbounds nuw i8, ptr %55, i64 8, !dbg !3769
  %61 = load float, ptr %60, align 4, !dbg !3769
    #dbg_value(float poison, !3755, !DIExpression(), !3760)
    #dbg_value(i32 poison, !3748, !DIExpression(), !3756)
    #dbg_value(i32 poison, !3749, !DIExpression(), !3756)
    #dbg_value(i64 %50, !3747, !DIExpression(), !3756)
    #dbg_value(float poison, !3750, !DIExpression(), !3756)
  %62 = fmul float %57, %61, !dbg !3780
  %63 = fmul float %56, %59, !dbg !3781
  %64 = fsub float %62, %63, !dbg !3782
  %65 = fadd float %48, %64, !dbg !3792
    #dbg_value(float %65, !3750, !DIExpression(), !3756)
  %66 = fsub float %56, %57, !dbg !3765
  %67 = fsub float %3, %59, !dbg !3767
  %68 = fmul float %66, %67, !dbg !3768
  %69 = fsub float %2, %57, !dbg !3771
  %70 = fsub float %61, %59, !dbg !3770
  %71 = fmul float %69, %70, !dbg !3772
  %72 = fsub float %68, %71, !dbg !3793
    #dbg_value(float %72, !3755, !DIExpression(), !3760)
  %73 = fcmp uge float %72, 0xBF1A36E2E0000000, !dbg !3794
    #dbg_value(i32 poison, !3749, !DIExpression(), !3756)
  %74 = fcmp ule float %72, 0x3F1A36E2E0000000, !dbg !3795
    #dbg_value(i32 poison, !3748, !DIExpression(), !3756)
  %75 = tail call float @Port_fabsf(float noundef %65) #14, !dbg !3790
  %76 = fcmp ogt float %75, 0x3F1A36E2E0000000, !dbg !3796
  %77 = select i1 %74, i1 %46, i1 false, !dbg !3789
  %78 = select i1 %73, i1 %47, i1 false, !dbg !3789
  %79 = select i1 %77, i1 true, i1 %78, !dbg !3789
  %80 = select i1 %76, i1 %79, i1 false, !dbg !3789
  %81 = zext i1 %80 to i32, !dbg !3789
  ret i32 %81, !dbg !3797
}

; Function Attrs: noimplicitfloat
declare !dbg !3798 dso_local float @Port_fabsf(float noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3802 dso_local i32 @Port_TerrainNativeBoxAdmit(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare dso_local i32 @StgCol_SegCb(ptr noundef, ptr noundef) #4

; Function Attrs: noimplicitfloat
declare !dbg !3805 dso_local i32 @Port_TerrainSegmentMaySkip(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3808 dso_local i32 @Port_TerrainPreparedGet(ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3811 dso_local void @Port_TerrainPreparedPut(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3814 dso_local void @Port_TerrainProfCount(i32 noundef) local_unnamed_addr #4

; Function Attrs: noimplicitfloat
declare !dbg !3817 dso_local i32 @Port_TerrainRemeshBox(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #13

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nofree noimplicitfloat nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #12 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #13 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nounwind }
attributes #16 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!108, !109, !110, !111, !112, !113, !114}
!llvm.ident = !{!115}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sTdCollisionMesh", scope: !2, file: !53, line: 31, type: !99, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !50, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/build/gen/src/src/battle/col_a.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !17, !29, !42, !47, !48, !46, !49}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColVec", file: !7, line: 51, baseType: !8)
!7 = !DIFile(filename: "include/battle/col_a.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColVec", file: !7, line: 46, size: 128, align: 128, elements: !9)
!9 = !{!10, !14, !15, !16}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !8, file: !7, line: 47, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!13 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !8, file: !7, line: 48, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !8, file: !7, line: 49, baseType: !11, size: 32, offset: 64)
!16 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !8, file: !7, line: 50, baseType: !11, size: 32, offset: 96)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColPoly", file: !7, line: 88, baseType: !19)
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColPoly", file: !7, line: 84, size: 256, elements: !20)
!20 = !{!21, !24, !28}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !19, file: !7, line: 85, baseType: !22, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !23)
!23 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "vtx", scope: !19, file: !7, line: 86, baseType: !25, size: 96, offset: 32)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 96, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 3)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !19, file: !7, line: 87, baseType: !6, size: 128, align: 128, offset: 128)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColNode", file: !7, line: 81, baseType: !31)
!31 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColNode", file: !7, line: 77, size: 256, elements: !32)
!32 = !{!33, !40, !41}
!33 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !31, file: !7, line: 78, baseType: !34, size: 192)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColBox", file: !7, line: 62, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColBox", file: !7, line: 59, size: 192, elements: !36)
!36 = !{!37, !39}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "min", scope: !35, file: !7, line: 60, baseType: !38, size: 96)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 96, elements: !26)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "max", scope: !35, file: !7, line: 61, baseType: !38, size: 96, offset: 96)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !31, file: !7, line: 79, baseType: !22, size: 32, offset: 192)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !31, file: !7, line: 80, baseType: !22, size: 32, offset: 224)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DISubroutineType(types: !44)
!44 = !{!22, !45, !46}
!45 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!47 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !47)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!50 = !{!0, !51, !54, !57, !86, !89, !92, !94, !97}
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "sTdCollisionPoly", scope: !2, file: !53, line: 32, type: !18, isLocal: true, isDefinition: true)
!53 = !DIFile(filename: "/src/port/build/gen/src/src/battle/col_a.c", directory: "")
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "sTdCollisionVertices", scope: !2, file: !53, line: 33, type: !56, isLocal: true, isDefinition: true)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 384, align: 128, elements: !26)
!57 = !DIGlobalVariableExpression(var: !58, expr: !DIExpression())
!58 = distinct !DIGlobalVariable(name: "sTdCollisionState", scope: !2, file: !53, line: 34, type: !59, isLocal: true, isDefinition: true)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdState", file: !60, line: 27, baseType: !61)
!60 = !DIFile(filename: "port/include/mod_terrain_dynamic.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!61 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !60, line: 27, size: 24704, elements: !62)
!62 = !{!63, !64, !65, !66, !67}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !61, file: !60, line: 27, baseType: !23, size: 32)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !61, file: !60, line: 27, baseType: !23, size: 32, offset: 32)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "serial", scope: !61, file: !60, line: 27, baseType: !23, size: 32, offset: 64)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !61, file: !60, line: 27, baseType: !23, size: 32, offset: 96)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "scars", scope: !61, file: !60, line: 27, baseType: !68, size: 24576, offset: 128)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !69, size: 24576, elements: !84)
!69 = !DIDerivedType(tag: DW_TAG_typedef, name: "TdScar", file: !60, line: 26, baseType: !70)
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !60, line: 26, size: 384, elements: !71)
!71 = !{!72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "ax", scope: !70, file: !60, line: 26, baseType: !13, size: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "ay", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "az", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "bx", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 96)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "bz", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 128)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 160)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "depth", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 192)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "sx", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 224)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "sz", scope: !70, file: !60, line: 26, baseType: !13, size: 32, offset: 256)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !70, file: !60, line: 26, baseType: !23, size: 32, offset: 288)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !70, file: !60, line: 26, baseType: !23, size: 32, offset: 320)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "fx", scope: !70, file: !60, line: 26, baseType: !23, size: 32, offset: 352)
!84 = !{!85}
!85 = !DISubrange(count: 64)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(name: "sTdCollisionCb", scope: !2, file: !53, line: 35, type: !88, isLocal: true, isDefinition: true)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColMeshCb", file: !7, line: 106, baseType: !42)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "sTdCollisionCtx", scope: !2, file: !53, line: 36, type: !91, isLocal: true, isDefinition: true)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!92 = !DIGlobalVariableExpression(var: !93, expr: !DIExpression())
!93 = distinct !DIGlobalVariable(name: "sTdCollisionHit", scope: !2, file: !53, line: 37, type: !23, isLocal: true, isDefinition: true)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(name: "sTdQueryBox", scope: !2, file: !53, line: 38, type: !96, isLocal: true, isDefinition: true)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(name: "gPortTerrainStaticWalk", scope: !2, file: !53, line: 40, type: !23, isLocal: false, isDefinition: true)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColMesh", file: !7, line: 98, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColMesh", file: !7, line: 91, size: 192, elements: !101)
!101 = !{!102, !103, !104, !105, !106, !107}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "nodeCount", scope: !100, file: !7, line: 92, baseType: !22, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !100, file: !7, line: 93, baseType: !22, size: 32, offset: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !100, file: !7, line: 94, baseType: !22, size: 32, offset: 64)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "nodeOfs", scope: !100, file: !7, line: 95, baseType: !22, size: 32, offset: 96)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "polyOfs", scope: !100, file: !7, line: 96, baseType: !22, size: 32, offset: 128)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "vtxOfs", scope: !100, file: !7, line: 97, baseType: !22, size: 32, offset: 160)
!108 = !{i32 7, !"Dwarf Version", i32 4}
!109 = !{i32 2, !"Debug Info Version", i32 3}
!110 = !{i32 1, !"wchar_size", i32 2}
!111 = !{i32 8, !"PIC Level", i32 2}
!112 = !{i32 7, !"uwtable", i32 2}
!113 = !{i32 1, !"MaxTLSAlign", i32 65536}
!114 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!115 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!116 = distinct !DISubprogram(name: "ColBox_SetCenterHalf", scope: !53, file: !53, line: 52, type: !117, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !121, keyInstructions: true)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !119, !120, !120}
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!121 = !{!122, !123, !124}
!122 = !DILocalVariable(name: "box", arg: 1, scope: !116, file: !53, line: 52, type: !119)
!123 = !DILocalVariable(name: "center", arg: 2, scope: !116, file: !53, line: 52, type: !120)
!124 = !DILocalVariable(name: "half", arg: 3, scope: !116, file: !53, line: 52, type: !120)
!125 = !DILocation(line: 0, scope: !116)
!126 = !DILocation(line: 53, column: 27, scope: !116)
!127 = !DILocation(line: 53, column: 37, scope: !116)
!128 = !DILocation(line: 53, column: 29, scope: !116, atomGroup: 1, atomRank: 2)
!129 = !DILocation(line: 53, column: 17, scope: !116, atomGroup: 1, atomRank: 1)
!130 = !DILocation(line: 54, column: 27, scope: !116)
!131 = !DILocation(line: 54, column: 37, scope: !116)
!132 = !DILocation(line: 54, column: 29, scope: !116, atomGroup: 2, atomRank: 2)
!133 = !DILocation(line: 54, column: 5, scope: !116)
!134 = !DILocation(line: 54, column: 17, scope: !116, atomGroup: 2, atomRank: 1)
!135 = !DILocation(line: 55, column: 27, scope: !116)
!136 = !DILocation(line: 55, column: 37, scope: !116)
!137 = !DILocation(line: 55, column: 29, scope: !116, atomGroup: 3, atomRank: 2)
!138 = !DILocation(line: 55, column: 5, scope: !116)
!139 = !DILocation(line: 55, column: 17, scope: !116, atomGroup: 3, atomRank: 1)
!140 = !DILocation(line: 56, column: 27, scope: !116)
!141 = !DILocation(line: 56, column: 37, scope: !116)
!142 = !DILocation(line: 56, column: 29, scope: !116, atomGroup: 4, atomRank: 2)
!143 = !DILocation(line: 56, column: 10, scope: !116)
!144 = !DILocation(line: 56, column: 17, scope: !116, atomGroup: 4, atomRank: 1)
!145 = !DILocation(line: 57, column: 27, scope: !116)
!146 = !DILocation(line: 57, column: 37, scope: !116)
!147 = !DILocation(line: 57, column: 29, scope: !116, atomGroup: 5, atomRank: 2)
!148 = !DILocation(line: 57, column: 5, scope: !116)
!149 = !DILocation(line: 57, column: 17, scope: !116, atomGroup: 5, atomRank: 1)
!150 = !DILocation(line: 58, column: 27, scope: !116)
!151 = !DILocation(line: 58, column: 37, scope: !116)
!152 = !DILocation(line: 58, column: 29, scope: !116, atomGroup: 6, atomRank: 2)
!153 = !DILocation(line: 58, column: 5, scope: !116)
!154 = !DILocation(line: 58, column: 17, scope: !116, atomGroup: 6, atomRank: 1)
!155 = !DILocation(line: 59, column: 1, scope: !116, atomGroup: 7, atomRank: 1)
!156 = distinct !DISubprogram(name: "ColBox_AddPoint", scope: !53, file: !53, line: 62, type: !157, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !159, keyInstructions: true)
!157 = !DISubroutineType(types: !158)
!158 = !{null, !119, !120}
!159 = !{!160, !161}
!160 = !DILocalVariable(name: "box", arg: 1, scope: !156, file: !53, line: 62, type: !119)
!161 = !DILocalVariable(name: "pt", arg: 2, scope: !156, file: !53, line: 62, type: !120)
!162 = !DILocation(line: 0, scope: !156)
!163 = !DILocation(line: 63, column: 13, scope: !164)
!164 = distinct !DILexicalBlock(scope: !156, file: !53, line: 63, column: 9)
!165 = !DILocation(line: 63, column: 17, scope: !164)
!166 = !DILocation(line: 63, column: 15, scope: !164, atomGroup: 1, atomRank: 2)
!167 = !DILocation(line: 63, column: 15, scope: !164, atomGroup: 1, atomRank: 1)
!168 = !DILocation(line: 64, column: 21, scope: !169, atomGroup: 2, atomRank: 1)
!169 = distinct !DILexicalBlock(scope: !164, file: !53, line: 63, column: 30)
!170 = !DILocation(line: 66, column: 27, scope: !171)
!171 = distinct !DILexicalBlock(scope: !156, file: !53, line: 66, column: 9)
!172 = !DILocation(line: 65, column: 5, scope: !169)
!173 = !DILocation(line: 66, column: 14, scope: !171)
!174 = !DILocation(line: 66, column: 9, scope: !171)
!175 = !DILocation(line: 66, column: 21, scope: !171, atomGroup: 3, atomRank: 2)
!176 = !DILocation(line: 66, column: 21, scope: !171, atomGroup: 3, atomRank: 1)
!177 = !DILocation(line: 67, column: 21, scope: !178, atomGroup: 4, atomRank: 1)
!178 = distinct !DILexicalBlock(scope: !171, file: !53, line: 66, column: 30)
!179 = !DILocation(line: 68, column: 5, scope: !178)
!180 = !DILocation(line: 69, column: 13, scope: !181)
!181 = distinct !DILexicalBlock(scope: !156, file: !53, line: 69, column: 9)
!182 = !DILocation(line: 69, column: 17, scope: !181)
!183 = !DILocation(line: 69, column: 15, scope: !181, atomGroup: 5, atomRank: 2)
!184 = !DILocation(line: 69, column: 15, scope: !181, atomGroup: 5, atomRank: 1)
!185 = !DILocation(line: 70, column: 21, scope: !186, atomGroup: 6, atomRank: 1)
!186 = distinct !DILexicalBlock(scope: !181, file: !53, line: 69, column: 30)
!187 = !DILocation(line: 72, column: 27, scope: !188)
!188 = distinct !DILexicalBlock(scope: !156, file: !53, line: 72, column: 9)
!189 = !DILocation(line: 71, column: 5, scope: !186)
!190 = !DILocation(line: 72, column: 9, scope: !188)
!191 = !DILocation(line: 72, column: 21, scope: !188, atomGroup: 7, atomRank: 2)
!192 = !DILocation(line: 72, column: 21, scope: !188, atomGroup: 7, atomRank: 1)
!193 = !DILocation(line: 73, column: 21, scope: !194, atomGroup: 8, atomRank: 1)
!194 = distinct !DILexicalBlock(scope: !188, file: !53, line: 72, column: 30)
!195 = !DILocation(line: 74, column: 5, scope: !194)
!196 = !DILocation(line: 75, column: 13, scope: !197)
!197 = distinct !DILexicalBlock(scope: !156, file: !53, line: 75, column: 9)
!198 = !DILocation(line: 75, column: 17, scope: !197)
!199 = !DILocation(line: 75, column: 15, scope: !197, atomGroup: 9, atomRank: 2)
!200 = !DILocation(line: 75, column: 15, scope: !197, atomGroup: 9, atomRank: 1)
!201 = !DILocation(line: 76, column: 21, scope: !202, atomGroup: 10, atomRank: 1)
!202 = distinct !DILexicalBlock(scope: !197, file: !53, line: 75, column: 30)
!203 = !DILocation(line: 78, column: 27, scope: !204)
!204 = distinct !DILexicalBlock(scope: !156, file: !53, line: 78, column: 9)
!205 = !DILocation(line: 77, column: 5, scope: !202)
!206 = !DILocation(line: 78, column: 9, scope: !204)
!207 = !DILocation(line: 78, column: 21, scope: !204, atomGroup: 11, atomRank: 2)
!208 = !DILocation(line: 78, column: 21, scope: !204, atomGroup: 11, atomRank: 1)
!209 = !DILocation(line: 79, column: 21, scope: !210, atomGroup: 12, atomRank: 1)
!210 = distinct !DILexicalBlock(scope: !204, file: !53, line: 78, column: 30)
!211 = !DILocation(line: 80, column: 5, scope: !210)
!212 = !DILocation(line: 81, column: 9, scope: !156)
!213 = !DILocation(line: 81, column: 11, scope: !156, atomGroup: 13, atomRank: 1)
!214 = !DILocation(line: 82, column: 1, scope: !156, atomGroup: 14, atomRank: 1)
!215 = distinct !DISubprogram(name: "ColBox_AddPointKeepW", scope: !53, file: !53, line: 85, type: !157, scopeLine: 85, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !216, keyInstructions: true)
!216 = !{!217, !218}
!217 = !DILocalVariable(name: "box", arg: 1, scope: !215, file: !53, line: 85, type: !119)
!218 = !DILocalVariable(name: "pt", arg: 2, scope: !215, file: !53, line: 85, type: !120)
!219 = !DILocation(line: 0, scope: !215)
!220 = !DILocation(line: 86, column: 13, scope: !221)
!221 = distinct !DILexicalBlock(scope: !215, file: !53, line: 86, column: 9)
!222 = !DILocation(line: 86, column: 17, scope: !221)
!223 = !DILocation(line: 86, column: 15, scope: !221, atomGroup: 1, atomRank: 2)
!224 = !DILocation(line: 86, column: 15, scope: !221, atomGroup: 1, atomRank: 1)
!225 = !DILocation(line: 87, column: 21, scope: !226, atomGroup: 2, atomRank: 1)
!226 = distinct !DILexicalBlock(scope: !221, file: !53, line: 86, column: 30)
!227 = !DILocation(line: 89, column: 27, scope: !228)
!228 = distinct !DILexicalBlock(scope: !215, file: !53, line: 89, column: 9)
!229 = !DILocation(line: 88, column: 5, scope: !226)
!230 = !DILocation(line: 89, column: 14, scope: !228)
!231 = !DILocation(line: 89, column: 9, scope: !228)
!232 = !DILocation(line: 89, column: 21, scope: !228, atomGroup: 3, atomRank: 2)
!233 = !DILocation(line: 89, column: 21, scope: !228, atomGroup: 3, atomRank: 1)
!234 = !DILocation(line: 90, column: 21, scope: !235, atomGroup: 4, atomRank: 1)
!235 = distinct !DILexicalBlock(scope: !228, file: !53, line: 89, column: 30)
!236 = !DILocation(line: 91, column: 5, scope: !235)
!237 = !DILocation(line: 92, column: 13, scope: !238)
!238 = distinct !DILexicalBlock(scope: !215, file: !53, line: 92, column: 9)
!239 = !DILocation(line: 92, column: 17, scope: !238)
!240 = !DILocation(line: 92, column: 15, scope: !238, atomGroup: 5, atomRank: 2)
!241 = !DILocation(line: 92, column: 15, scope: !238, atomGroup: 5, atomRank: 1)
!242 = !DILocation(line: 93, column: 21, scope: !243, atomGroup: 6, atomRank: 1)
!243 = distinct !DILexicalBlock(scope: !238, file: !53, line: 92, column: 30)
!244 = !DILocation(line: 95, column: 27, scope: !245)
!245 = distinct !DILexicalBlock(scope: !215, file: !53, line: 95, column: 9)
!246 = !DILocation(line: 94, column: 5, scope: !243)
!247 = !DILocation(line: 95, column: 9, scope: !245)
!248 = !DILocation(line: 95, column: 21, scope: !245, atomGroup: 7, atomRank: 2)
!249 = !DILocation(line: 95, column: 21, scope: !245, atomGroup: 7, atomRank: 1)
!250 = !DILocation(line: 96, column: 21, scope: !251, atomGroup: 8, atomRank: 1)
!251 = distinct !DILexicalBlock(scope: !245, file: !53, line: 95, column: 30)
!252 = !DILocation(line: 97, column: 5, scope: !251)
!253 = !DILocation(line: 98, column: 13, scope: !254)
!254 = distinct !DILexicalBlock(scope: !215, file: !53, line: 98, column: 9)
!255 = !DILocation(line: 98, column: 17, scope: !254)
!256 = !DILocation(line: 98, column: 15, scope: !254, atomGroup: 9, atomRank: 2)
!257 = !DILocation(line: 98, column: 15, scope: !254, atomGroup: 9, atomRank: 1)
!258 = !DILocation(line: 99, column: 21, scope: !259, atomGroup: 10, atomRank: 1)
!259 = distinct !DILexicalBlock(scope: !254, file: !53, line: 98, column: 30)
!260 = !DILocation(line: 101, column: 27, scope: !261)
!261 = distinct !DILexicalBlock(scope: !215, file: !53, line: 101, column: 9)
!262 = !DILocation(line: 100, column: 5, scope: !259)
!263 = !DILocation(line: 101, column: 9, scope: !261)
!264 = !DILocation(line: 101, column: 21, scope: !261, atomGroup: 11, atomRank: 2)
!265 = !DILocation(line: 101, column: 21, scope: !261, atomGroup: 11, atomRank: 1)
!266 = !DILocation(line: 102, column: 21, scope: !267, atomGroup: 12, atomRank: 1)
!267 = distinct !DILexicalBlock(scope: !261, file: !53, line: 101, column: 30)
!268 = !DILocation(line: 103, column: 5, scope: !267)
!269 = !DILocation(line: 104, column: 1, scope: !215, atomGroup: 13, atomRank: 1)
!270 = distinct !DISubprogram(name: "ColBox_GetCenter", scope: !53, file: !53, line: 107, type: !157, scopeLine: 107, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !271, keyInstructions: true)
!271 = !{!272, !273}
!272 = !DILocalVariable(name: "box", arg: 1, scope: !270, file: !53, line: 107, type: !119)
!273 = !DILocalVariable(name: "out", arg: 2, scope: !270, file: !53, line: 107, type: !120)
!274 = !DILocation(line: 0, scope: !270)
!275 = !DILocation(line: 108, column: 20, scope: !270)
!276 = !DILocation(line: 108, column: 15, scope: !270)
!277 = !DILocation(line: 108, column: 29, scope: !270)
!278 = !DILocation(line: 108, column: 27, scope: !270)
!279 = !DILocation(line: 108, column: 42, scope: !270, atomGroup: 1, atomRank: 2)
!280 = !DILocation(line: 108, column: 12, scope: !270, atomGroup: 1, atomRank: 1)
!281 = !DILocation(line: 109, column: 15, scope: !270)
!282 = !DILocation(line: 109, column: 29, scope: !270)
!283 = !DILocation(line: 109, column: 27, scope: !270)
!284 = !DILocation(line: 109, column: 42, scope: !270, atomGroup: 2, atomRank: 2)
!285 = !DILocation(line: 109, column: 10, scope: !270)
!286 = !DILocation(line: 109, column: 12, scope: !270, atomGroup: 2, atomRank: 1)
!287 = !DILocation(line: 110, column: 15, scope: !270)
!288 = !DILocation(line: 110, column: 29, scope: !270)
!289 = !DILocation(line: 110, column: 27, scope: !270)
!290 = !DILocation(line: 110, column: 42, scope: !270, atomGroup: 3, atomRank: 2)
!291 = !DILocation(line: 110, column: 10, scope: !270)
!292 = !DILocation(line: 110, column: 12, scope: !270, atomGroup: 3, atomRank: 1)
!293 = !DILocation(line: 111, column: 10, scope: !270)
!294 = !DILocation(line: 111, column: 12, scope: !270, atomGroup: 4, atomRank: 1)
!295 = !DILocation(line: 112, column: 1, scope: !270, atomGroup: 5, atomRank: 1)
!296 = distinct !DISubprogram(name: "ColBox_GetHalf", scope: !53, file: !53, line: 115, type: !157, scopeLine: 115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !297, keyInstructions: true)
!297 = !{!298, !299}
!298 = !DILocalVariable(name: "box", arg: 1, scope: !296, file: !53, line: 115, type: !119)
!299 = !DILocalVariable(name: "out", arg: 2, scope: !296, file: !53, line: 115, type: !120)
!300 = !DILocation(line: 0, scope: !296)
!301 = !DILocation(line: 116, column: 20, scope: !296)
!302 = !DILocation(line: 116, column: 15, scope: !296)
!303 = !DILocation(line: 116, column: 29, scope: !296)
!304 = !DILocation(line: 116, column: 27, scope: !296)
!305 = !DILocation(line: 116, column: 42, scope: !296, atomGroup: 1, atomRank: 2)
!306 = !DILocation(line: 116, column: 12, scope: !296, atomGroup: 1, atomRank: 1)
!307 = !DILocation(line: 117, column: 15, scope: !296)
!308 = !DILocation(line: 117, column: 29, scope: !296)
!309 = !DILocation(line: 117, column: 27, scope: !296)
!310 = !DILocation(line: 117, column: 42, scope: !296, atomGroup: 2, atomRank: 2)
!311 = !DILocation(line: 117, column: 10, scope: !296)
!312 = !DILocation(line: 117, column: 12, scope: !296, atomGroup: 2, atomRank: 1)
!313 = !DILocation(line: 118, column: 15, scope: !296)
!314 = !DILocation(line: 118, column: 29, scope: !296)
!315 = !DILocation(line: 118, column: 27, scope: !296)
!316 = !DILocation(line: 118, column: 42, scope: !296, atomGroup: 3, atomRank: 2)
!317 = !DILocation(line: 118, column: 10, scope: !296)
!318 = !DILocation(line: 118, column: 12, scope: !296, atomGroup: 3, atomRank: 1)
!319 = !DILocation(line: 119, column: 10, scope: !296)
!320 = !DILocation(line: 119, column: 12, scope: !296, atomGroup: 4, atomRank: 1)
!321 = !DILocation(line: 120, column: 1, scope: !296, atomGroup: 5, atomRank: 1)
!322 = distinct !DISubprogram(name: "ColBox_GetSize", scope: !53, file: !53, line: 123, type: !157, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !323, keyInstructions: true)
!323 = !{!324, !325}
!324 = !DILocalVariable(name: "box", arg: 1, scope: !322, file: !53, line: 123, type: !119)
!325 = !DILocalVariable(name: "out", arg: 2, scope: !322, file: !53, line: 123, type: !120)
!326 = !DILocation(line: 0, scope: !322)
!327 = !DILocation(line: 124, column: 19, scope: !322)
!328 = !DILocation(line: 124, column: 14, scope: !322)
!329 = !DILocation(line: 124, column: 28, scope: !322)
!330 = !DILocation(line: 124, column: 26, scope: !322, atomGroup: 1, atomRank: 2)
!331 = !DILocation(line: 124, column: 12, scope: !322, atomGroup: 1, atomRank: 1)
!332 = !DILocation(line: 125, column: 14, scope: !322)
!333 = !DILocation(line: 125, column: 28, scope: !322)
!334 = !DILocation(line: 125, column: 26, scope: !322, atomGroup: 2, atomRank: 2)
!335 = !DILocation(line: 125, column: 10, scope: !322)
!336 = !DILocation(line: 125, column: 12, scope: !322, atomGroup: 2, atomRank: 1)
!337 = !DILocation(line: 126, column: 14, scope: !322)
!338 = !DILocation(line: 126, column: 28, scope: !322)
!339 = !DILocation(line: 126, column: 26, scope: !322, atomGroup: 3, atomRank: 2)
!340 = !DILocation(line: 126, column: 10, scope: !322)
!341 = !DILocation(line: 126, column: 12, scope: !322, atomGroup: 3, atomRank: 1)
!342 = !DILocation(line: 127, column: 10, scope: !322)
!343 = !DILocation(line: 127, column: 12, scope: !322, atomGroup: 4, atomRank: 1)
!344 = !DILocation(line: 128, column: 1, scope: !322, atomGroup: 5, atomRank: 1)
!345 = distinct !DISubprogram(name: "ColBox_HasVolume", scope: !53, file: !53, line: 131, type: !346, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !348, keyInstructions: true)
!346 = !DISubroutineType(types: !347)
!347 = !{!22, !119}
!348 = !{!349}
!349 = !DILocalVariable(name: "box", arg: 1, scope: !345, file: !53, line: 131, type: !119)
!350 = !DILocation(line: 0, scope: !345)
!351 = !DILocation(line: 132, column: 14, scope: !352)
!352 = distinct !DILexicalBlock(scope: !345, file: !53, line: 132, column: 9)
!353 = !DILocation(line: 132, column: 9, scope: !352)
!354 = !DILocation(line: 132, column: 23, scope: !352)
!355 = !DILocation(line: 132, column: 35, scope: !352)
!356 = !DILocation(line: 132, column: 21, scope: !352, atomGroup: 1, atomRank: 2)
!357 = !DILocation(line: 132, column: 51, scope: !352, atomGroup: 1, atomRank: 1)
!358 = !DILocation(line: 132, column: 54, scope: !352)
!359 = !DILocation(line: 132, column: 68, scope: !352)
!360 = !DILocation(line: 132, column: 80, scope: !352)
!361 = !DILocation(line: 132, column: 66, scope: !352, atomGroup: 2, atomRank: 2)
!362 = !DILocation(line: 132, column: 96, scope: !352, atomGroup: 2, atomRank: 1)
!363 = !DILocation(line: 133, column: 9, scope: !352)
!364 = !DILocation(line: 133, column: 23, scope: !352)
!365 = !DILocation(line: 133, column: 35, scope: !352)
!366 = !DILocation(line: 133, column: 21, scope: !352, atomGroup: 3, atomRank: 2)
!367 = !DILocation(line: 132, column: 96, scope: !352, atomGroup: 3, atomRank: 1)
!368 = !DILocation(line: 136, column: 5, scope: !345, atomGroup: 5, atomRank: 1)
!369 = !DILocation(line: 137, column: 1, scope: !345, atomGroup: 6, atomRank: 1)
!370 = distinct !DISubprogram(name: "ColBox_ContainsPoint", scope: !53, file: !53, line: 140, type: !371, scopeLine: 140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !373, keyInstructions: true)
!371 = !DISubroutineType(types: !372)
!372 = !{!22, !119, !120}
!373 = !{!374, !375, !376}
!374 = !DILocalVariable(name: "box", arg: 1, scope: !370, file: !53, line: 140, type: !119)
!375 = !DILocalVariable(name: "pt", arg: 2, scope: !370, file: !53, line: 140, type: !120)
!376 = !DILocalVariable(name: "ret", scope: !370, file: !53, line: 141, type: !22)
!377 = !DILocation(line: 0, scope: !370)
!378 = !DILocation(line: 143, column: 16, scope: !379)
!379 = distinct !DILexicalBlock(scope: !370, file: !53, line: 143, column: 9)
!380 = !DILocation(line: 143, column: 11, scope: !379)
!381 = !DILocation(line: 143, column: 29, scope: !379)
!382 = !DILocation(line: 143, column: 23, scope: !379, atomGroup: 2, atomRank: 2)
!383 = !DILocation(line: 143, column: 32, scope: !379, atomGroup: 2, atomRank: 1)
!384 = !DILocation(line: 143, column: 45, scope: !379)
!385 = !DILocation(line: 143, column: 43, scope: !379, atomGroup: 3, atomRank: 2)
!386 = !DILocation(line: 143, column: 58, scope: !379, atomGroup: 3, atomRank: 1)
!387 = !DILocation(line: 143, column: 63, scope: !379)
!388 = !DILocation(line: 143, column: 81, scope: !379)
!389 = !DILocation(line: 143, column: 75, scope: !379, atomGroup: 4, atomRank: 2)
!390 = !DILocation(line: 143, column: 84, scope: !379, atomGroup: 4, atomRank: 1)
!391 = !DILocation(line: 143, column: 97, scope: !379)
!392 = !DILocation(line: 143, column: 95, scope: !379, atomGroup: 5, atomRank: 2)
!393 = !DILocation(line: 143, column: 110, scope: !379, atomGroup: 5, atomRank: 1)
!394 = !DILocation(line: 144, column: 11, scope: !379)
!395 = !DILocation(line: 144, column: 29, scope: !379)
!396 = !DILocation(line: 144, column: 23, scope: !379, atomGroup: 6, atomRank: 2)
!397 = !DILocation(line: 144, column: 32, scope: !379, atomGroup: 6, atomRank: 1)
!398 = !DILocation(line: 144, column: 45, scope: !379)
!399 = !DILocation(line: 144, column: 43, scope: !379, atomGroup: 7, atomRank: 2)
!400 = !DILocation(line: 144, column: 32, scope: !379, atomGroup: 7, atomRank: 1)
!401 = !DILocation(line: 146, column: 5, scope: !402)
!402 = distinct !DILexicalBlock(scope: !379, file: !53, line: 144, column: 59)
!403 = !DILocation(line: 147, column: 5, scope: !370, atomGroup: 10, atomRank: 1)
!404 = distinct !DISubprogram(name: "ColNode_IsLeaf", scope: !53, file: !53, line: 151, type: !405, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !407, keyInstructions: true)
!405 = !DISubroutineType(types: !406)
!406 = !{!22, !45}
!407 = !{!408}
!408 = !DILocalVariable(name: "node", arg: 1, scope: !404, file: !53, line: 151, type: !45)
!409 = !DILocation(line: 0, scope: !404)
!410 = !DILocation(line: 152, column: 18, scope: !404)
!411 = !DILocation(line: 152, column: 24, scope: !404, atomGroup: 1, atomRank: 3)
!412 = !DILocation(line: 152, column: 24, scope: !404, atomGroup: 1, atomRank: 2)
!413 = !DILocation(line: 152, column: 5, scope: !404, atomGroup: 1, atomRank: 1)
!414 = distinct !DISubprogram(name: "ColNode_IsEmptyLeaf", scope: !53, file: !53, line: 156, type: !405, scopeLine: 156, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !415, keyInstructions: true)
!415 = !{!416, !417}
!416 = !DILocalVariable(name: "node", arg: 1, scope: !414, file: !53, line: 156, type: !45)
!417 = !DILocalVariable(name: "ret", scope: !414, file: !53, line: 157, type: !22)
!418 = !DILocation(line: 0, scope: !414)
!419 = !DILocation(line: 159, column: 15, scope: !420)
!420 = distinct !DILexicalBlock(scope: !414, file: !53, line: 159, column: 9)
!421 = !DILocation(line: 159, column: 21, scope: !420, atomGroup: 2, atomRank: 2)
!422 = !DILocation(line: 159, column: 21, scope: !420, atomGroup: 2, atomRank: 1)
!423 = !DILocation(line: 160, column: 21, scope: !424)
!424 = distinct !DILexicalBlock(scope: !420, file: !53, line: 159, column: 28)
!425 = !DILocation(line: 160, column: 26, scope: !424, atomGroup: 3, atomRank: 3)
!426 = !DILocation(line: 160, column: 26, scope: !424, atomGroup: 3, atomRank: 2)
!427 = !DILocation(line: 161, column: 5, scope: !424)
!428 = !DILocation(line: 162, column: 5, scope: !414, atomGroup: 5, atomRank: 1)
!429 = distinct !DISubprogram(name: "ColMesh_GetPolyVerts", scope: !53, file: !53, line: 166, type: !430, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !434, keyInstructions: true)
!430 = !DISubroutineType(types: !431)
!431 = !{null, !432, !433, !120, !120, !120}
!432 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!434 = !{!435, !436, !437, !438, !439, !440}
!435 = !DILocalVariable(name: "mesh", arg: 1, scope: !429, file: !53, line: 166, type: !432)
!436 = !DILocalVariable(name: "poly", arg: 2, scope: !429, file: !53, line: 166, type: !433)
!437 = !DILocalVariable(name: "v0", arg: 3, scope: !429, file: !53, line: 166, type: !120)
!438 = !DILocalVariable(name: "v1", arg: 4, scope: !429, file: !53, line: 166, type: !120)
!439 = !DILocalVariable(name: "v2", arg: 5, scope: !429, file: !53, line: 166, type: !120)
!440 = !DILocalVariable(name: "vtx", scope: !429, file: !53, line: 170, type: !5)
!441 = !DILocation(line: 0, scope: !429)
!442 = !DILocation(line: 168, column: 12, scope: !443, atomGroup: 1, atomRank: 2)
!443 = distinct !DILexicalBlock(scope: !429, file: !53, line: 168, column: 8)
!444 = !DILocation(line: 168, column: 12, scope: !443, atomGroup: 1, atomRank: 1)
!445 = !DILocation(line: 168, column: 33, scope: !446)
!446 = distinct !DILexicalBlock(scope: !443, file: !53, line: 168, column: 32)
!447 = !DILocation(line: 168, column: 68, scope: !446)
!448 = !DILocation(line: 168, column: 142, scope: !446, atomGroup: 2, atomRank: 1)
!449 = !DILocation(line: 170, column: 62, scope: !429)
!450 = !DILocation(line: 170, column: 83, scope: !429)
!451 = !DILocation(line: 170, column: 75, scope: !429, atomGroup: 3, atomRank: 2)
!452 = !DILocation(line: 172, column: 30, scope: !429)
!453 = !DILocation(line: 172, column: 24, scope: !429)
!454 = !DILocation(line: 172, column: 20, scope: !429)
!455 = !DILocation(line: 172, column: 19, scope: !429)
!456 = !DILocation(line: 172, column: 5, scope: !429)
!457 = !DILocation(line: 173, column: 24, scope: !429)
!458 = !DILocation(line: 173, column: 20, scope: !429)
!459 = !DILocation(line: 173, column: 19, scope: !429)
!460 = !DILocation(line: 173, column: 5, scope: !429)
!461 = !DILocation(line: 174, column: 24, scope: !429)
!462 = !DILocation(line: 174, column: 20, scope: !429)
!463 = !DILocation(line: 174, column: 19, scope: !429)
!464 = !DILocation(line: 175, column: 1, scope: !429)
!465 = !DILocation(line: 175, column: 1, scope: !429, atomGroup: 4, atomRank: 1)
!466 = !DISubprogram(name: "Vec4_Copy", scope: !53, file: !53, line: 42, type: !467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!467 = !DISubroutineType(types: !468)
!468 = !{null, !120, !120}
!469 = distinct !DISubprogram(name: "ColMesh_GetPoly", scope: !53, file: !53, line: 178, type: !470, scopeLine: 178, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !472, keyInstructions: true)
!470 = !DISubroutineType(types: !471)
!471 = !{!433, !432, !22}
!472 = !{!473, !474, !475}
!473 = !DILocalVariable(name: "mesh", arg: 1, scope: !469, file: !53, line: 178, type: !432)
!474 = !DILocalVariable(name: "idx", arg: 2, scope: !469, file: !53, line: 178, type: !22)
!475 = !DILocalVariable(name: "polys", scope: !469, file: !53, line: 179, type: !17)
!476 = !DILocation(line: 0, scope: !469)
!477 = !DILocation(line: 182, column: 12, scope: !478, atomGroup: 1, atomRank: 2)
!478 = distinct !DILexicalBlock(scope: !469, file: !53, line: 182, column: 8)
!479 = !DILocation(line: 182, column: 12, scope: !478, atomGroup: 1, atomRank: 1)
!480 = !DILocation(line: 184, column: 41, scope: !469)
!481 = !DILocation(line: 184, column: 62, scope: !469)
!482 = !DILocation(line: 184, column: 54, scope: !469, atomGroup: 3, atomRank: 2)
!483 = !DILocation(line: 185, column: 18, scope: !469, atomGroup: 4, atomRank: 3)
!484 = !DILocation(line: 185, column: 12, scope: !469, atomGroup: 4, atomRank: 2)
!485 = !DILocation(line: 185, column: 5, scope: !469, atomGroup: 4, atomRank: 1)
!486 = !DILocation(line: 186, column: 1, scope: !469, atomGroup: 5, atomRank: 1)
!487 = distinct !DISubprogram(name: "ColMesh_SetBase", scope: !53, file: !53, line: 189, type: !488, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !491, keyInstructions: true)
!488 = !DISubroutineType(types: !489)
!489 = !{null, !490}
!490 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!491 = !{!492}
!492 = !DILocalVariable(name: "base", arg: 1, scope: !487, file: !53, line: 189, type: !490)
!493 = !DILocation(line: 0, scope: !487)
!494 = !DILocation(line: 190, column: 20, scope: !487, atomGroup: 1, atomRank: 2)
!495 = !DILocation(line: 190, column: 18, scope: !487, atomGroup: 1, atomRank: 1)
!496 = !DILocation(line: 191, column: 1, scope: !487, atomGroup: 2, atomRank: 1)
!497 = distinct !DISubprogram(name: "ColObb_Init", scope: !53, file: !53, line: 194, type: !498, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !516, keyInstructions: true)
!498 = !DISubroutineType(types: !499)
!499 = !{null, !500, !120, !11, !11, !11}
!500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !501, size: 64)
!501 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColObb", file: !7, line: 120, baseType: !502)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColObb", file: !7, line: 112, size: 3200, elements: !503)
!503 = !{!504, !505, !506, !507, !511, !515}
!504 = !DIDerivedType(tag: DW_TAG_member, name: "center", scope: !502, file: !7, line: 113, baseType: !6, size: 128, align: 128)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "half", scope: !502, file: !7, line: 114, baseType: !6, size: 128, align: 128, offset: 128)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "axis", scope: !502, file: !7, line: 115, baseType: !56, size: 384, align: 128, offset: 256)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !502, file: !7, line: 116, baseType: !508, size: 512, offset: 640)
!508 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 512, elements: !509)
!509 = !{!510, !510}
!510 = !DISubrange(count: 4)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "local", scope: !502, file: !7, line: 117, baseType: !512, size: 1024, align: 128, offset: 1152)
!512 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 1024, align: 128, elements: !513)
!513 = !{!514}
!514 = !DISubrange(count: 8)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "world", scope: !502, file: !7, line: 119, baseType: !512, size: 1024, align: 128, offset: 2176)
!516 = !{!517, !518, !519, !520, !521}
!517 = !DILocalVariable(name: "obb", arg: 1, scope: !497, file: !53, line: 194, type: !500)
!518 = !DILocalVariable(name: "center", arg: 2, scope: !497, file: !53, line: 194, type: !120)
!519 = !DILocalVariable(name: "hx", arg: 3, scope: !497, file: !53, line: 194, type: !11)
!520 = !DILocalVariable(name: "hy", arg: 4, scope: !497, file: !53, line: 194, type: !11)
!521 = !DILocalVariable(name: "hz", arg: 5, scope: !497, file: !53, line: 194, type: !11)
!522 = !DILocation(line: 0, scope: !497)
!523 = !DILocation(line: 195, column: 29, scope: !497, atomGroup: 1, atomRank: 2)
!524 = !DILocation(line: 195, column: 19, scope: !497, atomGroup: 1, atomRank: 1)
!525 = !DILocation(line: 196, column: 29, scope: !497)
!526 = !DILocation(line: 196, column: 29, scope: !497, atomGroup: 2, atomRank: 2)
!527 = !DILocation(line: 196, column: 17, scope: !497)
!528 = !DILocation(line: 196, column: 19, scope: !497, atomGroup: 2, atomRank: 1)
!529 = !DILocation(line: 197, column: 29, scope: !497)
!530 = !DILocation(line: 197, column: 29, scope: !497, atomGroup: 3, atomRank: 2)
!531 = !DILocation(line: 197, column: 17, scope: !497)
!532 = !DILocation(line: 197, column: 19, scope: !497, atomGroup: 3, atomRank: 1)
!533 = !DILocation(line: 198, column: 17, scope: !497)
!534 = !DILocation(line: 198, column: 19, scope: !497, atomGroup: 4, atomRank: 1)
!535 = !DILocation(line: 199, column: 10, scope: !497)
!536 = !DILocation(line: 199, column: 17, scope: !497, atomGroup: 5, atomRank: 1)
!537 = !DILocation(line: 200, column: 15, scope: !497)
!538 = !DILocation(line: 200, column: 17, scope: !497, atomGroup: 6, atomRank: 1)
!539 = !DILocation(line: 201, column: 15, scope: !497)
!540 = !DILocation(line: 201, column: 17, scope: !497, atomGroup: 7, atomRank: 1)
!541 = !DILocation(line: 202, column: 15, scope: !497)
!542 = !DILocation(line: 202, column: 17, scope: !497, atomGroup: 8, atomRank: 1)
!543 = !DILocation(line: 203, column: 10, scope: !497)
!544 = !DILocation(line: 203, column: 21, scope: !497, atomGroup: 9, atomRank: 1)
!545 = !DILocation(line: 204, column: 19, scope: !497)
!546 = !DILocation(line: 204, column: 21, scope: !497, atomGroup: 10, atomRank: 1)
!547 = !DILocation(line: 205, column: 19, scope: !497)
!548 = !DILocation(line: 205, column: 21, scope: !497, atomGroup: 11, atomRank: 1)
!549 = !DILocation(line: 206, column: 19, scope: !497)
!550 = !DILocation(line: 206, column: 21, scope: !497, atomGroup: 12, atomRank: 1)
!551 = !DILocation(line: 207, column: 23, scope: !497, atomGroup: 13, atomRank: 2)
!552 = !DILocation(line: 207, column: 5, scope: !497)
!553 = !DILocation(line: 207, column: 21, scope: !497, atomGroup: 13, atomRank: 1)
!554 = !DILocation(line: 208, column: 19, scope: !497)
!555 = !DILocation(line: 208, column: 21, scope: !497, atomGroup: 14, atomRank: 1)
!556 = !DILocation(line: 209, column: 19, scope: !497)
!557 = !DILocation(line: 209, column: 21, scope: !497, atomGroup: 15, atomRank: 1)
!558 = !DILocation(line: 210, column: 19, scope: !497)
!559 = !DILocation(line: 210, column: 21, scope: !497, atomGroup: 16, atomRank: 1)
!560 = !DILocation(line: 211, column: 5, scope: !497)
!561 = !DILocation(line: 211, column: 21, scope: !497, atomGroup: 17, atomRank: 1)
!562 = !DILocation(line: 212, column: 23, scope: !497, atomGroup: 18, atomRank: 2)
!563 = !DILocation(line: 212, column: 19, scope: !497)
!564 = !DILocation(line: 212, column: 21, scope: !497, atomGroup: 18, atomRank: 1)
!565 = !DILocation(line: 213, column: 19, scope: !497)
!566 = !DILocation(line: 213, column: 21, scope: !497, atomGroup: 19, atomRank: 1)
!567 = !DILocation(line: 214, column: 19, scope: !497)
!568 = !DILocation(line: 214, column: 21, scope: !497, atomGroup: 20, atomRank: 1)
!569 = !DILocation(line: 215, column: 5, scope: !497)
!570 = !DILocation(line: 215, column: 21, scope: !497, atomGroup: 21, atomRank: 1)
!571 = !DILocation(line: 216, column: 19, scope: !497)
!572 = !DILocation(line: 216, column: 21, scope: !497, atomGroup: 22, atomRank: 1)
!573 = !DILocation(line: 217, column: 19, scope: !497)
!574 = !DILocation(line: 217, column: 21, scope: !497, atomGroup: 23, atomRank: 1)
!575 = !DILocation(line: 218, column: 19, scope: !497)
!576 = !DILocation(line: 218, column: 21, scope: !497, atomGroup: 24, atomRank: 1)
!577 = !DILocation(line: 219, column: 5, scope: !497)
!578 = !DILocation(line: 219, column: 21, scope: !497, atomGroup: 25, atomRank: 1)
!579 = !DILocation(line: 220, column: 19, scope: !497)
!580 = !DILocation(line: 220, column: 21, scope: !497, atomGroup: 26, atomRank: 1)
!581 = !DILocation(line: 221, column: 23, scope: !497, atomGroup: 27, atomRank: 2)
!582 = !DILocation(line: 221, column: 19, scope: !497)
!583 = !DILocation(line: 221, column: 21, scope: !497, atomGroup: 27, atomRank: 1)
!584 = !DILocation(line: 222, column: 19, scope: !497)
!585 = !DILocation(line: 222, column: 21, scope: !497, atomGroup: 28, atomRank: 1)
!586 = !DILocation(line: 223, column: 5, scope: !497)
!587 = !DILocation(line: 223, column: 21, scope: !497, atomGroup: 29, atomRank: 1)
!588 = !DILocation(line: 224, column: 19, scope: !497)
!589 = !DILocation(line: 224, column: 21, scope: !497, atomGroup: 30, atomRank: 1)
!590 = !DILocation(line: 225, column: 19, scope: !497)
!591 = !DILocation(line: 225, column: 21, scope: !497, atomGroup: 31, atomRank: 1)
!592 = !DILocation(line: 226, column: 19, scope: !497)
!593 = !DILocation(line: 226, column: 21, scope: !497, atomGroup: 32, atomRank: 1)
!594 = !DILocation(line: 227, column: 5, scope: !497)
!595 = !DILocation(line: 227, column: 21, scope: !497, atomGroup: 33, atomRank: 1)
!596 = !DILocation(line: 228, column: 19, scope: !497)
!597 = !DILocation(line: 228, column: 21, scope: !497, atomGroup: 34, atomRank: 1)
!598 = !DILocation(line: 229, column: 19, scope: !497)
!599 = !DILocation(line: 229, column: 21, scope: !497, atomGroup: 35, atomRank: 1)
!600 = !DILocation(line: 230, column: 19, scope: !497)
!601 = !DILocation(line: 230, column: 21, scope: !497, atomGroup: 36, atomRank: 1)
!602 = !DILocation(line: 231, column: 5, scope: !497)
!603 = !DILocation(line: 231, column: 21, scope: !497, atomGroup: 37, atomRank: 1)
!604 = !DILocation(line: 232, column: 19, scope: !497)
!605 = !DILocation(line: 232, column: 21, scope: !497, atomGroup: 38, atomRank: 1)
!606 = !DILocation(line: 233, column: 19, scope: !497)
!607 = !DILocation(line: 233, column: 21, scope: !497, atomGroup: 39, atomRank: 1)
!608 = !DILocation(line: 234, column: 19, scope: !497)
!609 = !DILocation(line: 234, column: 21, scope: !497, atomGroup: 40, atomRank: 1)
!610 = !DILocation(line: 235, column: 1, scope: !497, atomGroup: 41, atomRank: 1)
!611 = distinct !DISubprogram(name: "ColObb_Update", scope: !53, file: !53, line: 238, type: !612, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !614, keyInstructions: true)
!612 = !DISubroutineType(types: !613)
!613 = !{null, !500, !46}
!614 = !{!615, !616}
!615 = !DILocalVariable(name: "obb", arg: 1, scope: !611, file: !53, line: 238, type: !500)
!616 = !DILocalVariable(name: "mtx", arg: 2, scope: !611, file: !53, line: 238, type: !46)
!617 = !DILocation(line: 0, scope: !611)
!618 = !DILocation(line: 239, column: 19, scope: !611)
!619 = !DILocation(line: 239, column: 5, scope: !611)
!620 = !DILocation(line: 240, column: 22, scope: !611, atomGroup: 1, atomRank: 2)
!621 = !DILocation(line: 240, column: 10, scope: !611)
!622 = !DILocation(line: 240, column: 20, scope: !611, atomGroup: 1, atomRank: 1)
!623 = !DILocation(line: 241, column: 22, scope: !611)
!624 = !DILocation(line: 241, column: 22, scope: !611, atomGroup: 2, atomRank: 2)
!625 = !DILocation(line: 241, column: 18, scope: !611)
!626 = !DILocation(line: 241, column: 20, scope: !611, atomGroup: 2, atomRank: 1)
!627 = !DILocation(line: 242, column: 22, scope: !611)
!628 = !DILocation(line: 242, column: 22, scope: !611, atomGroup: 3, atomRank: 2)
!629 = !DILocation(line: 242, column: 18, scope: !611)
!630 = !DILocation(line: 242, column: 20, scope: !611, atomGroup: 3, atomRank: 1)
!631 = !DILocation(line: 243, column: 22, scope: !611)
!632 = !DILocation(line: 243, column: 22, scope: !611, atomGroup: 4, atomRank: 2)
!633 = !DILocation(line: 243, column: 5, scope: !611)
!634 = !DILocation(line: 243, column: 20, scope: !611, atomGroup: 4, atomRank: 1)
!635 = !DILocation(line: 244, column: 22, scope: !611)
!636 = !DILocation(line: 244, column: 22, scope: !611, atomGroup: 5, atomRank: 2)
!637 = !DILocation(line: 244, column: 18, scope: !611)
!638 = !DILocation(line: 244, column: 20, scope: !611, atomGroup: 5, atomRank: 1)
!639 = !DILocation(line: 245, column: 22, scope: !611)
!640 = !DILocation(line: 245, column: 22, scope: !611, atomGroup: 6, atomRank: 2)
!641 = !DILocation(line: 245, column: 18, scope: !611)
!642 = !DILocation(line: 245, column: 20, scope: !611, atomGroup: 6, atomRank: 1)
!643 = !DILocation(line: 246, column: 22, scope: !611)
!644 = !DILocation(line: 246, column: 22, scope: !611, atomGroup: 7, atomRank: 2)
!645 = !DILocation(line: 246, column: 5, scope: !611)
!646 = !DILocation(line: 246, column: 20, scope: !611, atomGroup: 7, atomRank: 1)
!647 = !DILocation(line: 247, column: 22, scope: !611)
!648 = !DILocation(line: 247, column: 22, scope: !611, atomGroup: 8, atomRank: 2)
!649 = !DILocation(line: 247, column: 18, scope: !611)
!650 = !DILocation(line: 247, column: 20, scope: !611, atomGroup: 8, atomRank: 1)
!651 = !DILocation(line: 248, column: 22, scope: !611)
!652 = !DILocation(line: 248, column: 22, scope: !611, atomGroup: 9, atomRank: 2)
!653 = !DILocation(line: 248, column: 18, scope: !611)
!654 = !DILocation(line: 248, column: 20, scope: !611, atomGroup: 9, atomRank: 1)
!655 = !DILocation(line: 249, column: 21, scope: !611)
!656 = !DILocation(line: 249, column: 21, scope: !611, atomGroup: 10, atomRank: 2)
!657 = !DILocation(line: 249, column: 19, scope: !611, atomGroup: 10, atomRank: 1)
!658 = !DILocation(line: 250, column: 21, scope: !611)
!659 = !DILocation(line: 250, column: 21, scope: !611, atomGroup: 11, atomRank: 2)
!660 = !DILocation(line: 250, column: 17, scope: !611)
!661 = !DILocation(line: 250, column: 19, scope: !611, atomGroup: 11, atomRank: 1)
!662 = !DILocation(line: 251, column: 21, scope: !611)
!663 = !DILocation(line: 251, column: 21, scope: !611, atomGroup: 12, atomRank: 2)
!664 = !DILocation(line: 251, column: 17, scope: !611)
!665 = !DILocation(line: 251, column: 19, scope: !611, atomGroup: 12, atomRank: 1)
!666 = !DILocation(line: 252, column: 23, scope: !611)
!667 = !DILocation(line: 252, column: 49, scope: !611)
!668 = !DILocation(line: 252, column: 5, scope: !611)
!669 = !DILocation(line: 253, column: 18, scope: !611)
!670 = !DILocation(line: 253, column: 44, scope: !611)
!671 = !DILocation(line: 253, column: 5, scope: !611)
!672 = !DILocation(line: 254, column: 18, scope: !611)
!673 = !DILocation(line: 254, column: 44, scope: !611)
!674 = !DILocation(line: 254, column: 5, scope: !611)
!675 = !DILocation(line: 255, column: 18, scope: !611)
!676 = !DILocation(line: 255, column: 44, scope: !611)
!677 = !DILocation(line: 255, column: 5, scope: !611)
!678 = !DILocation(line: 256, column: 18, scope: !611)
!679 = !DILocation(line: 256, column: 44, scope: !611)
!680 = !DILocation(line: 256, column: 5, scope: !611)
!681 = !DILocation(line: 257, column: 18, scope: !611)
!682 = !DILocation(line: 257, column: 44, scope: !611)
!683 = !DILocation(line: 257, column: 5, scope: !611)
!684 = !DILocation(line: 258, column: 18, scope: !611)
!685 = !DILocation(line: 258, column: 44, scope: !611)
!686 = !DILocation(line: 258, column: 5, scope: !611)
!687 = !DILocation(line: 259, column: 18, scope: !611)
!688 = !DILocation(line: 259, column: 44, scope: !611)
!689 = !DILocation(line: 259, column: 5, scope: !611)
!690 = !DILocation(line: 260, column: 1, scope: !611, atomGroup: 13, atomRank: 1)
!691 = !DISubprogram(name: "Mtx_Copy", scope: !53, file: !53, line: 46, type: !692, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = !DISubroutineType(types: !693)
!693 = !{null, !46, !46}
!694 = !DISubprogram(name: "Mtx_MulVec4", scope: !53, file: !53, line: 44, type: !695, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!695 = !DISubroutineType(types: !696)
!696 = !{null, !120, !46, !120}
!697 = distinct !DISubprogram(name: "ColBox_Overlaps", scope: !53, file: !53, line: 263, type: !698, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !700, keyInstructions: true)
!698 = !DISubroutineType(types: !699)
!699 = !{!22, !119, !119}
!700 = !{!701, !702, !703}
!701 = !DILocalVariable(name: "a", arg: 1, scope: !697, file: !53, line: 263, type: !119)
!702 = !DILocalVariable(name: "b", arg: 2, scope: !697, file: !53, line: 263, type: !119)
!703 = !DILocalVariable(name: "ret", scope: !697, file: !53, line: 264, type: !22)
!704 = !DILocation(line: 0, scope: !697)
!705 = !DILocation(line: 266, column: 11, scope: !706)
!706 = distinct !DILexicalBlock(scope: !697, file: !53, line: 266, column: 9)
!707 = !DILocation(line: 266, column: 26, scope: !706)
!708 = !DILocation(line: 266, column: 23, scope: !706)
!709 = !DILocation(line: 266, column: 21, scope: !706, atomGroup: 2, atomRank: 2)
!710 = !DILocation(line: 266, column: 34, scope: !706, atomGroup: 2, atomRank: 1)
!711 = !DILocation(line: 266, column: 42, scope: !706)
!712 = !DILocation(line: 266, column: 39, scope: !706)
!713 = !DILocation(line: 266, column: 51, scope: !706)
!714 = !DILocation(line: 266, column: 49, scope: !706, atomGroup: 3, atomRank: 2)
!715 = !DILocation(line: 266, column: 62, scope: !706, atomGroup: 3, atomRank: 1)
!716 = !DILocation(line: 266, column: 67, scope: !706)
!717 = !DILocation(line: 266, column: 79, scope: !706)
!718 = !DILocation(line: 266, column: 77, scope: !706, atomGroup: 4, atomRank: 2)
!719 = !DILocation(line: 266, column: 90, scope: !706, atomGroup: 4, atomRank: 1)
!720 = !DILocation(line: 267, column: 11, scope: !706)
!721 = !DILocation(line: 267, column: 23, scope: !706)
!722 = !DILocation(line: 267, column: 21, scope: !706, atomGroup: 5, atomRank: 2)
!723 = !DILocation(line: 267, column: 34, scope: !706, atomGroup: 5, atomRank: 1)
!724 = !DILocation(line: 267, column: 39, scope: !706)
!725 = !DILocation(line: 267, column: 51, scope: !706)
!726 = !DILocation(line: 267, column: 49, scope: !706, atomGroup: 6, atomRank: 2)
!727 = !DILocation(line: 267, column: 62, scope: !706, atomGroup: 6, atomRank: 1)
!728 = !DILocation(line: 267, column: 67, scope: !706)
!729 = !DILocation(line: 267, column: 79, scope: !706)
!730 = !DILocation(line: 267, column: 77, scope: !706, atomGroup: 7, atomRank: 2)
!731 = !DILocation(line: 267, column: 62, scope: !706, atomGroup: 7, atomRank: 1)
!732 = !DILocation(line: 269, column: 5, scope: !733)
!733 = distinct !DILexicalBlock(scope: !706, file: !53, line: 267, column: 91)
!734 = !DILocation(line: 270, column: 5, scope: !697, atomGroup: 10, atomRank: 1)
!735 = distinct !DISubprogram(name: "ColBox_ClipRay", scope: !53, file: !53, line: 281, type: !736, scopeLine: 281, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !751, keyInstructions: true)
!736 = !DISubroutineType(types: !737)
!737 = !{!22, !119, !738, !750}
!738 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !739, size: 64)
!739 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColRay", file: !7, line: 68, baseType: !740)
!740 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColRay", file: !7, line: 65, size: 256, elements: !741)
!741 = !{!742, !749}
!742 = !DIDerivedType(tag: DW_TAG_member, name: "origin", scope: !740, file: !7, line: 66, baseType: !743, size: 128, align: 128)
!743 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColVecA", file: !7, line: 56, baseType: !744)
!744 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColVecA", file: !7, line: 54, size: 128, align: 128, elements: !745)
!745 = !{!746}
!746 = !DIDerivedType(tag: DW_TAG_member, name: "v", scope: !744, file: !7, line: 55, baseType: !747, size: 128)
!747 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !748)
!748 = !{!510}
!749 = !DIDerivedType(tag: DW_TAG_member, name: "dir", scope: !740, file: !7, line: 67, baseType: !743, size: 128, align: 128, offset: 128)
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !743, size: 64)
!751 = !{!752, !753, !754, !755, !759, !760, !761, !762, !763}
!752 = !DILocalVariable(name: "box", arg: 1, scope: !735, file: !53, line: 281, type: !119)
!753 = !DILocalVariable(name: "ray", arg: 2, scope: !735, file: !53, line: 281, type: !738)
!754 = !DILocalVariable(name: "out", arg: 3, scope: !735, file: !53, line: 281, type: !750)
!755 = !DILocalVariable(name: "side", scope: !735, file: !53, line: 282, type: !756)
!756 = !DICompositeType(tag: DW_TAG_array_type, baseType: !757, size: 24, elements: !26)
!757 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !12, line: 13, baseType: !758)
!758 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!759 = !DILocalVariable(name: "t", scope: !735, file: !53, line: 283, type: !38)
!760 = !DILocalVariable(name: "plane", scope: !735, file: !53, line: 284, type: !38)
!761 = !DILocalVariable(name: "inside", scope: !735, file: !53, line: 285, type: !22)
!762 = !DILocalVariable(name: "i", scope: !735, file: !53, line: 286, type: !22)
!763 = !DILocalVariable(name: "best", scope: !735, file: !53, line: 287, type: !22)
!764 = distinct !DIAssignID()
!765 = !DILocation(line: 0, scope: !735)
!766 = !DILocation(line: 283, column: 5, scope: !735)
!767 = !DILocation(line: 290, column: 13, scope: !768)
!768 = distinct !DILexicalBlock(scope: !769, file: !53, line: 290, column: 13)
!769 = distinct !DILexicalBlock(scope: !770, file: !53, line: 289, column: 29)
!770 = distinct !DILexicalBlock(scope: !735, file: !53, line: 289, column: 5)
!771 = !DILocation(line: 290, column: 32, scope: !768)
!772 = !DILocation(line: 290, column: 30, scope: !768, atomGroup: 5, atomRank: 2)
!773 = !DILocation(line: 290, column: 30, scope: !768, atomGroup: 5, atomRank: 1)
!774 = !DILocation(line: 294, column: 20, scope: !775)
!775 = distinct !DILexicalBlock(scope: !768, file: !53, line: 294, column: 20)
!776 = !DILocation(line: 294, column: 32, scope: !775, atomGroup: 9, atomRank: 2)
!777 = !DILocation(line: 294, column: 32, scope: !775, atomGroup: 9, atomRank: 1)
!778 = !DILocation(line: 0, scope: !768)
!779 = !DILocation(line: 290, column: 30, scope: !768, atomGroup: 175, atomRank: 2)
!780 = !DILocation(line: 290, column: 30, scope: !768, atomGroup: 175, atomRank: 1)
!781 = !DILocation(line: 294, column: 32, scope: !775, atomGroup: 176, atomRank: 2)
!782 = !DILocation(line: 294, column: 32, scope: !775, atomGroup: 176, atomRank: 1)
!783 = !DILocation(line: 298, column: 9, scope: !784)
!784 = distinct !DILexicalBlock(scope: !775, file: !53, line: 294, column: 52)
!785 = !DILocation(line: 290, column: 30, scope: !768, atomGroup: 185, atomRank: 2)
!786 = !DILocation(line: 290, column: 30, scope: !768, atomGroup: 185, atomRank: 1)
!787 = !DILocation(line: 294, column: 32, scope: !775, atomGroup: 186, atomRank: 2)
!788 = !DILocation(line: 294, column: 32, scope: !775, atomGroup: 186, atomRank: 1)
!789 = !DILocation(line: 310, column: 26, scope: !790, atomGroup: 25, atomRank: 1)
!790 = distinct !DILexicalBlock(scope: !791, file: !53, line: 310, column: 13)
!791 = distinct !DILexicalBlock(scope: !792, file: !53, line: 309, column: 29)
!792 = distinct !DILexicalBlock(scope: !735, file: !53, line: 309, column: 5)
!793 = !DILocation(line: 303, column: 19, scope: !794, atomGroup: 17, atomRank: 1)
!794 = distinct !DILexicalBlock(scope: !795, file: !53, line: 302, column: 17)
!795 = distinct !DILexicalBlock(scope: !735, file: !53, line: 302, column: 9)
!796 = !DILocation(line: 304, column: 21, scope: !794, atomGroup: 18, atomRank: 2)
!797 = !DILocation(line: 304, column: 9, scope: !794)
!798 = !DILocation(line: 304, column: 19, scope: !794, atomGroup: 18, atomRank: 1)
!799 = !DILocation(line: 305, column: 21, scope: !794, atomGroup: 19, atomRank: 2)
!800 = !DILocation(line: 305, column: 9, scope: !794)
!801 = !DILocation(line: 305, column: 19, scope: !794, atomGroup: 19, atomRank: 1)
!802 = !DILocation(line: 306, column: 9, scope: !794)
!803 = !DILocation(line: 306, column: 19, scope: !794, atomGroup: 20, atomRank: 1)
!804 = !DILocation(line: 307, column: 9, scope: !794, atomGroup: 21, atomRank: 1)
!805 = !DILocation(line: 310, column: 29, scope: !790)
!806 = !DILocation(line: 310, column: 43, scope: !790, atomGroup: 26, atomRank: 2)
!807 = !DILocation(line: 310, column: 26, scope: !790, atomGroup: 26, atomRank: 1)
!808 = !DILocation(line: 311, column: 30, scope: !809)
!809 = distinct !DILexicalBlock(scope: !790, file: !53, line: 310, column: 54)
!810 = !DILocation(line: 311, column: 50, scope: !809, atomGroup: 27, atomRank: 2)
!811 = !DILocation(line: 312, column: 9, scope: !809)
!812 = !DILocation(line: 0, scope: !790)
!813 = !DILocation(line: 310, column: 26, scope: !790, atomGroup: 195, atomRank: 1)
!814 = !DILocation(line: 310, column: 43, scope: !790, atomGroup: 196, atomRank: 2)
!815 = !DILocation(line: 310, column: 26, scope: !790, atomGroup: 196, atomRank: 1)
!816 = !DILocation(line: 311, column: 50, scope: !809, atomGroup: 197, atomRank: 2)
!817 = !DILocation(line: 310, column: 26, scope: !790, atomGroup: 202, atomRank: 1)
!818 = !DILocation(line: 310, column: 43, scope: !790, atomGroup: 203, atomRank: 2)
!819 = !DILocation(line: 310, column: 26, scope: !790, atomGroup: 203, atomRank: 1)
!820 = !DILocation(line: 311, column: 50, scope: !809, atomGroup: 204, atomRank: 2)
!821 = !DILocation(line: 318, column: 21, scope: !822, atomGroup: 35, atomRank: 2)
!822 = distinct !DILexicalBlock(scope: !823, file: !53, line: 318, column: 13)
!823 = distinct !DILexicalBlock(scope: !824, file: !53, line: 317, column: 29)
!824 = distinct !DILexicalBlock(scope: !735, file: !53, line: 317, column: 5)
!825 = !DILocation(line: 318, column: 13, scope: !822)
!826 = !DILocation(line: 318, column: 21, scope: !822, atomGroup: 209, atomRank: 2)
!827 = !DILocation(line: 322, column: 9, scope: !828)
!828 = distinct !DILexicalBlock(scope: !735, file: !53, line: 322, column: 9)
!829 = !DILocation(line: 318, column: 21, scope: !822, atomGroup: 209, atomRank: 1)
!830 = !DILocation(line: 322, column: 17, scope: !828, atomGroup: 39, atomRank: 2)
!831 = !DILocation(line: 322, column: 17, scope: !828, atomGroup: 39, atomRank: 1)
!832 = !DILocation(line: 326, column: 18, scope: !833, atomGroup: 44, atomRank: 2)
!833 = distinct !DILexicalBlock(scope: !834, file: !53, line: 326, column: 13)
!834 = distinct !DILexicalBlock(scope: !835, file: !53, line: 325, column: 29)
!835 = distinct !DILexicalBlock(scope: !735, file: !53, line: 325, column: 5)
!836 = !DILocation(line: 326, column: 18, scope: !833, atomGroup: 44, atomRank: 1)
!837 = !DILocation(line: 327, column: 54, scope: !838)
!838 = distinct !DILexicalBlock(scope: !833, file: !53, line: 326, column: 24)
!839 = !DILocation(line: 327, column: 52, scope: !838)
!840 = !DILocation(line: 327, column: 42, scope: !838, atomGroup: 45, atomRank: 2)
!841 = !DILocation(line: 327, column: 23, scope: !838, atomGroup: 45, atomRank: 1)
!842 = !DILocation(line: 328, column: 29, scope: !843)
!843 = distinct !DILexicalBlock(scope: !838, file: !53, line: 328, column: 17)
!844 = !DILocation(line: 328, column: 27, scope: !843, atomGroup: 46, atomRank: 2)
!845 = !DILocation(line: 328, column: 41, scope: !843, atomGroup: 46, atomRank: 1)
!846 = !DILocation(line: 328, column: 72, scope: !843)
!847 = !DILocation(line: 328, column: 44, scope: !843)
!848 = !DILocation(line: 328, column: 85, scope: !843, atomGroup: 47, atomRank: 2)
!849 = !DILocation(line: 328, column: 41, scope: !843, atomGroup: 47, atomRank: 1)
!850 = !DILocation(line: 331, column: 29, scope: !851)
!851 = distinct !DILexicalBlock(scope: !838, file: !53, line: 331, column: 17)
!852 = !DILocation(line: 331, column: 27, scope: !851, atomGroup: 49, atomRank: 2)
!853 = !DILocation(line: 331, column: 41, scope: !851, atomGroup: 49, atomRank: 1)
!854 = !DILocation(line: 331, column: 70, scope: !851)
!855 = !DILocation(line: 331, column: 44, scope: !851)
!856 = !DILocation(line: 331, column: 85, scope: !851, atomGroup: 50, atomRank: 2)
!857 = !DILocation(line: 331, column: 41, scope: !851, atomGroup: 50, atomRank: 1)
!858 = !DILocation(line: 335, column: 23, scope: !859, atomGroup: 52, atomRank: 1)
!859 = distinct !DILexicalBlock(scope: !833, file: !53, line: 334, column: 16)
!860 = !DILocation(line: 326, column: 18, scope: !833, atomGroup: 213, atomRank: 2)
!861 = !DILocation(line: 326, column: 18, scope: !833, atomGroup: 213, atomRank: 1)
!862 = !DILocation(line: 327, column: 25, scope: !838)
!863 = !DILocation(line: 327, column: 42, scope: !838, atomGroup: 214, atomRank: 2)
!864 = !DILocation(line: 327, column: 13, scope: !838)
!865 = !DILocation(line: 327, column: 23, scope: !838, atomGroup: 214, atomRank: 1)
!866 = !DILocation(line: 328, column: 27, scope: !843, atomGroup: 215, atomRank: 2)
!867 = !DILocation(line: 328, column: 41, scope: !843, atomGroup: 215, atomRank: 1)
!868 = !DILocation(line: 328, column: 85, scope: !843, atomGroup: 216, atomRank: 2)
!869 = !DILocation(line: 328, column: 41, scope: !843, atomGroup: 216, atomRank: 1)
!870 = !DILocation(line: 331, column: 27, scope: !851, atomGroup: 217, atomRank: 2)
!871 = !DILocation(line: 331, column: 41, scope: !851, atomGroup: 217, atomRank: 1)
!872 = !DILocation(line: 331, column: 85, scope: !851, atomGroup: 218, atomRank: 2)
!873 = !DILocation(line: 331, column: 41, scope: !851, atomGroup: 218, atomRank: 1)
!874 = !DILocation(line: 335, column: 13, scope: !859)
!875 = !DILocation(line: 335, column: 23, scope: !859, atomGroup: 219, atomRank: 1)
!876 = !DILocation(line: 326, column: 18, scope: !833, atomGroup: 223, atomRank: 1)
!877 = !DILocation(line: 327, column: 42, scope: !838, atomGroup: 224, atomRank: 2)
!878 = !DILocation(line: 327, column: 23, scope: !838, atomGroup: 224, atomRank: 1)
!879 = !DILocation(line: 328, column: 27, scope: !843, atomGroup: 225, atomRank: 2)
!880 = !DILocation(line: 328, column: 41, scope: !843, atomGroup: 225, atomRank: 1)
!881 = !DILocation(line: 328, column: 85, scope: !843, atomGroup: 226, atomRank: 2)
!882 = !DILocation(line: 328, column: 41, scope: !843, atomGroup: 226, atomRank: 1)
!883 = !DILocation(line: 331, column: 27, scope: !851, atomGroup: 227, atomRank: 2)
!884 = !DILocation(line: 331, column: 41, scope: !851, atomGroup: 227, atomRank: 1)
!885 = !DILocation(line: 331, column: 85, scope: !851, atomGroup: 228, atomRank: 2)
!886 = !DILocation(line: 331, column: 41, scope: !851, atomGroup: 228, atomRank: 1)
!887 = !DILocation(line: 335, column: 23, scope: !859, atomGroup: 229, atomRank: 1)
!888 = !DILocation(line: 325, column: 5, scope: !735, atomGroup: 232, atomRank: 1)
!889 = !DILocation(line: 339, column: 1, scope: !735)
!890 = !DILocation(line: 339, column: 1, scope: !735, atomGroup: 56, atomRank: 1)
!891 = distinct !DISubprogram(name: "ColBox_TestSegment", scope: !53, file: !53, line: 346, type: !892, scopeLine: 346, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !900, keyInstructions: true)
!892 = !DISubroutineType(types: !893)
!893 = !{!22, !119, !894}
!894 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !895, size: 64)
!895 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColSeg", file: !7, line: 74, baseType: !896)
!896 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColSeg", file: !7, line: 71, size: 256, elements: !897)
!897 = !{!898, !899}
!898 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !896, file: !7, line: 72, baseType: !6, size: 128, align: 128)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !896, file: !7, line: 73, baseType: !6, size: 128, align: 128, offset: 128)
!900 = !{!901, !902, !903, !904, !905, !906, !907, !908, !909}
!901 = !DILocalVariable(name: "box", arg: 1, scope: !891, file: !53, line: 346, type: !119)
!902 = !DILocalVariable(name: "seg", arg: 2, scope: !891, file: !53, line: 346, type: !894)
!903 = !DILocalVariable(name: "center", scope: !891, file: !53, line: 347, type: !6)
!904 = !DILocalVariable(name: "half", scope: !891, file: !53, line: 348, type: !6)
!905 = !DILocalVariable(name: "mid", scope: !891, file: !53, line: 349, type: !6)
!906 = !DILocalVariable(name: "dir", scope: !891, file: !53, line: 350, type: !6)
!907 = !DILocalVariable(name: "ax", scope: !891, file: !53, line: 351, type: !11)
!908 = !DILocalVariable(name: "ay", scope: !891, file: !53, line: 351, type: !11)
!909 = !DILocalVariable(name: "az", scope: !891, file: !53, line: 351, type: !11)
!910 = distinct !DIAssignID()
!911 = !DILocation(line: 0, scope: !891)
!912 = !DILocation(line: 0, scope: !296, inlinedAt: !913)
!913 = distinct !DILocation(line: 354, column: 5, scope: !891)
!914 = distinct !DIAssignID()
!915 = distinct !DIAssignID()
!916 = !DILocation(line: 347, column: 5, scope: !891)
!917 = !DILocation(line: 349, column: 5, scope: !891)
!918 = !DILocation(line: 350, column: 5, scope: !891)
!919 = !DILocation(line: 0, scope: !270, inlinedAt: !920)
!920 = distinct !DILocation(line: 353, column: 5, scope: !891)
!921 = !DILocation(line: 108, column: 20, scope: !270, inlinedAt: !920)
!922 = !DILocation(line: 108, column: 15, scope: !270, inlinedAt: !920)
!923 = !DILocation(line: 108, column: 29, scope: !270, inlinedAt: !920)
!924 = !DILocation(line: 108, column: 27, scope: !270, inlinedAt: !920)
!925 = !DILocation(line: 108, column: 42, scope: !270, inlinedAt: !920, atomGroup: 1, atomRank: 2)
!926 = !DILocation(line: 108, column: 12, scope: !270, inlinedAt: !920, atomGroup: 1, atomRank: 1)
!927 = distinct !DIAssignID()
!928 = !DILocation(line: 109, column: 15, scope: !270, inlinedAt: !920)
!929 = !DILocation(line: 109, column: 29, scope: !270, inlinedAt: !920)
!930 = !DILocation(line: 109, column: 27, scope: !270, inlinedAt: !920)
!931 = !DILocation(line: 109, column: 42, scope: !270, inlinedAt: !920, atomGroup: 2, atomRank: 2)
!932 = !DILocation(line: 109, column: 10, scope: !270, inlinedAt: !920)
!933 = !DILocation(line: 109, column: 12, scope: !270, inlinedAt: !920, atomGroup: 2, atomRank: 1)
!934 = distinct !DIAssignID()
!935 = !DILocation(line: 110, column: 15, scope: !270, inlinedAt: !920)
!936 = !DILocation(line: 110, column: 29, scope: !270, inlinedAt: !920)
!937 = !DILocation(line: 110, column: 27, scope: !270, inlinedAt: !920)
!938 = !DILocation(line: 110, column: 42, scope: !270, inlinedAt: !920, atomGroup: 3, atomRank: 2)
!939 = !DILocation(line: 110, column: 10, scope: !270, inlinedAt: !920)
!940 = !DILocation(line: 110, column: 12, scope: !270, inlinedAt: !920, atomGroup: 3, atomRank: 1)
!941 = distinct !DIAssignID()
!942 = !DILocation(line: 111, column: 10, scope: !270, inlinedAt: !920)
!943 = !DILocation(line: 111, column: 12, scope: !270, inlinedAt: !920, atomGroup: 4, atomRank: 1)
!944 = distinct !DIAssignID()
!945 = !DILocation(line: 116, column: 27, scope: !296, inlinedAt: !913)
!946 = !DILocation(line: 116, column: 42, scope: !296, inlinedAt: !913, atomGroup: 1, atomRank: 2)
!947 = !DILocation(line: 117, column: 27, scope: !296, inlinedAt: !913)
!948 = !DILocation(line: 117, column: 42, scope: !296, inlinedAt: !913, atomGroup: 2, atomRank: 2)
!949 = !DILocation(line: 118, column: 27, scope: !296, inlinedAt: !913)
!950 = !DILocation(line: 118, column: 42, scope: !296, inlinedAt: !913, atomGroup: 3, atomRank: 2)
!951 = !DILocation(line: 355, column: 5, scope: !891)
!952 = !DILocation(line: 356, column: 26, scope: !891)
!953 = !DILocation(line: 356, column: 5, scope: !891)
!954 = !DILocation(line: 357, column: 5, scope: !891)
!955 = !DILocation(line: 358, column: 30, scope: !891)
!956 = !DILocation(line: 358, column: 10, scope: !891, atomGroup: 1, atomRank: 2)
!957 = !DILocation(line: 359, column: 29, scope: !958)
!958 = distinct !DILexicalBlock(scope: !891, file: !53, line: 359, column: 9)
!959 = !DILocation(line: 359, column: 9, scope: !958)
!960 = !DILocation(line: 359, column: 41, scope: !958)
!961 = !DILocation(line: 359, column: 32, scope: !958, atomGroup: 2, atomRank: 2)
!962 = !DILocation(line: 359, column: 32, scope: !958, atomGroup: 2, atomRank: 1)
!963 = !DILocation(line: 362, column: 30, scope: !891)
!964 = !DILocation(line: 362, column: 10, scope: !891, atomGroup: 4, atomRank: 2)
!965 = !DILocation(line: 363, column: 29, scope: !966)
!966 = distinct !DILexicalBlock(scope: !891, file: !53, line: 363, column: 9)
!967 = !DILocation(line: 363, column: 9, scope: !966)
!968 = !DILocation(line: 363, column: 41, scope: !966)
!969 = !DILocation(line: 363, column: 32, scope: !966, atomGroup: 5, atomRank: 2)
!970 = !DILocation(line: 363, column: 32, scope: !966, atomGroup: 5, atomRank: 1)
!971 = !DILocation(line: 366, column: 30, scope: !891)
!972 = !DILocation(line: 366, column: 10, scope: !891, atomGroup: 7, atomRank: 2)
!973 = !DILocation(line: 367, column: 29, scope: !974)
!974 = distinct !DILexicalBlock(scope: !891, file: !53, line: 367, column: 9)
!975 = !DILocation(line: 367, column: 9, scope: !974)
!976 = !DILocation(line: 367, column: 41, scope: !974)
!977 = !DILocation(line: 367, column: 32, scope: !974, atomGroup: 8, atomRank: 2)
!978 = !DILocation(line: 367, column: 32, scope: !974, atomGroup: 8, atomRank: 1)
!979 = !DILocation(line: 370, column: 8, scope: !891, atomGroup: 10, atomRank: 2)
!980 = !DILocation(line: 371, column: 8, scope: !891, atomGroup: 11, atomRank: 2)
!981 = !DILocation(line: 372, column: 8, scope: !891, atomGroup: 12, atomRank: 2)
!982 = !DILocation(line: 373, column: 31, scope: !983)
!983 = distinct !DILexicalBlock(scope: !891, file: !53, line: 373, column: 9)
!984 = !DILocation(line: 373, column: 47, scope: !983)
!985 = !DILocation(line: 373, column: 39, scope: !983)
!986 = !DILocation(line: 373, column: 9, scope: !983)
!987 = !DILocation(line: 373, column: 65, scope: !983)
!988 = !DILocation(line: 373, column: 79, scope: !983)
!989 = !DILocation(line: 373, column: 70, scope: !983)
!990 = !DILocation(line: 373, column: 56, scope: !983, atomGroup: 13, atomRank: 2)
!991 = !DILocation(line: 373, column: 56, scope: !983, atomGroup: 13, atomRank: 1)
!992 = !DILocation(line: 376, column: 31, scope: !993)
!993 = distinct !DILexicalBlock(scope: !891, file: !53, line: 376, column: 9)
!994 = !DILocation(line: 376, column: 47, scope: !993)
!995 = !DILocation(line: 376, column: 39, scope: !993)
!996 = !DILocation(line: 376, column: 9, scope: !993)
!997 = !DILocation(line: 376, column: 65, scope: !993)
!998 = !DILocation(line: 376, column: 79, scope: !993)
!999 = !DILocation(line: 376, column: 70, scope: !993)
!1000 = !DILocation(line: 376, column: 56, scope: !993, atomGroup: 15, atomRank: 2)
!1001 = !DILocation(line: 376, column: 56, scope: !993, atomGroup: 15, atomRank: 1)
!1002 = !DILocation(line: 379, column: 31, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !891, file: !53, line: 379, column: 9)
!1004 = !DILocation(line: 379, column: 47, scope: !1003)
!1005 = !DILocation(line: 379, column: 39, scope: !1003)
!1006 = !DILocation(line: 379, column: 9, scope: !1003)
!1007 = !DILocation(line: 379, column: 65, scope: !1003)
!1008 = !DILocation(line: 379, column: 79, scope: !1003)
!1009 = !DILocation(line: 379, column: 70, scope: !1003)
!1010 = !DILocation(line: 379, column: 56, scope: !1003, atomGroup: 17, atomRank: 2)
!1011 = !DILocation(line: 383, column: 1, scope: !891)
!1012 = !DILocation(line: 383, column: 1, scope: !891, atomGroup: 20, atomRank: 1)
!1013 = !DISubprogram(name: "ColSeg_GetMidpoint", scope: !53, file: !53, line: 49, type: !1014, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1014 = !DISubroutineType(types: !1015)
!1015 = !{null, !894, !120}
!1016 = !DISubprogram(name: "Vec4_Sub", scope: !53, file: !53, line: 43, type: !1017, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1017 = !DISubroutineType(types: !1018)
!1018 = !{null, !120, !120, !120}
!1019 = distinct !DISubprogram(name: "ColNode_TestBox", scope: !53, file: !53, line: 386, type: !1020, scopeLine: 386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1022, keyInstructions: true)
!1020 = !DISubroutineType(types: !1021)
!1021 = !{!22, !45, !119}
!1022 = !{!1023, !1024}
!1023 = !DILocalVariable(name: "node", arg: 1, scope: !1019, file: !53, line: 386, type: !45)
!1024 = !DILocalVariable(name: "box", arg: 2, scope: !1019, file: !53, line: 386, type: !119)
!1025 = !DILocation(line: 0, scope: !1019)
!1026 = !DILocation(line: 0, scope: !697, inlinedAt: !1027)
!1027 = distinct !DILocation(line: 387, column: 12, scope: !1019)
!1028 = !DILocation(line: 266, column: 11, scope: !706, inlinedAt: !1027)
!1029 = !DILocation(line: 266, column: 26, scope: !706, inlinedAt: !1027)
!1030 = !DILocation(line: 266, column: 23, scope: !706, inlinedAt: !1027)
!1031 = !DILocation(line: 266, column: 21, scope: !706, inlinedAt: !1027, atomGroup: 2, atomRank: 2)
!1032 = !DILocation(line: 266, column: 34, scope: !706, inlinedAt: !1027, atomGroup: 2, atomRank: 1)
!1033 = !DILocation(line: 266, column: 42, scope: !706, inlinedAt: !1027)
!1034 = !DILocation(line: 266, column: 39, scope: !706, inlinedAt: !1027)
!1035 = !DILocation(line: 266, column: 51, scope: !706, inlinedAt: !1027)
!1036 = !DILocation(line: 266, column: 49, scope: !706, inlinedAt: !1027, atomGroup: 3, atomRank: 2)
!1037 = !DILocation(line: 266, column: 62, scope: !706, inlinedAt: !1027, atomGroup: 3, atomRank: 1)
!1038 = !DILocation(line: 266, column: 67, scope: !706, inlinedAt: !1027)
!1039 = !DILocation(line: 266, column: 79, scope: !706, inlinedAt: !1027)
!1040 = !DILocation(line: 266, column: 77, scope: !706, inlinedAt: !1027, atomGroup: 4, atomRank: 2)
!1041 = !DILocation(line: 266, column: 90, scope: !706, inlinedAt: !1027, atomGroup: 4, atomRank: 1)
!1042 = !DILocation(line: 267, column: 11, scope: !706, inlinedAt: !1027)
!1043 = !DILocation(line: 267, column: 23, scope: !706, inlinedAt: !1027)
!1044 = !DILocation(line: 267, column: 21, scope: !706, inlinedAt: !1027, atomGroup: 5, atomRank: 2)
!1045 = !DILocation(line: 267, column: 34, scope: !706, inlinedAt: !1027, atomGroup: 5, atomRank: 1)
!1046 = !DILocation(line: 267, column: 39, scope: !706, inlinedAt: !1027)
!1047 = !DILocation(line: 267, column: 51, scope: !706, inlinedAt: !1027)
!1048 = !DILocation(line: 267, column: 49, scope: !706, inlinedAt: !1027, atomGroup: 6, atomRank: 2)
!1049 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1027, atomGroup: 6, atomRank: 1)
!1050 = !DILocation(line: 267, column: 67, scope: !706, inlinedAt: !1027)
!1051 = !DILocation(line: 267, column: 79, scope: !706, inlinedAt: !1027)
!1052 = !DILocation(line: 267, column: 77, scope: !706, inlinedAt: !1027, atomGroup: 7, atomRank: 2)
!1053 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1027, atomGroup: 7, atomRank: 1)
!1054 = !DILocation(line: 269, column: 5, scope: !733, inlinedAt: !1027)
!1055 = !DILocation(line: 387, column: 5, scope: !1019, atomGroup: 1, atomRank: 1)
!1056 = distinct !DISubprogram(name: "ColMesh_CollectNode", scope: !53, file: !53, line: 391, type: !1057, scopeLine: 391, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1059, keyInstructions: true)
!1057 = !DISubroutineType(types: !1058)
!1058 = !{null, !45, !119, !22}
!1059 = !{!1060, !1061, !1062, !1063}
!1060 = !DILocalVariable(name: "nodes", arg: 1, scope: !1056, file: !53, line: 391, type: !45)
!1061 = !DILocalVariable(name: "box", arg: 2, scope: !1056, file: !53, line: 391, type: !119)
!1062 = !DILocalVariable(name: "idx", arg: 3, scope: !1056, file: !53, line: 391, type: !22)
!1063 = !DILocalVariable(name: "node", scope: !1056, file: !53, line: 392, type: !29)
!1064 = !DILocation(line: 0, scope: !1056)
!1065 = !DILocation(line: 392, column: 38, scope: !1056)
!1066 = !DILocation(line: 392, column: 38, scope: !1056, atomGroup: 234, atomRank: 3)
!1067 = !DILocation(line: 266, column: 11, scope: !706, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 387, column: 12, scope: !1019, inlinedAt: !1069)
!1069 = distinct !DILocation(line: 394, column: 9, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !1056, file: !53, line: 394, column: 9)
!1071 = !DILocation(line: 266, column: 26, scope: !706, inlinedAt: !1068)
!1072 = !DILocation(line: 266, column: 23, scope: !706, inlinedAt: !1068)
!1073 = !DILocation(line: 266, column: 21, scope: !706, inlinedAt: !1068, atomGroup: 235, atomRank: 2)
!1074 = !DILocation(line: 266, column: 34, scope: !706, inlinedAt: !1068, atomGroup: 235, atomRank: 1)
!1075 = !DILocation(line: 392, column: 37, scope: !1056, atomGroup: 1, atomRank: 2)
!1076 = !DILocation(line: 266, column: 39, scope: !706, inlinedAt: !1068)
!1077 = !DILocation(line: 266, column: 51, scope: !706, inlinedAt: !1068)
!1078 = !DILocation(line: 266, column: 49, scope: !706, inlinedAt: !1068, atomGroup: 3, atomRank: 2)
!1079 = !DILocation(line: 266, column: 62, scope: !706, inlinedAt: !1068, atomGroup: 3, atomRank: 1)
!1080 = !DILocation(line: 266, column: 67, scope: !706, inlinedAt: !1068)
!1081 = !DILocation(line: 266, column: 79, scope: !706, inlinedAt: !1068)
!1082 = !DILocation(line: 266, column: 77, scope: !706, inlinedAt: !1068, atomGroup: 4, atomRank: 2)
!1083 = !DILocation(line: 266, column: 90, scope: !706, inlinedAt: !1068, atomGroup: 4, atomRank: 1)
!1084 = !DILocation(line: 267, column: 11, scope: !706, inlinedAt: !1068)
!1085 = !DILocation(line: 267, column: 23, scope: !706, inlinedAt: !1068)
!1086 = !DILocation(line: 267, column: 21, scope: !706, inlinedAt: !1068, atomGroup: 5, atomRank: 2)
!1087 = !DILocation(line: 267, column: 34, scope: !706, inlinedAt: !1068, atomGroup: 5, atomRank: 1)
!1088 = !DILocation(line: 267, column: 39, scope: !706, inlinedAt: !1068)
!1089 = !DILocation(line: 267, column: 51, scope: !706, inlinedAt: !1068)
!1090 = !DILocation(line: 267, column: 49, scope: !706, inlinedAt: !1068, atomGroup: 6, atomRank: 2)
!1091 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1068, atomGroup: 6, atomRank: 1)
!1092 = !DILocation(line: 267, column: 67, scope: !706, inlinedAt: !1068)
!1093 = !DILocation(line: 267, column: 79, scope: !706, inlinedAt: !1068)
!1094 = !DILocation(line: 267, column: 77, scope: !706, inlinedAt: !1068, atomGroup: 7, atomRank: 2)
!1095 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1068, atomGroup: 7, atomRank: 1)
!1096 = !DILocation(line: 0, scope: !697, inlinedAt: !1068)
!1097 = !DILocation(line: 0, scope: !404, inlinedAt: !1098)
!1098 = distinct !DILocation(line: 395, column: 13, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1100, file: !53, line: 395, column: 13)
!1100 = distinct !DILexicalBlock(scope: !1070, file: !53, line: 394, column: 37)
!1101 = !DILocation(line: 152, column: 18, scope: !404, inlinedAt: !1098)
!1102 = !DILocation(line: 152, column: 24, scope: !404, inlinedAt: !1098, atomGroup: 1, atomRank: 3)
!1103 = !DILocation(line: 395, column: 13, scope: !1099, atomGroup: 3, atomRank: 1)
!1104 = !DILocation(line: 396, column: 17, scope: !1105)
!1105 = distinct !DILexicalBlock(scope: !1106, file: !53, line: 396, column: 17)
!1106 = distinct !DILexicalBlock(scope: !1099, file: !53, line: 395, column: 35)
!1107 = !DILocation(line: 396, column: 29, scope: !1105, atomGroup: 4, atomRank: 2)
!1108 = !DILocation(line: 396, column: 29, scope: !1105, atomGroup: 4, atomRank: 1)
!1109 = !DILocation(line: 397, column: 21, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !53, line: 397, column: 21)
!1111 = distinct !DILexicalBlock(scope: !1105, file: !53, line: 396, column: 35)
!1112 = !DILocation(line: 397, column: 38, scope: !1110)
!1113 = !DILocation(line: 397, column: 35, scope: !1110, atomGroup: 5, atomRank: 2)
!1114 = !DILocation(line: 397, column: 35, scope: !1110, atomGroup: 5, atomRank: 1)
!1115 = !DILocation(line: 400, column: 52, scope: !1111)
!1116 = !DILocation(line: 400, column: 52, scope: !1111, atomGroup: 7, atomRank: 3)
!1117 = !DILocation(line: 400, column: 46, scope: !1111, atomGroup: 7, atomRank: 2)
!1118 = !DILocation(line: 400, column: 17, scope: !1111)
!1119 = !DILocation(line: 400, column: 44, scope: !1111, atomGroup: 7, atomRank: 1)
!1120 = !DILocation(line: 401, column: 13, scope: !1111)
!1121 = !DILocation(line: 402, column: 26, scope: !1106)
!1122 = !DILocation(line: 402, column: 26, scope: !1106, atomGroup: 8, atomRank: 2)
!1123 = !DILocation(line: 402, column: 26, scope: !1106, atomGroup: 8, atomRank: 1)
!1124 = !DILocation(line: 403, column: 9, scope: !1106)
!1125 = !DILocation(line: 404, column: 51, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1099, file: !53, line: 403, column: 16)
!1127 = !DILocation(line: 404, column: 13, scope: !1126)
!1128 = !DILocation(line: 405, column: 51, scope: !1126)
!1129 = !DILocation(line: 392, column: 38, scope: !1056, atomGroup: 1, atomRank: 3)
!1130 = !DILocation(line: 0, scope: !1019, inlinedAt: !1069)
!1131 = !DILocation(line: 266, column: 21, scope: !706, inlinedAt: !1068, atomGroup: 2, atomRank: 2)
!1132 = !DILocation(line: 266, column: 34, scope: !706, inlinedAt: !1068, atomGroup: 2, atomRank: 1)
!1133 = !DILocation(line: 408, column: 1, scope: !1056, atomGroup: 9, atomRank: 1)
!1134 = distinct !DISubprogram(name: "ColMesh_CollectBox", scope: !53, file: !53, line: 411, type: !1135, scopeLine: 411, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1140, keyInstructions: true)
!1135 = !DISubroutineType(types: !1136)
!1136 = !{!22, !22, !1137, !432, !119}
!1137 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1138, size: 64)
!1138 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !1139)
!1139 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!1140 = !{!1141, !1142, !1143, !1144, !1145}
!1141 = !DILocalVariable(name: "max", arg: 1, scope: !1134, file: !53, line: 411, type: !22)
!1142 = !DILocalVariable(name: "buf", arg: 2, scope: !1134, file: !53, line: 411, type: !1137)
!1143 = !DILocalVariable(name: "mesh", arg: 3, scope: !1134, file: !53, line: 411, type: !432)
!1144 = !DILocalVariable(name: "box", arg: 4, scope: !1134, file: !53, line: 411, type: !119)
!1145 = !DILocalVariable(name: "nodes", scope: !1134, file: !53, line: 412, type: !29)
!1146 = !DILocation(line: 0, scope: !1134)
!1147 = !DILocation(line: 414, column: 15, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1134, file: !53, line: 414, column: 9)
!1149 = !DILocation(line: 414, column: 25, scope: !1148, atomGroup: 1, atomRank: 2)
!1150 = !DILocation(line: 414, column: 25, scope: !1148, atomGroup: 1, atomRank: 1)
!1151 = !DILocation(line: 417, column: 41, scope: !1134)
!1152 = !DILocation(line: 417, column: 62, scope: !1134)
!1153 = !DILocation(line: 417, column: 54, scope: !1134, atomGroup: 3, atomRank: 2)
!1154 = !DILocation(line: 418, column: 17, scope: !1134, atomGroup: 4, atomRank: 1)
!1155 = !DILocation(line: 419, column: 19, scope: !1134, atomGroup: 5, atomRank: 2)
!1156 = !DILocation(line: 419, column: 17, scope: !1134, atomGroup: 5, atomRank: 1)
!1157 = !DILocation(line: 420, column: 19, scope: !1134, atomGroup: 6, atomRank: 1)
!1158 = !DILocation(line: 421, column: 25, scope: !1134)
!1159 = !DILocation(line: 421, column: 5, scope: !1134)
!1160 = !DILocation(line: 422, column: 17, scope: !1134, atomGroup: 7, atomRank: 1)
!1161 = !DILocation(line: 423, column: 12, scope: !1134, atomGroup: 8, atomRank: 2)
!1162 = !DILocation(line: 423, column: 5, scope: !1134, atomGroup: 8, atomRank: 1)
!1163 = !DILocation(line: 424, column: 1, scope: !1134, atomGroup: 9, atomRank: 1)
!1164 = distinct !DISubprogram(name: "ColMesh_WalkNode", scope: !53, file: !53, line: 427, type: !1057, scopeLine: 427, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1165, keyInstructions: true)
!1165 = !{!1166, !1167, !1168, !1169, !1170}
!1166 = !DILocalVariable(name: "nodes", arg: 1, scope: !1164, file: !53, line: 427, type: !45)
!1167 = !DILocalVariable(name: "box", arg: 2, scope: !1164, file: !53, line: 427, type: !119)
!1168 = !DILocalVariable(name: "idx", arg: 3, scope: !1164, file: !53, line: 427, type: !22)
!1169 = !DILocalVariable(name: "node", scope: !1164, file: !53, line: 428, type: !29)
!1170 = !DILocalVariable(name: "ret", scope: !1171, file: !53, line: 432, type: !22)
!1171 = distinct !DILexicalBlock(scope: !1172, file: !53, line: 431, column: 35)
!1172 = distinct !DILexicalBlock(scope: !1173, file: !53, line: 431, column: 13)
!1173 = distinct !DILexicalBlock(scope: !1174, file: !53, line: 430, column: 37)
!1174 = distinct !DILexicalBlock(scope: !1164, file: !53, line: 430, column: 9)
!1175 = !DILocation(line: 0, scope: !1164)
!1176 = !DILocation(line: 428, column: 38, scope: !1164)
!1177 = !DILocation(line: 428, column: 38, scope: !1164, atomGroup: 237, atomRank: 3)
!1178 = !DILocation(line: 266, column: 11, scope: !706, inlinedAt: !1179)
!1179 = distinct !DILocation(line: 387, column: 12, scope: !1019, inlinedAt: !1180)
!1180 = distinct !DILocation(line: 430, column: 9, scope: !1174)
!1181 = !DILocation(line: 266, column: 26, scope: !706, inlinedAt: !1179)
!1182 = !DILocation(line: 266, column: 23, scope: !706, inlinedAt: !1179)
!1183 = !DILocation(line: 266, column: 21, scope: !706, inlinedAt: !1179, atomGroup: 238, atomRank: 2)
!1184 = !DILocation(line: 266, column: 34, scope: !706, inlinedAt: !1179, atomGroup: 238, atomRank: 1)
!1185 = !DILocation(line: 428, column: 37, scope: !1164, atomGroup: 1, atomRank: 2)
!1186 = !DILocation(line: 266, column: 39, scope: !706, inlinedAt: !1179)
!1187 = !DILocation(line: 266, column: 51, scope: !706, inlinedAt: !1179)
!1188 = !DILocation(line: 266, column: 49, scope: !706, inlinedAt: !1179, atomGroup: 3, atomRank: 2)
!1189 = !DILocation(line: 266, column: 62, scope: !706, inlinedAt: !1179, atomGroup: 3, atomRank: 1)
!1190 = !DILocation(line: 266, column: 67, scope: !706, inlinedAt: !1179)
!1191 = !DILocation(line: 266, column: 79, scope: !706, inlinedAt: !1179)
!1192 = !DILocation(line: 266, column: 77, scope: !706, inlinedAt: !1179, atomGroup: 4, atomRank: 2)
!1193 = !DILocation(line: 266, column: 90, scope: !706, inlinedAt: !1179, atomGroup: 4, atomRank: 1)
!1194 = !DILocation(line: 267, column: 11, scope: !706, inlinedAt: !1179)
!1195 = !DILocation(line: 267, column: 23, scope: !706, inlinedAt: !1179)
!1196 = !DILocation(line: 267, column: 21, scope: !706, inlinedAt: !1179, atomGroup: 5, atomRank: 2)
!1197 = !DILocation(line: 267, column: 34, scope: !706, inlinedAt: !1179, atomGroup: 5, atomRank: 1)
!1198 = !DILocation(line: 267, column: 39, scope: !706, inlinedAt: !1179)
!1199 = !DILocation(line: 267, column: 51, scope: !706, inlinedAt: !1179)
!1200 = !DILocation(line: 267, column: 49, scope: !706, inlinedAt: !1179, atomGroup: 6, atomRank: 2)
!1201 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1179, atomGroup: 6, atomRank: 1)
!1202 = !DILocation(line: 267, column: 67, scope: !706, inlinedAt: !1179)
!1203 = !DILocation(line: 267, column: 79, scope: !706, inlinedAt: !1179)
!1204 = !DILocation(line: 267, column: 77, scope: !706, inlinedAt: !1179, atomGroup: 7, atomRank: 2)
!1205 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1179, atomGroup: 7, atomRank: 1)
!1206 = !DILocation(line: 0, scope: !697, inlinedAt: !1179)
!1207 = !DILocation(line: 0, scope: !404, inlinedAt: !1208)
!1208 = distinct !DILocation(line: 431, column: 13, scope: !1172)
!1209 = !DILocation(line: 152, column: 18, scope: !404, inlinedAt: !1208)
!1210 = !DILocation(line: 152, column: 24, scope: !404, inlinedAt: !1208, atomGroup: 1, atomRank: 3)
!1211 = !DILocation(line: 431, column: 13, scope: !1172, atomGroup: 3, atomRank: 1)
!1212 = !DILocation(line: 432, column: 54, scope: !1171)
!1213 = !DILocation(line: 432, column: 73, scope: !1171)
!1214 = !DILocation(line: 432, column: 23, scope: !1171, atomGroup: 4, atomRank: 2)
!1215 = !DILocation(line: 0, scope: !1171)
!1216 = !DILocation(line: 434, column: 27, scope: !1171)
!1217 = !DILocation(line: 434, column: 27, scope: !1171, atomGroup: 5, atomRank: 2)
!1218 = !DILocation(line: 434, column: 27, scope: !1171, atomGroup: 5, atomRank: 1)
!1219 = !DILocation(line: 437, column: 44, scope: !1173)
!1220 = !DILocation(line: 437, column: 9, scope: !1173)
!1221 = !DILocation(line: 438, column: 44, scope: !1173)
!1222 = !DILocation(line: 428, column: 38, scope: !1164, atomGroup: 1, atomRank: 3)
!1223 = !DILocation(line: 0, scope: !1019, inlinedAt: !1180)
!1224 = !DILocation(line: 266, column: 21, scope: !706, inlinedAt: !1179, atomGroup: 2, atomRank: 2)
!1225 = !DILocation(line: 266, column: 34, scope: !706, inlinedAt: !1179, atomGroup: 2, atomRank: 1)
!1226 = !DILocation(line: 440, column: 1, scope: !1164, atomGroup: 7, atomRank: 1)
!1227 = distinct !DISubprogram(name: "Port_TerrainCollectMesh", scope: !53, file: !53, line: 475, type: !1228, scopeLine: 475, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1230, keyInstructions: true)
!1228 = !DISubroutineType(types: !1229)
!1229 = !{null, !46, !46, !46}
!1230 = !{!1231, !1232, !1233, !1234, !1236, !1237, !1238, !1241, !1242}
!1231 = !DILocalVariable(name: "state", arg: 1, scope: !1227, file: !53, line: 475, type: !46)
!1232 = !DILocalVariable(name: "input", arg: 2, scope: !1227, file: !53, line: 475, type: !46)
!1233 = !DILocalVariable(name: "ptr", arg: 3, scope: !1227, file: !53, line: 475, type: !46)
!1234 = !DILocalVariable(name: "mesh", scope: !1227, file: !53, line: 476, type: !1235)
!1235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!1236 = !DILocalVariable(name: "i", scope: !1227, file: !53, line: 476, type: !23)
!1237 = !DILocalVariable(name: "j", scope: !1227, file: !53, line: 476, type: !23)
!1238 = !DILocalVariable(name: "p", scope: !1239, file: !53, line: 477, type: !17)
!1239 = distinct !DILexicalBlock(scope: !1240, file: !53, line: 477, column: 27)
!1240 = distinct !DILexicalBlock(scope: !1227, file: !53, line: 477, column: 2)
!1241 = !DILocalVariable(name: "v", scope: !1239, file: !53, line: 477, type: !56)
!1242 = !DILocalVariable(name: "tri", scope: !1239, file: !53, line: 477, type: !1243)
!1243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 288, elements: !1244)
!1244 = !{!1245}
!1245 = !DISubrange(count: 9)
!1246 = distinct !DIAssignID()
!1247 = !DILocation(line: 0, scope: !1239)
!1248 = distinct !DIAssignID()
!1249 = !DILocation(line: 0, scope: !1227)
!1250 = !DILocation(line: 476, column: 31, scope: !1227, atomGroup: 1, atomRank: 2)
!1251 = !DILocation(line: 476, column: 47, scope: !1252, atomGroup: 2, atomRank: 2)
!1252 = distinct !DILexicalBlock(scope: !1227, file: !53, line: 476, column: 46)
!1253 = !DILocation(line: 476, column: 51, scope: !1252, atomGroup: 2, atomRank: 1)
!1254 = !DILocation(line: 476, column: 59, scope: !1252)
!1255 = !DILocation(line: 476, column: 68, scope: !1252, atomGroup: 3, atomRank: 2)
!1256 = !DILocation(line: 476, column: 71, scope: !1252, atomGroup: 3, atomRank: 1)
!1257 = !DILocation(line: 476, column: 79, scope: !1252)
!1258 = !DILocation(line: 476, column: 85, scope: !1252, atomGroup: 4, atomRank: 1)
!1259 = !DILocation(line: 477, column: 2, scope: !1227, atomGroup: 244, atomRank: 1)
!1260 = !DILocation(line: 0, scope: !469, inlinedAt: !1261)
!1261 = distinct !DILocation(line: 477, column: 54, scope: !1239)
!1262 = !DILocation(line: 182, column: 12, scope: !478, inlinedAt: !1261, atomGroup: 1, atomRank: 1)
!1263 = !DILocation(line: 477, column: 78, scope: !1239)
!1264 = !DILocation(line: 477, column: 90, scope: !1239)
!1265 = !DILocation(line: 478, column: 8, scope: !1266)
!1266 = distinct !DILexicalBlock(scope: !1239, file: !53, line: 478, column: 5)
!1267 = !DILocation(line: 478, column: 13, scope: !1266)
!1268 = !DILocation(line: 478, column: 13, scope: !1266, atomGroup: 11, atomRank: 2)
!1269 = !DILocation(line: 478, column: 13, scope: !1266, atomGroup: 11, atomRank: 1)
!1270 = !DILocation(line: 184, column: 41, scope: !469, inlinedAt: !1261)
!1271 = !DILocation(line: 184, column: 62, scope: !469, inlinedAt: !1261)
!1272 = !DILocation(line: 184, column: 54, scope: !469, inlinedAt: !1261, atomGroup: 3, atomRank: 2)
!1273 = !DILocation(line: 185, column: 18, scope: !469, inlinedAt: !1261, atomGroup: 4, atomRank: 3)
!1274 = !DILocation(line: 478, column: 13, scope: !1266, atomGroup: 240, atomRank: 2)
!1275 = !DILocation(line: 478, column: 13, scope: !1266, atomGroup: 240, atomRank: 1)
!1276 = !DILocation(line: 0, scope: !429, inlinedAt: !1277)
!1277 = distinct !DILocation(line: 478, column: 34, scope: !1239)
!1278 = !DILocation(line: 168, column: 33, scope: !446, inlinedAt: !1277)
!1279 = !DILocation(line: 168, column: 68, scope: !446, inlinedAt: !1277)
!1280 = !DILocation(line: 168, column: 142, scope: !446, inlinedAt: !1277, atomGroup: 2, atomRank: 1)
!1281 = !DILocation(line: 185, column: 12, scope: !469, inlinedAt: !1261, atomGroup: 4, atomRank: 2)
!1282 = !DILocation(line: 170, column: 83, scope: !429, inlinedAt: !1277)
!1283 = !DILocation(line: 170, column: 75, scope: !429, inlinedAt: !1277, atomGroup: 3, atomRank: 2)
!1284 = !DILocation(line: 172, column: 30, scope: !429, inlinedAt: !1277)
!1285 = !DILocation(line: 172, column: 24, scope: !429, inlinedAt: !1277)
!1286 = !DILocation(line: 172, column: 20, scope: !429, inlinedAt: !1277)
!1287 = !DILocation(line: 172, column: 19, scope: !429, inlinedAt: !1277)
!1288 = !DILocation(line: 172, column: 5, scope: !429, inlinedAt: !1277)
!1289 = !DILocation(line: 173, column: 24, scope: !429, inlinedAt: !1277)
!1290 = !DILocation(line: 173, column: 20, scope: !429, inlinedAt: !1277)
!1291 = !DILocation(line: 173, column: 19, scope: !429, inlinedAt: !1277)
!1292 = !DILocation(line: 173, column: 5, scope: !429, inlinedAt: !1277)
!1293 = !DILocation(line: 174, column: 24, scope: !429, inlinedAt: !1277)
!1294 = !DILocation(line: 174, column: 20, scope: !429, inlinedAt: !1277)
!1295 = !DILocation(line: 174, column: 19, scope: !429, inlinedAt: !1277)
!1296 = !DILocation(line: 175, column: 1, scope: !429, inlinedAt: !1277)
!1297 = !DILocation(line: 479, column: 33, scope: !1298, atomGroup: 16, atomRank: 2)
!1298 = distinct !DILexicalBlock(scope: !1299, file: !53, line: 479, column: 18)
!1299 = distinct !DILexicalBlock(scope: !1239, file: !53, line: 479, column: 2)
!1300 = !DILocation(line: 479, column: 27, scope: !1298, atomGroup: 16, atomRank: 1)
!1301 = !DILocation(line: 479, column: 51, scope: !1298, atomGroup: 17, atomRank: 2)
!1302 = !DILocation(line: 479, column: 45, scope: !1298, atomGroup: 17, atomRank: 1)
!1303 = !DILocation(line: 479, column: 69, scope: !1298, atomGroup: 18, atomRank: 2)
!1304 = !DILocation(line: 479, column: 63, scope: !1298, atomGroup: 18, atomRank: 1)
!1305 = !DILocation(line: 479, column: 33, scope: !1298, atomGroup: 245, atomRank: 2)
!1306 = !DILocation(line: 479, column: 27, scope: !1298, atomGroup: 245, atomRank: 1)
!1307 = !DILocation(line: 479, column: 51, scope: !1298, atomGroup: 246, atomRank: 2)
!1308 = !DILocation(line: 479, column: 45, scope: !1298, atomGroup: 246, atomRank: 1)
!1309 = !DILocation(line: 479, column: 69, scope: !1298, atomGroup: 247, atomRank: 2)
!1310 = !DILocation(line: 479, column: 63, scope: !1298, atomGroup: 247, atomRank: 1)
!1311 = !DILocation(line: 479, column: 33, scope: !1298, atomGroup: 251, atomRank: 2)
!1312 = !DILocation(line: 479, column: 27, scope: !1298, atomGroup: 251, atomRank: 1)
!1313 = !DILocation(line: 479, column: 51, scope: !1298, atomGroup: 252, atomRank: 2)
!1314 = !DILocation(line: 479, column: 45, scope: !1298, atomGroup: 252, atomRank: 1)
!1315 = !DILocation(line: 479, column: 69, scope: !1298, atomGroup: 253, atomRank: 2)
!1316 = !DILocation(line: 479, column: 63, scope: !1298, atomGroup: 253, atomRank: 1)
!1317 = !DILocation(line: 479, column: 72, scope: !1239)
!1318 = !DILocation(line: 477, column: 18, scope: !1240)
!1319 = !DILocation(line: 479, column: 117, scope: !1240)
!1320 = !DILocation(line: 477, column: 24, scope: !1240, atomGroup: 21, atomRank: 2)
!1321 = !DILocation(line: 477, column: 11, scope: !1240, atomGroup: 8, atomRank: 1)
!1322 = !DILocation(line: 477, column: 2, scope: !1227, atomGroup: 9, atomRank: 1)
!1323 = distinct !{!1323, !1324, !1325}
!1324 = !DILocation(line: 477, column: 2, scope: !1227)
!1325 = !DILocation(line: 479, column: 117, scope: !1227)
!1326 = !DILocation(line: 480, column: 1, scope: !1227, atomGroup: 23, atomRank: 1)
!1327 = !DISubprogram(name: "Port_TerrainCollectTriangle", scope: !1328, file: !1328, line: 17, type: !1329, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1328 = !DIFile(filename: "port/include/mod_terrain_bridge.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1329 = !DISubroutineType(types: !1330)
!1330 = !{null, !46, !46, !1331}
!1331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1332, size: 64)
!1332 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1333 = distinct !DISubprogram(name: "Port_TerrainMeshIntersects", scope: !53, file: !53, line: 466, type: !1334, scopeLine: 466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1336, keyInstructions: true)
!1334 = !DISubroutineType(types: !1335)
!1335 = !{!23, !46, !46}
!1336 = !{!1337, !1338, !1339, !1340, !1341, !1342, !1345, !1346}
!1337 = !DILocalVariable(name: "state", arg: 1, scope: !1333, file: !53, line: 466, type: !46)
!1338 = !DILocalVariable(name: "ptr", arg: 2, scope: !1333, file: !53, line: 466, type: !46)
!1339 = !DILocalVariable(name: "mesh", scope: !1333, file: !53, line: 467, type: !1235)
!1340 = !DILocalVariable(name: "i", scope: !1333, file: !53, line: 467, type: !23)
!1341 = !DILocalVariable(name: "j", scope: !1333, file: !53, line: 467, type: !23)
!1342 = !DILocalVariable(name: "p", scope: !1343, file: !53, line: 468, type: !17)
!1343 = distinct !DILexicalBlock(scope: !1344, file: !53, line: 468, column: 27)
!1344 = distinct !DILexicalBlock(scope: !1333, file: !53, line: 468, column: 2)
!1345 = !DILocalVariable(name: "v", scope: !1343, file: !53, line: 468, type: !56)
!1346 = !DILocalVariable(name: "tri", scope: !1343, file: !53, line: 468, type: !1243)
!1347 = distinct !DIAssignID()
!1348 = !DILocalVariable(name: "p", scope: !1349, file: !1350, line: 9, type: !1368)
!1349 = distinct !DILexicalBlock(scope: !1351, file: !1350, line: 9, column: 114)
!1350 = !DIFile(filename: "port/include/mod_terrain_structure.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1351 = distinct !DILexicalBlock(scope: !1352, file: !1350, line: 9, column: 91)
!1352 = distinct !DISubprogram(name: "TS_Triangle", scope: !1350, file: !1350, line: 9, type: !1353, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1359, keyInstructions: true)
!1353 = !DISubroutineType(types: !1354)
!1354 = !{!23, !1355, !1357}
!1355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1356, size: 64)
!1356 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !59)
!1357 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1358, size: 64)
!1358 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!1359 = !{!1360, !1361, !1362, !1363, !1364, !1348, !1367, !1370, !1372, !1373, !1376, !1378}
!1360 = !DILocalVariable(name: "t", arg: 1, scope: !1352, file: !1350, line: 9, type: !1355)
!1361 = !DILocalVariable(name: "v", arg: 2, scope: !1352, file: !1350, line: 9, type: !1357)
!1362 = !DILocalVariable(name: "i", scope: !1352, file: !1350, line: 9, type: !23)
!1363 = !DILocalVariable(name: "j", scope: !1352, file: !1350, line: 9, type: !23)
!1364 = !DILocalVariable(name: "s", scope: !1349, file: !1350, line: 9, type: !1365)
!1365 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1366, size: 64)
!1366 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !69)
!1367 = !DILocalVariable(name: "q", scope: !1349, file: !1350, line: 9, type: !1368)
!1368 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 768, elements: !1369)
!1369 = !{!514, !27}
!1370 = !DILocalVariable(name: "bounds", scope: !1349, file: !1350, line: 9, type: !1371)
!1371 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 128, elements: !748)
!1372 = !DILocalVariable(name: "n", scope: !1349, file: !1350, line: 9, type: !23)
!1373 = !DILocalVariable(name: "edge", scope: !1374, file: !1350, line: 10, type: !69)
!1374 = distinct !DILexicalBlock(scope: !1375, file: !1350, line: 10, column: 18)
!1375 = distinct !DILexicalBlock(scope: !1349, file: !1350, line: 10, column: 2)
!1376 = !DILocalVariable(name: "a", scope: !1374, file: !1350, line: 10, type: !1377)
!1377 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!1378 = !DILocalVariable(name: "b", scope: !1374, file: !1350, line: 10, type: !1377)
!1379 = !DILocation(line: 0, scope: !1349, inlinedAt: !1380)
!1380 = distinct !DILocation(line: 468, column: 247, scope: !1381)
!1381 = distinct !DILexicalBlock(scope: !1343, file: !53, line: 468, column: 247)
!1382 = distinct !DIAssignID()
!1383 = !DILocalVariable(name: "b", arg: 2, scope: !1384, file: !60, line: 43, type: !1377)
!1384 = distinct !DISubprogram(name: "td_bounds", scope: !60, file: !60, line: 43, type: !1385, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1387, keyInstructions: true)
!1385 = !DISubroutineType(types: !1386)
!1386 = !{null, !1365, !1377}
!1387 = !{!1388, !1383}
!1388 = !DILocalVariable(name: "s", arg: 1, scope: !1384, file: !60, line: 43, type: !1365)
!1389 = !DILocation(line: 0, scope: !1384, inlinedAt: !1390)
!1390 = distinct !DILocation(line: 9, column: 179, scope: !1349, inlinedAt: !1380)
!1391 = distinct !DIAssignID()
!1392 = distinct !DIAssignID()
!1393 = !DILocation(line: 0, scope: !1343)
!1394 = !DILocation(line: 0, scope: !1352, inlinedAt: !1380)
!1395 = !DILocation(line: 0, scope: !1333)
!1396 = !DILocation(line: 467, column: 31, scope: !1333, atomGroup: 1, atomRank: 2)
!1397 = !DILocation(line: 467, column: 47, scope: !1398, atomGroup: 2, atomRank: 2)
!1398 = distinct !DILexicalBlock(scope: !1333, file: !53, line: 467, column: 46)
!1399 = !DILocation(line: 467, column: 51, scope: !1398, atomGroup: 2, atomRank: 1)
!1400 = !DILocation(line: 467, column: 59, scope: !1398)
!1401 = !DILocation(line: 467, column: 68, scope: !1398, atomGroup: 3, atomRank: 2)
!1402 = !DILocation(line: 467, column: 71, scope: !1398, atomGroup: 3, atomRank: 1)
!1403 = !DILocation(line: 467, column: 79, scope: !1398)
!1404 = !DILocation(line: 467, column: 85, scope: !1398, atomGroup: 4, atomRank: 1)
!1405 = !DILocation(line: 468, column: 2, scope: !1333, atomGroup: 524, atomRank: 1)
!1406 = !DILocation(line: 0, scope: !469, inlinedAt: !1407)
!1407 = distinct !DILocation(line: 468, column: 54, scope: !1343)
!1408 = !DILocation(line: 182, column: 12, scope: !478, inlinedAt: !1407, atomGroup: 1, atomRank: 1)
!1409 = !DILocation(line: 468, column: 78, scope: !1343)
!1410 = !DILocation(line: 468, column: 109, scope: !1411)
!1411 = distinct !DILexicalBlock(scope: !1343, file: !53, line: 468, column: 106)
!1412 = !DILocation(line: 468, column: 114, scope: !1411)
!1413 = !DILocation(line: 468, column: 114, scope: !1411, atomGroup: 11, atomRank: 2)
!1414 = !DILocation(line: 468, column: 114, scope: !1411, atomGroup: 11, atomRank: 1)
!1415 = !DILocation(line: 184, column: 41, scope: !469, inlinedAt: !1407)
!1416 = !DILocation(line: 184, column: 62, scope: !469, inlinedAt: !1407)
!1417 = !DILocation(line: 184, column: 54, scope: !469, inlinedAt: !1407, atomGroup: 3, atomRank: 2)
!1418 = !DILocation(line: 185, column: 18, scope: !469, inlinedAt: !1407, atomGroup: 4, atomRank: 3)
!1419 = !DILocation(line: 468, column: 114, scope: !1411, atomGroup: 519, atomRank: 2)
!1420 = !DILocation(line: 468, column: 114, scope: !1411, atomGroup: 519, atomRank: 1)
!1421 = !DILocation(line: 0, scope: !429, inlinedAt: !1422)
!1422 = distinct !DILocation(line: 468, column: 135, scope: !1343)
!1423 = !DILocation(line: 168, column: 33, scope: !446, inlinedAt: !1422)
!1424 = !DILocation(line: 168, column: 68, scope: !446, inlinedAt: !1422)
!1425 = !DILocation(line: 168, column: 142, scope: !446, inlinedAt: !1422, atomGroup: 2, atomRank: 1)
!1426 = !DILocation(line: 185, column: 12, scope: !469, inlinedAt: !1407, atomGroup: 4, atomRank: 2)
!1427 = !DILocation(line: 170, column: 83, scope: !429, inlinedAt: !1422)
!1428 = !DILocation(line: 170, column: 75, scope: !429, inlinedAt: !1422, atomGroup: 3, atomRank: 2)
!1429 = !DILocation(line: 172, column: 30, scope: !429, inlinedAt: !1422)
!1430 = !DILocation(line: 172, column: 24, scope: !429, inlinedAt: !1422)
!1431 = !DILocation(line: 172, column: 20, scope: !429, inlinedAt: !1422)
!1432 = !DILocation(line: 172, column: 19, scope: !429, inlinedAt: !1422)
!1433 = !DILocation(line: 172, column: 5, scope: !429, inlinedAt: !1422)
!1434 = !DILocation(line: 173, column: 24, scope: !429, inlinedAt: !1422)
!1435 = !DILocation(line: 173, column: 20, scope: !429, inlinedAt: !1422)
!1436 = !DILocation(line: 173, column: 19, scope: !429, inlinedAt: !1422)
!1437 = !DILocation(line: 173, column: 5, scope: !429, inlinedAt: !1422)
!1438 = !DILocation(line: 174, column: 24, scope: !429, inlinedAt: !1422)
!1439 = !DILocation(line: 174, column: 20, scope: !429, inlinedAt: !1422)
!1440 = !DILocation(line: 174, column: 19, scope: !429, inlinedAt: !1422)
!1441 = !DILocation(line: 175, column: 1, scope: !429, inlinedAt: !1422)
!1442 = !DILocation(line: 468, column: 205, scope: !1443, atomGroup: 16, atomRank: 2)
!1443 = distinct !DILexicalBlock(scope: !1444, file: !53, line: 468, column: 190)
!1444 = distinct !DILexicalBlock(scope: !1343, file: !53, line: 468, column: 174)
!1445 = !DILocation(line: 468, column: 223, scope: !1443, atomGroup: 17, atomRank: 2)
!1446 = !DILocation(line: 468, column: 241, scope: !1443, atomGroup: 18, atomRank: 2)
!1447 = !DILocation(line: 468, column: 205, scope: !1443, atomGroup: 525, atomRank: 2)
!1448 = !DILocation(line: 468, column: 223, scope: !1443, atomGroup: 526, atomRank: 2)
!1449 = !DILocation(line: 468, column: 241, scope: !1443, atomGroup: 527, atomRank: 2)
!1450 = !DILocation(line: 468, column: 205, scope: !1443, atomGroup: 531, atomRank: 2)
!1451 = !DILocation(line: 468, column: 223, scope: !1443, atomGroup: 532, atomRank: 2)
!1452 = !DILocation(line: 468, column: 241, scope: !1443, atomGroup: 533, atomRank: 2)
!1453 = !DILocation(line: 0, scope: !1374, inlinedAt: !1380)
!1454 = !DILocation(line: 9, column: 68, scope: !1455, inlinedAt: !1380, atomGroup: 1, atomRank: 1)
!1455 = distinct !DILexicalBlock(scope: !1352, file: !1350, line: 9, column: 66)
!1456 = !DILocation(line: 9, column: 74, scope: !1455, inlinedAt: !1380)
!1457 = !DILocation(line: 9, column: 71, scope: !1455, inlinedAt: !1380, atomGroup: 2, atomRank: 2)
!1458 = !DILocation(line: 9, column: 68, scope: !1455, inlinedAt: !1380, atomGroup: 2, atomRank: 1)
!1459 = !DILocation(line: 9, column: 104, scope: !1351, inlinedAt: !1380)
!1460 = !DILocation(line: 9, column: 100, scope: !1351, inlinedAt: !1380, atomGroup: 341, atomRank: 1)
!1461 = !DILocation(line: 9, column: 91, scope: !1352, inlinedAt: !1380, atomGroup: 342, atomRank: 1)
!1462 = !DILocation(line: 9, column: 138, scope: !1349, inlinedAt: !1380, atomGroup: 7, atomRank: 2)
!1463 = !DILocation(line: 9, column: 141, scope: !1349, inlinedAt: !1380)
!1464 = !DILocation(line: 44, column: 17, scope: !1384, inlinedAt: !1390)
!1465 = !DILocation(line: 44, column: 23, scope: !1384, inlinedAt: !1390)
!1466 = !DILocalVariable(name: "a", arg: 1, scope: !1467, file: !60, line: 34, type: !13)
!1467 = distinct !DISubprogram(name: "td_min", scope: !60, file: !60, line: 34, type: !1468, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1470, keyInstructions: true)
!1468 = !DISubroutineType(types: !1469)
!1469 = !{!13, !13, !13}
!1470 = !{!1466, !1471}
!1471 = !DILocalVariable(name: "b", arg: 2, scope: !1467, file: !60, line: 34, type: !13)
!1472 = !DILocation(line: 0, scope: !1467, inlinedAt: !1473)
!1473 = distinct !DILocation(line: 44, column: 7, scope: !1384, inlinedAt: !1390)
!1474 = !DILocation(line: 44, column: 30, scope: !1384, inlinedAt: !1390)
!1475 = !DILocation(line: 44, column: 47, scope: !1384, inlinedAt: !1390)
!1476 = !DILocation(line: 44, column: 53, scope: !1384, inlinedAt: !1390)
!1477 = !DILocation(line: 0, scope: !1467, inlinedAt: !1478)
!1478 = distinct !DILocation(line: 44, column: 37, scope: !1384, inlinedAt: !1390)
!1479 = !DILocalVariable(name: "a", arg: 1, scope: !1480, file: !60, line: 35, type: !13)
!1480 = distinct !DISubprogram(name: "td_max", scope: !60, file: !60, line: 35, type: !1468, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1481, keyInstructions: true)
!1481 = !{!1479, !1482}
!1482 = !DILocalVariable(name: "b", arg: 2, scope: !1480, file: !60, line: 35, type: !13)
!1483 = !DILocation(line: 0, scope: !1480, inlinedAt: !1484)
!1484 = distinct !DILocation(line: 44, column: 67, scope: !1384, inlinedAt: !1390)
!1485 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1484, atomGroup: 2, atomRank: 2)
!1486 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1484, atomGroup: 2, atomRank: 1)
!1487 = !DILocation(line: 44, column: 86, scope: !1384, inlinedAt: !1390, atomGroup: 3, atomRank: 2)
!1488 = !DILocation(line: 0, scope: !1480, inlinedAt: !1489)
!1489 = distinct !DILocation(line: 44, column: 97, scope: !1384, inlinedAt: !1390)
!1490 = !DILocation(line: 0, scope: !1467, inlinedAt: !1491)
!1491 = distinct !DILocation(line: 9, column: 214, scope: !1492, inlinedAt: !1380)
!1492 = distinct !DILexicalBlock(scope: !1349, file: !1350, line: 9, column: 202)
!1493 = !DILocation(line: 0, scope: !1467, inlinedAt: !1494)
!1494 = distinct !DILocation(line: 9, column: 202, scope: !1492, inlinedAt: !1380)
!1495 = !DILocation(line: 9, column: 232, scope: !1492, inlinedAt: !1380, atomGroup: 8, atomRank: 2)
!1496 = !DILocation(line: 9, column: 242, scope: !1492, inlinedAt: !1380, atomGroup: 8, atomRank: 1)
!1497 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1489, atomGroup: 2, atomRank: 2)
!1498 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1489, atomGroup: 2, atomRank: 1)
!1499 = !DILocation(line: 44, column: 116, scope: !1384, inlinedAt: !1390, atomGroup: 4, atomRank: 2)
!1500 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1478, atomGroup: 2, atomRank: 2)
!1501 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1478, atomGroup: 2, atomRank: 1)
!1502 = !DILocation(line: 44, column: 56, scope: !1384, inlinedAt: !1390, atomGroup: 2, atomRank: 2)
!1503 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1473, atomGroup: 2, atomRank: 2)
!1504 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1473, atomGroup: 2, atomRank: 1)
!1505 = !DILocation(line: 44, column: 26, scope: !1384, inlinedAt: !1390, atomGroup: 1, atomRank: 2)
!1506 = !DILocation(line: 0, scope: !1480, inlinedAt: !1507)
!1507 = distinct !DILocation(line: 9, column: 256, scope: !1492, inlinedAt: !1380)
!1508 = !DILocation(line: 0, scope: !1480, inlinedAt: !1509)
!1509 = distinct !DILocation(line: 9, column: 244, scope: !1492, inlinedAt: !1380)
!1510 = !DILocation(line: 9, column: 274, scope: !1492, inlinedAt: !1380, atomGroup: 9, atomRank: 2)
!1511 = !DILocation(line: 0, scope: !1467, inlinedAt: !1512)
!1512 = distinct !DILocation(line: 9, column: 298, scope: !1492, inlinedAt: !1380)
!1513 = !DILocation(line: 0, scope: !1467, inlinedAt: !1514)
!1514 = distinct !DILocation(line: 9, column: 286, scope: !1492, inlinedAt: !1380)
!1515 = !DILocation(line: 9, column: 284, scope: !1492, inlinedAt: !1380, atomGroup: 9, atomRank: 1)
!1516 = !DILocation(line: 0, scope: !1480, inlinedAt: !1517)
!1517 = distinct !DILocation(line: 9, column: 340, scope: !1492, inlinedAt: !1380)
!1518 = !DILocation(line: 0, scope: !1480, inlinedAt: !1519)
!1519 = distinct !DILocation(line: 9, column: 328, scope: !1492, inlinedAt: !1380)
!1520 = !DILocalVariable(name: "n", arg: 3, scope: !1521, file: !60, line: 33, type: !23)
!1521 = distinct !DISubprogram(name: "td_copy", scope: !60, file: !60, line: 33, type: !1522, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1524, keyInstructions: true)
!1522 = !DISubroutineType(types: !1523)
!1523 = !{null, !46, !1331, !23}
!1524 = !{!1525, !1526, !1520, !1527, !1530}
!1525 = !DILocalVariable(name: "d", arg: 1, scope: !1521, file: !60, line: 33, type: !46)
!1526 = !DILocalVariable(name: "s", arg: 2, scope: !1521, file: !60, line: 33, type: !1331)
!1527 = !DILocalVariable(name: "a", scope: !1521, file: !60, line: 33, type: !1528)
!1528 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1529, size: 64)
!1529 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!1530 = !DILocalVariable(name: "b", scope: !1521, file: !60, line: 33, type: !1531)
!1531 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1532, size: 64)
!1532 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1529)
!1533 = !DILocation(line: 0, scope: !1521, inlinedAt: !1534)
!1534 = distinct !DILocation(line: 9, column: 378, scope: !1349, inlinedAt: !1380)
!1535 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 6, atomRank: 1)
!1536 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 359, atomRank: 1)
!1537 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 364, atomRank: 1)
!1538 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 369, atomRank: 1)
!1539 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 374, atomRank: 1)
!1540 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 379, atomRank: 1)
!1541 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 384, atomRank: 1)
!1542 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 389, atomRank: 1)
!1543 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 394, atomRank: 1)
!1544 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 399, atomRank: 1)
!1545 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 404, atomRank: 1)
!1546 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 409, atomRank: 1)
!1547 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 414, atomRank: 1)
!1548 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 419, atomRank: 1)
!1549 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 424, atomRank: 1)
!1550 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 429, atomRank: 1)
!1551 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 434, atomRank: 1)
!1552 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 439, atomRank: 1)
!1553 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 444, atomRank: 1)
!1554 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 449, atomRank: 1)
!1555 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 454, atomRank: 1)
!1556 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 459, atomRank: 1)
!1557 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 464, atomRank: 1)
!1558 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 469, atomRank: 1)
!1559 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 474, atomRank: 1)
!1560 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 479, atomRank: 1)
!1561 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 484, atomRank: 1)
!1562 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 489, atomRank: 1)
!1563 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 494, atomRank: 1)
!1564 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 499, atomRank: 1)
!1565 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 504, atomRank: 1)
!1566 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 509, atomRank: 1)
!1567 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !1534, atomGroup: 514, atomRank: 1)
!1568 = !DILocation(line: 9, column: 396, scope: !1349, inlinedAt: !1380, atomGroup: 13, atomRank: 2)
!1569 = !DILocation(line: 9, column: 419, scope: !1570, inlinedAt: !1380, atomGroup: 14, atomRank: 2)
!1570 = distinct !DILexicalBlock(scope: !1349, file: !1350, line: 9, column: 418)
!1571 = !DILocation(line: 9, column: 419, scope: !1570, inlinedAt: !1380, atomGroup: 14, atomRank: 1)
!1572 = !DILocation(line: 9, column: 433, scope: !1349, inlinedAt: !1380, atomGroup: 16, atomRank: 2)
!1573 = !DILocation(line: 9, column: 456, scope: !1574, inlinedAt: !1380, atomGroup: 17, atomRank: 2)
!1574 = distinct !DILexicalBlock(scope: !1349, file: !1350, line: 9, column: 455)
!1575 = !DILocation(line: 9, column: 456, scope: !1574, inlinedAt: !1380, atomGroup: 17, atomRank: 1)
!1576 = !DILocation(line: 10, column: 11, scope: !1375, inlinedAt: !1380, atomGroup: 20, atomRank: 1)
!1577 = !DILocation(line: 10, column: 2, scope: !1349, inlinedAt: !1380, atomGroup: 21, atomRank: 1)
!1578 = !DILocation(line: 10, scope: !1349, inlinedAt: !1380, atomGroup: 19, atomRank: 1)
!1579 = !DILocation(line: 10, column: 19, scope: !1374, inlinedAt: !1380)
!1580 = !DILocation(line: 10, column: 26, scope: !1374, inlinedAt: !1380, atomGroup: 22, atomRank: 1)
!1581 = distinct !DIAssignID()
!1582 = distinct !DIAssignID()
!1583 = !DILocation(line: 10, column: 43, scope: !1374, inlinedAt: !1380)
!1584 = !DILocation(line: 10, column: 55, scope: !1374, inlinedAt: !1380)
!1585 = !DILocation(line: 10, column: 76, scope: !1586, inlinedAt: !1380)
!1586 = distinct !DILexicalBlock(scope: !1374, file: !1350, line: 10, column: 65)
!1587 = !DILocation(line: 10, column: 81, scope: !1586, inlinedAt: !1380)
!1588 = !DILocation(line: 10, column: 65, scope: !1586, inlinedAt: !1380)
!1589 = !DILocation(line: 10, column: 92, scope: !1586, inlinedAt: !1380)
!1590 = !DILocation(line: 10, column: 97, scope: !1586, inlinedAt: !1380)
!1591 = !DILocation(line: 10, column: 86, scope: !1586, inlinedAt: !1380, atomGroup: 25, atomRank: 2)
!1592 = !DILocation(line: 10, column: 86, scope: !1586, inlinedAt: !1380, atomGroup: 25, atomRank: 1)
!1593 = !DILocation(line: 10, column: 58, scope: !1374, inlinedAt: !1380)
!1594 = !DILocation(line: 10, column: 51, scope: !1374, inlinedAt: !1380)
!1595 = !DILocation(line: 10, column: 128, scope: !1374, inlinedAt: !1380, atomGroup: 27, atomRank: 1)
!1596 = distinct !DIAssignID()
!1597 = !DILocation(line: 10, column: 141, scope: !1374, inlinedAt: !1380, atomGroup: 28, atomRank: 1)
!1598 = distinct !DIAssignID()
!1599 = !DILocation(line: 10, column: 155, scope: !1374, inlinedAt: !1380, atomGroup: 29, atomRank: 2)
!1600 = !DILocation(line: 10, column: 154, scope: !1374, inlinedAt: !1380, atomGroup: 29, atomRank: 1)
!1601 = distinct !DIAssignID()
!1602 = !DILocation(line: 10, column: 168, scope: !1374, inlinedAt: !1380)
!1603 = !DILocation(line: 10, column: 168, scope: !1374, inlinedAt: !1380, atomGroup: 30, atomRank: 2)
!1604 = !DILocation(line: 10, column: 167, scope: !1374, inlinedAt: !1380, atomGroup: 30, atomRank: 1)
!1605 = distinct !DIAssignID()
!1606 = !DILocalVariable(name: "p", arg: 1, scope: !1607, file: !60, line: 47, type: !1365)
!1607 = distinct !DISubprogram(name: "td_spine_dist", scope: !60, file: !60, line: 47, type: !1608, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1610, keyInstructions: true)
!1608 = !DISubroutineType(types: !1609)
!1609 = !{!13, !1365, !1365}
!1610 = !{!1606, !1611, !1612, !1613, !1614, !1616, !1617, !1618, !1619, !1620, !1623}
!1611 = !DILocalVariable(name: "q", arg: 2, scope: !1607, file: !60, line: 47, type: !1365)
!1612 = !DILocalVariable(name: "d", scope: !1607, file: !60, line: 48, type: !13)
!1613 = !DILocalVariable(name: "e", scope: !1607, file: !60, line: 48, type: !13)
!1614 = !DILocalVariable(name: "rx", scope: !1615, file: !60, line: 50, type: !13)
!1615 = distinct !DILexicalBlock(scope: !1607, file: !60, line: 50, column: 2)
!1616 = !DILocalVariable(name: "rz", scope: !1615, file: !60, line: 50, type: !13)
!1617 = !DILocalVariable(name: "sx", scope: !1615, file: !60, line: 50, type: !13)
!1618 = !DILocalVariable(name: "sz", scope: !1615, file: !60, line: 50, type: !13)
!1619 = !DILocalVariable(name: "den", scope: !1615, file: !60, line: 50, type: !13)
!1620 = !DILocalVariable(name: "t", scope: !1621, file: !60, line: 51, type: !13)
!1621 = distinct !DILexicalBlock(scope: !1622, file: !60, line: 51, column: 36)
!1622 = distinct !DILexicalBlock(scope: !1615, file: !60, line: 51, column: 6)
!1623 = !DILocalVariable(name: "u", scope: !1621, file: !60, line: 51, type: !13)
!1624 = !DILocation(line: 0, scope: !1607, inlinedAt: !1625)
!1625 = distinct !DILocation(line: 10, column: 176, scope: !1626, inlinedAt: !1380)
!1626 = distinct !DILexicalBlock(scope: !1374, file: !1350, line: 10, column: 176)
!1627 = !DILocation(line: 49, column: 4, scope: !1607, inlinedAt: !1625, atomGroup: 2, atomRank: 2)
!1628 = !DILocation(line: 49, column: 32, scope: !1629, inlinedAt: !1625, atomGroup: 3, atomRank: 2)
!1629 = distinct !DILexicalBlock(scope: !1607, file: !60, line: 49, column: 31)
!1630 = !DILocation(line: 49, column: 32, scope: !1629, inlinedAt: !1625, atomGroup: 3, atomRank: 1)
!1631 = !DILocation(line: 49, column: 55, scope: !1607, inlinedAt: !1625)
!1632 = !DILocation(line: 49, column: 61, scope: !1607, inlinedAt: !1625)
!1633 = !DILocation(line: 49, column: 41, scope: !1607, inlinedAt: !1625, atomGroup: 5, atomRank: 2)
!1634 = !DILocation(line: 49, column: 69, scope: !1635, inlinedAt: !1625, atomGroup: 6, atomRank: 2)
!1635 = distinct !DILexicalBlock(scope: !1607, file: !60, line: 49, column: 68)
!1636 = !DILocation(line: 49, column: 69, scope: !1635, inlinedAt: !1625, atomGroup: 6, atomRank: 1)
!1637 = !DILocation(line: 49, column: 92, scope: !1607, inlinedAt: !1625)
!1638 = !DILocation(line: 49, column: 98, scope: !1607, inlinedAt: !1625)
!1639 = !DILocation(line: 49, column: 78, scope: !1607, inlinedAt: !1625, atomGroup: 8, atomRank: 2)
!1640 = !DILocation(line: 49, column: 106, scope: !1641, inlinedAt: !1625, atomGroup: 9, atomRank: 2)
!1641 = distinct !DILexicalBlock(scope: !1607, file: !60, line: 49, column: 105)
!1642 = !DILocation(line: 49, column: 106, scope: !1641, inlinedAt: !1625, atomGroup: 9, atomRank: 1)
!1643 = !DILocation(line: 50, column: 17, scope: !1615, inlinedAt: !1625, atomGroup: 11, atomRank: 2)
!1644 = !DILocation(line: 0, scope: !1615, inlinedAt: !1625)
!1645 = !DILocation(line: 50, column: 32, scope: !1615, inlinedAt: !1625, atomGroup: 12, atomRank: 2)
!1646 = !DILocation(line: 50, column: 47, scope: !1615, inlinedAt: !1625, atomGroup: 13, atomRank: 2)
!1647 = !DILocation(line: 50, column: 62, scope: !1615, inlinedAt: !1625, atomGroup: 14, atomRank: 2)
!1648 = !DILocation(line: 50, column: 75, scope: !1615, inlinedAt: !1625)
!1649 = !DILocation(line: 50, column: 81, scope: !1615, inlinedAt: !1625)
!1650 = !DILocation(line: 50, column: 78, scope: !1615, inlinedAt: !1625, atomGroup: 15, atomRank: 2)
!1651 = !DILocation(line: 51, column: 6, scope: !1622, inlinedAt: !1625)
!1652 = !DILocation(line: 51, column: 21, scope: !1622, inlinedAt: !1625, atomGroup: 16, atomRank: 2)
!1653 = !DILocation(line: 51, column: 21, scope: !1622, inlinedAt: !1625, atomGroup: 16, atomRank: 1)
!1654 = !DILocation(line: 51, column: 56, scope: !1621, inlinedAt: !1625)
!1655 = !DILocation(line: 51, column: 52, scope: !1621, inlinedAt: !1625)
!1656 = !DILocation(line: 51, column: 59, scope: !1621, inlinedAt: !1625)
!1657 = !DILocation(line: 51, column: 73, scope: !1621, inlinedAt: !1625)
!1658 = !DILocation(line: 51, column: 69, scope: !1621, inlinedAt: !1625)
!1659 = !DILocation(line: 51, column: 76, scope: !1621, inlinedAt: !1625)
!1660 = !DILocation(line: 51, column: 62, scope: !1621, inlinedAt: !1625)
!1661 = !DILocation(line: 51, column: 80, scope: !1621, inlinedAt: !1625, atomGroup: 17, atomRank: 2)
!1662 = !DILocation(line: 0, scope: !1621, inlinedAt: !1625)
!1663 = !DILocation(line: 51, column: 101, scope: !1621, inlinedAt: !1625)
!1664 = !DILocation(line: 51, column: 118, scope: !1621, inlinedAt: !1625)
!1665 = !DILocation(line: 51, column: 104, scope: !1621, inlinedAt: !1625)
!1666 = !DILocation(line: 51, column: 122, scope: !1621, inlinedAt: !1625, atomGroup: 18, atomRank: 2)
!1667 = !DILocation(line: 51, column: 131, scope: !1668, inlinedAt: !1625, atomGroup: 19, atomRank: 2)
!1668 = distinct !DILexicalBlock(scope: !1621, file: !60, line: 51, column: 130)
!1669 = !DILocation(line: 51, column: 134, scope: !1668, inlinedAt: !1625, atomGroup: 19, atomRank: 1)
!1670 = !DILocation(line: 51, column: 157, scope: !1621, inlinedAt: !1625)
!1671 = !DILocation(line: 52, column: 9, scope: !1607, inlinedAt: !1625, atomGroup: 25, atomRank: 2)
!1672 = !DILocation(line: 10, column: 203, scope: !1626, inlinedAt: !1380)
!1673 = !DILocation(line: 10, column: 204, scope: !1626, inlinedAt: !1380)
!1674 = !DILocation(line: 10, column: 198, scope: !1626, inlinedAt: !1380, atomGroup: 31, atomRank: 2)
!1675 = !DILocation(line: 10, column: 228, scope: !1375, inlinedAt: !1380)
!1676 = !DILocation(line: 11, column: 22, scope: !1677, inlinedAt: !1380)
!1677 = distinct !DILexicalBlock(scope: !1349, file: !1350, line: 11, column: 5)
!1678 = !DILocation(line: 11, column: 28, scope: !1677, inlinedAt: !1380)
!1679 = !DILocation(line: 11, column: 5, scope: !1677, inlinedAt: !1380)
!1680 = !DILocation(line: 11, column: 5, scope: !1677, inlinedAt: !1380, atomGroup: 35, atomRank: 2)
!1681 = !DILocation(line: 11, column: 31, scope: !1677, inlinedAt: !1380, atomGroup: 35, atomRank: 1)
!1682 = !DILocation(line: 11, column: 50, scope: !1677, inlinedAt: !1380)
!1683 = !DILocation(line: 11, column: 56, scope: !1677, inlinedAt: !1380)
!1684 = !DILocation(line: 11, column: 33, scope: !1677, inlinedAt: !1380)
!1685 = !DILocation(line: 11, column: 33, scope: !1677, inlinedAt: !1380, atomGroup: 36, atomRank: 2)
!1686 = !DILocation(line: 11, column: 31, scope: !1677, inlinedAt: !1380, atomGroup: 36, atomRank: 1)
!1687 = !DILocation(line: 12, column: 2, scope: !1351, inlinedAt: !1380)
!1688 = !DILocation(line: 9, column: 111, scope: !1351, inlinedAt: !1380, atomGroup: 38, atomRank: 2)
!1689 = !DILocation(line: 9, column: 100, scope: !1351, inlinedAt: !1380, atomGroup: 5, atomRank: 1)
!1690 = !DILocation(line: 9, column: 91, scope: !1352, inlinedAt: !1380, atomGroup: 6, atomRank: 1)
!1691 = distinct !{!1691, !1692, !1693}
!1692 = !DILocation(line: 9, column: 91, scope: !1352, inlinedAt: !1380)
!1693 = !DILocation(line: 12, column: 2, scope: !1352, inlinedAt: !1380)
!1694 = !DILocation(line: 468, column: 279, scope: !1344)
!1695 = !DILocation(line: 468, column: 24, scope: !1344, atomGroup: 23, atomRank: 2)
!1696 = !DILocation(line: 468, column: 18, scope: !1344)
!1697 = !DILocation(line: 468, column: 11, scope: !1344, atomGroup: 8, atomRank: 1)
!1698 = !DILocation(line: 468, column: 2, scope: !1333, atomGroup: 9, atomRank: 1)
!1699 = distinct !{!1699, !1700, !1701}
!1700 = !DILocation(line: 468, column: 2, scope: !1333)
!1701 = !DILocation(line: 468, column: 279, scope: !1333)
!1702 = !DILocation(line: 469, column: 1, scope: !1333, atomGroup: 26, atomRank: 1)
!1703 = distinct !DISubprogram(name: "ColMesh_TerrainWalls", scope: !53, file: !53, line: 471, type: !1704, scopeLine: 471, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1706, keyInstructions: true)
!1704 = !DISubroutineType(types: !1705)
!1705 = !{!22, !119, !46, !88}
!1706 = !{!1707, !1708, !1709, !1710, !1711}
!1707 = !DILocalVariable(name: "box", arg: 1, scope: !1703, file: !53, line: 471, type: !119)
!1708 = !DILocalVariable(name: "ctx", arg: 2, scope: !1703, file: !53, line: 471, type: !46)
!1709 = !DILocalVariable(name: "cb", arg: 3, scope: !1703, file: !53, line: 471, type: !88)
!1710 = !DILocalVariable(name: "b", scope: !1703, file: !53, line: 472, type: !1371)
!1711 = !DILocalVariable(name: "t0", scope: !1703, file: !53, line: 472, type: !47)
!1712 = distinct !DIAssignID()
!1713 = !DILocation(line: 0, scope: !1703)
!1714 = !DILocation(line: 472, column: 2, scope: !1703)
!1715 = !DILocation(line: 472, column: 14, scope: !1703, atomGroup: 1, atomRank: 2)
!1716 = !DILocation(line: 472, column: 13, scope: !1703, atomGroup: 1, atomRank: 1)
!1717 = distinct !DIAssignID()
!1718 = !DILocation(line: 472, column: 13, scope: !1703)
!1719 = !DILocation(line: 472, column: 26, scope: !1703)
!1720 = !DILocation(line: 472, column: 26, scope: !1703, atomGroup: 1, atomRank: 2)
!1721 = distinct !DIAssignID()
!1722 = !DILocation(line: 472, column: 43, scope: !1703)
!1723 = !DILocation(line: 472, column: 38, scope: !1703, atomGroup: 1, atomRank: 2)
!1724 = distinct !DIAssignID()
!1725 = !DILocation(line: 472, column: 50, scope: !1703)
!1726 = !DILocation(line: 472, column: 50, scope: !1703, atomGroup: 1, atomRank: 2)
!1727 = distinct !DIAssignID()
!1728 = !DILocation(line: 473, column: 6, scope: !1729)
!1729 = distinct !DILexicalBlock(scope: !1703, file: !53, line: 473, column: 5)
!1730 = !DILocation(line: 473, column: 6, scope: !1729, atomGroup: 2, atomRank: 2)
!1731 = !DILocation(line: 473, column: 5, scope: !1729, atomGroup: 2, atomRank: 1)
!1732 = !DILocation(line: 474, column: 14, scope: !1703, atomGroup: 4, atomRank: 2)
!1733 = !DILocation(line: 474, column: 13, scope: !1703, atomGroup: 4, atomRank: 1)
!1734 = !DILocation(line: 474, column: 32, scope: !1703, atomGroup: 5, atomRank: 1)
!1735 = !DILocation(line: 474, column: 52, scope: !1703, atomGroup: 6, atomRank: 2)
!1736 = !DILocation(line: 474, column: 51, scope: !1703, atomGroup: 6, atomRank: 1)
!1737 = !DILocation(line: 474, column: 71, scope: !1703, atomGroup: 7, atomRank: 1)
!1738 = !DILocation(line: 474, column: 96, scope: !1703, atomGroup: 8, atomRank: 1)
!1739 = !DILocation(line: 475, column: 5, scope: !1703, atomGroup: 9, atomRank: 2)
!1740 = !DILocation(line: 475, column: 27, scope: !1703)
!1741 = !DILocation(line: 475, column: 87, scope: !1703)
!1742 = !DILocation(line: 475, column: 120, scope: !1703, atomGroup: 10, atomRank: 2)
!1743 = !DILocation(line: 475, column: 113, scope: !1703, atomGroup: 10, atomRank: 1)
!1744 = !DILocation(line: 476, column: 1, scope: !1703)
!1745 = !DILocation(line: 476, column: 1, scope: !1703, atomGroup: 11, atomRank: 1)
!1746 = !DISubprogram(name: "Port_TerrainSnapshot", scope: !1328, file: !1328, line: 6, type: !1747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1747 = !DISubroutineType(types: !1748)
!1748 = !{!23, !46}
!1749 = !DISubprogram(name: "Port_TerrainProfNow", scope: !53, file: !53, line: 470, type: !1750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1750 = !DISubroutineType(types: !1751)
!1751 = !{!47}
!1752 = !DISubprogram(name: "Port_TerrainWalls", scope: !1328, file: !1328, line: 18, type: !1753, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1753 = !DISubroutineType(types: !1754)
!1754 = !{!23, !46, !1331, !1755, !46}
!1755 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1756, size: 64)
!1756 = !DISubroutineType(types: !1757)
!1757 = !{null, !1357, !46}
!1758 = distinct !DISubprogram(name: "td_collision_emit", scope: !53, file: !53, line: 446, type: !1756, scopeLine: 446, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1759, keyInstructions: true)
!1759 = !{!1760, !1761, !1762, !1763, !1764, !1765, !1766, !1767, !1768, !1769, !1770, !1771, !1772, !1776, !1777, !1778, !1779, !1783, !1789, !1790, !1792, !1793}
!1760 = !DILocalVariable(name: "v", arg: 1, scope: !1758, file: !53, line: 446, type: !1357)
!1761 = !DILocalVariable(name: "user", arg: 2, scope: !1758, file: !53, line: 446, type: !46)
!1762 = !DILocalVariable(name: "node", scope: !1758, file: !53, line: 447, type: !30)
!1763 = !DILocalVariable(name: "a", scope: !1758, file: !53, line: 447, type: !5)
!1764 = !DILocalVariable(name: "b", scope: !1758, file: !53, line: 447, type: !5)
!1765 = !DILocalVariable(name: "c", scope: !1758, file: !53, line: 447, type: !5)
!1766 = !DILocalVariable(name: "old", scope: !1758, file: !53, line: 447, type: !91)
!1767 = !DILocalVariable(name: "x", scope: !1758, file: !53, line: 447, type: !13)
!1768 = !DILocalVariable(name: "y", scope: !1758, file: !53, line: 447, type: !13)
!1769 = !DILocalVariable(name: "z", scope: !1758, file: !53, line: 447, type: !13)
!1770 = !DILocalVariable(name: "l", scope: !1758, file: !53, line: 447, type: !13)
!1771 = !DILocalVariable(name: "j", scope: !1758, file: !53, line: 447, type: !23)
!1772 = !DILocalVariable(name: "prepared", scope: !1758, file: !53, line: 450, type: !1773)
!1773 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 320, elements: !1774)
!1774 = !{!1775}
!1775 = !DISubrange(count: 10)
!1776 = !DILocalVariable(name: "preparedState", scope: !1758, file: !53, line: 450, type: !23)
!1777 = !DILocalVariable(name: "skipRay", scope: !1758, file: !53, line: 450, type: !23)
!1778 = !DILocalVariable(name: "fastBox", scope: !1758, file: !53, line: 453, type: !23)
!1779 = !DILocalVariable(name: "earlyBounds", scope: !1758, file: !53, line: 453, type: !1780)
!1780 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 192, elements: !1781)
!1781 = !{!1782}
!1782 = !DISubrange(count: 6)
!1783 = !DILocalVariable(name: "__r2l1", scope: !1784, file: !53, line: 459, type: !13)
!1784 = distinct !DILexicalBlock(scope: !1785, file: !53, line: 459, column: 36)
!1785 = distinct !DILexicalBlock(scope: !1786, file: !53, line: 459, column: 18)
!1786 = distinct !DILexicalBlock(scope: !1787, file: !53, line: 459, column: 2)
!1787 = distinct !DILexicalBlock(scope: !1788, file: !53, line: 458, column: 101)
!1788 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 458, column: 5)
!1789 = !DILocalVariable(name: "__r2l2", scope: !1784, file: !53, line: 459, type: !13)
!1790 = !DILocalVariable(name: "__r2l3", scope: !1791, file: !53, line: 459, type: !13)
!1791 = distinct !DILexicalBlock(scope: !1785, file: !53, line: 459, column: 231)
!1792 = !DILocalVariable(name: "__r2l4", scope: !1791, file: !53, line: 459, type: !13)
!1793 = !DILocalVariable(name: "t0", scope: !1794, file: !53, line: 471, type: !47)
!1794 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 471, column: 32)
!1795 = distinct !DIAssignID()
!1796 = !DILocation(line: 0, scope: !1758)
!1797 = distinct !DIAssignID()
!1798 = distinct !DIAssignID()
!1799 = !DILocation(line: 447, column: 2, scope: !1758)
!1800 = !DILocation(line: 447, column: 132, scope: !1758, atomGroup: 4, atomRank: 2)
!1801 = !DILocation(line: 450, column: 2, scope: !1758)
!1802 = !DILocation(line: 450, column: 8, scope: !1758, atomGroup: 5, atomRank: 1)
!1803 = distinct !DIAssignID()
!1804 = !DILocation(line: 451, column: 26, scope: !1805, atomGroup: 9, atomRank: 2)
!1805 = distinct !DILexicalBlock(scope: !1806, file: !53, line: 451, column: 18)
!1806 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 451, column: 2)
!1807 = !DILocation(line: 451, column: 25, scope: !1805, atomGroup: 9, atomRank: 1)
!1808 = !DILocation(line: 451, column: 41, scope: !1805)
!1809 = !DILocation(line: 451, column: 41, scope: !1805, atomGroup: 10, atomRank: 2)
!1810 = !DILocation(line: 451, column: 40, scope: !1805, atomGroup: 10, atomRank: 1)
!1811 = !DILocation(line: 451, column: 58, scope: !1805)
!1812 = !DILocation(line: 451, column: 58, scope: !1805, atomGroup: 11, atomRank: 2)
!1813 = !DILocation(line: 451, column: 57, scope: !1805, atomGroup: 11, atomRank: 1)
!1814 = !DILocation(line: 451, column: 74, scope: !1805, atomGroup: 12, atomRank: 1)
!1815 = !DILocation(line: 451, column: 26, scope: !1805)
!1816 = !DILocation(line: 451, column: 26, scope: !1805, atomGroup: 546, atomRank: 2)
!1817 = !DILocation(line: 451, column: 25, scope: !1805, atomGroup: 546, atomRank: 1)
!1818 = !DILocation(line: 451, column: 41, scope: !1805, atomGroup: 547, atomRank: 2)
!1819 = !DILocation(line: 451, column: 40, scope: !1805, atomGroup: 547, atomRank: 1)
!1820 = !DILocation(line: 451, column: 58, scope: !1805, atomGroup: 548, atomRank: 2)
!1821 = !DILocation(line: 451, column: 57, scope: !1805, atomGroup: 548, atomRank: 1)
!1822 = !DILocation(line: 451, column: 74, scope: !1805, atomGroup: 549, atomRank: 1)
!1823 = !DILocation(line: 451, column: 26, scope: !1805, atomGroup: 553, atomRank: 2)
!1824 = !DILocation(line: 451, column: 25, scope: !1805, atomGroup: 553, atomRank: 1)
!1825 = !DILocation(line: 451, column: 41, scope: !1805, atomGroup: 554, atomRank: 2)
!1826 = !DILocation(line: 451, column: 40, scope: !1805, atomGroup: 554, atomRank: 1)
!1827 = !DILocation(line: 451, column: 58, scope: !1805, atomGroup: 555, atomRank: 2)
!1828 = !DILocation(line: 451, column: 57, scope: !1805, atomGroup: 555, atomRank: 1)
!1829 = !DILocation(line: 451, column: 74, scope: !1805, atomGroup: 556, atomRank: 1)
!1830 = !DILocation(line: 453, column: 14, scope: !1758)
!1831 = !DILocation(line: 453, column: 141, scope: !1758)
!1832 = !DILocation(line: 453, column: 112, scope: !1758, atomGroup: 15, atomRank: 2)
!1833 = !DILocation(line: 454, column: 6, scope: !1834, atomGroup: 16, atomRank: 2)
!1834 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 454, column: 5)
!1835 = !DILocation(line: 454, column: 5, scope: !1834, atomGroup: 16, atomRank: 1)
!1836 = !DILocation(line: 455, column: 27, scope: !1758)
!1837 = !DILocation(line: 455, column: 20, scope: !1758)
!1838 = !DILocation(line: 455, column: 41, scope: !1758, atomGroup: 20, atomRank: 2)
!1839 = !DILocation(line: 455, column: 63, scope: !1758, atomGroup: 20, atomRank: 1)
!1840 = !DILocation(line: 455, column: 92, scope: !1758)
!1841 = !DILocation(line: 455, column: 65, scope: !1758)
!1842 = !DILocation(line: 455, column: 63, scope: !1758)
!1843 = !DILocation(line: 456, column: 5, scope: !1844, atomGroup: 21, atomRank: 1)
!1844 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 456, column: 5)
!1845 = !DILocation(line: 457, column: 16, scope: !1758, atomGroup: 23, atomRank: 2)
!1846 = !DILocation(line: 458, column: 5, scope: !1788, atomGroup: 24, atomRank: 2)
!1847 = !DILocation(line: 458, column: 5, scope: !1788, atomGroup: 24, atomRank: 1)
!1848 = !DILocation(line: 458, column: 53, scope: !1849, atomGroup: 28, atomRank: 2)
!1849 = distinct !DILexicalBlock(scope: !1850, file: !53, line: 458, column: 36)
!1850 = distinct !DILexicalBlock(scope: !1851, file: !53, line: 458, column: 20)
!1851 = distinct !DILexicalBlock(scope: !1788, file: !53, line: 458, column: 19)
!1852 = !DILocation(line: 458, column: 52, scope: !1849, atomGroup: 28, atomRank: 1)
!1853 = !DILocation(line: 458, column: 81, scope: !1849)
!1854 = !DILocation(line: 458, column: 81, scope: !1849, atomGroup: 29, atomRank: 2)
!1855 = !DILocation(line: 458, column: 80, scope: !1849, atomGroup: 29, atomRank: 1)
!1856 = !DILocation(line: 458, column: 53, scope: !1849)
!1857 = !DILocation(line: 458, column: 53, scope: !1849, atomGroup: 560, atomRank: 2)
!1858 = !DILocation(line: 458, column: 37, scope: !1849)
!1859 = !DILocation(line: 458, column: 52, scope: !1849, atomGroup: 560, atomRank: 1)
!1860 = !DILocation(line: 458, column: 81, scope: !1849, atomGroup: 561, atomRank: 2)
!1861 = !DILocation(line: 458, column: 65, scope: !1849)
!1862 = !DILocation(line: 458, column: 80, scope: !1849, atomGroup: 561, atomRank: 1)
!1863 = !DILocation(line: 458, column: 53, scope: !1849, atomGroup: 565, atomRank: 2)
!1864 = !DILocation(line: 458, column: 52, scope: !1849, atomGroup: 565, atomRank: 1)
!1865 = !DILocation(line: 458, column: 81, scope: !1849, atomGroup: 566, atomRank: 2)
!1866 = !DILocation(line: 458, column: 80, scope: !1849, atomGroup: 566, atomRank: 1)
!1867 = !DILocation(line: 464, column: 5, scope: !1868)
!1868 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 464, column: 5)
!1869 = !DILocation(line: 459, column: 67, scope: !1784)
!1870 = !DILocation(line: 459, column: 98, scope: !1784)
!1871 = !DILocation(line: 0, scope: !1467, inlinedAt: !1872)
!1872 = distinct !DILocation(line: 459, column: 60, scope: !1784)
!1873 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1872, atomGroup: 2, atomRank: 2)
!1874 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1872, atomGroup: 2, atomRank: 1)
!1875 = !DILocation(line: 0, scope: !1784)
!1876 = !DILocation(line: 459, column: 154, scope: !1784, atomGroup: 37, atomRank: 2)
!1877 = !DILocation(line: 0, scope: !1467, inlinedAt: !1878)
!1878 = distinct !DILocation(line: 459, column: 187, scope: !1784)
!1879 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1878, atomGroup: 2, atomRank: 2)
!1880 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1878, atomGroup: 2, atomRank: 1)
!1881 = !DILocation(line: 459, column: 34, scope: !1785, atomGroup: 35, atomRank: 1)
!1882 = !DILocation(line: 0, scope: !1480, inlinedAt: !1883)
!1883 = distinct !DILocation(line: 459, column: 255, scope: !1791)
!1884 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1883, atomGroup: 2, atomRank: 2)
!1885 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1883, atomGroup: 2, atomRank: 1)
!1886 = !DILocation(line: 0, scope: !1791)
!1887 = !DILocation(line: 0, scope: !1480, inlinedAt: !1888)
!1888 = distinct !DILocation(line: 459, column: 382, scope: !1791)
!1889 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1888, atomGroup: 2, atomRank: 2)
!1890 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1888, atomGroup: 2, atomRank: 1)
!1891 = !DILocation(line: 459, column: 229, scope: !1785, atomGroup: 38, atomRank: 1)
!1892 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1872, atomGroup: 570, atomRank: 2)
!1893 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1872, atomGroup: 570, atomRank: 1)
!1894 = !DILocation(line: 459, column: 154, scope: !1784, atomGroup: 571, atomRank: 2)
!1895 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1878, atomGroup: 572, atomRank: 2)
!1896 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1878, atomGroup: 572, atomRank: 1)
!1897 = !DILocation(line: 459, column: 19, scope: !1785)
!1898 = !DILocation(line: 459, column: 34, scope: !1785, atomGroup: 573, atomRank: 1)
!1899 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1883, atomGroup: 574, atomRank: 2)
!1900 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1883, atomGroup: 574, atomRank: 1)
!1901 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1888, atomGroup: 575, atomRank: 2)
!1902 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1888, atomGroup: 575, atomRank: 1)
!1903 = !DILocation(line: 459, column: 214, scope: !1785)
!1904 = !DILocation(line: 459, column: 229, scope: !1785, atomGroup: 576, atomRank: 1)
!1905 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1872, atomGroup: 580, atomRank: 2)
!1906 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1872, atomGroup: 580, atomRank: 1)
!1907 = !DILocation(line: 459, column: 154, scope: !1784, atomGroup: 581, atomRank: 2)
!1908 = !DILocation(line: 34, column: 46, scope: !1467, inlinedAt: !1878, atomGroup: 582, atomRank: 2)
!1909 = !DILocation(line: 34, column: 45, scope: !1467, inlinedAt: !1878, atomGroup: 582, atomRank: 1)
!1910 = !DILocation(line: 459, column: 34, scope: !1785, atomGroup: 583, atomRank: 1)
!1911 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1883, atomGroup: 584, atomRank: 2)
!1912 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1883, atomGroup: 584, atomRank: 1)
!1913 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !1888, atomGroup: 585, atomRank: 2)
!1914 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !1888, atomGroup: 585, atomRank: 1)
!1915 = !DILocation(line: 459, column: 229, scope: !1785, atomGroup: 586, atomRank: 1)
!1916 = !DILocation(line: 463, column: 30, scope: !1917, atomGroup: 46, atomRank: 1)
!1917 = distinct !DILexicalBlock(scope: !1918, file: !53, line: 463, column: 18)
!1918 = distinct !DILexicalBlock(scope: !1787, file: !53, line: 463, column: 2)
!1919 = !DILocation(line: 463, column: 47, scope: !1917)
!1920 = !DILocation(line: 463, column: 60, scope: !1917, atomGroup: 47, atomRank: 1)
!1921 = !DILocation(line: 463, column: 19, scope: !1917)
!1922 = !DILocation(line: 463, column: 30, scope: !1917, atomGroup: 590, atomRank: 1)
!1923 = !DILocation(line: 463, column: 60, scope: !1917, atomGroup: 591, atomRank: 1)
!1924 = !DILocation(line: 463, column: 30, scope: !1917, atomGroup: 595, atomRank: 1)
!1925 = !DILocation(line: 463, column: 60, scope: !1917, atomGroup: 596, atomRank: 1)
!1926 = !DILocation(line: 463, column: 78, scope: !1787)
!1927 = !DILocation(line: 464, column: 5, scope: !1868, atomGroup: 50, atomRank: 2)
!1928 = !DILocation(line: 464, column: 16, scope: !1868, atomGroup: 50, atomRank: 1)
!1929 = !DILocation(line: 464, column: 41, scope: !1868)
!1930 = !DILocation(line: 0, scope: !1019, inlinedAt: !1931)
!1931 = distinct !DILocation(line: 464, column: 19, scope: !1868)
!1932 = !DILocation(line: 0, scope: !697, inlinedAt: !1933)
!1933 = distinct !DILocation(line: 387, column: 12, scope: !1019, inlinedAt: !1931)
!1934 = !DILocation(line: 266, column: 11, scope: !706, inlinedAt: !1933)
!1935 = !DILocation(line: 266, column: 21, scope: !706, inlinedAt: !1933, atomGroup: 2, atomRank: 2)
!1936 = !DILocation(line: 266, column: 34, scope: !706, inlinedAt: !1933, atomGroup: 2, atomRank: 1)
!1937 = !DILocation(line: 266, column: 42, scope: !706, inlinedAt: !1933)
!1938 = !DILocation(line: 266, column: 39, scope: !706, inlinedAt: !1933)
!1939 = !DILocation(line: 266, column: 49, scope: !706, inlinedAt: !1933, atomGroup: 3, atomRank: 2)
!1940 = !DILocation(line: 266, column: 62, scope: !706, inlinedAt: !1933, atomGroup: 3, atomRank: 1)
!1941 = !DILocation(line: 266, column: 67, scope: !706, inlinedAt: !1933)
!1942 = !DILocation(line: 266, column: 77, scope: !706, inlinedAt: !1933, atomGroup: 4, atomRank: 2)
!1943 = !DILocation(line: 266, column: 90, scope: !706, inlinedAt: !1933, atomGroup: 4, atomRank: 1)
!1944 = !DILocation(line: 267, column: 11, scope: !706, inlinedAt: !1933)
!1945 = !DILocation(line: 267, column: 21, scope: !706, inlinedAt: !1933, atomGroup: 5, atomRank: 2)
!1946 = !DILocation(line: 267, column: 34, scope: !706, inlinedAt: !1933, atomGroup: 5, atomRank: 1)
!1947 = !DILocation(line: 267, column: 39, scope: !706, inlinedAt: !1933)
!1948 = !DILocation(line: 267, column: 49, scope: !706, inlinedAt: !1933, atomGroup: 6, atomRank: 2)
!1949 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1933, atomGroup: 6, atomRank: 1)
!1950 = !DILocation(line: 267, column: 67, scope: !706, inlinedAt: !1933)
!1951 = !DILocation(line: 267, column: 77, scope: !706, inlinedAt: !1933, atomGroup: 7, atomRank: 2)
!1952 = !DILocation(line: 267, column: 62, scope: !706, inlinedAt: !1933, atomGroup: 7, atomRank: 1)
!1953 = !DILocation(line: 465, column: 18, scope: !1954, atomGroup: 53, atomRank: 1)
!1954 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 465, column: 5)
!1955 = !DILocation(line: 466, column: 52, scope: !1956)
!1956 = distinct !DILexicalBlock(scope: !1758, file: !53, line: 466, column: 5)
!1957 = !DILocation(line: 466, column: 52, scope: !1956, atomGroup: 56, atomRank: 2)
!1958 = !DILocation(line: 466, column: 64, scope: !1956)
!1959 = !DILocation(line: 466, column: 64, scope: !1956, atomGroup: 56, atomRank: 2)
!1960 = !DILocation(line: 466, column: 76, scope: !1956)
!1961 = !DILocation(line: 466, column: 76, scope: !1956, atomGroup: 56, atomRank: 2)
!1962 = !DILocation(line: 466, column: 88, scope: !1956)
!1963 = !DILocation(line: 466, column: 88, scope: !1956, atomGroup: 56, atomRank: 2)
!1964 = !DILocation(line: 466, column: 43, scope: !1956, atomGroup: 56, atomRank: 1)
!1965 = !DILocation(line: 466, column: 22, scope: !1956)
!1966 = !DILocation(line: 467, column: 8, scope: !1967)
!1967 = distinct !DILexicalBlock(scope: !1956, file: !53, line: 466, column: 105)
!1968 = !DILocation(line: 467, column: 13, scope: !1967)
!1969 = !DILocation(line: 467, column: 9, scope: !1967)
!1970 = !DILocation(line: 467, column: 20, scope: !1967)
!1971 = !DILocation(line: 467, column: 25, scope: !1967)
!1972 = !DILocation(line: 467, column: 21, scope: !1967)
!1973 = !DILocation(line: 467, column: 15, scope: !1967)
!1974 = !DILocation(line: 467, column: 32, scope: !1967)
!1975 = !DILocation(line: 467, column: 33, scope: !1967)
!1976 = !DILocation(line: 467, column: 44, scope: !1967)
!1977 = !DILocation(line: 467, column: 45, scope: !1967)
!1978 = !DILocation(line: 467, column: 39, scope: !1967)
!1979 = !DILocation(line: 467, column: 27, scope: !1967, atomGroup: 57, atomRank: 2)
!1980 = !DILocation(line: 467, column: 70, scope: !1967)
!1981 = !DILocation(line: 467, column: 75, scope: !1967)
!1982 = !DILocation(line: 467, column: 71, scope: !1967)
!1983 = !DILocation(line: 467, column: 65, scope: !1967)
!1984 = !DILocation(line: 467, column: 82, scope: !1967)
!1985 = !DILocation(line: 467, column: 83, scope: !1967)
!1986 = !DILocation(line: 467, column: 89, scope: !1967)
!1987 = !DILocation(line: 467, column: 77, scope: !1967, atomGroup: 58, atomRank: 2)
!1988 = !DILocation(line: 467, column: 115, scope: !1967)
!1989 = !DILocation(line: 467, column: 139, scope: !1967)
!1990 = !DILocation(line: 467, column: 127, scope: !1967, atomGroup: 59, atomRank: 2)
!1991 = !DILocation(line: 467, column: 166, scope: !1967)
!1992 = !DILocation(line: 467, column: 170, scope: !1967)
!1993 = !DILocation(line: 467, column: 168, scope: !1967)
!1994 = !DILocation(line: 467, column: 174, scope: !1967)
!1995 = !DILocation(line: 467, column: 172, scope: !1967)
!1996 = !DILocation(line: 467, column: 154, scope: !1967, atomGroup: 60, atomRank: 2)
!1997 = !DILocation(line: 467, column: 182, scope: !1998, atomGroup: 61, atomRank: 2)
!1998 = distinct !DILexicalBlock(scope: !1967, file: !53, line: 467, column: 181)
!1999 = !DILocation(line: 467, column: 182, scope: !1998, atomGroup: 61, atomRank: 1)
!2000 = !DILocation(line: 467, column: 198, scope: !2001)
!2001 = distinct !DILexicalBlock(scope: !1998, file: !53, line: 467, column: 197)
!2002 = !DILocation(line: 467, column: 236, scope: !2001, atomGroup: 62, atomRank: 1)
!2003 = !DILocation(line: 468, column: 33, scope: !1967, atomGroup: 63, atomRank: 2)
!2004 = !DILocation(line: 468, column: 37, scope: !1967, atomGroup: 63, atomRank: 2)
!2005 = !DILocation(line: 468, column: 41, scope: !1967, atomGroup: 63, atomRank: 2)
!2006 = !DILocation(line: 468, column: 50, scope: !1967)
!2007 = !DILocation(line: 468, column: 46, scope: !1967)
!2008 = !DILocation(line: 468, column: 57, scope: !1967)
!2009 = !DILocation(line: 468, column: 53, scope: !1967)
!2010 = !DILocation(line: 468, column: 51, scope: !1967)
!2011 = !DILocation(line: 468, column: 64, scope: !1967)
!2012 = !DILocation(line: 468, column: 60, scope: !1967)
!2013 = !DILocation(line: 468, column: 58, scope: !1967)
!2014 = !DILocation(line: 468, column: 66, scope: !1967, atomGroup: 63, atomRank: 2)
!2015 = !DILocation(line: 468, column: 23, scope: !1967, atomGroup: 63, atomRank: 1)
!2016 = !DILocation(line: 469, column: 2, scope: !1967)
!2017 = !DILocation(line: 469, column: 13, scope: !1967, atomGroup: 64, atomRank: 1)
!2018 = distinct !DIAssignID()
!2019 = !DILocation(line: 469, column: 37, scope: !1967)
!2020 = !DILocation(line: 469, column: 48, scope: !1967, atomGroup: 65, atomRank: 1)
!2021 = distinct !DIAssignID()
!2022 = !DILocation(line: 469, column: 72, scope: !1967)
!2023 = !DILocation(line: 469, column: 83, scope: !1967, atomGroup: 66, atomRank: 1)
!2024 = distinct !DIAssignID()
!2025 = !DILocation(line: 469, column: 107, scope: !1967)
!2026 = !DILocation(line: 469, column: 118, scope: !1967, atomGroup: 67, atomRank: 1)
!2027 = distinct !DIAssignID()
!2028 = !DILocation(line: 469, column: 142, scope: !1967)
!2029 = !DILocation(line: 470, column: 7, scope: !1758)
!2030 = !DILocation(line: 470, column: 11, scope: !1758, atomGroup: 68, atomRank: 1)
!2031 = distinct !DIAssignID()
!2032 = !DILocation(line: 470, column: 19, scope: !1758)
!2033 = !DILocation(line: 470, column: 24, scope: !1758, atomGroup: 69, atomRank: 1)
!2034 = distinct !DIAssignID()
!2035 = !DILocation(line: 471, column: 13, scope: !1758, atomGroup: 70, atomRank: 1)
!2036 = !DILocation(line: 471, column: 45, scope: !1794, atomGroup: 71, atomRank: 2)
!2037 = !DILocation(line: 0, scope: !1794)
!2038 = !DILocation(line: 471, column: 119, scope: !1794)
!2039 = !DILocation(line: 471, column: 142, scope: !1794)
!2040 = !DILocation(line: 471, column: 84, scope: !1794)
!2041 = !DILocation(line: 471, column: 82, scope: !1794)
!2042 = !DILocation(line: 471, column: 82, scope: !1794, atomGroup: 72, atomRank: 2)
!2043 = !DILocation(line: 471, column: 82, scope: !1794, atomGroup: 72, atomRank: 1)
!2044 = !DILocation(line: 471, column: 159, scope: !1794)
!2045 = !DILocation(line: 471, column: 197, scope: !1758, atomGroup: 73, atomRank: 1)
!2046 = !DILocation(line: 472, column: 1, scope: !1758)
!2047 = !DILocation(line: 472, column: 1, scope: !1758, atomGroup: 74, atomRank: 1)
!2048 = !DISubprogram(name: "Port_TerrainProfAdd", scope: !53, file: !53, line: 470, type: !2049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2049 = !DISubroutineType(types: !2050)
!2050 = !{null, !23, !47}
!2051 = distinct !DISubprogram(name: "ColMesh_WalkBox", scope: !53, file: !53, line: 486, type: !2052, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2054, keyInstructions: true)
!2052 = !DISubroutineType(types: !2053)
!2053 = !{!22, !432, !119, !46, !88}
!2054 = !{!2055, !2056, !2057, !2058, !2059, !2060, !2061, !2062, !2063, !2066, !2067}
!2055 = !DILocalVariable(name: "mesh", arg: 1, scope: !2051, file: !53, line: 486, type: !432)
!2056 = !DILocalVariable(name: "box", arg: 2, scope: !2051, file: !53, line: 486, type: !119)
!2057 = !DILocalVariable(name: "ctx", arg: 3, scope: !2051, file: !53, line: 486, type: !46)
!2058 = !DILocalVariable(name: "cb", arg: 4, scope: !2051, file: !53, line: 486, type: !88)
!2059 = !DILocalVariable(name: "nodes", scope: !2051, file: !53, line: 487, type: !29)
!2060 = !DILocalVariable(name: "extended", scope: !2051, file: !53, line: 497, type: !34)
!2061 = !DILocalVariable(name: "profT0", scope: !2051, file: !53, line: 497, type: !47)
!2062 = !DILocalVariable(name: "prof", scope: !2051, file: !53, line: 497, type: !23)
!2063 = !DILocalVariable(name: "i", scope: !2064, file: !53, line: 499, type: !23)
!2064 = distinct !DILexicalBlock(scope: !2065, file: !53, line: 498, column: 92)
!2065 = distinct !DILexicalBlock(scope: !2051, file: !53, line: 498, column: 8)
!2066 = !DILocalVariable(name: "depth", scope: !2064, file: !53, line: 499, type: !13)
!2067 = !DILocalVariable(name: "__r2l5", scope: !2068, file: !53, line: 501, type: !47)
!2068 = distinct !DILexicalBlock(scope: !2064, file: !53, line: 501, column: 105)
!2069 = distinct !DIAssignID()
!2070 = !DILocation(line: 0, scope: !2051)
!2071 = !DILocation(line: 489, column: 15, scope: !2072)
!2072 = distinct !DILexicalBlock(scope: !2051, file: !53, line: 489, column: 9)
!2073 = !DILocation(line: 489, column: 25, scope: !2072, atomGroup: 1, atomRank: 2)
!2074 = !DILocation(line: 489, column: 25, scope: !2072, atomGroup: 1, atomRank: 1)
!2075 = !DILocation(line: 495, column: 41, scope: !2051)
!2076 = !DILocation(line: 495, column: 62, scope: !2051)
!2077 = !DILocation(line: 495, column: 54, scope: !2051, atomGroup: 5, atomRank: 2)
!2078 = !DILocation(line: 497, column: 5, scope: !2051)
!2079 = !DILocation(line: 498, column: 8, scope: !2065)
!2080 = !DILocation(line: 498, column: 8, scope: !2065, atomGroup: 8, atomRank: 2)
!2081 = !DILocation(line: 498, column: 30, scope: !2065, atomGroup: 8, atomRank: 1)
!2082 = !DILocation(line: 498, column: 32, scope: !2065)
!2083 = !DILocation(line: 498, column: 45, scope: !2065)
!2084 = !DILocation(line: 498, column: 43, scope: !2065, atomGroup: 9, atomRank: 2)
!2085 = !DILocation(line: 498, column: 49, scope: !2065, atomGroup: 9, atomRank: 1)
!2086 = !DILocation(line: 498, column: 51, scope: !2065)
!2087 = !DILocation(line: 498, column: 51, scope: !2065, atomGroup: 10, atomRank: 2)
!2088 = !DILocation(line: 498, column: 49, scope: !2065, atomGroup: 10, atomRank: 1)
!2089 = !DILocation(line: 0, scope: !2064)
!2090 = !DILocation(line: 499, column: 38, scope: !2091, atomGroup: 616, atomRank: 1)
!2091 = distinct !DILexicalBlock(scope: !2064, file: !53, line: 499, column: 29)
!2092 = !DILocation(line: 499, column: 29, scope: !2064, atomGroup: 617, atomRank: 1)
!2093 = !DILocation(line: 499, column: 38, scope: !2091, atomGroup: 13, atomRank: 1)
!2094 = !DILocation(line: 499, column: 29, scope: !2064)
!2095 = !DILocation(line: 499, column: 70, scope: !2096)
!2096 = distinct !DILexicalBlock(scope: !2091, file: !53, line: 499, column: 70)
!2097 = !DILocation(line: 499, column: 97, scope: !2096)
!2098 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 15, atomRank: 2)
!2099 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 15, atomRank: 1)
!2100 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 728, atomRank: 2)
!2101 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 728, atomRank: 1)
!2102 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 732, atomRank: 2)
!2103 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 732, atomRank: 1)
!2104 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 736, atomRank: 2)
!2105 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 736, atomRank: 1)
!2106 = !DILocation(line: 499, column: 64, scope: !2091, atomGroup: 737, atomRank: 2)
!2107 = !DILocation(line: 499, column: 29, scope: !2064, atomGroup: 739, atomRank: 1)
!2108 = distinct !{!2108, !2094, !2109}
!2109 = !DILocation(line: 499, column: 142, scope: !2064)
!2110 = !DILocation(line: 499, column: 29, scope: !2064, atomGroup: 14, atomRank: 1)
!2111 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 724, atomRank: 2)
!2112 = !DILocation(line: 499, column: 102, scope: !2096, atomGroup: 724, atomRank: 1)
!2113 = !DILocation(line: 499, column: 64, scope: !2091, atomGroup: 725, atomRank: 2)
!2114 = !DILocation(line: 499, column: 29, scope: !2064, atomGroup: 727, atomRank: 1)
!2115 = distinct !{!2115, !2116}
!2116 = !{!"llvm.loop.unroll.disable"}
!2117 = !DILocation(line: 500, column: 61, scope: !2064)
!2118 = !DILocation(line: 500, column: 21, scope: !2064, atomGroup: 19, atomRank: 2)
!2119 = !DILocation(line: 499, scope: !2064, atomGroup: 11, atomRank: 1)
!2120 = !DILocation(line: 500, column: 20, scope: !2064, atomGroup: 19, atomRank: 1)
!2121 = !DILocation(line: 500, column: 34, scope: !2064, atomGroup: 20, atomRank: 1)
!2122 = distinct !DIAssignID()
!2123 = !DILocation(line: 500, column: 39, scope: !2064)
!2124 = !DILocation(line: 500, column: 54, scope: !2064)
!2125 = !DILocation(line: 500, column: 54, scope: !2064, atomGroup: 21, atomRank: 2)
!2126 = !DILocation(line: 500, column: 54, scope: !2064, atomGroup: 21, atomRank: 1)
!2127 = distinct !DIAssignID()
!2128 = !DILocation(line: 500, column: 64, scope: !2064)
!2129 = !DILocation(line: 500, column: 79, scope: !2064)
!2130 = !DILocation(line: 500, column: 79, scope: !2064, atomGroup: 22, atomRank: 2)
!2131 = !DILocation(line: 500, column: 79, scope: !2064, atomGroup: 22, atomRank: 1)
!2132 = distinct !DIAssignID()
!2133 = !DILocation(line: 501, column: 23, scope: !2064, atomGroup: 24, atomRank: 1)
!2134 = !DILocation(line: 501, column: 43, scope: !2064, atomGroup: 25, atomRank: 2)
!2135 = !DILocation(line: 501, column: 42, scope: !2064, atomGroup: 25, atomRank: 1)
!2136 = !DILocation(line: 501, column: 82, scope: !2064, atomGroup: 28, atomRank: 2)
!2137 = !DILocation(line: 501, column: 146, scope: !2068)
!2138 = !DILocation(line: 501, column: 159, scope: !2068)
!2139 = !DILocation(line: 501, column: 166, scope: !2068)
!2140 = !DILocation(line: 501, column: 165, scope: !2068)
!2141 = !DILocation(line: 501, column: 186, scope: !2068)
!2142 = !DILocation(line: 501, column: 206, scope: !2068)
!2143 = !DILocation(line: 501, column: 205, scope: !2068)
!2144 = !DILocation(line: 0, scope: !1480, inlinedAt: !2145)
!2145 = distinct !DILocation(line: 501, column: 139, scope: !2068)
!2146 = !DILocation(line: 35, column: 46, scope: !1480, inlinedAt: !2145, atomGroup: 2, atomRank: 2)
!2147 = !DILocation(line: 35, column: 45, scope: !1480, inlinedAt: !2145, atomGroup: 2, atomRank: 1)
!2148 = !DILocation(line: 501, column: 129, scope: !2068, atomGroup: 29, atomRank: 2)
!2149 = !DILocation(line: 0, scope: !2068)
!2150 = !DILocation(line: 501, column: 229, scope: !2068)
!2151 = !DILocation(line: 504, column: 19, scope: !2051, atomGroup: 30, atomRank: 2)
!2152 = !DILocation(line: 504, column: 17, scope: !2051, atomGroup: 30, atomRank: 1)
!2153 = !DILocation(line: 505, column: 16, scope: !2051, atomGroup: 31, atomRank: 1)
!2154 = !DILocation(line: 506, column: 17, scope: !2051, atomGroup: 32, atomRank: 1)
!2155 = !DILocation(line: 507, column: 19, scope: !2051, atomGroup: 33, atomRank: 1)
!2156 = !DILocation(line: 508, column: 22, scope: !2051)
!2157 = !DILocation(line: 508, column: 5, scope: !2051)
!2158 = !DILocation(line: 510, column: 13, scope: !2159)
!2159 = distinct !DILexicalBlock(scope: !2051, file: !53, line: 510, column: 8)
!2160 = !DILocation(line: 504, column: 19, scope: !2051, atomGroup: 163, atomRank: 2)
!2161 = !DILocation(line: 504, column: 17, scope: !2051, atomGroup: 163, atomRank: 1)
!2162 = !DILocation(line: 505, column: 16, scope: !2051, atomGroup: 164, atomRank: 1)
!2163 = !DILocation(line: 506, column: 19, scope: !2051, atomGroup: 165, atomRank: 2)
!2164 = !DILocation(line: 506, column: 17, scope: !2051, atomGroup: 165, atomRank: 1)
!2165 = !DILocation(line: 507, column: 19, scope: !2051, atomGroup: 166, atomRank: 1)
!2166 = !DILocation(line: 510, column: 8, scope: !2159, atomGroup: 34, atomRank: 1)
!2167 = !DILocation(line: 512, column: 12, scope: !2051, atomGroup: 35, atomRank: 2)
!2168 = !DILocation(line: 513, column: 1, scope: !2051)
!2169 = !DILocation(line: 513, column: 1, scope: !2051, atomGroup: 36, atomRank: 1)
!2170 = distinct !DISubprogram(name: "td_collision_leaf", scope: !53, file: !53, line: 477, type: !43, scopeLine: 477, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2171, keyInstructions: true)
!2171 = !{!2172, !2173, !2174, !2175, !2176, !2177, !2181, !2182, !2184, !2185}
!2172 = !DILocalVariable(name: "node", arg: 1, scope: !2170, file: !53, line: 477, type: !45)
!2173 = !DILocalVariable(name: "ctx", arg: 2, scope: !2170, file: !53, line: 477, type: !46)
!2174 = !DILocalVariable(name: "mesh", scope: !2170, file: !53, line: 478, type: !1235)
!2175 = !DILocalVariable(name: "p", scope: !2170, file: !53, line: 478, type: !17)
!2176 = !DILocalVariable(name: "v", scope: !2170, file: !53, line: 478, type: !56)
!2177 = !DILocalVariable(name: "tri", scope: !2170, file: !53, line: 478, type: !2178)
!2178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1152, elements: !2179)
!2179 = !{!2180}
!2180 = !DISubrange(count: 36)
!2181 = !DILocalVariable(name: "j", scope: !2170, file: !53, line: 478, type: !23)
!2182 = !DILocalVariable(name: "qb", scope: !2183, file: !53, line: 482, type: !1371)
!2183 = distinct !DILexicalBlock(scope: !2170, file: !53, line: 482, column: 2)
!2184 = !DILocalVariable(name: "t0", scope: !2183, file: !53, line: 482, type: !47)
!2185 = !DILocalVariable(name: "r", scope: !2183, file: !53, line: 482, type: !23)
!2186 = distinct !DIAssignID()
!2187 = !DILocation(line: 0, scope: !2170)
!2188 = distinct !DIAssignID()
!2189 = distinct !DIAssignID()
!2190 = !DILocation(line: 0, scope: !2183)
!2191 = !DILocation(line: 478, column: 31, scope: !2170, atomGroup: 1, atomRank: 2)
!2192 = !DILocation(line: 478, column: 85, scope: !2170)
!2193 = !DILocation(line: 0, scope: !469, inlinedAt: !2194)
!2194 = distinct !DILocation(line: 478, column: 69, scope: !2170)
!2195 = !DILocation(line: 182, column: 12, scope: !478, inlinedAt: !2194, atomGroup: 1, atomRank: 2)
!2196 = !DILocation(line: 182, column: 12, scope: !478, inlinedAt: !2194, atomGroup: 1, atomRank: 1)
!2197 = !DILocation(line: 478, column: 96, scope: !2170)
!2198 = !DILocation(line: 184, column: 41, scope: !469, inlinedAt: !2194)
!2199 = !DILocation(line: 184, column: 62, scope: !469, inlinedAt: !2194)
!2200 = !DILocation(line: 184, column: 54, scope: !469, inlinedAt: !2194, atomGroup: 3, atomRank: 2)
!2201 = !DILocation(line: 185, column: 18, scope: !469, inlinedAt: !2194, atomGroup: 4, atomRank: 3)
!2202 = !DILocation(line: 185, column: 12, scope: !469, inlinedAt: !2194, atomGroup: 4, atomRank: 2)
!2203 = !DILocation(line: 185, column: 5, scope: !469, inlinedAt: !2194, atomGroup: 4, atomRank: 1)
!2204 = !DILocation(line: 478, column: 69, scope: !2170, atomGroup: 2, atomRank: 2)
!2205 = !DILocation(line: 478, column: 102, scope: !2170)
!2206 = !DILocation(line: 478, column: 114, scope: !2170)
!2207 = !DILocation(line: 478, column: 120, scope: !2170, atomGroup: 3, atomRank: 1)
!2208 = distinct !DIAssignID()
!2209 = distinct !DIAssignID()
!2210 = !DILocation(line: 478, column: 138, scope: !2170)
!2211 = !DILocation(line: 479, column: 8, scope: !2212)
!2212 = distinct !DILexicalBlock(scope: !2170, file: !53, line: 479, column: 5)
!2213 = !DILocation(line: 479, column: 13, scope: !2212)
!2214 = !DILocation(line: 479, column: 13, scope: !2212, atomGroup: 4, atomRank: 2)
!2215 = !DILocation(line: 479, column: 13, scope: !2212, atomGroup: 4, atomRank: 1)
!2216 = !DILocation(line: 479, column: 67, scope: !2212)
!2217 = !DILocation(line: 479, column: 89, scope: !2212)
!2218 = !DILocation(line: 479, column: 32, scope: !2212, atomGroup: 5, atomRank: 2)
!2219 = !DILocation(line: 479, column: 25, scope: !2212, atomGroup: 5, atomRank: 1)
!2220 = !DILocation(line: 480, column: 33, scope: !2170)
!2221 = !DILocation(line: 480, column: 37, scope: !2170)
!2222 = !DILocation(line: 0, scope: !429, inlinedAt: !2223)
!2223 = distinct !DILocation(line: 480, column: 2, scope: !2170)
!2224 = !DILocation(line: 168, column: 12, scope: !443, inlinedAt: !2223, atomGroup: 1, atomRank: 1)
!2225 = !DILocation(line: 168, column: 33, scope: !446, inlinedAt: !2223)
!2226 = !DILocation(line: 168, column: 68, scope: !446, inlinedAt: !2223)
!2227 = !DILocation(line: 168, column: 142, scope: !446, inlinedAt: !2223, atomGroup: 2, atomRank: 1)
!2228 = !DILocation(line: 170, column: 62, scope: !429, inlinedAt: !2223)
!2229 = !DILocation(line: 170, column: 83, scope: !429, inlinedAt: !2223)
!2230 = !DILocation(line: 170, column: 75, scope: !429, inlinedAt: !2223, atomGroup: 3, atomRank: 2)
!2231 = !DILocation(line: 172, column: 30, scope: !429, inlinedAt: !2223)
!2232 = !DILocation(line: 172, column: 24, scope: !429, inlinedAt: !2223)
!2233 = !DILocation(line: 172, column: 20, scope: !429, inlinedAt: !2223)
!2234 = !DILocation(line: 172, column: 19, scope: !429, inlinedAt: !2223)
!2235 = !DILocation(line: 172, column: 5, scope: !429, inlinedAt: !2223)
!2236 = !DILocation(line: 173, column: 24, scope: !429, inlinedAt: !2223)
!2237 = !DILocation(line: 173, column: 20, scope: !429, inlinedAt: !2223)
!2238 = !DILocation(line: 173, column: 19, scope: !429, inlinedAt: !2223)
!2239 = !DILocation(line: 173, column: 5, scope: !429, inlinedAt: !2223)
!2240 = !DILocation(line: 174, column: 24, scope: !429, inlinedAt: !2223)
!2241 = !DILocation(line: 174, column: 20, scope: !429, inlinedAt: !2223)
!2242 = !DILocation(line: 174, column: 19, scope: !429, inlinedAt: !2223)
!2243 = !DILocation(line: 175, column: 1, scope: !429, inlinedAt: !2223)
!2244 = !DILocation(line: 480, column: 73, scope: !2245, atomGroup: 9, atomRank: 2)
!2245 = distinct !DILexicalBlock(scope: !2246, file: !53, line: 480, column: 57)
!2246 = distinct !DILexicalBlock(scope: !2170, file: !53, line: 480, column: 41)
!2247 = !DILocation(line: 480, column: 67, scope: !2245, atomGroup: 9, atomRank: 1)
!2248 = !DILocation(line: 480, column: 92, scope: !2245)
!2249 = !DILocation(line: 480, column: 92, scope: !2245, atomGroup: 10, atomRank: 2)
!2250 = !DILocation(line: 480, column: 75, scope: !2245)
!2251 = !DILocation(line: 480, column: 86, scope: !2245, atomGroup: 10, atomRank: 1)
!2252 = !DILocation(line: 480, column: 111, scope: !2245)
!2253 = !DILocation(line: 480, column: 111, scope: !2245, atomGroup: 11, atomRank: 2)
!2254 = !DILocation(line: 480, column: 94, scope: !2245)
!2255 = !DILocation(line: 480, column: 105, scope: !2245, atomGroup: 11, atomRank: 1)
!2256 = !DILocation(line: 480, column: 113, scope: !2245)
!2257 = !DILocation(line: 480, column: 124, scope: !2245, atomGroup: 12, atomRank: 1)
!2258 = !DILocation(line: 480, column: 73, scope: !2245, atomGroup: 602, atomRank: 2)
!2259 = !DILocation(line: 480, column: 58, scope: !2245)
!2260 = !DILocation(line: 480, column: 67, scope: !2245, atomGroup: 602, atomRank: 1)
!2261 = !DILocation(line: 480, column: 92, scope: !2245, atomGroup: 603, atomRank: 2)
!2262 = !DILocation(line: 480, column: 86, scope: !2245, atomGroup: 603, atomRank: 1)
!2263 = !DILocation(line: 480, column: 111, scope: !2245, atomGroup: 604, atomRank: 2)
!2264 = !DILocation(line: 480, column: 105, scope: !2245, atomGroup: 604, atomRank: 1)
!2265 = !DILocation(line: 480, column: 124, scope: !2245, atomGroup: 605, atomRank: 1)
!2266 = !DILocation(line: 480, column: 73, scope: !2245, atomGroup: 609, atomRank: 2)
!2267 = !DILocation(line: 480, column: 67, scope: !2245, atomGroup: 609, atomRank: 1)
!2268 = !DILocation(line: 480, column: 92, scope: !2245, atomGroup: 610, atomRank: 2)
!2269 = !DILocation(line: 480, column: 86, scope: !2245, atomGroup: 610, atomRank: 1)
!2270 = !DILocation(line: 480, column: 111, scope: !2245, atomGroup: 611, atomRank: 2)
!2271 = !DILocation(line: 480, column: 105, scope: !2245, atomGroup: 611, atomRank: 1)
!2272 = !DILocation(line: 480, column: 124, scope: !2245, atomGroup: 612, atomRank: 1)
!2273 = !DILocation(line: 481, column: 28, scope: !2170, atomGroup: 15, atomRank: 2)
!2274 = !DILocation(line: 481, column: 24, scope: !2170, atomGroup: 15, atomRank: 1)
!2275 = !DILocation(line: 481, column: 49, scope: !2170, atomGroup: 16, atomRank: 1)
!2276 = !DILocation(line: 482, column: 3, scope: !2183)
!2277 = !DILocation(line: 482, column: 16, scope: !2183)
!2278 = !DILocation(line: 482, column: 16, scope: !2183, atomGroup: 17, atomRank: 2)
!2279 = !DILocation(line: 482, column: 15, scope: !2183, atomGroup: 17, atomRank: 1)
!2280 = distinct !DIAssignID()
!2281 = !DILocation(line: 482, column: 15, scope: !2183)
!2282 = !DILocation(line: 482, column: 36, scope: !2183)
!2283 = !DILocation(line: 482, column: 36, scope: !2183, atomGroup: 17, atomRank: 2)
!2284 = distinct !DIAssignID()
!2285 = !DILocation(line: 482, column: 69, scope: !2183)
!2286 = !DILocation(line: 482, column: 56, scope: !2183, atomGroup: 17, atomRank: 2)
!2287 = distinct !DIAssignID()
!2288 = !DILocation(line: 482, column: 76, scope: !2183)
!2289 = !DILocation(line: 482, column: 76, scope: !2183, atomGroup: 17, atomRank: 2)
!2290 = distinct !DIAssignID()
!2291 = !DILocation(line: 482, column: 109, scope: !2183, atomGroup: 18, atomRank: 2)
!2292 = !DILocation(line: 482, column: 137, scope: !2183, atomGroup: 19, atomRank: 2)
!2293 = !DILocation(line: 482, column: 206, scope: !2183)
!2294 = !DILocation(line: 482, column: 235, scope: !2295, atomGroup: 20, atomRank: 2)
!2295 = distinct !DILexicalBlock(scope: !2183, file: !53, line: 482, column: 235)
!2296 = !DILocation(line: 482, column: 235, scope: !2295, atomGroup: 20, atomRank: 1)
!2297 = !DILocation(line: 482, column: 260, scope: !2170)
!2298 = !DILocation(line: 483, column: 44, scope: !2170)
!2299 = !DILocation(line: 483, column: 66, scope: !2170)
!2300 = !DILocation(line: 483, column: 9, scope: !2170, atomGroup: 22, atomRank: 2)
!2301 = !DILocation(line: 483, column: 2, scope: !2170, atomGroup: 22, atomRank: 1)
!2302 = !DILocation(line: 484, column: 1, scope: !2170)
!2303 = !DILocation(line: 484, column: 1, scope: !2170, atomGroup: 23, atomRank: 1)
!2304 = !DISubprogram(name: "Port_TerrainProfValue", scope: !53, file: !53, line: 470, type: !2049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2305 = distinct !DISubprogram(name: "Col_NearEq", scope: !53, file: !53, line: 516, type: !2306, scopeLine: 516, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2308, keyInstructions: true)
!2306 = !DISubroutineType(types: !2307)
!2307 = !{!22, !11, !11, !11}
!2308 = !{!2309, !2310, !2311}
!2309 = !DILocalVariable(name: "a", arg: 1, scope: !2305, file: !53, line: 516, type: !11)
!2310 = !DILocalVariable(name: "b", arg: 2, scope: !2305, file: !53, line: 516, type: !11)
!2311 = !DILocalVariable(name: "eps", arg: 3, scope: !2305, file: !53, line: 516, type: !11)
!2312 = !DILocation(line: 0, scope: !2305)
!2313 = !DILocation(line: 517, column: 27, scope: !2314)
!2314 = distinct !DILexicalBlock(scope: !2305, file: !53, line: 517, column: 9)
!2315 = !DILocation(line: 517, column: 9, scope: !2314)
!2316 = !DILocation(line: 517, column: 32, scope: !2314, atomGroup: 1, atomRank: 2)
!2317 = !DILocation(line: 521, column: 1, scope: !2305, atomGroup: 4, atomRank: 1)
!2318 = distinct !DISubprogram(name: "Col_LineLineParams", scope: !53, file: !53, line: 529, type: !2319, scopeLine: 529, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2322, keyInstructions: true)
!2319 = !DISubroutineType(types: !2320)
!2320 = !{null, !2321, !2321, !120, !120, !120, !120}
!2321 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!2322 = !{!2323, !2324, !2325, !2326, !2327, !2328, !2329, !2330, !2331, !2332, !2333, !2334, !2335, !2338, !2339, !2340, !2343, !2344}
!2323 = !DILocalVariable(name: "s", arg: 1, scope: !2318, file: !53, line: 529, type: !2321)
!2324 = !DILocalVariable(name: "t", arg: 2, scope: !2318, file: !53, line: 529, type: !2321)
!2325 = !DILocalVariable(name: "p1", arg: 3, scope: !2318, file: !53, line: 529, type: !120)
!2326 = !DILocalVariable(name: "d1", arg: 4, scope: !2318, file: !53, line: 529, type: !120)
!2327 = !DILocalVariable(name: "p2", arg: 5, scope: !2318, file: !53, line: 529, type: !120)
!2328 = !DILocalVariable(name: "d2", arg: 6, scope: !2318, file: !53, line: 529, type: !120)
!2329 = !DILocalVariable(name: "diff", scope: !2318, file: !53, line: 530, type: !6)
!2330 = !DILocalVariable(name: "a", scope: !2318, file: !53, line: 531, type: !11)
!2331 = !DILocalVariable(name: "b", scope: !2318, file: !53, line: 532, type: !11)
!2332 = !DILocalVariable(name: "c", scope: !2318, file: !53, line: 533, type: !11)
!2333 = !DILocalVariable(name: "den", scope: !2318, file: !53, line: 534, type: !11)
!2334 = !DILocalVariable(name: "inv", scope: !2318, file: !53, line: 535, type: !11)
!2335 = !DILocalVariable(name: "__r2l6", scope: !2336, file: !53, line: 537, type: !13)
!2336 = distinct !DILexicalBlock(scope: !2337, file: !53, line: 537, column: 10)
!2337 = distinct !DILexicalBlock(scope: !2318, file: !53, line: 537, column: 9)
!2338 = !DILocalVariable(name: "__r2l7", scope: !2336, file: !53, line: 537, type: !13)
!2339 = !DILocalVariable(name: "__r2l8", scope: !2336, file: !53, line: 537, type: !11)
!2340 = !DILocalVariable(name: "__r2l9", scope: !2341, file: !53, line: 542, type: !13)
!2341 = distinct !DILexicalBlock(scope: !2342, file: !53, line: 542, column: 10)
!2342 = distinct !DILexicalBlock(scope: !2318, file: !53, line: 542, column: 9)
!2343 = !DILocalVariable(name: "__r2l10", scope: !2341, file: !53, line: 542, type: !13)
!2344 = !DILocalVariable(name: "__r2l11", scope: !2341, file: !53, line: 542, type: !11)
!2345 = distinct !DIAssignID()
!2346 = !DILocation(line: 0, scope: !2318)
!2347 = !DILocation(line: 530, column: 5, scope: !2318)
!2348 = !DILocation(line: 0, scope: !2336)
!2349 = !DILocation(line: 537, column: 110, scope: !2336, atomGroup: 3, atomRank: 2)
!2350 = !DILocation(line: 0, scope: !2305, inlinedAt: !2351)
!2351 = distinct !DILocation(line: 537, column: 130, scope: !2336)
!2352 = !DILocation(line: 517, column: 27, scope: !2314, inlinedAt: !2351)
!2353 = !DILocation(line: 517, column: 9, scope: !2314, inlinedAt: !2351)
!2354 = !DILocation(line: 517, column: 32, scope: !2314, inlinedAt: !2351, atomGroup: 1, atomRank: 2)
!2355 = !DILocation(line: 537, column: 9, scope: !2337, atomGroup: 4, atomRank: 1)
!2356 = !DILocation(line: 0, scope: !2341)
!2357 = !DILocation(line: 542, column: 112, scope: !2341, atomGroup: 10, atomRank: 2)
!2358 = !DILocation(line: 0, scope: !2305, inlinedAt: !2359)
!2359 = distinct !DILocation(line: 542, column: 132, scope: !2341)
!2360 = !DILocation(line: 517, column: 27, scope: !2314, inlinedAt: !2359)
!2361 = !DILocation(line: 517, column: 9, scope: !2314, inlinedAt: !2359)
!2362 = !DILocation(line: 517, column: 32, scope: !2314, inlinedAt: !2359, atomGroup: 1, atomRank: 2)
!2363 = !DILocation(line: 542, column: 9, scope: !2342, atomGroup: 11, atomRank: 1)
!2364 = !DILocation(line: 547, column: 5, scope: !2318)
!2365 = !DILocation(line: 548, column: 9, scope: !2318, atomGroup: 15, atomRank: 2)
!2366 = !DILocation(line: 549, column: 9, scope: !2318, atomGroup: 16, atomRank: 2)
!2367 = !DILocation(line: 550, column: 9, scope: !2318, atomGroup: 17, atomRank: 2)
!2368 = !DILocation(line: 551, column: 13, scope: !2318)
!2369 = !DILocation(line: 551, column: 17, scope: !2318, atomGroup: 18, atomRank: 2)
!2370 = !DILocation(line: 552, column: 13, scope: !2371, atomGroup: 19, atomRank: 2)
!2371 = distinct !DILexicalBlock(scope: !2318, file: !53, line: 552, column: 9)
!2372 = !DILocation(line: 552, column: 13, scope: !2371, atomGroup: 19, atomRank: 1)
!2373 = !DILocation(line: 553, column: 29, scope: !2374, atomGroup: 20, atomRank: 2)
!2374 = distinct !DILexicalBlock(scope: !2371, file: !53, line: 552, column: 33)
!2375 = !DILocation(line: 554, column: 17, scope: !2374)
!2376 = !DILocation(line: 554, column: 21, scope: !2374)
!2377 = !DILocation(line: 554, column: 26, scope: !2374, atomGroup: 21, atomRank: 2)
!2378 = !DILocation(line: 555, column: 21, scope: !2374)
!2379 = !DILocation(line: 555, column: 17, scope: !2374)
!2380 = !DILocation(line: 555, column: 26, scope: !2374, atomGroup: 22, atomRank: 2)
!2381 = !DILocation(line: 556, column: 5, scope: !2374)
!2382 = !DILocation(line: 560, column: 1, scope: !2318)
!2383 = !DILocation(line: 560, column: 1, scope: !2318, atomGroup: 25, atomRank: 1)
!2384 = !DISubprogram(name: "Vec3_LengthSq", scope: !53, file: !53, line: 48, type: !2385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2385 = !DISubroutineType(types: !2386)
!2386 = !{!11, !120}
!2387 = !DISubprogram(name: "Vec3_Dot", scope: !53, file: !53, line: 45, type: !2388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2388 = !DISubroutineType(types: !2389)
!2389 = !{!11, !120, !120}
!2390 = distinct !DISubprogram(name: "ColObb_Overlaps", scope: !53, file: !53, line: 563, type: !2391, scopeLine: 563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2393, keyInstructions: true)
!2391 = !DISubroutineType(types: !2392)
!2392 = !{!22, !500, !500}
!2393 = !{!2394, !2395, !2396, !2397, !2398, !2399, !2406, !2407, !2408, !2409, !2410, !2411}
!2394 = !DILocalVariable(name: "a", arg: 1, scope: !2390, file: !53, line: 563, type: !500)
!2395 = !DILocalVariable(name: "b", arg: 2, scope: !2390, file: !53, line: 563, type: !500)
!2396 = !DILocalVariable(name: "ha", scope: !2390, file: !53, line: 564, type: !6)
!2397 = !DILocalVariable(name: "hb", scope: !2390, file: !53, line: 565, type: !6)
!2398 = !DILocalVariable(name: "diff", scope: !2390, file: !53, line: 566, type: !6)
!2399 = !DILocalVariable(name: "R", scope: !2390, file: !53, line: 567, type: !2400)
!2400 = !DIDerivedType(tag: DW_TAG_typedef, name: "ColMat3", file: !7, line: 103, baseType: !2401)
!2401 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ColMat3", file: !7, line: 101, size: 384, align: 128, elements: !2402)
!2402 = !{!2403}
!2403 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !2401, file: !7, line: 102, baseType: !2404, size: 288)
!2404 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 288, elements: !2405)
!2405 = !{!27, !27}
!2406 = !DILocalVariable(name: "absR", scope: !2390, file: !53, line: 568, type: !2400)
!2407 = !DILocalVariable(name: "d", scope: !2390, file: !53, line: 569, type: !6)
!2408 = !DILocalVariable(name: "t", scope: !2390, file: !53, line: 570, type: !11)
!2409 = !DILocalVariable(name: "rb", scope: !2390, file: !53, line: 571, type: !11)
!2410 = !DILocalVariable(name: "sum", scope: !2390, file: !53, line: 572, type: !11)
!2411 = !DILocalVariable(name: "ra", scope: !2390, file: !53, line: 573, type: !11)
!2412 = distinct !DIAssignID()
!2413 = !DILocation(line: 0, scope: !2390)
!2414 = distinct !DIAssignID()
!2415 = distinct !DIAssignID()
!2416 = !DILocation(line: 564, column: 5, scope: !2390)
!2417 = !DILocation(line: 565, column: 5, scope: !2390)
!2418 = !DILocation(line: 566, column: 5, scope: !2390)
!2419 = !DILocation(line: 575, column: 24, scope: !2390)
!2420 = !DILocation(line: 575, column: 5, scope: !2390)
!2421 = !DILocation(line: 576, column: 24, scope: !2390)
!2422 = !DILocation(line: 576, column: 5, scope: !2390)
!2423 = !DILocation(line: 577, column: 5, scope: !2390)
!2424 = !DILocation(line: 578, column: 30, scope: !2390)
!2425 = !DILocation(line: 578, column: 43, scope: !2390)
!2426 = !DILocation(line: 578, column: 17, scope: !2390, atomGroup: 1, atomRank: 2)
!2427 = !DILocation(line: 579, column: 40, scope: !2390)
!2428 = !DILocation(line: 579, column: 17, scope: !2390, atomGroup: 2, atomRank: 2)
!2429 = !DILocation(line: 580, column: 40, scope: !2390)
!2430 = !DILocation(line: 580, column: 17, scope: !2390, atomGroup: 3, atomRank: 2)
!2431 = !DILocation(line: 581, column: 11, scope: !2390, atomGroup: 4, atomRank: 2)
!2432 = !DILocation(line: 582, column: 20, scope: !2390, atomGroup: 5, atomRank: 2)
!2433 = !DILocation(line: 583, column: 20, scope: !2390, atomGroup: 6, atomRank: 2)
!2434 = !DILocation(line: 584, column: 20, scope: !2390, atomGroup: 7, atomRank: 2)
!2435 = !DILocation(line: 585, column: 9, scope: !2390, atomGroup: 8, atomRank: 2)
!2436 = !DILocation(line: 586, column: 13, scope: !2390)
!2437 = !DILocation(line: 586, column: 15, scope: !2390)
!2438 = !DILocation(line: 586, column: 35, scope: !2390)
!2439 = !DILocation(line: 586, column: 37, scope: !2390)
!2440 = !DILocation(line: 586, column: 30, scope: !2390)
!2441 = !DILocation(line: 586, column: 57, scope: !2390)
!2442 = !DILocation(line: 586, column: 59, scope: !2390)
!2443 = !DILocation(line: 586, column: 52, scope: !2390, atomGroup: 9, atomRank: 2)
!2444 = !DILocation(line: 587, column: 14, scope: !2390)
!2445 = !DILocation(line: 587, column: 16, scope: !2390, atomGroup: 10, atomRank: 2)
!2446 = !DILocation(line: 588, column: 11, scope: !2447, atomGroup: 11, atomRank: 2)
!2447 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 588, column: 9)
!2448 = !DILocation(line: 588, column: 11, scope: !2447, atomGroup: 11, atomRank: 1)
!2449 = !DILocation(line: 591, column: 27, scope: !2390)
!2450 = !DILocation(line: 591, column: 17, scope: !2390, atomGroup: 13, atomRank: 2)
!2451 = !DILocation(line: 592, column: 17, scope: !2390, atomGroup: 14, atomRank: 2)
!2452 = !DILocation(line: 593, column: 17, scope: !2390, atomGroup: 15, atomRank: 2)
!2453 = !DILocation(line: 594, column: 11, scope: !2390, atomGroup: 16, atomRank: 2)
!2454 = !DILocation(line: 595, column: 20, scope: !2390, atomGroup: 17, atomRank: 2)
!2455 = !DILocation(line: 596, column: 20, scope: !2390, atomGroup: 18, atomRank: 2)
!2456 = !DILocation(line: 597, column: 20, scope: !2390, atomGroup: 19, atomRank: 2)
!2457 = !DILocation(line: 598, column: 9, scope: !2390, atomGroup: 20, atomRank: 2)
!2458 = !DILocation(line: 599, column: 13, scope: !2390)
!2459 = !DILocation(line: 599, column: 15, scope: !2390)
!2460 = !DILocation(line: 599, column: 35, scope: !2390)
!2461 = !DILocation(line: 599, column: 37, scope: !2390)
!2462 = !DILocation(line: 599, column: 30, scope: !2390)
!2463 = !DILocation(line: 599, column: 57, scope: !2390)
!2464 = !DILocation(line: 599, column: 59, scope: !2390)
!2465 = !DILocation(line: 599, column: 52, scope: !2390, atomGroup: 21, atomRank: 2)
!2466 = !DILocation(line: 600, column: 14, scope: !2390)
!2467 = !DILocation(line: 600, column: 16, scope: !2390, atomGroup: 22, atomRank: 2)
!2468 = !DILocation(line: 601, column: 11, scope: !2469, atomGroup: 23, atomRank: 2)
!2469 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 601, column: 9)
!2470 = !DILocation(line: 601, column: 11, scope: !2469, atomGroup: 23, atomRank: 1)
!2471 = !DILocation(line: 604, column: 27, scope: !2390)
!2472 = !DILocation(line: 604, column: 17, scope: !2390, atomGroup: 25, atomRank: 2)
!2473 = !DILocation(line: 605, column: 17, scope: !2390, atomGroup: 26, atomRank: 2)
!2474 = !DILocation(line: 606, column: 17, scope: !2390, atomGroup: 27, atomRank: 2)
!2475 = !DILocation(line: 607, column: 11, scope: !2390, atomGroup: 28, atomRank: 2)
!2476 = !DILocation(line: 608, column: 20, scope: !2390, atomGroup: 29, atomRank: 2)
!2477 = !DILocation(line: 609, column: 20, scope: !2390, atomGroup: 30, atomRank: 2)
!2478 = !DILocation(line: 610, column: 20, scope: !2390, atomGroup: 31, atomRank: 2)
!2479 = !DILocation(line: 611, column: 9, scope: !2390, atomGroup: 32, atomRank: 2)
!2480 = !DILocation(line: 612, column: 13, scope: !2390)
!2481 = !DILocation(line: 612, column: 15, scope: !2390)
!2482 = !DILocation(line: 612, column: 35, scope: !2390)
!2483 = !DILocation(line: 612, column: 37, scope: !2390)
!2484 = !DILocation(line: 612, column: 30, scope: !2390)
!2485 = !DILocation(line: 612, column: 57, scope: !2390)
!2486 = !DILocation(line: 612, column: 59, scope: !2390)
!2487 = !DILocation(line: 612, column: 52, scope: !2390, atomGroup: 33, atomRank: 2)
!2488 = !DILocation(line: 613, column: 14, scope: !2390)
!2489 = !DILocation(line: 613, column: 16, scope: !2390, atomGroup: 34, atomRank: 2)
!2490 = !DILocation(line: 614, column: 11, scope: !2491, atomGroup: 35, atomRank: 2)
!2491 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 614, column: 9)
!2492 = !DILocation(line: 614, column: 11, scope: !2491, atomGroup: 35, atomRank: 1)
!2493 = !DILocation(line: 617, column: 25, scope: !2390)
!2494 = !DILocation(line: 617, column: 9, scope: !2390, atomGroup: 37, atomRank: 2)
!2495 = !DILocation(line: 618, column: 13, scope: !2390)
!2496 = !DILocation(line: 618, column: 15, scope: !2390)
!2497 = !DILocation(line: 618, column: 35, scope: !2390)
!2498 = !DILocation(line: 618, column: 37, scope: !2390)
!2499 = !DILocation(line: 618, column: 30, scope: !2390)
!2500 = !DILocation(line: 618, column: 57, scope: !2390)
!2501 = !DILocation(line: 618, column: 59, scope: !2390)
!2502 = !DILocation(line: 618, column: 52, scope: !2390, atomGroup: 38, atomRank: 2)
!2503 = !DILocation(line: 619, column: 19, scope: !2390)
!2504 = !DILocation(line: 619, column: 14, scope: !2390, atomGroup: 39, atomRank: 2)
!2505 = !DILocation(line: 620, column: 11, scope: !2506, atomGroup: 40, atomRank: 2)
!2506 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 620, column: 9)
!2507 = !DILocation(line: 620, column: 11, scope: !2506, atomGroup: 40, atomRank: 1)
!2508 = !DILocation(line: 623, column: 25, scope: !2390)
!2509 = !DILocation(line: 623, column: 9, scope: !2390, atomGroup: 42, atomRank: 2)
!2510 = !DILocation(line: 624, column: 13, scope: !2390)
!2511 = !DILocation(line: 624, column: 15, scope: !2390)
!2512 = !DILocation(line: 624, column: 35, scope: !2390)
!2513 = !DILocation(line: 624, column: 37, scope: !2390)
!2514 = !DILocation(line: 624, column: 30, scope: !2390)
!2515 = !DILocation(line: 624, column: 57, scope: !2390)
!2516 = !DILocation(line: 624, column: 59, scope: !2390)
!2517 = !DILocation(line: 624, column: 52, scope: !2390, atomGroup: 43, atomRank: 2)
!2518 = !DILocation(line: 625, column: 19, scope: !2390)
!2519 = !DILocation(line: 625, column: 14, scope: !2390, atomGroup: 44, atomRank: 2)
!2520 = !DILocation(line: 626, column: 11, scope: !2521, atomGroup: 45, atomRank: 2)
!2521 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 626, column: 9)
!2522 = !DILocation(line: 626, column: 11, scope: !2521, atomGroup: 45, atomRank: 1)
!2523 = !DILocation(line: 629, column: 25, scope: !2390)
!2524 = !DILocation(line: 629, column: 9, scope: !2390, atomGroup: 47, atomRank: 2)
!2525 = !DILocation(line: 630, column: 13, scope: !2390)
!2526 = !DILocation(line: 630, column: 15, scope: !2390)
!2527 = !DILocation(line: 630, column: 35, scope: !2390)
!2528 = !DILocation(line: 630, column: 37, scope: !2390)
!2529 = !DILocation(line: 630, column: 30, scope: !2390)
!2530 = !DILocation(line: 630, column: 57, scope: !2390)
!2531 = !DILocation(line: 630, column: 59, scope: !2390)
!2532 = !DILocation(line: 630, column: 52, scope: !2390, atomGroup: 48, atomRank: 2)
!2533 = !DILocation(line: 631, column: 19, scope: !2390)
!2534 = !DILocation(line: 631, column: 14, scope: !2390, atomGroup: 49, atomRank: 2)
!2535 = !DILocation(line: 632, column: 11, scope: !2536, atomGroup: 50, atomRank: 2)
!2536 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 632, column: 9)
!2537 = !DILocation(line: 632, column: 11, scope: !2536, atomGroup: 50, atomRank: 1)
!2538 = !DILocation(line: 635, column: 29, scope: !2390)
!2539 = !DILocation(line: 635, column: 47, scope: !2390)
!2540 = !DILocation(line: 635, column: 41, scope: !2390)
!2541 = !DILocation(line: 635, column: 9, scope: !2390, atomGroup: 52, atomRank: 2)
!2542 = !DILocation(line: 636, column: 15, scope: !2390)
!2543 = !DILocation(line: 636, column: 37, scope: !2390)
!2544 = !DILocation(line: 636, column: 30, scope: !2390, atomGroup: 53, atomRank: 2)
!2545 = !DILocation(line: 637, column: 13, scope: !2390)
!2546 = !DILocation(line: 637, column: 15, scope: !2390)
!2547 = !DILocation(line: 637, column: 37, scope: !2390)
!2548 = !DILocation(line: 637, column: 30, scope: !2390, atomGroup: 54, atomRank: 2)
!2549 = !DILocation(line: 638, column: 14, scope: !2390, atomGroup: 55, atomRank: 2)
!2550 = !DILocation(line: 639, column: 11, scope: !2551, atomGroup: 56, atomRank: 2)
!2551 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 639, column: 9)
!2552 = !DILocation(line: 639, column: 11, scope: !2551, atomGroup: 56, atomRank: 1)
!2553 = !DILocation(line: 642, column: 29, scope: !2390)
!2554 = !DILocation(line: 642, column: 47, scope: !2390)
!2555 = !DILocation(line: 642, column: 41, scope: !2390)
!2556 = !DILocation(line: 642, column: 9, scope: !2390, atomGroup: 58, atomRank: 2)
!2557 = !DILocation(line: 643, column: 15, scope: !2390)
!2558 = !DILocation(line: 643, column: 37, scope: !2390)
!2559 = !DILocation(line: 643, column: 30, scope: !2390, atomGroup: 59, atomRank: 2)
!2560 = !DILocation(line: 644, column: 13, scope: !2390)
!2561 = !DILocation(line: 644, column: 15, scope: !2390)
!2562 = !DILocation(line: 644, column: 37, scope: !2390)
!2563 = !DILocation(line: 644, column: 30, scope: !2390, atomGroup: 60, atomRank: 2)
!2564 = !DILocation(line: 645, column: 14, scope: !2390, atomGroup: 61, atomRank: 2)
!2565 = !DILocation(line: 646, column: 11, scope: !2566, atomGroup: 62, atomRank: 2)
!2566 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 646, column: 9)
!2567 = !DILocation(line: 646, column: 11, scope: !2566, atomGroup: 62, atomRank: 1)
!2568 = !DILocation(line: 649, column: 29, scope: !2390)
!2569 = !DILocation(line: 649, column: 47, scope: !2390)
!2570 = !DILocation(line: 649, column: 41, scope: !2390)
!2571 = !DILocation(line: 649, column: 9, scope: !2390, atomGroup: 64, atomRank: 2)
!2572 = !DILocation(line: 650, column: 15, scope: !2390)
!2573 = !DILocation(line: 650, column: 37, scope: !2390)
!2574 = !DILocation(line: 650, column: 30, scope: !2390, atomGroup: 65, atomRank: 2)
!2575 = !DILocation(line: 651, column: 15, scope: !2390)
!2576 = !DILocation(line: 651, column: 37, scope: !2390)
!2577 = !DILocation(line: 651, column: 30, scope: !2390, atomGroup: 66, atomRank: 2)
!2578 = !DILocation(line: 652, column: 14, scope: !2390, atomGroup: 67, atomRank: 2)
!2579 = !DILocation(line: 653, column: 11, scope: !2580, atomGroup: 68, atomRank: 2)
!2580 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 653, column: 9)
!2581 = !DILocation(line: 653, column: 11, scope: !2580, atomGroup: 68, atomRank: 1)
!2582 = !DILocation(line: 656, column: 29, scope: !2390)
!2583 = !DILocation(line: 656, column: 47, scope: !2390)
!2584 = !DILocation(line: 656, column: 41, scope: !2390)
!2585 = !DILocation(line: 656, column: 9, scope: !2390, atomGroup: 70, atomRank: 2)
!2586 = !DILocation(line: 657, column: 15, scope: !2390)
!2587 = !DILocation(line: 657, column: 37, scope: !2390)
!2588 = !DILocation(line: 657, column: 30, scope: !2390, atomGroup: 71, atomRank: 2)
!2589 = !DILocation(line: 658, column: 15, scope: !2390)
!2590 = !DILocation(line: 658, column: 37, scope: !2390)
!2591 = !DILocation(line: 658, column: 30, scope: !2390, atomGroup: 72, atomRank: 2)
!2592 = !DILocation(line: 659, column: 14, scope: !2390, atomGroup: 73, atomRank: 2)
!2593 = !DILocation(line: 660, column: 11, scope: !2594, atomGroup: 74, atomRank: 2)
!2594 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 660, column: 9)
!2595 = !DILocation(line: 660, column: 11, scope: !2594, atomGroup: 74, atomRank: 1)
!2596 = !DILocation(line: 663, column: 29, scope: !2390)
!2597 = !DILocation(line: 663, column: 47, scope: !2390)
!2598 = !DILocation(line: 663, column: 41, scope: !2390)
!2599 = !DILocation(line: 663, column: 9, scope: !2390, atomGroup: 76, atomRank: 2)
!2600 = !DILocation(line: 664, column: 15, scope: !2390)
!2601 = !DILocation(line: 664, column: 37, scope: !2390)
!2602 = !DILocation(line: 664, column: 30, scope: !2390, atomGroup: 77, atomRank: 2)
!2603 = !DILocation(line: 665, column: 15, scope: !2390)
!2604 = !DILocation(line: 665, column: 37, scope: !2390)
!2605 = !DILocation(line: 665, column: 30, scope: !2390, atomGroup: 78, atomRank: 2)
!2606 = !DILocation(line: 666, column: 14, scope: !2390, atomGroup: 79, atomRank: 2)
!2607 = !DILocation(line: 667, column: 11, scope: !2608, atomGroup: 80, atomRank: 2)
!2608 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 667, column: 9)
!2609 = !DILocation(line: 667, column: 11, scope: !2608, atomGroup: 80, atomRank: 1)
!2610 = !DILocation(line: 670, column: 29, scope: !2390)
!2611 = !DILocation(line: 670, column: 47, scope: !2390)
!2612 = !DILocation(line: 670, column: 41, scope: !2390)
!2613 = !DILocation(line: 670, column: 9, scope: !2390, atomGroup: 82, atomRank: 2)
!2614 = !DILocation(line: 671, column: 15, scope: !2390)
!2615 = !DILocation(line: 671, column: 37, scope: !2390)
!2616 = !DILocation(line: 671, column: 30, scope: !2390, atomGroup: 83, atomRank: 2)
!2617 = !DILocation(line: 672, column: 15, scope: !2390)
!2618 = !DILocation(line: 672, column: 37, scope: !2390)
!2619 = !DILocation(line: 672, column: 30, scope: !2390, atomGroup: 84, atomRank: 2)
!2620 = !DILocation(line: 673, column: 14, scope: !2390, atomGroup: 85, atomRank: 2)
!2621 = !DILocation(line: 674, column: 11, scope: !2622, atomGroup: 86, atomRank: 2)
!2622 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 674, column: 9)
!2623 = !DILocation(line: 674, column: 11, scope: !2622, atomGroup: 86, atomRank: 1)
!2624 = !DILocation(line: 677, column: 29, scope: !2390)
!2625 = !DILocation(line: 677, column: 47, scope: !2390)
!2626 = !DILocation(line: 677, column: 41, scope: !2390)
!2627 = !DILocation(line: 677, column: 9, scope: !2390, atomGroup: 88, atomRank: 2)
!2628 = !DILocation(line: 678, column: 15, scope: !2390)
!2629 = !DILocation(line: 678, column: 37, scope: !2390)
!2630 = !DILocation(line: 678, column: 30, scope: !2390, atomGroup: 89, atomRank: 2)
!2631 = !DILocation(line: 679, column: 15, scope: !2390)
!2632 = !DILocation(line: 679, column: 37, scope: !2390)
!2633 = !DILocation(line: 679, column: 30, scope: !2390, atomGroup: 90, atomRank: 2)
!2634 = !DILocation(line: 680, column: 14, scope: !2390, atomGroup: 91, atomRank: 2)
!2635 = !DILocation(line: 681, column: 11, scope: !2636, atomGroup: 92, atomRank: 2)
!2636 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 681, column: 9)
!2637 = !DILocation(line: 681, column: 11, scope: !2636, atomGroup: 92, atomRank: 1)
!2638 = !DILocation(line: 684, column: 29, scope: !2390)
!2639 = !DILocation(line: 684, column: 47, scope: !2390)
!2640 = !DILocation(line: 684, column: 41, scope: !2390)
!2641 = !DILocation(line: 684, column: 9, scope: !2390, atomGroup: 94, atomRank: 2)
!2642 = !DILocation(line: 685, column: 15, scope: !2390)
!2643 = !DILocation(line: 685, column: 37, scope: !2390)
!2644 = !DILocation(line: 685, column: 30, scope: !2390, atomGroup: 95, atomRank: 2)
!2645 = !DILocation(line: 686, column: 15, scope: !2390)
!2646 = !DILocation(line: 686, column: 37, scope: !2390)
!2647 = !DILocation(line: 686, column: 30, scope: !2390, atomGroup: 96, atomRank: 2)
!2648 = !DILocation(line: 687, column: 14, scope: !2390, atomGroup: 97, atomRank: 2)
!2649 = !DILocation(line: 688, column: 11, scope: !2650, atomGroup: 98, atomRank: 2)
!2650 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 688, column: 9)
!2651 = !DILocation(line: 688, column: 11, scope: !2650, atomGroup: 98, atomRank: 1)
!2652 = !DILocation(line: 691, column: 29, scope: !2390)
!2653 = !DILocation(line: 691, column: 47, scope: !2390)
!2654 = !DILocation(line: 691, column: 41, scope: !2390)
!2655 = !DILocation(line: 691, column: 9, scope: !2390, atomGroup: 100, atomRank: 2)
!2656 = !DILocation(line: 692, column: 15, scope: !2390)
!2657 = !DILocation(line: 692, column: 37, scope: !2390)
!2658 = !DILocation(line: 692, column: 30, scope: !2390, atomGroup: 101, atomRank: 2)
!2659 = !DILocation(line: 693, column: 15, scope: !2390)
!2660 = !DILocation(line: 693, column: 37, scope: !2390)
!2661 = !DILocation(line: 693, column: 30, scope: !2390, atomGroup: 102, atomRank: 2)
!2662 = !DILocation(line: 694, column: 14, scope: !2390, atomGroup: 103, atomRank: 2)
!2663 = !DILocation(line: 695, column: 11, scope: !2664, atomGroup: 104, atomRank: 2)
!2664 = distinct !DILexicalBlock(scope: !2390, file: !53, line: 695, column: 9)
!2665 = !DILocation(line: 699, column: 1, scope: !2390)
!2666 = !DILocation(line: 699, column: 1, scope: !2390, atomGroup: 107, atomRank: 1)
!2667 = !DISubprogram(name: "Vec3_Copy", scope: !53, file: !53, line: 47, type: !467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2668 = distinct !DISubprogram(name: "ColObb_Contact", scope: !53, file: !53, line: 725, type: !2669, scopeLine: 725, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2671, keyInstructions: true)
!2669 = !DISubroutineType(types: !2670)
!2670 = !{!22, !500, !500, !120, !120, !2321}
!2671 = !{!2672, !2673, !2674, !2675, !2676, !2677, !2678, !2679, !2680, !2681, !2682, !2683, !2684, !2685, !2686, !2687, !2688, !2689, !2690, !2691, !2692, !2693, !2694, !2695, !2697, !2698, !2699, !2700, !2701, !2702, !2703, !2704, !2705, !2706, !2707, !2708, !2714, !2715, !2716, !2718, !2719, !2720, !2725, !2726, !2727}
!2672 = !DILocalVariable(name: "a", arg: 1, scope: !2668, file: !53, line: 725, type: !500)
!2673 = !DILocalVariable(name: "b", arg: 2, scope: !2668, file: !53, line: 725, type: !500)
!2674 = !DILocalVariable(name: "normal", arg: 3, scope: !2668, file: !53, line: 725, type: !120)
!2675 = !DILocalVariable(name: "point", arg: 4, scope: !2668, file: !53, line: 725, type: !120)
!2676 = !DILocalVariable(name: "depth", arg: 5, scope: !2668, file: !53, line: 725, type: !2321)
!2677 = !DILocalVariable(name: "diff", scope: !2668, file: !53, line: 726, type: !6)
!2678 = !DILocalVariable(name: "R", scope: !2668, file: !53, line: 727, type: !2400)
!2679 = !DILocalVariable(name: "absR", scope: !2668, file: !53, line: 728, type: !2400)
!2680 = !DILocalVariable(name: "dA", scope: !2668, file: !53, line: 729, type: !743)
!2681 = !DILocalVariable(name: "dB", scope: !2668, file: !53, line: 730, type: !743)
!2682 = !DILocalVariable(name: "pA", scope: !2668, file: !53, line: 731, type: !743)
!2683 = !DILocalVariable(name: "pB", scope: !2668, file: !53, line: 732, type: !743)
!2684 = !DILocalVariable(name: "n", scope: !2668, file: !53, line: 733, type: !6)
!2685 = !DILocalVariable(name: "sgn", scope: !2668, file: !53, line: 734, type: !25)
!2686 = !DILocalVariable(name: "s", scope: !2668, file: !53, line: 735, type: !11)
!2687 = !DILocalVariable(name: "u", scope: !2668, file: !53, line: 736, type: !11)
!2688 = !DILocalVariable(name: "t", scope: !2668, file: !53, line: 737, type: !11)
!2689 = !DILocalVariable(name: "ra", scope: !2668, file: !53, line: 738, type: !11)
!2690 = !DILocalVariable(name: "rb", scope: !2668, file: !53, line: 739, type: !11)
!2691 = !DILocalVariable(name: "sum", scope: !2668, file: !53, line: 740, type: !11)
!2692 = !DILocalVariable(name: "d", scope: !2668, file: !53, line: 741, type: !11)
!2693 = !DILocalVariable(name: "len", scope: !2668, file: !53, line: 742, type: !11)
!2694 = !DILocalVariable(name: "w", scope: !2668, file: !53, line: 743, type: !11)
!2695 = !DILocalVariable(name: "ha", scope: !2668, file: !53, line: 744, type: !2696)
!2696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!2697 = !DILocalVariable(name: "hb", scope: !2668, file: !53, line: 745, type: !2696)
!2698 = !DILocalVariable(name: "code", scope: !2668, file: !53, line: 746, type: !22)
!2699 = !DILocalVariable(name: "i", scope: !2668, file: !53, line: 747, type: !22)
!2700 = !DILocalVariable(name: "j", scope: !2668, file: !53, line: 748, type: !22)
!2701 = !DILocalVariable(name: "i1", scope: !2668, file: !53, line: 749, type: !22)
!2702 = !DILocalVariable(name: "i2", scope: !2668, file: !53, line: 750, type: !22)
!2703 = !DILocalVariable(name: "j1", scope: !2668, file: !53, line: 751, type: !22)
!2704 = !DILocalVariable(name: "j2", scope: !2668, file: !53, line: 752, type: !22)
!2705 = !DILocalVariable(name: "k", scope: !2668, file: !53, line: 753, type: !22)
!2706 = !DILocalVariable(name: "m", scope: !2668, file: !53, line: 754, type: !22)
!2707 = !DILocalVariable(name: "eq", scope: !2668, file: !53, line: 755, type: !22)
!2708 = !DILocalVariable(name: "__r2l12", scope: !2709, file: !53, line: 799, type: !13)
!2709 = distinct !DILexicalBlock(scope: !2710, file: !53, line: 799, column: 19)
!2710 = distinct !DILexicalBlock(scope: !2711, file: !53, line: 788, column: 33)
!2711 = distinct !DILexicalBlock(scope: !2712, file: !53, line: 788, column: 9)
!2712 = distinct !DILexicalBlock(scope: !2713, file: !53, line: 785, column: 29)
!2713 = distinct !DILexicalBlock(scope: !2668, file: !53, line: 785, column: 5)
!2714 = !DILocalVariable(name: "__r2l13", scope: !2709, file: !53, line: 799, type: !11)
!2715 = !DILocalVariable(name: "__r2l14", scope: !2709, file: !53, line: 799, type: !13)
!2716 = !DILocalVariable(name: "__r2l15", scope: !2717, file: !53, line: 800, type: !13)
!2717 = distinct !DILexicalBlock(scope: !2710, file: !53, line: 800, column: 20)
!2718 = !DILocalVariable(name: "__r2l16", scope: !2717, file: !53, line: 800, type: !13)
!2719 = !DILocalVariable(name: "__r2l17", scope: !2717, file: !53, line: 800, type: !11)
!2720 = !DILocalVariable(name: "sa1", scope: !2721, file: !53, line: 871, type: !11)
!2721 = distinct !DILexicalBlock(scope: !2722, file: !53, line: 869, column: 37)
!2722 = distinct !DILexicalBlock(scope: !2723, file: !53, line: 869, column: 16)
!2723 = distinct !DILexicalBlock(scope: !2724, file: !53, line: 842, column: 16)
!2724 = distinct !DILexicalBlock(scope: !2668, file: !53, line: 816, column: 9)
!2725 = !DILocalVariable(name: "sa2", scope: !2721, file: !53, line: 872, type: !11)
!2726 = !DILocalVariable(name: "sb1", scope: !2721, file: !53, line: 873, type: !11)
!2727 = !DILocalVariable(name: "sb2", scope: !2721, file: !53, line: 874, type: !11)
!2728 = distinct !DIAssignID()
!2729 = !DILocation(line: 0, scope: !2668)
!2730 = distinct !DIAssignID()
!2731 = distinct !DIAssignID()
!2732 = distinct !DIAssignID()
!2733 = distinct !DIAssignID()
!2734 = distinct !DIAssignID()
!2735 = distinct !DIAssignID()
!2736 = distinct !DIAssignID()
!2737 = distinct !DIAssignID()
!2738 = distinct !DIAssignID()
!2739 = !DILocation(line: 726, column: 5, scope: !2668)
!2740 = !DILocation(line: 727, column: 5, scope: !2668)
!2741 = !DILocation(line: 728, column: 5, scope: !2668)
!2742 = !DILocation(line: 729, column: 5, scope: !2668)
!2743 = !DILocation(line: 730, column: 5, scope: !2668)
!2744 = !DILocation(line: 731, column: 5, scope: !2668)
!2745 = !DILocation(line: 732, column: 5, scope: !2668)
!2746 = !DILocation(line: 733, column: 5, scope: !2668)
!2747 = !DILocation(line: 735, column: 5, scope: !2668)
!2748 = !DILocation(line: 736, column: 5, scope: !2668)
!2749 = !DILocation(line: 744, column: 35, scope: !2668)
!2750 = !DILocation(line: 744, column: 31, scope: !2668, atomGroup: 1, atomRank: 2)
!2751 = !DILocation(line: 745, column: 35, scope: !2668)
!2752 = !DILocation(line: 745, column: 31, scope: !2668, atomGroup: 2, atomRank: 2)
!2753 = !DILocation(line: 757, column: 14, scope: !2668, atomGroup: 4, atomRank: 2)
!2754 = !DILocation(line: 757, column: 12, scope: !2668, atomGroup: 4, atomRank: 1)
!2755 = !DILocation(line: 758, column: 5, scope: !2668)
!2756 = !DILocation(line: 762, column: 21, scope: !2757, atomGroup: 8, atomRank: 2)
!2757 = distinct !DILexicalBlock(scope: !2758, file: !53, line: 761, column: 29)
!2758 = distinct !DILexicalBlock(scope: !2668, file: !53, line: 761, column: 5)
!2759 = !DILocation(line: 762, column: 19, scope: !2757, atomGroup: 8, atomRank: 1)
!2760 = !DILocation(line: 763, column: 21, scope: !2757, atomGroup: 9, atomRank: 2)
!2761 = !DILocation(line: 763, column: 9, scope: !2757)
!2762 = !DILocation(line: 763, column: 19, scope: !2757, atomGroup: 9, atomRank: 1)
!2763 = !DILocation(line: 764, column: 21, scope: !2757, atomGroup: 10, atomRank: 2)
!2764 = !DILocation(line: 764, column: 9, scope: !2757)
!2765 = !DILocation(line: 764, column: 19, scope: !2757, atomGroup: 10, atomRank: 1)
!2766 = !DILocation(line: 765, column: 19, scope: !2757, atomGroup: 11, atomRank: 2)
!2767 = !DILocation(line: 765, column: 17, scope: !2757, atomGroup: 11, atomRank: 1)
!2768 = !DILocation(line: 766, column: 24, scope: !2757, atomGroup: 12, atomRank: 2)
!2769 = !DILocation(line: 766, column: 22, scope: !2757, atomGroup: 12, atomRank: 1)
!2770 = !DILocation(line: 767, column: 24, scope: !2757, atomGroup: 13, atomRank: 2)
!2771 = !DILocation(line: 767, column: 9, scope: !2757)
!2772 = !DILocation(line: 767, column: 22, scope: !2757, atomGroup: 13, atomRank: 1)
!2773 = !DILocation(line: 768, column: 24, scope: !2757, atomGroup: 14, atomRank: 2)
!2774 = !DILocation(line: 768, column: 9, scope: !2757)
!2775 = !DILocation(line: 768, column: 22, scope: !2757, atomGroup: 14, atomRank: 1)
!2776 = !DILocation(line: 769, column: 13, scope: !2757, atomGroup: 15, atomRank: 2)
!2777 = !DILocation(line: 770, column: 14, scope: !2757)
!2778 = !DILocation(line: 770, column: 20, scope: !2757)
!2779 = !DILocation(line: 770, column: 37, scope: !2757)
!2780 = !DILocation(line: 770, column: 43, scope: !2757)
!2781 = !DILocation(line: 770, column: 35, scope: !2757)
!2782 = !DILocation(line: 770, column: 60, scope: !2757)
!2783 = !DILocation(line: 770, column: 66, scope: !2757)
!2784 = !DILocation(line: 770, column: 58, scope: !2757, atomGroup: 16, atomRank: 2)
!2785 = !DILocation(line: 771, column: 15, scope: !2757)
!2786 = !DILocation(line: 771, column: 21, scope: !2757, atomGroup: 17, atomRank: 2)
!2787 = !DILocation(line: 772, column: 17, scope: !2757, atomGroup: 18, atomRank: 2)
!2788 = !DILocation(line: 773, column: 15, scope: !2789, atomGroup: 19, atomRank: 2)
!2789 = distinct !DILexicalBlock(scope: !2757, file: !53, line: 773, column: 13)
!2790 = !DILocation(line: 773, column: 15, scope: !2789, atomGroup: 19, atomRank: 1)
!2791 = !DILocation(line: 773, column: 47, scope: !2792)
!2792 = distinct !DILexicalBlock(scope: !2757, file: !53, line: 773, column: 43)
!2793 = !DILocation(line: 773, column: 45, scope: !2792, atomGroup: 21, atomRank: 2)
!2794 = !DILocation(line: 773, column: 45, scope: !2792, atomGroup: 21, atomRank: 1)
!2795 = !DILocation(line: 773, column: 64, scope: !2796, atomGroup: 22, atomRank: 1)
!2796 = distinct !DILexicalBlock(scope: !2792, file: !53, line: 773, column: 55)
!2797 = !DILocation(line: 773, column: 81, scope: !2796)
!2798 = !DILocation(line: 762, column: 31, scope: !2757)
!2799 = !DILocation(line: 762, column: 21, scope: !2757, atomGroup: 634, atomRank: 2)
!2800 = !DILocation(line: 762, column: 9, scope: !2757)
!2801 = !DILocation(line: 762, column: 19, scope: !2757, atomGroup: 634, atomRank: 1)
!2802 = !DILocation(line: 763, column: 21, scope: !2757, atomGroup: 635, atomRank: 2)
!2803 = !DILocation(line: 763, column: 19, scope: !2757, atomGroup: 635, atomRank: 1)
!2804 = !DILocation(line: 764, column: 21, scope: !2757, atomGroup: 636, atomRank: 2)
!2805 = !DILocation(line: 764, column: 19, scope: !2757, atomGroup: 636, atomRank: 1)
!2806 = !DILocation(line: 765, column: 19, scope: !2757, atomGroup: 637, atomRank: 2)
!2807 = !DILocation(line: 765, column: 9, scope: !2757)
!2808 = !DILocation(line: 765, column: 17, scope: !2757, atomGroup: 637, atomRank: 1)
!2809 = !DILocation(line: 766, column: 24, scope: !2757, atomGroup: 638, atomRank: 2)
!2810 = !DILocation(line: 766, column: 9, scope: !2757)
!2811 = !DILocation(line: 766, column: 22, scope: !2757, atomGroup: 638, atomRank: 1)
!2812 = !DILocation(line: 767, column: 24, scope: !2757, atomGroup: 639, atomRank: 2)
!2813 = !DILocation(line: 767, column: 22, scope: !2757, atomGroup: 639, atomRank: 1)
!2814 = !DILocation(line: 768, column: 24, scope: !2757, atomGroup: 640, atomRank: 2)
!2815 = !DILocation(line: 768, column: 22, scope: !2757, atomGroup: 640, atomRank: 1)
!2816 = !DILocation(line: 769, column: 13, scope: !2757, atomGroup: 641, atomRank: 2)
!2817 = !DILocation(line: 770, column: 58, scope: !2757, atomGroup: 642, atomRank: 2)
!2818 = !DILocation(line: 771, column: 21, scope: !2757, atomGroup: 643, atomRank: 2)
!2819 = !DILocation(line: 772, column: 17, scope: !2757, atomGroup: 644, atomRank: 2)
!2820 = !DILocation(line: 773, column: 15, scope: !2789, atomGroup: 645, atomRank: 2)
!2821 = !DILocation(line: 773, column: 15, scope: !2789, atomGroup: 645, atomRank: 1)
!2822 = !DILocation(line: 773, column: 45, scope: !2792, atomGroup: 646, atomRank: 2)
!2823 = !DILocation(line: 773, column: 45, scope: !2792, atomGroup: 646, atomRank: 1)
!2824 = !DILocation(line: 773, column: 64, scope: !2796, atomGroup: 647, atomRank: 1)
!2825 = !DILocation(line: 762, column: 21, scope: !2757, atomGroup: 651, atomRank: 2)
!2826 = !DILocation(line: 762, column: 19, scope: !2757, atomGroup: 651, atomRank: 1)
!2827 = !DILocation(line: 763, column: 21, scope: !2757, atomGroup: 652, atomRank: 2)
!2828 = !DILocation(line: 763, column: 19, scope: !2757, atomGroup: 652, atomRank: 1)
!2829 = !DILocation(line: 764, column: 21, scope: !2757, atomGroup: 653, atomRank: 2)
!2830 = !DILocation(line: 764, column: 19, scope: !2757, atomGroup: 653, atomRank: 1)
!2831 = !DILocation(line: 765, column: 19, scope: !2757, atomGroup: 654, atomRank: 2)
!2832 = !DILocation(line: 765, column: 17, scope: !2757, atomGroup: 654, atomRank: 1)
!2833 = !DILocation(line: 766, column: 24, scope: !2757, atomGroup: 655, atomRank: 2)
!2834 = !DILocation(line: 766, column: 22, scope: !2757, atomGroup: 655, atomRank: 1)
!2835 = !DILocation(line: 767, column: 24, scope: !2757, atomGroup: 656, atomRank: 2)
!2836 = !DILocation(line: 767, column: 22, scope: !2757, atomGroup: 656, atomRank: 1)
!2837 = !DILocation(line: 768, column: 24, scope: !2757, atomGroup: 657, atomRank: 2)
!2838 = !DILocation(line: 768, column: 22, scope: !2757, atomGroup: 657, atomRank: 1)
!2839 = !DILocation(line: 769, column: 13, scope: !2757, atomGroup: 658, atomRank: 2)
!2840 = !DILocation(line: 770, column: 58, scope: !2757, atomGroup: 659, atomRank: 2)
!2841 = !DILocation(line: 771, column: 21, scope: !2757, atomGroup: 660, atomRank: 2)
!2842 = !DILocation(line: 772, column: 17, scope: !2757, atomGroup: 661, atomRank: 2)
!2843 = !DILocation(line: 773, column: 15, scope: !2789, atomGroup: 662, atomRank: 2)
!2844 = !DILocation(line: 773, column: 15, scope: !2789, atomGroup: 662, atomRank: 1)
!2845 = !DILocation(line: 773, column: 45, scope: !2792, atomGroup: 663, atomRank: 2)
!2846 = !DILocation(line: 773, column: 45, scope: !2792, atomGroup: 663, atomRank: 1)
!2847 = !DILocation(line: 773, column: 64, scope: !2796, atomGroup: 664, atomRank: 1)
!2848 = !DILocation(line: 777, column: 19, scope: !2849, atomGroup: 29, atomRank: 2)
!2849 = distinct !DILexicalBlock(scope: !2850, file: !53, line: 776, column: 29)
!2850 = distinct !DILexicalBlock(scope: !2668, file: !53, line: 776, column: 5)
!2851 = !DILocation(line: 777, column: 17, scope: !2849, atomGroup: 29, atomRank: 1)
!2852 = !DILocation(line: 778, column: 13, scope: !2849, atomGroup: 30, atomRank: 2)
!2853 = !DILocation(line: 779, column: 14, scope: !2849)
!2854 = !DILocation(line: 779, column: 20, scope: !2849)
!2855 = !DILocation(line: 779, column: 37, scope: !2849)
!2856 = !DILocation(line: 779, column: 43, scope: !2849)
!2857 = !DILocation(line: 779, column: 35, scope: !2849)
!2858 = !DILocation(line: 779, column: 60, scope: !2849)
!2859 = !DILocation(line: 779, column: 66, scope: !2849)
!2860 = !DILocation(line: 779, column: 58, scope: !2849, atomGroup: 31, atomRank: 2)
!2861 = !DILocation(line: 780, column: 20, scope: !2849)
!2862 = !DILocation(line: 780, column: 18, scope: !2849, atomGroup: 32, atomRank: 2)
!2863 = !DILocation(line: 781, column: 17, scope: !2849, atomGroup: 33, atomRank: 2)
!2864 = !DILocation(line: 782, column: 15, scope: !2865, atomGroup: 34, atomRank: 2)
!2865 = distinct !DILexicalBlock(scope: !2849, file: !53, line: 782, column: 13)
!2866 = !DILocation(line: 782, column: 15, scope: !2865, atomGroup: 34, atomRank: 1)
!2867 = !DILocation(line: 782, column: 47, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2849, file: !53, line: 782, column: 43)
!2869 = !DILocation(line: 782, column: 45, scope: !2868, atomGroup: 36, atomRank: 2)
!2870 = !DILocation(line: 782, column: 45, scope: !2868, atomGroup: 36, atomRank: 1)
!2871 = !DILocation(line: 782, column: 64, scope: !2872, atomGroup: 37, atomRank: 1)
!2872 = distinct !DILexicalBlock(scope: !2868, file: !53, line: 782, column: 55)
!2873 = !DILocation(line: 782, column: 85, scope: !2872)
!2874 = !DILocation(line: 777, column: 29, scope: !2849)
!2875 = !DILocation(line: 777, column: 19, scope: !2849, atomGroup: 668, atomRank: 2)
!2876 = !DILocation(line: 777, column: 9, scope: !2849)
!2877 = !DILocation(line: 777, column: 17, scope: !2849, atomGroup: 668, atomRank: 1)
!2878 = !DILocation(line: 778, column: 13, scope: !2849, atomGroup: 669, atomRank: 2)
!2879 = !DILocation(line: 779, column: 58, scope: !2849, atomGroup: 670, atomRank: 2)
!2880 = !DILocation(line: 780, column: 18, scope: !2849, atomGroup: 671, atomRank: 2)
!2881 = !DILocation(line: 781, column: 17, scope: !2849, atomGroup: 672, atomRank: 2)
!2882 = !DILocation(line: 782, column: 15, scope: !2865, atomGroup: 673, atomRank: 2)
!2883 = !DILocation(line: 782, column: 15, scope: !2865, atomGroup: 673, atomRank: 1)
!2884 = !DILocation(line: 782, column: 45, scope: !2868, atomGroup: 674, atomRank: 2)
!2885 = !DILocation(line: 782, column: 45, scope: !2868, atomGroup: 674, atomRank: 1)
!2886 = !DILocation(line: 782, column: 64, scope: !2872, atomGroup: 675, atomRank: 1)
!2887 = !DILocation(line: 777, column: 19, scope: !2849, atomGroup: 680, atomRank: 2)
!2888 = !DILocation(line: 777, column: 17, scope: !2849, atomGroup: 680, atomRank: 1)
!2889 = !DILocation(line: 778, column: 13, scope: !2849, atomGroup: 681, atomRank: 2)
!2890 = !DILocation(line: 779, column: 58, scope: !2849, atomGroup: 682, atomRank: 2)
!2891 = !DILocation(line: 780, column: 18, scope: !2849, atomGroup: 683, atomRank: 2)
!2892 = !DILocation(line: 781, column: 17, scope: !2849, atomGroup: 684, atomRank: 2)
!2893 = !DILocation(line: 782, column: 15, scope: !2865, atomGroup: 685, atomRank: 2)
!2894 = !DILocation(line: 782, column: 15, scope: !2865, atomGroup: 685, atomRank: 1)
!2895 = !DILocation(line: 782, column: 45, scope: !2868, atomGroup: 686, atomRank: 2)
!2896 = !DILocation(line: 782, column: 45, scope: !2868, atomGroup: 686, atomRank: 1)
!2897 = !DILocation(line: 782, column: 64, scope: !2872, atomGroup: 687, atomRank: 1)
!2898 = !DILocation(line: 785, column: 5, scope: !2668, atomGroup: 625, atomRank: 1)
!2899 = !DILocation(line: 786, column: 17, scope: !2712)
!2900 = !DILocation(line: 787, column: 17, scope: !2712)
!2901 = !DILocation(line: 787, column: 14, scope: !2712, atomGroup: 45, atomRank: 2)
!2902 = !DILocation(line: 788, column: 9, scope: !2712, atomGroup: 623, atomRank: 1)
!2903 = !DILocation(line: 789, column: 21, scope: !2710)
!2904 = !DILocation(line: 790, column: 21, scope: !2710)
!2905 = !DILocation(line: 792, column: 24, scope: !2906, atomGroup: 51, atomRank: 1)
!2906 = distinct !DILexicalBlock(scope: !2710, file: !53, line: 792, column: 17)
!2907 = !DILocation(line: 793, column: 23, scope: !2908, atomGroup: 53, atomRank: 2)
!2908 = distinct !DILexicalBlock(scope: !2906, file: !53, line: 792, column: 35)
!2909 = !DILocation(line: 797, column: 68, scope: !2710)
!2910 = !DILocation(line: 794, column: 13, scope: !2908)
!2911 = !DILocation(line: 795, column: 34, scope: !2912)
!2912 = distinct !DILexicalBlock(scope: !2906, file: !53, line: 794, column: 20)
!2913 = !DILocation(line: 795, column: 45, scope: !2912)
!2914 = !DILocation(line: 795, column: 60, scope: !2912)
!2915 = !DILocation(line: 795, column: 71, scope: !2912)
!2916 = !DILocation(line: 795, column: 58, scope: !2912)
!2917 = !DILocation(line: 795, column: 23, scope: !2912, atomGroup: 54, atomRank: 2)
!2918 = !DILocation(line: 0, scope: !2906)
!2919 = !DILocation(line: 797, column: 33, scope: !2710)
!2920 = !DILocation(line: 797, column: 44, scope: !2710)
!2921 = !DILocation(line: 797, column: 42, scope: !2710)
!2922 = !DILocation(line: 797, column: 66, scope: !2710)
!2923 = !DILocation(line: 797, column: 55, scope: !2710)
!2924 = !DILocation(line: 797, column: 17, scope: !2710, atomGroup: 55, atomRank: 2)
!2925 = !DILocation(line: 0, scope: !2709)
!2926 = !DILocation(line: 799, column: 126, scope: !2709)
!2927 = !DILocation(line: 799, column: 137, scope: !2709)
!2928 = !DILocation(line: 799, column: 135, scope: !2709)
!2929 = !DILocation(line: 799, column: 150, scope: !2709)
!2930 = !DILocation(line: 799, column: 161, scope: !2709)
!2931 = !DILocation(line: 799, column: 159, scope: !2709)
!2932 = !DILocation(line: 799, column: 148, scope: !2709)
!2933 = !DILocation(line: 799, column: 110, scope: !2709, atomGroup: 59, atomRank: 2)
!2934 = !DILocation(line: 0, scope: !2305, inlinedAt: !2935)
!2935 = distinct !DILocation(line: 799, column: 175, scope: !2709)
!2936 = !DILocation(line: 517, column: 27, scope: !2314, inlinedAt: !2935)
!2937 = !DILocation(line: 517, column: 9, scope: !2314, inlinedAt: !2935)
!2938 = !DILocation(line: 517, column: 32, scope: !2314, inlinedAt: !2935, atomGroup: 1, atomRank: 2)
!2939 = !DILocation(line: 0, scope: !2717)
!2940 = !DILocation(line: 800, column: 106, scope: !2717)
!2941 = !DILocation(line: 800, column: 132, scope: !2717)
!2942 = !DILocation(line: 800, column: 119, scope: !2717)
!2943 = !DILocation(line: 800, column: 84, scope: !2717, atomGroup: 62, atomRank: 2)
!2944 = !DILocation(line: 0, scope: !2305, inlinedAt: !2945)
!2945 = distinct !DILocation(line: 800, column: 177, scope: !2717)
!2946 = !DILocation(line: 517, column: 27, scope: !2314, inlinedAt: !2945)
!2947 = !DILocation(line: 517, column: 9, scope: !2314, inlinedAt: !2945)
!2948 = !DILocation(line: 517, column: 32, scope: !2314, inlinedAt: !2945, atomGroup: 1, atomRank: 2)
!2949 = !DILocation(line: 801, column: 20, scope: !2950, atomGroup: 64, atomRank: 2)
!2950 = distinct !DILexicalBlock(scope: !2710, file: !53, line: 801, column: 17)
!2951 = !DILocation(line: 801, column: 20, scope: !2950, atomGroup: 64, atomRank: 1)
!2952 = !DILocation(line: 802, column: 22, scope: !2953)
!2953 = distinct !DILexicalBlock(scope: !2950, file: !53, line: 801, column: 26)
!2954 = !DILocation(line: 802, column: 31, scope: !2953)
!2955 = !DILocation(line: 802, column: 29, scope: !2953)
!2956 = !DILocation(line: 802, column: 47, scope: !2953)
!2957 = !DILocation(line: 802, column: 56, scope: !2953)
!2958 = !DILocation(line: 802, column: 54, scope: !2953)
!2959 = !DILocation(line: 802, column: 45, scope: !2953, atomGroup: 65, atomRank: 2)
!2960 = !DILocation(line: 803, column: 22, scope: !2953)
!2961 = !DILocation(line: 803, column: 31, scope: !2953)
!2962 = !DILocation(line: 803, column: 29, scope: !2953)
!2963 = !DILocation(line: 790, column: 18, scope: !2710, atomGroup: 50, atomRank: 2)
!2964 = !DILocation(line: 803, column: 47, scope: !2953)
!2965 = !DILocation(line: 803, column: 56, scope: !2953)
!2966 = !DILocation(line: 803, column: 54, scope: !2953)
!2967 = !DILocation(line: 803, column: 45, scope: !2953, atomGroup: 66, atomRank: 2)
!2968 = !DILocation(line: 804, column: 26, scope: !2953, atomGroup: 67, atomRank: 2)
!2969 = !DILocation(line: 805, column: 25, scope: !2970, atomGroup: 68, atomRank: 2)
!2970 = distinct !DILexicalBlock(scope: !2953, file: !53, line: 805, column: 21)
!2971 = !DILocation(line: 805, column: 25, scope: !2970, atomGroup: 68, atomRank: 1)
!2972 = !DILocation(line: 808, column: 26, scope: !2953)
!2973 = !DILocation(line: 808, column: 31, scope: !2953, atomGroup: 70, atomRank: 2)
!2974 = !DILocation(line: 809, column: 23, scope: !2975, atomGroup: 71, atomRank: 2)
!2975 = distinct !DILexicalBlock(scope: !2953, file: !53, line: 809, column: 21)
!2976 = !DILocation(line: 809, column: 23, scope: !2975, atomGroup: 71, atomRank: 1)
!2977 = !DILocation(line: 810, column: 27, scope: !2978, atomGroup: 72, atomRank: 2)
!2978 = distinct !DILexicalBlock(scope: !2979, file: !53, line: 810, column: 25)
!2979 = distinct !DILexicalBlock(scope: !2975, file: !53, line: 809, column: 34)
!2980 = !DILocation(line: 810, column: 27, scope: !2978, atomGroup: 72, atomRank: 1)
!2981 = !DILocation(line: 810, column: 59, scope: !2982)
!2982 = distinct !DILexicalBlock(scope: !2979, file: !53, line: 810, column: 55)
!2983 = !DILocation(line: 810, column: 57, scope: !2982, atomGroup: 74, atomRank: 2)
!2984 = !DILocation(line: 810, column: 57, scope: !2982, atomGroup: 74, atomRank: 1)
!2985 = !DILocation(line: 810, column: 76, scope: !2986, atomGroup: 75, atomRank: 1)
!2986 = distinct !DILexicalBlock(scope: !2982, file: !53, line: 810, column: 67)
!2987 = !DILocation(line: 810, column: 99, scope: !2986, atomGroup: 76, atomRank: 2)
!2988 = !DILocation(line: 810, column: 105, scope: !2986)
!2989 = !DILocation(line: 788, column: 29, scope: !2711, atomGroup: 77, atomRank: 2)
!2990 = !DILocation(line: 788, column: 23, scope: !2711, atomGroup: 47, atomRank: 1)
!2991 = !DILocation(line: 788, column: 9, scope: !2712, atomGroup: 48, atomRank: 1)
!2992 = distinct !{!2992, !2993, !2994}
!2993 = !DILocation(line: 788, column: 9, scope: !2712)
!2994 = !DILocation(line: 813, column: 9, scope: !2712)
!2995 = !DILocation(line: 785, column: 25, scope: !2713, atomGroup: 79, atomRank: 2)
!2996 = !DILocation(line: 785, column: 19, scope: !2713, atomGroup: 42, atomRank: 1)
!2997 = !DILocation(line: 785, column: 5, scope: !2668, atomGroup: 43, atomRank: 1)
!2998 = distinct !{!2998, !2999, !3000}
!2999 = !DILocation(line: 785, column: 5, scope: !2668)
!3000 = !DILocation(line: 814, column: 5, scope: !2668)
!3001 = !DILocation(line: 816, column: 14, scope: !2724, atomGroup: 81, atomRank: 2)
!3002 = !DILocation(line: 816, column: 14, scope: !2724, atomGroup: 81, atomRank: 1)
!3003 = !DILocation(line: 818, column: 19, scope: !3004)
!3004 = distinct !DILexicalBlock(scope: !2724, file: !53, line: 816, column: 19)
!3005 = !DILocation(line: 818, column: 32, scope: !3004)
!3006 = !DILocation(line: 818, column: 18, scope: !3004, atomGroup: 82, atomRank: 2)
!3007 = !DILocation(line: 819, column: 19, scope: !3004)
!3008 = !DILocation(line: 819, column: 32, scope: !3004)
!3009 = !DILocation(line: 819, column: 18, scope: !3004, atomGroup: 83, atomRank: 2)
!3010 = !DILocation(line: 820, column: 19, scope: !3004)
!3011 = !DILocation(line: 820, column: 32, scope: !3004)
!3012 = !DILocation(line: 820, column: 18, scope: !3004, atomGroup: 84, atomRank: 2)
!3013 = !DILocation(line: 821, column: 15, scope: !3014)
!3014 = distinct !DILexicalBlock(scope: !3004, file: !53, line: 821, column: 13)
!3015 = !DILocation(line: 821, column: 26, scope: !3014, atomGroup: 85, atomRank: 2)
!3016 = !DILocation(line: 0, scope: !3014)
!3017 = !DILocation(line: 821, column: 13, scope: !3014, atomGroup: 85, atomRank: 1)
!3018 = !DILocation(line: 822, column: 23, scope: !3019, atomGroup: 86, atomRank: 1)
!3019 = distinct !DILexicalBlock(scope: !3014, file: !53, line: 821, column: 37)
!3020 = !DILocation(line: 823, column: 39, scope: !3019)
!3021 = !DILocation(line: 823, column: 39, scope: !3019, atomGroup: 87, atomRank: 2)
!3022 = !DILocation(line: 823, column: 21, scope: !3019)
!3023 = !DILocation(line: 823, column: 23, scope: !3019, atomGroup: 87, atomRank: 1)
!3024 = !DILocation(line: 824, column: 39, scope: !3019)
!3025 = !DILocation(line: 824, column: 39, scope: !3019, atomGroup: 88, atomRank: 2)
!3026 = !DILocation(line: 824, column: 21, scope: !3019)
!3027 = !DILocation(line: 824, column: 23, scope: !3019, atomGroup: 88, atomRank: 1)
!3028 = !DILocation(line: 825, column: 34, scope: !3019)
!3029 = !DILocation(line: 825, column: 38, scope: !3019)
!3030 = !DILocation(line: 825, column: 58, scope: !3019)
!3031 = !DILocation(line: 825, column: 45, scope: !3019)
!3032 = !DILocation(line: 825, column: 62, scope: !3019)
!3033 = !DILocation(line: 825, column: 60, scope: !3019)
!3034 = !DILocation(line: 825, column: 36, scope: !3019)
!3035 = !DILocation(line: 825, column: 70, scope: !3019)
!3036 = !DILocation(line: 825, column: 90, scope: !3019)
!3037 = !DILocation(line: 825, column: 77, scope: !3019)
!3038 = !DILocation(line: 825, column: 94, scope: !3019)
!3039 = !DILocation(line: 825, column: 92, scope: !3019)
!3040 = !DILocation(line: 825, column: 68, scope: !3019)
!3041 = !DILocation(line: 826, column: 24, scope: !3019)
!3042 = !DILocation(line: 826, column: 44, scope: !3019)
!3043 = !DILocation(line: 826, column: 31, scope: !3019)
!3044 = !DILocation(line: 826, column: 48, scope: !3019)
!3045 = !DILocation(line: 826, column: 46, scope: !3019)
!3046 = !DILocation(line: 825, column: 100, scope: !3019, atomGroup: 89, atomRank: 2)
!3047 = !DILocation(line: 825, column: 22, scope: !3019, atomGroup: 89, atomRank: 1)
!3048 = !DILocation(line: 827, column: 34, scope: !3019)
!3049 = !DILocation(line: 827, column: 58, scope: !3019)
!3050 = !DILocation(line: 827, column: 45, scope: !3019)
!3051 = !DILocation(line: 827, column: 62, scope: !3019)
!3052 = !DILocation(line: 827, column: 60, scope: !3019)
!3053 = !DILocation(line: 827, column: 36, scope: !3019)
!3054 = !DILocation(line: 827, column: 90, scope: !3019)
!3055 = !DILocation(line: 827, column: 77, scope: !3019)
!3056 = !DILocation(line: 827, column: 94, scope: !3019)
!3057 = !DILocation(line: 827, column: 92, scope: !3019)
!3058 = !DILocation(line: 827, column: 68, scope: !3019)
!3059 = !DILocation(line: 828, column: 44, scope: !3019)
!3060 = !DILocation(line: 828, column: 31, scope: !3019)
!3061 = !DILocation(line: 828, column: 48, scope: !3019)
!3062 = !DILocation(line: 828, column: 46, scope: !3019)
!3063 = !DILocation(line: 827, column: 100, scope: !3019, atomGroup: 90, atomRank: 2)
!3064 = !DILocation(line: 827, column: 20, scope: !3019)
!3065 = !DILocation(line: 827, column: 22, scope: !3019, atomGroup: 90, atomRank: 1)
!3066 = !DILocation(line: 829, column: 34, scope: !3019)
!3067 = !DILocation(line: 829, column: 58, scope: !3019)
!3068 = !DILocation(line: 829, column: 45, scope: !3019)
!3069 = !DILocation(line: 829, column: 62, scope: !3019)
!3070 = !DILocation(line: 829, column: 60, scope: !3019)
!3071 = !DILocation(line: 829, column: 36, scope: !3019)
!3072 = !DILocation(line: 829, column: 90, scope: !3019)
!3073 = !DILocation(line: 829, column: 77, scope: !3019)
!3074 = !DILocation(line: 829, column: 94, scope: !3019)
!3075 = !DILocation(line: 829, column: 92, scope: !3019)
!3076 = !DILocation(line: 829, column: 68, scope: !3019)
!3077 = !DILocation(line: 830, column: 44, scope: !3019)
!3078 = !DILocation(line: 830, column: 31, scope: !3019)
!3079 = !DILocation(line: 830, column: 48, scope: !3019)
!3080 = !DILocation(line: 830, column: 46, scope: !3019)
!3081 = !DILocation(line: 829, column: 100, scope: !3019, atomGroup: 91, atomRank: 2)
!3082 = !DILocation(line: 829, column: 20, scope: !3019)
!3083 = !DILocation(line: 829, column: 22, scope: !3019, atomGroup: 91, atomRank: 1)
!3084 = !DILocation(line: 831, column: 9, scope: !3019)
!3085 = !DILocation(line: 832, column: 25, scope: !3086, atomGroup: 92, atomRank: 2)
!3086 = distinct !DILexicalBlock(scope: !3014, file: !53, line: 831, column: 16)
!3087 = !DILocation(line: 832, column: 23, scope: !3086, atomGroup: 92, atomRank: 1)
!3088 = !DILocation(line: 833, column: 40, scope: !3086)
!3089 = !DILocation(line: 833, column: 25, scope: !3086, atomGroup: 93, atomRank: 2)
!3090 = !DILocation(line: 833, column: 21, scope: !3086)
!3091 = !DILocation(line: 833, column: 23, scope: !3086, atomGroup: 93, atomRank: 1)
!3092 = !DILocation(line: 834, column: 40, scope: !3086)
!3093 = !DILocation(line: 834, column: 25, scope: !3086, atomGroup: 94, atomRank: 2)
!3094 = !DILocation(line: 834, column: 21, scope: !3086)
!3095 = !DILocation(line: 834, column: 23, scope: !3086, atomGroup: 94, atomRank: 1)
!3096 = !DILocation(line: 835, column: 34, scope: !3086)
!3097 = !DILocation(line: 835, column: 38, scope: !3086)
!3098 = !DILocation(line: 835, column: 58, scope: !3086)
!3099 = !DILocation(line: 835, column: 45, scope: !3086)
!3100 = !DILocation(line: 835, column: 62, scope: !3086)
!3101 = !DILocation(line: 835, column: 60, scope: !3086)
!3102 = !DILocation(line: 835, column: 36, scope: !3086)
!3103 = !DILocation(line: 835, column: 70, scope: !3086)
!3104 = !DILocation(line: 835, column: 90, scope: !3086)
!3105 = !DILocation(line: 835, column: 77, scope: !3086)
!3106 = !DILocation(line: 835, column: 94, scope: !3086)
!3107 = !DILocation(line: 835, column: 92, scope: !3086)
!3108 = !DILocation(line: 835, column: 68, scope: !3086)
!3109 = !DILocation(line: 836, column: 24, scope: !3086)
!3110 = !DILocation(line: 836, column: 44, scope: !3086)
!3111 = !DILocation(line: 836, column: 31, scope: !3086)
!3112 = !DILocation(line: 836, column: 48, scope: !3086)
!3113 = !DILocation(line: 836, column: 46, scope: !3086)
!3114 = !DILocation(line: 835, column: 100, scope: !3086, atomGroup: 95, atomRank: 2)
!3115 = !DILocation(line: 835, column: 22, scope: !3086, atomGroup: 95, atomRank: 1)
!3116 = !DILocation(line: 837, column: 34, scope: !3086)
!3117 = !DILocation(line: 837, column: 58, scope: !3086)
!3118 = !DILocation(line: 837, column: 45, scope: !3086)
!3119 = !DILocation(line: 837, column: 62, scope: !3086)
!3120 = !DILocation(line: 837, column: 60, scope: !3086)
!3121 = !DILocation(line: 837, column: 36, scope: !3086)
!3122 = !DILocation(line: 837, column: 90, scope: !3086)
!3123 = !DILocation(line: 837, column: 77, scope: !3086)
!3124 = !DILocation(line: 837, column: 94, scope: !3086)
!3125 = !DILocation(line: 837, column: 92, scope: !3086)
!3126 = !DILocation(line: 837, column: 68, scope: !3086)
!3127 = !DILocation(line: 838, column: 44, scope: !3086)
!3128 = !DILocation(line: 838, column: 31, scope: !3086)
!3129 = !DILocation(line: 838, column: 48, scope: !3086)
!3130 = !DILocation(line: 838, column: 46, scope: !3086)
!3131 = !DILocation(line: 837, column: 100, scope: !3086, atomGroup: 96, atomRank: 2)
!3132 = !DILocation(line: 837, column: 20, scope: !3086)
!3133 = !DILocation(line: 837, column: 22, scope: !3086, atomGroup: 96, atomRank: 1)
!3134 = !DILocation(line: 839, column: 34, scope: !3086)
!3135 = !DILocation(line: 839, column: 58, scope: !3086)
!3136 = !DILocation(line: 839, column: 45, scope: !3086)
!3137 = !DILocation(line: 839, column: 62, scope: !3086)
!3138 = !DILocation(line: 839, column: 60, scope: !3086)
!3139 = !DILocation(line: 839, column: 36, scope: !3086)
!3140 = !DILocation(line: 839, column: 90, scope: !3086)
!3141 = !DILocation(line: 839, column: 77, scope: !3086)
!3142 = !DILocation(line: 839, column: 94, scope: !3086)
!3143 = !DILocation(line: 839, column: 92, scope: !3086)
!3144 = !DILocation(line: 839, column: 68, scope: !3086)
!3145 = !DILocation(line: 840, column: 44, scope: !3086)
!3146 = !DILocation(line: 840, column: 31, scope: !3086)
!3147 = !DILocation(line: 840, column: 48, scope: !3086)
!3148 = !DILocation(line: 840, column: 46, scope: !3086)
!3149 = !DILocation(line: 839, column: 100, scope: !3086, atomGroup: 97, atomRank: 2)
!3150 = !DILocation(line: 839, column: 20, scope: !3086)
!3151 = !DILocation(line: 839, column: 22, scope: !3086, atomGroup: 97, atomRank: 1)
!3152 = !DILocation(line: 842, column: 21, scope: !2723, atomGroup: 98, atomRank: 2)
!3153 = !DILocation(line: 842, column: 21, scope: !2723, atomGroup: 98, atomRank: 1)
!3154 = !DILocation(line: 844, column: 18, scope: !3155, atomGroup: 99, atomRank: 2)
!3155 = distinct !DILexicalBlock(scope: !2723, file: !53, line: 842, column: 26)
!3156 = !DILocation(line: 845, column: 19, scope: !3155)
!3157 = !DILocation(line: 845, column: 29, scope: !3155)
!3158 = !DILocation(line: 845, column: 18, scope: !3155, atomGroup: 100, atomRank: 2)
!3159 = !DILocation(line: 846, column: 19, scope: !3155)
!3160 = !DILocation(line: 846, column: 29, scope: !3155)
!3161 = !DILocation(line: 846, column: 18, scope: !3155, atomGroup: 101, atomRank: 2)
!3162 = !DILocation(line: 847, column: 19, scope: !3155)
!3163 = !DILocation(line: 847, column: 29, scope: !3155)
!3164 = !DILocation(line: 847, column: 18, scope: !3155, atomGroup: 102, atomRank: 2)
!3165 = !DILocation(line: 848, column: 25, scope: !3166)
!3166 = distinct !DILexicalBlock(scope: !3155, file: !53, line: 848, column: 13)
!3167 = !DILocation(line: 848, column: 15, scope: !3166)
!3168 = !DILocation(line: 848, column: 44, scope: !3166, atomGroup: 103, atomRank: 2)
!3169 = !DILocation(line: 0, scope: !3166)
!3170 = !DILocation(line: 848, column: 13, scope: !3166, atomGroup: 103, atomRank: 1)
!3171 = !DILocation(line: 849, column: 23, scope: !3172, atomGroup: 104, atomRank: 1)
!3172 = distinct !DILexicalBlock(scope: !3166, file: !53, line: 848, column: 55)
!3173 = !DILocation(line: 850, column: 36, scope: !3172)
!3174 = !DILocation(line: 850, column: 36, scope: !3172, atomGroup: 105, atomRank: 2)
!3175 = !DILocation(line: 850, column: 21, scope: !3172)
!3176 = !DILocation(line: 850, column: 23, scope: !3172, atomGroup: 105, atomRank: 1)
!3177 = !DILocation(line: 851, column: 36, scope: !3172)
!3178 = !DILocation(line: 851, column: 36, scope: !3172, atomGroup: 106, atomRank: 2)
!3179 = !DILocation(line: 851, column: 21, scope: !3172)
!3180 = !DILocation(line: 851, column: 23, scope: !3172, atomGroup: 106, atomRank: 1)
!3181 = !DILocation(line: 852, column: 34, scope: !3172)
!3182 = !DILocation(line: 852, column: 38, scope: !3172)
!3183 = !DILocation(line: 852, column: 58, scope: !3172)
!3184 = !DILocation(line: 852, column: 45, scope: !3172)
!3185 = !DILocation(line: 852, column: 62, scope: !3172)
!3186 = !DILocation(line: 852, column: 60, scope: !3172)
!3187 = !DILocation(line: 852, column: 36, scope: !3172)
!3188 = !DILocation(line: 852, column: 70, scope: !3172)
!3189 = !DILocation(line: 852, column: 79, scope: !3172)
!3190 = !DILocation(line: 852, column: 90, scope: !3172)
!3191 = !DILocation(line: 852, column: 77, scope: !3172)
!3192 = !DILocation(line: 852, column: 94, scope: !3172)
!3193 = !DILocation(line: 852, column: 92, scope: !3172)
!3194 = !DILocation(line: 852, column: 68, scope: !3172)
!3195 = !DILocation(line: 853, column: 24, scope: !3172)
!3196 = !DILocation(line: 853, column: 33, scope: !3172)
!3197 = !DILocation(line: 853, column: 44, scope: !3172)
!3198 = !DILocation(line: 853, column: 31, scope: !3172)
!3199 = !DILocation(line: 853, column: 48, scope: !3172)
!3200 = !DILocation(line: 853, column: 46, scope: !3172)
!3201 = !DILocation(line: 852, column: 100, scope: !3172, atomGroup: 107, atomRank: 2)
!3202 = !DILocation(line: 852, column: 22, scope: !3172, atomGroup: 107, atomRank: 1)
!3203 = !DILocation(line: 854, column: 34, scope: !3172)
!3204 = !DILocation(line: 854, column: 58, scope: !3172)
!3205 = !DILocation(line: 854, column: 45, scope: !3172)
!3206 = !DILocation(line: 854, column: 62, scope: !3172)
!3207 = !DILocation(line: 854, column: 60, scope: !3172)
!3208 = !DILocation(line: 854, column: 36, scope: !3172)
!3209 = !DILocation(line: 854, column: 90, scope: !3172)
!3210 = !DILocation(line: 854, column: 77, scope: !3172)
!3211 = !DILocation(line: 854, column: 94, scope: !3172)
!3212 = !DILocation(line: 854, column: 92, scope: !3172)
!3213 = !DILocation(line: 854, column: 68, scope: !3172)
!3214 = !DILocation(line: 855, column: 44, scope: !3172)
!3215 = !DILocation(line: 855, column: 31, scope: !3172)
!3216 = !DILocation(line: 855, column: 48, scope: !3172)
!3217 = !DILocation(line: 855, column: 46, scope: !3172)
!3218 = !DILocation(line: 854, column: 100, scope: !3172, atomGroup: 108, atomRank: 2)
!3219 = !DILocation(line: 854, column: 20, scope: !3172)
!3220 = !DILocation(line: 854, column: 22, scope: !3172, atomGroup: 108, atomRank: 1)
!3221 = !DILocation(line: 856, column: 34, scope: !3172)
!3222 = !DILocation(line: 856, column: 58, scope: !3172)
!3223 = !DILocation(line: 856, column: 45, scope: !3172)
!3224 = !DILocation(line: 856, column: 62, scope: !3172)
!3225 = !DILocation(line: 856, column: 60, scope: !3172)
!3226 = !DILocation(line: 856, column: 36, scope: !3172)
!3227 = !DILocation(line: 856, column: 90, scope: !3172)
!3228 = !DILocation(line: 856, column: 77, scope: !3172)
!3229 = !DILocation(line: 856, column: 94, scope: !3172)
!3230 = !DILocation(line: 856, column: 92, scope: !3172)
!3231 = !DILocation(line: 856, column: 68, scope: !3172)
!3232 = !DILocation(line: 857, column: 44, scope: !3172)
!3233 = !DILocation(line: 857, column: 31, scope: !3172)
!3234 = !DILocation(line: 857, column: 48, scope: !3172)
!3235 = !DILocation(line: 857, column: 46, scope: !3172)
!3236 = !DILocation(line: 856, column: 100, scope: !3172, atomGroup: 109, atomRank: 2)
!3237 = !DILocation(line: 856, column: 20, scope: !3172)
!3238 = !DILocation(line: 856, column: 22, scope: !3172, atomGroup: 109, atomRank: 1)
!3239 = !DILocation(line: 858, column: 9, scope: !3172)
!3240 = !DILocation(line: 859, column: 25, scope: !3241, atomGroup: 110, atomRank: 2)
!3241 = distinct !DILexicalBlock(scope: !3166, file: !53, line: 858, column: 16)
!3242 = !DILocation(line: 859, column: 23, scope: !3241, atomGroup: 110, atomRank: 1)
!3243 = !DILocation(line: 860, column: 37, scope: !3241)
!3244 = !DILocation(line: 860, column: 25, scope: !3241, atomGroup: 111, atomRank: 2)
!3245 = !DILocation(line: 860, column: 21, scope: !3241)
!3246 = !DILocation(line: 860, column: 23, scope: !3241, atomGroup: 111, atomRank: 1)
!3247 = !DILocation(line: 861, column: 37, scope: !3241)
!3248 = !DILocation(line: 861, column: 25, scope: !3241, atomGroup: 112, atomRank: 2)
!3249 = !DILocation(line: 861, column: 21, scope: !3241)
!3250 = !DILocation(line: 861, column: 23, scope: !3241, atomGroup: 112, atomRank: 1)
!3251 = !DILocation(line: 862, column: 34, scope: !3241)
!3252 = !DILocation(line: 862, column: 38, scope: !3241)
!3253 = !DILocation(line: 862, column: 58, scope: !3241)
!3254 = !DILocation(line: 862, column: 45, scope: !3241)
!3255 = !DILocation(line: 862, column: 62, scope: !3241)
!3256 = !DILocation(line: 862, column: 60, scope: !3241)
!3257 = !DILocation(line: 862, column: 36, scope: !3241)
!3258 = !DILocation(line: 862, column: 70, scope: !3241)
!3259 = !DILocation(line: 862, column: 79, scope: !3241)
!3260 = !DILocation(line: 862, column: 90, scope: !3241)
!3261 = !DILocation(line: 862, column: 77, scope: !3241)
!3262 = !DILocation(line: 862, column: 94, scope: !3241)
!3263 = !DILocation(line: 862, column: 92, scope: !3241)
!3264 = !DILocation(line: 862, column: 68, scope: !3241)
!3265 = !DILocation(line: 863, column: 24, scope: !3241)
!3266 = !DILocation(line: 863, column: 33, scope: !3241)
!3267 = !DILocation(line: 863, column: 44, scope: !3241)
!3268 = !DILocation(line: 863, column: 31, scope: !3241)
!3269 = !DILocation(line: 863, column: 48, scope: !3241)
!3270 = !DILocation(line: 863, column: 46, scope: !3241)
!3271 = !DILocation(line: 862, column: 100, scope: !3241, atomGroup: 113, atomRank: 2)
!3272 = !DILocation(line: 862, column: 22, scope: !3241, atomGroup: 113, atomRank: 1)
!3273 = !DILocation(line: 864, column: 34, scope: !3241)
!3274 = !DILocation(line: 864, column: 58, scope: !3241)
!3275 = !DILocation(line: 864, column: 45, scope: !3241)
!3276 = !DILocation(line: 864, column: 62, scope: !3241)
!3277 = !DILocation(line: 864, column: 60, scope: !3241)
!3278 = !DILocation(line: 864, column: 36, scope: !3241)
!3279 = !DILocation(line: 864, column: 90, scope: !3241)
!3280 = !DILocation(line: 864, column: 77, scope: !3241)
!3281 = !DILocation(line: 864, column: 94, scope: !3241)
!3282 = !DILocation(line: 864, column: 92, scope: !3241)
!3283 = !DILocation(line: 864, column: 68, scope: !3241)
!3284 = !DILocation(line: 865, column: 44, scope: !3241)
!3285 = !DILocation(line: 865, column: 31, scope: !3241)
!3286 = !DILocation(line: 865, column: 48, scope: !3241)
!3287 = !DILocation(line: 865, column: 46, scope: !3241)
!3288 = !DILocation(line: 864, column: 100, scope: !3241, atomGroup: 114, atomRank: 2)
!3289 = !DILocation(line: 864, column: 20, scope: !3241)
!3290 = !DILocation(line: 864, column: 22, scope: !3241, atomGroup: 114, atomRank: 1)
!3291 = !DILocation(line: 866, column: 34, scope: !3241)
!3292 = !DILocation(line: 866, column: 58, scope: !3241)
!3293 = !DILocation(line: 866, column: 45, scope: !3241)
!3294 = !DILocation(line: 866, column: 62, scope: !3241)
!3295 = !DILocation(line: 866, column: 60, scope: !3241)
!3296 = !DILocation(line: 866, column: 36, scope: !3241)
!3297 = !DILocation(line: 866, column: 90, scope: !3241)
!3298 = !DILocation(line: 866, column: 77, scope: !3241)
!3299 = !DILocation(line: 866, column: 94, scope: !3241)
!3300 = !DILocation(line: 866, column: 92, scope: !3241)
!3301 = !DILocation(line: 866, column: 68, scope: !3241)
!3302 = !DILocation(line: 867, column: 44, scope: !3241)
!3303 = !DILocation(line: 867, column: 31, scope: !3241)
!3304 = !DILocation(line: 867, column: 48, scope: !3241)
!3305 = !DILocation(line: 867, column: 46, scope: !3241)
!3306 = !DILocation(line: 866, column: 100, scope: !3241, atomGroup: 115, atomRank: 2)
!3307 = !DILocation(line: 866, column: 20, scope: !3241)
!3308 = !DILocation(line: 866, column: 22, scope: !3241, atomGroup: 115, atomRank: 1)
!3309 = !DILocation(line: 869, column: 32, scope: !2722, atomGroup: 116, atomRank: 2)
!3310 = !DILocation(line: 869, column: 32, scope: !2722, atomGroup: 116, atomRank: 1)
!3311 = !DILocation(line: 876, column: 24, scope: !2721, atomGroup: 117, atomRank: 2)
!3312 = !DILocation(line: 877, column: 24, scope: !2721, atomGroup: 118, atomRank: 2)
!3313 = !DILocation(line: 878, column: 22, scope: !2721, atomGroup: 119, atomRank: 2)
!3314 = !DILocation(line: 879, column: 22, scope: !2721, atomGroup: 120, atomRank: 2)
!3315 = !DILocation(line: 880, column: 17, scope: !2721)
!3316 = !DILocation(line: 880, column: 22, scope: !2721, atomGroup: 121, atomRank: 2)
!3317 = !DILocation(line: 881, column: 22, scope: !2721, atomGroup: 122, atomRank: 2)
!3318 = !DILocation(line: 882, column: 16, scope: !2721)
!3319 = !DILocation(line: 882, column: 27, scope: !2721)
!3320 = !DILocation(line: 882, column: 15, scope: !2721, atomGroup: 123, atomRank: 3)
!3321 = !DILocation(line: 0, scope: !2721)
!3322 = !DILocation(line: 883, column: 25, scope: !2721)
!3323 = !DILocation(line: 883, column: 23, scope: !2721)
!3324 = !DILocation(line: 883, column: 15, scope: !2721, atomGroup: 124, atomRank: 3)
!3325 = !DILocation(line: 884, column: 16, scope: !2721)
!3326 = !DILocation(line: 884, column: 27, scope: !2721)
!3327 = !DILocation(line: 884, column: 15, scope: !2721, atomGroup: 125, atomRank: 3)
!3328 = !DILocation(line: 885, column: 25, scope: !2721)
!3329 = !DILocation(line: 885, column: 23, scope: !2721)
!3330 = !DILocation(line: 885, column: 15, scope: !2721, atomGroup: 126, atomRank: 3)
!3331 = !DILocation(line: 887, column: 13, scope: !2721)
!3332 = !DILocation(line: 887, column: 27, scope: !2721)
!3333 = !DILocation(line: 887, column: 51, scope: !2721)
!3334 = !DILocation(line: 887, column: 49, scope: !2721)
!3335 = !DILocation(line: 887, column: 36, scope: !2721, atomGroup: 127, atomRank: 2)
!3336 = !DILocation(line: 888, column: 13, scope: !3337)
!3337 = distinct !DILexicalBlock(scope: !2721, file: !53, line: 888, column: 13)
!3338 = !DILocation(line: 888, column: 20, scope: !3337)
!3339 = !DILocation(line: 888, column: 41, scope: !3337)
!3340 = !DILocation(line: 888, column: 26, scope: !3337)
!3341 = !DILocation(line: 888, column: 48, scope: !3337)
!3342 = !DILocation(line: 888, column: 55, scope: !3337)
!3343 = !DILocation(line: 888, column: 75, scope: !3337)
!3344 = !DILocation(line: 888, column: 61, scope: !3337)
!3345 = !DILocation(line: 888, column: 46, scope: !3337)
!3346 = !DILocation(line: 888, column: 80, scope: !3337, atomGroup: 128, atomRank: 2)
!3347 = !DILocation(line: 0, scope: !3337)
!3348 = !DILocation(line: 888, column: 80, scope: !3337, atomGroup: 128, atomRank: 1)
!3349 = !DILocation(line: 895, column: 77, scope: !3350)
!3350 = distinct !DILexicalBlock(scope: !3351, file: !53, line: 894, column: 37)
!3351 = distinct !DILexicalBlock(scope: !3352, file: !53, line: 894, column: 13)
!3352 = distinct !DILexicalBlock(scope: !3337, file: !53, line: 893, column: 16)
!3353 = !DILocation(line: 895, column: 98, scope: !3350)
!3354 = !DILocation(line: 895, column: 107, scope: !3350)
!3355 = !DILocation(line: 895, column: 75, scope: !3350)
!3356 = !DILocation(line: 896, column: 28, scope: !3350)
!3357 = !DILocation(line: 896, column: 27, scope: !3350)
!3358 = !DILocation(line: 896, column: 48, scope: !3350)
!3359 = !DILocation(line: 896, column: 57, scope: !3350)
!3360 = !DILocation(line: 895, column: 113, scope: !3350, atomGroup: 138, atomRank: 2)
!3361 = !DILocation(line: 895, column: 25, scope: !3350, atomGroup: 138, atomRank: 1)
!3362 = !DILocation(line: 895, column: 27, scope: !3350)
!3363 = !DILocation(line: 895, column: 48, scope: !3350)
!3364 = !DILocation(line: 895, column: 45, scope: !3350)
!3365 = !DILocation(line: 895, column: 78, scope: !3350)
!3366 = !DILocation(line: 895, column: 113, scope: !3350, atomGroup: 692, atomRank: 2)
!3367 = !DILocation(line: 895, column: 17, scope: !3350)
!3368 = !DILocation(line: 895, column: 25, scope: !3350, atomGroup: 692, atomRank: 1)
!3369 = !DILocation(line: 900, column: 13, scope: !2721)
!3370 = !DILocation(line: 890, column: 97, scope: !3371)
!3371 = distinct !DILexicalBlock(scope: !3372, file: !53, line: 889, column: 37)
!3372 = distinct !DILexicalBlock(scope: !3373, file: !53, line: 889, column: 13)
!3373 = distinct !DILexicalBlock(scope: !3337, file: !53, line: 888, column: 100)
!3374 = !DILocation(line: 890, column: 106, scope: !3371)
!3375 = !DILocation(line: 890, column: 75, scope: !3371)
!3376 = !DILocation(line: 891, column: 27, scope: !3371)
!3377 = !DILocation(line: 891, column: 47, scope: !3371)
!3378 = !DILocation(line: 891, column: 56, scope: !3371)
!3379 = !DILocation(line: 890, column: 112, scope: !3371, atomGroup: 132, atomRank: 2)
!3380 = !DILocation(line: 890, column: 25, scope: !3371, atomGroup: 132, atomRank: 1)
!3381 = !DILocation(line: 890, column: 27, scope: !3371)
!3382 = !DILocation(line: 890, column: 48, scope: !3371)
!3383 = !DILocation(line: 890, column: 45, scope: !3371)
!3384 = !DILocation(line: 890, column: 77, scope: !3371)
!3385 = !DILocation(line: 890, column: 112, scope: !3371, atomGroup: 700, atomRank: 2)
!3386 = !DILocation(line: 890, column: 17, scope: !3371)
!3387 = !DILocation(line: 890, column: 25, scope: !3371, atomGroup: 700, atomRank: 1)
!3388 = !DILocation(line: 900, column: 27, scope: !2721)
!3389 = !DILocation(line: 900, column: 51, scope: !2721)
!3390 = !DILocation(line: 900, column: 49, scope: !2721)
!3391 = !DILocation(line: 900, column: 36, scope: !2721, atomGroup: 141, atomRank: 2)
!3392 = !DILocation(line: 901, column: 13, scope: !3393)
!3393 = distinct !DILexicalBlock(scope: !2721, file: !53, line: 901, column: 13)
!3394 = !DILocation(line: 901, column: 20, scope: !3393)
!3395 = !DILocation(line: 901, column: 41, scope: !3393)
!3396 = !DILocation(line: 901, column: 26, scope: !3393)
!3397 = !DILocation(line: 901, column: 48, scope: !3393)
!3398 = !DILocation(line: 901, column: 55, scope: !3393)
!3399 = !DILocation(line: 901, column: 75, scope: !3393)
!3400 = !DILocation(line: 901, column: 61, scope: !3393)
!3401 = !DILocation(line: 901, column: 46, scope: !3393)
!3402 = !DILocation(line: 901, column: 80, scope: !3393, atomGroup: 142, atomRank: 2)
!3403 = !DILocation(line: 0, scope: !3393)
!3404 = !DILocation(line: 901, column: 80, scope: !3393, atomGroup: 142, atomRank: 1)
!3405 = !DILocation(line: 908, column: 97, scope: !3406)
!3406 = distinct !DILexicalBlock(scope: !3407, file: !53, line: 907, column: 37)
!3407 = distinct !DILexicalBlock(scope: !3408, file: !53, line: 907, column: 13)
!3408 = distinct !DILexicalBlock(scope: !3393, file: !53, line: 906, column: 16)
!3409 = !DILocation(line: 908, column: 106, scope: !3406)
!3410 = !DILocation(line: 908, column: 75, scope: !3406)
!3411 = !DILocation(line: 909, column: 27, scope: !3406)
!3412 = !DILocation(line: 909, column: 47, scope: !3406)
!3413 = !DILocation(line: 909, column: 56, scope: !3406)
!3414 = !DILocation(line: 908, column: 112, scope: !3406, atomGroup: 152, atomRank: 2)
!3415 = !DILocation(line: 908, column: 25, scope: !3406, atomGroup: 152, atomRank: 1)
!3416 = !DILocation(line: 908, column: 27, scope: !3406)
!3417 = !DILocation(line: 908, column: 48, scope: !3406)
!3418 = !DILocation(line: 908, column: 45, scope: !3406)
!3419 = !DILocation(line: 908, column: 77, scope: !3406)
!3420 = !DILocation(line: 908, column: 112, scope: !3406, atomGroup: 708, atomRank: 2)
!3421 = !DILocation(line: 908, column: 17, scope: !3406)
!3422 = !DILocation(line: 908, column: 25, scope: !3406, atomGroup: 708, atomRank: 1)
!3423 = !DILocation(line: 912, column: 71, scope: !2721)
!3424 = !DILocation(line: 903, column: 77, scope: !3425)
!3425 = distinct !DILexicalBlock(scope: !3426, file: !53, line: 902, column: 37)
!3426 = distinct !DILexicalBlock(scope: !3427, file: !53, line: 902, column: 13)
!3427 = distinct !DILexicalBlock(scope: !3393, file: !53, line: 901, column: 100)
!3428 = !DILocation(line: 903, column: 98, scope: !3425)
!3429 = !DILocation(line: 903, column: 107, scope: !3425)
!3430 = !DILocation(line: 903, column: 75, scope: !3425)
!3431 = !DILocation(line: 904, column: 28, scope: !3425)
!3432 = !DILocation(line: 904, column: 27, scope: !3425)
!3433 = !DILocation(line: 904, column: 48, scope: !3425)
!3434 = !DILocation(line: 904, column: 57, scope: !3425)
!3435 = !DILocation(line: 903, column: 113, scope: !3425, atomGroup: 146, atomRank: 2)
!3436 = !DILocation(line: 903, column: 25, scope: !3425, atomGroup: 146, atomRank: 1)
!3437 = !DILocation(line: 903, column: 27, scope: !3425)
!3438 = !DILocation(line: 903, column: 48, scope: !3425)
!3439 = !DILocation(line: 903, column: 45, scope: !3425)
!3440 = !DILocation(line: 903, column: 78, scope: !3425)
!3441 = !DILocation(line: 903, column: 113, scope: !3425, atomGroup: 716, atomRank: 2)
!3442 = !DILocation(line: 903, column: 17, scope: !3425)
!3443 = !DILocation(line: 903, column: 25, scope: !3425, atomGroup: 716, atomRank: 1)
!3444 = !DILocation(line: 912, column: 68, scope: !2721)
!3445 = !DILocation(line: 912, column: 112, scope: !2721)
!3446 = !DILocation(line: 912, column: 9, scope: !2721)
!3447 = !DILocation(line: 913, column: 20, scope: !2721)
!3448 = !DILocation(line: 913, column: 41, scope: !2721)
!3449 = !DILocation(line: 913, column: 45, scope: !2721)
!3450 = !DILocation(line: 913, column: 43, scope: !2721)
!3451 = !DILocation(line: 913, column: 28, scope: !2721, atomGroup: 155, atomRank: 2)
!3452 = !DILocation(line: 913, column: 18, scope: !2721, atomGroup: 155, atomRank: 1)
!3453 = !DILocation(line: 914, column: 20, scope: !2721)
!3454 = !DILocation(line: 914, column: 41, scope: !2721)
!3455 = !DILocation(line: 914, column: 43, scope: !2721)
!3456 = !DILocation(line: 914, column: 28, scope: !2721, atomGroup: 156, atomRank: 2)
!3457 = !DILocation(line: 914, column: 16, scope: !2721)
!3458 = !DILocation(line: 914, column: 18, scope: !2721, atomGroup: 156, atomRank: 1)
!3459 = !DILocation(line: 915, column: 20, scope: !2721)
!3460 = !DILocation(line: 915, column: 41, scope: !2721)
!3461 = !DILocation(line: 915, column: 43, scope: !2721)
!3462 = !DILocation(line: 915, column: 28, scope: !2721, atomGroup: 157, atomRank: 2)
!3463 = !DILocation(line: 915, column: 16, scope: !2721)
!3464 = !DILocation(line: 915, column: 18, scope: !2721, atomGroup: 157, atomRank: 1)
!3465 = !DILocation(line: 916, column: 15, scope: !2721)
!3466 = !DILocation(line: 916, column: 36, scope: !2721)
!3467 = !DILocation(line: 916, column: 40, scope: !2721)
!3468 = !DILocation(line: 916, column: 38, scope: !2721)
!3469 = !DILocation(line: 916, column: 23, scope: !2721)
!3470 = !DILocation(line: 916, column: 42, scope: !2721, atomGroup: 158, atomRank: 2)
!3471 = !DILocation(line: 916, column: 13, scope: !2721, atomGroup: 158, atomRank: 1)
!3472 = distinct !DIAssignID()
!3473 = !DILocation(line: 917, column: 15, scope: !2721)
!3474 = !DILocation(line: 917, column: 36, scope: !2721)
!3475 = !DILocation(line: 917, column: 38, scope: !2721)
!3476 = !DILocation(line: 917, column: 23, scope: !2721)
!3477 = !DILocation(line: 917, column: 42, scope: !2721, atomGroup: 159, atomRank: 2)
!3478 = !DILocation(line: 917, column: 11, scope: !2721)
!3479 = !DILocation(line: 917, column: 13, scope: !2721, atomGroup: 159, atomRank: 1)
!3480 = distinct !DIAssignID()
!3481 = !DILocation(line: 918, column: 15, scope: !2721)
!3482 = !DILocation(line: 918, column: 36, scope: !2721)
!3483 = !DILocation(line: 918, column: 38, scope: !2721)
!3484 = !DILocation(line: 918, column: 23, scope: !2721)
!3485 = !DILocation(line: 918, column: 42, scope: !2721, atomGroup: 160, atomRank: 2)
!3486 = !DILocation(line: 918, column: 11, scope: !2721)
!3487 = !DILocation(line: 918, column: 13, scope: !2721, atomGroup: 160, atomRank: 1)
!3488 = distinct !DIAssignID()
!3489 = !DILocation(line: 919, column: 9, scope: !2721)
!3490 = !DILocation(line: 920, column: 5, scope: !2721)
!3491 = !DILocation(line: 922, column: 1, scope: !2668)
!3492 = !DILocation(line: 922, column: 1, scope: !2668, atomGroup: 162, atomRank: 1)
!3493 = !DISubprogram(name: "Port_sqrtf", scope: !53, file: !53, line: 713, type: !3494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3494 = !DISubroutineType(types: !3495)
!3495 = !{!13, !11}
!3496 = !DISubprogram(name: "Vec3_Normalize", scope: !53, file: !53, line: 714, type: !467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3497 = distinct !DISubprogram(name: "ts_clip", scope: !1350, file: !1350, line: 7, type: !3498, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3502, keyInstructions: true)
!3498 = !DISubroutineType(types: !3499)
!3499 = !{!23, !3500, !3500, !23, !1365, !23}
!3500 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3501, size: 64)
!3501 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 96, elements: !26)
!3502 = !{!3503, !3504, !3505, !3506, !3507, !3508, !3509, !3510, !3511, !3514, !3515, !3516, !3517, !3518, !3519}
!3503 = !DILocalVariable(name: "out", arg: 1, scope: !3497, file: !1350, line: 7, type: !3500)
!3504 = !DILocalVariable(name: "in", arg: 2, scope: !3497, file: !1350, line: 7, type: !3500)
!3505 = !DILocalVariable(name: "n", arg: 3, scope: !3497, file: !1350, line: 7, type: !23)
!3506 = !DILocalVariable(name: "s", arg: 4, scope: !3497, file: !1350, line: 7, type: !1365)
!3507 = !DILocalVariable(name: "lower", arg: 5, scope: !3497, file: !1350, line: 7, type: !23)
!3508 = !DILocalVariable(name: "i", scope: !3497, file: !1350, line: 7, type: !23)
!3509 = !DILocalVariable(name: "k", scope: !3497, file: !1350, line: 7, type: !23)
!3510 = !DILocalVariable(name: "m", scope: !3497, file: !1350, line: 7, type: !23)
!3511 = !DILocalVariable(name: "a", scope: !3512, file: !1350, line: 7, type: !1377)
!3512 = distinct !DILexicalBlock(scope: !3513, file: !1350, line: 7, column: 111)
!3513 = distinct !DILexicalBlock(scope: !3497, file: !1350, line: 7, column: 95)
!3514 = !DILocalVariable(name: "b", scope: !3512, file: !1350, line: 7, type: !1377)
!3515 = !DILocalVariable(name: "da", scope: !3512, file: !1350, line: 7, type: !13)
!3516 = !DILocalVariable(name: "db", scope: !3512, file: !1350, line: 7, type: !13)
!3517 = !DILocalVariable(name: "ia", scope: !3512, file: !1350, line: 7, type: !23)
!3518 = !DILocalVariable(name: "ib", scope: !3512, file: !1350, line: 7, type: !23)
!3519 = !DILocalVariable(name: "t", scope: !3520, file: !1350, line: 7, type: !13)
!3520 = distinct !DILexicalBlock(scope: !3521, file: !1350, line: 7, column: 370)
!3521 = distinct !DILexicalBlock(scope: !3512, file: !1350, line: 7, column: 363)
!3522 = !DILocation(line: 0, scope: !3497)
!3523 = !DILocation(line: 7, column: 95, scope: !3497, atomGroup: 264, atomRank: 1)
!3524 = !DILocation(line: 7, column: 120, scope: !3512)
!3525 = !DILocation(line: 0, scope: !3512)
!3526 = !DILocation(line: 7, column: 134, scope: !3512)
!3527 = !DILocation(line: 7, column: 137, scope: !3512)
!3528 = !DILocation(line: 7, column: 129, scope: !3512)
!3529 = !DILocation(line: 7, column: 144, scope: !3512, atomGroup: 8, atomRank: 1)
!3530 = !DILocation(line: 7, column: 153, scope: !3512)
!3531 = !DILocalVariable(name: "s", arg: 1, scope: !3532, file: !1350, line: 6, type: !1365)
!3532 = distinct !DISubprogram(name: "ts_plane", scope: !1350, file: !1350, line: 6, type: !3533, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3535, keyInstructions: true)
!3533 = !DISubroutineType(types: !3534)
!3534 = !{!13, !1365, !1357}
!3535 = !{!3531, !3536}
!3536 = !DILocalVariable(name: "v", arg: 2, scope: !3532, file: !1350, line: 6, type: !1357)
!3537 = !DILocation(line: 0, scope: !3532, inlinedAt: !3538)
!3538 = distinct !DILocation(line: 7, column: 159, scope: !3512)
!3539 = !DILocation(line: 6, column: 60, scope: !3532, inlinedAt: !3538)
!3540 = !DILocation(line: 6, column: 68, scope: !3532, inlinedAt: !3538)
!3541 = !DILocation(line: 6, column: 64, scope: !3532, inlinedAt: !3538)
!3542 = !DILocation(line: 6, column: 74, scope: !3532, inlinedAt: !3538)
!3543 = !DILocation(line: 6, column: 78, scope: !3532, inlinedAt: !3538)
!3544 = !DILocation(line: 6, column: 86, scope: !3532, inlinedAt: !3538)
!3545 = !DILocation(line: 6, column: 82, scope: !3532, inlinedAt: !3538)
!3546 = !DILocation(line: 6, column: 76, scope: !3532, inlinedAt: !3538)
!3547 = !DILocation(line: 6, column: 70, scope: !3532, inlinedAt: !3538)
!3548 = !DILocation(line: 6, column: 93, scope: !3532, inlinedAt: !3538)
!3549 = !DILocation(line: 6, column: 97, scope: !3532, inlinedAt: !3538)
!3550 = !DILocation(line: 6, column: 105, scope: !3532, inlinedAt: !3538)
!3551 = !DILocation(line: 6, column: 101, scope: !3532, inlinedAt: !3538)
!3552 = !DILocation(line: 6, column: 95, scope: !3532, inlinedAt: !3538)
!3553 = !DILocation(line: 6, column: 89, scope: !3532, inlinedAt: !3538, atomGroup: 1, atomRank: 2)
!3554 = !DILocation(line: 7, column: 158, scope: !3512)
!3555 = !DILocation(line: 0, scope: !3532, inlinedAt: !3556)
!3556 = distinct !DILocation(line: 7, column: 228, scope: !3512)
!3557 = !DILocation(line: 6, column: 60, scope: !3532, inlinedAt: !3556)
!3558 = !DILocation(line: 6, column: 64, scope: !3532, inlinedAt: !3556)
!3559 = !DILocation(line: 6, column: 78, scope: !3532, inlinedAt: !3556)
!3560 = !DILocation(line: 6, column: 82, scope: !3532, inlinedAt: !3556)
!3561 = !DILocation(line: 6, column: 76, scope: !3532, inlinedAt: !3556)
!3562 = !DILocation(line: 6, column: 70, scope: !3532, inlinedAt: !3556)
!3563 = !DILocation(line: 6, column: 97, scope: !3532, inlinedAt: !3556)
!3564 = !DILocation(line: 6, column: 101, scope: !3532, inlinedAt: !3556)
!3565 = !DILocation(line: 6, column: 95, scope: !3532, inlinedAt: !3556)
!3566 = !DILocation(line: 6, column: 89, scope: !3532, inlinedAt: !3556, atomGroup: 1, atomRank: 2)
!3567 = !DILocation(line: 7, column: 227, scope: !3512)
!3568 = !DILocation(line: 7, column: 213, scope: !3512)
!3569 = !DILocation(line: 0, scope: !3532, inlinedAt: !3570)
!3570 = distinct !DILocation(line: 7, column: 173, scope: !3512)
!3571 = !DILocation(line: 6, column: 60, scope: !3532, inlinedAt: !3570)
!3572 = !DILocation(line: 6, column: 68, scope: !3532, inlinedAt: !3570)
!3573 = !DILocation(line: 6, column: 64, scope: !3532, inlinedAt: !3570)
!3574 = !DILocation(line: 6, column: 74, scope: !3532, inlinedAt: !3570)
!3575 = !DILocation(line: 6, column: 78, scope: !3532, inlinedAt: !3570)
!3576 = !DILocation(line: 6, column: 86, scope: !3532, inlinedAt: !3570)
!3577 = !DILocation(line: 6, column: 82, scope: !3532, inlinedAt: !3570)
!3578 = !DILocation(line: 6, column: 76, scope: !3532, inlinedAt: !3570)
!3579 = !DILocation(line: 6, column: 70, scope: !3532, inlinedAt: !3570)
!3580 = !DILocation(line: 6, column: 93, scope: !3532, inlinedAt: !3570)
!3581 = !DILocation(line: 6, column: 97, scope: !3532, inlinedAt: !3570)
!3582 = !DILocation(line: 6, column: 105, scope: !3532, inlinedAt: !3570)
!3583 = !DILocation(line: 6, column: 101, scope: !3532, inlinedAt: !3570)
!3584 = !DILocation(line: 6, column: 95, scope: !3532, inlinedAt: !3570)
!3585 = !DILocation(line: 6, column: 89, scope: !3532, inlinedAt: !3570, atomGroup: 1, atomRank: 2)
!3586 = !DILocation(line: 7, column: 204, scope: !3512)
!3587 = !DILocation(line: 7, column: 200, scope: !3512)
!3588 = !DILocation(line: 7, column: 186, scope: !3512)
!3589 = !DILocation(line: 0, scope: !3532, inlinedAt: !3590)
!3590 = distinct !DILocation(line: 7, column: 242, scope: !3512)
!3591 = !DILocation(line: 6, column: 60, scope: !3532, inlinedAt: !3590)
!3592 = !DILocation(line: 6, column: 64, scope: !3532, inlinedAt: !3590)
!3593 = !DILocation(line: 6, column: 78, scope: !3532, inlinedAt: !3590)
!3594 = !DILocation(line: 6, column: 82, scope: !3532, inlinedAt: !3590)
!3595 = !DILocation(line: 6, column: 76, scope: !3532, inlinedAt: !3590)
!3596 = !DILocation(line: 6, column: 70, scope: !3532, inlinedAt: !3590)
!3597 = !DILocation(line: 6, column: 97, scope: !3532, inlinedAt: !3590)
!3598 = !DILocation(line: 6, column: 101, scope: !3532, inlinedAt: !3590)
!3599 = !DILocation(line: 6, column: 95, scope: !3532, inlinedAt: !3590)
!3600 = !DILocation(line: 6, column: 89, scope: !3532, inlinedAt: !3590, atomGroup: 1, atomRank: 2)
!3601 = !DILocation(line: 7, column: 255, scope: !3512)
!3602 = !DILocation(line: 7, column: 213, scope: !3512, atomGroup: 9, atomRank: 2)
!3603 = !DILocation(line: 7, column: 288, scope: !3512, atomGroup: 11, atomRank: 3)
!3604 = !DILocation(line: 7, column: 334, scope: !3605, atomGroup: 13, atomRank: 1)
!3605 = distinct !DILexicalBlock(scope: !3512, file: !1350, line: 7, column: 334)
!3606 = !DILocation(line: 7, column: 365, scope: !3521, atomGroup: 260, atomRank: 2)
!3607 = !DILocation(line: 7, column: 365, scope: !3521, atomGroup: 260, atomRank: 1)
!3608 = !DILocation(line: 7, column: 345, scope: !3605)
!3609 = !DILocation(line: 0, scope: !1521, inlinedAt: !3610)
!3610 = distinct !DILocation(line: 7, column: 337, scope: !3605)
!3611 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 7, atomRank: 2)
!3612 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 8, atomRank: 2)
!3613 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 6, atomRank: 1)
!3614 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 266, atomRank: 2)
!3615 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 267, atomRank: 2)
!3616 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 268, atomRank: 2)
!3617 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 267, atomRank: 1)
!3618 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 272, atomRank: 2)
!3619 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 273, atomRank: 2)
!3620 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 274, atomRank: 2)
!3621 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 273, atomRank: 1)
!3622 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 278, atomRank: 2)
!3623 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 279, atomRank: 2)
!3624 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 280, atomRank: 2)
!3625 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 279, atomRank: 1)
!3626 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 284, atomRank: 2)
!3627 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 285, atomRank: 2)
!3628 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 286, atomRank: 2)
!3629 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 285, atomRank: 1)
!3630 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 290, atomRank: 2)
!3631 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 291, atomRank: 2)
!3632 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 292, atomRank: 2)
!3633 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 291, atomRank: 1)
!3634 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 296, atomRank: 2)
!3635 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 297, atomRank: 2)
!3636 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 298, atomRank: 2)
!3637 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 297, atomRank: 1)
!3638 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 302, atomRank: 2)
!3639 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 303, atomRank: 2)
!3640 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 304, atomRank: 2)
!3641 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 303, atomRank: 1)
!3642 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 308, atomRank: 2)
!3643 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 309, atomRank: 2)
!3644 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 310, atomRank: 2)
!3645 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 309, atomRank: 1)
!3646 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 314, atomRank: 2)
!3647 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 315, atomRank: 2)
!3648 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 316, atomRank: 2)
!3649 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 315, atomRank: 1)
!3650 = !DILocation(line: 33, column: 109, scope: !1521, inlinedAt: !3610, atomGroup: 320, atomRank: 2)
!3651 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 321, atomRank: 2)
!3652 = !DILocation(line: 33, column: 104, scope: !1521, inlinedAt: !3610, atomGroup: 322, atomRank: 2)
!3653 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 321, atomRank: 1)
!3654 = !DILocation(line: 33, column: 107, scope: !1521, inlinedAt: !3610, atomGroup: 327, atomRank: 2)
!3655 = !DILocation(line: 33, column: 106, scope: !1521, inlinedAt: !3610, atomGroup: 327, atomRank: 1)
!3656 = !DILocation(line: 7, column: 350, scope: !3605, atomGroup: 14, atomRank: 2)
!3657 = !DILocation(line: 7, column: 365, scope: !3521, atomGroup: 15, atomRank: 2)
!3658 = !DILocation(line: 7, column: 365, scope: !3521, atomGroup: 15, atomRank: 1)
!3659 = !DILocation(line: 7, column: 430, scope: !3660)
!3660 = distinct !DILexicalBlock(scope: !3520, file: !1350, line: 7, column: 404)
!3661 = !DILocation(line: 7, column: 438, scope: !3660)
!3662 = !DILocation(line: 7, column: 394, scope: !3520)
!3663 = !DILocation(line: 7, column: 390, scope: !3520)
!3664 = !DILocalVariable(name: "a", arg: 1, scope: !3665, file: !60, line: 36, type: !13)
!3665 = distinct !DISubprogram(name: "td_clamp", scope: !60, file: !60, line: 36, type: !3666, scopeLine: 36, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3668, keyInstructions: true)
!3666 = !DISubroutineType(types: !3667)
!3667 = !{!13, !13, !13, !13}
!3668 = !{!3664, !3669, !3670}
!3669 = !DILocalVariable(name: "l", arg: 2, scope: !3665, file: !60, line: 36, type: !13)
!3670 = !DILocalVariable(name: "h", arg: 3, scope: !3665, file: !60, line: 36, type: !13)
!3671 = !DILocation(line: 0, scope: !3665, inlinedAt: !3672)
!3672 = distinct !DILocation(line: 7, column: 379, scope: !3520)
!3673 = !DILocation(line: 36, column: 56, scope: !3665, inlinedAt: !3672, atomGroup: 2, atomRank: 2)
!3674 = !DILocation(line: 36, column: 55, scope: !3665, inlinedAt: !3672, atomGroup: 2, atomRank: 1)
!3675 = !DILocation(line: 0, scope: !3520)
!3676 = !DILocation(line: 7, column: 442, scope: !3660)
!3677 = !DILocation(line: 7, column: 436, scope: !3660)
!3678 = !DILocation(line: 7, column: 434, scope: !3660, atomGroup: 20, atomRank: 2)
!3679 = !DILocation(line: 7, column: 429, scope: !3660, atomGroup: 20, atomRank: 1)
!3680 = !DILocation(line: 7, column: 434, scope: !3660, atomGroup: 331, atomRank: 2)
!3681 = !DILocation(line: 7, column: 420, scope: !3660)
!3682 = !DILocation(line: 7, column: 429, scope: !3660, atomGroup: 331, atomRank: 1)
!3683 = !DILocation(line: 7, column: 434, scope: !3660, atomGroup: 335, atomRank: 2)
!3684 = !DILocation(line: 7, column: 429, scope: !3660, atomGroup: 335, atomRank: 1)
!3685 = !DILocation(line: 7, column: 450, scope: !3520, atomGroup: 23, atomRank: 2)
!3686 = !DILocation(line: 7, column: 453, scope: !3520)
!3687 = !DILocation(line: 7, scope: !3512, atomGroup: 14, atomRank: 1)
!3688 = !DILocation(line: 7, column: 104, scope: !3513, atomGroup: 3, atomRank: 1)
!3689 = !DILocation(line: 7, column: 95, scope: !3497, atomGroup: 4, atomRank: 1)
!3690 = distinct !{!3690, !3691, !3692}
!3691 = !DILocation(line: 7, column: 95, scope: !3497)
!3692 = !DILocation(line: 7, column: 454, scope: !3497)
!3693 = !DILocation(line: 7, column: 455, scope: !3497, atomGroup: 27, atomRank: 1)
!3694 = distinct !DISubprogram(name: "td_dist2", scope: !60, file: !60, line: 39, type: !3695, scopeLine: 39, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3697, keyInstructions: true)
!3695 = !DISubroutineType(types: !3696)
!3696 = !{!13, !1365, !13, !13}
!3697 = !{!3698, !3699, !3700, !3701, !3702, !3703, !3704}
!3698 = !DILocalVariable(name: "s", arg: 1, scope: !3694, file: !60, line: 39, type: !1365)
!3699 = !DILocalVariable(name: "x", arg: 2, scope: !3694, file: !60, line: 39, type: !13)
!3700 = !DILocalVariable(name: "z", arg: 3, scope: !3694, file: !60, line: 39, type: !13)
!3701 = !DILocalVariable(name: "dx", scope: !3694, file: !60, line: 40, type: !13)
!3702 = !DILocalVariable(name: "dz", scope: !3694, file: !60, line: 40, type: !13)
!3703 = !DILocalVariable(name: "l", scope: !3694, file: !60, line: 40, type: !13)
!3704 = !DILocalVariable(name: "t", scope: !3694, file: !60, line: 40, type: !13)
!3705 = !DILocation(line: 0, scope: !3694)
!3706 = !DILocation(line: 40, column: 14, scope: !3694)
!3707 = !DILocation(line: 40, column: 20, scope: !3694)
!3708 = !DILocation(line: 40, column: 16, scope: !3694, atomGroup: 1, atomRank: 2)
!3709 = !DILocation(line: 40, column: 29, scope: !3694)
!3710 = !DILocation(line: 40, column: 35, scope: !3694)
!3711 = !DILocation(line: 40, column: 31, scope: !3694, atomGroup: 2, atomRank: 2)
!3712 = !DILocation(line: 40, column: 42, scope: !3694)
!3713 = !DILocation(line: 40, column: 48, scope: !3694)
!3714 = !DILocation(line: 40, column: 45, scope: !3694, atomGroup: 3, atomRank: 2)
!3715 = !DILocation(line: 40, column: 55, scope: !3694, atomGroup: 5, atomRank: 2)
!3716 = !DILocation(line: 40, column: 54, scope: !3694, atomGroup: 5, atomRank: 1)
!3717 = !DILocation(line: 40, column: 82, scope: !3694)
!3718 = !DILocation(line: 40, column: 89, scope: !3694)
!3719 = !DILocation(line: 40, column: 95, scope: !3694)
!3720 = !DILocation(line: 40, column: 102, scope: !3694)
!3721 = !DILocation(line: 40, column: 92, scope: !3694)
!3722 = !DILocation(line: 40, column: 106, scope: !3694)
!3723 = !DILocation(line: 0, scope: !3665, inlinedAt: !3724)
!3724 = distinct !DILocation(line: 40, column: 70, scope: !3694)
!3725 = !DILocation(line: 36, column: 56, scope: !3665, inlinedAt: !3724, atomGroup: 2, atomRank: 2)
!3726 = !DILocation(line: 36, column: 55, scope: !3665, inlinedAt: !3724, atomGroup: 2, atomRank: 1)
!3727 = !DILocation(line: 40, column: 54, scope: !3694)
!3728 = !DILocation(line: 40, column: 54, scope: !3694, atomGroup: 4, atomRank: 2)
!3729 = !DILocation(line: 41, column: 12, scope: !3694)
!3730 = !DILocation(line: 41, column: 10, scope: !3694)
!3731 = !DILocation(line: 41, column: 3, scope: !3694, atomGroup: 6, atomRank: 2)
!3732 = !DILocation(line: 41, column: 26, scope: !3694)
!3733 = !DILocation(line: 41, column: 24, scope: !3694)
!3734 = !DILocation(line: 41, column: 17, scope: !3694, atomGroup: 7, atomRank: 2)
!3735 = !DILocation(line: 41, column: 38, scope: !3694)
!3736 = !DILocation(line: 41, column: 42, scope: !3694)
!3737 = !DILocation(line: 41, column: 40, scope: !3694, atomGroup: 9, atomRank: 2)
!3738 = !DILocation(line: 41, column: 30, scope: !3694, atomGroup: 9, atomRank: 1)
!3739 = distinct !DISubprogram(name: "ts_inside", scope: !1350, file: !1350, line: 8, type: !3740, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3742, keyInstructions: true)
!3740 = !DISubroutineType(types: !3741)
!3741 = !{!23, !3500, !23, !13, !13}
!3742 = !{!3743, !3744, !3745, !3746, !3747, !3748, !3749, !3750, !3751, !3754, !3755}
!3743 = !DILocalVariable(name: "p", arg: 1, scope: !3739, file: !1350, line: 8, type: !3500)
!3744 = !DILocalVariable(name: "n", arg: 2, scope: !3739, file: !1350, line: 8, type: !23)
!3745 = !DILocalVariable(name: "x", arg: 3, scope: !3739, file: !1350, line: 8, type: !13)
!3746 = !DILocalVariable(name: "z", arg: 4, scope: !3739, file: !1350, line: 8, type: !13)
!3747 = !DILocalVariable(name: "i", scope: !3739, file: !1350, line: 8, type: !23)
!3748 = !DILocalVariable(name: "pos", scope: !3739, file: !1350, line: 8, type: !23)
!3749 = !DILocalVariable(name: "neg", scope: !3739, file: !1350, line: 8, type: !23)
!3750 = !DILocalVariable(name: "area", scope: !3739, file: !1350, line: 8, type: !13)
!3751 = !DILocalVariable(name: "a", scope: !3752, file: !1350, line: 8, type: !1377)
!3752 = distinct !DILexicalBlock(scope: !3753, file: !1350, line: 8, column: 106)
!3753 = distinct !DILexicalBlock(scope: !3739, file: !1350, line: 8, column: 90)
!3754 = !DILocalVariable(name: "b", scope: !3752, file: !1350, line: 8, type: !1377)
!3755 = !DILocalVariable(name: "q", scope: !3752, file: !1350, line: 8, type: !13)
!3756 = !DILocation(line: 0, scope: !3739)
!3757 = !DILocation(line: 8, column: 90, scope: !3739, atomGroup: 340, atomRank: 1)
!3758 = !DILocation(line: 8, column: 90, scope: !3739)
!3759 = !DILocation(line: 8, column: 115, scope: !3752)
!3760 = !DILocation(line: 0, scope: !3752)
!3761 = !DILocation(line: 8, column: 127, scope: !3752)
!3762 = !DILocation(line: 8, column: 123, scope: !3752)
!3763 = !DILocation(line: 8, column: 137, scope: !3752)
!3764 = !DILocation(line: 8, column: 142, scope: !3752)
!3765 = !DILocation(line: 8, column: 141, scope: !3752)
!3766 = !DILocation(line: 8, column: 151, scope: !3752)
!3767 = !DILocation(line: 8, column: 150, scope: !3752)
!3768 = !DILocation(line: 8, column: 147, scope: !3752)
!3769 = !DILocation(line: 8, column: 158, scope: !3752)
!3770 = !DILocation(line: 8, column: 162, scope: !3752)
!3771 = !DILocation(line: 8, column: 171, scope: !3752)
!3772 = !DILocation(line: 8, column: 168, scope: !3752)
!3773 = !DILocation(line: 8, column: 156, scope: !3752, atomGroup: 9, atomRank: 2)
!3774 = !DILocation(line: 8, column: 182, scope: !3775, atomGroup: 10, atomRank: 2)
!3775 = distinct !DILexicalBlock(scope: !3752, file: !1350, line: 8, column: 181)
!3776 = !DILocation(line: 8, column: 182, scope: !3775, atomGroup: 10, atomRank: 1)
!3777 = !DILocation(line: 8, column: 207, scope: !3778, atomGroup: 12, atomRank: 2)
!3778 = distinct !DILexicalBlock(scope: !3752, file: !1350, line: 8, column: 206)
!3779 = !DILocation(line: 8, column: 207, scope: !3778, atomGroup: 12, atomRank: 1)
!3780 = !DILocation(line: 8, column: 241, scope: !3752)
!3781 = !DILocation(line: 8, column: 251, scope: !3752)
!3782 = !DILocation(line: 8, column: 246, scope: !3752)
!3783 = !DILocation(line: 8, column: 235, scope: !3752, atomGroup: 14, atomRank: 2)
!3784 = !DILocation(line: 8, column: 99, scope: !3753, atomGroup: 5, atomRank: 1)
!3785 = !DILocation(line: 8, column: 90, scope: !3739, atomGroup: 6, atomRank: 1)
!3786 = distinct !{!3786, !3758, !3787, !3788}
!3787 = !DILocation(line: 8, column: 257, scope: !3739)
!3788 = !{!"llvm.loop.peeled.count", i32 1}
!3789 = !DILocation(line: 8, column: 295, scope: !3739, atomGroup: 18, atomRank: 1)
!3790 = !DILocation(line: 8, column: 265, scope: !3739)
!3791 = !DILocation(line: 8, column: 130, scope: !3752)
!3792 = !DILocation(line: 8, column: 235, scope: !3752, atomGroup: 743, atomRank: 2)
!3793 = !DILocation(line: 8, column: 156, scope: !3752, atomGroup: 740, atomRank: 2)
!3794 = !DILocation(line: 8, column: 207, scope: !3778, atomGroup: 742, atomRank: 2)
!3795 = !DILocation(line: 8, column: 182, scope: !3775, atomGroup: 741, atomRank: 2)
!3796 = !DILocation(line: 8, column: 281, scope: !3739, atomGroup: 18, atomRank: 2)
!3797 = !DILocation(line: 8, column: 258, scope: !3739, atomGroup: 20, atomRank: 1)
!3798 = !DISubprogram(name: "Port_fabsf", scope: !3799, file: !3799, line: 192, type: !3800, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3799 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/math.h", directory: "")
!3800 = !DISubroutineType(types: !3801)
!3801 = !{!13, !13}
!3802 = !DISubprogram(name: "Port_TerrainNativeBoxAdmit", scope: !53, file: !53, line: 453, type: !3803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3803 = !DISubroutineType(types: !3804)
!3804 = !{!23, !1331, !1331, !46}
!3805 = !DISubprogram(name: "Port_TerrainSegmentMaySkip", scope: !53, file: !53, line: 450, type: !3806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3806 = !DISubroutineType(types: !3807)
!3807 = !{!23, !46, !1331, !1331}
!3808 = !DISubprogram(name: "Port_TerrainPreparedGet", scope: !53, file: !53, line: 449, type: !3809, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3809 = !DISubroutineType(types: !3810)
!3810 = !{!23, !1331, !46}
!3811 = !DISubprogram(name: "Port_TerrainPreparedPut", scope: !53, file: !53, line: 449, type: !3812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3812 = !DISubroutineType(types: !3813)
!3813 = !{null, !1331, !1331, !23}
!3814 = !DISubprogram(name: "Port_TerrainProfCount", scope: !53, file: !53, line: 470, type: !3815, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3815 = !DISubroutineType(types: !3816)
!3816 = !{null, !23}
!3817 = !DISubprogram(name: "Port_TerrainRemeshBox", scope: !1328, file: !1328, line: 15, type: !3818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3818 = !DISubroutineType(types: !3819)
!3819 = !{!23, !46, !1331, !1331, !1755, !46}
