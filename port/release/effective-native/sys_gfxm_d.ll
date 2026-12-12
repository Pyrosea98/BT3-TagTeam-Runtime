; ModuleID = '/src/src/sys/gfxm_d.c'
source_filename = "/src/src/sys/gfxm_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FlashDClip = type { [68 x i8], i32, i32, float, float, float, float, float, float, %struct.FlashDUv, i32, [8 x i8], float, [8 x i8], float, [24 x i8], float, [6 x i8], i16, i32, i32, i32, i32, i32, i32, %struct.FlashDTl }
%struct.FlashDUv = type { i32, i32, i32, i32 }
%struct.FlashDTl = type { i32, [17 x i8], i8, [2 x i8] }

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_GotoLabel(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef %2) local_unnamed_addr #0 !dbg !14 {
    #dbg_value(ptr %0, !113, !DIExpression(), !120)
    #dbg_value(ptr %1, !114, !DIExpression(), !120)
    #dbg_value(ptr %2, !115, !DIExpression(), !120)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !121
  %5 = load i32, ptr %1, align 4, !dbg !122
  %6 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %4, i32 %5, !dbg !123
    #dbg_value(ptr addrspace(271) %6, !116, !DIExpression(), !120)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 204, !dbg !124
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !125
  tail call void @FlashTl_GotoLabel(ptr noundef %8, ptr noundef %2, i32 noundef 1) #5, !dbg !126
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 225, !dbg !127
  %10 = load i8, ptr addrspace(271) %9, align 1, !dbg !127
  %11 = and i8 %10, 4, !dbg !129
  %12 = icmp eq i8 %11, 0, !dbg !130
  br i1 %12, label %21, label %13, !dbg !131

13:                                               ; preds = %3
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !132
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !132
  %16 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !135
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !135
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !135
  %19 = lshr i32 %15, 3
  %20 = and i32 %19, 1
  tail call void @FlashTl_Advance(ptr noundef %8, i32 noundef %18, i32 noundef 1, i32 noundef %20) #5, !dbg !135
  br label %21, !dbg !136

21:                                               ; preds = %13, %3
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !136
  %23 = load i32, ptr %22, align 4, !dbg !137
    #dbg_value(i32 %23, !118, !DIExpression(), !120)
  %24 = icmp eq i32 %23, 0, !dbg !138
  br i1 %24, label %65, label %25, !dbg !140

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !119, !DIExpression(), !120)
    #dbg_value(i32 %23, !118, !DIExpression(), !120)
  %27 = load i32, ptr %26, align 4, !dbg !141
  %28 = load i32, ptr %1, align 4, !dbg !144
  %29 = sub i32 %27, %28, !dbg !145
  %30 = icmp ugt i32 %29, 1, !dbg !146
  br i1 %30, label %31, label %65, !dbg !147

31:                                               ; preds = %25
  %32 = addrspacecast ptr addrspace(271) %6 to ptr
  br label %33, !dbg !147

33:                                               ; preds = %31, %58
  %34 = phi i32 [ 1, %31 ], [ %60, %58 ]
  %35 = phi i32 [ %23, %31 ], [ %59, %58 ]
    #dbg_value(i32 %34, !119, !DIExpression(), !120)
    #dbg_value(i32 %35, !118, !DIExpression(), !120)
  %36 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %6, i32 %34, !dbg !148
    #dbg_value(ptr addrspace(271) %36, !117, !DIExpression(), !120)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !150
  %38 = tail call i32 @strcmp(ptr noundef %37, ptr noundef %32) #5, !dbg !152
  %39 = icmp eq i32 %38, 0, !dbg !153
  br i1 %39, label %40, label %58, !dbg !154

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 204, !dbg !155
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !157
  tail call void @FlashTl_GotoLabel(ptr noundef %42, ptr noundef %2, i32 noundef 1) #5, !dbg !158
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 225, !dbg !159
  %44 = load i8, ptr addrspace(271) %43, align 1, !dbg !159
  %45 = and i8 %44, 4, !dbg !161
  %46 = icmp eq i8 %45, 0, !dbg !162
  br i1 %46, label %55, label %47, !dbg !163

47:                                               ; preds = %40
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 68, !dbg !164
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !164
  %50 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !167
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 20, !dbg !167
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !167
  %53 = lshr i32 %49, 3
  %54 = and i32 %53, 1
  tail call void @FlashTl_Advance(ptr noundef %42, i32 noundef %52, i32 noundef 1, i32 noundef %54) #5, !dbg !167
  br label %55, !dbg !168

55:                                               ; preds = %47, %40
  %56 = add nsw i32 %35, -1, !dbg !168
    #dbg_value(i32 %56, !118, !DIExpression(), !120)
  %57 = icmp eq i32 %56, 0, !dbg !169
  br i1 %57, label %65, label %58, !dbg !171

58:                                               ; preds = %33, %55
  %59 = phi i32 [ %56, %55 ], [ %35, %33 ], !dbg !120
    #dbg_value(i32 %59, !118, !DIExpression(), !120)
  %60 = add nuw i32 %34, 1, !dbg !172
    #dbg_value(i32 %60, !119, !DIExpression(), !120)
  %61 = load i32, ptr %26, align 4, !dbg !141
  %62 = load i32, ptr %1, align 4, !dbg !144
  %63 = sub i32 %61, %62, !dbg !145
  %64 = icmp ult i32 %60, %63, !dbg !173
  br i1 %64, label %33, label %65, !dbg !174, !llvm.loop !175

65:                                               ; preds = %55, %58, %25, %21
  ret void, !dbg !178
}

; Function Attrs: noimplicitfloat
declare !dbg !179 dso_local void @FlashTl_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !183 dso_local void @FlashTl_Advance(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !186 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetPreDraw(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !191 {
    #dbg_value(ptr %0, !195, !DIExpression(), !202)
    #dbg_value(ptr %1, !196, !DIExpression(), !202)
    #dbg_value(i32 %2, !197, !DIExpression(), !202)
    #dbg_value(i32 %3, !198, !DIExpression(), !202)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !203
  %6 = load i32, ptr %1, align 4, !dbg !204
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !205
    #dbg_value(ptr addrspace(271) %7, !199, !DIExpression(), !202)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 180, !dbg !206
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !207
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 188, !dbg !208
  store i32 %3, ptr addrspace(271) %9, align 4, !dbg !209
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !210
  %11 = load i32, ptr %10, align 4, !dbg !211
    #dbg_value(i32 %11, !200, !DIExpression(), !202)
  %12 = icmp eq i32 %11, 0, !dbg !212
  br i1 %12, label %40, label %13, !dbg !214

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !201, !DIExpression(), !202)
    #dbg_value(i32 %11, !200, !DIExpression(), !202)
  %15 = load i32, ptr %14, align 4, !dbg !215
  %16 = load i32, ptr %1, align 4, !dbg !218
  %17 = sub i32 %15, %16, !dbg !219
  %18 = icmp ugt i32 %17, 1, !dbg !220
  br i1 %18, label %19, label %40, !dbg !221

19:                                               ; preds = %13
  %20 = addrspacecast ptr addrspace(271) %7 to ptr
  br label %21, !dbg !221

21:                                               ; preds = %19, %33
  %22 = phi i32 [ 1, %19 ], [ %35, %33 ]
  %23 = phi i32 [ %11, %19 ], [ %34, %33 ]
    #dbg_value(i32 %22, !201, !DIExpression(), !202)
    #dbg_value(i32 %23, !200, !DIExpression(), !202)
  %24 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %22, !dbg !222
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !222
  %26 = tail call i32 @strcmp(ptr noundef %25, ptr noundef %20) #5, !dbg !225
  %27 = icmp eq i32 %26, 0, !dbg !226
  br i1 %27, label %28, label %33, !dbg !227

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 180, !dbg !228
  store i32 %2, ptr addrspace(271) %29, align 4, !dbg !230
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 188, !dbg !231
  store i32 %3, ptr addrspace(271) %30, align 4, !dbg !232
  %31 = add nsw i32 %23, -1, !dbg !233
    #dbg_value(i32 %31, !200, !DIExpression(), !202)
  %32 = icmp eq i32 %31, 0, !dbg !234
  br i1 %32, label %40, label %33, !dbg !236

33:                                               ; preds = %21, %28
  %34 = phi i32 [ %31, %28 ], [ %23, %21 ], !dbg !202
    #dbg_value(i32 %34, !200, !DIExpression(), !202)
  %35 = add nuw i32 %22, 1, !dbg !237
    #dbg_value(i32 %35, !201, !DIExpression(), !202)
  %36 = load i32, ptr %14, align 4, !dbg !215
  %37 = load i32, ptr %1, align 4, !dbg !218
  %38 = sub i32 %36, %37, !dbg !219
  %39 = icmp ult i32 %35, %38, !dbg !238
  br i1 %39, label %21, label %40, !dbg !239, !llvm.loop !240

40:                                               ; preds = %28, %33, %13, %4
  ret void, !dbg !243
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetPostDraw(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !244 {
    #dbg_value(ptr %0, !246, !DIExpression(), !253)
    #dbg_value(ptr %1, !247, !DIExpression(), !253)
    #dbg_value(i32 %2, !248, !DIExpression(), !253)
    #dbg_value(i32 %3, !249, !DIExpression(), !253)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !254
  %6 = load i32, ptr %1, align 4, !dbg !255
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !256
    #dbg_value(ptr addrspace(271) %7, !250, !DIExpression(), !253)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 184, !dbg !257
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !258
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 192, !dbg !259
  store i32 %3, ptr addrspace(271) %9, align 4, !dbg !260
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !261
  %11 = load i32, ptr %10, align 4, !dbg !262
    #dbg_value(i32 %11, !251, !DIExpression(), !253)
  %12 = icmp eq i32 %11, 0, !dbg !263
  br i1 %12, label %40, label %13, !dbg !265

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !252, !DIExpression(), !253)
    #dbg_value(i32 %11, !251, !DIExpression(), !253)
  %15 = load i32, ptr %14, align 4, !dbg !266
  %16 = load i32, ptr %1, align 4, !dbg !269
  %17 = sub i32 %15, %16, !dbg !270
  %18 = icmp ugt i32 %17, 1, !dbg !271
  br i1 %18, label %19, label %40, !dbg !272

19:                                               ; preds = %13
  %20 = addrspacecast ptr addrspace(271) %7 to ptr
  br label %21, !dbg !272

21:                                               ; preds = %19, %33
  %22 = phi i32 [ 1, %19 ], [ %35, %33 ]
  %23 = phi i32 [ %11, %19 ], [ %34, %33 ]
    #dbg_value(i32 %22, !252, !DIExpression(), !253)
    #dbg_value(i32 %23, !251, !DIExpression(), !253)
  %24 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %22, !dbg !273
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !273
  %26 = tail call i32 @strcmp(ptr noundef %25, ptr noundef %20) #5, !dbg !276
  %27 = icmp eq i32 %26, 0, !dbg !277
  br i1 %27, label %28, label %33, !dbg !278

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 184, !dbg !279
  store i32 %2, ptr addrspace(271) %29, align 4, !dbg !281
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 192, !dbg !282
  store i32 %3, ptr addrspace(271) %30, align 4, !dbg !283
  %31 = add nsw i32 %23, -1, !dbg !284
    #dbg_value(i32 %31, !251, !DIExpression(), !253)
  %32 = icmp eq i32 %31, 0, !dbg !285
  br i1 %32, label %40, label %33, !dbg !287

33:                                               ; preds = %21, %28
  %34 = phi i32 [ %31, %28 ], [ %23, %21 ], !dbg !253
    #dbg_value(i32 %34, !251, !DIExpression(), !253)
  %35 = add nuw i32 %22, 1, !dbg !288
    #dbg_value(i32 %35, !252, !DIExpression(), !253)
  %36 = load i32, ptr %14, align 4, !dbg !266
  %37 = load i32, ptr %1, align 4, !dbg !269
  %38 = sub i32 %36, %37, !dbg !270
  %39 = icmp ult i32 %35, %38, !dbg !289
  br i1 %39, label %21, label %40, !dbg !290, !llvm.loop !291

40:                                               ; preds = %28, %33, %13, %4
  ret void, !dbg !294
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetDrawOver(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !295 {
    #dbg_value(ptr %0, !297, !DIExpression(), !304)
    #dbg_value(ptr %1, !298, !DIExpression(), !304)
    #dbg_value(i32 %2, !299, !DIExpression(), !304)
    #dbg_value(i32 %3, !300, !DIExpression(), !304)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !305
  %6 = load i32, ptr %1, align 4, !dbg !306
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !307
    #dbg_value(ptr addrspace(271) %7, !301, !DIExpression(), !304)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 196, !dbg !308
  store i32 %2, ptr addrspace(271) %8, align 4, !dbg !309
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !310
  store i32 %3, ptr addrspace(271) %9, align 4, !dbg !311
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !312
  %11 = load i32, ptr %10, align 4, !dbg !313
    #dbg_value(i32 %11, !302, !DIExpression(), !304)
  %12 = icmp eq i32 %11, 0, !dbg !314
  br i1 %12, label %40, label %13, !dbg !316

13:                                               ; preds = %4
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !303, !DIExpression(), !304)
    #dbg_value(i32 %11, !302, !DIExpression(), !304)
  %15 = load i32, ptr %14, align 4, !dbg !317
  %16 = load i32, ptr %1, align 4, !dbg !320
  %17 = sub i32 %15, %16, !dbg !321
  %18 = icmp ugt i32 %17, 1, !dbg !322
  br i1 %18, label %19, label %40, !dbg !323

19:                                               ; preds = %13
  %20 = addrspacecast ptr addrspace(271) %7 to ptr
  br label %21, !dbg !323

21:                                               ; preds = %19, %33
  %22 = phi i32 [ 1, %19 ], [ %35, %33 ]
  %23 = phi i32 [ %11, %19 ], [ %34, %33 ]
    #dbg_value(i32 %22, !303, !DIExpression(), !304)
    #dbg_value(i32 %23, !302, !DIExpression(), !304)
  %24 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %22, !dbg !324
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !324
  %26 = tail call i32 @strcmp(ptr noundef %25, ptr noundef %20) #5, !dbg !327
  %27 = icmp eq i32 %26, 0, !dbg !328
  br i1 %27, label %28, label %33, !dbg !329

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 196, !dbg !330
  store i32 %2, ptr addrspace(271) %29, align 4, !dbg !332
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 200, !dbg !333
  store i32 %3, ptr addrspace(271) %30, align 4, !dbg !334
  %31 = add nsw i32 %23, -1, !dbg !335
    #dbg_value(i32 %31, !302, !DIExpression(), !304)
  %32 = icmp eq i32 %31, 0, !dbg !336
  br i1 %32, label %40, label %33, !dbg !338

33:                                               ; preds = %21, %28
  %34 = phi i32 [ %31, %28 ], [ %23, %21 ], !dbg !304
    #dbg_value(i32 %34, !302, !DIExpression(), !304)
  %35 = add nuw i32 %22, 1, !dbg !339
    #dbg_value(i32 %35, !303, !DIExpression(), !304)
  %36 = load i32, ptr %14, align 4, !dbg !317
  %37 = load i32, ptr %1, align 4, !dbg !320
  %38 = sub i32 %36, %37, !dbg !321
  %39 = icmp ult i32 %35, %38, !dbg !340
  br i1 %39, label %21, label %40, !dbg !341, !llvm.loop !342

40:                                               ; preds = %28, %33, %13, %4
  ret void, !dbg !345
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetFlags(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i8 noundef %3) local_unnamed_addr #0 !dbg !346 {
    #dbg_value(ptr %0, !350, !DIExpression(), !357)
    #dbg_value(ptr %1, !351, !DIExpression(), !357)
    #dbg_value(i32 %2, !352, !DIExpression(), !357)
    #dbg_value(i8 %3, !353, !DIExpression(), !357)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !358
  %6 = load i32, ptr %1, align 4, !dbg !359
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !360
    #dbg_value(ptr addrspace(271) %7, !354, !DIExpression(), !357)
  %8 = icmp eq i8 %3, 0, !dbg !361
  br i1 %8, label %13, label %9, !dbg !363

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 68, !dbg !364
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !366
  %12 = or i32 %11, %2, !dbg !367
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !368
  br label %18, !dbg !369

13:                                               ; preds = %4
  %14 = xor i32 %2, -1, !dbg !370
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 68, !dbg !372
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !373
  %17 = and i32 %16, %14, !dbg !374
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !375
  br label %18

18:                                               ; preds = %13, %9
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !376
  %20 = load i32, ptr %19, align 4, !dbg !377
    #dbg_value(i32 %20, !355, !DIExpression(), !357)
  %21 = icmp eq i32 %20, 0, !dbg !378
  br i1 %21, label %53, label %22, !dbg !380

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !356, !DIExpression(), !357)
    #dbg_value(i32 %20, !355, !DIExpression(), !357)
  %24 = load i32, ptr %23, align 4, !dbg !381
  %25 = load i32, ptr %1, align 4, !dbg !384
  %26 = sub i32 %24, %25, !dbg !385
  %27 = icmp ugt i32 %26, 1, !dbg !386
  br i1 %27, label %28, label %53, !dbg !387

28:                                               ; preds = %22
  %29 = addrspacecast ptr addrspace(271) %7 to ptr
  %30 = xor i32 %2, -1
  br label %31, !dbg !387

31:                                               ; preds = %28, %46
  %32 = phi i32 [ 1, %28 ], [ %48, %46 ]
  %33 = phi i32 [ %20, %28 ], [ %47, %46 ]
    #dbg_value(i32 %32, !356, !DIExpression(), !357)
    #dbg_value(i32 %33, !355, !DIExpression(), !357)
  %34 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %32, !dbg !388
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !388
  %36 = tail call i32 @strcmp(ptr noundef %35, ptr noundef %29) #5, !dbg !391
  %37 = icmp eq i32 %36, 0, !dbg !392
  br i1 %37, label %38, label %46, !dbg !393

38:                                               ; preds = %31
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 68, !dbg !394
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !394
  %41 = and i32 %40, %30, !dbg !397
  %42 = or i32 %40, %2, !dbg !397
  %43 = select i1 %8, i32 %41, i32 %42, !dbg !397
  store i32 %43, ptr addrspace(271) %39, align 4, !dbg !394
  %44 = add nsw i32 %33, -1, !dbg !398
    #dbg_value(i32 %44, !355, !DIExpression(), !357)
  %45 = icmp eq i32 %44, 0, !dbg !399
  br i1 %45, label %53, label %46, !dbg !401

46:                                               ; preds = %31, %38
  %47 = phi i32 [ %44, %38 ], [ %33, %31 ], !dbg !357
    #dbg_value(i32 %47, !355, !DIExpression(), !357)
  %48 = add nuw i32 %32, 1, !dbg !402
    #dbg_value(i32 %48, !356, !DIExpression(), !357)
  %49 = load i32, ptr %23, align 4, !dbg !381
  %50 = load i32, ptr %1, align 4, !dbg !384
  %51 = sub i32 %49, %50, !dbg !385
  %52 = icmp ult i32 %48, %51, !dbg !403
  br i1 %52, label %31, label %53, !dbg !404, !llvm.loop !405

53:                                               ; preds = %38, %46, %22, %18
  ret void, !dbg !408
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetOverride(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i8 noundef %3) local_unnamed_addr #0 !dbg !409 {
    #dbg_value(ptr %0, !411, !DIExpression(), !418)
    #dbg_value(ptr %1, !412, !DIExpression(), !418)
    #dbg_value(i32 %2, !413, !DIExpression(), !418)
    #dbg_value(i8 %3, !414, !DIExpression(), !418)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !419
  %6 = load i32, ptr %1, align 4, !dbg !420
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !421
    #dbg_value(ptr addrspace(271) %7, !415, !DIExpression(), !418)
  %8 = icmp eq i8 %3, 0, !dbg !422
  br i1 %8, label %13, label %9, !dbg !424

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !425
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !427
  %12 = or i32 %11, %2, !dbg !428
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !429
  br label %18, !dbg !430

13:                                               ; preds = %4
  %14 = xor i32 %2, -1, !dbg !431
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !433
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !434
  %17 = and i32 %16, %14, !dbg !435
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !436
  br label %18

18:                                               ; preds = %13, %9
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !437
  %20 = load i32, ptr %19, align 4, !dbg !438
    #dbg_value(i32 %20, !416, !DIExpression(), !418)
  %21 = icmp eq i32 %20, 0, !dbg !439
  br i1 %21, label %53, label %22, !dbg !441

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !417, !DIExpression(), !418)
    #dbg_value(i32 %20, !416, !DIExpression(), !418)
  %24 = load i32, ptr %23, align 4, !dbg !442
  %25 = load i32, ptr %1, align 4, !dbg !445
  %26 = sub i32 %24, %25, !dbg !446
  %27 = icmp ugt i32 %26, 1, !dbg !447
  br i1 %27, label %28, label %53, !dbg !448

28:                                               ; preds = %22
  %29 = addrspacecast ptr addrspace(271) %7 to ptr
  %30 = xor i32 %2, -1
  br label %31, !dbg !448

31:                                               ; preds = %28, %46
  %32 = phi i32 [ 1, %28 ], [ %48, %46 ]
  %33 = phi i32 [ %20, %28 ], [ %47, %46 ]
    #dbg_value(i32 %32, !417, !DIExpression(), !418)
    #dbg_value(i32 %33, !416, !DIExpression(), !418)
  %34 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %32, !dbg !449
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !449
  %36 = tail call i32 @strcmp(ptr noundef %35, ptr noundef %29) #5, !dbg !452
  %37 = icmp eq i32 %36, 0, !dbg !453
  br i1 %37, label %38, label %46, !dbg !454

38:                                               ; preds = %31
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 72, !dbg !455
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !455
  %41 = and i32 %40, %30, !dbg !458
  %42 = or i32 %40, %2, !dbg !458
  %43 = select i1 %8, i32 %41, i32 %42, !dbg !458
  store i32 %43, ptr addrspace(271) %39, align 4, !dbg !455
  %44 = add nsw i32 %33, -1, !dbg !459
    #dbg_value(i32 %44, !416, !DIExpression(), !418)
  %45 = icmp eq i32 %44, 0, !dbg !460
  br i1 %45, label %53, label %46, !dbg !462

46:                                               ; preds = %31, %38
  %47 = phi i32 [ %44, %38 ], [ %33, %31 ], !dbg !418
    #dbg_value(i32 %47, !416, !DIExpression(), !418)
  %48 = add nuw i32 %32, 1, !dbg !463
    #dbg_value(i32 %48, !417, !DIExpression(), !418)
  %49 = load i32, ptr %23, align 4, !dbg !442
  %50 = load i32, ptr %1, align 4, !dbg !445
  %51 = sub i32 %49, %50, !dbg !446
  %52 = icmp ult i32 %48, %51, !dbg !464
  br i1 %52, label %31, label %53, !dbg !465, !llvm.loop !466

53:                                               ; preds = %38, %46, %22, %18
  ret void, !dbg !469
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetOffset(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !470 {
    #dbg_value(ptr %0, !472, !DIExpression(), !481)
    #dbg_value(ptr %1, !473, !DIExpression(), !481)
    #dbg_value(i32 %2, !474, !DIExpression(), !481)
    #dbg_value(i32 %3, !475, !DIExpression(), !481)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !482
  %6 = load i32, ptr %1, align 4, !dbg !483
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !484
    #dbg_value(ptr addrspace(271) %7, !476, !DIExpression(), !481)
  %8 = sitofp i32 %2 to float, !dbg !485
    #dbg_value(float %8, !479, !DIExpression(), !481)
  %9 = sitofp i32 %3 to float, !dbg !486
    #dbg_value(float %9, !480, !DIExpression(), !481)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 76, !dbg !487
  store float %8, ptr addrspace(271) %10, align 4, !dbg !488
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !489
  store float %9, ptr addrspace(271) %11, align 4, !dbg !490
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !491
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !492
  %14 = or i32 %13, 2, !dbg !493
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !494
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !495
  %16 = load i32, ptr %15, align 4, !dbg !496
    #dbg_value(i32 %16, !477, !DIExpression(), !481)
  %17 = icmp eq i32 %16, 0, !dbg !497
  br i1 %17, label %48, label %18, !dbg !499

18:                                               ; preds = %4
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 %16, !477, !DIExpression(), !481)
    #dbg_value(i32 1, !478, !DIExpression(), !481)
  %20 = load i32, ptr %19, align 4, !dbg !500
  %21 = load i32, ptr %1, align 4, !dbg !503
  %22 = sub i32 %20, %21, !dbg !504
  %23 = icmp ugt i32 %22, 1, !dbg !505
  br i1 %23, label %24, label %48, !dbg !506

24:                                               ; preds = %18
  %25 = addrspacecast ptr addrspace(271) %7 to ptr
  br label %26, !dbg !506

26:                                               ; preds = %24, %41
  %27 = phi i32 [ %16, %24 ], [ %42, %41 ]
  %28 = phi i32 [ 1, %24 ], [ %43, %41 ]
    #dbg_value(i32 %27, !477, !DIExpression(), !481)
    #dbg_value(i32 %28, !478, !DIExpression(), !481)
  %29 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %28, !dbg !507
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !507
  %31 = tail call i32 @strcmp(ptr noundef %30, ptr noundef %25) #5, !dbg !510
  %32 = icmp eq i32 %31, 0, !dbg !511
  br i1 %32, label %33, label %41, !dbg !512

33:                                               ; preds = %26
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 76, !dbg !513
  store float %8, ptr addrspace(271) %34, align 4, !dbg !515
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 80, !dbg !516
  store float %9, ptr addrspace(271) %35, align 4, !dbg !517
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 72, !dbg !518
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !519
  %38 = or i32 %37, 2, !dbg !520
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !521
  %39 = add nsw i32 %27, -1, !dbg !522
    #dbg_value(i32 %39, !477, !DIExpression(), !481)
  %40 = icmp eq i32 %39, 0, !dbg !523
  br i1 %40, label %48, label %41, !dbg !525

41:                                               ; preds = %26, %33
  %42 = phi i32 [ %39, %33 ], [ %27, %26 ], !dbg !481
    #dbg_value(i32 %42, !477, !DIExpression(), !481)
  %43 = add nuw i32 %28, 1, !dbg !526
    #dbg_value(i32 %43, !478, !DIExpression(), !481)
  %44 = load i32, ptr %19, align 4, !dbg !500
  %45 = load i32, ptr %1, align 4, !dbg !503
  %46 = sub i32 %44, %45, !dbg !504
  %47 = icmp ult i32 %43, %46, !dbg !527
  br i1 %47, label %26, label %48, !dbg !528, !llvm.loop !529

48:                                               ; preds = %33, %41, %18, %4
  ret void, !dbg !532
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetScale(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !533 {
    #dbg_value(ptr %0, !537, !DIExpression(), !544)
    #dbg_value(ptr %1, !538, !DIExpression(), !544)
    #dbg_value(float %2, !539, !DIExpression(), !544)
    #dbg_value(float %3, !540, !DIExpression(), !544)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !545
  %6 = load i32, ptr %1, align 4, !dbg !546
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !547
    #dbg_value(ptr addrspace(271) %7, !541, !DIExpression(), !544)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 88, !dbg !548
  store float %2, ptr addrspace(271) %8, align 4, !dbg !549
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 92, !dbg !550
  store float %3, ptr addrspace(271) %9, align 4, !dbg !551
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !552
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !553
  %12 = or i32 %11, 16, !dbg !554
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !555
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !556
  %14 = load i32, ptr %13, align 4, !dbg !557
    #dbg_value(i32 %14, !542, !DIExpression(), !544)
  %15 = icmp eq i32 %14, 0, !dbg !558
  br i1 %15, label %46, label %16, !dbg !560

16:                                               ; preds = %4
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !543, !DIExpression(), !544)
    #dbg_value(i32 %14, !542, !DIExpression(), !544)
  %18 = load i32, ptr %17, align 4, !dbg !561
  %19 = load i32, ptr %1, align 4, !dbg !564
  %20 = sub i32 %18, %19, !dbg !565
  %21 = icmp ugt i32 %20, 1, !dbg !566
  br i1 %21, label %22, label %46, !dbg !567

22:                                               ; preds = %16
  %23 = addrspacecast ptr addrspace(271) %7 to ptr
  br label %24, !dbg !567

24:                                               ; preds = %22, %39
  %25 = phi i32 [ 1, %22 ], [ %41, %39 ]
  %26 = phi i32 [ %14, %22 ], [ %40, %39 ]
    #dbg_value(i32 %25, !543, !DIExpression(), !544)
    #dbg_value(i32 %26, !542, !DIExpression(), !544)
  %27 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %7, i32 %25, !dbg !568
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !568
  %29 = tail call i32 @strcmp(ptr noundef %28, ptr noundef %23) #5, !dbg !571
  %30 = icmp eq i32 %29, 0, !dbg !572
  br i1 %30, label %31, label %39, !dbg !573

31:                                               ; preds = %24
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 88, !dbg !574
  store float %2, ptr addrspace(271) %32, align 4, !dbg !576
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 92, !dbg !577
  store float %3, ptr addrspace(271) %33, align 4, !dbg !578
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 72, !dbg !579
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !580
  %36 = or i32 %35, 16, !dbg !581
  store i32 %36, ptr addrspace(271) %34, align 4, !dbg !582
  %37 = add nsw i32 %26, -1, !dbg !583
    #dbg_value(i32 %37, !542, !DIExpression(), !544)
  %38 = icmp eq i32 %37, 0, !dbg !584
  br i1 %38, label %46, label %39, !dbg !586

39:                                               ; preds = %24, %31
  %40 = phi i32 [ %37, %31 ], [ %26, %24 ], !dbg !544
    #dbg_value(i32 %40, !542, !DIExpression(), !544)
  %41 = add nuw i32 %25, 1, !dbg !587
    #dbg_value(i32 %41, !543, !DIExpression(), !544)
  %42 = load i32, ptr %17, align 4, !dbg !561
  %43 = load i32, ptr %1, align 4, !dbg !564
  %44 = sub i32 %42, %43, !dbg !565
  %45 = icmp ult i32 %41, %44, !dbg !588
  br i1 %45, label %24, label %46, !dbg !589, !llvm.loop !590

46:                                               ; preds = %31, %39, %16, %4
  ret void, !dbg !593
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetAlpha(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !594 {
    #dbg_value(ptr %0, !598, !DIExpression(), !605)
    #dbg_value(ptr %1, !599, !DIExpression(), !605)
    #dbg_value(float %2, !600, !DIExpression(), !605)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !606
  %5 = load i32, ptr %1, align 4, !dbg !607
  %6 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %4, i32 %5, !dbg !608
    #dbg_value(ptr addrspace(271) %6, !601, !DIExpression(), !605)
  %7 = fcmp ogt float %2, 1.000000e+00, !dbg !609
  br i1 %7, label %8, label %10, !dbg !611

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !612
  store float 1.000000e+00, ptr addrspace(271) %9, align 4, !dbg !614
  br label %15, !dbg !615

10:                                               ; preds = %3
  %11 = fcmp olt float %2, 0.000000e+00, !dbg !616
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !618
  br i1 %11, label %13, label %14, !dbg !619

13:                                               ; preds = %10
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !620
  br label %15, !dbg !622

14:                                               ; preds = %10
  store float %2, ptr addrspace(271) %12, align 4, !dbg !623
  br label %15

15:                                               ; preds = %13, %14, %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !625
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !626
  %18 = or i32 %17, 8, !dbg !627
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !628
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !629
  %20 = load i32, ptr %19, align 4, !dbg !630
    #dbg_value(i32 %20, !603, !DIExpression(), !605)
  %21 = icmp eq i32 %20, 0, !dbg !631
  br i1 %21, label %54, label %22, !dbg !633

22:                                               ; preds = %15
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !604, !DIExpression(), !605)
    #dbg_value(i32 %20, !603, !DIExpression(), !605)
  %24 = load i32, ptr %23, align 4, !dbg !634
  %25 = load i32, ptr %1, align 4, !dbg !637
  %26 = sub i32 %24, %25, !dbg !638
  %27 = icmp ugt i32 %26, 1, !dbg !639
  br i1 %27, label %28, label %54, !dbg !640

28:                                               ; preds = %22
  %29 = addrspacecast ptr addrspace(271) %6 to ptr
  %30 = fcmp olt float %2, 0.000000e+00
  %31 = select i1 %30, float 0.000000e+00, float %2
  %32 = select i1 %7, float 1.000000e+00, float %31
  br label %33, !dbg !640

33:                                               ; preds = %28, %47
  %34 = phi i32 [ 1, %28 ], [ %49, %47 ]
  %35 = phi i32 [ %20, %28 ], [ %48, %47 ]
    #dbg_value(i32 %34, !604, !DIExpression(), !605)
    #dbg_value(i32 %35, !603, !DIExpression(), !605)
  %36 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %6, i32 %34, !dbg !641
    #dbg_value(ptr addrspace(271) %36, !602, !DIExpression(), !605)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !643
  %38 = tail call i32 @strcmp(ptr noundef %37, ptr noundef %29) #5, !dbg !645
  %39 = icmp eq i32 %38, 0, !dbg !646
  br i1 %39, label %40, label %47, !dbg !647

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 84, !dbg !648
  store float %32, ptr addrspace(271) %41, align 4, !dbg !648
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 72, !dbg !651
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !652
  %44 = or i32 %43, 8, !dbg !653
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !654
  %45 = add nsw i32 %35, -1, !dbg !655
    #dbg_value(i32 %45, !603, !DIExpression(), !605)
  %46 = icmp eq i32 %45, 0, !dbg !656
  br i1 %46, label %54, label %47, !dbg !658

47:                                               ; preds = %33, %40
  %48 = phi i32 [ %45, %40 ], [ %35, %33 ], !dbg !605
    #dbg_value(i32 %48, !603, !DIExpression(), !605)
  %49 = add nuw i32 %34, 1, !dbg !659
    #dbg_value(i32 %49, !604, !DIExpression(), !605)
  %50 = load i32, ptr %23, align 4, !dbg !634
  %51 = load i32, ptr %1, align 4, !dbg !637
  %52 = sub i32 %50, %51, !dbg !638
  %53 = icmp ult i32 %49, %52, !dbg !660
  br i1 %53, label %33, label %54, !dbg !661, !llvm.loop !662

54:                                               ; preds = %40, %47, %22, %15
  ret void, !dbg !665
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetColor(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, float noundef %2) local_unnamed_addr #0 !dbg !666 {
    #dbg_value(ptr %0, !668, !DIExpression(), !675)
    #dbg_value(ptr %1, !669, !DIExpression(), !675)
    #dbg_value(float %2, !670, !DIExpression(), !675)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !676
  %5 = load i32, ptr %1, align 4, !dbg !677
  %6 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %4, i32 %5, !dbg !678
    #dbg_value(ptr addrspace(271) %6, !671, !DIExpression(), !675)
  %7 = fcmp ogt float %2, 1.000000e+00, !dbg !679
  br i1 %7, label %8, label %10, !dbg !681

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !682
  store float 1.000000e+00, ptr addrspace(271) %9, align 4, !dbg !684
  br label %15, !dbg !685

10:                                               ; preds = %3
  %11 = fcmp olt float %2, 0.000000e+00, !dbg !686
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !688
  br i1 %11, label %13, label %14, !dbg !689

13:                                               ; preds = %10
  store float 0.000000e+00, ptr addrspace(271) %12, align 4, !dbg !690
  br label %15, !dbg !692

14:                                               ; preds = %10
  store float %2, ptr addrspace(271) %12, align 4, !dbg !693
  br label %15

15:                                               ; preds = %13, %14, %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !695
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !696
  %18 = or i32 %17, 32, !dbg !697
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !698
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !699
  %20 = load i32, ptr %19, align 4, !dbg !700
    #dbg_value(i32 %20, !673, !DIExpression(), !675)
  %21 = icmp eq i32 %20, 0, !dbg !701
  br i1 %21, label %54, label %22, !dbg !703

22:                                               ; preds = %15
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !674, !DIExpression(), !675)
    #dbg_value(i32 %20, !673, !DIExpression(), !675)
  %24 = load i32, ptr %23, align 4, !dbg !704
  %25 = load i32, ptr %1, align 4, !dbg !707
  %26 = sub i32 %24, %25, !dbg !708
  %27 = icmp ugt i32 %26, 1, !dbg !709
  br i1 %27, label %28, label %54, !dbg !710

28:                                               ; preds = %22
  %29 = addrspacecast ptr addrspace(271) %6 to ptr
  %30 = fcmp olt float %2, 0.000000e+00
  %31 = select i1 %30, float 0.000000e+00, float %2
  %32 = select i1 %7, float 1.000000e+00, float %31
  br label %33, !dbg !710

33:                                               ; preds = %28, %47
  %34 = phi i32 [ 1, %28 ], [ %49, %47 ]
  %35 = phi i32 [ %20, %28 ], [ %48, %47 ]
    #dbg_value(i32 %34, !674, !DIExpression(), !675)
    #dbg_value(i32 %35, !673, !DIExpression(), !675)
  %36 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %6, i32 %34, !dbg !711
    #dbg_value(ptr addrspace(271) %36, !672, !DIExpression(), !675)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !713
  %38 = tail call i32 @strcmp(ptr noundef %37, ptr noundef %29) #5, !dbg !715
  %39 = icmp eq i32 %38, 0, !dbg !716
  br i1 %39, label %40, label %47, !dbg !717

40:                                               ; preds = %33
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 96, !dbg !718
  store float %32, ptr addrspace(271) %41, align 4, !dbg !718
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 72, !dbg !721
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !722
  %44 = or i32 %43, 32, !dbg !723
  store i32 %44, ptr addrspace(271) %42, align 4, !dbg !724
  %45 = add nsw i32 %35, -1, !dbg !725
    #dbg_value(i32 %45, !673, !DIExpression(), !675)
  %46 = icmp eq i32 %45, 0, !dbg !726
  br i1 %46, label %54, label %47, !dbg !728

47:                                               ; preds = %33, %40
  %48 = phi i32 [ %45, %40 ], [ %35, %33 ], !dbg !675
    #dbg_value(i32 %48, !673, !DIExpression(), !675)
  %49 = add nuw i32 %34, 1, !dbg !729
    #dbg_value(i32 %49, !674, !DIExpression(), !675)
  %50 = load i32, ptr %23, align 4, !dbg !704
  %51 = load i32, ptr %1, align 4, !dbg !707
  %52 = sub i32 %50, %51, !dbg !708
  %53 = icmp ult i32 %49, %52, !dbg !730
  br i1 %53, label %33, label %54, !dbg !731, !llvm.loop !732

54:                                               ; preds = %40, %47, %22, %15
  ret void, !dbg !735
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetTex(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !736 {
    #dbg_value(ptr %0, !740, !DIExpression(), !746)
    #dbg_value(ptr %1, !741, !DIExpression(), !746)
    #dbg_value(i32 %2, !742, !DIExpression(), !746)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !747
  %5 = load i32, ptr %1, align 4, !dbg !748
  %6 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %4, i32 %5, !dbg !749
    #dbg_value(ptr addrspace(271) %6, !743, !DIExpression(), !746)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 116, !dbg !750
  store i32 %2, ptr addrspace(271) %7, align 4, !dbg !751
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !752
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !753
  %10 = or i32 %9, 1, !dbg !754
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !755
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !756
  %12 = load i32, ptr %11, align 4, !dbg !757
    #dbg_value(i32 %12, !744, !DIExpression(), !746)
  %13 = icmp eq i32 %12, 0, !dbg !758
  br i1 %13, label %43, label %14, !dbg !760

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !745, !DIExpression(), !746)
    #dbg_value(i32 %12, !744, !DIExpression(), !746)
  %16 = load i32, ptr %15, align 4, !dbg !761
  %17 = load i32, ptr %1, align 4, !dbg !764
  %18 = sub i32 %16, %17, !dbg !765
  %19 = icmp ugt i32 %18, 1, !dbg !766
  br i1 %19, label %20, label %43, !dbg !767

20:                                               ; preds = %14
  %21 = addrspacecast ptr addrspace(271) %6 to ptr
  br label %22, !dbg !767

22:                                               ; preds = %20, %36
  %23 = phi i32 [ 1, %20 ], [ %38, %36 ]
  %24 = phi i32 [ %12, %20 ], [ %37, %36 ]
    #dbg_value(i32 %23, !745, !DIExpression(), !746)
    #dbg_value(i32 %24, !744, !DIExpression(), !746)
  %25 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %6, i32 %23, !dbg !768
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !768
  %27 = tail call i32 @strcmp(ptr noundef %26, ptr noundef %21) #5, !dbg !771
  %28 = icmp eq i32 %27, 0, !dbg !772
  br i1 %28, label %29, label %36, !dbg !773

29:                                               ; preds = %22
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 116, !dbg !774
  store i32 %2, ptr addrspace(271) %30, align 4, !dbg !776
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 72, !dbg !777
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !778
  %33 = or i32 %32, 1, !dbg !779
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !780
  %34 = add nsw i32 %24, -1, !dbg !781
    #dbg_value(i32 %34, !744, !DIExpression(), !746)
  %35 = icmp eq i32 %34, 0, !dbg !782
  br i1 %35, label %43, label %36, !dbg !784

36:                                               ; preds = %22, %29
  %37 = phi i32 [ %34, %29 ], [ %24, %22 ], !dbg !746
    #dbg_value(i32 %37, !744, !DIExpression(), !746)
  %38 = add nuw i32 %23, 1, !dbg !785
    #dbg_value(i32 %38, !745, !DIExpression(), !746)
  %39 = load i32, ptr %15, align 4, !dbg !761
  %40 = load i32, ptr %1, align 4, !dbg !764
  %41 = sub i32 %39, %40, !dbg !765
  %42 = icmp ult i32 %38, %41, !dbg !786
  br i1 %42, label %22, label %43, !dbg !787, !llvm.loop !788

43:                                               ; preds = %29, %36, %14, %3
  ret void, !dbg !791
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_SetUv(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !792 {
    #dbg_value(ptr %0, !797, !DIExpression(), !804)
    #dbg_value(ptr %1, !798, !DIExpression(), !804)
    #dbg_value(ptr %2, !799, !DIExpression(), !804)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !805
  %5 = load i32, ptr %1, align 4, !dbg !806
  %6 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %4, i32 %5, !dbg !807
    #dbg_value(ptr addrspace(271) %6, !800, !DIExpression(), !804)
  %7 = load i32, ptr %2, align 4, !dbg !808
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 100, !dbg !809
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !810
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !811
  %10 = load i32, ptr %9, align 4, !dbg !812
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 104, !dbg !813
  store i32 %10, ptr addrspace(271) %11, align 4, !dbg !814
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !815
  %13 = load i32, ptr %12, align 4, !dbg !816
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 108, !dbg !817
  store i32 %13, ptr addrspace(271) %14, align 4, !dbg !818
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !819
  %16 = load i32, ptr %15, align 4, !dbg !820
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112, !dbg !821
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !822
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !823
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !824
  %20 = or i32 %19, 4, !dbg !825
  store i32 %20, ptr addrspace(271) %18, align 4, !dbg !826
  %21 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !827
  %22 = load i32, ptr %21, align 4, !dbg !828
    #dbg_value(i32 %22, !802, !DIExpression(), !804)
  %23 = icmp eq i32 %22, 0, !dbg !829
  br i1 %23, label %60, label %24, !dbg !831

24:                                               ; preds = %3
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !803, !DIExpression(), !804)
    #dbg_value(i32 %22, !802, !DIExpression(), !804)
  %26 = load i32, ptr %25, align 4, !dbg !832
  %27 = load i32, ptr %1, align 4, !dbg !835
  %28 = sub i32 %26, %27, !dbg !836
  %29 = icmp ugt i32 %28, 1, !dbg !837
  br i1 %29, label %30, label %60, !dbg !838

30:                                               ; preds = %24
  %31 = addrspacecast ptr addrspace(271) %6 to ptr
  br label %32, !dbg !838

32:                                               ; preds = %30, %53
  %33 = phi i32 [ 1, %30 ], [ %55, %53 ]
  %34 = phi i32 [ %22, %30 ], [ %54, %53 ]
    #dbg_value(i32 %33, !803, !DIExpression(), !804)
    #dbg_value(i32 %34, !802, !DIExpression(), !804)
  %35 = getelementptr inbounds nuw %struct.FlashDClip, ptr addrspace(271) %6, i32 %33, !dbg !839
    #dbg_value(ptr addrspace(271) %35, !801, !DIExpression(), !804)
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !841
  %37 = tail call i32 @strcmp(ptr noundef %36, ptr noundef %31) #5, !dbg !843
  %38 = icmp eq i32 %37, 0, !dbg !844
  br i1 %38, label %39, label %53, !dbg !845

39:                                               ; preds = %32
  %40 = load i32, ptr %2, align 4, !dbg !846
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 100, !dbg !848
  store i32 %40, ptr addrspace(271) %41, align 4, !dbg !849
  %42 = load i32, ptr %9, align 4, !dbg !850
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 104, !dbg !851
  store i32 %42, ptr addrspace(271) %43, align 4, !dbg !852
  %44 = load i32, ptr %12, align 4, !dbg !853
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 108, !dbg !854
  store i32 %44, ptr addrspace(271) %45, align 4, !dbg !855
  %46 = load i32, ptr %15, align 4, !dbg !856
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 112, !dbg !857
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !858
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 72, !dbg !859
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !860
  %50 = or i32 %49, 4, !dbg !861
  store i32 %50, ptr addrspace(271) %48, align 4, !dbg !862
  %51 = add nsw i32 %34, -1, !dbg !863
    #dbg_value(i32 %51, !802, !DIExpression(), !804)
  %52 = icmp eq i32 %51, 0, !dbg !864
  br i1 %52, label %60, label %53, !dbg !866

53:                                               ; preds = %32, %39
  %54 = phi i32 [ %51, %39 ], [ %34, %32 ], !dbg !804
    #dbg_value(i32 %54, !802, !DIExpression(), !804)
  %55 = add nuw i32 %33, 1, !dbg !867
    #dbg_value(i32 %55, !803, !DIExpression(), !804)
  %56 = load i32, ptr %25, align 4, !dbg !832
  %57 = load i32, ptr %1, align 4, !dbg !835
  %58 = sub i32 %56, %57, !dbg !836
  %59 = icmp ult i32 %55, %58, !dbg !868
  br i1 %59, label %32, label %60, !dbg !869, !llvm.loop !870

60:                                               ; preds = %39, %53, %24, %3
  ret void, !dbg !873
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FlashClipList_GetPos(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) initializes((0, 4)) %2, ptr noundef captures(none) initializes((0, 4)) %3) local_unnamed_addr #2 !dbg !874 {
    #dbg_value(ptr %0, !879, !DIExpression(), !884)
    #dbg_value(ptr %1, !880, !DIExpression(), !884)
    #dbg_value(ptr %2, !881, !DIExpression(), !884)
    #dbg_value(ptr %3, !882, !DIExpression(), !884)
  %5 = load ptr addrspace(271), ptr %0, align 4, !dbg !885
  %6 = load i32, ptr %1, align 4, !dbg !886
  %7 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %5, i32 %6, !dbg !887
    #dbg_value(ptr addrspace(271) %7, !883, !DIExpression(), !884)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 128, !dbg !888
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !889
  %10 = fptosi float %9 to i32, !dbg !890
  store i32 %10, ptr %2, align 4, !dbg !891
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 140, !dbg !892
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !893
  %13 = fptosi float %12 to i32, !dbg !894
  store i32 %13, ptr %3, align 4, !dbg !895
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 72, !dbg !896
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !896
  %16 = and i32 %15, 2, !dbg !898
  %17 = icmp eq i32 %16, 0, !dbg !899
  br i1 %17, label %29, label %18, !dbg !900

18:                                               ; preds = %4
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 76, !dbg !901
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !901
  %21 = fptosi float %20 to i32, !dbg !903
  %22 = load i32, ptr %2, align 4, !dbg !904
  %23 = add nsw i32 %22, %21, !dbg !905
  store i32 %23, ptr %2, align 4, !dbg !906
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 80, !dbg !907
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !907
  %26 = fptosi float %25 to i32, !dbg !908
  %27 = load i32, ptr %3, align 4, !dbg !909
  %28 = add nsw i32 %27, %26, !dbg !910
  store i32 %28, ptr %3, align 4, !dbg !911
  br label %29, !dbg !912

29:                                               ; preds = %18, %4
  ret void, !dbg !913
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local float @FlashClipList_GetAlpha(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #3 !dbg !914 {
    #dbg_value(ptr %0, !918, !DIExpression(), !923)
    #dbg_value(ptr %1, !919, !DIExpression(), !923)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !924
  %4 = load i32, ptr %1, align 4, !dbg !925
  %5 = getelementptr inbounds %struct.FlashDClip, ptr addrspace(271) %3, i32 %4, !dbg !926
    #dbg_value(ptr addrspace(271) %5, !920, !DIExpression(), !923)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 168, !dbg !927
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !927
  %8 = fmul float %7, 1.280000e+02, !dbg !928
  %9 = fptosi float %8 to i32, !dbg !929
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 178, !dbg !930
  %11 = load i16, ptr addrspace(271) %10, align 2, !dbg !930
  %12 = sext i16 %11 to i32, !dbg !931
  %13 = add nsw i32 %9, %12, !dbg !932
    #dbg_value(i32 %13, !921, !DIExpression(), !923)
  %14 = tail call i32 @llvm.smax.i32(i32 %13, i32 0), !dbg !933
  %15 = tail call i32 @llvm.umin.i32(i32 %14, i32 255), !dbg !933
  %16 = uitofp nneg i32 %15 to float, !dbg !934
    #dbg_value(float %16, !922, !DIExpression(), !923)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !935
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !935
  %19 = and i32 %18, 8, !dbg !937
  %20 = icmp eq i32 %19, 0, !dbg !938
  br i1 %20, label %25, label %21, !dbg !939

21:                                               ; preds = %2
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 84, !dbg !940
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !940
  %24 = fmul float %23, %16, !dbg !942
    #dbg_value(float poison, !922, !DIExpression(), !923)
  br label %25, !dbg !943

25:                                               ; preds = %2, %21
  %26 = phi float [ %24, %21 ], [ %16, %2 ]
  %27 = fmul float %26, 7.812500e-03, !dbg !944
    #dbg_value(float %27, !922, !DIExpression(), !923)
  ret float %27, !dbg !945
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!6, !7, !8, !9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/sys/gfxm_d.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !{i32 7, !"Dwarf Version", i32 4}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 2}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"uwtable", i32 2}
!11 = !{i32 1, !"MaxTLSAlign", i32 65536}
!12 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!13 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!14 = distinct !DISubprogram(name: "FlashClipList_GotoLabel", scope: !15, file: !15, line: 17, type: !16, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !112, keyInstructions: true)
!15 = !DIFile(filename: "src/sys/gfxm_d.c", directory: "/src")
!16 = !DISubroutineType(types: !17)
!17 = !{null, !18, !105, !111}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashDClipList", file: !20, line: 81, baseType: !21)
!20 = !DIFile(filename: "include/sys/gfxm_d.h", directory: "/src")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashDClipList", file: !20, line: 78, size: 64, elements: !22)
!22 = !{!23, !102}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !21, file: !20, line: 79, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashDClip", file: !20, line: 76, baseType: !26)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashDClip", file: !20, line: 49, size: 1824, elements: !27)
!27 = !{!28, !33, !34, !35, !38, !39, !40, !41, !42, !43, !51, !52, !58, !59, !60, !61, !65, !66, !70, !73, !74, !75, !76, !77, !78, !79}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !26, file: !20, line: 50, baseType: !29, size: 544)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 544, elements: !31)
!30 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!31 = !{!32}
!32 = !DISubrange(count: 68)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !26, file: !20, line: 51, baseType: !3, size: 32, offset: 544)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "ovFlags", scope: !26, file: !20, line: 52, baseType: !3, size: 32, offset: 576)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "ovX", scope: !26, file: !20, line: 53, baseType: !36, size: 32, offset: 608)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !37)
!37 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "ovY", scope: !26, file: !20, line: 54, baseType: !36, size: 32, offset: 640)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "ovAlpha", scope: !26, file: !20, line: 55, baseType: !36, size: 32, offset: 672)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "ovScaleX", scope: !26, file: !20, line: 56, baseType: !36, size: 32, offset: 704)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "ovScaleY", scope: !26, file: !20, line: 57, baseType: !36, size: 32, offset: 736)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "ovColor", scope: !26, file: !20, line: 58, baseType: !36, size: 32, offset: 768)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "ovUv", scope: !26, file: !20, line: 59, baseType: !44, size: 128, offset: 800)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashDUv", file: !20, line: 35, baseType: !45)
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashDUv", file: !20, line: 30, size: 128, elements: !46)
!46 = !{!47, !48, !49, !50}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !45, file: !20, line: 31, baseType: !3, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !45, file: !20, line: 32, baseType: !3, size: 32, offset: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !45, file: !20, line: 33, baseType: !3, size: 32, offset: 64)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !45, file: !20, line: 34, baseType: !3, size: 32, offset: 96)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "ovTex", scope: !26, file: !20, line: 60, baseType: !3, size: 32, offset: 928)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !26, file: !20, line: 61, baseType: !53, size: 64, offset: 960)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 64, elements: !56)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !55)
!55 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!56 = !{!57}
!57 = !DISubrange(count: 8)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !26, file: !20, line: 62, baseType: !36, size: 32, offset: 1024)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !26, file: !20, line: 63, baseType: !53, size: 64, offset: 1056)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !26, file: !20, line: 64, baseType: !36, size: 32, offset: 1120)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !26, file: !20, line: 65, baseType: !62, size: 192, offset: 1152)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 192, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 24)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "alphaMul", scope: !26, file: !20, line: 66, baseType: !36, size: 32, offset: 1344)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unkAC", scope: !26, file: !20, line: 67, baseType: !67, size: 48, offset: 1376)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 48, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 6)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "alphaAdd", scope: !26, file: !20, line: 68, baseType: !71, size: 16, offset: 1424)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !4, line: 15, baseType: !72)
!72 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "preDraw", scope: !26, file: !20, line: 69, baseType: !3, size: 32, offset: 1440)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "postDraw", scope: !26, file: !20, line: 70, baseType: !3, size: 32, offset: 1472)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "preArg", scope: !26, file: !20, line: 71, baseType: !3, size: 32, offset: 1504)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "postArg", scope: !26, file: !20, line: 72, baseType: !3, size: 32, offset: 1536)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "drawOver", scope: !26, file: !20, line: 73, baseType: !3, size: 32, offset: 1568)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "overArg", scope: !26, file: !20, line: 74, baseType: !3, size: 32, offset: 1600)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "tl", scope: !26, file: !20, line: 75, baseType: !80, size: 192, offset: 1632)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashDTl", file: !20, line: 25, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashDTl", file: !20, line: 20, size: 192, elements: !82)
!82 = !{!83, !93, !97, !98}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !81, file: !20, line: 21, baseType: !84, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashDMovie", file: !20, line: 17, baseType: !86)
!86 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashDMovie", file: !20, line: 14, size: 192, elements: !87)
!87 = !{!88, !92}
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk00", scope: !86, file: !20, line: 15, baseType: !89, size: 160)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 160, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 20)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !86, file: !20, line: 16, baseType: !3, size: 32, offset: 160)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk04", scope: !81, file: !20, line: 22, baseType: !94, size: 136, offset: 32)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 136, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 17)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !81, file: !20, line: 23, baseType: !54, size: 8, offset: 168)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk16", scope: !81, file: !20, line: 24, baseType: !99, size: 16, offset: 176)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 16, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 2)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !21, file: !20, line: 80, baseType: !103, size: 32, offset: 32)
!103 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !104)
!104 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashDRef", file: !20, line: 87, baseType: !107)
!107 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashDRef", file: !20, line: 84, size: 64, elements: !108)
!108 = !{!109, !110}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !107, file: !20, line: 85, baseType: !3, size: 32)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !107, file: !20, line: 86, baseType: !3, size: 32, offset: 32)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!112 = !{!113, !114, !115, !116, !117, !118, !119}
!113 = !DILocalVariable(name: "list", arg: 1, scope: !14, file: !15, line: 17, type: !18)
!114 = !DILocalVariable(name: "ref", arg: 2, scope: !14, file: !15, line: 17, type: !105)
!115 = !DILocalVariable(name: "label", arg: 3, scope: !14, file: !15, line: 17, type: !111)
!116 = !DILocalVariable(name: "clip", scope: !14, file: !15, line: 18, type: !24)
!117 = !DILocalVariable(name: "p", scope: !14, file: !15, line: 19, type: !24)
!118 = !DILocalVariable(name: "n", scope: !14, file: !15, line: 20, type: !3)
!119 = !DILocalVariable(name: "i", scope: !14, file: !15, line: 21, type: !103)
!120 = !DILocation(line: 0, scope: !14)
!121 = !DILocation(line: 18, column: 47, scope: !14)
!122 = !DILocation(line: 18, column: 58, scope: !14)
!123 = !DILocation(line: 18, column: 41, scope: !14, atomGroup: 1, atomRank: 2)
!124 = !DILocation(line: 23, column: 30, scope: !14)
!125 = !DILocation(line: 23, column: 23, scope: !14)
!126 = !DILocation(line: 23, column: 5, scope: !14)
!127 = !DILocation(line: 24, column: 18, scope: !128)
!128 = distinct !DILexicalBlock(scope: !14, file: !15, line: 24, column: 9)
!129 = !DILocation(line: 24, column: 24, scope: !128)
!130 = !DILocation(line: 24, column: 24, scope: !128, atomGroup: 2, atomRank: 2)
!131 = !DILocation(line: 24, column: 24, scope: !128, atomGroup: 2, atomRank: 1)
!132 = !DILocation(line: 25, column: 19, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !15, line: 25, column: 13)
!134 = distinct !DILexicalBlock(scope: !128, file: !15, line: 24, column: 32)
!135 = !DILocation(line: 0, scope: !133)
!136 = !DILocation(line: 31, column: 14, scope: !14)
!137 = !DILocation(line: 31, column: 14, scope: !14, atomGroup: 4, atomRank: 2)
!138 = !DILocation(line: 32, column: 11, scope: !139, atomGroup: 5, atomRank: 2)
!139 = distinct !DILexicalBlock(scope: !14, file: !15, line: 32, column: 9)
!140 = !DILocation(line: 32, column: 11, scope: !139, atomGroup: 5, atomRank: 1)
!141 = !DILocation(line: 33, column: 31, scope: !142)
!142 = distinct !DILexicalBlock(scope: !143, file: !15, line: 33, column: 9)
!143 = distinct !DILexicalBlock(scope: !139, file: !15, line: 32, column: 17)
!144 = !DILocation(line: 33, column: 44, scope: !142)
!145 = !DILocation(line: 33, column: 37, scope: !142)
!146 = !DILocation(line: 33, column: 23, scope: !142, atomGroup: 27, atomRank: 1)
!147 = !DILocation(line: 33, column: 9, scope: !143, atomGroup: 28, atomRank: 1)
!148 = !DILocation(line: 34, column: 18, scope: !149, atomGroup: 9, atomRank: 2)
!149 = distinct !DILexicalBlock(scope: !142, file: !15, line: 33, column: 56)
!150 = !DILocation(line: 35, column: 24, scope: !151)
!151 = distinct !DILexicalBlock(scope: !149, file: !15, line: 35, column: 17)
!152 = !DILocation(line: 35, column: 17, scope: !151)
!153 = !DILocation(line: 35, column: 45, scope: !151, atomGroup: 10, atomRank: 2)
!154 = !DILocation(line: 35, column: 45, scope: !151, atomGroup: 10, atomRank: 1)
!155 = !DILocation(line: 36, column: 39, scope: !156)
!156 = distinct !DILexicalBlock(scope: !151, file: !15, line: 35, column: 51)
!157 = !DILocation(line: 36, column: 35, scope: !156)
!158 = !DILocation(line: 36, column: 17, scope: !156)
!159 = !DILocation(line: 37, column: 27, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !15, line: 37, column: 21)
!161 = !DILocation(line: 37, column: 33, scope: !160)
!162 = !DILocation(line: 37, column: 33, scope: !160, atomGroup: 11, atomRank: 2)
!163 = !DILocation(line: 37, column: 33, scope: !160, atomGroup: 11, atomRank: 1)
!164 = !DILocation(line: 38, column: 28, scope: !165)
!165 = distinct !DILexicalBlock(scope: !166, file: !15, line: 38, column: 25)
!166 = distinct !DILexicalBlock(scope: !160, file: !15, line: 37, column: 41)
!167 = !DILocation(line: 0, scope: !165)
!168 = !DILocation(line: 44, column: 18, scope: !156, atomGroup: 13, atomRank: 2)
!169 = !DILocation(line: 45, column: 23, scope: !170, atomGroup: 14, atomRank: 2)
!170 = distinct !DILexicalBlock(scope: !156, file: !15, line: 45, column: 21)
!171 = !DILocation(line: 45, column: 23, scope: !170, atomGroup: 14, atomRank: 1)
!172 = !DILocation(line: 33, column: 52, scope: !142, atomGroup: 16, atomRank: 2)
!173 = !DILocation(line: 33, column: 23, scope: !142, atomGroup: 7, atomRank: 1)
!174 = !DILocation(line: 33, column: 9, scope: !143, atomGroup: 8, atomRank: 1)
!175 = distinct !{!175, !176, !177}
!176 = !DILocation(line: 33, column: 9, scope: !143)
!177 = !DILocation(line: 49, column: 9, scope: !143)
!178 = !DILocation(line: 51, column: 1, scope: !14, atomGroup: 18, atomRank: 1)
!179 = !DISubprogram(name: "FlashTl_GotoLabel", scope: !15, file: !15, line: 12, type: !180, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!180 = !DISubroutineType(types: !181)
!181 = !{null, !182, !111, !3}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64)
!183 = !DISubprogram(name: "FlashTl_Advance", scope: !15, file: !15, line: 13, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!184 = !DISubroutineType(types: !185)
!185 = !{null, !182, !3, !3, !3}
!186 = !DISubprogram(name: "strcmp", scope: !15, file: !15, line: 11, type: !187, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!187 = !DISubroutineType(types: !188)
!188 = !{!5, !189, !189}
!189 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !190, size: 64)
!190 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !30)
!191 = distinct !DISubprogram(name: "FlashClipList_SetPreDraw", scope: !15, file: !15, line: 54, type: !192, scopeLine: 54, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !194, keyInstructions: true)
!192 = !DISubroutineType(types: !193)
!193 = !{null, !18, !105, !3, !3}
!194 = !{!195, !196, !197, !198, !199, !200, !201}
!195 = !DILocalVariable(name: "list", arg: 1, scope: !191, file: !15, line: 54, type: !18)
!196 = !DILocalVariable(name: "ref", arg: 2, scope: !191, file: !15, line: 54, type: !105)
!197 = !DILocalVariable(name: "fn", arg: 3, scope: !191, file: !15, line: 54, type: !3)
!198 = !DILocalVariable(name: "arg", arg: 4, scope: !191, file: !15, line: 54, type: !3)
!199 = !DILocalVariable(name: "clip", scope: !191, file: !15, line: 55, type: !24)
!200 = !DILocalVariable(name: "n", scope: !191, file: !15, line: 56, type: !3)
!201 = !DILocalVariable(name: "i", scope: !191, file: !15, line: 57, type: !103)
!202 = !DILocation(line: 0, scope: !191)
!203 = !DILocation(line: 55, column: 47, scope: !191)
!204 = !DILocation(line: 55, column: 58, scope: !191)
!205 = !DILocation(line: 55, column: 41, scope: !191, atomGroup: 1, atomRank: 2)
!206 = !DILocation(line: 59, column: 11, scope: !191)
!207 = !DILocation(line: 59, column: 19, scope: !191, atomGroup: 2, atomRank: 1)
!208 = !DILocation(line: 60, column: 11, scope: !191)
!209 = !DILocation(line: 60, column: 18, scope: !191, atomGroup: 3, atomRank: 1)
!210 = !DILocation(line: 61, column: 14, scope: !191)
!211 = !DILocation(line: 61, column: 14, scope: !191, atomGroup: 4, atomRank: 2)
!212 = !DILocation(line: 62, column: 11, scope: !213, atomGroup: 5, atomRank: 2)
!213 = distinct !DILexicalBlock(scope: !191, file: !15, line: 62, column: 9)
!214 = !DILocation(line: 62, column: 11, scope: !213, atomGroup: 5, atomRank: 1)
!215 = !DILocation(line: 63, column: 31, scope: !216)
!216 = distinct !DILexicalBlock(scope: !217, file: !15, line: 63, column: 9)
!217 = distinct !DILexicalBlock(scope: !213, file: !15, line: 62, column: 17)
!218 = !DILocation(line: 63, column: 44, scope: !216)
!219 = !DILocation(line: 63, column: 37, scope: !216)
!220 = !DILocation(line: 63, column: 23, scope: !216, atomGroup: 29, atomRank: 1)
!221 = !DILocation(line: 63, column: 9, scope: !217, atomGroup: 30, atomRank: 1)
!222 = !DILocation(line: 64, column: 24, scope: !223)
!223 = distinct !DILexicalBlock(scope: !224, file: !15, line: 64, column: 17)
!224 = distinct !DILexicalBlock(scope: !216, file: !15, line: 63, column: 56)
!225 = !DILocation(line: 64, column: 17, scope: !223)
!226 = !DILocation(line: 64, column: 50, scope: !223, atomGroup: 9, atomRank: 2)
!227 = !DILocation(line: 64, column: 50, scope: !223, atomGroup: 9, atomRank: 1)
!228 = !DILocation(line: 65, column: 25, scope: !229)
!229 = distinct !DILexicalBlock(scope: !223, file: !15, line: 64, column: 56)
!230 = !DILocation(line: 65, column: 33, scope: !229, atomGroup: 10, atomRank: 1)
!231 = !DILocation(line: 66, column: 25, scope: !229)
!232 = !DILocation(line: 66, column: 32, scope: !229, atomGroup: 11, atomRank: 1)
!233 = !DILocation(line: 67, column: 18, scope: !229, atomGroup: 12, atomRank: 2)
!234 = !DILocation(line: 68, column: 23, scope: !235, atomGroup: 13, atomRank: 2)
!235 = distinct !DILexicalBlock(scope: !229, file: !15, line: 68, column: 21)
!236 = !DILocation(line: 68, column: 23, scope: !235, atomGroup: 13, atomRank: 1)
!237 = !DILocation(line: 63, column: 52, scope: !216, atomGroup: 15, atomRank: 2)
!238 = !DILocation(line: 63, column: 23, scope: !216, atomGroup: 7, atomRank: 1)
!239 = !DILocation(line: 63, column: 9, scope: !217, atomGroup: 8, atomRank: 1)
!240 = distinct !{!240, !241, !242}
!241 = !DILocation(line: 63, column: 9, scope: !217)
!242 = !DILocation(line: 72, column: 9, scope: !217)
!243 = !DILocation(line: 74, column: 1, scope: !191, atomGroup: 17, atomRank: 1)
!244 = distinct !DISubprogram(name: "FlashClipList_SetPostDraw", scope: !15, file: !15, line: 77, type: !192, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !245, keyInstructions: true)
!245 = !{!246, !247, !248, !249, !250, !251, !252}
!246 = !DILocalVariable(name: "list", arg: 1, scope: !244, file: !15, line: 77, type: !18)
!247 = !DILocalVariable(name: "ref", arg: 2, scope: !244, file: !15, line: 77, type: !105)
!248 = !DILocalVariable(name: "fn", arg: 3, scope: !244, file: !15, line: 77, type: !3)
!249 = !DILocalVariable(name: "arg", arg: 4, scope: !244, file: !15, line: 77, type: !3)
!250 = !DILocalVariable(name: "clip", scope: !244, file: !15, line: 78, type: !24)
!251 = !DILocalVariable(name: "n", scope: !244, file: !15, line: 79, type: !3)
!252 = !DILocalVariable(name: "i", scope: !244, file: !15, line: 80, type: !103)
!253 = !DILocation(line: 0, scope: !244)
!254 = !DILocation(line: 78, column: 47, scope: !244)
!255 = !DILocation(line: 78, column: 58, scope: !244)
!256 = !DILocation(line: 78, column: 41, scope: !244, atomGroup: 1, atomRank: 2)
!257 = !DILocation(line: 82, column: 11, scope: !244)
!258 = !DILocation(line: 82, column: 20, scope: !244, atomGroup: 2, atomRank: 1)
!259 = !DILocation(line: 83, column: 11, scope: !244)
!260 = !DILocation(line: 83, column: 19, scope: !244, atomGroup: 3, atomRank: 1)
!261 = !DILocation(line: 84, column: 14, scope: !244)
!262 = !DILocation(line: 84, column: 14, scope: !244, atomGroup: 4, atomRank: 2)
!263 = !DILocation(line: 85, column: 11, scope: !264, atomGroup: 5, atomRank: 2)
!264 = distinct !DILexicalBlock(scope: !244, file: !15, line: 85, column: 9)
!265 = !DILocation(line: 85, column: 11, scope: !264, atomGroup: 5, atomRank: 1)
!266 = !DILocation(line: 86, column: 31, scope: !267)
!267 = distinct !DILexicalBlock(scope: !268, file: !15, line: 86, column: 9)
!268 = distinct !DILexicalBlock(scope: !264, file: !15, line: 85, column: 17)
!269 = !DILocation(line: 86, column: 44, scope: !267)
!270 = !DILocation(line: 86, column: 37, scope: !267)
!271 = !DILocation(line: 86, column: 23, scope: !267, atomGroup: 31, atomRank: 1)
!272 = !DILocation(line: 86, column: 9, scope: !268, atomGroup: 32, atomRank: 1)
!273 = !DILocation(line: 87, column: 24, scope: !274)
!274 = distinct !DILexicalBlock(scope: !275, file: !15, line: 87, column: 17)
!275 = distinct !DILexicalBlock(scope: !267, file: !15, line: 86, column: 56)
!276 = !DILocation(line: 87, column: 17, scope: !274)
!277 = !DILocation(line: 87, column: 50, scope: !274, atomGroup: 9, atomRank: 2)
!278 = !DILocation(line: 87, column: 50, scope: !274, atomGroup: 9, atomRank: 1)
!279 = !DILocation(line: 88, column: 25, scope: !280)
!280 = distinct !DILexicalBlock(scope: !274, file: !15, line: 87, column: 56)
!281 = !DILocation(line: 88, column: 34, scope: !280, atomGroup: 10, atomRank: 1)
!282 = !DILocation(line: 89, column: 25, scope: !280)
!283 = !DILocation(line: 89, column: 33, scope: !280, atomGroup: 11, atomRank: 1)
!284 = !DILocation(line: 90, column: 18, scope: !280, atomGroup: 12, atomRank: 2)
!285 = !DILocation(line: 91, column: 23, scope: !286, atomGroup: 13, atomRank: 2)
!286 = distinct !DILexicalBlock(scope: !280, file: !15, line: 91, column: 21)
!287 = !DILocation(line: 91, column: 23, scope: !286, atomGroup: 13, atomRank: 1)
!288 = !DILocation(line: 86, column: 52, scope: !267, atomGroup: 15, atomRank: 2)
!289 = !DILocation(line: 86, column: 23, scope: !267, atomGroup: 7, atomRank: 1)
!290 = !DILocation(line: 86, column: 9, scope: !268, atomGroup: 8, atomRank: 1)
!291 = distinct !{!291, !292, !293}
!292 = !DILocation(line: 86, column: 9, scope: !268)
!293 = !DILocation(line: 95, column: 9, scope: !268)
!294 = !DILocation(line: 97, column: 1, scope: !244, atomGroup: 17, atomRank: 1)
!295 = distinct !DISubprogram(name: "FlashClipList_SetDrawOver", scope: !15, file: !15, line: 100, type: !192, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !296, keyInstructions: true)
!296 = !{!297, !298, !299, !300, !301, !302, !303}
!297 = !DILocalVariable(name: "list", arg: 1, scope: !295, file: !15, line: 100, type: !18)
!298 = !DILocalVariable(name: "ref", arg: 2, scope: !295, file: !15, line: 100, type: !105)
!299 = !DILocalVariable(name: "fn", arg: 3, scope: !295, file: !15, line: 100, type: !3)
!300 = !DILocalVariable(name: "arg", arg: 4, scope: !295, file: !15, line: 100, type: !3)
!301 = !DILocalVariable(name: "clip", scope: !295, file: !15, line: 101, type: !24)
!302 = !DILocalVariable(name: "n", scope: !295, file: !15, line: 102, type: !3)
!303 = !DILocalVariable(name: "i", scope: !295, file: !15, line: 103, type: !103)
!304 = !DILocation(line: 0, scope: !295)
!305 = !DILocation(line: 101, column: 47, scope: !295)
!306 = !DILocation(line: 101, column: 58, scope: !295)
!307 = !DILocation(line: 101, column: 41, scope: !295, atomGroup: 1, atomRank: 2)
!308 = !DILocation(line: 105, column: 11, scope: !295)
!309 = !DILocation(line: 105, column: 20, scope: !295, atomGroup: 2, atomRank: 1)
!310 = !DILocation(line: 106, column: 11, scope: !295)
!311 = !DILocation(line: 106, column: 19, scope: !295, atomGroup: 3, atomRank: 1)
!312 = !DILocation(line: 107, column: 14, scope: !295)
!313 = !DILocation(line: 107, column: 14, scope: !295, atomGroup: 4, atomRank: 2)
!314 = !DILocation(line: 108, column: 11, scope: !315, atomGroup: 5, atomRank: 2)
!315 = distinct !DILexicalBlock(scope: !295, file: !15, line: 108, column: 9)
!316 = !DILocation(line: 108, column: 11, scope: !315, atomGroup: 5, atomRank: 1)
!317 = !DILocation(line: 109, column: 31, scope: !318)
!318 = distinct !DILexicalBlock(scope: !319, file: !15, line: 109, column: 9)
!319 = distinct !DILexicalBlock(scope: !315, file: !15, line: 108, column: 17)
!320 = !DILocation(line: 109, column: 44, scope: !318)
!321 = !DILocation(line: 109, column: 37, scope: !318)
!322 = !DILocation(line: 109, column: 23, scope: !318, atomGroup: 33, atomRank: 1)
!323 = !DILocation(line: 109, column: 9, scope: !319, atomGroup: 34, atomRank: 1)
!324 = !DILocation(line: 110, column: 24, scope: !325)
!325 = distinct !DILexicalBlock(scope: !326, file: !15, line: 110, column: 17)
!326 = distinct !DILexicalBlock(scope: !318, file: !15, line: 109, column: 56)
!327 = !DILocation(line: 110, column: 17, scope: !325)
!328 = !DILocation(line: 110, column: 50, scope: !325, atomGroup: 9, atomRank: 2)
!329 = !DILocation(line: 110, column: 50, scope: !325, atomGroup: 9, atomRank: 1)
!330 = !DILocation(line: 111, column: 25, scope: !331)
!331 = distinct !DILexicalBlock(scope: !325, file: !15, line: 110, column: 56)
!332 = !DILocation(line: 111, column: 34, scope: !331, atomGroup: 10, atomRank: 1)
!333 = !DILocation(line: 112, column: 25, scope: !331)
!334 = !DILocation(line: 112, column: 33, scope: !331, atomGroup: 11, atomRank: 1)
!335 = !DILocation(line: 113, column: 18, scope: !331, atomGroup: 12, atomRank: 2)
!336 = !DILocation(line: 114, column: 23, scope: !337, atomGroup: 13, atomRank: 2)
!337 = distinct !DILexicalBlock(scope: !331, file: !15, line: 114, column: 21)
!338 = !DILocation(line: 114, column: 23, scope: !337, atomGroup: 13, atomRank: 1)
!339 = !DILocation(line: 109, column: 52, scope: !318, atomGroup: 15, atomRank: 2)
!340 = !DILocation(line: 109, column: 23, scope: !318, atomGroup: 7, atomRank: 1)
!341 = !DILocation(line: 109, column: 9, scope: !319, atomGroup: 8, atomRank: 1)
!342 = distinct !{!342, !343, !344}
!343 = !DILocation(line: 109, column: 9, scope: !319)
!344 = !DILocation(line: 118, column: 9, scope: !319)
!345 = !DILocation(line: 120, column: 1, scope: !295, atomGroup: 17, atomRank: 1)
!346 = distinct !DISubprogram(name: "FlashClipList_SetFlags", scope: !15, file: !15, line: 123, type: !347, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !349, keyInstructions: true)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !18, !105, !3, !54}
!349 = !{!350, !351, !352, !353, !354, !355, !356}
!350 = !DILocalVariable(name: "list", arg: 1, scope: !346, file: !15, line: 123, type: !18)
!351 = !DILocalVariable(name: "ref", arg: 2, scope: !346, file: !15, line: 123, type: !105)
!352 = !DILocalVariable(name: "mask", arg: 3, scope: !346, file: !15, line: 123, type: !3)
!353 = !DILocalVariable(name: "on", arg: 4, scope: !346, file: !15, line: 123, type: !54)
!354 = !DILocalVariable(name: "clip", scope: !346, file: !15, line: 124, type: !24)
!355 = !DILocalVariable(name: "n", scope: !346, file: !15, line: 125, type: !3)
!356 = !DILocalVariable(name: "i", scope: !346, file: !15, line: 126, type: !103)
!357 = !DILocation(line: 0, scope: !346)
!358 = !DILocation(line: 124, column: 47, scope: !346)
!359 = !DILocation(line: 124, column: 58, scope: !346)
!360 = !DILocation(line: 124, column: 41, scope: !346, atomGroup: 1, atomRank: 2)
!361 = !DILocation(line: 128, column: 9, scope: !362, atomGroup: 2, atomRank: 2)
!362 = distinct !DILexicalBlock(scope: !346, file: !15, line: 128, column: 9)
!363 = !DILocation(line: 128, column: 9, scope: !362, atomGroup: 2, atomRank: 1)
!364 = !DILocation(line: 129, column: 15, scope: !365)
!365 = distinct !DILexicalBlock(scope: !362, file: !15, line: 128, column: 13)
!366 = !DILocation(line: 129, column: 21, scope: !365)
!367 = !DILocation(line: 129, column: 21, scope: !365, atomGroup: 3, atomRank: 2)
!368 = !DILocation(line: 129, column: 21, scope: !365, atomGroup: 3, atomRank: 1)
!369 = !DILocation(line: 130, column: 5, scope: !365)
!370 = !DILocation(line: 131, column: 24, scope: !371)
!371 = distinct !DILexicalBlock(scope: !362, file: !15, line: 130, column: 12)
!372 = !DILocation(line: 131, column: 15, scope: !371)
!373 = !DILocation(line: 131, column: 21, scope: !371)
!374 = !DILocation(line: 131, column: 21, scope: !371, atomGroup: 4, atomRank: 2)
!375 = !DILocation(line: 131, column: 21, scope: !371, atomGroup: 4, atomRank: 1)
!376 = !DILocation(line: 133, column: 14, scope: !346)
!377 = !DILocation(line: 133, column: 14, scope: !346, atomGroup: 5, atomRank: 2)
!378 = !DILocation(line: 134, column: 11, scope: !379, atomGroup: 6, atomRank: 2)
!379 = distinct !DILexicalBlock(scope: !346, file: !15, line: 134, column: 9)
!380 = !DILocation(line: 134, column: 11, scope: !379, atomGroup: 6, atomRank: 1)
!381 = !DILocation(line: 135, column: 31, scope: !382)
!382 = distinct !DILexicalBlock(scope: !383, file: !15, line: 135, column: 9)
!383 = distinct !DILexicalBlock(scope: !379, file: !15, line: 134, column: 17)
!384 = !DILocation(line: 135, column: 44, scope: !382)
!385 = !DILocation(line: 135, column: 37, scope: !382)
!386 = !DILocation(line: 135, column: 23, scope: !382, atomGroup: 35, atomRank: 1)
!387 = !DILocation(line: 135, column: 9, scope: !383, atomGroup: 36, atomRank: 1)
!388 = !DILocation(line: 136, column: 24, scope: !389)
!389 = distinct !DILexicalBlock(scope: !390, file: !15, line: 136, column: 17)
!390 = distinct !DILexicalBlock(scope: !382, file: !15, line: 135, column: 56)
!391 = !DILocation(line: 136, column: 17, scope: !389)
!392 = !DILocation(line: 136, column: 50, scope: !389, atomGroup: 10, atomRank: 2)
!393 = !DILocation(line: 136, column: 50, scope: !389, atomGroup: 10, atomRank: 1)
!394 = !DILocation(line: 0, scope: !395)
!395 = distinct !DILexicalBlock(scope: !396, file: !15, line: 137, column: 21)
!396 = distinct !DILexicalBlock(scope: !389, file: !15, line: 136, column: 56)
!397 = !DILocation(line: 137, column: 21, scope: !395, atomGroup: 11, atomRank: 1)
!398 = !DILocation(line: 142, column: 18, scope: !396, atomGroup: 14, atomRank: 2)
!399 = !DILocation(line: 143, column: 23, scope: !400, atomGroup: 15, atomRank: 2)
!400 = distinct !DILexicalBlock(scope: !396, file: !15, line: 143, column: 21)
!401 = !DILocation(line: 143, column: 23, scope: !400, atomGroup: 15, atomRank: 1)
!402 = !DILocation(line: 135, column: 52, scope: !382, atomGroup: 17, atomRank: 2)
!403 = !DILocation(line: 135, column: 23, scope: !382, atomGroup: 8, atomRank: 1)
!404 = !DILocation(line: 135, column: 9, scope: !383, atomGroup: 9, atomRank: 1)
!405 = distinct !{!405, !406, !407}
!406 = !DILocation(line: 135, column: 9, scope: !383)
!407 = !DILocation(line: 147, column: 9, scope: !383)
!408 = !DILocation(line: 149, column: 1, scope: !346, atomGroup: 19, atomRank: 1)
!409 = distinct !DISubprogram(name: "FlashClipList_SetOverride", scope: !15, file: !15, line: 152, type: !347, scopeLine: 152, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !410, keyInstructions: true)
!410 = !{!411, !412, !413, !414, !415, !416, !417}
!411 = !DILocalVariable(name: "list", arg: 1, scope: !409, file: !15, line: 152, type: !18)
!412 = !DILocalVariable(name: "ref", arg: 2, scope: !409, file: !15, line: 152, type: !105)
!413 = !DILocalVariable(name: "mask", arg: 3, scope: !409, file: !15, line: 152, type: !3)
!414 = !DILocalVariable(name: "on", arg: 4, scope: !409, file: !15, line: 152, type: !54)
!415 = !DILocalVariable(name: "clip", scope: !409, file: !15, line: 153, type: !24)
!416 = !DILocalVariable(name: "n", scope: !409, file: !15, line: 154, type: !3)
!417 = !DILocalVariable(name: "i", scope: !409, file: !15, line: 155, type: !103)
!418 = !DILocation(line: 0, scope: !409)
!419 = !DILocation(line: 153, column: 47, scope: !409)
!420 = !DILocation(line: 153, column: 58, scope: !409)
!421 = !DILocation(line: 153, column: 41, scope: !409, atomGroup: 1, atomRank: 2)
!422 = !DILocation(line: 157, column: 9, scope: !423, atomGroup: 2, atomRank: 2)
!423 = distinct !DILexicalBlock(scope: !409, file: !15, line: 157, column: 9)
!424 = !DILocation(line: 157, column: 9, scope: !423, atomGroup: 2, atomRank: 1)
!425 = !DILocation(line: 158, column: 15, scope: !426)
!426 = distinct !DILexicalBlock(scope: !423, file: !15, line: 157, column: 13)
!427 = !DILocation(line: 158, column: 23, scope: !426)
!428 = !DILocation(line: 158, column: 23, scope: !426, atomGroup: 3, atomRank: 2)
!429 = !DILocation(line: 158, column: 23, scope: !426, atomGroup: 3, atomRank: 1)
!430 = !DILocation(line: 159, column: 5, scope: !426)
!431 = !DILocation(line: 160, column: 26, scope: !432)
!432 = distinct !DILexicalBlock(scope: !423, file: !15, line: 159, column: 12)
!433 = !DILocation(line: 160, column: 15, scope: !432)
!434 = !DILocation(line: 160, column: 23, scope: !432)
!435 = !DILocation(line: 160, column: 23, scope: !432, atomGroup: 4, atomRank: 2)
!436 = !DILocation(line: 160, column: 23, scope: !432, atomGroup: 4, atomRank: 1)
!437 = !DILocation(line: 162, column: 14, scope: !409)
!438 = !DILocation(line: 162, column: 14, scope: !409, atomGroup: 5, atomRank: 2)
!439 = !DILocation(line: 163, column: 11, scope: !440, atomGroup: 6, atomRank: 2)
!440 = distinct !DILexicalBlock(scope: !409, file: !15, line: 163, column: 9)
!441 = !DILocation(line: 163, column: 11, scope: !440, atomGroup: 6, atomRank: 1)
!442 = !DILocation(line: 164, column: 31, scope: !443)
!443 = distinct !DILexicalBlock(scope: !444, file: !15, line: 164, column: 9)
!444 = distinct !DILexicalBlock(scope: !440, file: !15, line: 163, column: 17)
!445 = !DILocation(line: 164, column: 44, scope: !443)
!446 = !DILocation(line: 164, column: 37, scope: !443)
!447 = !DILocation(line: 164, column: 23, scope: !443, atomGroup: 37, atomRank: 1)
!448 = !DILocation(line: 164, column: 9, scope: !444, atomGroup: 38, atomRank: 1)
!449 = !DILocation(line: 165, column: 24, scope: !450)
!450 = distinct !DILexicalBlock(scope: !451, file: !15, line: 165, column: 17)
!451 = distinct !DILexicalBlock(scope: !443, file: !15, line: 164, column: 56)
!452 = !DILocation(line: 165, column: 17, scope: !450)
!453 = !DILocation(line: 165, column: 50, scope: !450, atomGroup: 10, atomRank: 2)
!454 = !DILocation(line: 165, column: 50, scope: !450, atomGroup: 10, atomRank: 1)
!455 = !DILocation(line: 0, scope: !456)
!456 = distinct !DILexicalBlock(scope: !457, file: !15, line: 166, column: 21)
!457 = distinct !DILexicalBlock(scope: !450, file: !15, line: 165, column: 56)
!458 = !DILocation(line: 166, column: 21, scope: !456, atomGroup: 11, atomRank: 1)
!459 = !DILocation(line: 171, column: 18, scope: !457, atomGroup: 14, atomRank: 2)
!460 = !DILocation(line: 172, column: 23, scope: !461, atomGroup: 15, atomRank: 2)
!461 = distinct !DILexicalBlock(scope: !457, file: !15, line: 172, column: 21)
!462 = !DILocation(line: 172, column: 23, scope: !461, atomGroup: 15, atomRank: 1)
!463 = !DILocation(line: 164, column: 52, scope: !443, atomGroup: 17, atomRank: 2)
!464 = !DILocation(line: 164, column: 23, scope: !443, atomGroup: 8, atomRank: 1)
!465 = !DILocation(line: 164, column: 9, scope: !444, atomGroup: 9, atomRank: 1)
!466 = distinct !{!466, !467, !468}
!467 = !DILocation(line: 164, column: 9, scope: !444)
!468 = !DILocation(line: 176, column: 9, scope: !444)
!469 = !DILocation(line: 178, column: 1, scope: !409, atomGroup: 19, atomRank: 1)
!470 = distinct !DISubprogram(name: "FlashClipList_SetOffset", scope: !15, file: !15, line: 181, type: !192, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !471, keyInstructions: true)
!471 = !{!472, !473, !474, !475, !476, !477, !478, !479, !480}
!472 = !DILocalVariable(name: "list", arg: 1, scope: !470, file: !15, line: 181, type: !18)
!473 = !DILocalVariable(name: "ref", arg: 2, scope: !470, file: !15, line: 181, type: !105)
!474 = !DILocalVariable(name: "x", arg: 3, scope: !470, file: !15, line: 181, type: !3)
!475 = !DILocalVariable(name: "y", arg: 4, scope: !470, file: !15, line: 181, type: !3)
!476 = !DILocalVariable(name: "clip", scope: !470, file: !15, line: 182, type: !24)
!477 = !DILocalVariable(name: "n", scope: !470, file: !15, line: 183, type: !3)
!478 = !DILocalVariable(name: "i", scope: !470, file: !15, line: 184, type: !103)
!479 = !DILocalVariable(name: "fx", scope: !470, file: !15, line: 185, type: !36)
!480 = !DILocalVariable(name: "fy", scope: !470, file: !15, line: 186, type: !36)
!481 = !DILocation(line: 0, scope: !470)
!482 = !DILocation(line: 182, column: 47, scope: !470)
!483 = !DILocation(line: 182, column: 58, scope: !470)
!484 = !DILocation(line: 182, column: 41, scope: !470, atomGroup: 1, atomRank: 2)
!485 = !DILocation(line: 185, column: 14, scope: !470, atomGroup: 2, atomRank: 2)
!486 = !DILocation(line: 186, column: 14, scope: !470, atomGroup: 3, atomRank: 2)
!487 = !DILocation(line: 188, column: 11, scope: !470)
!488 = !DILocation(line: 188, column: 15, scope: !470, atomGroup: 4, atomRank: 1)
!489 = !DILocation(line: 189, column: 11, scope: !470)
!490 = !DILocation(line: 189, column: 15, scope: !470, atomGroup: 5, atomRank: 1)
!491 = !DILocation(line: 190, column: 11, scope: !470)
!492 = !DILocation(line: 190, column: 19, scope: !470)
!493 = !DILocation(line: 190, column: 19, scope: !470, atomGroup: 6, atomRank: 2)
!494 = !DILocation(line: 190, column: 19, scope: !470, atomGroup: 6, atomRank: 1)
!495 = !DILocation(line: 191, column: 14, scope: !470)
!496 = !DILocation(line: 191, column: 14, scope: !470, atomGroup: 7, atomRank: 2)
!497 = !DILocation(line: 192, column: 11, scope: !498, atomGroup: 8, atomRank: 2)
!498 = distinct !DILexicalBlock(scope: !470, file: !15, line: 192, column: 9)
!499 = !DILocation(line: 192, column: 11, scope: !498, atomGroup: 8, atomRank: 1)
!500 = !DILocation(line: 193, column: 31, scope: !501)
!501 = distinct !DILexicalBlock(scope: !502, file: !15, line: 193, column: 9)
!502 = distinct !DILexicalBlock(scope: !498, file: !15, line: 192, column: 17)
!503 = !DILocation(line: 193, column: 44, scope: !501)
!504 = !DILocation(line: 193, column: 37, scope: !501)
!505 = !DILocation(line: 193, column: 23, scope: !501, atomGroup: 39, atomRank: 1)
!506 = !DILocation(line: 193, column: 9, scope: !502, atomGroup: 40, atomRank: 1)
!507 = !DILocation(line: 194, column: 24, scope: !508)
!508 = distinct !DILexicalBlock(scope: !509, file: !15, line: 194, column: 17)
!509 = distinct !DILexicalBlock(scope: !501, file: !15, line: 193, column: 56)
!510 = !DILocation(line: 194, column: 17, scope: !508)
!511 = !DILocation(line: 194, column: 50, scope: !508, atomGroup: 12, atomRank: 2)
!512 = !DILocation(line: 194, column: 50, scope: !508, atomGroup: 12, atomRank: 1)
!513 = !DILocation(line: 195, column: 25, scope: !514)
!514 = distinct !DILexicalBlock(scope: !508, file: !15, line: 194, column: 56)
!515 = !DILocation(line: 195, column: 29, scope: !514, atomGroup: 13, atomRank: 1)
!516 = !DILocation(line: 196, column: 25, scope: !514)
!517 = !DILocation(line: 196, column: 29, scope: !514, atomGroup: 14, atomRank: 1)
!518 = !DILocation(line: 197, column: 25, scope: !514)
!519 = !DILocation(line: 197, column: 33, scope: !514)
!520 = !DILocation(line: 197, column: 33, scope: !514, atomGroup: 15, atomRank: 2)
!521 = !DILocation(line: 197, column: 33, scope: !514, atomGroup: 15, atomRank: 1)
!522 = !DILocation(line: 198, column: 18, scope: !514, atomGroup: 16, atomRank: 2)
!523 = !DILocation(line: 199, column: 23, scope: !524, atomGroup: 17, atomRank: 2)
!524 = distinct !DILexicalBlock(scope: !514, file: !15, line: 199, column: 21)
!525 = !DILocation(line: 199, column: 23, scope: !524, atomGroup: 17, atomRank: 1)
!526 = !DILocation(line: 193, column: 52, scope: !501, atomGroup: 19, atomRank: 2)
!527 = !DILocation(line: 193, column: 23, scope: !501, atomGroup: 10, atomRank: 1)
!528 = !DILocation(line: 193, column: 9, scope: !502, atomGroup: 11, atomRank: 1)
!529 = distinct !{!529, !530, !531}
!530 = !DILocation(line: 193, column: 9, scope: !502)
!531 = !DILocation(line: 203, column: 9, scope: !502)
!532 = !DILocation(line: 205, column: 1, scope: !470, atomGroup: 21, atomRank: 1)
!533 = distinct !DISubprogram(name: "FlashClipList_SetScale", scope: !15, file: !15, line: 208, type: !534, scopeLine: 208, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !536, keyInstructions: true)
!534 = !DISubroutineType(types: !535)
!535 = !{null, !18, !105, !36, !36}
!536 = !{!537, !538, !539, !540, !541, !542, !543}
!537 = !DILocalVariable(name: "list", arg: 1, scope: !533, file: !15, line: 208, type: !18)
!538 = !DILocalVariable(name: "ref", arg: 2, scope: !533, file: !15, line: 208, type: !105)
!539 = !DILocalVariable(name: "x", arg: 3, scope: !533, file: !15, line: 208, type: !36)
!540 = !DILocalVariable(name: "y", arg: 4, scope: !533, file: !15, line: 208, type: !36)
!541 = !DILocalVariable(name: "clip", scope: !533, file: !15, line: 209, type: !24)
!542 = !DILocalVariable(name: "n", scope: !533, file: !15, line: 210, type: !3)
!543 = !DILocalVariable(name: "i", scope: !533, file: !15, line: 211, type: !103)
!544 = !DILocation(line: 0, scope: !533)
!545 = !DILocation(line: 209, column: 47, scope: !533)
!546 = !DILocation(line: 209, column: 58, scope: !533)
!547 = !DILocation(line: 209, column: 41, scope: !533, atomGroup: 1, atomRank: 2)
!548 = !DILocation(line: 213, column: 11, scope: !533)
!549 = !DILocation(line: 213, column: 20, scope: !533, atomGroup: 2, atomRank: 1)
!550 = !DILocation(line: 214, column: 11, scope: !533)
!551 = !DILocation(line: 214, column: 20, scope: !533, atomGroup: 3, atomRank: 1)
!552 = !DILocation(line: 215, column: 11, scope: !533)
!553 = !DILocation(line: 215, column: 19, scope: !533)
!554 = !DILocation(line: 215, column: 19, scope: !533, atomGroup: 4, atomRank: 2)
!555 = !DILocation(line: 215, column: 19, scope: !533, atomGroup: 4, atomRank: 1)
!556 = !DILocation(line: 216, column: 14, scope: !533)
!557 = !DILocation(line: 216, column: 14, scope: !533, atomGroup: 5, atomRank: 2)
!558 = !DILocation(line: 217, column: 11, scope: !559, atomGroup: 6, atomRank: 2)
!559 = distinct !DILexicalBlock(scope: !533, file: !15, line: 217, column: 9)
!560 = !DILocation(line: 217, column: 11, scope: !559, atomGroup: 6, atomRank: 1)
!561 = !DILocation(line: 218, column: 31, scope: !562)
!562 = distinct !DILexicalBlock(scope: !563, file: !15, line: 218, column: 9)
!563 = distinct !DILexicalBlock(scope: !559, file: !15, line: 217, column: 17)
!564 = !DILocation(line: 218, column: 44, scope: !562)
!565 = !DILocation(line: 218, column: 37, scope: !562)
!566 = !DILocation(line: 218, column: 23, scope: !562, atomGroup: 41, atomRank: 1)
!567 = !DILocation(line: 218, column: 9, scope: !563, atomGroup: 42, atomRank: 1)
!568 = !DILocation(line: 219, column: 24, scope: !569)
!569 = distinct !DILexicalBlock(scope: !570, file: !15, line: 219, column: 17)
!570 = distinct !DILexicalBlock(scope: !562, file: !15, line: 218, column: 56)
!571 = !DILocation(line: 219, column: 17, scope: !569)
!572 = !DILocation(line: 219, column: 50, scope: !569, atomGroup: 10, atomRank: 2)
!573 = !DILocation(line: 219, column: 50, scope: !569, atomGroup: 10, atomRank: 1)
!574 = !DILocation(line: 220, column: 25, scope: !575)
!575 = distinct !DILexicalBlock(scope: !569, file: !15, line: 219, column: 56)
!576 = !DILocation(line: 220, column: 34, scope: !575, atomGroup: 11, atomRank: 1)
!577 = !DILocation(line: 221, column: 25, scope: !575)
!578 = !DILocation(line: 221, column: 34, scope: !575, atomGroup: 12, atomRank: 1)
!579 = !DILocation(line: 222, column: 25, scope: !575)
!580 = !DILocation(line: 222, column: 33, scope: !575)
!581 = !DILocation(line: 222, column: 33, scope: !575, atomGroup: 13, atomRank: 2)
!582 = !DILocation(line: 222, column: 33, scope: !575, atomGroup: 13, atomRank: 1)
!583 = !DILocation(line: 223, column: 18, scope: !575, atomGroup: 14, atomRank: 2)
!584 = !DILocation(line: 224, column: 23, scope: !585, atomGroup: 15, atomRank: 2)
!585 = distinct !DILexicalBlock(scope: !575, file: !15, line: 224, column: 21)
!586 = !DILocation(line: 224, column: 23, scope: !585, atomGroup: 15, atomRank: 1)
!587 = !DILocation(line: 218, column: 52, scope: !562, atomGroup: 17, atomRank: 2)
!588 = !DILocation(line: 218, column: 23, scope: !562, atomGroup: 8, atomRank: 1)
!589 = !DILocation(line: 218, column: 9, scope: !563, atomGroup: 9, atomRank: 1)
!590 = distinct !{!590, !591, !592}
!591 = !DILocation(line: 218, column: 9, scope: !563)
!592 = !DILocation(line: 228, column: 9, scope: !563)
!593 = !DILocation(line: 230, column: 1, scope: !533, atomGroup: 19, atomRank: 1)
!594 = distinct !DISubprogram(name: "FlashClipList_SetAlpha", scope: !15, file: !15, line: 233, type: !595, scopeLine: 233, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !597, keyInstructions: true)
!595 = !DISubroutineType(types: !596)
!596 = !{null, !18, !105, !36}
!597 = !{!598, !599, !600, !601, !602, !603, !604}
!598 = !DILocalVariable(name: "list", arg: 1, scope: !594, file: !15, line: 233, type: !18)
!599 = !DILocalVariable(name: "ref", arg: 2, scope: !594, file: !15, line: 233, type: !105)
!600 = !DILocalVariable(name: "alpha", arg: 3, scope: !594, file: !15, line: 233, type: !36)
!601 = !DILocalVariable(name: "clip", scope: !594, file: !15, line: 234, type: !24)
!602 = !DILocalVariable(name: "p", scope: !594, file: !15, line: 235, type: !24)
!603 = !DILocalVariable(name: "n", scope: !594, file: !15, line: 236, type: !3)
!604 = !DILocalVariable(name: "i", scope: !594, file: !15, line: 237, type: !103)
!605 = !DILocation(line: 0, scope: !594)
!606 = !DILocation(line: 234, column: 47, scope: !594)
!607 = !DILocation(line: 234, column: 58, scope: !594)
!608 = !DILocation(line: 234, column: 41, scope: !594, atomGroup: 1, atomRank: 2)
!609 = !DILocation(line: 239, column: 15, scope: !610, atomGroup: 2, atomRank: 2)
!610 = distinct !DILexicalBlock(scope: !594, file: !15, line: 239, column: 9)
!611 = !DILocation(line: 239, column: 15, scope: !610, atomGroup: 2, atomRank: 1)
!612 = !DILocation(line: 240, column: 15, scope: !613)
!613 = distinct !DILexicalBlock(scope: !610, file: !15, line: 239, column: 32)
!614 = !DILocation(line: 240, column: 23, scope: !613, atomGroup: 3, atomRank: 1)
!615 = !DILocation(line: 241, column: 5, scope: !613)
!616 = !DILocation(line: 241, column: 22, scope: !617, atomGroup: 4, atomRank: 2)
!617 = distinct !DILexicalBlock(scope: !610, file: !15, line: 241, column: 16)
!618 = !DILocation(line: 0, scope: !617)
!619 = !DILocation(line: 241, column: 22, scope: !617, atomGroup: 4, atomRank: 1)
!620 = !DILocation(line: 242, column: 23, scope: !621, atomGroup: 5, atomRank: 1)
!621 = distinct !DILexicalBlock(scope: !617, file: !15, line: 241, column: 32)
!622 = !DILocation(line: 243, column: 5, scope: !621)
!623 = !DILocation(line: 244, column: 23, scope: !624, atomGroup: 6, atomRank: 1)
!624 = distinct !DILexicalBlock(scope: !617, file: !15, line: 243, column: 12)
!625 = !DILocation(line: 246, column: 11, scope: !594)
!626 = !DILocation(line: 246, column: 19, scope: !594)
!627 = !DILocation(line: 246, column: 19, scope: !594, atomGroup: 7, atomRank: 2)
!628 = !DILocation(line: 246, column: 19, scope: !594, atomGroup: 7, atomRank: 1)
!629 = !DILocation(line: 247, column: 14, scope: !594)
!630 = !DILocation(line: 247, column: 14, scope: !594, atomGroup: 8, atomRank: 2)
!631 = !DILocation(line: 248, column: 11, scope: !632, atomGroup: 9, atomRank: 2)
!632 = distinct !DILexicalBlock(scope: !594, file: !15, line: 248, column: 9)
!633 = !DILocation(line: 248, column: 11, scope: !632, atomGroup: 9, atomRank: 1)
!634 = !DILocation(line: 249, column: 31, scope: !635)
!635 = distinct !DILexicalBlock(scope: !636, file: !15, line: 249, column: 9)
!636 = distinct !DILexicalBlock(scope: !632, file: !15, line: 248, column: 17)
!637 = !DILocation(line: 249, column: 44, scope: !635)
!638 = !DILocation(line: 249, column: 37, scope: !635)
!639 = !DILocation(line: 249, column: 23, scope: !635, atomGroup: 43, atomRank: 1)
!640 = !DILocation(line: 249, column: 9, scope: !636, atomGroup: 44, atomRank: 1)
!641 = !DILocation(line: 250, column: 18, scope: !642, atomGroup: 13, atomRank: 2)
!642 = distinct !DILexicalBlock(scope: !635, file: !15, line: 249, column: 56)
!643 = !DILocation(line: 251, column: 24, scope: !644)
!644 = distinct !DILexicalBlock(scope: !642, file: !15, line: 251, column: 17)
!645 = !DILocation(line: 251, column: 17, scope: !644)
!646 = !DILocation(line: 251, column: 45, scope: !644, atomGroup: 14, atomRank: 2)
!647 = !DILocation(line: 251, column: 45, scope: !644, atomGroup: 14, atomRank: 1)
!648 = !DILocation(line: 0, scope: !649)
!649 = distinct !DILexicalBlock(scope: !650, file: !15, line: 252, column: 21)
!650 = distinct !DILexicalBlock(scope: !644, file: !15, line: 251, column: 51)
!651 = !DILocation(line: 259, column: 20, scope: !650)
!652 = !DILocation(line: 259, column: 28, scope: !650)
!653 = !DILocation(line: 259, column: 28, scope: !650, atomGroup: 20, atomRank: 2)
!654 = !DILocation(line: 259, column: 28, scope: !650, atomGroup: 20, atomRank: 1)
!655 = !DILocation(line: 260, column: 18, scope: !650, atomGroup: 21, atomRank: 2)
!656 = !DILocation(line: 261, column: 23, scope: !657, atomGroup: 22, atomRank: 2)
!657 = distinct !DILexicalBlock(scope: !650, file: !15, line: 261, column: 21)
!658 = !DILocation(line: 261, column: 23, scope: !657, atomGroup: 22, atomRank: 1)
!659 = !DILocation(line: 249, column: 52, scope: !635, atomGroup: 24, atomRank: 2)
!660 = !DILocation(line: 249, column: 23, scope: !635, atomGroup: 11, atomRank: 1)
!661 = !DILocation(line: 249, column: 9, scope: !636, atomGroup: 12, atomRank: 1)
!662 = distinct !{!662, !663, !664}
!663 = !DILocation(line: 249, column: 9, scope: !636)
!664 = !DILocation(line: 265, column: 9, scope: !636)
!665 = !DILocation(line: 267, column: 1, scope: !594, atomGroup: 26, atomRank: 1)
!666 = distinct !DISubprogram(name: "FlashClipList_SetColor", scope: !15, file: !15, line: 270, type: !595, scopeLine: 270, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !667, keyInstructions: true)
!667 = !{!668, !669, !670, !671, !672, !673, !674}
!668 = !DILocalVariable(name: "list", arg: 1, scope: !666, file: !15, line: 270, type: !18)
!669 = !DILocalVariable(name: "ref", arg: 2, scope: !666, file: !15, line: 270, type: !105)
!670 = !DILocalVariable(name: "color", arg: 3, scope: !666, file: !15, line: 270, type: !36)
!671 = !DILocalVariable(name: "clip", scope: !666, file: !15, line: 271, type: !24)
!672 = !DILocalVariable(name: "p", scope: !666, file: !15, line: 272, type: !24)
!673 = !DILocalVariable(name: "n", scope: !666, file: !15, line: 273, type: !3)
!674 = !DILocalVariable(name: "i", scope: !666, file: !15, line: 274, type: !103)
!675 = !DILocation(line: 0, scope: !666)
!676 = !DILocation(line: 271, column: 47, scope: !666)
!677 = !DILocation(line: 271, column: 58, scope: !666)
!678 = !DILocation(line: 271, column: 41, scope: !666, atomGroup: 1, atomRank: 2)
!679 = !DILocation(line: 276, column: 15, scope: !680, atomGroup: 2, atomRank: 2)
!680 = distinct !DILexicalBlock(scope: !666, file: !15, line: 276, column: 9)
!681 = !DILocation(line: 276, column: 15, scope: !680, atomGroup: 2, atomRank: 1)
!682 = !DILocation(line: 277, column: 15, scope: !683)
!683 = distinct !DILexicalBlock(scope: !680, file: !15, line: 276, column: 32)
!684 = !DILocation(line: 277, column: 23, scope: !683, atomGroup: 3, atomRank: 1)
!685 = !DILocation(line: 278, column: 5, scope: !683)
!686 = !DILocation(line: 278, column: 22, scope: !687, atomGroup: 4, atomRank: 2)
!687 = distinct !DILexicalBlock(scope: !680, file: !15, line: 278, column: 16)
!688 = !DILocation(line: 0, scope: !687)
!689 = !DILocation(line: 278, column: 22, scope: !687, atomGroup: 4, atomRank: 1)
!690 = !DILocation(line: 279, column: 23, scope: !691, atomGroup: 5, atomRank: 1)
!691 = distinct !DILexicalBlock(scope: !687, file: !15, line: 278, column: 32)
!692 = !DILocation(line: 280, column: 5, scope: !691)
!693 = !DILocation(line: 281, column: 23, scope: !694, atomGroup: 6, atomRank: 1)
!694 = distinct !DILexicalBlock(scope: !687, file: !15, line: 280, column: 12)
!695 = !DILocation(line: 283, column: 11, scope: !666)
!696 = !DILocation(line: 283, column: 19, scope: !666)
!697 = !DILocation(line: 283, column: 19, scope: !666, atomGroup: 7, atomRank: 2)
!698 = !DILocation(line: 283, column: 19, scope: !666, atomGroup: 7, atomRank: 1)
!699 = !DILocation(line: 284, column: 14, scope: !666)
!700 = !DILocation(line: 284, column: 14, scope: !666, atomGroup: 8, atomRank: 2)
!701 = !DILocation(line: 285, column: 11, scope: !702, atomGroup: 9, atomRank: 2)
!702 = distinct !DILexicalBlock(scope: !666, file: !15, line: 285, column: 9)
!703 = !DILocation(line: 285, column: 11, scope: !702, atomGroup: 9, atomRank: 1)
!704 = !DILocation(line: 286, column: 31, scope: !705)
!705 = distinct !DILexicalBlock(scope: !706, file: !15, line: 286, column: 9)
!706 = distinct !DILexicalBlock(scope: !702, file: !15, line: 285, column: 17)
!707 = !DILocation(line: 286, column: 44, scope: !705)
!708 = !DILocation(line: 286, column: 37, scope: !705)
!709 = !DILocation(line: 286, column: 23, scope: !705, atomGroup: 45, atomRank: 1)
!710 = !DILocation(line: 286, column: 9, scope: !706, atomGroup: 46, atomRank: 1)
!711 = !DILocation(line: 287, column: 18, scope: !712, atomGroup: 13, atomRank: 2)
!712 = distinct !DILexicalBlock(scope: !705, file: !15, line: 286, column: 56)
!713 = !DILocation(line: 288, column: 24, scope: !714)
!714 = distinct !DILexicalBlock(scope: !712, file: !15, line: 288, column: 17)
!715 = !DILocation(line: 288, column: 17, scope: !714)
!716 = !DILocation(line: 288, column: 45, scope: !714, atomGroup: 14, atomRank: 2)
!717 = !DILocation(line: 288, column: 45, scope: !714, atomGroup: 14, atomRank: 1)
!718 = !DILocation(line: 0, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !15, line: 289, column: 21)
!720 = distinct !DILexicalBlock(scope: !714, file: !15, line: 288, column: 51)
!721 = !DILocation(line: 296, column: 20, scope: !720)
!722 = !DILocation(line: 296, column: 28, scope: !720)
!723 = !DILocation(line: 296, column: 28, scope: !720, atomGroup: 20, atomRank: 2)
!724 = !DILocation(line: 296, column: 28, scope: !720, atomGroup: 20, atomRank: 1)
!725 = !DILocation(line: 297, column: 18, scope: !720, atomGroup: 21, atomRank: 2)
!726 = !DILocation(line: 298, column: 23, scope: !727, atomGroup: 22, atomRank: 2)
!727 = distinct !DILexicalBlock(scope: !720, file: !15, line: 298, column: 21)
!728 = !DILocation(line: 298, column: 23, scope: !727, atomGroup: 22, atomRank: 1)
!729 = !DILocation(line: 286, column: 52, scope: !705, atomGroup: 24, atomRank: 2)
!730 = !DILocation(line: 286, column: 23, scope: !705, atomGroup: 11, atomRank: 1)
!731 = !DILocation(line: 286, column: 9, scope: !706, atomGroup: 12, atomRank: 1)
!732 = distinct !{!732, !733, !734}
!733 = !DILocation(line: 286, column: 9, scope: !706)
!734 = !DILocation(line: 302, column: 9, scope: !706)
!735 = !DILocation(line: 304, column: 1, scope: !666, atomGroup: 26, atomRank: 1)
!736 = distinct !DISubprogram(name: "FlashClipList_SetTex", scope: !15, file: !15, line: 307, type: !737, scopeLine: 307, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !739, keyInstructions: true)
!737 = !DISubroutineType(types: !738)
!738 = !{null, !18, !105, !3}
!739 = !{!740, !741, !742, !743, !744, !745}
!740 = !DILocalVariable(name: "list", arg: 1, scope: !736, file: !15, line: 307, type: !18)
!741 = !DILocalVariable(name: "ref", arg: 2, scope: !736, file: !15, line: 307, type: !105)
!742 = !DILocalVariable(name: "user", arg: 3, scope: !736, file: !15, line: 307, type: !3)
!743 = !DILocalVariable(name: "clip", scope: !736, file: !15, line: 308, type: !24)
!744 = !DILocalVariable(name: "n", scope: !736, file: !15, line: 309, type: !3)
!745 = !DILocalVariable(name: "i", scope: !736, file: !15, line: 310, type: !103)
!746 = !DILocation(line: 0, scope: !736)
!747 = !DILocation(line: 308, column: 47, scope: !736)
!748 = !DILocation(line: 308, column: 58, scope: !736)
!749 = !DILocation(line: 308, column: 41, scope: !736, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 312, column: 11, scope: !736)
!751 = !DILocation(line: 312, column: 17, scope: !736, atomGroup: 2, atomRank: 1)
!752 = !DILocation(line: 313, column: 11, scope: !736)
!753 = !DILocation(line: 313, column: 19, scope: !736)
!754 = !DILocation(line: 313, column: 19, scope: !736, atomGroup: 3, atomRank: 2)
!755 = !DILocation(line: 313, column: 19, scope: !736, atomGroup: 3, atomRank: 1)
!756 = !DILocation(line: 314, column: 14, scope: !736)
!757 = !DILocation(line: 314, column: 14, scope: !736, atomGroup: 4, atomRank: 2)
!758 = !DILocation(line: 315, column: 11, scope: !759, atomGroup: 5, atomRank: 2)
!759 = distinct !DILexicalBlock(scope: !736, file: !15, line: 315, column: 9)
!760 = !DILocation(line: 315, column: 11, scope: !759, atomGroup: 5, atomRank: 1)
!761 = !DILocation(line: 316, column: 31, scope: !762)
!762 = distinct !DILexicalBlock(scope: !763, file: !15, line: 316, column: 9)
!763 = distinct !DILexicalBlock(scope: !759, file: !15, line: 315, column: 17)
!764 = !DILocation(line: 316, column: 44, scope: !762)
!765 = !DILocation(line: 316, column: 37, scope: !762)
!766 = !DILocation(line: 316, column: 23, scope: !762, atomGroup: 47, atomRank: 1)
!767 = !DILocation(line: 316, column: 9, scope: !763, atomGroup: 48, atomRank: 1)
!768 = !DILocation(line: 317, column: 24, scope: !769)
!769 = distinct !DILexicalBlock(scope: !770, file: !15, line: 317, column: 17)
!770 = distinct !DILexicalBlock(scope: !762, file: !15, line: 316, column: 56)
!771 = !DILocation(line: 317, column: 17, scope: !769)
!772 = !DILocation(line: 317, column: 50, scope: !769, atomGroup: 9, atomRank: 2)
!773 = !DILocation(line: 317, column: 50, scope: !769, atomGroup: 9, atomRank: 1)
!774 = !DILocation(line: 318, column: 25, scope: !775)
!775 = distinct !DILexicalBlock(scope: !769, file: !15, line: 317, column: 56)
!776 = !DILocation(line: 318, column: 31, scope: !775, atomGroup: 10, atomRank: 1)
!777 = !DILocation(line: 319, column: 25, scope: !775)
!778 = !DILocation(line: 319, column: 33, scope: !775)
!779 = !DILocation(line: 319, column: 33, scope: !775, atomGroup: 11, atomRank: 2)
!780 = !DILocation(line: 319, column: 33, scope: !775, atomGroup: 11, atomRank: 1)
!781 = !DILocation(line: 320, column: 18, scope: !775, atomGroup: 12, atomRank: 2)
!782 = !DILocation(line: 321, column: 23, scope: !783, atomGroup: 13, atomRank: 2)
!783 = distinct !DILexicalBlock(scope: !775, file: !15, line: 321, column: 21)
!784 = !DILocation(line: 321, column: 23, scope: !783, atomGroup: 13, atomRank: 1)
!785 = !DILocation(line: 316, column: 52, scope: !762, atomGroup: 15, atomRank: 2)
!786 = !DILocation(line: 316, column: 23, scope: !762, atomGroup: 7, atomRank: 1)
!787 = !DILocation(line: 316, column: 9, scope: !763, atomGroup: 8, atomRank: 1)
!788 = distinct !{!788, !789, !790}
!789 = !DILocation(line: 316, column: 9, scope: !763)
!790 = !DILocation(line: 325, column: 9, scope: !763)
!791 = !DILocation(line: 327, column: 1, scope: !736, atomGroup: 17, atomRank: 1)
!792 = distinct !DISubprogram(name: "FlashClipList_SetUv", scope: !15, file: !15, line: 330, type: !793, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !796, keyInstructions: true)
!793 = !DISubroutineType(types: !794)
!794 = !{null, !18, !105, !795}
!795 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!796 = !{!797, !798, !799, !800, !801, !802, !803}
!797 = !DILocalVariable(name: "list", arg: 1, scope: !792, file: !15, line: 330, type: !18)
!798 = !DILocalVariable(name: "ref", arg: 2, scope: !792, file: !15, line: 330, type: !105)
!799 = !DILocalVariable(name: "uv", arg: 3, scope: !792, file: !15, line: 330, type: !795)
!800 = !DILocalVariable(name: "clip", scope: !792, file: !15, line: 331, type: !24)
!801 = !DILocalVariable(name: "p", scope: !792, file: !15, line: 332, type: !24)
!802 = !DILocalVariable(name: "n", scope: !792, file: !15, line: 333, type: !3)
!803 = !DILocalVariable(name: "i", scope: !792, file: !15, line: 334, type: !103)
!804 = !DILocation(line: 0, scope: !792)
!805 = !DILocation(line: 331, column: 47, scope: !792)
!806 = !DILocation(line: 331, column: 58, scope: !792)
!807 = !DILocation(line: 331, column: 41, scope: !792, atomGroup: 1, atomRank: 2)
!808 = !DILocation(line: 336, column: 25, scope: !792, atomGroup: 2, atomRank: 2)
!809 = !DILocation(line: 336, column: 11, scope: !792)
!810 = !DILocation(line: 336, column: 19, scope: !792, atomGroup: 2, atomRank: 1)
!811 = !DILocation(line: 337, column: 25, scope: !792)
!812 = !DILocation(line: 337, column: 25, scope: !792, atomGroup: 3, atomRank: 2)
!813 = !DILocation(line: 337, column: 16, scope: !792)
!814 = !DILocation(line: 337, column: 19, scope: !792, atomGroup: 3, atomRank: 1)
!815 = !DILocation(line: 338, column: 25, scope: !792)
!816 = !DILocation(line: 338, column: 25, scope: !792, atomGroup: 4, atomRank: 2)
!817 = !DILocation(line: 338, column: 16, scope: !792)
!818 = !DILocation(line: 338, column: 19, scope: !792, atomGroup: 4, atomRank: 1)
!819 = !DILocation(line: 339, column: 25, scope: !792)
!820 = !DILocation(line: 339, column: 25, scope: !792, atomGroup: 5, atomRank: 2)
!821 = !DILocation(line: 339, column: 16, scope: !792)
!822 = !DILocation(line: 339, column: 19, scope: !792, atomGroup: 5, atomRank: 1)
!823 = !DILocation(line: 340, column: 11, scope: !792)
!824 = !DILocation(line: 340, column: 19, scope: !792)
!825 = !DILocation(line: 340, column: 19, scope: !792, atomGroup: 6, atomRank: 2)
!826 = !DILocation(line: 340, column: 19, scope: !792, atomGroup: 6, atomRank: 1)
!827 = !DILocation(line: 341, column: 14, scope: !792)
!828 = !DILocation(line: 341, column: 14, scope: !792, atomGroup: 7, atomRank: 2)
!829 = !DILocation(line: 342, column: 11, scope: !830, atomGroup: 8, atomRank: 2)
!830 = distinct !DILexicalBlock(scope: !792, file: !15, line: 342, column: 9)
!831 = !DILocation(line: 342, column: 11, scope: !830, atomGroup: 8, atomRank: 1)
!832 = !DILocation(line: 343, column: 31, scope: !833)
!833 = distinct !DILexicalBlock(scope: !834, file: !15, line: 343, column: 9)
!834 = distinct !DILexicalBlock(scope: !830, file: !15, line: 342, column: 17)
!835 = !DILocation(line: 343, column: 44, scope: !833)
!836 = !DILocation(line: 343, column: 37, scope: !833)
!837 = !DILocation(line: 343, column: 23, scope: !833, atomGroup: 49, atomRank: 1)
!838 = !DILocation(line: 343, column: 9, scope: !834, atomGroup: 50, atomRank: 1)
!839 = !DILocation(line: 344, column: 18, scope: !840, atomGroup: 12, atomRank: 2)
!840 = distinct !DILexicalBlock(scope: !833, file: !15, line: 343, column: 56)
!841 = !DILocation(line: 345, column: 24, scope: !842)
!842 = distinct !DILexicalBlock(scope: !840, file: !15, line: 345, column: 17)
!843 = !DILocation(line: 345, column: 17, scope: !842)
!844 = !DILocation(line: 345, column: 45, scope: !842, atomGroup: 13, atomRank: 2)
!845 = !DILocation(line: 345, column: 45, scope: !842, atomGroup: 13, atomRank: 1)
!846 = !DILocation(line: 346, column: 34, scope: !847, atomGroup: 14, atomRank: 2)
!847 = distinct !DILexicalBlock(scope: !842, file: !15, line: 345, column: 51)
!848 = !DILocation(line: 346, column: 20, scope: !847)
!849 = !DILocation(line: 346, column: 28, scope: !847, atomGroup: 14, atomRank: 1)
!850 = !DILocation(line: 347, column: 34, scope: !847, atomGroup: 15, atomRank: 2)
!851 = !DILocation(line: 347, column: 25, scope: !847)
!852 = !DILocation(line: 347, column: 28, scope: !847, atomGroup: 15, atomRank: 1)
!853 = !DILocation(line: 348, column: 34, scope: !847, atomGroup: 16, atomRank: 2)
!854 = !DILocation(line: 348, column: 25, scope: !847)
!855 = !DILocation(line: 348, column: 28, scope: !847, atomGroup: 16, atomRank: 1)
!856 = !DILocation(line: 349, column: 34, scope: !847, atomGroup: 17, atomRank: 2)
!857 = !DILocation(line: 349, column: 25, scope: !847)
!858 = !DILocation(line: 349, column: 28, scope: !847, atomGroup: 17, atomRank: 1)
!859 = !DILocation(line: 350, column: 20, scope: !847)
!860 = !DILocation(line: 350, column: 28, scope: !847)
!861 = !DILocation(line: 350, column: 28, scope: !847, atomGroup: 18, atomRank: 2)
!862 = !DILocation(line: 350, column: 28, scope: !847, atomGroup: 18, atomRank: 1)
!863 = !DILocation(line: 351, column: 18, scope: !847, atomGroup: 19, atomRank: 2)
!864 = !DILocation(line: 352, column: 23, scope: !865, atomGroup: 20, atomRank: 2)
!865 = distinct !DILexicalBlock(scope: !847, file: !15, line: 352, column: 21)
!866 = !DILocation(line: 352, column: 23, scope: !865, atomGroup: 20, atomRank: 1)
!867 = !DILocation(line: 343, column: 52, scope: !833, atomGroup: 22, atomRank: 2)
!868 = !DILocation(line: 343, column: 23, scope: !833, atomGroup: 10, atomRank: 1)
!869 = !DILocation(line: 343, column: 9, scope: !834, atomGroup: 11, atomRank: 1)
!870 = distinct !{!870, !871, !872}
!871 = !DILocation(line: 343, column: 9, scope: !834)
!872 = !DILocation(line: 356, column: 9, scope: !834)
!873 = !DILocation(line: 358, column: 1, scope: !792, atomGroup: 24, atomRank: 1)
!874 = distinct !DISubprogram(name: "FlashClipList_GetPos", scope: !15, file: !15, line: 361, type: !875, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !878, keyInstructions: true)
!875 = !DISubroutineType(types: !876)
!876 = !{null, !18, !105, !877, !877}
!877 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3, size: 64)
!878 = !{!879, !880, !881, !882, !883}
!879 = !DILocalVariable(name: "list", arg: 1, scope: !874, file: !15, line: 361, type: !18)
!880 = !DILocalVariable(name: "ref", arg: 2, scope: !874, file: !15, line: 361, type: !105)
!881 = !DILocalVariable(name: "x", arg: 3, scope: !874, file: !15, line: 361, type: !877)
!882 = !DILocalVariable(name: "y", arg: 4, scope: !874, file: !15, line: 361, type: !877)
!883 = !DILocalVariable(name: "clip", scope: !874, file: !15, line: 362, type: !24)
!884 = !DILocation(line: 0, scope: !874)
!885 = !DILocation(line: 362, column: 47, scope: !874)
!886 = !DILocation(line: 362, column: 58, scope: !874)
!887 = !DILocation(line: 362, column: 41, scope: !874, atomGroup: 1, atomRank: 2)
!888 = !DILocation(line: 364, column: 16, scope: !874)
!889 = !DILocation(line: 364, column: 16, scope: !874, atomGroup: 2, atomRank: 3)
!890 = !DILocation(line: 364, column: 10, scope: !874, atomGroup: 2, atomRank: 2)
!891 = !DILocation(line: 364, column: 8, scope: !874, atomGroup: 2, atomRank: 1)
!892 = !DILocation(line: 365, column: 16, scope: !874)
!893 = !DILocation(line: 365, column: 16, scope: !874, atomGroup: 3, atomRank: 3)
!894 = !DILocation(line: 365, column: 10, scope: !874, atomGroup: 3, atomRank: 2)
!895 = !DILocation(line: 365, column: 8, scope: !874, atomGroup: 3, atomRank: 1)
!896 = !DILocation(line: 366, column: 15, scope: !897)
!897 = distinct !DILexicalBlock(scope: !874, file: !15, line: 366, column: 9)
!898 = !DILocation(line: 366, column: 23, scope: !897)
!899 = !DILocation(line: 366, column: 23, scope: !897, atomGroup: 4, atomRank: 2)
!900 = !DILocation(line: 366, column: 23, scope: !897, atomGroup: 4, atomRank: 1)
!901 = !DILocation(line: 367, column: 26, scope: !902)
!902 = distinct !DILexicalBlock(scope: !897, file: !15, line: 366, column: 31)
!903 = !DILocation(line: 367, column: 15, scope: !902)
!904 = !DILocation(line: 367, column: 12, scope: !902)
!905 = !DILocation(line: 367, column: 12, scope: !902, atomGroup: 5, atomRank: 2)
!906 = !DILocation(line: 367, column: 12, scope: !902, atomGroup: 5, atomRank: 1)
!907 = !DILocation(line: 368, column: 26, scope: !902)
!908 = !DILocation(line: 368, column: 15, scope: !902)
!909 = !DILocation(line: 368, column: 12, scope: !902)
!910 = !DILocation(line: 368, column: 12, scope: !902, atomGroup: 6, atomRank: 2)
!911 = !DILocation(line: 368, column: 12, scope: !902, atomGroup: 6, atomRank: 1)
!912 = !DILocation(line: 369, column: 5, scope: !902)
!913 = !DILocation(line: 370, column: 1, scope: !874, atomGroup: 7, atomRank: 1)
!914 = distinct !DISubprogram(name: "FlashClipList_GetAlpha", scope: !15, file: !15, line: 373, type: !915, scopeLine: 373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !917, keyInstructions: true)
!915 = !DISubroutineType(types: !916)
!916 = !{!36, !18, !105}
!917 = !{!918, !919, !920, !921, !922}
!918 = !DILocalVariable(name: "list", arg: 1, scope: !914, file: !15, line: 373, type: !18)
!919 = !DILocalVariable(name: "ref", arg: 2, scope: !914, file: !15, line: 373, type: !105)
!920 = !DILocalVariable(name: "clip", scope: !914, file: !15, line: 374, type: !24)
!921 = !DILocalVariable(name: "a", scope: !914, file: !15, line: 375, type: !3)
!922 = !DILocalVariable(name: "f", scope: !914, file: !15, line: 376, type: !36)
!923 = !DILocation(line: 0, scope: !914)
!924 = !DILocation(line: 374, column: 47, scope: !914)
!925 = !DILocation(line: 374, column: 58, scope: !914)
!926 = !DILocation(line: 374, column: 41, scope: !914, atomGroup: 1, atomRank: 2)
!927 = !DILocation(line: 375, column: 25, scope: !914)
!928 = !DILocation(line: 375, column: 34, scope: !914)
!929 = !DILocation(line: 375, column: 13, scope: !914)
!930 = !DILocation(line: 375, column: 59, scope: !914)
!931 = !DILocation(line: 375, column: 53, scope: !914)
!932 = !DILocation(line: 375, column: 51, scope: !914, atomGroup: 2, atomRank: 2)
!933 = !DILocation(line: 378, column: 9, scope: !914, atomGroup: 4, atomRank: 1)
!934 = !DILocation(line: 378, column: 9, scope: !914, atomGroup: 3, atomRank: 2)
!935 = !DILocation(line: 379, column: 15, scope: !936)
!936 = distinct !DILexicalBlock(scope: !914, file: !15, line: 379, column: 9)
!937 = !DILocation(line: 379, column: 23, scope: !936)
!938 = !DILocation(line: 379, column: 23, scope: !936, atomGroup: 6, atomRank: 2)
!939 = !DILocation(line: 379, column: 23, scope: !936, atomGroup: 6, atomRank: 1)
!940 = !DILocation(line: 380, column: 23, scope: !941)
!941 = distinct !DILexicalBlock(scope: !936, file: !15, line: 379, column: 31)
!942 = !DILocation(line: 380, column: 15, scope: !941)
!943 = !DILocation(line: 381, column: 5, scope: !941)
!944 = !DILocation(line: 0, scope: !936)
!945 = !DILocation(line: 384, column: 5, scope: !914, atomGroup: 10, atomRank: 1)
