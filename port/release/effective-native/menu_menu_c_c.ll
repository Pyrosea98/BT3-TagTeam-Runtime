; ModuleID = '/src/src/menu/menu_c_c.c'
source_filename = "/src/src/menu/menu_c_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.HistResultReward = type { i32, i32 }
%struct.SaveSlot = type { i32, [3 x i32] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gHistResult = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gProgress = external local_unnamed_addr global i32, align 4
@sPortHistoryOutcome = internal unnamed_addr global i32 0, align 4, !dbg !136
@sPortHistoryZeni = internal global i32 0, align 4, !dbg !138
@gSaveData = external local_unnamed_addr global i32, align 4
@__const.HistResult_IsMenuCleared.count = private unnamed_addr constant [8 x i32] [i32 3, i32 4, i32 7, i32 5, i32 16, i32 5, i32 4, i32 4], align 16
@gMenuArc2 = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [18 x i8] c"mc_result_text_%d\00", align 1, !dbg !102
@.str.1 = private unnamed_addr constant [17 x i8] c"mc_point_text_%d\00", align 1, !dbg !109
@.str.2 = private unnamed_addr constant [16 x i8] c"mc_get_point_%d\00", align 1, !dbg !114
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_total_point_%d\00", align 1, !dbg !119
@.str.4 = private unnamed_addr constant [11 x i8] c"mc_line_%d\00", align 1, !dbg !121
@.str.5 = private unnamed_addr constant [15 x i8] c"mc_battle_text\00", align 1, !dbg !126
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.6 = private unnamed_addr constant [7 x i8] c"fl_out\00", align 1, !dbg !131
@switch.table.HistResult_BuildRewards.8 = private unnamed_addr constant [4 x i32] [i32 4, i32 1, i32 2, i32 3], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @HistResult_SplitEpisode(i32 noundef %0, ptr noundef captures(none) initializes((0, 4)) %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2) local_unnamed_addr #0 !dbg !201 {
    #dbg_value(i32 %0, !206, !DIExpression(), !214)
    #dbg_value(ptr %1, !207, !DIExpression(), !214)
    #dbg_value(ptr %2, !208, !DIExpression(), !214)
  %4 = add i32 %0, -20, !dbg !215
  %5 = icmp ult i32 %4, 4, !dbg !215
  br i1 %5, label %6, label %12, !dbg !215

6:                                                ; preds = %3
  %7 = zext nneg i32 %4 to i64, !dbg !215
  %8 = getelementptr inbounds nuw i32, ptr @switch.table.HistResult_BuildRewards.8, i64 %7, !dbg !215
  %9 = load i32, ptr %8, align 4, !dbg !215
    #dbg_value(i32 %9, !206, !DIExpression(), !214)
  store i32 0, ptr %1, align 4, !dbg !216
  store i32 0, ptr %2, align 4, !dbg !217
    #dbg_value(i64 0, !213, !DIExpression(), !214)
  %10 = load i32, ptr %1, align 4, !dbg !218
    #dbg_value(i32 %9, !206, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !214)
    #dbg_value(i64 1, !213, !DIExpression(), !214)
    #dbg_value(i32 %9, !206, !DIExpression(DW_OP_constu, 7, DW_OP_minus, DW_OP_stack_value), !214)
    #dbg_value(i64 2, !213, !DIExpression(), !214)
    #dbg_value(i32 %9, !206, !DIExpression(DW_OP_constu, 14, DW_OP_minus, DW_OP_stack_value), !214)
    #dbg_value(i64 3, !213, !DIExpression(), !214)
  %11 = add nsw i32 %10, 4, !dbg !221
  store i32 %11, ptr %1, align 4, !dbg !222
    #dbg_value(i32 %9, !206, !DIExpression(), !214)
    #dbg_value(i64 4, !213, !DIExpression(), !214)
  br label %46, !dbg !223

12:                                               ; preds = %3
    #dbg_value(i32 %0, !206, !DIExpression(), !214)
  store i32 0, ptr %1, align 4, !dbg !225
  store i32 0, ptr %2, align 4, !dbg !226
    #dbg_value(i64 0, !213, !DIExpression(), !214)
  %13 = icmp slt i32 %0, 3, !dbg !227
  br i1 %13, label %46, label %14, !dbg !228

14:                                               ; preds = %12
  %15 = load i32, ptr %1, align 4, !dbg !218
  %16 = add nsw i32 %15, 1, !dbg !229
  store i32 %16, ptr %1, align 4, !dbg !230
  %17 = add nsw i32 %0, -3, !dbg !231
    #dbg_value(i32 %17, !206, !DIExpression(), !214)
    #dbg_value(i64 1, !213, !DIExpression(), !214)
  %18 = icmp samesign ult i32 %0, 7, !dbg !232
  br i1 %18, label %46, label %19, !dbg !233

19:                                               ; preds = %14
  %20 = add nsw i32 %15, 2, !dbg !234
  store i32 %20, ptr %1, align 4, !dbg !235
  %21 = add nsw i32 %0, -7, !dbg !236
    #dbg_value(i32 %21, !206, !DIExpression(), !214)
    #dbg_value(i64 2, !213, !DIExpression(), !214)
  %22 = icmp samesign ult i32 %0, 14, !dbg !237
  br i1 %22, label %46, label %23, !dbg !238

23:                                               ; preds = %19
  %24 = add nsw i32 %15, 3, !dbg !239
  store i32 %24, ptr %1, align 4, !dbg !240
  %25 = add nsw i32 %0, -14, !dbg !241
    #dbg_value(i32 %25, !206, !DIExpression(), !214)
    #dbg_value(i64 3, !213, !DIExpression(), !214)
  %26 = icmp samesign ult i32 %0, 19, !dbg !242
  br i1 %26, label %46, label %27, !dbg !243

27:                                               ; preds = %23
  %28 = add nsw i32 %15, 4, !dbg !244
  store i32 %28, ptr %1, align 4, !dbg !245
  %29 = add nsw i32 %0, -19, !dbg !246
    #dbg_value(i32 %29, !206, !DIExpression(), !214)
    #dbg_value(i64 4, !213, !DIExpression(), !214)
  %30 = icmp samesign ult i32 %0, 35, !dbg !247
  br i1 %30, label %46, label %31, !dbg !248

31:                                               ; preds = %27
  %32 = add nsw i32 %15, 5, !dbg !249
  store i32 %32, ptr %1, align 4, !dbg !250
  %33 = add nsw i32 %0, -35, !dbg !251
    #dbg_value(i32 %33, !206, !DIExpression(), !214)
    #dbg_value(i64 5, !213, !DIExpression(), !214)
  %34 = icmp samesign ult i32 %0, 40, !dbg !252
  br i1 %34, label %46, label %35, !dbg !253

35:                                               ; preds = %31
  %36 = add nsw i32 %15, 6, !dbg !254
  store i32 %36, ptr %1, align 4, !dbg !255
  %37 = add nsw i32 %0, -40, !dbg !256
    #dbg_value(i32 %37, !206, !DIExpression(), !214)
    #dbg_value(i64 6, !213, !DIExpression(), !214)
  %38 = icmp samesign ult i32 %0, 44, !dbg !257
  br i1 %38, label %46, label %39, !dbg !258

39:                                               ; preds = %35
  %40 = add nsw i32 %15, 7, !dbg !259
  store i32 %40, ptr %1, align 4, !dbg !260
  %41 = add nsw i32 %0, -44, !dbg !261
    #dbg_value(i32 %41, !206, !DIExpression(), !214)
    #dbg_value(i64 7, !213, !DIExpression(), !214)
  %42 = icmp samesign ult i32 %0, 48, !dbg !262
  br i1 %42, label %46, label %43, !dbg !263

43:                                               ; preds = %39
  %44 = add nsw i32 %15, 8, !dbg !264
  store i32 %44, ptr %1, align 4, !dbg !265
  %45 = add nsw i32 %0, -48, !dbg !266
    #dbg_value(i32 %45, !206, !DIExpression(), !214)
    #dbg_value(i64 8, !213, !DIExpression(), !214)
  br label %46, !dbg !267

46:                                               ; preds = %6, %43, %39, %35, %31, %27, %23, %19, %14, %12
  %47 = phi i32 [ %0, %12 ], [ %45, %43 ], [ %17, %14 ], [ %41, %39 ], [ %21, %19 ], [ %33, %31 ], [ %25, %23 ], [ %37, %35 ], [ %29, %27 ], [ %9, %6 ]
  store i32 %47, ptr %2, align 4, !dbg !268
  ret void, !dbg !269
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_BuildRewards() local_unnamed_addr #2 !dbg !270 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !283
    #dbg_value(ptr addrspace(271) %1, !277, !DIExpression(), !284)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !285
    #dbg_value(ptr addrspace(271) %2, !278, !DIExpression(), !284)
  %3 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !286
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 176, !dbg !287
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !286
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 136) #6, !dbg !288
  %7 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !289
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 312, !dbg !290
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !291
  %9 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !292
  %10 = icmp eq i32 %9, 0, !dbg !294
  br i1 %10, label %51, label %11, !dbg !295

11:                                               ; preds = %0
  %12 = load i32, ptr @sPortHistoryZeni, align 4, !dbg !296
  %13 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !298
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 152, !dbg !299
  store i32 %12, ptr addrspace(271) %14, align 4, !dbg !300
  %15 = tail call i32 @Port_StoryGrantedBall() #6, !dbg !301
    #dbg_value(i32 %15, !282, !DIExpression(), !284)
  %16 = icmp sgt i32 %15, -1, !dbg !302
  br i1 %16, label %17, label %32, !dbg !304

17:                                               ; preds = %11
  %18 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !305
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 176, !dbg !307
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 312, !dbg !308
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !308
  %22 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %19, i32 %21, !dbg !305
  store i32 9, ptr addrspace(271) %22, align 4, !dbg !309
  %23 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !310
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 312, !dbg !311
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !311
  %26 = getelementptr %struct.HistResultReward, ptr addrspace(271) %23, i32 %25, !dbg !310
  %27 = getelementptr i8, ptr addrspace(271) %26, i32 180, !dbg !312
  store i32 %15, ptr addrspace(271) %27, align 4, !dbg !313
  %28 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !314
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 312, !dbg !315
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !316
  %31 = add nsw i32 %30, 1, !dbg !317
  store i32 %31, ptr addrspace(271) %29, align 4, !dbg !318
  br label %32, !dbg !319

32:                                               ; preds = %17, %11
  %33 = tail call i32 @Port_StoryUnlockedChapter() #6, !dbg !320
    #dbg_value(i32 %33, !282, !DIExpression(), !284)
  %34 = icmp sgt i32 %33, -1, !dbg !321
  br i1 %34, label %35, label %808, !dbg !323

35:                                               ; preds = %32
  %36 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !324
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 176, !dbg !326
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 312, !dbg !327
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !327
  %40 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %37, i32 %39, !dbg !324
  store i32 8, ptr addrspace(271) %40, align 4, !dbg !328
  %41 = add nuw nsw i32 %33, 256, !dbg !329
  %42 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !330
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 312, !dbg !331
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !331
  %45 = getelementptr %struct.HistResultReward, ptr addrspace(271) %42, i32 %44, !dbg !330
  %46 = getelementptr i8, ptr addrspace(271) %45, i32 180, !dbg !332
  store i32 %41, ptr addrspace(271) %46, align 4, !dbg !333
  %47 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !334
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 312, !dbg !335
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !336
  %50 = add nsw i32 %49, 1, !dbg !337
  store i32 %50, ptr addrspace(271) %48, align 4, !dbg !338
  br label %808, !dbg !339

51:                                               ; preds = %0
    #dbg_value(i32 -1, !274, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !284)
    #dbg_value(i32 -1, !274, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !284)
    #dbg_value(i32 -1, !274, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !284)
    #dbg_value(i32 0, !280, !DIExpression(), !284)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 112
  %53 = load ptr addrspace(271), ptr @gSaveData, align 4
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 16
    #dbg_value(i64 0, !280, !DIExpression(), !284)
  %55 = load i32, ptr addrspace(271) %52, align 4, !dbg !340
    #dbg_value(i32 %55, !282, !DIExpression(), !284)
  %56 = icmp sgt i32 %55, -1, !dbg !343
  br i1 %56, label %57, label %84, !dbg !345

57:                                               ; preds = %51
    #dbg_value(i32 %55, !206, !DIExpression(), !346)
    #dbg_value(ptr poison, !207, !DIExpression(), !346)
    #dbg_value(ptr poison, !208, !DIExpression(), !346)
  %58 = and i32 %55, 2147483644, !dbg !349
  %59 = icmp eq i32 %58, 20, !dbg !349
  br i1 %59, label %77, label %60, !dbg !349

60:                                               ; preds = %57
    #dbg_value(i32 %55, !206, !DIExpression(), !346)
    #dbg_value(i32 0, !275, !DIExpression(), !284)
    #dbg_value(i32 0, !276, !DIExpression(), !284)
    #dbg_value(i64 0, !213, !DIExpression(), !346)
  %61 = icmp samesign ult i32 %55, 3, !dbg !350
  br i1 %61, label %77, label %62, !dbg !351

62:                                               ; preds = %60
    #dbg_value(i32 1, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 1, !213, !DIExpression(), !346)
  %63 = icmp samesign ult i32 %55, 7, !dbg !352
  br i1 %63, label %77, label %64, !dbg !353

64:                                               ; preds = %62
    #dbg_value(i32 2, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 7, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 2, !213, !DIExpression(), !346)
  %65 = icmp samesign ult i32 %55, 14, !dbg !354
  br i1 %65, label %77, label %66, !dbg !355

66:                                               ; preds = %64
    #dbg_value(i32 3, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 14, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 3, !213, !DIExpression(), !346)
  %67 = icmp samesign ult i32 %55, 19, !dbg !356
  br i1 %67, label %77, label %68, !dbg !357

68:                                               ; preds = %66
    #dbg_value(i32 4, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 19, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 4, !213, !DIExpression(), !346)
  %69 = icmp samesign ult i32 %55, 35, !dbg !358
  br i1 %69, label %77, label %70, !dbg !359

70:                                               ; preds = %68
    #dbg_value(i32 5, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 35, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 5, !213, !DIExpression(), !346)
  %71 = icmp samesign ult i32 %55, 40, !dbg !360
  br i1 %71, label %77, label %72, !dbg !361

72:                                               ; preds = %70
    #dbg_value(i32 6, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 40, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 6, !213, !DIExpression(), !346)
  %73 = icmp samesign ult i32 %55, 44, !dbg !362
  br i1 %73, label %77, label %74, !dbg !363

74:                                               ; preds = %72
    #dbg_value(i32 7, !275, !DIExpression(), !284)
    #dbg_value(i32 %55, !206, !DIExpression(DW_OP_constu, 44, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 7, !213, !DIExpression(), !346)
  %75 = icmp samesign ult i32 %55, 48, !dbg !364
  %76 = select i1 %75, i32 7, i32 8, !dbg !365
  br label %77, !dbg !365

77:                                               ; preds = %74, %57, %60, %62, %64, %66, %68, %70, %72
  %78 = phi i32 [ 0, %60 ], [ 1, %62 ], [ 2, %64 ], [ 3, %66 ], [ 4, %68 ], [ 5, %70 ], [ 6, %72 ], [ %76, %74 ], [ 4, %57 ], !dbg !346
    #dbg_value(i32 %78, !275, !DIExpression(), !284)
    #dbg_value(i32 poison, !276, !DIExpression(), !284)
  %79 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %54, i32 %78, !dbg !366
  %80 = load i32, ptr addrspace(271) %79, align 8, !dbg !368
  %81 = and i32 %80, 1, !dbg !369
  %82 = icmp eq i32 %81, 0, !dbg !370
  %83 = select i1 %82, i32 %78, i32 -1, !dbg !371
  br label %84, !dbg !371

84:                                               ; preds = %77, %51
  %85 = phi i32 [ %83, %77 ], [ -1, %51 ], !dbg !372
    #dbg_value(i32 %85, !274, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !284)
    #dbg_value(i64 1, !280, !DIExpression(), !284)
    #dbg_value(i32 -1, !274, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !284)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 116, !dbg !373
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !374
    #dbg_value(i32 %87, !282, !DIExpression(), !284)
  %88 = icmp sgt i32 %87, -1, !dbg !375
  br i1 %88, label %89, label %118, !dbg !376

89:                                               ; preds = %84
    #dbg_value(i32 %87, !206, !DIExpression(), !346)
    #dbg_value(ptr poison, !207, !DIExpression(), !346)
    #dbg_value(ptr poison, !208, !DIExpression(), !346)
  %90 = and i32 %87, 2147483644, !dbg !377
  %91 = icmp eq i32 %90, 20, !dbg !377
  br i1 %91, label %109, label %92, !dbg !377

92:                                               ; preds = %89
    #dbg_value(i32 %87, !206, !DIExpression(), !346)
    #dbg_value(i32 0, !275, !DIExpression(), !284)
    #dbg_value(i32 0, !276, !DIExpression(), !284)
    #dbg_value(i64 0, !213, !DIExpression(), !346)
  %93 = icmp samesign ult i32 %87, 3, !dbg !378
  br i1 %93, label %109, label %94, !dbg !379

94:                                               ; preds = %92
    #dbg_value(i32 1, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 1, !213, !DIExpression(), !346)
  %95 = icmp samesign ult i32 %87, 7, !dbg !380
  br i1 %95, label %109, label %96, !dbg !381

96:                                               ; preds = %94
    #dbg_value(i32 2, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 7, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 2, !213, !DIExpression(), !346)
  %97 = icmp samesign ult i32 %87, 14, !dbg !382
  br i1 %97, label %109, label %98, !dbg !383

98:                                               ; preds = %96
    #dbg_value(i32 3, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 14, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 3, !213, !DIExpression(), !346)
  %99 = icmp samesign ult i32 %87, 19, !dbg !384
  br i1 %99, label %109, label %100, !dbg !385

100:                                              ; preds = %98
    #dbg_value(i32 4, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 19, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 4, !213, !DIExpression(), !346)
  %101 = icmp samesign ult i32 %87, 35, !dbg !386
  br i1 %101, label %109, label %102, !dbg !387

102:                                              ; preds = %100
    #dbg_value(i32 5, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 35, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 5, !213, !DIExpression(), !346)
  %103 = icmp samesign ult i32 %87, 40, !dbg !388
  br i1 %103, label %109, label %104, !dbg !389

104:                                              ; preds = %102
    #dbg_value(i32 6, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 40, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 6, !213, !DIExpression(), !346)
  %105 = icmp samesign ult i32 %87, 44, !dbg !390
  br i1 %105, label %109, label %106, !dbg !391

106:                                              ; preds = %104
    #dbg_value(i32 7, !275, !DIExpression(), !284)
    #dbg_value(i32 %87, !206, !DIExpression(DW_OP_constu, 44, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 7, !213, !DIExpression(), !346)
  %107 = icmp samesign ult i32 %87, 48, !dbg !392
  %108 = select i1 %107, i32 7, i32 8, !dbg !393
  br label %109, !dbg !393

109:                                              ; preds = %106, %104, %102, %100, %98, %96, %94, %92, %89
  %110 = phi i32 [ 0, %92 ], [ 1, %94 ], [ 2, %96 ], [ 3, %98 ], [ 4, %100 ], [ 5, %102 ], [ 6, %104 ], [ %108, %106 ], [ 4, %89 ], !dbg !346
    #dbg_value(i32 %110, !275, !DIExpression(), !284)
    #dbg_value(i32 poison, !276, !DIExpression(), !284)
  %111 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %54, i32 %110, !dbg !366
  %112 = load i32, ptr addrspace(271) %111, align 8, !dbg !368
  %113 = and i32 %112, 1, !dbg !369
  %114 = icmp eq i32 %113, 0, !dbg !394
  br i1 %114, label %115, label %118, !dbg !395

115:                                              ; preds = %109
    #dbg_value(i64 0, !281, !DIExpression(), !284)
  %116 = icmp eq i32 %85, %110, !dbg !396
  %117 = select i1 %116, i32 -1, i32 %110, !dbg !401
  br label %118, !dbg !401

118:                                              ; preds = %115, %109, %84
  %119 = phi i32 [ %117, %115 ], [ -1, %109 ], [ -1, %84 ], !dbg !372
    #dbg_value(i32 %119, !274, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !284)
    #dbg_value(i64 2, !280, !DIExpression(), !284)
    #dbg_value(i32 -1, !274, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !284)
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 120, !dbg !373
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !402
    #dbg_value(i32 %121, !282, !DIExpression(), !284)
  %122 = icmp sgt i32 %121, -1, !dbg !403
  br i1 %122, label %123, label %154, !dbg !404

123:                                              ; preds = %118
    #dbg_value(i32 %121, !206, !DIExpression(), !346)
    #dbg_value(ptr poison, !207, !DIExpression(), !346)
    #dbg_value(ptr poison, !208, !DIExpression(), !346)
  %124 = and i32 %121, 2147483644, !dbg !405
  %125 = icmp eq i32 %124, 20, !dbg !405
  br i1 %125, label %143, label %126, !dbg !405

126:                                              ; preds = %123
    #dbg_value(i32 %121, !206, !DIExpression(), !346)
    #dbg_value(i32 0, !275, !DIExpression(), !284)
    #dbg_value(i32 0, !276, !DIExpression(), !284)
    #dbg_value(i64 0, !213, !DIExpression(), !346)
  %127 = icmp samesign ult i32 %121, 3, !dbg !406
  br i1 %127, label %143, label %128, !dbg !407

128:                                              ; preds = %126
    #dbg_value(i32 1, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 1, !213, !DIExpression(), !346)
  %129 = icmp samesign ult i32 %121, 7, !dbg !408
  br i1 %129, label %143, label %130, !dbg !409

130:                                              ; preds = %128
    #dbg_value(i32 2, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 7, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 2, !213, !DIExpression(), !346)
  %131 = icmp samesign ult i32 %121, 14, !dbg !410
  br i1 %131, label %143, label %132, !dbg !411

132:                                              ; preds = %130
    #dbg_value(i32 3, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 14, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 3, !213, !DIExpression(), !346)
  %133 = icmp samesign ult i32 %121, 19, !dbg !412
  br i1 %133, label %143, label %134, !dbg !413

134:                                              ; preds = %132
    #dbg_value(i32 4, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 19, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 4, !213, !DIExpression(), !346)
  %135 = icmp samesign ult i32 %121, 35, !dbg !414
  br i1 %135, label %143, label %136, !dbg !415

136:                                              ; preds = %134
    #dbg_value(i32 5, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 35, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 5, !213, !DIExpression(), !346)
  %137 = icmp samesign ult i32 %121, 40, !dbg !416
  br i1 %137, label %143, label %138, !dbg !417

138:                                              ; preds = %136
    #dbg_value(i32 6, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 40, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 6, !213, !DIExpression(), !346)
  %139 = icmp samesign ult i32 %121, 44, !dbg !418
  br i1 %139, label %143, label %140, !dbg !419

140:                                              ; preds = %138
    #dbg_value(i32 7, !275, !DIExpression(), !284)
    #dbg_value(i32 %121, !206, !DIExpression(DW_OP_constu, 44, DW_OP_minus, DW_OP_stack_value), !346)
    #dbg_value(i64 7, !213, !DIExpression(), !346)
  %141 = icmp samesign ult i32 %121, 48, !dbg !420
  %142 = select i1 %141, i32 7, i32 8, !dbg !421
  br label %143, !dbg !421

143:                                              ; preds = %140, %138, %136, %134, %132, %130, %128, %126, %123
  %144 = phi i32 [ 0, %126 ], [ 1, %128 ], [ 2, %130 ], [ 3, %132 ], [ 4, %134 ], [ 5, %136 ], [ 6, %138 ], [ %142, %140 ], [ 4, %123 ], !dbg !346
    #dbg_value(i32 %144, !275, !DIExpression(), !284)
    #dbg_value(i32 poison, !276, !DIExpression(), !284)
  %145 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %54, i32 %144, !dbg !366
  %146 = load i32, ptr addrspace(271) %145, align 8, !dbg !368
  %147 = and i32 %146, 1, !dbg !369
  %148 = icmp eq i32 %147, 0, !dbg !422
  br i1 %148, label %149, label %154, !dbg !423

149:                                              ; preds = %143
    #dbg_value(i64 0, !281, !DIExpression(), !284)
  %150 = icmp eq i32 %85, %144, !dbg !424
    #dbg_value(i64 1, !281, !DIExpression(), !284)
  %151 = icmp eq i32 %119, %144, !dbg !425
  %152 = or i1 %150, %151, !dbg !426
  %153 = select i1 %152, i32 -1, i32 %144, !dbg !426
  br label %154, !dbg !426

154:                                              ; preds = %149, %143, %118
  %155 = phi i32 [ %153, %149 ], [ -1, %143 ], [ -1, %118 ], !dbg !372
    #dbg_value(i32 %155, !274, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !284)
    #dbg_value(i64 3, !280, !DIExpression(), !284)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 12112, !dbg !427
  %157 = load i8, ptr addrspace(271) %156, align 8, !dbg !427
  %158 = and i8 %157, 1, !dbg !429
  %159 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !430
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 60, !dbg !430
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !430
  %162 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %161, !dbg !430
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !430
  %164 = zext nneg i8 %158 to i32, !dbg !431
  %165 = shl nsw i32 %163, %164, !dbg !431
  %166 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !430
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 152, !dbg !430
  store i32 %165, ptr addrspace(271) %167, align 4, !dbg !430
    #dbg_value(i32 0, !280, !DIExpression(), !284)
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 76
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !432
    #dbg_value(i32 %169, !282, !DIExpression(), !284)
  %170 = icmp sgt i32 %169, -1, !dbg !435
  br i1 %170, label %171, label %193, !dbg !437

171:                                              ; preds = %154
  %172 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !438
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 11976, !dbg !439
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 %169, !dbg !440
  %175 = load i8, ptr addrspace(271) %174, align 1, !dbg !440
  %176 = and i8 %175, 1, !dbg !441
  %177 = icmp eq i8 %176, 0, !dbg !442
  br i1 %177, label %178, label %193, !dbg !443

178:                                              ; preds = %171
  %179 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !444
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 176, !dbg !446
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 312, !dbg !447
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !447
  %183 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %180, i32 %182, !dbg !444
  store i32 2, ptr addrspace(271) %183, align 4, !dbg !448
  %184 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !449
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 312, !dbg !450
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !450
  %187 = getelementptr %struct.HistResultReward, ptr addrspace(271) %184, i32 %186, !dbg !449
  %188 = getelementptr i8, ptr addrspace(271) %187, i32 180, !dbg !451
  store i32 %169, ptr addrspace(271) %188, align 4, !dbg !452
  %189 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !453
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 312, !dbg !454
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !455
  %192 = add nsw i32 %191, 1, !dbg !456
  store i32 %192, ptr addrspace(271) %190, align 4, !dbg !457
  tail call void @Save_AddItem(i32 noundef %169) #6, !dbg !458
  br label %193, !dbg !459

193:                                              ; preds = %154, %171, %178
    #dbg_value(i32 1, !280, !DIExpression(), !284)
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !460
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !461
    #dbg_value(i32 %195, !282, !DIExpression(), !284)
  %196 = icmp sgt i32 %195, -1, !dbg !462
  br i1 %196, label %197, label %219, !dbg !463

197:                                              ; preds = %193
  %198 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !438
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 11976, !dbg !439
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 %195, !dbg !440
  %201 = load i8, ptr addrspace(271) %200, align 1, !dbg !440
  %202 = and i8 %201, 1, !dbg !441
  %203 = icmp eq i8 %202, 0, !dbg !464
  br i1 %203, label %204, label %219, !dbg !465

204:                                              ; preds = %197
  %205 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !444
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 176, !dbg !446
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 312, !dbg !447
  %208 = load i32, ptr addrspace(271) %207, align 4, !dbg !447
  %209 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %206, i32 %208, !dbg !444
  store i32 2, ptr addrspace(271) %209, align 4, !dbg !466
  %210 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !449
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 312, !dbg !450
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !450
  %213 = getelementptr %struct.HistResultReward, ptr addrspace(271) %210, i32 %212, !dbg !449
  %214 = getelementptr i8, ptr addrspace(271) %213, i32 180, !dbg !451
  store i32 %195, ptr addrspace(271) %214, align 4, !dbg !467
  %215 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !453
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 312, !dbg !454
  %217 = load i32, ptr addrspace(271) %216, align 4, !dbg !455
  %218 = add nsw i32 %217, 1, !dbg !468
  store i32 %218, ptr addrspace(271) %216, align 4, !dbg !469
  tail call void @Save_AddItem(i32 noundef %195) #6, !dbg !458
  br label %219, !dbg !459

219:                                              ; preds = %204, %197, %193
    #dbg_value(i32 2, !280, !DIExpression(), !284)
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 84, !dbg !460
  %221 = load i32, ptr addrspace(271) %220, align 4, !dbg !470
    #dbg_value(i32 %221, !282, !DIExpression(), !284)
  %222 = icmp sgt i32 %221, -1, !dbg !471
  br i1 %222, label %223, label %245, !dbg !472

223:                                              ; preds = %219
  %224 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !438
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 11976, !dbg !439
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 %221, !dbg !440
  %227 = load i8, ptr addrspace(271) %226, align 1, !dbg !440
  %228 = and i8 %227, 1, !dbg !441
  %229 = icmp eq i8 %228, 0, !dbg !473
  br i1 %229, label %230, label %245, !dbg !474

230:                                              ; preds = %223
  %231 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !444
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 176, !dbg !446
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 312, !dbg !447
  %234 = load i32, ptr addrspace(271) %233, align 4, !dbg !447
  %235 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %232, i32 %234, !dbg !444
  store i32 2, ptr addrspace(271) %235, align 4, !dbg !475
  %236 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !449
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 312, !dbg !450
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !450
  %239 = getelementptr %struct.HistResultReward, ptr addrspace(271) %236, i32 %238, !dbg !449
  %240 = getelementptr i8, ptr addrspace(271) %239, i32 180, !dbg !451
  store i32 %221, ptr addrspace(271) %240, align 4, !dbg !476
  %241 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !453
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 312, !dbg !454
  %243 = load i32, ptr addrspace(271) %242, align 4, !dbg !455
  %244 = add nsw i32 %243, 1, !dbg !477
  store i32 %244, ptr addrspace(271) %242, align 4, !dbg !478
  tail call void @Save_AddItem(i32 noundef %221) #6, !dbg !458
  br label %245, !dbg !459

245:                                              ; preds = %230, %223, %219
    #dbg_value(i32 3, !280, !DIExpression(), !284)
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 88
    #dbg_value(i32 0, !280, !DIExpression(), !284)
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !479
    #dbg_value(i32 %247, !282, !DIExpression(), !284)
  %248 = icmp sgt i32 %247, -1, !dbg !482
  br i1 %248, label %249, label %280, !dbg !484

249:                                              ; preds = %245
  %250 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !485
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 3088, !dbg !486
  %252 = lshr i32 %247, 6, !dbg !487
  %253 = getelementptr inbounds nuw i64, ptr addrspace(271) %251, i32 %252, !dbg !488
  %254 = load i64, ptr addrspace(271) %253, align 8, !dbg !488
  %255 = and i32 %247, 63, !dbg !489
  %256 = zext nneg i32 %255 to i64, !dbg !490
  %257 = shl nuw i64 1, %256, !dbg !491
  %258 = and i64 %254, %257, !dbg !491
  %259 = icmp eq i64 %258, 0, !dbg !491
  br i1 %259, label %260, label %280, !dbg !492

260:                                              ; preds = %249
  %261 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !493
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 176, !dbg !495
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 312, !dbg !496
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !496
  %265 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %262, i32 %264, !dbg !493
  store i32 0, ptr addrspace(271) %265, align 4, !dbg !497
  %266 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !498
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 312, !dbg !499
  %268 = load i32, ptr addrspace(271) %267, align 4, !dbg !499
  %269 = getelementptr %struct.HistResultReward, ptr addrspace(271) %266, i32 %268, !dbg !498
  %270 = getelementptr i8, ptr addrspace(271) %269, i32 180, !dbg !500
  store i32 %247, ptr addrspace(271) %270, align 4, !dbg !501
  %271 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !502
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 312, !dbg !503
  %273 = load i32, ptr addrspace(271) %272, align 4, !dbg !504
  %274 = add nsw i32 %273, 1, !dbg !505
  store i32 %274, ptr addrspace(271) %272, align 4, !dbg !506
  %275 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !507
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 3088, !dbg !508
  %277 = getelementptr inbounds nuw i64, ptr addrspace(271) %276, i32 %252, !dbg !509
  %278 = load i64, ptr addrspace(271) %277, align 8, !dbg !510
  %279 = or i64 %278, %257, !dbg !511
  store i64 %279, ptr addrspace(271) %277, align 8, !dbg !512
  br label %280, !dbg !513

280:                                              ; preds = %245, %249, %260
    #dbg_value(i32 1, !280, !DIExpression(), !284)
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 92, !dbg !514
  %282 = load i32, ptr addrspace(271) %281, align 4, !dbg !515
    #dbg_value(i32 %282, !282, !DIExpression(), !284)
  %283 = icmp sgt i32 %282, -1, !dbg !516
  br i1 %283, label %284, label %315, !dbg !517

284:                                              ; preds = %280
  %285 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !485
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 3088, !dbg !486
  %287 = lshr i32 %282, 6, !dbg !487
  %288 = getelementptr inbounds nuw i64, ptr addrspace(271) %286, i32 %287, !dbg !488
  %289 = load i64, ptr addrspace(271) %288, align 8, !dbg !488
  %290 = and i32 %282, 63, !dbg !489
  %291 = zext nneg i32 %290 to i64, !dbg !490
  %292 = shl nuw i64 1, %291, !dbg !518
  %293 = and i64 %289, %292, !dbg !518
  %294 = icmp eq i64 %293, 0, !dbg !518
  br i1 %294, label %295, label %315, !dbg !519

295:                                              ; preds = %284
  %296 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !493
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 176, !dbg !495
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 312, !dbg !496
  %299 = load i32, ptr addrspace(271) %298, align 4, !dbg !496
  %300 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %297, i32 %299, !dbg !493
  store i32 0, ptr addrspace(271) %300, align 4, !dbg !520
  %301 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !498
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 312, !dbg !499
  %303 = load i32, ptr addrspace(271) %302, align 4, !dbg !499
  %304 = getelementptr %struct.HistResultReward, ptr addrspace(271) %301, i32 %303, !dbg !498
  %305 = getelementptr i8, ptr addrspace(271) %304, i32 180, !dbg !500
  store i32 %282, ptr addrspace(271) %305, align 4, !dbg !521
  %306 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !502
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 312, !dbg !503
  %308 = load i32, ptr addrspace(271) %307, align 4, !dbg !504
  %309 = add nsw i32 %308, 1, !dbg !522
  store i32 %309, ptr addrspace(271) %307, align 4, !dbg !523
  %310 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !507
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 3088, !dbg !508
  %312 = getelementptr inbounds nuw i64, ptr addrspace(271) %311, i32 %287, !dbg !509
  %313 = load i64, ptr addrspace(271) %312, align 8, !dbg !510
  %314 = or i64 %313, %292, !dbg !524
  store i64 %314, ptr addrspace(271) %312, align 8, !dbg !525
  br label %315, !dbg !513

315:                                              ; preds = %295, %284, %280
    #dbg_value(i32 2, !280, !DIExpression(), !284)
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 96, !dbg !514
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !526
    #dbg_value(i32 %317, !282, !DIExpression(), !284)
  %318 = icmp sgt i32 %317, -1, !dbg !527
  br i1 %318, label %319, label %350, !dbg !528

319:                                              ; preds = %315
  %320 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !485
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 3088, !dbg !486
  %322 = lshr i32 %317, 6, !dbg !487
  %323 = getelementptr inbounds nuw i64, ptr addrspace(271) %321, i32 %322, !dbg !488
  %324 = load i64, ptr addrspace(271) %323, align 8, !dbg !488
  %325 = and i32 %317, 63, !dbg !489
  %326 = zext nneg i32 %325 to i64, !dbg !490
  %327 = shl nuw i64 1, %326, !dbg !529
  %328 = and i64 %324, %327, !dbg !529
  %329 = icmp eq i64 %328, 0, !dbg !529
  br i1 %329, label %330, label %350, !dbg !530

330:                                              ; preds = %319
  %331 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !493
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 176, !dbg !495
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 312, !dbg !496
  %334 = load i32, ptr addrspace(271) %333, align 4, !dbg !496
  %335 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %332, i32 %334, !dbg !493
  store i32 0, ptr addrspace(271) %335, align 4, !dbg !531
  %336 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !498
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 312, !dbg !499
  %338 = load i32, ptr addrspace(271) %337, align 4, !dbg !499
  %339 = getelementptr %struct.HistResultReward, ptr addrspace(271) %336, i32 %338, !dbg !498
  %340 = getelementptr i8, ptr addrspace(271) %339, i32 180, !dbg !500
  store i32 %317, ptr addrspace(271) %340, align 4, !dbg !532
  %341 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !502
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 312, !dbg !503
  %343 = load i32, ptr addrspace(271) %342, align 4, !dbg !504
  %344 = add nsw i32 %343, 1, !dbg !533
  store i32 %344, ptr addrspace(271) %342, align 4, !dbg !534
  %345 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !507
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 3088, !dbg !508
  %347 = getelementptr inbounds nuw i64, ptr addrspace(271) %346, i32 %322, !dbg !509
  %348 = load i64, ptr addrspace(271) %347, align 8, !dbg !510
  %349 = or i64 %348, %327, !dbg !535
  store i64 %349, ptr addrspace(271) %347, align 8, !dbg !536
  br label %350, !dbg !513

350:                                              ; preds = %330, %319, %315
    #dbg_value(i32 3, !280, !DIExpression(), !284)
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 100
    #dbg_value(i32 0, !280, !DIExpression(), !284)
  %352 = load i32, ptr addrspace(271) %351, align 4, !dbg !537
    #dbg_value(i32 %352, !282, !DIExpression(), !284)
  %353 = icmp sgt i32 %352, -1, !dbg !540
  br i1 %353, label %354, label %381, !dbg !542

354:                                              ; preds = %350
  %355 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !543
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 3112, !dbg !544
  %357 = load i64, ptr addrspace(271) %356, align 8, !dbg !544
  %358 = zext nneg i32 %352 to i64, !dbg !545
  %359 = shl nuw i64 1, %358, !dbg !546
  %360 = and i64 %357, %359, !dbg !546
  %361 = icmp eq i64 %360, 0, !dbg !546
  br i1 %361, label %362, label %381, !dbg !547

362:                                              ; preds = %354
  %363 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !548
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 176, !dbg !550
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 312, !dbg !551
  %366 = load i32, ptr addrspace(271) %365, align 4, !dbg !551
  %367 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %364, i32 %366, !dbg !548
  store i32 1, ptr addrspace(271) %367, align 4, !dbg !552
  %368 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !553
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 312, !dbg !554
  %370 = load i32, ptr addrspace(271) %369, align 4, !dbg !554
  %371 = getelementptr %struct.HistResultReward, ptr addrspace(271) %368, i32 %370, !dbg !553
  %372 = getelementptr i8, ptr addrspace(271) %371, i32 180, !dbg !555
  store i32 %352, ptr addrspace(271) %372, align 4, !dbg !556
  %373 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !557
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 312, !dbg !558
  %375 = load i32, ptr addrspace(271) %374, align 4, !dbg !559
  %376 = add nsw i32 %375, 1, !dbg !560
  store i32 %376, ptr addrspace(271) %374, align 4, !dbg !561
  %377 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !562
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 3112, !dbg !563
  %379 = load i64, ptr addrspace(271) %378, align 8, !dbg !564
  %380 = or i64 %379, %359, !dbg !565
  store i64 %380, ptr addrspace(271) %378, align 8, !dbg !566
  br label %381, !dbg !567

381:                                              ; preds = %350, %354, %362
    #dbg_value(i32 1, !280, !DIExpression(), !284)
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 104, !dbg !568
  %383 = load i32, ptr addrspace(271) %382, align 4, !dbg !569
    #dbg_value(i32 %383, !282, !DIExpression(), !284)
  %384 = icmp sgt i32 %383, -1, !dbg !570
  br i1 %384, label %385, label %412, !dbg !571

385:                                              ; preds = %381
  %386 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !543
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %386, i32 3112, !dbg !544
  %388 = load i64, ptr addrspace(271) %387, align 8, !dbg !544
  %389 = zext nneg i32 %383 to i64, !dbg !545
  %390 = shl nuw i64 1, %389, !dbg !572
  %391 = and i64 %388, %390, !dbg !572
  %392 = icmp eq i64 %391, 0, !dbg !572
  br i1 %392, label %393, label %412, !dbg !573

393:                                              ; preds = %385
  %394 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !548
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 176, !dbg !550
  %396 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 312, !dbg !551
  %397 = load i32, ptr addrspace(271) %396, align 4, !dbg !551
  %398 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %395, i32 %397, !dbg !548
  store i32 1, ptr addrspace(271) %398, align 4, !dbg !574
  %399 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !553
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 312, !dbg !554
  %401 = load i32, ptr addrspace(271) %400, align 4, !dbg !554
  %402 = getelementptr %struct.HistResultReward, ptr addrspace(271) %399, i32 %401, !dbg !553
  %403 = getelementptr i8, ptr addrspace(271) %402, i32 180, !dbg !555
  store i32 %383, ptr addrspace(271) %403, align 4, !dbg !575
  %404 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !557
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 312, !dbg !558
  %406 = load i32, ptr addrspace(271) %405, align 4, !dbg !559
  %407 = add nsw i32 %406, 1, !dbg !576
  store i32 %407, ptr addrspace(271) %405, align 4, !dbg !577
  %408 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !562
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 3112, !dbg !563
  %410 = load i64, ptr addrspace(271) %409, align 8, !dbg !564
  %411 = or i64 %410, %390, !dbg !578
  store i64 %411, ptr addrspace(271) %409, align 8, !dbg !579
  br label %412, !dbg !567

412:                                              ; preds = %393, %385, %381
    #dbg_value(i32 2, !280, !DIExpression(), !284)
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 108, !dbg !568
  %414 = load i32, ptr addrspace(271) %413, align 4, !dbg !580
    #dbg_value(i32 %414, !282, !DIExpression(), !284)
  %415 = icmp sgt i32 %414, -1, !dbg !581
  br i1 %415, label %416, label %443, !dbg !582

416:                                              ; preds = %412
  %417 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !543
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 3112, !dbg !544
  %419 = load i64, ptr addrspace(271) %418, align 8, !dbg !544
  %420 = zext nneg i32 %414 to i64, !dbg !545
  %421 = shl nuw i64 1, %420, !dbg !583
  %422 = and i64 %419, %421, !dbg !583
  %423 = icmp eq i64 %422, 0, !dbg !583
  br i1 %423, label %424, label %443, !dbg !584

424:                                              ; preds = %416
  %425 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !548
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %425, i32 176, !dbg !550
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %425, i32 312, !dbg !551
  %428 = load i32, ptr addrspace(271) %427, align 4, !dbg !551
  %429 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %426, i32 %428, !dbg !548
  store i32 1, ptr addrspace(271) %429, align 4, !dbg !585
  %430 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !553
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %430, i32 312, !dbg !554
  %432 = load i32, ptr addrspace(271) %431, align 4, !dbg !554
  %433 = getelementptr %struct.HistResultReward, ptr addrspace(271) %430, i32 %432, !dbg !553
  %434 = getelementptr i8, ptr addrspace(271) %433, i32 180, !dbg !555
  store i32 %414, ptr addrspace(271) %434, align 4, !dbg !586
  %435 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !557
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 312, !dbg !558
  %437 = load i32, ptr addrspace(271) %436, align 4, !dbg !559
  %438 = add nsw i32 %437, 1, !dbg !587
  store i32 %438, ptr addrspace(271) %436, align 4, !dbg !588
  %439 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !562
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 3112, !dbg !563
  %441 = load i64, ptr addrspace(271) %440, align 8, !dbg !564
  %442 = or i64 %441, %421, !dbg !589
  store i64 %442, ptr addrspace(271) %440, align 8, !dbg !590
  br label %443, !dbg !567

443:                                              ; preds = %424, %416, %412
    #dbg_value(i64 0, !280, !DIExpression(), !284)
    #dbg_value(i32 %85, !282, !DIExpression(), !284)
  %444 = icmp sgt i32 %85, -1, !dbg !591
  br i1 %444, label %445, label %481, !dbg !595

445:                                              ; preds = %443
  %446 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !596
  %447 = getelementptr inbounds nuw i8, ptr addrspace(271) %446, i32 16, !dbg !597
  %448 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %447, i32 %85, !dbg !598
  %449 = load i32, ptr addrspace(271) %448, align 8, !dbg !599
  %450 = and i32 %449, 1, !dbg !600
  %451 = icmp eq i32 %450, 0, !dbg !601
  br i1 %451, label %452, label %481, !dbg !602

452:                                              ; preds = %445
  %453 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !603
  %454 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 176, !dbg !605
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %453, i32 312, !dbg !606
  %456 = load i32, ptr addrspace(271) %455, align 4, !dbg !606
  %457 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %454, i32 %456, !dbg !603
  store i32 7, ptr addrspace(271) %457, align 4, !dbg !607
  %458 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !608
  %459 = getelementptr inbounds nuw i8, ptr addrspace(271) %458, i32 312, !dbg !609
  %460 = load i32, ptr addrspace(271) %459, align 4, !dbg !609
  %461 = getelementptr %struct.HistResultReward, ptr addrspace(271) %458, i32 %460, !dbg !608
  %462 = getelementptr i8, ptr addrspace(271) %461, i32 180, !dbg !610
  store i32 %85, ptr addrspace(271) %462, align 4, !dbg !611
  %463 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !612
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %463, i32 312, !dbg !613
  %465 = load i32, ptr addrspace(271) %464, align 4, !dbg !614
  %466 = add nsw i32 %465, 1, !dbg !615
  store i32 %466, ptr addrspace(271) %464, align 4, !dbg !616
  %467 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !617
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %467, i32 16, !dbg !618
  %469 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %468, i32 %85, !dbg !619
  %470 = load i32, ptr addrspace(271) %469, align 8, !dbg !620
  %471 = or i32 %470, 1, !dbg !621
  store i32 %471, ptr addrspace(271) %469, align 8, !dbg !622
  %472 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !623
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 16, !dbg !624
  %474 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %473, i32 %85, !dbg !625
  %475 = load i32, ptr addrspace(271) %474, align 8, !dbg !626
  %476 = or i32 %475, 2, !dbg !627
  store i32 %476, ptr addrspace(271) %474, align 8, !dbg !628
  %477 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !629
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %477, i32 8, !dbg !630
  %479 = load i32, ptr addrspace(271) %478, align 8, !dbg !631
  %480 = or i32 %479, 512, !dbg !632
  store i32 %480, ptr addrspace(271) %478, align 8, !dbg !633
  br label %481, !dbg !634

481:                                              ; preds = %443, %445, %452
    #dbg_value(i64 1, !280, !DIExpression(), !284)
    #dbg_value(i32 %119, !282, !DIExpression(), !284)
  %482 = icmp sgt i32 %119, -1, !dbg !635
  br i1 %482, label %483, label %519, !dbg !636

483:                                              ; preds = %481
  %484 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !596
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 16, !dbg !597
  %486 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %485, i32 %119, !dbg !598
  %487 = load i32, ptr addrspace(271) %486, align 8, !dbg !599
  %488 = and i32 %487, 1, !dbg !600
  %489 = icmp eq i32 %488, 0, !dbg !637
  br i1 %489, label %490, label %519, !dbg !638

490:                                              ; preds = %483
  %491 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !603
  %492 = getelementptr inbounds nuw i8, ptr addrspace(271) %491, i32 176, !dbg !605
  %493 = getelementptr inbounds nuw i8, ptr addrspace(271) %491, i32 312, !dbg !606
  %494 = load i32, ptr addrspace(271) %493, align 4, !dbg !606
  %495 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %492, i32 %494, !dbg !603
  store i32 7, ptr addrspace(271) %495, align 4, !dbg !639
  %496 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !608
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %496, i32 312, !dbg !609
  %498 = load i32, ptr addrspace(271) %497, align 4, !dbg !609
  %499 = getelementptr %struct.HistResultReward, ptr addrspace(271) %496, i32 %498, !dbg !608
  %500 = getelementptr i8, ptr addrspace(271) %499, i32 180, !dbg !610
  store i32 %119, ptr addrspace(271) %500, align 4, !dbg !640
  %501 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !612
  %502 = getelementptr inbounds nuw i8, ptr addrspace(271) %501, i32 312, !dbg !613
  %503 = load i32, ptr addrspace(271) %502, align 4, !dbg !614
  %504 = add nsw i32 %503, 1, !dbg !641
  store i32 %504, ptr addrspace(271) %502, align 4, !dbg !642
  %505 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !617
  %506 = getelementptr inbounds nuw i8, ptr addrspace(271) %505, i32 16, !dbg !618
  %507 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %506, i32 %119, !dbg !619
  %508 = load i32, ptr addrspace(271) %507, align 8, !dbg !620
  %509 = or i32 %508, 1, !dbg !643
  store i32 %509, ptr addrspace(271) %507, align 8, !dbg !644
  %510 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !623
  %511 = getelementptr inbounds nuw i8, ptr addrspace(271) %510, i32 16, !dbg !624
  %512 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %511, i32 %119, !dbg !625
  %513 = load i32, ptr addrspace(271) %512, align 8, !dbg !626
  %514 = or i32 %513, 2, !dbg !645
  store i32 %514, ptr addrspace(271) %512, align 8, !dbg !646
  %515 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !629
  %516 = getelementptr inbounds nuw i8, ptr addrspace(271) %515, i32 8, !dbg !630
  %517 = load i32, ptr addrspace(271) %516, align 8, !dbg !631
  %518 = or i32 %517, 512, !dbg !647
  store i32 %518, ptr addrspace(271) %516, align 8, !dbg !648
  br label %519, !dbg !634

519:                                              ; preds = %490, %483, %481
    #dbg_value(i64 2, !280, !DIExpression(), !284)
    #dbg_value(i32 %155, !282, !DIExpression(), !284)
  %520 = icmp sgt i32 %155, -1, !dbg !649
  br i1 %520, label %521, label %557, !dbg !650

521:                                              ; preds = %519
  %522 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !596
  %523 = getelementptr inbounds nuw i8, ptr addrspace(271) %522, i32 16, !dbg !597
  %524 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %523, i32 %155, !dbg !598
  %525 = load i32, ptr addrspace(271) %524, align 8, !dbg !599
  %526 = and i32 %525, 1, !dbg !600
  %527 = icmp eq i32 %526, 0, !dbg !651
  br i1 %527, label %528, label %557, !dbg !652

528:                                              ; preds = %521
  %529 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !603
  %530 = getelementptr inbounds nuw i8, ptr addrspace(271) %529, i32 176, !dbg !605
  %531 = getelementptr inbounds nuw i8, ptr addrspace(271) %529, i32 312, !dbg !606
  %532 = load i32, ptr addrspace(271) %531, align 4, !dbg !606
  %533 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %530, i32 %532, !dbg !603
  store i32 7, ptr addrspace(271) %533, align 4, !dbg !653
  %534 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !608
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 312, !dbg !609
  %536 = load i32, ptr addrspace(271) %535, align 4, !dbg !609
  %537 = getelementptr %struct.HistResultReward, ptr addrspace(271) %534, i32 %536, !dbg !608
  %538 = getelementptr i8, ptr addrspace(271) %537, i32 180, !dbg !610
  store i32 %155, ptr addrspace(271) %538, align 4, !dbg !654
  %539 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !612
  %540 = getelementptr inbounds nuw i8, ptr addrspace(271) %539, i32 312, !dbg !613
  %541 = load i32, ptr addrspace(271) %540, align 4, !dbg !614
  %542 = add nsw i32 %541, 1, !dbg !655
  store i32 %542, ptr addrspace(271) %540, align 4, !dbg !656
  %543 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !617
  %544 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 16, !dbg !618
  %545 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %544, i32 %155, !dbg !619
  %546 = load i32, ptr addrspace(271) %545, align 8, !dbg !620
  %547 = or i32 %546, 1, !dbg !657
  store i32 %547, ptr addrspace(271) %545, align 8, !dbg !658
  %548 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !623
  %549 = getelementptr inbounds nuw i8, ptr addrspace(271) %548, i32 16, !dbg !624
  %550 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %549, i32 %155, !dbg !625
  %551 = load i32, ptr addrspace(271) %550, align 8, !dbg !626
  %552 = or i32 %551, 2, !dbg !659
  store i32 %552, ptr addrspace(271) %550, align 8, !dbg !660
  %553 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !629
  %554 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 8, !dbg !630
  %555 = load i32, ptr addrspace(271) %554, align 8, !dbg !631
  %556 = or i32 %555, 512, !dbg !661
  store i32 %556, ptr addrspace(271) %554, align 8, !dbg !662
  br label %557, !dbg !634

557:                                              ; preds = %528, %521, %519
    #dbg_value(i32 0, !280, !DIExpression(), !284)
  %558 = load i32, ptr addrspace(271) %52, align 4, !dbg !663
    #dbg_value(i32 %558, !282, !DIExpression(), !284)
  %559 = icmp sgt i32 %558, -1, !dbg !666
  br i1 %559, label %560, label %632, !dbg !668

560:                                              ; preds = %557
    #dbg_value(i32 %558, !206, !DIExpression(), !669)
    #dbg_value(ptr poison, !207, !DIExpression(), !669)
    #dbg_value(ptr poison, !208, !DIExpression(), !669)
  %561 = add nsw i32 %558, -20, !dbg !672
  %562 = icmp ult i32 %561, 4, !dbg !672
  br i1 %562, label %588, label %563, !dbg !672

563:                                              ; preds = %560
    #dbg_value(i32 %558, !206, !DIExpression(), !669)
    #dbg_value(i32 0, !275, !DIExpression(), !284)
    #dbg_value(i32 0, !276, !DIExpression(), !284)
    #dbg_value(i64 0, !213, !DIExpression(), !669)
  %564 = icmp samesign ult i32 %558, 3, !dbg !673
  br i1 %564, label %592, label %565, !dbg !674

565:                                              ; preds = %563
    #dbg_value(i32 1, !275, !DIExpression(), !284)
  %566 = add nsw i32 %558, -3, !dbg !675
    #dbg_value(i32 %566, !206, !DIExpression(), !669)
    #dbg_value(i64 1, !213, !DIExpression(), !669)
  %567 = icmp samesign ult i32 %558, 7, !dbg !676
  br i1 %567, label %592, label %568, !dbg !677

568:                                              ; preds = %565
    #dbg_value(i32 2, !275, !DIExpression(), !284)
  %569 = add nsw i32 %558, -7, !dbg !678
    #dbg_value(i32 %569, !206, !DIExpression(), !669)
    #dbg_value(i64 2, !213, !DIExpression(), !669)
  %570 = icmp samesign ult i32 %558, 14, !dbg !679
  br i1 %570, label %592, label %571, !dbg !680

571:                                              ; preds = %568
    #dbg_value(i32 3, !275, !DIExpression(), !284)
  %572 = add nsw i32 %558, -14, !dbg !681
    #dbg_value(i32 %572, !206, !DIExpression(), !669)
    #dbg_value(i64 3, !213, !DIExpression(), !669)
  %573 = icmp samesign ult i32 %558, 19, !dbg !682
  br i1 %573, label %592, label %574, !dbg !683

574:                                              ; preds = %571
    #dbg_value(i32 4, !275, !DIExpression(), !284)
  %575 = add nsw i32 %558, -19, !dbg !684
    #dbg_value(i32 %575, !206, !DIExpression(), !669)
    #dbg_value(i64 4, !213, !DIExpression(), !669)
  %576 = icmp samesign ult i32 %558, 35, !dbg !685
  br i1 %576, label %592, label %577, !dbg !686

577:                                              ; preds = %574
    #dbg_value(i32 5, !275, !DIExpression(), !284)
  %578 = add nsw i32 %558, -35, !dbg !687
    #dbg_value(i32 %578, !206, !DIExpression(), !669)
    #dbg_value(i64 5, !213, !DIExpression(), !669)
  %579 = icmp samesign ult i32 %558, 40, !dbg !688
  br i1 %579, label %592, label %580, !dbg !689

580:                                              ; preds = %577
    #dbg_value(i32 6, !275, !DIExpression(), !284)
  %581 = add nsw i32 %558, -40, !dbg !690
    #dbg_value(i32 %581, !206, !DIExpression(), !669)
    #dbg_value(i64 6, !213, !DIExpression(), !669)
  %582 = icmp samesign ult i32 %558, 44, !dbg !691
  br i1 %582, label %592, label %583, !dbg !692

583:                                              ; preds = %580
    #dbg_value(i32 7, !275, !DIExpression(), !284)
    #dbg_value(i32 %558, !206, !DIExpression(DW_OP_constu, 44, DW_OP_minus, DW_OP_stack_value), !669)
    #dbg_value(i64 7, !213, !DIExpression(), !669)
  %584 = icmp samesign ult i32 %558, 48, !dbg !693
  %585 = select i1 %584, i32 7, i32 8, !dbg !694
  %586 = select i1 %584, i32 -44, i32 -48, !dbg !694
  %587 = add nsw i32 %586, %558, !dbg !694
  br label %592, !dbg !694

588:                                              ; preds = %560
  %589 = zext nneg i32 %561 to i64, !dbg !672
  %590 = getelementptr inbounds nuw i32, ptr @switch.table.HistResult_BuildRewards.8, i64 %589, !dbg !672
  %591 = load i32, ptr %590, align 4, !dbg !672
  br label %592, !dbg !672

592:                                              ; preds = %588, %583, %563, %565, %568, %571, %574, %577, %580
  %593 = phi i32 [ 0, %563 ], [ 1, %565 ], [ 2, %568 ], [ 3, %571 ], [ 4, %574 ], [ 5, %577 ], [ 6, %580 ], [ %585, %583 ], [ 4, %588 ], !dbg !669
  %594 = phi i32 [ %558, %563 ], [ %566, %565 ], [ %569, %568 ], [ %572, %571 ], [ %575, %574 ], [ %578, %577 ], [ %581, %580 ], [ %587, %583 ], [ %591, %588 ]
    #dbg_value(i32 %593, !275, !DIExpression(), !284)
    #dbg_value(i32 %594, !276, !DIExpression(), !284)
  %595 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !695
  %596 = getelementptr %struct.SaveSlot, ptr addrspace(271) %595, i32 %593, !dbg !697
  %597 = getelementptr i8, ptr addrspace(271) %596, i32 20, !dbg !698
  %598 = load i32, ptr addrspace(271) %597, align 4, !dbg !697
  %599 = shl nuw i32 1, %594, !dbg !699
  %600 = and i32 %598, %599, !dbg !700
  %601 = icmp eq i32 %600, 0, !dbg !701
  br i1 %601, label %602, label %632, !dbg !702

602:                                              ; preds = %592
  %603 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !703
  %604 = getelementptr inbounds nuw i8, ptr addrspace(271) %603, i32 176, !dbg !705
  %605 = getelementptr inbounds nuw i8, ptr addrspace(271) %603, i32 312, !dbg !706
  %606 = load i32, ptr addrspace(271) %605, align 4, !dbg !706
  %607 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %604, i32 %606, !dbg !703
  store i32 8, ptr addrspace(271) %607, align 4, !dbg !707
  %608 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !708
  %609 = getelementptr inbounds nuw i8, ptr addrspace(271) %608, i32 312, !dbg !709
  %610 = load i32, ptr addrspace(271) %609, align 4, !dbg !709
  %611 = getelementptr %struct.HistResultReward, ptr addrspace(271) %608, i32 %610, !dbg !708
  %612 = getelementptr i8, ptr addrspace(271) %611, i32 180, !dbg !710
  store i32 %558, ptr addrspace(271) %612, align 4, !dbg !711
  %613 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !712
  %614 = getelementptr inbounds nuw i8, ptr addrspace(271) %613, i32 312, !dbg !713
  %615 = load i32, ptr addrspace(271) %614, align 4, !dbg !714
  %616 = add nsw i32 %615, 1, !dbg !715
  store i32 %616, ptr addrspace(271) %614, align 4, !dbg !716
  %617 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !717
  %618 = getelementptr %struct.SaveSlot, ptr addrspace(271) %617, i32 %593, !dbg !718
  %619 = getelementptr i8, ptr addrspace(271) %618, i32 20, !dbg !719
  %620 = load i32, ptr addrspace(271) %619, align 4, !dbg !720
  %621 = or i32 %620, %599, !dbg !721
  store i32 %621, ptr addrspace(271) %619, align 4, !dbg !722
  %622 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !723
  %623 = getelementptr %struct.SaveSlot, ptr addrspace(271) %622, i32 %593, !dbg !724
  %624 = getelementptr i8, ptr addrspace(271) %623, i32 28, !dbg !724
  %625 = load i32, ptr addrspace(271) %624, align 4, !dbg !725
  %626 = or i32 %625, %599, !dbg !726
  store i32 %626, ptr addrspace(271) %624, align 4, !dbg !727
  %627 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !728
  %628 = getelementptr inbounds nuw i8, ptr addrspace(271) %627, i32 16, !dbg !729
  %629 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %628, i32 %593, !dbg !730
  %630 = load i32, ptr addrspace(271) %629, align 8, !dbg !731
  %631 = or i32 %630, 64, !dbg !732
  store i32 %631, ptr addrspace(271) %629, align 8, !dbg !733
  br label %632, !dbg !734

632:                                              ; preds = %557, %602, %592
    #dbg_value(i32 1, !280, !DIExpression(), !284)
  %633 = load i32, ptr addrspace(271) %86, align 4, !dbg !735
    #dbg_value(i32 %633, !282, !DIExpression(), !284)
  %634 = icmp sgt i32 %633, -1, !dbg !736
  br i1 %634, label %635, label %707, !dbg !737

635:                                              ; preds = %632
    #dbg_value(i32 %633, !206, !DIExpression(), !669)
    #dbg_value(ptr poison, !207, !DIExpression(), !669)
    #dbg_value(ptr poison, !208, !DIExpression(), !669)
  %636 = add nsw i32 %633, -20, !dbg !738
  %637 = icmp ult i32 %636, 4, !dbg !738
  br i1 %637, label %663, label %638, !dbg !738

638:                                              ; preds = %635
    #dbg_value(i32 %633, !206, !DIExpression(), !669)
    #dbg_value(i32 0, !275, !DIExpression(), !284)
    #dbg_value(i32 0, !276, !DIExpression(), !284)
    #dbg_value(i64 0, !213, !DIExpression(), !669)
  %639 = icmp samesign ult i32 %633, 3, !dbg !739
  br i1 %639, label %667, label %640, !dbg !740

640:                                              ; preds = %638
    #dbg_value(i32 1, !275, !DIExpression(), !284)
  %641 = add nsw i32 %633, -3, !dbg !741
    #dbg_value(i32 %641, !206, !DIExpression(), !669)
    #dbg_value(i64 1, !213, !DIExpression(), !669)
  %642 = icmp samesign ult i32 %633, 7, !dbg !742
  br i1 %642, label %667, label %643, !dbg !743

643:                                              ; preds = %640
    #dbg_value(i32 2, !275, !DIExpression(), !284)
  %644 = add nsw i32 %633, -7, !dbg !744
    #dbg_value(i32 %644, !206, !DIExpression(), !669)
    #dbg_value(i64 2, !213, !DIExpression(), !669)
  %645 = icmp samesign ult i32 %633, 14, !dbg !745
  br i1 %645, label %667, label %646, !dbg !746

646:                                              ; preds = %643
    #dbg_value(i32 3, !275, !DIExpression(), !284)
  %647 = add nsw i32 %633, -14, !dbg !747
    #dbg_value(i32 %647, !206, !DIExpression(), !669)
    #dbg_value(i64 3, !213, !DIExpression(), !669)
  %648 = icmp samesign ult i32 %633, 19, !dbg !748
  br i1 %648, label %667, label %649, !dbg !749

649:                                              ; preds = %646
    #dbg_value(i32 4, !275, !DIExpression(), !284)
  %650 = add nsw i32 %633, -19, !dbg !750
    #dbg_value(i32 %650, !206, !DIExpression(), !669)
    #dbg_value(i64 4, !213, !DIExpression(), !669)
  %651 = icmp samesign ult i32 %633, 35, !dbg !751
  br i1 %651, label %667, label %652, !dbg !752

652:                                              ; preds = %649
    #dbg_value(i32 5, !275, !DIExpression(), !284)
  %653 = add nsw i32 %633, -35, !dbg !753
    #dbg_value(i32 %653, !206, !DIExpression(), !669)
    #dbg_value(i64 5, !213, !DIExpression(), !669)
  %654 = icmp samesign ult i32 %633, 40, !dbg !754
  br i1 %654, label %667, label %655, !dbg !755

655:                                              ; preds = %652
    #dbg_value(i32 6, !275, !DIExpression(), !284)
  %656 = add nsw i32 %633, -40, !dbg !756
    #dbg_value(i32 %656, !206, !DIExpression(), !669)
    #dbg_value(i64 6, !213, !DIExpression(), !669)
  %657 = icmp samesign ult i32 %633, 44, !dbg !757
  br i1 %657, label %667, label %658, !dbg !758

658:                                              ; preds = %655
    #dbg_value(i32 7, !275, !DIExpression(), !284)
    #dbg_value(i32 %633, !206, !DIExpression(DW_OP_constu, 44, DW_OP_minus, DW_OP_stack_value), !669)
    #dbg_value(i64 7, !213, !DIExpression(), !669)
  %659 = icmp samesign ult i32 %633, 48, !dbg !759
  %660 = select i1 %659, i32 7, i32 8, !dbg !760
  %661 = select i1 %659, i32 -44, i32 -48, !dbg !760
  %662 = add nsw i32 %661, %633, !dbg !760
  br label %667, !dbg !760

663:                                              ; preds = %635
  %664 = zext nneg i32 %636 to i64, !dbg !738
  %665 = getelementptr inbounds nuw i32, ptr @switch.table.HistResult_BuildRewards.8, i64 %664, !dbg !738
  %666 = load i32, ptr %665, align 4, !dbg !738
  br label %667, !dbg !738

667:                                              ; preds = %663, %658, %655, %652, %649, %646, %643, %640, %638
  %668 = phi i32 [ 0, %638 ], [ 1, %640 ], [ 2, %643 ], [ 3, %646 ], [ 4, %649 ], [ 5, %652 ], [ 6, %655 ], [ %660, %658 ], [ 4, %663 ], !dbg !669
  %669 = phi i32 [ %633, %638 ], [ %641, %640 ], [ %644, %643 ], [ %647, %646 ], [ %650, %649 ], [ %653, %652 ], [ %656, %655 ], [ %662, %658 ], [ %666, %663 ]
    #dbg_value(i32 %668, !275, !DIExpression(), !284)
    #dbg_value(i32 %669, !276, !DIExpression(), !284)
  %670 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !695
  %671 = getelementptr %struct.SaveSlot, ptr addrspace(271) %670, i32 %668, !dbg !697
  %672 = getelementptr i8, ptr addrspace(271) %671, i32 20, !dbg !698
  %673 = load i32, ptr addrspace(271) %672, align 4, !dbg !697
  %674 = shl nuw i32 1, %669, !dbg !699
  %675 = and i32 %673, %674, !dbg !700
  %676 = icmp eq i32 %675, 0, !dbg !761
  br i1 %676, label %677, label %707, !dbg !762

677:                                              ; preds = %667
  %678 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !703
  %679 = getelementptr inbounds nuw i8, ptr addrspace(271) %678, i32 176, !dbg !705
  %680 = getelementptr inbounds nuw i8, ptr addrspace(271) %678, i32 312, !dbg !706
  %681 = load i32, ptr addrspace(271) %680, align 4, !dbg !706
  %682 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %679, i32 %681, !dbg !703
  store i32 8, ptr addrspace(271) %682, align 4, !dbg !763
  %683 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !708
  %684 = getelementptr inbounds nuw i8, ptr addrspace(271) %683, i32 312, !dbg !709
  %685 = load i32, ptr addrspace(271) %684, align 4, !dbg !709
  %686 = getelementptr %struct.HistResultReward, ptr addrspace(271) %683, i32 %685, !dbg !708
  %687 = getelementptr i8, ptr addrspace(271) %686, i32 180, !dbg !710
  store i32 %633, ptr addrspace(271) %687, align 4, !dbg !764
  %688 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !712
  %689 = getelementptr inbounds nuw i8, ptr addrspace(271) %688, i32 312, !dbg !713
  %690 = load i32, ptr addrspace(271) %689, align 4, !dbg !714
  %691 = add nsw i32 %690, 1, !dbg !765
  store i32 %691, ptr addrspace(271) %689, align 4, !dbg !766
  %692 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !717
  %693 = getelementptr %struct.SaveSlot, ptr addrspace(271) %692, i32 %668, !dbg !718
  %694 = getelementptr i8, ptr addrspace(271) %693, i32 20, !dbg !719
  %695 = load i32, ptr addrspace(271) %694, align 4, !dbg !720
  %696 = or i32 %695, %674, !dbg !767
  store i32 %696, ptr addrspace(271) %694, align 4, !dbg !768
  %697 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !723
  %698 = getelementptr %struct.SaveSlot, ptr addrspace(271) %697, i32 %668, !dbg !724
  %699 = getelementptr i8, ptr addrspace(271) %698, i32 28, !dbg !724
  %700 = load i32, ptr addrspace(271) %699, align 4, !dbg !725
  %701 = or i32 %700, %674, !dbg !769
  store i32 %701, ptr addrspace(271) %699, align 4, !dbg !770
  %702 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !728
  %703 = getelementptr inbounds nuw i8, ptr addrspace(271) %702, i32 16, !dbg !729
  %704 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %703, i32 %668, !dbg !730
  %705 = load i32, ptr addrspace(271) %704, align 8, !dbg !731
  %706 = or i32 %705, 64, !dbg !771
  store i32 %706, ptr addrspace(271) %704, align 8, !dbg !772
  br label %707, !dbg !734

707:                                              ; preds = %677, %667, %632
    #dbg_value(i32 2, !280, !DIExpression(), !284)
  %708 = load i32, ptr addrspace(271) %120, align 4, !dbg !773
    #dbg_value(i32 %708, !282, !DIExpression(), !284)
  %709 = icmp sgt i32 %708, -1, !dbg !774
  br i1 %709, label %710, label %782, !dbg !775

710:                                              ; preds = %707
    #dbg_value(i32 %708, !206, !DIExpression(), !669)
    #dbg_value(ptr poison, !207, !DIExpression(), !669)
    #dbg_value(ptr poison, !208, !DIExpression(), !669)
  %711 = add nsw i32 %708, -20, !dbg !776
  %712 = icmp ult i32 %711, 4, !dbg !776
  br i1 %712, label %738, label %713, !dbg !776

713:                                              ; preds = %710
    #dbg_value(i32 %708, !206, !DIExpression(), !669)
    #dbg_value(i32 0, !275, !DIExpression(), !284)
    #dbg_value(i32 0, !276, !DIExpression(), !284)
    #dbg_value(i64 0, !213, !DIExpression(), !669)
  %714 = icmp samesign ult i32 %708, 3, !dbg !777
  br i1 %714, label %742, label %715, !dbg !778

715:                                              ; preds = %713
    #dbg_value(i32 1, !275, !DIExpression(), !284)
  %716 = add nsw i32 %708, -3, !dbg !779
    #dbg_value(i32 %716, !206, !DIExpression(), !669)
    #dbg_value(i64 1, !213, !DIExpression(), !669)
  %717 = icmp samesign ult i32 %708, 7, !dbg !780
  br i1 %717, label %742, label %718, !dbg !781

718:                                              ; preds = %715
    #dbg_value(i32 2, !275, !DIExpression(), !284)
  %719 = add nsw i32 %708, -7, !dbg !782
    #dbg_value(i32 %719, !206, !DIExpression(), !669)
    #dbg_value(i64 2, !213, !DIExpression(), !669)
  %720 = icmp samesign ult i32 %708, 14, !dbg !783
  br i1 %720, label %742, label %721, !dbg !784

721:                                              ; preds = %718
    #dbg_value(i32 3, !275, !DIExpression(), !284)
  %722 = add nsw i32 %708, -14, !dbg !785
    #dbg_value(i32 %722, !206, !DIExpression(), !669)
    #dbg_value(i64 3, !213, !DIExpression(), !669)
  %723 = icmp samesign ult i32 %708, 19, !dbg !786
  br i1 %723, label %742, label %724, !dbg !787

724:                                              ; preds = %721
    #dbg_value(i32 4, !275, !DIExpression(), !284)
  %725 = add nsw i32 %708, -19, !dbg !788
    #dbg_value(i32 %725, !206, !DIExpression(), !669)
    #dbg_value(i64 4, !213, !DIExpression(), !669)
  %726 = icmp samesign ult i32 %708, 35, !dbg !789
  br i1 %726, label %742, label %727, !dbg !790

727:                                              ; preds = %724
    #dbg_value(i32 5, !275, !DIExpression(), !284)
  %728 = add nsw i32 %708, -35, !dbg !791
    #dbg_value(i32 %728, !206, !DIExpression(), !669)
    #dbg_value(i64 5, !213, !DIExpression(), !669)
  %729 = icmp samesign ult i32 %708, 40, !dbg !792
  br i1 %729, label %742, label %730, !dbg !793

730:                                              ; preds = %727
    #dbg_value(i32 6, !275, !DIExpression(), !284)
  %731 = add nsw i32 %708, -40, !dbg !794
    #dbg_value(i32 %731, !206, !DIExpression(), !669)
    #dbg_value(i64 6, !213, !DIExpression(), !669)
  %732 = icmp samesign ult i32 %708, 44, !dbg !795
  br i1 %732, label %742, label %733, !dbg !796

733:                                              ; preds = %730
    #dbg_value(i32 7, !275, !DIExpression(), !284)
    #dbg_value(i32 %708, !206, !DIExpression(DW_OP_constu, 44, DW_OP_minus, DW_OP_stack_value), !669)
    #dbg_value(i64 7, !213, !DIExpression(), !669)
  %734 = icmp samesign ult i32 %708, 48, !dbg !797
  %735 = select i1 %734, i32 7, i32 8, !dbg !798
  %736 = select i1 %734, i32 -44, i32 -48, !dbg !798
  %737 = add nsw i32 %736, %708, !dbg !798
  br label %742, !dbg !798

738:                                              ; preds = %710
  %739 = zext nneg i32 %711 to i64, !dbg !776
  %740 = getelementptr inbounds nuw i32, ptr @switch.table.HistResult_BuildRewards.8, i64 %739, !dbg !776
  %741 = load i32, ptr %740, align 4, !dbg !776
  br label %742, !dbg !776

742:                                              ; preds = %738, %733, %730, %727, %724, %721, %718, %715, %713
  %743 = phi i32 [ 0, %713 ], [ 1, %715 ], [ 2, %718 ], [ 3, %721 ], [ 4, %724 ], [ 5, %727 ], [ 6, %730 ], [ %735, %733 ], [ 4, %738 ], !dbg !669
  %744 = phi i32 [ %708, %713 ], [ %716, %715 ], [ %719, %718 ], [ %722, %721 ], [ %725, %724 ], [ %728, %727 ], [ %731, %730 ], [ %737, %733 ], [ %741, %738 ]
    #dbg_value(i32 %743, !275, !DIExpression(), !284)
    #dbg_value(i32 %744, !276, !DIExpression(), !284)
  %745 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !695
  %746 = getelementptr %struct.SaveSlot, ptr addrspace(271) %745, i32 %743, !dbg !697
  %747 = getelementptr i8, ptr addrspace(271) %746, i32 20, !dbg !698
  %748 = load i32, ptr addrspace(271) %747, align 4, !dbg !697
  %749 = shl nuw i32 1, %744, !dbg !699
  %750 = and i32 %748, %749, !dbg !700
  %751 = icmp eq i32 %750, 0, !dbg !799
  br i1 %751, label %752, label %782, !dbg !800

752:                                              ; preds = %742
  %753 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !703
  %754 = getelementptr inbounds nuw i8, ptr addrspace(271) %753, i32 176, !dbg !705
  %755 = getelementptr inbounds nuw i8, ptr addrspace(271) %753, i32 312, !dbg !706
  %756 = load i32, ptr addrspace(271) %755, align 4, !dbg !706
  %757 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %754, i32 %756, !dbg !703
  store i32 8, ptr addrspace(271) %757, align 4, !dbg !801
  %758 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !708
  %759 = getelementptr inbounds nuw i8, ptr addrspace(271) %758, i32 312, !dbg !709
  %760 = load i32, ptr addrspace(271) %759, align 4, !dbg !709
  %761 = getelementptr %struct.HistResultReward, ptr addrspace(271) %758, i32 %760, !dbg !708
  %762 = getelementptr i8, ptr addrspace(271) %761, i32 180, !dbg !710
  store i32 %708, ptr addrspace(271) %762, align 4, !dbg !802
  %763 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !712
  %764 = getelementptr inbounds nuw i8, ptr addrspace(271) %763, i32 312, !dbg !713
  %765 = load i32, ptr addrspace(271) %764, align 4, !dbg !714
  %766 = add nsw i32 %765, 1, !dbg !803
  store i32 %766, ptr addrspace(271) %764, align 4, !dbg !804
  %767 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !717
  %768 = getelementptr %struct.SaveSlot, ptr addrspace(271) %767, i32 %743, !dbg !718
  %769 = getelementptr i8, ptr addrspace(271) %768, i32 20, !dbg !719
  %770 = load i32, ptr addrspace(271) %769, align 4, !dbg !720
  %771 = or i32 %770, %749, !dbg !805
  store i32 %771, ptr addrspace(271) %769, align 4, !dbg !806
  %772 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !723
  %773 = getelementptr %struct.SaveSlot, ptr addrspace(271) %772, i32 %743, !dbg !724
  %774 = getelementptr i8, ptr addrspace(271) %773, i32 28, !dbg !724
  %775 = load i32, ptr addrspace(271) %774, align 4, !dbg !725
  %776 = or i32 %775, %749, !dbg !807
  store i32 %776, ptr addrspace(271) %774, align 4, !dbg !808
  %777 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !728
  %778 = getelementptr inbounds nuw i8, ptr addrspace(271) %777, i32 16, !dbg !729
  %779 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %778, i32 %743, !dbg !730
  %780 = load i32, ptr addrspace(271) %779, align 8, !dbg !731
  %781 = or i32 %780, 64, !dbg !809
  store i32 %781, ptr addrspace(271) %779, align 8, !dbg !810
  br label %782, !dbg !734

782:                                              ; preds = %752, %742, %707
    #dbg_value(i32 3, !280, !DIExpression(), !284)
  %783 = tail call ptr @BattleResult_GetPtr() #6, !dbg !811
  %784 = getelementptr inbounds nuw i8, ptr %783, i64 68, !dbg !812
  %785 = load i32, ptr %784, align 4, !dbg !812
    #dbg_value(i32 %785, !282, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !284)
  %786 = icmp sgt i32 %785, 0, !dbg !813
  br i1 %786, label %787, label %808, !dbg !815

787:                                              ; preds = %782
  %788 = add nsw i32 %785, -1, !dbg !816
    #dbg_value(i32 %788, !282, !DIExpression(), !284)
  %789 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !817
  %790 = getelementptr inbounds nuw i8, ptr addrspace(271) %789, i32 176, !dbg !819
  %791 = getelementptr inbounds nuw i8, ptr addrspace(271) %789, i32 312, !dbg !820
  %792 = load i32, ptr addrspace(271) %791, align 4, !dbg !820
  %793 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %790, i32 %792, !dbg !817
  store i32 9, ptr addrspace(271) %793, align 4, !dbg !821
  %794 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !822
  %795 = getelementptr inbounds nuw i8, ptr addrspace(271) %794, i32 312, !dbg !823
  %796 = load i32, ptr addrspace(271) %795, align 4, !dbg !823
  %797 = getelementptr %struct.HistResultReward, ptr addrspace(271) %794, i32 %796, !dbg !822
  %798 = getelementptr i8, ptr addrspace(271) %797, i32 180, !dbg !824
  store i32 %788, ptr addrspace(271) %798, align 4, !dbg !825
  %799 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !826
  %800 = getelementptr inbounds nuw i8, ptr addrspace(271) %799, i32 312, !dbg !827
  %801 = load i32, ptr addrspace(271) %800, align 4, !dbg !828
  %802 = add nsw i32 %801, 1, !dbg !829
  store i32 %802, ptr addrspace(271) %800, align 4, !dbg !830
  %803 = shl nuw i32 1, %788, !dbg !831
  %804 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !832
  %805 = getelementptr inbounds nuw i8, ptr addrspace(271) %804, i32 8, !dbg !833
  %806 = load i32, ptr addrspace(271) %805, align 8, !dbg !834
  %807 = or i32 %806, %803, !dbg !835
  store i32 %807, ptr addrspace(271) %805, align 8, !dbg !836
  br label %808, !dbg !837

808:                                              ; preds = %782, %787, %32, %35
  ret void, !dbg !838
}

; Function Attrs: noimplicitfloat
declare !dbg !839 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !843 dso_local i32 @Port_StoryGrantedBall() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !846 dso_local i32 @Port_StoryUnlockedChapter() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !847 dso_local void @Save_AddItem(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local ptr @BattleResult_GetPtr() local_unnamed_addr #3

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @HistResult_IsMenuCleared() local_unnamed_addr #4 !dbg !862 {
    #dbg_value(i32 1, !867, !DIExpression(), !869)
    #dbg_value(i32 0, !868, !DIExpression(), !869)
  %1 = load ptr addrspace(271), ptr @gProgress, align 4
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 52
  %3 = load i32, ptr addrspace(271) %2, align 4
  %4 = sext i32 %3 to i64
  %5 = getelementptr inbounds i32, ptr @__const.HistResult_IsMenuCleared.count, i64 %4
  %6 = load i32, ptr %5, align 4
  %7 = load ptr addrspace(271), ptr @gSaveData, align 4
  %8 = getelementptr %struct.SaveSlot, ptr addrspace(271) %7, i32 %3
  %9 = getelementptr i8, ptr addrspace(271) %8, i32 24
  %10 = load i32, ptr addrspace(271) %9, align 4
  %11 = tail call i32 @llvm.smax.i32(i32 %6, i32 1), !dbg !870
  br label %15, !dbg !870

12:                                               ; preds = %15
  %13 = add nuw nsw i32 %16, 1, !dbg !871
    #dbg_value(i32 %13, !868, !DIExpression(), !869)
  %14 = icmp eq i32 %13, %11, !dbg !873
  br i1 %14, label %20, label %15, !dbg !874, !llvm.loop !875

15:                                               ; preds = %0, %12
  %16 = phi i32 [ 0, %0 ], [ %13, %12 ]
    #dbg_value(i32 %16, !868, !DIExpression(), !869)
  %17 = shl nuw i32 1, %16, !dbg !878
  %18 = and i32 %10, %17, !dbg !881
  %19 = icmp eq i32 %18, 0, !dbg !882
    #dbg_value(i32 %16, !868, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !869)
  br i1 %19, label %20, label %12, !dbg !883

20:                                               ; preds = %12, %15
  %21 = phi i32 [ 1, %12 ], [ 0, %15 ]
    #dbg_value(i32 %21, !867, !DIExpression(), !869)
  ret i32 %21, !dbg !884
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_Init(i32 noundef %0) local_unnamed_addr #2 !dbg !885 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !891
    #dbg_assign(i1 poison, !888, !DIExpression(), !891, ptr %2, !DIExpression(), !892)
    #dbg_value(i32 %0, !887, !DIExpression(), !892)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !893
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !894, !DIAssignID !895
    #dbg_assign(ptr addrspace(271) null, !888, !DIExpression(), !895, ptr %2, !DIExpression(), !892)
  %3 = tail call i32 @BattleResult_GetFlags() #6, !dbg !896
    #dbg_value(i32 %3, !889, !DIExpression(), !892)
  %4 = tail call i32 @Port_StoryActive() #6, !dbg !897
  %5 = icmp eq i32 %4, 0, !dbg !898
  br i1 %5, label %6, label %7, !dbg !899

6:                                                ; preds = %1
  store i32 0, ptr @sPortHistoryOutcome, align 4, !dbg !900
  br label %13, !dbg !901

7:                                                ; preds = %1
  %8 = tail call i32 @Port_StoryLastOutcome(ptr noundef null, ptr noundef nonnull @sPortHistoryZeni) #6, !dbg !903
  %9 = freeze i32 %8, !dbg !904
  store i32 %9, ptr @sPortHistoryOutcome, align 4, !dbg !905
  %10 = icmp eq i32 %9, 0, !dbg !904
  %11 = icmp ult i32 %9, 3, !dbg !906
  %12 = zext i1 %11 to i32, !dbg !906
  br i1 %10, label %13, label %14, !dbg !901

13:                                               ; preds = %6, %7
  br label %14, !dbg !906

14:                                               ; preds = %7, %13
  %15 = phi i32 [ %3, %13 ], [ %12, %7 ], !dbg !906
    #dbg_value(i32 %15, !889, !DIExpression(), !892)
  %16 = tail call ptr @Heap_Alloc(i32 noundef 320, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !907
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !908
  store ptr addrspace(271) %17, ptr @gHistResult, align 4, !dbg !909
  %18 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 320) #6, !dbg !910
  %19 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !911
  %20 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %0, !dbg !912
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !912
  %22 = and i32 %21, -4, !dbg !913
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 %22, !dbg !914
  %24 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !915
  store ptr addrspace(271) %23, ptr addrspace(271) %24, align 4, !dbg !916
  %25 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !917
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !918
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !917
  %28 = tail call ptr @Sprite_Unpack(ptr noundef %27, ptr noundef null, ptr noundef null) #6, !dbg !919
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !920
  %30 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !921
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !922
  store ptr addrspace(271) %29, ptr addrspace(271) %31, align 4, !dbg !923
  %32 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !924
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !925
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !925
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 52, !dbg !926
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !926
  %37 = add i32 %34, 16, !dbg !927
  %38 = add i32 %37, %36, !dbg !928
  %39 = tail call ptr @File_LoadSync(i32 noundef %38, ptr noundef null, i32 noundef 0) #6, !dbg !929
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !930
  %41 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !931
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 8, !dbg !932
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !933
  %43 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !934
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 8, !dbg !935
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !935
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !934
  %47 = tail call ptr @Sprite_Unpack(ptr noundef %46, ptr noundef null, ptr noundef null) #6, !dbg !936
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !937
  %49 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !938
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !939
  store ptr addrspace(271) %48, ptr addrspace(271) %50, align 4, !dbg !940
  %51 = and i32 %15, 1, !dbg !941
  %52 = icmp eq i32 %51, 0, !dbg !943
  br i1 %52, label %69, label %53, !dbg !944

53:                                               ; preds = %14
  %54 = tail call i32 @Rand_Range(i32 noundef 3) #6, !dbg !945
    #dbg_value(i32 %54, !890, !DIExpression(), !892)
  %55 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !947
  %56 = icmp eq i32 %55, 0, !dbg !949
  br i1 %56, label %57, label %74, !dbg !950

57:                                               ; preds = %53
  %58 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !951
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 56, !dbg !952
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !952
  %61 = shl nuw i32 1, %60, !dbg !953
  %62 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !954
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 52, !dbg !955
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !955
  %65 = getelementptr %struct.SaveSlot, ptr addrspace(271) %62, i32 %64, !dbg !956
  %66 = getelementptr i8, ptr addrspace(271) %65, i32 24, !dbg !956
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !957
  %68 = or i32 %67, %61, !dbg !958
  store i32 %68, ptr addrspace(271) %66, align 4, !dbg !959
  br label %74, !dbg !956

69:                                               ; preds = %14
    #dbg_value(i32 3, !890, !DIExpression(), !892)
  %70 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !960
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 128, !dbg !962
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !963
  %73 = or i32 %72, 32, !dbg !964
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !965
  br label %74

74:                                               ; preds = %53, %57, %69
  %75 = phi i32 [ %54, %53 ], [ %54, %57 ], [ 3, %69 ], !dbg !966
    #dbg_value(i32 %75, !890, !DIExpression(), !892)
  %76 = add nsw i32 %75, 1022, !dbg !967
  %77 = tail call ptr @File_LoadSync(i32 noundef %76, ptr noundef null, i32 noundef 0) #6, !dbg !968
  %78 = addrspacecast ptr %77 to ptr addrspace(271), !dbg !969
  %79 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !970
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !971
  store ptr addrspace(271) %78, ptr addrspace(271) %80, align 4, !dbg !972
  %81 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !973
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !974
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !974
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !973
  %85 = tail call ptr @Sprite_Unpack(ptr noundef %84, ptr noundef null, ptr noundef null) #6, !dbg !975
  %86 = addrspacecast ptr %85 to ptr addrspace(271), !dbg !976
  %87 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !977
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 20, !dbg !978
  store ptr addrspace(271) %86, ptr addrspace(271) %88, align 4, !dbg !979
  %89 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !980
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 20, !dbg !981
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !982
  store ptr addrspace(271) %91, ptr %2, align 4, !dbg !983, !DIAssignID !984
    #dbg_assign(ptr addrspace(271) %91, !888, !DIExpression(), !984, ptr %2, !DIExpression(), !892)
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !985
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %92, ptr noundef %92) #6, !dbg !986
  switch i32 %75, label %120 [
    i32 0, label %93
    i32 1, label %103
    i32 2, label %107
    i32 3, label %111
  ], !dbg !987

93:                                               ; preds = %74
  %94 = load ptr addrspace(271), ptr %2, align 4, !dbg !988
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !990
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !990
  %97 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !991
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 112, !dbg !991
  store ptr addrspace(271) %96, ptr addrspace(271) %98, align 4, !dbg !992
  %99 = load ptr addrspace(271), ptr %2, align 4, !dbg !993
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 16, !dbg !994
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !994
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 64, !dbg !995
  br label %115, !dbg !996

103:                                              ; preds = %74
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !997
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !998
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !998
  br label %115, !dbg !999

107:                                              ; preds = %74
  %108 = load ptr addrspace(271), ptr %2, align 4, !dbg !1000
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !1001
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !1001
  br label %115, !dbg !1002

111:                                              ; preds = %74
  %112 = load ptr addrspace(271), ptr %2, align 4, !dbg !1003
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 16, !dbg !1004
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !1004
  br label %115, !dbg !1005

115:                                              ; preds = %93, %103, %107, %111
  %116 = phi i32 [ 124, %111 ], [ 120, %107 ], [ 116, %103 ], [ 108, %93 ]
  %117 = phi ptr addrspace(271) [ %114, %111 ], [ %110, %107 ], [ %106, %103 ], [ %102, %93 ]
  %118 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1006
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 %116, !dbg !1006
  store ptr addrspace(271) %117, ptr addrspace(271) %119, align 4, !dbg !1006
  br label %120, !dbg !1007

120:                                              ; preds = %115, %74
  %121 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1007
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !1008
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !1008
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 4, !dbg !1009
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1009
  %126 = and i32 %125, -4, !dbg !1010
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 %126, !dbg !1011
  store ptr addrspace(271) %127, ptr %2, align 4, !dbg !1012, !DIAssignID !1013
    #dbg_assign(ptr addrspace(271) %127, !888, !DIExpression(), !1013, ptr %2, !DIExpression(), !892)
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1014
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %128, ptr noundef %128) #6, !dbg !1015
  %129 = load ptr addrspace(271), ptr %2, align 4, !dbg !1016
  %130 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1017
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 68, !dbg !1018
  store ptr addrspace(271) %129, ptr addrspace(271) %131, align 4, !dbg !1019
  %132 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1020
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 12, !dbg !1021
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !1021
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 8, !dbg !1022
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1022
  %137 = and i32 %136, -4, !dbg !1023
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 %137, !dbg !1024
  store ptr addrspace(271) %138, ptr %2, align 4, !dbg !1025, !DIAssignID !1026
    #dbg_assign(ptr addrspace(271) %138, !888, !DIExpression(), !1026, ptr %2, !DIExpression(), !892)
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !1027
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %139, ptr noundef %139) #6, !dbg !1028
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !1029
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !1030
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !1030
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 64, !dbg !1031
  %144 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1032
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 88, !dbg !1032
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !1033
  %146 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1034
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !1035
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !1035
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 8, !dbg !1036
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !1036
  %151 = and i32 %150, -4, !dbg !1037
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 %151, !dbg !1038
  store ptr addrspace(271) %152, ptr %2, align 4, !dbg !1039, !DIAssignID !1040
    #dbg_assign(ptr addrspace(271) %152, !888, !DIExpression(), !1040, ptr %2, !DIExpression(), !892)
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1041
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %153, ptr noundef %153) #6, !dbg !1042
  %154 = load ptr addrspace(271), ptr %2, align 4, !dbg !1043
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 16, !dbg !1044
  %156 = load ptr addrspace(271), ptr addrspace(271) %155, align 4, !dbg !1044
  %157 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1045
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 84, !dbg !1045
  store ptr addrspace(271) %156, ptr addrspace(271) %158, align 4, !dbg !1046
  %159 = load ptr addrspace(271), ptr %2, align 4, !dbg !1047
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !1048
  %161 = load ptr addrspace(271), ptr addrspace(271) %160, align 4, !dbg !1048
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 64, !dbg !1049
  %163 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1050
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 72, !dbg !1051
  store ptr addrspace(271) %162, ptr addrspace(271) %164, align 4, !dbg !1052
  %165 = load ptr addrspace(271), ptr %2, align 4, !dbg !1053
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 16, !dbg !1054
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !1054
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 128, !dbg !1055
  %169 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1056
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 76, !dbg !1056
  store ptr addrspace(271) %168, ptr addrspace(271) %170, align 4, !dbg !1057
  %171 = load ptr addrspace(271), ptr %2, align 4, !dbg !1058
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 16, !dbg !1059
  %173 = load ptr addrspace(271), ptr addrspace(271) %172, align 4, !dbg !1059
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 192, !dbg !1060
  %175 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1061
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 104, !dbg !1061
  store ptr addrspace(271) %174, ptr addrspace(271) %176, align 4, !dbg !1062
  %177 = load ptr addrspace(271), ptr %2, align 4, !dbg !1063
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 16, !dbg !1064
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1064
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 256, !dbg !1065
  %181 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1066
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 92, !dbg !1066
  store ptr addrspace(271) %180, ptr addrspace(271) %182, align 4, !dbg !1067
  %183 = load ptr addrspace(271), ptr %2, align 4, !dbg !1068
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 16, !dbg !1069
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !1069
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 320, !dbg !1070
  %187 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1071
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 100, !dbg !1071
  store ptr addrspace(271) %186, ptr addrspace(271) %188, align 4, !dbg !1072
  %189 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1073
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 4, !dbg !1074
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !1074
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 12, !dbg !1075
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !1075
  %194 = and i32 %193, -4, !dbg !1076
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 %194, !dbg !1077
  store ptr addrspace(271) %195, ptr %2, align 4, !dbg !1078, !DIAssignID !1079
    #dbg_assign(ptr addrspace(271) %195, !888, !DIExpression(), !1079, ptr %2, !DIExpression(), !892)
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !1080
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %196, ptr noundef %196) #6, !dbg !1081
  %197 = load ptr addrspace(271), ptr %2, align 4, !dbg !1082
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 16, !dbg !1083
  %199 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !1083
  %200 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1084
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 96, !dbg !1084
  store ptr addrspace(271) %199, ptr addrspace(271) %201, align 4, !dbg !1085
  %202 = load ptr addrspace(271), ptr %2, align 4, !dbg !1086
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 16, !dbg !1087
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !1087
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 64, !dbg !1088
  %206 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1089
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 80, !dbg !1089
  store ptr addrspace(271) %205, ptr addrspace(271) %207, align 4, !dbg !1090
  %208 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1091
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 24, !dbg !1092
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !1093
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 4, !dbg !1094
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !1094
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !1095
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !1095
  %215 = and i32 %214, -4, !dbg !1096
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 %215, !dbg !1097
  %217 = addrspacecast ptr addrspace(271) %216 to ptr, !dbg !1098
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 72, !dbg !1099
  %219 = addrspacecast ptr addrspace(271) %218 to ptr, !dbg !1100
  call void @Flash_Create(ptr noundef %210, ptr noundef %217, ptr noundef %219) #6, !dbg !1101
  %220 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1102
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 24, !dbg !1103
  %222 = addrspacecast ptr addrspace(271) %221 to ptr, !dbg !1104
  call void @Flash_Play(ptr noundef %222, i32 noundef 1) #6, !dbg !1105
  %223 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1106
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 4, !dbg !1107
  %225 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !1107
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 20, !dbg !1108
  %227 = load i32, ptr addrspace(271) %226, align 4, !dbg !1108
  %228 = and i32 %227, -4, !dbg !1109
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 %228, !dbg !1110
  %230 = addrspacecast ptr addrspace(271) %229 to ptr, !dbg !1111
  call void @GetWin_Init(ptr noundef %230, i32 noundef 1) #6, !dbg !1112
  %231 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1113
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 128, !dbg !1115
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !1115
  %234 = and i32 %233, 32, !dbg !1116
  %235 = icmp eq i32 %234, 0, !dbg !1117
  br i1 %235, label %238, label %236, !dbg !1118

236:                                              ; preds = %120
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 152, !dbg !1119
  store i32 0, ptr addrspace(271) %237, align 4, !dbg !1121
  call void @StreamSe_PlayPausedDefault(i32 noundef 0, i32 noundef 68552) #6, !dbg !1122
  br label %270, !dbg !1123

238:                                              ; preds = %120
  %239 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !1124
  %240 = icmp eq i32 %239, 0, !dbg !1127
  br i1 %240, label %241, label %267, !dbg !1128

241:                                              ; preds = %238
    #dbg_value(i32 1, !867, !DIExpression(), !1129)
    #dbg_value(i32 0, !868, !DIExpression(), !1129)
  %242 = load ptr addrspace(271), ptr @gProgress, align 4
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 52
  %244 = load i32, ptr addrspace(271) %243, align 4
  %245 = sext i32 %244 to i64
  %246 = getelementptr inbounds i32, ptr @__const.HistResult_IsMenuCleared.count, i64 %245
  %247 = load i32, ptr %246, align 4
  %248 = load ptr addrspace(271), ptr @gSaveData, align 4
  %249 = getelementptr %struct.SaveSlot, ptr addrspace(271) %248, i32 %244
  %250 = getelementptr i8, ptr addrspace(271) %249, i32 24
  %251 = load i32, ptr addrspace(271) %250, align 4
  %252 = call i32 @llvm.smax.i32(i32 %247, i32 1), !dbg !1131
  br label %256, !dbg !1131

253:                                              ; preds = %256
  %254 = add nuw nsw i32 %257, 1, !dbg !1132
    #dbg_value(i32 %254, !868, !DIExpression(), !1129)
  %255 = icmp eq i32 %254, %252, !dbg !1133
  br i1 %255, label %261, label %256, !dbg !1134, !llvm.loop !1135

256:                                              ; preds = %253, %241
  %257 = phi i32 [ 0, %241 ], [ %254, %253 ]
    #dbg_value(i32 %257, !868, !DIExpression(), !1129)
  %258 = shl nuw i32 1, %257, !dbg !1138
  %259 = and i32 %258, %251, !dbg !1139
  %260 = icmp eq i32 %259, 0, !dbg !1140
    #dbg_value(i32 %257, !868, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1129)
  br i1 %260, label %267, label %253, !dbg !1141

261:                                              ; preds = %253
    #dbg_value(i32 1, !867, !DIExpression(), !1129)
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 16, !dbg !1142
  %263 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %262, i32 %244, !dbg !1143
  %264 = load i32, ptr addrspace(271) %263, align 8, !dbg !1144
  %265 = and i32 %264, 4, !dbg !1145
  %266 = icmp eq i32 %265, 0, !dbg !1146
  br i1 %266, label %268, label %267, !dbg !1147

267:                                              ; preds = %256, %261, %238
  br label %268

268:                                              ; preds = %261, %267
  %269 = phi i32 [ 68551, %267 ], [ 68553, %261 ]
  call void @StreamSe_PlayPausedDefault(i32 noundef 0, i32 noundef %269) #6, !dbg !1148
  call void @HistResult_BuildRewards() #8, !dbg !1149
  br label %270

270:                                              ; preds = %268, %236
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1150
  ret void, !dbg !1151
}

; Function Attrs: noimplicitfloat
declare !dbg !1152 dso_local i32 @BattleResult_GetFlags() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1153 dso_local i32 @Port_StoryActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1154 dso_local i32 @Port_StoryLastOutcome(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1158 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1161 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1164 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1167 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1170 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1173 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1177 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1180 dso_local void @GetWin_Init(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1183 dso_local void @StreamSe_PlayPausedDefault(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_Term() local_unnamed_addr #2 !dbg !1186 {
  tail call void @GetWin_Term() #6, !dbg !1189
    #dbg_value(i32 0, !1188, !DIExpression(), !1190)
    #dbg_value(i32 poison, !1188, !DIExpression(), !1190)
  %1 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1191
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !1194
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1195
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !1196
    #dbg_value(i32 poison, !1188, !DIExpression(), !1190)
  %4 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1197
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1199
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1199
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1200
  br i1 %7, label %13, label %8, !dbg !1201

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1202
  tail call void @Heap_Free(ptr noundef %9) #6, !dbg !1204
  %10 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1205
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !1206
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1207
  %12 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1208
  br label %13, !dbg !1210

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !1208
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1211
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1211
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1212
  br i1 %17, label %23, label %18, !dbg !1213

18:                                               ; preds = %13
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1214
  tail call void @Heap_Free(ptr noundef %19) #6, !dbg !1216
  %20 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1217
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !1218
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !1219
  %22 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1220
  br label %23, !dbg !1222

23:                                               ; preds = %18, %13
  %24 = phi ptr addrspace(271) [ %22, %18 ], [ %14, %13 ], !dbg !1220
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !1223
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1223
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !1224
  br i1 %27, label %33, label %28, !dbg !1225

28:                                               ; preds = %23
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1226
  tail call void @Heap_Free(ptr noundef %29) #6, !dbg !1228
  %30 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1229
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !1230
  store ptr addrspace(271) null, ptr addrspace(271) %31, align 4, !dbg !1231
  %32 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1232
  br label %33, !dbg !1234

33:                                               ; preds = %28, %23
  %34 = phi ptr addrspace(271) [ %32, %28 ], [ %24, %23 ], !dbg !1232
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !1235
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !1235
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !1236
  br i1 %37, label %43, label %38, !dbg !1237

38:                                               ; preds = %33
  %39 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1238
  tail call void @Heap_Free(ptr noundef %39) #6, !dbg !1240
  %40 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1241
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !1242
  store ptr addrspace(271) null, ptr addrspace(271) %41, align 4, !dbg !1243
  %42 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1244
  br label %43, !dbg !1246

43:                                               ; preds = %38, %33
  %44 = phi ptr addrspace(271) [ %42, %38 ], [ %34, %33 ], !dbg !1244
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !1247
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !1247
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !1248
  br i1 %47, label %53, label %48, !dbg !1249

48:                                               ; preds = %43
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1250
  tail call void @Heap_Free(ptr noundef %49) #6, !dbg !1252
  %50 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1253
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !1254
  store ptr addrspace(271) null, ptr addrspace(271) %51, align 4, !dbg !1255
  %52 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1256
  br label %53, !dbg !1258

53:                                               ; preds = %48, %43
  %54 = phi ptr addrspace(271) [ %52, %48 ], [ %44, %43 ], !dbg !1256
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !1259
  br i1 %55, label %58, label %56, !dbg !1260

56:                                               ; preds = %53
  %57 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1261
  tail call void @Heap_Free(ptr noundef %57) #6, !dbg !1263
  store ptr addrspace(271) null, ptr @gHistResult, align 4, !dbg !1264
  br label %58, !dbg !1265

58:                                               ; preds = %56, %53
  ret void, !dbg !1266
}

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local void @GetWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_Draw() local_unnamed_addr #2 !dbg !1274 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1305
    #dbg_assign(i1 poison, !1276, !DIExpression(), !1305, ptr %1, !DIExpression(), !1306)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1307
    #dbg_assign(i1 poison, !1282, !DIExpression(), !1307, ptr %2, !DIExpression(), !1306)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1308
    #dbg_assign(i1 poison, !1291, !DIExpression(), !1308, ptr %3, !DIExpression(), !1306)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #7, !dbg !1309
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1310
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !1311
  %4 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1312
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !1313
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1313
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1312
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #6, !dbg !1314
  %8 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1315
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 24, !dbg !1316
    #dbg_value(ptr addrspace(271) %9, !1296, !DIExpression(), !1306)
    #dbg_value(i32 0, !1295, !DIExpression(), !1306)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %14 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 1) #6, !dbg !1317
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1320
  %15 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1321
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 128, !dbg !1325
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1325
  %18 = and i32 %17, 32, !dbg !1326
  %19 = icmp eq i32 %18, 0, !dbg !1327
  br i1 %19, label %20, label %21, !dbg !1328

20:                                               ; preds = %0
  store i32 0, ptr %2, align 4, !dbg !1329, !DIAssignID !1331
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1331, ptr %2, !DIExpression(), !1306)
  store i32 0, ptr %11, align 4, !dbg !1332, !DIAssignID !1333
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1333, ptr %11, !DIExpression(), !1306)
  store i32 512, ptr %12, align 4, !dbg !1334, !DIAssignID !1335
    #dbg_assign(i32 512, !1282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1335, ptr %12, !DIExpression(), !1306)
  store i32 128, ptr %13, align 4, !dbg !1336, !DIAssignID !1337
    #dbg_assign(i32 128, !1282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1337, ptr %13, !DIExpression(), !1306)
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1338
  br label %21

21:                                               ; preds = %0, %20
  %22 = phi i32 [ 1, %20 ], [ 0, %0 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %22) #6, !dbg !1339
    #dbg_value(i32 1, !1295, !DIExpression(), !1306)
  %23 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef 2) #6, !dbg !1317
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1320
  %24 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1340
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 128, !dbg !1343
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1343
  %27 = and i32 %26, 32, !dbg !1344
  %28 = icmp eq i32 %27, 0, !dbg !1345
  br i1 %28, label %30, label %29, !dbg !1346

29:                                               ; preds = %21
  store i32 0, ptr %2, align 4, !dbg !1347, !DIAssignID !1349
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1349, ptr %2, !DIExpression(), !1306)
  store i32 128, ptr %11, align 4, !dbg !1350, !DIAssignID !1351
    #dbg_assign(i32 128, !1282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1351, ptr %11, !DIExpression(), !1306)
  store i32 512, ptr %12, align 4, !dbg !1352, !DIAssignID !1353
    #dbg_assign(i32 512, !1282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1353, ptr %12, !DIExpression(), !1306)
  store i32 256, ptr %13, align 4, !dbg !1354, !DIAssignID !1355
    #dbg_assign(i32 256, !1282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1355, ptr %13, !DIExpression(), !1306)
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1356
  br label %30, !dbg !1357

30:                                               ; preds = %21, %29
  %31 = phi i32 [ 1, %29 ], [ 0, %21 ]
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %31) #6, !dbg !1358
    #dbg_value(i32 0, !1295, !DIExpression(), !1306)
  store i32 0, ptr %2, align 4, !dbg !1359, !DIAssignID !1362
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1362, ptr %2, !DIExpression(), !1306)
  store i32 0, ptr %11, align 4, !dbg !1363, !DIAssignID !1364
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1364, ptr %11, !DIExpression(), !1306)
  store i32 512, ptr %12, align 4, !dbg !1365, !DIAssignID !1366
    #dbg_assign(i32 512, !1282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1366, ptr %12, !DIExpression(), !1306)
  store i32 32, ptr %13, align 4, !dbg !1367, !DIAssignID !1368
    #dbg_assign(i32 32, !1282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1368, ptr %13, !DIExpression(), !1306)
  %32 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef 1) #6, !dbg !1369
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1370
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1371
    #dbg_value(i32 1, !1295, !DIExpression(), !1306)
  store i32 0, ptr %2, align 4, !dbg !1372, !DIAssignID !1362
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1362, ptr %2, !DIExpression(), !1306)
  store i32 32, ptr %11, align 4, !dbg !1373, !DIAssignID !1364
    #dbg_assign(i32 32, !1282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1364, ptr %11, !DIExpression(), !1306)
  store i32 512, ptr %12, align 4, !dbg !1374, !DIAssignID !1366
    #dbg_assign(i32 512, !1282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1366, ptr %12, !DIExpression(), !1306)
  store i32 64, ptr %13, align 4, !dbg !1375, !DIAssignID !1368
    #dbg_assign(i32 64, !1282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1368, ptr %13, !DIExpression(), !1306)
  %33 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.1, i32 noundef 2) #6, !dbg !1369
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1370
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1371
    #dbg_value(i32 2, !1295, !DIExpression(), !1306)
  %34 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1376
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 148, !dbg !1377
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1377
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.2, i32 noundef 0, i32 noundef 4, i32 noundef %36, i32 noundef 64, i32 noundef 64, i32 noundef 0) #6, !dbg !1378
  %37 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !1379
  %38 = icmp eq i32 %37, 0, !dbg !1380
  br i1 %38, label %41, label %39, !dbg !1381

39:                                               ; preds = %30
  %40 = call i32 @Port_StoryBalanceAfter() #6, !dbg !1382
  br label %45, !dbg !1379

41:                                               ; preds = %30
  %42 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1383
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12328, !dbg !1384
  %44 = load i32, ptr addrspace(271) %43, align 8, !dbg !1384
  br label %45, !dbg !1379

45:                                               ; preds = %41, %39
  %46 = phi i32 [ %40, %39 ], [ %44, %41 ], !dbg !1385
    #dbg_value(i32 %46, !1298, !DIExpression(), !1386)
    #dbg_value(ptr @.str.3, !1300, !DIExpression(), !1386)
    #dbg_value(ptr addrspace(271) %9, !1302, !DIExpression(), !1386)
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.3, i32 noundef 0, i32 noundef 7, i32 noundef %46, i32 noundef 64, i32 noundef 64, i32 noundef 0) #6, !dbg !1387
    #dbg_assign(i1 poison, !1303, !DIExpression(), !1388, ptr poison, !DIExpression(), !1389)
  store i32 0, ptr %2, align 4, !dbg !1390, !DIAssignID !1391
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1391, ptr %2, !DIExpression(), !1306)
  store i32 0, ptr %11, align 4, !dbg !1392, !DIAssignID !1393
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1393, ptr %11, !DIExpression(), !1306)
  store i32 512, ptr %12, align 4, !dbg !1394, !DIAssignID !1395
    #dbg_assign(i32 512, !1282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1395, ptr %12, !DIExpression(), !1306)
  store i32 256, ptr %13, align 4, !dbg !1396, !DIAssignID !1397
    #dbg_assign(i32 256, !1282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1397, ptr %13, !DIExpression(), !1306)
    #dbg_value(i64 0, !1295, !DIExpression(), !1306)
  %47 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef 1) #6, !dbg !1398
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1401
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 32, i32 noundef 1) #6, !dbg !1402
  %48 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1403
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 160, !dbg !1404
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1405
  call void @FlashAnim_Scroll(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %50, ptr noundef null, float noundef 0xC031111100000000, float noundef 0.000000e+00) #6, !dbg !1406
    #dbg_value(i64 1, !1295, !DIExpression(), !1306)
  %51 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef 2) #6, !dbg !1398
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1401
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 32, i32 noundef 1) #6, !dbg !1402
  %52 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1403
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 164, !dbg !1403
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1405
  call void @FlashAnim_Scroll(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %54, ptr noundef null, float noundef 0xC031111100000000, float noundef 0.000000e+00) #6, !dbg !1406
    #dbg_value(i64 2, !1295, !DIExpression(), !1306)
  %55 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef 3) #6, !dbg !1398
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1401
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 32, i32 noundef 1) #6, !dbg !1402
  %56 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1403
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 168, !dbg !1403
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1405
  call void @FlashAnim_Scroll(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %58, ptr noundef null, float noundef 0xC021111100000000, float noundef 0.000000e+00) #6, !dbg !1406
    #dbg_value(i64 3, !1295, !DIExpression(), !1306)
  %59 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.4, i32 noundef 4) #6, !dbg !1398
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #6, !dbg !1401
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 32, i32 noundef 1) #6, !dbg !1402
  %60 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1403
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 172, !dbg !1403
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !1405
  call void @FlashAnim_Scroll(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef %62, ptr noundef null, float noundef 0xC021111100000000, float noundef 0.000000e+00) #6, !dbg !1406
    #dbg_value(i64 4, !1295, !DIExpression(), !1306)
  store i32 0, ptr %2, align 4, !dbg !1407, !DIAssignID !1408
    #dbg_assign(i32 0, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1408, ptr %2, !DIExpression(), !1306)
  %63 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1409
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 56, !dbg !1410
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1410
  %66 = srem i32 %65, 4, !dbg !1411
  %67 = shl nsw i32 %66, 6, !dbg !1412
  store i32 %67, ptr %11, align 4, !dbg !1413, !DIAssignID !1414
    #dbg_assign(i32 %67, !1282, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1414, ptr %11, !DIExpression(), !1306)
  store i32 512, ptr %12, align 4, !dbg !1415, !DIAssignID !1416
    #dbg_assign(i32 512, !1282, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1416, ptr %12, !DIExpression(), !1306)
  %68 = add nsw i32 %67, 64, !dbg !1417
  store i32 %68, ptr %13, align 4, !dbg !1418, !DIAssignID !1419
    #dbg_assign(i32 %68, !1282, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1419, ptr %13, !DIExpression(), !1306)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #6, !dbg !1420
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !1421
  %69 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1422
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 56, !dbg !1423
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1423
  %72 = sdiv i32 %71, 4, !dbg !1424
  call void @Flash_ClipSetTex(ptr noundef %10, ptr noundef nonnull %1, i32 noundef %72) #6, !dbg !1425
  %73 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !1426
  %74 = icmp eq i32 %73, 0, !dbg !1428
  br i1 %74, label %76, label %75, !dbg !1429

75:                                               ; preds = %45
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #6, !dbg !1430
  br label %76, !dbg !1430

76:                                               ; preds = %45, %75
    #dbg_value(i32 poison, !1295, !DIExpression(), !1306)
  %77 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1431
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 24, !dbg !1434
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1435
  call void @Flash_Draw(ptr noundef %79) #6, !dbg !1436
  call void @GetWin_Draw() #6, !dbg !1437
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !1438
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1438
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #7, !dbg !1438
  ret void, !dbg !1439
}

; Function Attrs: noimplicitfloat
declare !dbg !1440 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1443 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1448 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1452 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1455 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1459 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1462 dso_local i32 @Port_StoryBalanceAfter() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1463 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1467 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1470 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1471 dso_local void @GetWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_Update() local_unnamed_addr #2 !dbg !1472 {
    #dbg_value(i32 0, !1474, !DIExpression(), !1475)
    #dbg_value(i32 poison, !1474, !DIExpression(), !1475)
  %1 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1476
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !1479
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1480
  tail call void @Flash_Advance(ptr noundef %3) #6, !dbg !1481
    #dbg_value(i32 poison, !1474, !DIExpression(), !1475)
  %4 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1482
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 128, !dbg !1484
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1484
  %7 = and i32 %6, 64, !dbg !1485
  %8 = icmp eq i32 %7, 0, !dbg !1486
  br i1 %8, label %26, label %9, !dbg !1487

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 36, !dbg !1488
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1488
  %12 = and i32 %11, 1, !dbg !1491
  %13 = icmp eq i32 %12, 0, !dbg !1492
  br i1 %13, label %26, label %14, !dbg !1493

14:                                               ; preds = %9
  %15 = or i32 %6, 1, !dbg !1494
  store i32 %15, ptr addrspace(271) %5, align 4, !dbg !1496
  %16 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1497
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 128, !dbg !1498
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1499
  %19 = or i32 %18, 2, !dbg !1500
  store i32 %19, ptr addrspace(271) %17, align 4, !dbg !1501
  %20 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1502
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 136, !dbg !1503
  store i32 1, ptr addrspace(271) %21, align 4, !dbg !1504
  %22 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1505
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 128, !dbg !1506
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1507
  %25 = xor i32 %24, 64, !dbg !1508
  store i32 %25, ptr addrspace(271) %23, align 4, !dbg !1509
  br label %26, !dbg !1510

26:                                               ; preds = %9, %14, %0
  ret void, !dbg !1511
}

; Function Attrs: noimplicitfloat
declare !dbg !1512 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #2 !dbg !1513 {
    #dbg_value(ptr %0, !1517, !DIExpression(), !1518)
  %2 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1519
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !1521
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1521
  %5 = and i32 %4, 2, !dbg !1522
  %6 = icmp eq i32 %5, 0, !dbg !1523
  br i1 %6, label %56, label %7, !dbg !1524

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !1525
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1525
  %10 = and i32 %9, 4, !dbg !1527
  %11 = icmp eq i32 %10, 0, !dbg !1528
  br i1 %11, label %12, label %21, !dbg !1529

12:                                               ; preds = %7
  %13 = or disjoint i32 %9, 4, !dbg !1530
  store i32 %13, ptr addrspace(271) %8, align 4, !dbg !1532
  %14 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1533
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 128, !dbg !1535
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1535
  %17 = and i32 %16, 32, !dbg !1536
  %18 = icmp eq i32 %17, 0, !dbg !1537
  br i1 %18, label %19, label %21, !dbg !1538

19:                                               ; preds = %12
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 144, !dbg !1539
  store i32 1, ptr addrspace(271) %20, align 4, !dbg !1541
  br label %56, !dbg !1542

21:                                               ; preds = %12, %7
  %22 = phi i32 [ %16, %12 ], [ %9, %7 ]
  %23 = phi ptr addrspace(271) [ %14, %12 ], [ %2, %7 ], !dbg !1543
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 140, !dbg !1545
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1545
  %26 = icmp eq i32 %25, 0, !dbg !1546
  br i1 %26, label %27, label %56, !dbg !1547

27:                                               ; preds = %21
  %28 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1548
  %29 = and i32 %28, 512, !dbg !1550
  %30 = icmp eq i32 %29, 0, !dbg !1551
  br i1 %30, label %56, label %31, !dbg !1552

31:                                               ; preds = %27
  %32 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !1553
  %33 = icmp eq i32 %32, 0, !dbg !1556
  br i1 %33, label %34, label %51, !dbg !1557

34:                                               ; preds = %31
  %35 = and i32 %22, 32, !dbg !1558
  %36 = icmp eq i32 %35, 0, !dbg !1560
  br i1 %36, label %37, label %51, !dbg !1561

37:                                               ; preds = %34
  %38 = tail call i32 @HistResult_IsMenuCleared() #8, !dbg !1562
  %39 = icmp eq i32 %38, 0, !dbg !1564
  br i1 %39, label %51, label %40, !dbg !1565

40:                                               ; preds = %37
  %41 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1566
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !1569
  %43 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1570
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 52, !dbg !1571
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1571
  %46 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %42, i32 %45, !dbg !1572
  %47 = load i32, ptr addrspace(271) %46, align 8, !dbg !1573
  %48 = and i32 %47, 4, !dbg !1574
  %49 = icmp eq i32 %48, 0, !dbg !1575
  %50 = select i1 %49, i32 2, i32 1
  br label %51

51:                                               ; preds = %37, %40, %34, %31
  %52 = phi i32 [ 1, %31 ], [ %50, %40 ], [ 0, %34 ], [ 1, %37 ]
  store i32 %52, ptr %0, align 4, !dbg !1576
  %53 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1577
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 144, !dbg !1578
  store i32 51, ptr addrspace(271) %54, align 4, !dbg !1579
  %55 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1580
  br label %56, !dbg !1581

56:                                               ; preds = %21, %1, %19, %51, %27
  ret void, !dbg !1582
}

; Function Attrs: noimplicitfloat
declare !dbg !1583 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_UpdateState() local_unnamed_addr #2 !dbg !1586 {
  %1 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1587
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 144, !dbg !1589
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1589
  %4 = icmp eq i32 %3, 0, !dbg !1590
  br i1 %4, label %152, label %5, !dbg !1591

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 156, !dbg !1592
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1592
  %8 = icmp eq i32 %7, 0, !dbg !1594
  br i1 %8, label %9, label %152, !dbg !1595

9:                                                ; preds = %5
  switch i32 %3, label %152 [
    i32 1, label %10
    i32 2, label %11
    i32 4, label %39
    i32 3, label %85
    i32 5, label %91
    i32 51, label %92
    i32 52, label %100
    i32 53, label %123
    i32 56, label %123
    i32 54, label %131
    i32 55, label %143
    i32 57, label %144
  ], !dbg !1596

10:                                               ; preds = %9
  store i32 2, ptr addrspace(271) %2, align 4, !dbg !1597
  br label %152, !dbg !1599

11:                                               ; preds = %9
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1600
  %13 = and i32 %12, 512, !dbg !1602
  %14 = icmp eq i32 %13, 0, !dbg !1603
  br i1 %14, label %24, label %15, !dbg !1604

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 152, !dbg !1605
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1607
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 148, !dbg !1608
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !1609
  %19 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1610
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 144, !dbg !1611
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1612
  %22 = add nsw i32 %21, 1, !dbg !1613
  store i32 %22, ptr addrspace(271) %20, align 4, !dbg !1614
  %23 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1615
  br label %152, !dbg !1616

24:                                               ; preds = %11
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 148, !dbg !1617
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1619
  %27 = add nsw i32 %26, 33, !dbg !1620
  store i32 %27, ptr addrspace(271) %25, align 4, !dbg !1621
  %28 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1622
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 148, !dbg !1624
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1624
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 152, !dbg !1625
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1625
  %33 = icmp slt i32 %30, %32, !dbg !1626
  br i1 %33, label %152, label %34, !dbg !1627

34:                                               ; preds = %24
  store i32 %32, ptr addrspace(271) %29, align 4, !dbg !1628
  %35 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1630
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 144, !dbg !1631
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1632
  %38 = add nsw i32 %37, 1, !dbg !1633
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !1634
  br label %152, !dbg !1635

39:                                               ; preds = %9
  %40 = load i32, ptr @sPortHistoryOutcome, align 4, !dbg !1636
  %41 = icmp eq i32 %40, 0, !dbg !1638
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1639
  %43 = and i32 %42, 512, !dbg !1639
  %44 = icmp eq i32 %43, 0, !dbg !1639
  br i1 %41, label %63, label %45, !dbg !1640

45:                                               ; preds = %39
  br i1 %44, label %46, label %50, !dbg !1641

46:                                               ; preds = %45
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 148, !dbg !1644
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1644
  %49 = icmp slt i32 %48, 33, !dbg !1645
  br i1 %49, label %50, label %61, !dbg !1646

50:                                               ; preds = %46, %45
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 148, !dbg !1647
  store i32 0, ptr addrspace(271) %51, align 4, !dbg !1649
  %52 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1650
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 144, !dbg !1651
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1652
  %55 = add nsw i32 %54, 1, !dbg !1653
  store i32 %55, ptr addrspace(271) %53, align 4, !dbg !1654
  %56 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1655
  %57 = and i32 %56, 512, !dbg !1657
  %58 = icmp eq i32 %57, 0, !dbg !1658
  br i1 %58, label %152, label %59, !dbg !1659

59:                                               ; preds = %50
  %60 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1660
  br label %152, !dbg !1660

61:                                               ; preds = %46
  %62 = add nsw i32 %48, -33, !dbg !1661
  store i32 %62, ptr addrspace(271) %47, align 4, !dbg !1662
  br label %152

63:                                               ; preds = %39
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 148, !dbg !1663
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1663
  br i1 %44, label %74, label %66, !dbg !1665

66:                                               ; preds = %63
  tail call void @Save_AddMoney(i32 noundef %65) #6, !dbg !1666
  %67 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1668
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 148, !dbg !1669
  store i32 0, ptr addrspace(271) %68, align 4, !dbg !1670
  %69 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1671
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 144, !dbg !1672
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1673
  %72 = add nsw i32 %71, 1, !dbg !1674
  store i32 %72, ptr addrspace(271) %70, align 4, !dbg !1675
  %73 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1676
  br label %152, !dbg !1677

74:                                               ; preds = %63
  %75 = icmp slt i32 %65, 33, !dbg !1678
  br i1 %75, label %76, label %83, !dbg !1680

76:                                               ; preds = %74
  tail call void @Save_AddMoney(i32 noundef %65) #6, !dbg !1681
  %77 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1683
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 148, !dbg !1684
  store i32 0, ptr addrspace(271) %78, align 4, !dbg !1685
  %79 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1686
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 144, !dbg !1687
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1688
  %82 = add nsw i32 %81, 1, !dbg !1689
  store i32 %82, ptr addrspace(271) %80, align 4, !dbg !1690
  br label %152, !dbg !1691

83:                                               ; preds = %74
  %84 = add nsw i32 %65, -33, !dbg !1692
  store i32 %84, ptr addrspace(271) %64, align 4, !dbg !1694
  tail call void @Save_AddMoney(i32 noundef 33) #6, !dbg !1695
  br label %152

85:                                               ; preds = %9
  %86 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1696
  %87 = and i32 %86, 512, !dbg !1698
  %88 = icmp eq i32 %87, 0, !dbg !1699
  br i1 %88, label %152, label %89, !dbg !1700

89:                                               ; preds = %85
  store i32 4, ptr addrspace(271) %2, align 4, !dbg !1701
  %90 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1703
  br label %152, !dbg !1704

91:                                               ; preds = %9
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1705
  br label %152, !dbg !1706

92:                                               ; preds = %9
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !1707
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !1707
  %95 = icmp eq i32 %94, 0, !dbg !1709
  br i1 %95, label %96, label %97, !dbg !1710

96:                                               ; preds = %92
  store i32 57, ptr addrspace(271) %2, align 4, !dbg !1711
  br label %152, !dbg !1713

97:                                               ; preds = %92
  store i32 52, ptr addrspace(271) %2, align 4, !dbg !1714
  %98 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1716
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 316, !dbg !1717
  store i32 0, ptr addrspace(271) %99, align 4, !dbg !1718
  br label %152

100:                                              ; preds = %9
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 176, !dbg !1719
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 316, !dbg !1720
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !1720
  %104 = getelementptr inbounds %struct.HistResultReward, ptr addrspace(271) %101, i32 %103, !dbg !1721
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1722
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 4, !dbg !1723
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1723
  tail call void @GetWin_Setup(i32 noundef %105, i32 noundef %107) #6, !dbg !1724
  %108 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1725
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 316, !dbg !1727
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1727
  %111 = icmp eq i32 %110, 0, !dbg !1728
  br i1 %111, label %113, label %112, !dbg !1729

112:                                              ; preds = %100
  tail call void @GetWin_Next() #6, !dbg !1730
  br label %114, !dbg !1732

113:                                              ; preds = %100
  tail call void @GetWin_Open() #6, !dbg !1733
  br label %114

114:                                              ; preds = %113, %112
  %115 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1735
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 316, !dbg !1736
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1737
  %118 = add nsw i32 %117, 1, !dbg !1738
  store i32 %118, ptr addrspace(271) %116, align 4, !dbg !1739
  %119 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1740
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 144, !dbg !1741
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1742
  %122 = add nsw i32 %121, 1, !dbg !1743
  store i32 %122, ptr addrspace(271) %120, align 4, !dbg !1744
  br label %152, !dbg !1745

123:                                              ; preds = %9, %9
  %124 = tail call i32 @GetWin_IsAnimating() #6, !dbg !1746
  %125 = icmp eq i32 %124, 0, !dbg !1748
  br i1 %125, label %152, label %126, !dbg !1749

126:                                              ; preds = %123
  %127 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1750
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 144, !dbg !1752
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1753
  %130 = add nsw i32 %129, 1, !dbg !1754
  store i32 %130, ptr addrspace(271) %128, align 4, !dbg !1755
  br label %152, !dbg !1756

131:                                              ; preds = %9
  %132 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1757
  %133 = and i32 %132, 512, !dbg !1759
  %134 = icmp eq i32 %133, 0, !dbg !1760
  br i1 %134, label %152, label %135, !dbg !1761

135:                                              ; preds = %131
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 316, !dbg !1762
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1762
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 312, !dbg !1765
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1765
  %140 = icmp eq i32 %137, %139, !dbg !1766
  %141 = select i1 %140, i32 55, i32 52, !dbg !1767
  store i32 %141, ptr addrspace(271) %2, align 4, !dbg !1768
  %142 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1769
  br label %152, !dbg !1770

143:                                              ; preds = %9
  store i32 56, ptr addrspace(271) %2, align 4, !dbg !1771
  tail call void @GetWin_Close() #6, !dbg !1772
  br label %152, !dbg !1773

144:                                              ; preds = %9
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1774
  %145 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1775
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 128, !dbg !1776
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1777
  %148 = or i32 %147, 64, !dbg !1778
  store i32 %148, ptr addrspace(271) %146, align 4, !dbg !1779
  %149 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1780
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 24, !dbg !1781
  %151 = addrspacecast ptr addrspace(271) %150 to ptr, !dbg !1782
  tail call void @Flash_GotoLabel(ptr noundef %151, ptr noundef nonnull @.str.6, i32 noundef 1) #6, !dbg !1783
  br label %152, !dbg !1784

152:                                              ; preds = %131, %135, %123, %126, %96, %97, %85, %89, %66, %83, %76, %61, %59, %50, %15, %34, %24, %5, %0, %9, %144, %143, %114, %91, %10
  ret void, !dbg !1785
}

; Function Attrs: noimplicitfloat
declare !dbg !1786 dso_local void @Save_AddMoney(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1787 dso_local void @GetWin_Setup(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1788 dso_local void @GetWin_Next() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1789 dso_local void @GetWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1790 dso_local i32 @GetWin_IsAnimating() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1791 dso_local void @GetWin_Close() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1792 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistResult_UpdateSe() local_unnamed_addr #2 !dbg !1795 {
  %1 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1796
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 156, !dbg !1798
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1798
  switch i32 %3, label %19 [
    i32 3, label %16
    i32 1, label %4
    i32 2, label %5
  ], !dbg !1799

4:                                                ; preds = %0
  store i32 2, ptr addrspace(271) %2, align 4, !dbg !1800
  br label %19, !dbg !1802

5:                                                ; preds = %0
  %6 = tail call i32 @StreamSe_GetStat(i32 noundef 0) #6, !dbg !1803
  %7 = icmp eq i32 %6, 5, !dbg !1805
  br i1 %7, label %11, label %8, !dbg !1806

8:                                                ; preds = %5
  %9 = tail call i32 @StreamSe_GetStat(i32 noundef 0) #6, !dbg !1807
  %10 = icmp eq i32 %9, 0, !dbg !1808
  br i1 %10, label %11, label %19, !dbg !1809

11:                                               ; preds = %8, %5
  %12 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1810
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 156, !dbg !1812
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1813
  %15 = add nsw i32 %14, 1, !dbg !1814
  store i32 %15, ptr addrspace(271) %13, align 4, !dbg !1815
  br label %19, !dbg !1816

16:                                               ; preds = %0
  tail call void @Bgm_Play(i32 noundef 68376) #6, !dbg !1817
  %17 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1818
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 156, !dbg !1819
  store i32 0, ptr addrspace(271) %18, align 4, !dbg !1820
  br label %19, !dbg !1821

19:                                               ; preds = %0, %8, %11, %16, %4
  ret void, !dbg !1822
}

; Function Attrs: noimplicitfloat
declare !dbg !1823 dso_local i32 @StreamSe_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1826 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @HistResult_Run(i32 noundef %0) local_unnamed_addr #2 !dbg !1827 {
  %2 = alloca i32, align 4, !DIAssignID !1831
    #dbg_assign(i1 poison, !1830, !DIExpression(), !1831, ptr %2, !DIExpression(), !1832)
    #dbg_value(i32 %0, !1829, !DIExpression(), !1832)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1833
  store i32 1, ptr %2, align 4, !dbg !1834, !DIAssignID !1835
    #dbg_assign(i32 1, !1830, !DIExpression(), !1835, ptr %2, !DIExpression(), !1832)
  tail call void @HistResult_Init(i32 noundef %0) #8, !dbg !1836
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1837
  br label %3, !dbg !1838

3:                                                ; preds = %94, %1
  tail call void @Gfx_BeginFrame() #6, !dbg !1839
  tail call void @Pad_Update() #6, !dbg !1841
  tail call void @Snd_Update() #6, !dbg !1842
  tail call void @ColorFade_Update() #6, !dbg !1843
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1844
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1846
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1846
  %7 = and i32 %6, 256, !dbg !1847
  %8 = icmp eq i32 %7, 0, !dbg !1848
  br i1 %8, label %9, label %56, !dbg !1849

9:                                                ; preds = %3
    #dbg_value(i32 0, !1474, !DIExpression(), !1850)
    #dbg_value(i32 poison, !1474, !DIExpression(), !1850)
  %10 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1853
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !1854
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1855
  tail call void @Flash_Advance(ptr noundef %12) #6, !dbg !1856
    #dbg_value(i32 poison, !1474, !DIExpression(), !1850)
  %13 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1857
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128, !dbg !1858
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !1858
  %16 = and i32 %15, 64, !dbg !1859
  %17 = icmp eq i32 %16, 0, !dbg !1860
  br i1 %17, label %36, label %18, !dbg !1861

18:                                               ; preds = %9
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 36, !dbg !1862
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1862
  %21 = and i32 %20, 1, !dbg !1863
  %22 = icmp eq i32 %21, 0, !dbg !1864
  br i1 %22, label %36, label %23, !dbg !1865

23:                                               ; preds = %18
  %24 = or i32 %15, 1, !dbg !1866
  store i32 %24, ptr addrspace(271) %14, align 4, !dbg !1867
  %25 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1868
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 128, !dbg !1869
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1870
  %28 = or i32 %27, 2, !dbg !1871
  store i32 %28, ptr addrspace(271) %26, align 4, !dbg !1872
  %29 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1873
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 136, !dbg !1874
  store i32 1, ptr addrspace(271) %30, align 4, !dbg !1875
  %31 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1876
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 128, !dbg !1877
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1878
  %34 = xor i32 %33, 64, !dbg !1879
  store i32 %34, ptr addrspace(271) %32, align 4, !dbg !1880
  %35 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1881
  br label %36, !dbg !1883

36:                                               ; preds = %9, %18, %23
  %37 = phi ptr addrspace(271) [ %13, %9 ], [ %13, %18 ], [ %35, %23 ], !dbg !1881
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 156, !dbg !1884
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1884
  switch i32 %39, label %55 [
    i32 3, label %52
    i32 1, label %40
    i32 2, label %41
  ], !dbg !1885

40:                                               ; preds = %36
  store i32 2, ptr addrspace(271) %38, align 4, !dbg !1886
  br label %55, !dbg !1887

41:                                               ; preds = %36
  %42 = tail call i32 @StreamSe_GetStat(i32 noundef 0) #6, !dbg !1888
  %43 = icmp eq i32 %42, 5, !dbg !1889
  br i1 %43, label %47, label %44, !dbg !1890

44:                                               ; preds = %41
  %45 = tail call i32 @StreamSe_GetStat(i32 noundef 0) #6, !dbg !1891
  %46 = icmp eq i32 %45, 0, !dbg !1892
  br i1 %46, label %47, label %55, !dbg !1893

47:                                               ; preds = %44, %41
  %48 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1894
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 156, !dbg !1895
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1896
  %51 = add nsw i32 %50, 1, !dbg !1897
  store i32 %51, ptr addrspace(271) %49, align 4, !dbg !1898
  br label %55, !dbg !1899

52:                                               ; preds = %36
  tail call void @Bgm_Play(i32 noundef 68376) #6, !dbg !1900
  %53 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1901
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 156, !dbg !1902
  store i32 0, ptr addrspace(271) %54, align 4, !dbg !1903
  br label %55, !dbg !1904

55:                                               ; preds = %36, %40, %44, %47, %52
  tail call void @HistResult_UpdateState() #8, !dbg !1905
  br label %56, !dbg !1906

56:                                               ; preds = %55, %3
  tail call void @HistResult_Draw() #8, !dbg !1907
  tail call void @ColorFade_Draw() #6, !dbg !1908
  tail call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !1909
  tail call void @Dma_Flush() #6, !dbg !1910
  tail call void @File_Stub264D90() #6, !dbg !1911
  %57 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1912
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 20, !dbg !1914
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1914
  %60 = and i32 %59, 256, !dbg !1915
  %61 = icmp eq i32 %60, 0, !dbg !1916
  br i1 %61, label %62, label %94, !dbg !1917

62:                                               ; preds = %56
  %63 = tail call i32 @ColorFade_IsInDone() #6, !dbg !1918
  %64 = icmp eq i32 %63, 0, !dbg !1920
  br i1 %64, label %75, label %65, !dbg !1921

65:                                               ; preds = %62
  %66 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1922
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 128, !dbg !1925
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1925
  %69 = and i32 %68, 8, !dbg !1926
  %70 = icmp eq i32 %69, 0, !dbg !1927
  br i1 %70, label %71, label %75, !dbg !1928

71:                                               ; preds = %65
  %72 = or disjoint i32 %68, 8, !dbg !1929
  store i32 %72, ptr addrspace(271) %67, align 4, !dbg !1931
  %73 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1932
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 156, !dbg !1933
  store i32 1, ptr addrspace(271) %74, align 4, !dbg !1934
  tail call void @StreamSe_Resume(i32 noundef 0) #6, !dbg !1935
  br label %75, !dbg !1936

75:                                               ; preds = %65, %71, %62
  %76 = tail call i32 @ColorFade_IsFadingOut() #6, !dbg !1937
  %77 = icmp eq i32 %76, 0, !dbg !1939
  br i1 %77, label %79, label %78, !dbg !1940

78:                                               ; preds = %75
  tail call void @Bgm_FadeOutStep() #6, !dbg !1941
  br label %94, !dbg !1943

79:                                               ; preds = %75
  %80 = tail call i32 @ColorFade_IsOutDone() #6, !dbg !1944
  %81 = icmp eq i32 %80, 0, !dbg !1946
  br i1 %81, label %82, label %106, !dbg !1947

82:                                               ; preds = %79
  %83 = load ptr addrspace(271), ptr @gHistResult, align 4, !dbg !1948
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 128, !dbg !1950
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1950
  %86 = and i32 %85, 2, !dbg !1951
  %87 = icmp eq i32 %86, 0, !dbg !1952
  br i1 %87, label %95, label %88, !dbg !1953

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 136, !dbg !1954
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1957
  %91 = add nsw i32 %90, -1, !dbg !1958
  store i32 %91, ptr addrspace(271) %89, align 4, !dbg !1959
  %92 = icmp eq i32 %90, 0, !dbg !1960
  br i1 %92, label %93, label %94, !dbg !1961

93:                                               ; preds = %88
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1962
  br label %94, !dbg !1964

94:                                               ; preds = %93, %88, %105, %99, %95, %78, %56
  br label %3, !dbg !1839

95:                                               ; preds = %82
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 156, !dbg !1965
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1965
  %98 = icmp eq i32 %97, 0, !dbg !1967
  br i1 %98, label %99, label %94, !dbg !1968

99:                                               ; preds = %95
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 144, !dbg !1969
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1969
  %102 = and i32 %85, 64
  %103 = or i32 %101, %102, !dbg !1970
  %104 = icmp eq i32 %103, 0, !dbg !1970
  br i1 %104, label %105, label %94, !dbg !1970

105:                                              ; preds = %99
  call void @HistResult_Input(ptr noundef nonnull %2) #8, !dbg !1971
  br label %94, !dbg !1973

106:                                              ; preds = %79
  tail call void @HistResult_Term() #8, !dbg !1974
  tail call void @Dma_ResetBuffers() #6, !dbg !1975
  %107 = load i32, ptr %2, align 4, !dbg !1976
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1977
  ret i32 %107, !dbg !1978
}

; Function Attrs: noimplicitfloat
declare !dbg !1979 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1982 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1983 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1985 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1986 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1987 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1988 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1989 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1990 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1991 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1992 dso_local void @StreamSe_Resume(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1993 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1994 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1995 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1996 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1997 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #5

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!193, !194, !195, !196, !197, !198, !199}
!llvm.ident = !{!200}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHistResult", scope: !2, file: !104, line: 6, type: !140, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !101, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_c_c.c", directory: "/src")
!4 = !{!5, !40, !11, !89, !90, !91}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistProgress", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_c.h", directory: "/src")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistProgress", file: !7, line: 33, size: 992, elements: !9)
!9 = !{!10, !14, !15, !20, !21, !22, !23, !27, !28, !29, !30}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 34, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 35, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 36, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !18)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!18 = !{!19}
!19 = !DISubrange(count: 3)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 37, baseType: !11, size: 32, offset: 160)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 38, baseType: !11, size: 32, offset: 192)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "prevMode", scope: !8, file: !7, line: 39, baseType: !11, size: 32, offset: 224)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !8, file: !7, line: 40, baseType: !24, size: 160, offset: 256)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 160, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 5)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "subMenu", scope: !8, file: !7, line: 41, baseType: !11, size: 32, offset: 416)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "subMenuItem", scope: !8, file: !7, line: 42, baseType: !11, size: 32, offset: 448)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !8, file: !7, line: 43, baseType: !11, size: 32, offset: 480)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !8, file: !7, line: 44, baseType: !31, size: 480, offset: 512)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistReward", file: !7, line: 31, baseType: !32)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistReward", file: !7, line: 25, size: 480, elements: !33)
!33 = !{!34, !36, !37, !38, !39}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !32, file: !7, line: 26, baseType: !35, size: 96)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 96, elements: !18)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !32, file: !7, line: 27, baseType: !35, size: 96, offset: 96)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !32, file: !7, line: 28, baseType: !35, size: 96, offset: 192)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !32, file: !7, line: 29, baseType: !35, size: 96, offset: 288)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "episode", scope: !32, file: !7, line: 30, baseType: !35, size: 96, offset: 384)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "MSave", file: !7, line: 72, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MSave", file: !7, line: 69, size: 98688, elements: !43)
!43 = !{!44, !48}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !42, file: !7, line: 70, baseType: !45, size: 64)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 2)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !42, file: !7, line: 71, baseType: !49, size: 98624, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "MSaveBody", file: !7, line: 67, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MSaveBody", file: !7, line: 55, size: 98624, elements: !51)
!51 = !{!52, !53, !54, !64, !70, !74, !75, !78, !82, !86, !88}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unlockFlags", scope: !50, file: !7, line: 56, baseType: !11, size: 32)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !50, file: !7, line: 57, baseType: !11, size: 32, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !50, file: !7, line: 58, baseType: !55, size: 1152, offset: 64)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 1152, elements: !62)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveSlot", file: !57, line: 62, baseType: !58)
!57 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveSlot", file: !57, line: 59, size: 128, elements: !59)
!59 = !{!60, !61}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !58, file: !57, line: 60, baseType: !11, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !58, file: !57, line: 61, baseType: !35, size: 96, offset: 32)
!62 = !{!63}
!63 = !DISubrange(count: 9)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !50, file: !7, line: 59, baseType: !65, size: 23424, offset: 1216)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 23424, elements: !68)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !67)
!67 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!68 = !{!69}
!69 = !DISubrange(count: 2928)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !50, file: !7, line: 60, baseType: !71, size: 192, offset: 24640)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 192, elements: !18)
!72 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !12, line: 20, baseType: !73)
!73 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "stageBits", scope: !50, file: !7, line: 61, baseType: !72, size: 64, offset: 24832)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "bgmBits", scope: !50, file: !7, line: 62, baseType: !76, size: 32, offset: 24896)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !77)
!77 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "unkC34", scope: !50, file: !7, line: 63, baseType: !79, size: 70816, offset: 24928)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 70816, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 8852)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !50, file: !7, line: 64, baseType: !83, size: 2800, offset: 95744)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 2800, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 350)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk3026", scope: !50, file: !7, line: 65, baseType: !87, size: 16, offset: 98544)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 16, elements: !46)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !50, file: !7, line: 66, baseType: !11, size: 32, offset: 98560)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !93, line: 50, baseType: !94)
!93 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!94 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !93, line: 47, size: 160, elements: !95)
!95 = !{!96, !100}
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !94, file: !93, line: 48, baseType: !97, size: 128)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 4)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !94, file: !93, line: 49, baseType: !90, size: 32, offset: 128)
!101 = !{!0, !102, !109, !114, !119, !121, !126, !131, !136, !138}
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !104, line: 301, type: !105, isLocal: true, isDefinition: true)
!104 = !DIFile(filename: "src/menu/menu_c_c.c", directory: "/src")
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 144, elements: !107)
!106 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!107 = !{!108}
!108 = !DISubrange(count: 18)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !104, line: 332, type: !111, isLocal: true, isDefinition: true)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 136, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 17)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !104, line: 336, type: !116, isLocal: true, isDefinition: true)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 128, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 16)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !104, line: 339, type: !105, isLocal: true, isDefinition: true)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !104, line: 348, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 88, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 11)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !104, line: 358, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 120, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 15)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !104, line: 526, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 56, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 7)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(name: "sPortHistoryOutcome", scope: !2, file: !104, line: 13, type: !11, isLocal: true, isDefinition: true)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(name: "sPortHistoryZeni", scope: !2, file: !104, line: 13, type: !11, isLocal: true, isDefinition: true)
!140 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !141, size: 32)
!141 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistResult", file: !7, line: 124, baseType: !142)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistResult", file: !7, line: 102, size: 2560, elements: !143)
!143 = !{!144, !145, !146, !147, !148, !149, !150, !167, !168, !172, !173, !174, !175, !176, !177, !178, !179, !180, !184, !191, !192}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !142, file: !7, line: 103, baseType: !89, size: 32)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !142, file: !7, line: 104, baseType: !89, size: 32, offset: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !142, file: !7, line: 105, baseType: !17, size: 32, offset: 64)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "fileRes", scope: !142, file: !7, line: 106, baseType: !89, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "bgFile", scope: !142, file: !7, line: 107, baseType: !17, size: 32, offset: 128)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "bgRes", scope: !142, file: !7, line: 108, baseType: !17, size: 32, offset: 160)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !142, file: !7, line: 109, baseType: !151, size: 352, offset: 192)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 352, elements: !165)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !93, line: 27, baseType: !153)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !93, line: 20, size: 352, elements: !154)
!154 = !{!155, !156, !158, !159, !160, !161}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !153, file: !93, line: 21, baseType: !90, size: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !153, file: !93, line: 22, baseType: !157, size: 32, offset: 32)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !153, file: !93, line: 23, baseType: !76, size: 32, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !153, file: !93, line: 24, baseType: !76, size: 32, offset: 96)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !153, file: !93, line: 25, baseType: !76, size: 32, offset: 128)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !153, file: !93, line: 26, baseType: !162, size: 192, offset: 160)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 6)
!165 = !{!166}
!166 = !DISubrange(count: 1)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !142, file: !7, line: 110, baseType: !17, size: 32, offset: 544)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !142, file: !7, line: 111, baseType: !169, size: 448, offset: 576)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !90, size: 448, elements: !170)
!170 = !{!171}
!171 = !DISubrange(count: 14)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !142, file: !7, line: 112, baseType: !11, size: 32, offset: 1024)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !142, file: !7, line: 113, baseType: !11, size: 32, offset: 1056)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !142, file: !7, line: 114, baseType: !11, size: 32, offset: 1088)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk8C", scope: !142, file: !7, line: 115, baseType: !11, size: 32, offset: 1120)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !142, file: !7, line: 116, baseType: !11, size: 32, offset: 1152)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !142, file: !7, line: 117, baseType: !11, size: 32, offset: 1184)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "pointsTotal", scope: !142, file: !7, line: 118, baseType: !11, size: 32, offset: 1216)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "seState", scope: !142, file: !7, line: 119, baseType: !11, size: 32, offset: 1248)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !142, file: !7, line: 120, baseType: !181, size: 128, offset: 1280)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !182, size: 128, elements: !98)
!182 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !183)
!183 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !142, file: !7, line: 121, baseType: !185, size: 1088, offset: 1408)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !186, size: 1088, elements: !112)
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistResultReward", file: !7, line: 97, baseType: !187)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistResultReward", file: !7, line: 94, size: 64, elements: !188)
!188 = !{!189, !190}
!189 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !187, file: !7, line: 95, baseType: !11, size: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !187, file: !7, line: 96, baseType: !11, size: 32, offset: 32)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "rewardCount", scope: !142, file: !7, line: 122, baseType: !11, size: 32, offset: 2496)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "rewardIdx", scope: !142, file: !7, line: 123, baseType: !11, size: 32, offset: 2528)
!193 = !{i32 7, !"Dwarf Version", i32 4}
!194 = !{i32 2, !"Debug Info Version", i32 3}
!195 = !{i32 1, !"wchar_size", i32 2}
!196 = !{i32 8, !"PIC Level", i32 2}
!197 = !{i32 7, !"uwtable", i32 2}
!198 = !{i32 1, !"MaxTLSAlign", i32 65536}
!199 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!200 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!201 = distinct !DISubprogram(name: "HistResult_SplitEpisode", scope: !104, file: !104, line: 30, type: !202, scopeLine: 30, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !205, keyInstructions: true)
!202 = !DISubroutineType(types: !203)
!203 = !{null, !11, !204, !204}
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!205 = !{!206, !207, !208, !209, !213}
!206 = !DILocalVariable(name: "id", arg: 1, scope: !201, file: !104, line: 30, type: !11)
!207 = !DILocalVariable(name: "menu", arg: 2, scope: !201, file: !104, line: 30, type: !204)
!208 = !DILocalVariable(name: "item", arg: 3, scope: !201, file: !104, line: 30, type: !204)
!209 = !DILocalVariable(name: "count", scope: !201, file: !104, line: 31, type: !210)
!210 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 256, elements: !211)
!211 = !{!212}
!212 = !DISubrange(count: 8)
!213 = !DILocalVariable(name: "i", scope: !201, file: !104, line: 32, type: !11)
!214 = !DILocation(line: 0, scope: !201)
!215 = !DILocation(line: 34, column: 5, scope: !201, atomGroup: 2, atomRank: 1)
!216 = !DILocation(line: 48, column: 11, scope: !201, atomGroup: 155, atomRank: 1)
!217 = !DILocation(line: 49, column: 11, scope: !201, atomGroup: 156, atomRank: 1)
!218 = !DILocation(line: 54, column: 16, scope: !219)
!219 = distinct !DILexicalBlock(scope: !220, file: !104, line: 50, column: 29)
!220 = distinct !DILexicalBlock(scope: !201, file: !104, line: 50, column: 5)
!221 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 167, atomRank: 2)
!222 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 167, atomRank: 1)
!223 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 169, atomRank: 1)
!224 = distinct !DILexicalBlock(scope: !219, file: !104, line: 51, column: 13)
!225 = !DILocation(line: 48, column: 11, scope: !201, atomGroup: 11, atomRank: 1)
!226 = !DILocation(line: 49, column: 11, scope: !201, atomGroup: 12, atomRank: 1)
!227 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 16, atomRank: 2)
!228 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 16, atomRank: 1)
!229 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 18, atomRank: 2)
!230 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 18, atomRank: 1)
!231 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 19, atomRank: 2)
!232 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 113, atomRank: 2)
!233 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 113, atomRank: 1)
!234 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 114, atomRank: 2)
!235 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 114, atomRank: 1)
!236 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 115, atomRank: 2)
!237 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 119, atomRank: 2)
!238 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 119, atomRank: 1)
!239 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 120, atomRank: 2)
!240 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 120, atomRank: 1)
!241 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 121, atomRank: 2)
!242 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 125, atomRank: 2)
!243 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 125, atomRank: 1)
!244 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 126, atomRank: 2)
!245 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 126, atomRank: 1)
!246 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 127, atomRank: 2)
!247 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 131, atomRank: 2)
!248 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 131, atomRank: 1)
!249 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 132, atomRank: 2)
!250 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 132, atomRank: 1)
!251 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 133, atomRank: 2)
!252 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 137, atomRank: 2)
!253 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 137, atomRank: 1)
!254 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 138, atomRank: 2)
!255 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 138, atomRank: 1)
!256 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 139, atomRank: 2)
!257 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 143, atomRank: 2)
!258 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 143, atomRank: 1)
!259 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 144, atomRank: 2)
!260 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 144, atomRank: 1)
!261 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 145, atomRank: 2)
!262 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 149, atomRank: 2)
!263 = !DILocation(line: 51, column: 16, scope: !224, atomGroup: 149, atomRank: 1)
!264 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 150, atomRank: 2)
!265 = !DILocation(line: 54, column: 16, scope: !219, atomGroup: 150, atomRank: 1)
!266 = !DILocation(line: 55, column: 12, scope: !219, atomGroup: 151, atomRank: 2)
!267 = !DILocation(line: 50, column: 5, scope: !201, atomGroup: 154, atomRank: 1)
!268 = !DILocation(line: 57, column: 11, scope: !201, atomGroup: 22, atomRank: 1)
!269 = !DILocation(line: 58, column: 1, scope: !201, atomGroup: 23, atomRank: 1)
!270 = distinct !DISubprogram(name: "HistResult_BuildRewards", scope: !104, file: !104, line: 68, type: !271, scopeLine: 68, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !273, keyInstructions: true)
!271 = !DISubroutineType(types: !272)
!272 = !{null}
!273 = !{!274, !275, !276, !277, !278, !280, !281, !282}
!274 = !DILocalVariable(name: "unlock", scope: !270, file: !104, line: 69, type: !35)
!275 = !DILocalVariable(name: "menu", scope: !270, file: !104, line: 70, type: !11)
!276 = !DILocalVariable(name: "item", scope: !270, file: !104, line: 71, type: !11)
!277 = !DILocalVariable(name: "prog", scope: !270, file: !104, line: 72, type: !5)
!278 = !DILocalVariable(name: "rw", scope: !270, file: !104, line: 73, type: !279)
!279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!280 = !DILocalVariable(name: "i", scope: !270, file: !104, line: 74, type: !11)
!281 = !DILocalVariable(name: "j", scope: !270, file: !104, line: 75, type: !11)
!282 = !DILocalVariable(name: "id", scope: !270, file: !104, line: 76, type: !11)
!283 = !DILocation(line: 72, column: 75, scope: !270, atomGroup: 1, atomRank: 2)
!284 = !DILocation(line: 0, scope: !270)
!285 = !DILocation(line: 73, column: 45, scope: !270, atomGroup: 2, atomRank: 2)
!286 = !DILocation(line: 78, column: 12, scope: !270)
!287 = !DILocation(line: 78, column: 25, scope: !270)
!288 = !DILocation(line: 78, column: 5, scope: !270)
!289 = !DILocation(line: 79, column: 5, scope: !270)
!290 = !DILocation(line: 79, column: 18, scope: !270)
!291 = !DILocation(line: 79, column: 30, scope: !270, atomGroup: 3, atomRank: 1)
!292 = !DILocation(line: 81, column: 9, scope: !293)
!293 = distinct !DILexicalBlock(scope: !270, file: !104, line: 81, column: 9)
!294 = !DILocation(line: 81, column: 9, scope: !293, atomGroup: 4, atomRank: 2)
!295 = !DILocation(line: 81, column: 9, scope: !293, atomGroup: 4, atomRank: 1)
!296 = !DILocation(line: 82, column: 36, scope: !297, atomGroup: 5, atomRank: 2)
!297 = distinct !DILexicalBlock(scope: !293, file: !104, line: 81, column: 30)
!298 = !DILocation(line: 82, column: 9, scope: !297)
!299 = !DILocation(line: 82, column: 22, scope: !297)
!300 = !DILocation(line: 82, column: 34, scope: !297, atomGroup: 5, atomRank: 1)
!301 = !DILocation(line: 83, column: 14, scope: !297, atomGroup: 6, atomRank: 2)
!302 = !DILocation(line: 84, column: 16, scope: !303, atomGroup: 7, atomRank: 2)
!303 = distinct !DILexicalBlock(scope: !297, file: !104, line: 84, column: 13)
!304 = !DILocation(line: 84, column: 16, scope: !303, atomGroup: 7, atomRank: 1)
!305 = !DILocation(line: 85, column: 13, scope: !306)
!306 = distinct !DILexicalBlock(scope: !303, file: !104, line: 84, column: 22)
!307 = !DILocation(line: 85, column: 26, scope: !306)
!308 = !DILocation(line: 85, column: 46, scope: !306)
!309 = !DILocation(line: 85, column: 64, scope: !306, atomGroup: 8, atomRank: 1)
!310 = !DILocation(line: 85, column: 71, scope: !306)
!311 = !DILocation(line: 85, column: 104, scope: !306)
!312 = !DILocation(line: 85, column: 117, scope: !306)
!313 = !DILocation(line: 85, column: 120, scope: !306, atomGroup: 9, atomRank: 1)
!314 = !DILocation(line: 85, column: 128, scope: !306)
!315 = !DILocation(line: 85, column: 141, scope: !306)
!316 = !DILocation(line: 85, column: 152, scope: !306)
!317 = !DILocation(line: 85, column: 152, scope: !306, atomGroup: 10, atomRank: 2)
!318 = !DILocation(line: 85, column: 152, scope: !306, atomGroup: 10, atomRank: 1)
!319 = !DILocation(line: 86, column: 9, scope: !306)
!320 = !DILocation(line: 87, column: 14, scope: !297, atomGroup: 11, atomRank: 2)
!321 = !DILocation(line: 88, column: 16, scope: !322, atomGroup: 12, atomRank: 2)
!322 = distinct !DILexicalBlock(scope: !297, file: !104, line: 88, column: 13)
!323 = !DILocation(line: 88, column: 16, scope: !322, atomGroup: 12, atomRank: 1)
!324 = !DILocation(line: 88, column: 24, scope: !325)
!325 = distinct !DILexicalBlock(scope: !322, file: !104, line: 88, column: 22)
!326 = !DILocation(line: 88, column: 37, scope: !325)
!327 = !DILocation(line: 88, column: 57, scope: !325)
!328 = !DILocation(line: 88, column: 75, scope: !325, atomGroup: 13, atomRank: 1)
!329 = !DILocation(line: 88, column: 140, scope: !325, atomGroup: 14, atomRank: 2)
!330 = !DILocation(line: 88, column: 82, scope: !325)
!331 = !DILocation(line: 88, column: 115, scope: !325)
!332 = !DILocation(line: 88, column: 128, scope: !325)
!333 = !DILocation(line: 88, column: 131, scope: !325, atomGroup: 14, atomRank: 1)
!334 = !DILocation(line: 88, column: 147, scope: !325)
!335 = !DILocation(line: 88, column: 160, scope: !325)
!336 = !DILocation(line: 88, column: 171, scope: !325)
!337 = !DILocation(line: 88, column: 171, scope: !325, atomGroup: 15, atomRank: 2)
!338 = !DILocation(line: 88, column: 171, scope: !325, atomGroup: 15, atomRank: 1)
!339 = !DILocation(line: 88, column: 175, scope: !325)
!340 = !DILocation(line: 100, column: 14, scope: !341, atomGroup: 24, atomRank: 2)
!341 = distinct !DILexicalBlock(scope: !342, file: !104, line: 98, column: 29)
!342 = distinct !DILexicalBlock(scope: !270, file: !104, line: 98, column: 5)
!343 = !DILocation(line: 101, column: 16, scope: !344, atomGroup: 25, atomRank: 2)
!344 = distinct !DILexicalBlock(scope: !341, file: !104, line: 101, column: 13)
!345 = !DILocation(line: 101, column: 16, scope: !344, atomGroup: 25, atomRank: 1)
!346 = !DILocation(line: 0, scope: !201, inlinedAt: !347)
!347 = distinct !DILocation(line: 102, column: 13, scope: !348)
!348 = distinct !DILexicalBlock(scope: !344, file: !104, line: 101, column: 22)
!349 = !DILocation(line: 34, column: 5, scope: !201, inlinedAt: !347, atomGroup: 2, atomRank: 1)
!350 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 16, atomRank: 2)
!351 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 16, atomRank: 1)
!352 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 113, atomRank: 2)
!353 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 113, atomRank: 1)
!354 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 119, atomRank: 2)
!355 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 119, atomRank: 1)
!356 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 125, atomRank: 2)
!357 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 125, atomRank: 1)
!358 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 131, atomRank: 2)
!359 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 131, atomRank: 1)
!360 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 137, atomRank: 2)
!361 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 137, atomRank: 1)
!362 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 143, atomRank: 2)
!363 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 143, atomRank: 1)
!364 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 149, atomRank: 2)
!365 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 149, atomRank: 1)
!366 = !DILocation(line: 103, column: 19, scope: !367)
!367 = distinct !DILexicalBlock(scope: !348, file: !104, line: 103, column: 17)
!368 = !DILocation(line: 103, column: 77, scope: !367)
!369 = !DILocation(line: 103, column: 83, scope: !367)
!370 = !DILocation(line: 103, column: 83, scope: !367, atomGroup: 26, atomRank: 2)
!371 = !DILocation(line: 103, column: 17, scope: !367, atomGroup: 26, atomRank: 1)
!372 = !DILocation(line: 0, scope: !341)
!373 = !DILocation(line: 100, column: 14, scope: !341)
!374 = !DILocation(line: 100, column: 14, scope: !341, atomGroup: 194, atomRank: 2)
!375 = !DILocation(line: 101, column: 16, scope: !344, atomGroup: 195, atomRank: 2)
!376 = !DILocation(line: 101, column: 16, scope: !344, atomGroup: 195, atomRank: 1)
!377 = !DILocation(line: 34, column: 5, scope: !201, inlinedAt: !347, atomGroup: 196, atomRank: 1)
!378 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 197, atomRank: 2)
!379 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 197, atomRank: 1)
!380 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 198, atomRank: 2)
!381 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 198, atomRank: 1)
!382 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 199, atomRank: 2)
!383 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 199, atomRank: 1)
!384 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 200, atomRank: 2)
!385 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 200, atomRank: 1)
!386 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 201, atomRank: 2)
!387 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 201, atomRank: 1)
!388 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 202, atomRank: 2)
!389 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 202, atomRank: 1)
!390 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 203, atomRank: 2)
!391 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 203, atomRank: 1)
!392 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 204, atomRank: 2)
!393 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 204, atomRank: 1)
!394 = !DILocation(line: 103, column: 83, scope: !367, atomGroup: 205, atomRank: 2)
!395 = !DILocation(line: 103, column: 17, scope: !367, atomGroup: 205, atomRank: 1)
!396 = !DILocation(line: 105, column: 35, scope: !397, atomGroup: 206, atomRank: 2)
!397 = distinct !DILexicalBlock(scope: !398, file: !104, line: 105, column: 25)
!398 = distinct !DILexicalBlock(scope: !399, file: !104, line: 104, column: 41)
!399 = distinct !DILexicalBlock(scope: !400, file: !104, line: 104, column: 17)
!400 = distinct !DILexicalBlock(scope: !367, file: !104, line: 103, column: 89)
!401 = !DILocation(line: 105, column: 35, scope: !397, atomGroup: 206, atomRank: 1)
!402 = !DILocation(line: 100, column: 14, scope: !341, atomGroup: 216, atomRank: 2)
!403 = !DILocation(line: 101, column: 16, scope: !344, atomGroup: 217, atomRank: 2)
!404 = !DILocation(line: 101, column: 16, scope: !344, atomGroup: 217, atomRank: 1)
!405 = !DILocation(line: 34, column: 5, scope: !201, inlinedAt: !347, atomGroup: 218, atomRank: 1)
!406 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 219, atomRank: 2)
!407 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 219, atomRank: 1)
!408 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 220, atomRank: 2)
!409 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 220, atomRank: 1)
!410 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 221, atomRank: 2)
!411 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 221, atomRank: 1)
!412 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 222, atomRank: 2)
!413 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 222, atomRank: 1)
!414 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 223, atomRank: 2)
!415 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 223, atomRank: 1)
!416 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 224, atomRank: 2)
!417 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 224, atomRank: 1)
!418 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 225, atomRank: 2)
!419 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 225, atomRank: 1)
!420 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 226, atomRank: 2)
!421 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !347, atomGroup: 226, atomRank: 1)
!422 = !DILocation(line: 103, column: 83, scope: !367, atomGroup: 227, atomRank: 2)
!423 = !DILocation(line: 103, column: 17, scope: !367, atomGroup: 227, atomRank: 1)
!424 = !DILocation(line: 105, column: 35, scope: !397, atomGroup: 228, atomRank: 2)
!425 = !DILocation(line: 105, column: 35, scope: !397, atomGroup: 379, atomRank: 2)
!426 = !DILocation(line: 105, column: 35, scope: !397, atomGroup: 228, atomRank: 1)
!427 = !DILocation(line: 115, column: 9, scope: !428)
!428 = distinct !DILexicalBlock(scope: !270, file: !104, line: 115, column: 9)
!429 = !DILocation(line: 115, column: 67, scope: !428)
!430 = !DILocation(line: 0, scope: !428)
!431 = !DILocation(line: 115, column: 67, scope: !428, atomGroup: 38, atomRank: 1)
!432 = !DILocation(line: 121, column: 14, scope: !433, atomGroup: 44, atomRank: 2)
!433 = distinct !DILexicalBlock(scope: !434, file: !104, line: 120, column: 29)
!434 = distinct !DILexicalBlock(scope: !270, file: !104, line: 120, column: 5)
!435 = !DILocation(line: 122, column: 16, scope: !436, atomGroup: 45, atomRank: 2)
!436 = distinct !DILexicalBlock(scope: !433, file: !104, line: 122, column: 13)
!437 = !DILocation(line: 122, column: 21, scope: !436, atomGroup: 45, atomRank: 1)
!438 = !DILocation(line: 122, column: 54, scope: !436)
!439 = !DILocation(line: 122, column: 73, scope: !436)
!440 = !DILocation(line: 122, column: 26, scope: !436)
!441 = !DILocation(line: 122, column: 82, scope: !436)
!442 = !DILocation(line: 122, column: 82, scope: !436, atomGroup: 46, atomRank: 2)
!443 = !DILocation(line: 122, column: 21, scope: !436, atomGroup: 46, atomRank: 1)
!444 = !DILocation(line: 123, column: 13, scope: !445)
!445 = distinct !DILexicalBlock(scope: !436, file: !104, line: 122, column: 88)
!446 = !DILocation(line: 123, column: 26, scope: !445)
!447 = !DILocation(line: 123, column: 46, scope: !445)
!448 = !DILocation(line: 123, column: 64, scope: !445, atomGroup: 47, atomRank: 1)
!449 = !DILocation(line: 123, column: 71, scope: !445)
!450 = !DILocation(line: 123, column: 104, scope: !445)
!451 = !DILocation(line: 123, column: 117, scope: !445)
!452 = !DILocation(line: 123, column: 120, scope: !445, atomGroup: 48, atomRank: 1)
!453 = !DILocation(line: 123, column: 128, scope: !445)
!454 = !DILocation(line: 123, column: 141, scope: !445)
!455 = !DILocation(line: 123, column: 152, scope: !445)
!456 = !DILocation(line: 123, column: 152, scope: !445, atomGroup: 49, atomRank: 2)
!457 = !DILocation(line: 123, column: 152, scope: !445, atomGroup: 49, atomRank: 1)
!458 = !DILocation(line: 124, column: 13, scope: !445)
!459 = !DILocation(line: 125, column: 9, scope: !445)
!460 = !DILocation(line: 121, column: 14, scope: !433)
!461 = !DILocation(line: 121, column: 14, scope: !433, atomGroup: 237, atomRank: 2)
!462 = !DILocation(line: 122, column: 16, scope: !436, atomGroup: 238, atomRank: 2)
!463 = !DILocation(line: 122, column: 21, scope: !436, atomGroup: 238, atomRank: 1)
!464 = !DILocation(line: 122, column: 82, scope: !436, atomGroup: 239, atomRank: 2)
!465 = !DILocation(line: 122, column: 21, scope: !436, atomGroup: 239, atomRank: 1)
!466 = !DILocation(line: 123, column: 64, scope: !445, atomGroup: 240, atomRank: 1)
!467 = !DILocation(line: 123, column: 120, scope: !445, atomGroup: 241, atomRank: 1)
!468 = !DILocation(line: 123, column: 152, scope: !445, atomGroup: 242, atomRank: 2)
!469 = !DILocation(line: 123, column: 152, scope: !445, atomGroup: 242, atomRank: 1)
!470 = !DILocation(line: 121, column: 14, scope: !433, atomGroup: 246, atomRank: 2)
!471 = !DILocation(line: 122, column: 16, scope: !436, atomGroup: 247, atomRank: 2)
!472 = !DILocation(line: 122, column: 21, scope: !436, atomGroup: 247, atomRank: 1)
!473 = !DILocation(line: 122, column: 82, scope: !436, atomGroup: 248, atomRank: 2)
!474 = !DILocation(line: 122, column: 21, scope: !436, atomGroup: 248, atomRank: 1)
!475 = !DILocation(line: 123, column: 64, scope: !445, atomGroup: 249, atomRank: 1)
!476 = !DILocation(line: 123, column: 120, scope: !445, atomGroup: 250, atomRank: 1)
!477 = !DILocation(line: 123, column: 152, scope: !445, atomGroup: 251, atomRank: 2)
!478 = !DILocation(line: 123, column: 152, scope: !445, atomGroup: 251, atomRank: 1)
!479 = !DILocation(line: 128, column: 14, scope: !480, atomGroup: 55, atomRank: 2)
!480 = distinct !DILexicalBlock(scope: !481, file: !104, line: 127, column: 29)
!481 = distinct !DILexicalBlock(scope: !270, file: !104, line: 127, column: 5)
!482 = !DILocation(line: 129, column: 16, scope: !483, atomGroup: 56, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !480, file: !104, line: 129, column: 13)
!484 = !DILocation(line: 129, column: 21, scope: !483, atomGroup: 56, atomRank: 1)
!485 = !DILocation(line: 129, column: 60, scope: !483)
!486 = !DILocation(line: 129, column: 79, scope: !483)
!487 = !DILocation(line: 129, column: 92, scope: !483)
!488 = !DILocation(line: 129, column: 32, scope: !483)
!489 = !DILocation(line: 129, column: 105, scope: !483)
!490 = !DILocation(line: 129, column: 98, scope: !483)
!491 = !DILocation(line: 129, column: 25, scope: !483, atomGroup: 57, atomRank: 2)
!492 = !DILocation(line: 129, column: 21, scope: !483, atomGroup: 57, atomRank: 1)
!493 = !DILocation(line: 130, column: 13, scope: !494)
!494 = distinct !DILexicalBlock(scope: !483, file: !104, line: 129, column: 132)
!495 = !DILocation(line: 130, column: 26, scope: !494)
!496 = !DILocation(line: 130, column: 46, scope: !494)
!497 = !DILocation(line: 130, column: 64, scope: !494, atomGroup: 58, atomRank: 1)
!498 = !DILocation(line: 130, column: 71, scope: !494)
!499 = !DILocation(line: 130, column: 104, scope: !494)
!500 = !DILocation(line: 130, column: 117, scope: !494)
!501 = !DILocation(line: 130, column: 120, scope: !494, atomGroup: 59, atomRank: 1)
!502 = !DILocation(line: 130, column: 128, scope: !494)
!503 = !DILocation(line: 130, column: 141, scope: !494)
!504 = !DILocation(line: 130, column: 152, scope: !494)
!505 = !DILocation(line: 130, column: 152, scope: !494, atomGroup: 60, atomRank: 2)
!506 = !DILocation(line: 130, column: 152, scope: !494, atomGroup: 60, atomRank: 1)
!507 = !DILocation(line: 131, column: 41, scope: !494)
!508 = !DILocation(line: 131, column: 60, scope: !494)
!509 = !DILocation(line: 131, column: 13, scope: !494)
!510 = !DILocation(line: 131, column: 79, scope: !494)
!511 = !DILocation(line: 131, column: 79, scope: !494, atomGroup: 61, atomRank: 2)
!512 = !DILocation(line: 131, column: 79, scope: !494, atomGroup: 61, atomRank: 1)
!513 = !DILocation(line: 132, column: 9, scope: !494)
!514 = !DILocation(line: 128, column: 14, scope: !480)
!515 = !DILocation(line: 128, column: 14, scope: !480, atomGroup: 255, atomRank: 2)
!516 = !DILocation(line: 129, column: 16, scope: !483, atomGroup: 256, atomRank: 2)
!517 = !DILocation(line: 129, column: 21, scope: !483, atomGroup: 256, atomRank: 1)
!518 = !DILocation(line: 129, column: 25, scope: !483, atomGroup: 257, atomRank: 2)
!519 = !DILocation(line: 129, column: 21, scope: !483, atomGroup: 257, atomRank: 1)
!520 = !DILocation(line: 130, column: 64, scope: !494, atomGroup: 258, atomRank: 1)
!521 = !DILocation(line: 130, column: 120, scope: !494, atomGroup: 259, atomRank: 1)
!522 = !DILocation(line: 130, column: 152, scope: !494, atomGroup: 260, atomRank: 2)
!523 = !DILocation(line: 130, column: 152, scope: !494, atomGroup: 260, atomRank: 1)
!524 = !DILocation(line: 131, column: 79, scope: !494, atomGroup: 261, atomRank: 2)
!525 = !DILocation(line: 131, column: 79, scope: !494, atomGroup: 261, atomRank: 1)
!526 = !DILocation(line: 128, column: 14, scope: !480, atomGroup: 265, atomRank: 2)
!527 = !DILocation(line: 129, column: 16, scope: !483, atomGroup: 266, atomRank: 2)
!528 = !DILocation(line: 129, column: 21, scope: !483, atomGroup: 266, atomRank: 1)
!529 = !DILocation(line: 129, column: 25, scope: !483, atomGroup: 267, atomRank: 2)
!530 = !DILocation(line: 129, column: 21, scope: !483, atomGroup: 267, atomRank: 1)
!531 = !DILocation(line: 130, column: 64, scope: !494, atomGroup: 268, atomRank: 1)
!532 = !DILocation(line: 130, column: 120, scope: !494, atomGroup: 269, atomRank: 1)
!533 = !DILocation(line: 130, column: 152, scope: !494, atomGroup: 270, atomRank: 2)
!534 = !DILocation(line: 130, column: 152, scope: !494, atomGroup: 270, atomRank: 1)
!535 = !DILocation(line: 131, column: 79, scope: !494, atomGroup: 271, atomRank: 2)
!536 = !DILocation(line: 131, column: 79, scope: !494, atomGroup: 271, atomRank: 1)
!537 = !DILocation(line: 135, column: 14, scope: !538, atomGroup: 67, atomRank: 2)
!538 = distinct !DILexicalBlock(scope: !539, file: !104, line: 134, column: 29)
!539 = distinct !DILexicalBlock(scope: !270, file: !104, line: 134, column: 5)
!540 = !DILocation(line: 136, column: 16, scope: !541, atomGroup: 68, atomRank: 2)
!541 = distinct !DILexicalBlock(scope: !538, file: !104, line: 136, column: 13)
!542 = !DILocation(line: 136, column: 21, scope: !541, atomGroup: 68, atomRank: 1)
!543 = !DILocation(line: 136, column: 60, scope: !541)
!544 = !DILocation(line: 136, column: 79, scope: !541)
!545 = !DILocation(line: 136, column: 89, scope: !541)
!546 = !DILocation(line: 136, column: 25, scope: !541, atomGroup: 69, atomRank: 2)
!547 = !DILocation(line: 136, column: 21, scope: !541, atomGroup: 69, atomRank: 1)
!548 = !DILocation(line: 137, column: 13, scope: !549)
!549 = distinct !DILexicalBlock(scope: !541, file: !104, line: 136, column: 102)
!550 = !DILocation(line: 137, column: 26, scope: !549)
!551 = !DILocation(line: 137, column: 46, scope: !549)
!552 = !DILocation(line: 137, column: 64, scope: !549, atomGroup: 70, atomRank: 1)
!553 = !DILocation(line: 137, column: 71, scope: !549)
!554 = !DILocation(line: 137, column: 104, scope: !549)
!555 = !DILocation(line: 137, column: 117, scope: !549)
!556 = !DILocation(line: 137, column: 120, scope: !549, atomGroup: 71, atomRank: 1)
!557 = !DILocation(line: 137, column: 128, scope: !549)
!558 = !DILocation(line: 137, column: 141, scope: !549)
!559 = !DILocation(line: 137, column: 152, scope: !549)
!560 = !DILocation(line: 137, column: 152, scope: !549, atomGroup: 72, atomRank: 2)
!561 = !DILocation(line: 137, column: 152, scope: !549, atomGroup: 72, atomRank: 1)
!562 = !DILocation(line: 138, column: 41, scope: !549)
!563 = !DILocation(line: 138, column: 60, scope: !549)
!564 = !DILocation(line: 138, column: 70, scope: !549)
!565 = !DILocation(line: 138, column: 70, scope: !549, atomGroup: 73, atomRank: 2)
!566 = !DILocation(line: 138, column: 70, scope: !549, atomGroup: 73, atomRank: 1)
!567 = !DILocation(line: 139, column: 9, scope: !549)
!568 = !DILocation(line: 135, column: 14, scope: !538)
!569 = !DILocation(line: 135, column: 14, scope: !538, atomGroup: 275, atomRank: 2)
!570 = !DILocation(line: 136, column: 16, scope: !541, atomGroup: 276, atomRank: 2)
!571 = !DILocation(line: 136, column: 21, scope: !541, atomGroup: 276, atomRank: 1)
!572 = !DILocation(line: 136, column: 25, scope: !541, atomGroup: 277, atomRank: 2)
!573 = !DILocation(line: 136, column: 21, scope: !541, atomGroup: 277, atomRank: 1)
!574 = !DILocation(line: 137, column: 64, scope: !549, atomGroup: 278, atomRank: 1)
!575 = !DILocation(line: 137, column: 120, scope: !549, atomGroup: 279, atomRank: 1)
!576 = !DILocation(line: 137, column: 152, scope: !549, atomGroup: 280, atomRank: 2)
!577 = !DILocation(line: 137, column: 152, scope: !549, atomGroup: 280, atomRank: 1)
!578 = !DILocation(line: 138, column: 70, scope: !549, atomGroup: 281, atomRank: 2)
!579 = !DILocation(line: 138, column: 70, scope: !549, atomGroup: 281, atomRank: 1)
!580 = !DILocation(line: 135, column: 14, scope: !538, atomGroup: 285, atomRank: 2)
!581 = !DILocation(line: 136, column: 16, scope: !541, atomGroup: 286, atomRank: 2)
!582 = !DILocation(line: 136, column: 21, scope: !541, atomGroup: 286, atomRank: 1)
!583 = !DILocation(line: 136, column: 25, scope: !541, atomGroup: 287, atomRank: 2)
!584 = !DILocation(line: 136, column: 21, scope: !541, atomGroup: 287, atomRank: 1)
!585 = !DILocation(line: 137, column: 64, scope: !549, atomGroup: 288, atomRank: 1)
!586 = !DILocation(line: 137, column: 120, scope: !549, atomGroup: 289, atomRank: 1)
!587 = !DILocation(line: 137, column: 152, scope: !549, atomGroup: 290, atomRank: 2)
!588 = !DILocation(line: 137, column: 152, scope: !549, atomGroup: 290, atomRank: 1)
!589 = !DILocation(line: 138, column: 70, scope: !549, atomGroup: 291, atomRank: 2)
!590 = !DILocation(line: 138, column: 70, scope: !549, atomGroup: 291, atomRank: 1)
!591 = !DILocation(line: 143, column: 16, scope: !592, atomGroup: 80, atomRank: 2)
!592 = distinct !DILexicalBlock(scope: !593, file: !104, line: 143, column: 13)
!593 = distinct !DILexicalBlock(scope: !594, file: !104, line: 141, column: 29)
!594 = distinct !DILexicalBlock(scope: !270, file: !104, line: 141, column: 5)
!595 = !DILocation(line: 143, column: 21, scope: !592, atomGroup: 80, atomRank: 1)
!596 = !DILocation(line: 143, column: 54, scope: !592)
!597 = !DILocation(line: 143, column: 73, scope: !592)
!598 = !DILocation(line: 143, column: 26, scope: !592)
!599 = !DILocation(line: 143, column: 82, scope: !592)
!600 = !DILocation(line: 143, column: 88, scope: !592)
!601 = !DILocation(line: 143, column: 88, scope: !592, atomGroup: 81, atomRank: 2)
!602 = !DILocation(line: 143, column: 21, scope: !592, atomGroup: 81, atomRank: 1)
!603 = !DILocation(line: 144, column: 13, scope: !604)
!604 = distinct !DILexicalBlock(scope: !592, file: !104, line: 143, column: 94)
!605 = !DILocation(line: 144, column: 26, scope: !604)
!606 = !DILocation(line: 144, column: 46, scope: !604)
!607 = !DILocation(line: 144, column: 64, scope: !604, atomGroup: 82, atomRank: 1)
!608 = !DILocation(line: 144, column: 71, scope: !604)
!609 = !DILocation(line: 144, column: 104, scope: !604)
!610 = !DILocation(line: 144, column: 117, scope: !604)
!611 = !DILocation(line: 144, column: 120, scope: !604, atomGroup: 83, atomRank: 1)
!612 = !DILocation(line: 144, column: 128, scope: !604)
!613 = !DILocation(line: 144, column: 141, scope: !604)
!614 = !DILocation(line: 144, column: 152, scope: !604)
!615 = !DILocation(line: 144, column: 152, scope: !604, atomGroup: 84, atomRank: 2)
!616 = !DILocation(line: 144, column: 152, scope: !604, atomGroup: 84, atomRank: 1)
!617 = !DILocation(line: 145, column: 41, scope: !604)
!618 = !DILocation(line: 145, column: 60, scope: !604)
!619 = !DILocation(line: 145, column: 13, scope: !604)
!620 = !DILocation(line: 145, column: 75, scope: !604)
!621 = !DILocation(line: 145, column: 75, scope: !604, atomGroup: 85, atomRank: 2)
!622 = !DILocation(line: 145, column: 75, scope: !604, atomGroup: 85, atomRank: 1)
!623 = !DILocation(line: 146, column: 41, scope: !604)
!624 = !DILocation(line: 146, column: 60, scope: !604)
!625 = !DILocation(line: 146, column: 13, scope: !604)
!626 = !DILocation(line: 146, column: 75, scope: !604)
!627 = !DILocation(line: 146, column: 75, scope: !604, atomGroup: 86, atomRank: 2)
!628 = !DILocation(line: 146, column: 75, scope: !604, atomGroup: 86, atomRank: 1)
!629 = !DILocation(line: 147, column: 41, scope: !604)
!630 = !DILocation(line: 147, column: 53, scope: !604)
!631 = !DILocation(line: 147, column: 72, scope: !604)
!632 = !DILocation(line: 147, column: 72, scope: !604, atomGroup: 87, atomRank: 2)
!633 = !DILocation(line: 147, column: 72, scope: !604, atomGroup: 87, atomRank: 1)
!634 = !DILocation(line: 148, column: 9, scope: !604)
!635 = !DILocation(line: 143, column: 16, scope: !592, atomGroup: 296, atomRank: 2)
!636 = !DILocation(line: 143, column: 21, scope: !592, atomGroup: 296, atomRank: 1)
!637 = !DILocation(line: 143, column: 88, scope: !592, atomGroup: 297, atomRank: 2)
!638 = !DILocation(line: 143, column: 21, scope: !592, atomGroup: 297, atomRank: 1)
!639 = !DILocation(line: 144, column: 64, scope: !604, atomGroup: 298, atomRank: 1)
!640 = !DILocation(line: 144, column: 120, scope: !604, atomGroup: 299, atomRank: 1)
!641 = !DILocation(line: 144, column: 152, scope: !604, atomGroup: 300, atomRank: 2)
!642 = !DILocation(line: 144, column: 152, scope: !604, atomGroup: 300, atomRank: 1)
!643 = !DILocation(line: 145, column: 75, scope: !604, atomGroup: 301, atomRank: 2)
!644 = !DILocation(line: 145, column: 75, scope: !604, atomGroup: 301, atomRank: 1)
!645 = !DILocation(line: 146, column: 75, scope: !604, atomGroup: 302, atomRank: 2)
!646 = !DILocation(line: 146, column: 75, scope: !604, atomGroup: 302, atomRank: 1)
!647 = !DILocation(line: 147, column: 72, scope: !604, atomGroup: 303, atomRank: 2)
!648 = !DILocation(line: 147, column: 72, scope: !604, atomGroup: 303, atomRank: 1)
!649 = !DILocation(line: 143, column: 16, scope: !592, atomGroup: 308, atomRank: 2)
!650 = !DILocation(line: 143, column: 21, scope: !592, atomGroup: 308, atomRank: 1)
!651 = !DILocation(line: 143, column: 88, scope: !592, atomGroup: 309, atomRank: 2)
!652 = !DILocation(line: 143, column: 21, scope: !592, atomGroup: 309, atomRank: 1)
!653 = !DILocation(line: 144, column: 64, scope: !604, atomGroup: 310, atomRank: 1)
!654 = !DILocation(line: 144, column: 120, scope: !604, atomGroup: 311, atomRank: 1)
!655 = !DILocation(line: 144, column: 152, scope: !604, atomGroup: 312, atomRank: 2)
!656 = !DILocation(line: 144, column: 152, scope: !604, atomGroup: 312, atomRank: 1)
!657 = !DILocation(line: 145, column: 75, scope: !604, atomGroup: 313, atomRank: 2)
!658 = !DILocation(line: 145, column: 75, scope: !604, atomGroup: 313, atomRank: 1)
!659 = !DILocation(line: 146, column: 75, scope: !604, atomGroup: 314, atomRank: 2)
!660 = !DILocation(line: 146, column: 75, scope: !604, atomGroup: 314, atomRank: 1)
!661 = !DILocation(line: 147, column: 72, scope: !604, atomGroup: 315, atomRank: 2)
!662 = !DILocation(line: 147, column: 72, scope: !604, atomGroup: 315, atomRank: 1)
!663 = !DILocation(line: 151, column: 14, scope: !664, atomGroup: 93, atomRank: 2)
!664 = distinct !DILexicalBlock(scope: !665, file: !104, line: 150, column: 29)
!665 = distinct !DILexicalBlock(scope: !270, file: !104, line: 150, column: 5)
!666 = !DILocation(line: 152, column: 16, scope: !667, atomGroup: 94, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !664, file: !104, line: 152, column: 13)
!668 = !DILocation(line: 152, column: 16, scope: !667, atomGroup: 94, atomRank: 1)
!669 = !DILocation(line: 0, scope: !201, inlinedAt: !670)
!670 = distinct !DILocation(line: 153, column: 13, scope: !671)
!671 = distinct !DILexicalBlock(scope: !667, file: !104, line: 152, column: 22)
!672 = !DILocation(line: 34, column: 5, scope: !201, inlinedAt: !670, atomGroup: 2, atomRank: 1)
!673 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 16, atomRank: 2)
!674 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 16, atomRank: 1)
!675 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 19, atomRank: 2)
!676 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 113, atomRank: 2)
!677 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 113, atomRank: 1)
!678 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 115, atomRank: 2)
!679 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 119, atomRank: 2)
!680 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 119, atomRank: 1)
!681 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 121, atomRank: 2)
!682 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 125, atomRank: 2)
!683 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 125, atomRank: 1)
!684 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 127, atomRank: 2)
!685 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 131, atomRank: 2)
!686 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 131, atomRank: 1)
!687 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 133, atomRank: 2)
!688 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 137, atomRank: 2)
!689 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 137, atomRank: 1)
!690 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 139, atomRank: 2)
!691 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 143, atomRank: 2)
!692 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 143, atomRank: 1)
!693 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 149, atomRank: 2)
!694 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 149, atomRank: 1)
!695 = !DILocation(line: 154, column: 47, scope: !696)
!696 = distinct !DILexicalBlock(scope: !671, file: !104, line: 154, column: 17)
!697 = !DILocation(line: 154, column: 19, scope: !696)
!698 = !DILocation(line: 154, column: 77, scope: !696)
!699 = !DILocation(line: 154, column: 95, scope: !696)
!700 = !DILocation(line: 154, column: 84, scope: !696)
!701 = !DILocation(line: 154, column: 84, scope: !696, atomGroup: 95, atomRank: 2)
!702 = !DILocation(line: 154, column: 17, scope: !696, atomGroup: 95, atomRank: 1)
!703 = !DILocation(line: 155, column: 17, scope: !704)
!704 = distinct !DILexicalBlock(scope: !696, file: !104, line: 154, column: 106)
!705 = !DILocation(line: 155, column: 30, scope: !704)
!706 = !DILocation(line: 155, column: 50, scope: !704)
!707 = !DILocation(line: 155, column: 68, scope: !704, atomGroup: 96, atomRank: 1)
!708 = !DILocation(line: 155, column: 75, scope: !704)
!709 = !DILocation(line: 155, column: 108, scope: !704)
!710 = !DILocation(line: 155, column: 121, scope: !704)
!711 = !DILocation(line: 155, column: 124, scope: !704, atomGroup: 97, atomRank: 1)
!712 = !DILocation(line: 155, column: 132, scope: !704)
!713 = !DILocation(line: 155, column: 145, scope: !704)
!714 = !DILocation(line: 155, column: 156, scope: !704)
!715 = !DILocation(line: 155, column: 156, scope: !704, atomGroup: 98, atomRank: 2)
!716 = !DILocation(line: 155, column: 156, scope: !704, atomGroup: 98, atomRank: 1)
!717 = !DILocation(line: 156, column: 45, scope: !704)
!718 = !DILocation(line: 156, column: 17, scope: !704)
!719 = !DILocation(line: 156, column: 75, scope: !704)
!720 = !DILocation(line: 156, column: 82, scope: !704)
!721 = !DILocation(line: 156, column: 82, scope: !704, atomGroup: 99, atomRank: 2)
!722 = !DILocation(line: 156, column: 82, scope: !704, atomGroup: 99, atomRank: 1)
!723 = !DILocation(line: 157, column: 45, scope: !704)
!724 = !DILocation(line: 157, column: 17, scope: !704)
!725 = !DILocation(line: 157, column: 82, scope: !704)
!726 = !DILocation(line: 157, column: 82, scope: !704, atomGroup: 100, atomRank: 2)
!727 = !DILocation(line: 157, column: 82, scope: !704, atomGroup: 100, atomRank: 1)
!728 = !DILocation(line: 158, column: 45, scope: !704)
!729 = !DILocation(line: 158, column: 64, scope: !704)
!730 = !DILocation(line: 158, column: 17, scope: !704)
!731 = !DILocation(line: 158, column: 81, scope: !704)
!732 = !DILocation(line: 158, column: 81, scope: !704, atomGroup: 101, atomRank: 2)
!733 = !DILocation(line: 158, column: 81, scope: !704, atomGroup: 101, atomRank: 1)
!734 = !DILocation(line: 159, column: 13, scope: !704)
!735 = !DILocation(line: 151, column: 14, scope: !664, atomGroup: 319, atomRank: 2)
!736 = !DILocation(line: 152, column: 16, scope: !667, atomGroup: 320, atomRank: 2)
!737 = !DILocation(line: 152, column: 16, scope: !667, atomGroup: 320, atomRank: 1)
!738 = !DILocation(line: 34, column: 5, scope: !201, inlinedAt: !670, atomGroup: 321, atomRank: 1)
!739 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 325, atomRank: 2)
!740 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 325, atomRank: 1)
!741 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 326, atomRank: 2)
!742 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 327, atomRank: 2)
!743 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 327, atomRank: 1)
!744 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 328, atomRank: 2)
!745 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 329, atomRank: 2)
!746 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 329, atomRank: 1)
!747 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 330, atomRank: 2)
!748 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 331, atomRank: 2)
!749 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 331, atomRank: 1)
!750 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 332, atomRank: 2)
!751 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 333, atomRank: 2)
!752 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 333, atomRank: 1)
!753 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 334, atomRank: 2)
!754 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 335, atomRank: 2)
!755 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 335, atomRank: 1)
!756 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 336, atomRank: 2)
!757 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 337, atomRank: 2)
!758 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 337, atomRank: 1)
!759 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 338, atomRank: 2)
!760 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 338, atomRank: 1)
!761 = !DILocation(line: 154, column: 84, scope: !696, atomGroup: 339, atomRank: 2)
!762 = !DILocation(line: 154, column: 17, scope: !696, atomGroup: 339, atomRank: 1)
!763 = !DILocation(line: 155, column: 68, scope: !704, atomGroup: 340, atomRank: 1)
!764 = !DILocation(line: 155, column: 124, scope: !704, atomGroup: 341, atomRank: 1)
!765 = !DILocation(line: 155, column: 156, scope: !704, atomGroup: 342, atomRank: 2)
!766 = !DILocation(line: 155, column: 156, scope: !704, atomGroup: 342, atomRank: 1)
!767 = !DILocation(line: 156, column: 82, scope: !704, atomGroup: 343, atomRank: 2)
!768 = !DILocation(line: 156, column: 82, scope: !704, atomGroup: 343, atomRank: 1)
!769 = !DILocation(line: 157, column: 82, scope: !704, atomGroup: 344, atomRank: 2)
!770 = !DILocation(line: 157, column: 82, scope: !704, atomGroup: 344, atomRank: 1)
!771 = !DILocation(line: 158, column: 81, scope: !704, atomGroup: 345, atomRank: 2)
!772 = !DILocation(line: 158, column: 81, scope: !704, atomGroup: 345, atomRank: 1)
!773 = !DILocation(line: 151, column: 14, scope: !664, atomGroup: 349, atomRank: 2)
!774 = !DILocation(line: 152, column: 16, scope: !667, atomGroup: 350, atomRank: 2)
!775 = !DILocation(line: 152, column: 16, scope: !667, atomGroup: 350, atomRank: 1)
!776 = !DILocation(line: 34, column: 5, scope: !201, inlinedAt: !670, atomGroup: 351, atomRank: 1)
!777 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 355, atomRank: 2)
!778 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 355, atomRank: 1)
!779 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 356, atomRank: 2)
!780 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 357, atomRank: 2)
!781 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 357, atomRank: 1)
!782 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 358, atomRank: 2)
!783 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 359, atomRank: 2)
!784 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 359, atomRank: 1)
!785 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 360, atomRank: 2)
!786 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 361, atomRank: 2)
!787 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 361, atomRank: 1)
!788 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 362, atomRank: 2)
!789 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 363, atomRank: 2)
!790 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 363, atomRank: 1)
!791 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 364, atomRank: 2)
!792 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 365, atomRank: 2)
!793 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 365, atomRank: 1)
!794 = !DILocation(line: 55, column: 12, scope: !219, inlinedAt: !670, atomGroup: 366, atomRank: 2)
!795 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 367, atomRank: 2)
!796 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 367, atomRank: 1)
!797 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 368, atomRank: 2)
!798 = !DILocation(line: 51, column: 16, scope: !224, inlinedAt: !670, atomGroup: 368, atomRank: 1)
!799 = !DILocation(line: 154, column: 84, scope: !696, atomGroup: 369, atomRank: 2)
!800 = !DILocation(line: 154, column: 17, scope: !696, atomGroup: 369, atomRank: 1)
!801 = !DILocation(line: 155, column: 68, scope: !704, atomGroup: 370, atomRank: 1)
!802 = !DILocation(line: 155, column: 124, scope: !704, atomGroup: 371, atomRank: 1)
!803 = !DILocation(line: 155, column: 156, scope: !704, atomGroup: 372, atomRank: 2)
!804 = !DILocation(line: 155, column: 156, scope: !704, atomGroup: 372, atomRank: 1)
!805 = !DILocation(line: 156, column: 82, scope: !704, atomGroup: 373, atomRank: 2)
!806 = !DILocation(line: 156, column: 82, scope: !704, atomGroup: 373, atomRank: 1)
!807 = !DILocation(line: 157, column: 82, scope: !704, atomGroup: 374, atomRank: 2)
!808 = !DILocation(line: 157, column: 82, scope: !704, atomGroup: 374, atomRank: 1)
!809 = !DILocation(line: 158, column: 81, scope: !704, atomGroup: 375, atomRank: 2)
!810 = !DILocation(line: 158, column: 81, scope: !704, atomGroup: 375, atomRank: 1)
!811 = !DILocation(line: 162, column: 10, scope: !270)
!812 = !DILocation(line: 162, column: 33, scope: !270)
!813 = !DILocation(line: 163, column: 12, scope: !814, atomGroup: 105, atomRank: 2)
!814 = distinct !DILexicalBlock(scope: !270, file: !104, line: 163, column: 9)
!815 = !DILocation(line: 163, column: 12, scope: !814, atomGroup: 105, atomRank: 1)
!816 = !DILocation(line: 162, column: 39, scope: !270, atomGroup: 104, atomRank: 2)
!817 = !DILocation(line: 164, column: 9, scope: !818)
!818 = distinct !DILexicalBlock(scope: !814, file: !104, line: 163, column: 18)
!819 = !DILocation(line: 164, column: 22, scope: !818)
!820 = !DILocation(line: 164, column: 42, scope: !818)
!821 = !DILocation(line: 164, column: 60, scope: !818, atomGroup: 106, atomRank: 1)
!822 = !DILocation(line: 164, column: 67, scope: !818)
!823 = !DILocation(line: 164, column: 100, scope: !818)
!824 = !DILocation(line: 164, column: 113, scope: !818)
!825 = !DILocation(line: 164, column: 116, scope: !818, atomGroup: 107, atomRank: 1)
!826 = !DILocation(line: 164, column: 124, scope: !818)
!827 = !DILocation(line: 164, column: 137, scope: !818)
!828 = !DILocation(line: 164, column: 148, scope: !818)
!829 = !DILocation(line: 164, column: 148, scope: !818, atomGroup: 108, atomRank: 2)
!830 = !DILocation(line: 164, column: 148, scope: !818, atomGroup: 108, atomRank: 1)
!831 = !DILocation(line: 165, column: 80, scope: !818)
!832 = !DILocation(line: 165, column: 37, scope: !818)
!833 = !DILocation(line: 165, column: 49, scope: !818)
!834 = !DILocation(line: 165, column: 68, scope: !818)
!835 = !DILocation(line: 165, column: 68, scope: !818, atomGroup: 109, atomRank: 2)
!836 = !DILocation(line: 165, column: 68, scope: !818, atomGroup: 109, atomRank: 1)
!837 = !DILocation(line: 166, column: 5, scope: !818)
!838 = !DILocation(line: 167, column: 1, scope: !270, atomGroup: 110, atomRank: 1)
!839 = !DISubprogram(name: "memset", scope: !93, file: !93, line: 88, type: !840, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!840 = !DISubroutineType(types: !841)
!841 = !{!842, !842, !11, !76}
!842 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!843 = !DISubprogram(name: "Port_StoryGrantedBall", scope: !104, file: !104, line: 12, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!844 = !DISubroutineType(types: !845)
!845 = !{!13}
!846 = !DISubprogram(name: "Port_StoryUnlockedChapter", scope: !104, file: !104, line: 12, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!847 = !DISubprogram(name: "Save_AddItem", scope: !7, file: !7, line: 192, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubroutineType(types: !849)
!849 = !{null, !11}
!850 = !DISubprogram(name: "BattleResult_GetPtr", scope: !7, file: !7, line: 191, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{!853}
!853 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !854, size: 64)
!854 = !DIDerivedType(tag: DW_TAG_typedef, name: "MBattleResult", file: !7, line: 92, baseType: !855)
!855 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MBattleResult", file: !7, line: 89, size: 576, elements: !856)
!856 = !{!857, !861}
!857 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !855, file: !7, line: 90, baseType: !858, size: 544)
!858 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 544, elements: !859)
!859 = !{!860}
!860 = !DISubrange(count: 68)
!861 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !855, file: !7, line: 91, baseType: !11, size: 32, offset: 544)
!862 = distinct !DISubprogram(name: "HistResult_IsMenuCleared", scope: !104, file: !104, line: 170, type: !863, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !865, keyInstructions: true)
!863 = !DISubroutineType(types: !864)
!864 = !{!11}
!865 = !{!866, !867, !868}
!866 = !DILocalVariable(name: "count", scope: !862, file: !104, line: 171, type: !210)
!867 = !DILocalVariable(name: "result", scope: !862, file: !104, line: 172, type: !11)
!868 = !DILocalVariable(name: "i", scope: !862, file: !104, line: 173, type: !11)
!869 = !DILocation(line: 0, scope: !862)
!870 = !DILocation(line: 175, column: 5, scope: !862, atomGroup: 381, atomRank: 1)
!871 = !DILocation(line: 175, column: 49, scope: !872, atomGroup: 9, atomRank: 2)
!872 = distinct !DILexicalBlock(scope: !862, file: !104, line: 175, column: 5)
!873 = !DILocation(line: 175, column: 19, scope: !872, atomGroup: 4, atomRank: 1)
!874 = !DILocation(line: 175, column: 5, scope: !862, atomGroup: 5, atomRank: 1)
!875 = distinct !{!875, !876, !877}
!876 = !DILocation(line: 175, column: 5, scope: !862)
!877 = !DILocation(line: 180, column: 5, scope: !862)
!878 = !DILocation(line: 176, column: 105, scope: !879)
!879 = distinct !DILexicalBlock(scope: !880, file: !104, line: 176, column: 13)
!880 = distinct !DILexicalBlock(scope: !872, file: !104, line: 175, column: 53)
!881 = !DILocation(line: 176, column: 94, scope: !879)
!882 = !DILocation(line: 176, column: 94, scope: !879, atomGroup: 6, atomRank: 2)
!883 = !DILocation(line: 176, column: 13, scope: !879, atomGroup: 6, atomRank: 1)
!884 = !DILocation(line: 181, column: 5, scope: !862, atomGroup: 12, atomRank: 1)
!885 = distinct !DISubprogram(name: "HistResult_Init", scope: !104, file: !104, line: 189, type: !848, scopeLine: 189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !886, keyInstructions: true)
!886 = !{!887, !888, !889, !890}
!887 = !DILocalVariable(name: "section", arg: 1, scope: !885, file: !104, line: 189, type: !11)
!888 = !DILocalVariable(name: "res", scope: !885, file: !104, line: 190, type: !91)
!889 = !DILocalVariable(name: "flags", scope: !885, file: !104, line: 191, type: !11)
!890 = !DILocalVariable(name: "bg", scope: !885, file: !104, line: 192, type: !11)
!891 = distinct !DIAssignID()
!892 = !DILocation(line: 0, scope: !885)
!893 = !DILocation(line: 190, column: 5, scope: !885)
!894 = !DILocation(line: 190, column: 30, scope: !885, atomGroup: 1, atomRank: 1)
!895 = distinct !DIAssignID()
!896 = !DILocation(line: 194, column: 13, scope: !885, atomGroup: 2, atomRank: 2)
!897 = !DILocation(line: 196, column: 27, scope: !885)
!898 = !DILocation(line: 196, column: 27, scope: !885, atomGroup: 4, atomRank: 2)
!899 = !DILocation(line: 196, column: 27, scope: !885, atomGroup: 4, atomRank: 1)
!900 = !DILocation(line: 196, column: 25, scope: !885, atomGroup: 382, atomRank: 1)
!901 = !DILocation(line: 197, column: 9, scope: !902)
!902 = distinct !DILexicalBlock(scope: !885, file: !104, line: 197, column: 9)
!903 = !DILocation(line: 196, column: 48, scope: !885)
!904 = !DILocation(line: 197, column: 9, scope: !902, atomGroup: 5, atomRank: 2)
!905 = !DILocation(line: 196, column: 25, scope: !885, atomGroup: 3, atomRank: 1)
!906 = !DILocation(line: 197, column: 9, scope: !902, atomGroup: 5, atomRank: 1)
!907 = !DILocation(line: 199, column: 19, scope: !885, atomGroup: 8, atomRank: 3)
!908 = !DILocation(line: 199, column: 19, scope: !885, atomGroup: 8, atomRank: 2)
!909 = !DILocation(line: 199, column: 17, scope: !885, atomGroup: 8, atomRank: 1)
!910 = !DILocation(line: 200, column: 5, scope: !885)
!911 = !DILocation(line: 201, column: 72, scope: !885)
!912 = !DILocation(line: 201, column: 87, scope: !885)
!913 = !DILocation(line: 201, column: 139, scope: !885)
!914 = !DILocation(line: 201, column: 83, scope: !885, atomGroup: 9, atomRank: 2)
!915 = !DILocation(line: 201, column: 5, scope: !885)
!916 = !DILocation(line: 201, column: 23, scope: !885, atomGroup: 9, atomRank: 1)
!917 = !DILocation(line: 202, column: 38, scope: !885)
!918 = !DILocation(line: 202, column: 51, scope: !885)
!919 = !DILocation(line: 202, column: 24, scope: !885, atomGroup: 10, atomRank: 3)
!920 = !DILocation(line: 202, column: 24, scope: !885, atomGroup: 10, atomRank: 2)
!921 = !DILocation(line: 202, column: 5, scope: !885)
!922 = !DILocation(line: 202, column: 18, scope: !885)
!923 = !DILocation(line: 202, column: 22, scope: !885, atomGroup: 10, atomRank: 1)
!924 = !DILocation(line: 203, column: 39, scope: !885)
!925 = !DILocation(line: 203, column: 50, scope: !885)
!926 = !DILocation(line: 203, column: 72, scope: !885)
!927 = !DILocation(line: 203, column: 59, scope: !885)
!928 = !DILocation(line: 203, column: 80, scope: !885)
!929 = !DILocation(line: 203, column: 25, scope: !885, atomGroup: 11, atomRank: 3)
!930 = !DILocation(line: 203, column: 25, scope: !885, atomGroup: 11, atomRank: 2)
!931 = !DILocation(line: 203, column: 5, scope: !885)
!932 = !DILocation(line: 203, column: 18, scope: !885)
!933 = !DILocation(line: 203, column: 23, scope: !885, atomGroup: 11, atomRank: 1)
!934 = !DILocation(line: 204, column: 42, scope: !885)
!935 = !DILocation(line: 204, column: 55, scope: !885)
!936 = !DILocation(line: 204, column: 28, scope: !885, atomGroup: 12, atomRank: 3)
!937 = !DILocation(line: 204, column: 28, scope: !885, atomGroup: 12, atomRank: 2)
!938 = !DILocation(line: 204, column: 5, scope: !885)
!939 = !DILocation(line: 204, column: 18, scope: !885)
!940 = !DILocation(line: 204, column: 26, scope: !885, atomGroup: 12, atomRank: 1)
!941 = !DILocation(line: 205, column: 15, scope: !942)
!942 = distinct !DILexicalBlock(scope: !885, file: !104, line: 205, column: 9)
!943 = !DILocation(line: 205, column: 15, scope: !942, atomGroup: 13, atomRank: 2)
!944 = !DILocation(line: 205, column: 15, scope: !942, atomGroup: 13, atomRank: 1)
!945 = !DILocation(line: 206, column: 14, scope: !946, atomGroup: 14, atomRank: 2)
!946 = distinct !DILexicalBlock(scope: !942, file: !104, line: 205, column: 20)
!947 = !DILocation(line: 208, column: 14, scope: !948)
!948 = distinct !DILexicalBlock(scope: !946, file: !104, line: 208, column: 13)
!949 = !DILocation(line: 208, column: 14, scope: !948, atomGroup: 15, atomRank: 2)
!950 = !DILocation(line: 208, column: 13, scope: !948, atomGroup: 15, atomRank: 1)
!951 = !DILocation(line: 210, column: 103, scope: !948)
!952 = !DILocation(line: 210, column: 114, scope: !948)
!953 = !DILocation(line: 210, column: 100, scope: !948)
!954 = !DILocation(line: 210, column: 37, scope: !948)
!955 = !DILocation(line: 210, column: 72, scope: !948)
!956 = !DILocation(line: 210, column: 9, scope: !948)
!957 = !DILocation(line: 210, column: 88, scope: !948)
!958 = !DILocation(line: 210, column: 88, scope: !948, atomGroup: 16, atomRank: 2)
!959 = !DILocation(line: 210, column: 88, scope: !948, atomGroup: 16, atomRank: 1)
!960 = !DILocation(line: 213, column: 9, scope: !961)
!961 = distinct !DILexicalBlock(scope: !942, file: !104, line: 211, column: 12)
!962 = !DILocation(line: 213, column: 22, scope: !961)
!963 = !DILocation(line: 213, column: 28, scope: !961)
!964 = !DILocation(line: 213, column: 28, scope: !961, atomGroup: 18, atomRank: 2)
!965 = !DILocation(line: 213, column: 28, scope: !961, atomGroup: 18, atomRank: 1)
!966 = !DILocation(line: 0, scope: !942)
!967 = !DILocation(line: 215, column: 44, scope: !885)
!968 = !DILocation(line: 215, column: 27, scope: !885, atomGroup: 19, atomRank: 3)
!969 = !DILocation(line: 215, column: 27, scope: !885, atomGroup: 19, atomRank: 2)
!970 = !DILocation(line: 215, column: 5, scope: !885)
!971 = !DILocation(line: 215, column: 18, scope: !885)
!972 = !DILocation(line: 215, column: 25, scope: !885, atomGroup: 19, atomRank: 1)
!973 = !DILocation(line: 216, column: 40, scope: !885)
!974 = !DILocation(line: 216, column: 53, scope: !885)
!975 = !DILocation(line: 216, column: 26, scope: !885, atomGroup: 20, atomRank: 3)
!976 = !DILocation(line: 216, column: 26, scope: !885, atomGroup: 20, atomRank: 2)
!977 = !DILocation(line: 216, column: 5, scope: !885)
!978 = !DILocation(line: 216, column: 18, scope: !885)
!979 = !DILocation(line: 216, column: 24, scope: !885, atomGroup: 20, atomRank: 1)
!980 = !DILocation(line: 217, column: 11, scope: !885)
!981 = !DILocation(line: 217, column: 24, scope: !885)
!982 = !DILocation(line: 217, column: 24, scope: !885, atomGroup: 21, atomRank: 2)
!983 = !DILocation(line: 217, column: 9, scope: !885, atomGroup: 21, atomRank: 1)
!984 = distinct !DIAssignID()
!985 = !DILocation(line: 218, column: 31, scope: !885)
!986 = !DILocation(line: 218, column: 5, scope: !885)
!987 = !DILocation(line: 219, column: 5, scope: !885, atomGroup: 22, atomRank: 1)
!988 = !DILocation(line: 221, column: 34, scope: !989)
!989 = distinct !DILexicalBlock(scope: !885, file: !104, line: 219, column: 17)
!990 = !DILocation(line: 221, column: 40, scope: !989)
!991 = !DILocation(line: 221, column: 9, scope: !989)
!992 = !DILocation(line: 221, column: 30, scope: !989, atomGroup: 23, atomRank: 1)
!993 = !DILocation(line: 222, column: 33, scope: !989)
!994 = !DILocation(line: 222, column: 39, scope: !989)
!995 = !DILocation(line: 222, column: 43, scope: !989, atomGroup: 24, atomRank: 2)
!996 = !DILocation(line: 223, column: 9, scope: !989, atomGroup: 25, atomRank: 1)
!997 = !DILocation(line: 225, column: 34, scope: !989)
!998 = !DILocation(line: 225, column: 40, scope: !989)
!999 = !DILocation(line: 226, column: 9, scope: !989, atomGroup: 27, atomRank: 1)
!1000 = !DILocation(line: 228, column: 34, scope: !989)
!1001 = !DILocation(line: 228, column: 40, scope: !989)
!1002 = !DILocation(line: 229, column: 9, scope: !989, atomGroup: 29, atomRank: 1)
!1003 = !DILocation(line: 231, column: 34, scope: !989)
!1004 = !DILocation(line: 231, column: 40, scope: !989)
!1005 = !DILocation(line: 232, column: 9, scope: !989, atomGroup: 31, atomRank: 1)
!1006 = !DILocation(line: 0, scope: !989)
!1007 = !DILocation(line: 234, column: 62, scope: !885)
!1008 = !DILocation(line: 234, column: 75, scope: !885)
!1009 = !DILocation(line: 234, column: 84, scope: !885)
!1010 = !DILocation(line: 234, column: 137, scope: !885)
!1011 = !DILocation(line: 234, column: 80, scope: !885, atomGroup: 32, atomRank: 2)
!1012 = !DILocation(line: 234, column: 9, scope: !885, atomGroup: 32, atomRank: 1)
!1013 = distinct !DIAssignID()
!1014 = !DILocation(line: 234, column: 171, scope: !885)
!1015 = !DILocation(line: 234, column: 145, scope: !885)
!1016 = !DILocation(line: 235, column: 23, scope: !885, atomGroup: 33, atomRank: 2)
!1017 = !DILocation(line: 235, column: 5, scope: !885)
!1018 = !DILocation(line: 235, column: 18, scope: !885)
!1019 = !DILocation(line: 235, column: 21, scope: !885, atomGroup: 33, atomRank: 1)
!1020 = !DILocation(line: 236, column: 62, scope: !885)
!1021 = !DILocation(line: 236, column: 75, scope: !885)
!1022 = !DILocation(line: 236, column: 88, scope: !885)
!1023 = !DILocation(line: 236, column: 145, scope: !885)
!1024 = !DILocation(line: 236, column: 84, scope: !885, atomGroup: 34, atomRank: 2)
!1025 = !DILocation(line: 236, column: 9, scope: !885, atomGroup: 34, atomRank: 1)
!1026 = distinct !DIAssignID()
!1027 = !DILocation(line: 236, column: 179, scope: !885)
!1028 = !DILocation(line: 236, column: 153, scope: !885)
!1029 = !DILocation(line: 237, column: 29, scope: !885)
!1030 = !DILocation(line: 237, column: 35, scope: !885)
!1031 = !DILocation(line: 237, column: 39, scope: !885, atomGroup: 35, atomRank: 2)
!1032 = !DILocation(line: 237, column: 5, scope: !885)
!1033 = !DILocation(line: 237, column: 25, scope: !885, atomGroup: 35, atomRank: 1)
!1034 = !DILocation(line: 238, column: 62, scope: !885)
!1035 = !DILocation(line: 238, column: 75, scope: !885)
!1036 = !DILocation(line: 238, column: 84, scope: !885)
!1037 = !DILocation(line: 238, column: 137, scope: !885)
!1038 = !DILocation(line: 238, column: 80, scope: !885, atomGroup: 36, atomRank: 2)
!1039 = !DILocation(line: 238, column: 9, scope: !885, atomGroup: 36, atomRank: 1)
!1040 = distinct !DIAssignID()
!1041 = !DILocation(line: 238, column: 171, scope: !885)
!1042 = !DILocation(line: 238, column: 145, scope: !885)
!1043 = !DILocation(line: 239, column: 29, scope: !885)
!1044 = !DILocation(line: 239, column: 35, scope: !885)
!1045 = !DILocation(line: 239, column: 5, scope: !885)
!1046 = !DILocation(line: 239, column: 25, scope: !885, atomGroup: 37, atomRank: 1)
!1047 = !DILocation(line: 240, column: 29, scope: !885)
!1048 = !DILocation(line: 240, column: 35, scope: !885)
!1049 = !DILocation(line: 240, column: 39, scope: !885, atomGroup: 38, atomRank: 2)
!1050 = !DILocation(line: 240, column: 5, scope: !885)
!1051 = !DILocation(line: 240, column: 18, scope: !885)
!1052 = !DILocation(line: 240, column: 25, scope: !885, atomGroup: 38, atomRank: 1)
!1053 = !DILocation(line: 241, column: 29, scope: !885)
!1054 = !DILocation(line: 241, column: 35, scope: !885)
!1055 = !DILocation(line: 241, column: 39, scope: !885, atomGroup: 39, atomRank: 2)
!1056 = !DILocation(line: 241, column: 5, scope: !885)
!1057 = !DILocation(line: 241, column: 25, scope: !885, atomGroup: 39, atomRank: 1)
!1058 = !DILocation(line: 242, column: 29, scope: !885)
!1059 = !DILocation(line: 242, column: 35, scope: !885)
!1060 = !DILocation(line: 242, column: 39, scope: !885, atomGroup: 40, atomRank: 2)
!1061 = !DILocation(line: 242, column: 5, scope: !885)
!1062 = !DILocation(line: 242, column: 25, scope: !885, atomGroup: 40, atomRank: 1)
!1063 = !DILocation(line: 243, column: 29, scope: !885)
!1064 = !DILocation(line: 243, column: 35, scope: !885)
!1065 = !DILocation(line: 243, column: 39, scope: !885, atomGroup: 41, atomRank: 2)
!1066 = !DILocation(line: 243, column: 5, scope: !885)
!1067 = !DILocation(line: 243, column: 25, scope: !885, atomGroup: 41, atomRank: 1)
!1068 = !DILocation(line: 244, column: 29, scope: !885)
!1069 = !DILocation(line: 244, column: 35, scope: !885)
!1070 = !DILocation(line: 244, column: 39, scope: !885, atomGroup: 42, atomRank: 2)
!1071 = !DILocation(line: 244, column: 5, scope: !885)
!1072 = !DILocation(line: 244, column: 25, scope: !885, atomGroup: 42, atomRank: 1)
!1073 = !DILocation(line: 245, column: 62, scope: !885)
!1074 = !DILocation(line: 245, column: 75, scope: !885)
!1075 = !DILocation(line: 245, column: 84, scope: !885)
!1076 = !DILocation(line: 245, column: 137, scope: !885)
!1077 = !DILocation(line: 245, column: 80, scope: !885, atomGroup: 43, atomRank: 2)
!1078 = !DILocation(line: 245, column: 9, scope: !885, atomGroup: 43, atomRank: 1)
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 245, column: 171, scope: !885)
!1081 = !DILocation(line: 245, column: 145, scope: !885)
!1082 = !DILocation(line: 246, column: 29, scope: !885)
!1083 = !DILocation(line: 246, column: 35, scope: !885)
!1084 = !DILocation(line: 246, column: 5, scope: !885)
!1085 = !DILocation(line: 246, column: 25, scope: !885, atomGroup: 44, atomRank: 1)
!1086 = !DILocation(line: 247, column: 29, scope: !885)
!1087 = !DILocation(line: 247, column: 35, scope: !885)
!1088 = !DILocation(line: 247, column: 39, scope: !885, atomGroup: 45, atomRank: 2)
!1089 = !DILocation(line: 247, column: 5, scope: !885)
!1090 = !DILocation(line: 247, column: 25, scope: !885, atomGroup: 45, atomRank: 1)
!1091 = !DILocation(line: 248, column: 19, scope: !885)
!1092 = !DILocation(line: 248, column: 32, scope: !885)
!1093 = !DILocation(line: 248, column: 18, scope: !885)
!1094 = !DILocation(line: 248, column: 79, scope: !885)
!1095 = !DILocation(line: 248, column: 88, scope: !885)
!1096 = !DILocation(line: 248, column: 141, scope: !885)
!1097 = !DILocation(line: 248, column: 84, scope: !885)
!1098 = !DILocation(line: 248, column: 42, scope: !885)
!1099 = !DILocation(line: 248, column: 162, scope: !885)
!1100 = !DILocation(line: 248, column: 149, scope: !885)
!1101 = !DILocation(line: 248, column: 5, scope: !885)
!1102 = !DILocation(line: 249, column: 17, scope: !885)
!1103 = !DILocation(line: 249, column: 30, scope: !885)
!1104 = !DILocation(line: 249, column: 16, scope: !885)
!1105 = !DILocation(line: 249, column: 5, scope: !885)
!1106 = !DILocation(line: 250, column: 41, scope: !885)
!1107 = !DILocation(line: 250, column: 54, scope: !885)
!1108 = !DILocation(line: 250, column: 63, scope: !885)
!1109 = !DILocation(line: 250, column: 116, scope: !885)
!1110 = !DILocation(line: 250, column: 59, scope: !885)
!1111 = !DILocation(line: 250, column: 17, scope: !885)
!1112 = !DILocation(line: 250, column: 5, scope: !885)
!1113 = !DILocation(line: 251, column: 9, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !885, file: !104, line: 251, column: 9)
!1115 = !DILocation(line: 251, column: 22, scope: !1114)
!1116 = !DILocation(line: 251, column: 28, scope: !1114)
!1117 = !DILocation(line: 251, column: 28, scope: !1114, atomGroup: 46, atomRank: 2)
!1118 = !DILocation(line: 251, column: 28, scope: !1114, atomGroup: 46, atomRank: 1)
!1119 = !DILocation(line: 252, column: 22, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1114, file: !104, line: 251, column: 36)
!1121 = !DILocation(line: 252, column: 34, scope: !1120, atomGroup: 47, atomRank: 1)
!1122 = !DILocation(line: 253, column: 9, scope: !1120)
!1123 = !DILocation(line: 254, column: 5, scope: !1120)
!1124 = !DILocation(line: 257, column: 14, scope: !1125)
!1125 = distinct !DILexicalBlock(scope: !1126, file: !104, line: 257, column: 13)
!1126 = distinct !DILexicalBlock(scope: !1114, file: !104, line: 254, column: 12)
!1127 = !DILocation(line: 257, column: 14, scope: !1125, atomGroup: 48, atomRank: 2)
!1128 = !DILocation(line: 257, column: 34, scope: !1125, atomGroup: 48, atomRank: 1)
!1129 = !DILocation(line: 0, scope: !862, inlinedAt: !1130)
!1130 = distinct !DILocation(line: 259, column: 13, scope: !1125)
!1131 = !DILocation(line: 175, column: 5, scope: !862, inlinedAt: !1130, atomGroup: 381, atomRank: 1)
!1132 = !DILocation(line: 175, column: 49, scope: !872, inlinedAt: !1130, atomGroup: 9, atomRank: 2)
!1133 = !DILocation(line: 175, column: 19, scope: !872, inlinedAt: !1130, atomGroup: 4, atomRank: 1)
!1134 = !DILocation(line: 175, column: 5, scope: !862, inlinedAt: !1130, atomGroup: 5, atomRank: 1)
!1135 = distinct !{!1135, !1136, !1137}
!1136 = !DILocation(line: 175, column: 5, scope: !862, inlinedAt: !1130)
!1137 = !DILocation(line: 180, column: 5, scope: !862, inlinedAt: !1130)
!1138 = !DILocation(line: 176, column: 105, scope: !879, inlinedAt: !1130)
!1139 = !DILocation(line: 176, column: 94, scope: !879, inlinedAt: !1130)
!1140 = !DILocation(line: 176, column: 94, scope: !879, inlinedAt: !1130, atomGroup: 6, atomRank: 2)
!1141 = !DILocation(line: 176, column: 13, scope: !879, inlinedAt: !1130, atomGroup: 6, atomRank: 1)
!1142 = !DILocation(line: 259, column: 92, scope: !1125)
!1143 = !DILocation(line: 259, column: 45, scope: !1125)
!1144 = !DILocation(line: 259, column: 117, scope: !1125)
!1145 = !DILocation(line: 259, column: 123, scope: !1125)
!1146 = !DILocation(line: 259, column: 123, scope: !1125, atomGroup: 50, atomRank: 2)
!1147 = !DILocation(line: 259, column: 40, scope: !1125, atomGroup: 50, atomRank: 1)
!1148 = !DILocation(line: 0, scope: !1125)
!1149 = !DILocation(line: 264, column: 9, scope: !1126)
!1150 = !DILocation(line: 266, column: 1, scope: !885)
!1151 = !DILocation(line: 266, column: 1, scope: !885, atomGroup: 51, atomRank: 1)
!1152 = !DISubprogram(name: "BattleResult_GetFlags", scope: !93, file: !93, line: 158, type: !863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1153 = !DISubprogram(name: "Port_StoryActive", scope: !104, file: !104, line: 10, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1154 = !DISubprogram(name: "Port_StoryLastOutcome", scope: !104, file: !104, line: 10, type: !1155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1155 = !DISubroutineType(types: !1156)
!1156 = !{!13, !1157, !1157}
!1157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!1158 = !DISubprogram(name: "Heap_Alloc", scope: !93, file: !93, line: 90, type: !1159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1159 = !DISubroutineType(types: !1160)
!1160 = !{!842, !11, !76, !11, !11}
!1161 = !DISubprogram(name: "Sprite_Unpack", scope: !93, file: !93, line: 92, type: !1162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{!842, !842, !842, !204}
!1164 = !DISubprogram(name: "File_LoadSync", scope: !93, file: !93, line: 89, type: !1165, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1165 = !DISubroutineType(types: !1166)
!1166 = !{!842, !11, !842, !11}
!1167 = !DISubprogram(name: "Rand_Range", scope: !93, file: !93, line: 98, type: !1168, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1168 = !DISubroutineType(types: !1169)
!1169 = !{!76, !76}
!1170 = !DISubprogram(name: "Res_RelocateOffsets", scope: !93, file: !93, line: 94, type: !1171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{null, !842, !842, !842}
!1173 = !DISubprogram(name: "Flash_Create", scope: !93, file: !93, line: 99, type: !1174, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1174 = !DISubroutineType(types: !1175)
!1175 = !{null, !1176, !842, !842}
!1176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!1177 = !DISubprogram(name: "Flash_Play", scope: !93, file: !93, line: 103, type: !1178, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1178 = !DISubroutineType(types: !1179)
!1179 = !{null, !1176, !11}
!1180 = !DISubprogram(name: "GetWin_Init", scope: !7, file: !7, line: 194, type: !1181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1181 = !DISubroutineType(types: !1182)
!1182 = !{null, !842, !11}
!1183 = !DISubprogram(name: "StreamSe_PlayPausedDefault", scope: !7, file: !7, line: 203, type: !1184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1184 = !DISubroutineType(types: !1185)
!1185 = !{null, !11, !11}
!1186 = distinct !DISubprogram(name: "HistResult_Term", scope: !104, file: !104, line: 275, type: !271, scopeLine: 275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1187, keyInstructions: true)
!1187 = !{!1188}
!1188 = !DILocalVariable(name: "i", scope: !1186, file: !104, line: 276, type: !11)
!1189 = !DILocation(line: 278, column: 5, scope: !1186)
!1190 = !DILocation(line: 0, scope: !1186)
!1191 = !DILocation(line: 280, column: 24, scope: !1192)
!1192 = distinct !DILexicalBlock(scope: !1193, file: !104, line: 279, column: 29)
!1193 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 279, column: 5)
!1194 = !DILocation(line: 280, column: 37, scope: !1192)
!1195 = !DILocation(line: 280, column: 23, scope: !1192)
!1196 = !DILocation(line: 280, column: 9, scope: !1192)
!1197 = !DILocation(line: 282, column: 10, scope: !1198)
!1198 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 282, column: 9)
!1199 = !DILocation(line: 282, column: 23, scope: !1198)
!1200 = !DILocation(line: 282, column: 30, scope: !1198, atomGroup: 6, atomRank: 2)
!1201 = !DILocation(line: 282, column: 30, scope: !1198, atomGroup: 6, atomRank: 1)
!1202 = !DILocation(line: 282, column: 48, scope: !1203)
!1203 = distinct !DILexicalBlock(scope: !1198, file: !104, line: 282, column: 36)
!1204 = !DILocation(line: 282, column: 38, scope: !1203)
!1205 = !DILocation(line: 282, column: 70, scope: !1203)
!1206 = !DILocation(line: 282, column: 83, scope: !1203)
!1207 = !DILocation(line: 282, column: 90, scope: !1203, atomGroup: 7, atomRank: 1)
!1208 = !DILocation(line: 283, column: 10, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 283, column: 9)
!1210 = !DILocation(line: 282, column: 95, scope: !1203)
!1211 = !DILocation(line: 283, column: 23, scope: !1209)
!1212 = !DILocation(line: 283, column: 31, scope: !1209, atomGroup: 8, atomRank: 2)
!1213 = !DILocation(line: 283, column: 31, scope: !1209, atomGroup: 8, atomRank: 1)
!1214 = !DILocation(line: 283, column: 49, scope: !1215)
!1215 = distinct !DILexicalBlock(scope: !1209, file: !104, line: 283, column: 37)
!1216 = !DILocation(line: 283, column: 39, scope: !1215)
!1217 = !DILocation(line: 283, column: 72, scope: !1215)
!1218 = !DILocation(line: 283, column: 85, scope: !1215)
!1219 = !DILocation(line: 283, column: 93, scope: !1215, atomGroup: 9, atomRank: 1)
!1220 = !DILocation(line: 284, column: 10, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 284, column: 9)
!1222 = !DILocation(line: 283, column: 98, scope: !1215)
!1223 = !DILocation(line: 284, column: 23, scope: !1221)
!1224 = !DILocation(line: 284, column: 32, scope: !1221, atomGroup: 10, atomRank: 2)
!1225 = !DILocation(line: 284, column: 32, scope: !1221, atomGroup: 10, atomRank: 1)
!1226 = !DILocation(line: 284, column: 50, scope: !1227)
!1227 = distinct !DILexicalBlock(scope: !1221, file: !104, line: 284, column: 38)
!1228 = !DILocation(line: 284, column: 40, scope: !1227)
!1229 = !DILocation(line: 284, column: 74, scope: !1227)
!1230 = !DILocation(line: 284, column: 87, scope: !1227)
!1231 = !DILocation(line: 284, column: 96, scope: !1227, atomGroup: 11, atomRank: 1)
!1232 = !DILocation(line: 285, column: 10, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 285, column: 9)
!1234 = !DILocation(line: 284, column: 101, scope: !1227)
!1235 = !DILocation(line: 285, column: 23, scope: !1233)
!1236 = !DILocation(line: 285, column: 29, scope: !1233, atomGroup: 12, atomRank: 2)
!1237 = !DILocation(line: 285, column: 29, scope: !1233, atomGroup: 12, atomRank: 1)
!1238 = !DILocation(line: 285, column: 47, scope: !1239)
!1239 = distinct !DILexicalBlock(scope: !1233, file: !104, line: 285, column: 35)
!1240 = !DILocation(line: 285, column: 37, scope: !1239)
!1241 = !DILocation(line: 285, column: 68, scope: !1239)
!1242 = !DILocation(line: 285, column: 81, scope: !1239)
!1243 = !DILocation(line: 285, column: 87, scope: !1239, atomGroup: 13, atomRank: 1)
!1244 = !DILocation(line: 286, column: 10, scope: !1245)
!1245 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 286, column: 9)
!1246 = !DILocation(line: 285, column: 92, scope: !1239)
!1247 = !DILocation(line: 286, column: 23, scope: !1245)
!1248 = !DILocation(line: 286, column: 28, scope: !1245, atomGroup: 14, atomRank: 2)
!1249 = !DILocation(line: 286, column: 28, scope: !1245, atomGroup: 14, atomRank: 1)
!1250 = !DILocation(line: 286, column: 46, scope: !1251)
!1251 = distinct !DILexicalBlock(scope: !1245, file: !104, line: 286, column: 34)
!1252 = !DILocation(line: 286, column: 36, scope: !1251)
!1253 = !DILocation(line: 286, column: 66, scope: !1251)
!1254 = !DILocation(line: 286, column: 79, scope: !1251)
!1255 = !DILocation(line: 286, column: 84, scope: !1251, atomGroup: 15, atomRank: 1)
!1256 = !DILocation(line: 287, column: 10, scope: !1257)
!1257 = distinct !DILexicalBlock(scope: !1186, file: !104, line: 287, column: 9)
!1258 = !DILocation(line: 286, column: 89, scope: !1251)
!1259 = !DILocation(line: 287, column: 23, scope: !1257, atomGroup: 16, atomRank: 2)
!1260 = !DILocation(line: 287, column: 23, scope: !1257, atomGroup: 16, atomRank: 1)
!1261 = !DILocation(line: 287, column: 41, scope: !1262)
!1262 = distinct !DILexicalBlock(scope: !1257, file: !104, line: 287, column: 29)
!1263 = !DILocation(line: 287, column: 31, scope: !1262)
!1264 = !DILocation(line: 287, column: 69, scope: !1262, atomGroup: 17, atomRank: 1)
!1265 = !DILocation(line: 287, column: 74, scope: !1262)
!1266 = !DILocation(line: 288, column: 1, scope: !1186, atomGroup: 18, atomRank: 1)
!1267 = !DISubprogram(name: "GetWin_Term", scope: !7, file: !7, line: 195, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubprogram(name: "Flash_Destroy", scope: !93, file: !93, line: 100, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubroutineType(types: !1270)
!1270 = !{null, !1176}
!1271 = !DISubprogram(name: "Heap_Free", scope: !93, file: !93, line: 91, type: !1272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{null, !842}
!1274 = distinct !DISubprogram(name: "HistResult_Draw", scope: !104, file: !104, line: 291, type: !271, scopeLine: 291, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1275, keyInstructions: true)
!1275 = !{!1276, !1282, !1291, !1295, !1296, !1298, !1300, !1302, !1303}
!1276 = !DILocalVariable(name: "ref", scope: !1274, file: !104, line: 292, type: !1277)
!1277 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !93, line: 35, baseType: !1278)
!1278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !93, line: 32, size: 64, elements: !1279)
!1279 = !{!1280, !1281}
!1280 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1278, file: !93, line: 33, baseType: !11, size: 32)
!1281 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !1278, file: !93, line: 34, baseType: !11, size: 32, offset: 32)
!1282 = !DILocalVariable(name: "uv", scope: !1274, file: !104, line: 293, type: !1283)
!1283 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !93, line: 44, baseType: !1284)
!1284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !93, line: 38, size: 160, elements: !1285)
!1285 = !{!1286, !1287, !1288, !1289, !1290}
!1286 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !1284, file: !93, line: 39, baseType: !11, size: 32)
!1287 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !1284, file: !93, line: 40, baseType: !11, size: 32, offset: 32)
!1288 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !1284, file: !93, line: 41, baseType: !11, size: 32, offset: 64)
!1289 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !1284, file: !93, line: 42, baseType: !11, size: 32, offset: 96)
!1290 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1284, file: !93, line: 43, baseType: !11, size: 32, offset: 128)
!1291 = !DILocalVariable(name: "name", scope: !1274, file: !104, line: 294, type: !1292)
!1292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 512, elements: !1293)
!1293 = !{!1294}
!1294 = !DISubrange(count: 64)
!1295 = !DILocalVariable(name: "i", scope: !1274, file: !104, line: 295, type: !11)
!1296 = !DILocalVariable(name: "flash", scope: !1274, file: !104, line: 296, type: !1297)
!1297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!1298 = !DILocalVariable(name: "__r2l1", scope: !1299, file: !104, line: 337, type: !13)
!1299 = distinct !DILexicalBlock(scope: !1274, file: !104, line: 337, column: 6)
!1300 = !DILocalVariable(name: "__r2l2", scope: !1299, file: !104, line: 339, type: !1301)
!1301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!1302 = !DILocalVariable(name: "__r2l3", scope: !1299, file: !104, line: 339, type: !1297)
!1303 = !DILocalVariable(name: "speed", scope: !1304, file: !104, line: 341, type: !181)
!1304 = distinct !DILexicalBlock(scope: !1274, file: !104, line: 340, column: 5)
!1305 = distinct !DIAssignID()
!1306 = !DILocation(line: 0, scope: !1274)
!1307 = distinct !DIAssignID()
!1308 = distinct !DIAssignID()
!1309 = !DILocation(line: 292, column: 5, scope: !1274)
!1310 = !DILocation(line: 293, column: 5, scope: !1274)
!1311 = !DILocation(line: 294, column: 5, scope: !1274)
!1312 = !DILocation(line: 298, column: 24, scope: !1274)
!1313 = !DILocation(line: 298, column: 37, scope: !1274)
!1314 = !DILocation(line: 298, column: 5, scope: !1274)
!1315 = !DILocation(line: 299, column: 14, scope: !1274)
!1316 = !DILocation(line: 299, column: 27, scope: !1274)
!1317 = !DILocation(line: 301, column: 9, scope: !1318)
!1318 = distinct !DILexicalBlock(scope: !1319, file: !104, line: 300, column: 29)
!1319 = distinct !DILexicalBlock(scope: !1274, file: !104, line: 300, column: 5)
!1320 = !DILocation(line: 302, column: 9, scope: !1318)
!1321 = !DILocation(line: 304, column: 17, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1323, file: !104, line: 304, column: 17)
!1323 = distinct !DILexicalBlock(scope: !1324, file: !104, line: 303, column: 21)
!1324 = distinct !DILexicalBlock(scope: !1318, file: !104, line: 303, column: 13)
!1325 = !DILocation(line: 304, column: 30, scope: !1322)
!1326 = !DILocation(line: 304, column: 36, scope: !1322)
!1327 = !DILocation(line: 304, column: 36, scope: !1322, atomGroup: 6, atomRank: 2)
!1328 = !DILocation(line: 304, column: 36, scope: !1322, atomGroup: 6, atomRank: 1)
!1329 = !DILocation(line: 307, column: 23, scope: !1330, atomGroup: 7, atomRank: 1)
!1330 = distinct !DILexicalBlock(scope: !1322, file: !104, line: 306, column: 20)
!1331 = distinct !DIAssignID()
!1332 = !DILocation(line: 308, column: 23, scope: !1330, atomGroup: 8, atomRank: 1)
!1333 = distinct !DIAssignID()
!1334 = !DILocation(line: 309, column: 23, scope: !1330, atomGroup: 9, atomRank: 1)
!1335 = distinct !DIAssignID()
!1336 = !DILocation(line: 310, column: 23, scope: !1330, atomGroup: 10, atomRank: 1)
!1337 = distinct !DIAssignID()
!1338 = !DILocation(line: 311, column: 17, scope: !1330)
!1339 = !DILocation(line: 0, scope: !1322)
!1340 = !DILocation(line: 315, column: 17, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1342, file: !104, line: 315, column: 17)
!1342 = distinct !DILexicalBlock(scope: !1324, file: !104, line: 314, column: 16)
!1343 = !DILocation(line: 315, column: 30, scope: !1341)
!1344 = !DILocation(line: 315, column: 36, scope: !1341)
!1345 = !DILocation(line: 315, column: 36, scope: !1341, atomGroup: 394, atomRank: 2)
!1346 = !DILocation(line: 315, column: 36, scope: !1341, atomGroup: 394, atomRank: 1)
!1347 = !DILocation(line: 316, column: 23, scope: !1348, atomGroup: 395, atomRank: 1)
!1348 = distinct !DILexicalBlock(scope: !1341, file: !104, line: 315, column: 44)
!1349 = distinct !DIAssignID()
!1350 = !DILocation(line: 317, column: 23, scope: !1348, atomGroup: 396, atomRank: 1)
!1351 = distinct !DIAssignID()
!1352 = !DILocation(line: 318, column: 23, scope: !1348, atomGroup: 397, atomRank: 1)
!1353 = distinct !DIAssignID()
!1354 = !DILocation(line: 319, column: 23, scope: !1348, atomGroup: 398, atomRank: 1)
!1355 = distinct !DIAssignID()
!1356 = !DILocation(line: 320, column: 17, scope: !1348)
!1357 = !DILocation(line: 322, column: 13, scope: !1348)
!1358 = !DILocation(line: 0, scope: !1341)
!1359 = !DILocation(line: 328, column: 15, scope: !1360, atomGroup: 21, atomRank: 1)
!1360 = distinct !DILexicalBlock(scope: !1361, file: !104, line: 327, column: 29)
!1361 = distinct !DILexicalBlock(scope: !1274, file: !104, line: 327, column: 5)
!1362 = distinct !DIAssignID()
!1363 = !DILocation(line: 329, column: 15, scope: !1360, atomGroup: 22, atomRank: 1)
!1364 = distinct !DIAssignID()
!1365 = !DILocation(line: 330, column: 15, scope: !1360, atomGroup: 23, atomRank: 1)
!1366 = distinct !DIAssignID()
!1367 = !DILocation(line: 331, column: 15, scope: !1360, atomGroup: 24, atomRank: 1)
!1368 = distinct !DIAssignID()
!1369 = !DILocation(line: 332, column: 9, scope: !1360)
!1370 = !DILocation(line: 333, column: 9, scope: !1360)
!1371 = !DILocation(line: 334, column: 9, scope: !1360)
!1372 = !DILocation(line: 328, column: 15, scope: !1360, atomGroup: 406, atomRank: 1)
!1373 = !DILocation(line: 329, column: 15, scope: !1360, atomGroup: 407, atomRank: 1)
!1374 = !DILocation(line: 330, column: 15, scope: !1360, atomGroup: 408, atomRank: 1)
!1375 = !DILocation(line: 331, column: 15, scope: !1360, atomGroup: 409, atomRank: 1)
!1376 = !DILocation(line: 336, column: 46, scope: !1274)
!1377 = !DILocation(line: 336, column: 59, scope: !1274)
!1378 = !DILocation(line: 336, column: 5, scope: !1274)
!1379 = !DILocation(line: 337, column: 30, scope: !1299)
!1380 = !DILocation(line: 337, column: 30, scope: !1299, atomGroup: 28, atomRank: 2)
!1381 = !DILocation(line: 337, column: 30, scope: !1299, atomGroup: 28, atomRank: 1)
!1382 = !DILocation(line: 337, column: 52, scope: !1299)
!1383 = !DILocation(line: 339, column: 37, scope: !1299)
!1384 = !DILocation(line: 339, column: 56, scope: !1299)
!1385 = !DILocation(line: 337, column: 30, scope: !1299, atomGroup: 27, atomRank: 2)
!1386 = !DILocation(line: 0, scope: !1299)
!1387 = !DILocation(line: 339, column: 138, scope: !1299)
!1388 = distinct !DIAssignID()
!1389 = !DILocation(line: 0, scope: !1304)
!1390 = !DILocation(line: 343, column: 15, scope: !1304, atomGroup: 32, atomRank: 1)
!1391 = distinct !DIAssignID()
!1392 = !DILocation(line: 344, column: 15, scope: !1304, atomGroup: 33, atomRank: 1)
!1393 = distinct !DIAssignID()
!1394 = !DILocation(line: 345, column: 15, scope: !1304, atomGroup: 34, atomRank: 1)
!1395 = distinct !DIAssignID()
!1396 = !DILocation(line: 346, column: 15, scope: !1304, atomGroup: 35, atomRank: 1)
!1397 = distinct !DIAssignID()
!1398 = !DILocation(line: 348, column: 13, scope: !1399)
!1399 = distinct !DILexicalBlock(scope: !1400, file: !104, line: 347, column: 33)
!1400 = distinct !DILexicalBlock(scope: !1304, file: !104, line: 347, column: 9)
!1401 = !DILocation(line: 349, column: 13, scope: !1399)
!1402 = !DILocation(line: 350, column: 13, scope: !1399)
!1403 = !DILocation(line: 351, column: 49, scope: !1399)
!1404 = !DILocation(line: 351, column: 62, scope: !1399)
!1405 = !DILocation(line: 351, column: 48, scope: !1399)
!1406 = !DILocation(line: 351, column: 13, scope: !1399)
!1407 = !DILocation(line: 354, column: 11, scope: !1274, atomGroup: 41, atomRank: 1)
!1408 = distinct !DIAssignID()
!1409 = !DILocation(line: 355, column: 14, scope: !1274)
!1410 = !DILocation(line: 355, column: 25, scope: !1274)
!1411 = !DILocation(line: 355, column: 37, scope: !1274)
!1412 = !DILocation(line: 355, column: 42, scope: !1274, atomGroup: 42, atomRank: 2)
!1413 = !DILocation(line: 355, column: 11, scope: !1274, atomGroup: 42, atomRank: 1)
!1414 = distinct !DIAssignID()
!1415 = !DILocation(line: 356, column: 11, scope: !1274, atomGroup: 43, atomRank: 1)
!1416 = distinct !DIAssignID()
!1417 = !DILocation(line: 357, column: 19, scope: !1274, atomGroup: 44, atomRank: 2)
!1418 = !DILocation(line: 357, column: 11, scope: !1274, atomGroup: 44, atomRank: 1)
!1419 = distinct !DIAssignID()
!1420 = !DILocation(line: 358, column: 5, scope: !1274)
!1421 = !DILocation(line: 359, column: 5, scope: !1274)
!1422 = !DILocation(line: 360, column: 35, scope: !1274)
!1423 = !DILocation(line: 360, column: 46, scope: !1274)
!1424 = !DILocation(line: 360, column: 58, scope: !1274)
!1425 = !DILocation(line: 360, column: 5, scope: !1274)
!1426 = !DILocation(line: 363, column: 9, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1274, file: !104, line: 363, column: 9)
!1428 = !DILocation(line: 363, column: 9, scope: !1427, atomGroup: 45, atomRank: 2)
!1429 = !DILocation(line: 363, column: 9, scope: !1427, atomGroup: 45, atomRank: 1)
!1430 = !DILocation(line: 363, column: 30, scope: !1427)
!1431 = !DILocation(line: 366, column: 21, scope: !1432)
!1432 = distinct !DILexicalBlock(scope: !1433, file: !104, line: 365, column: 29)
!1433 = distinct !DILexicalBlock(scope: !1274, file: !104, line: 365, column: 5)
!1434 = !DILocation(line: 366, column: 34, scope: !1432)
!1435 = !DILocation(line: 366, column: 20, scope: !1432)
!1436 = !DILocation(line: 366, column: 9, scope: !1432)
!1437 = !DILocation(line: 368, column: 5, scope: !1274)
!1438 = !DILocation(line: 369, column: 1, scope: !1274)
!1439 = !DILocation(line: 369, column: 1, scope: !1274, atomGroup: 51, atomRank: 1)
!1440 = !DISubprogram(name: "Sprite_DrawPicture", scope: !93, file: !93, line: 93, type: !1441, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1441 = !DISubroutineType(types: !1442)
!1442 = !{null, !842, !11, !11, !11}
!1443 = !DISubprogram(name: "sprintf", scope: !93, file: !93, line: 87, type: !1444, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1444 = !DISubroutineType(types: !1445)
!1445 = !{!11, !1301, !1446, null}
!1446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1447, size: 64)
!1447 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !106)
!1448 = !DISubprogram(name: "Flash_FindLabel", scope: !93, file: !93, line: 105, type: !1449, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{null, !1176, !1301, !1301, !1451}
!1451 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1277, size: 64)
!1452 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !93, file: !93, line: 107, type: !1453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1453 = !DISubroutineType(types: !1454)
!1454 = !{null, !1176, !1451, !11, !11}
!1455 = !DISubprogram(name: "Flash_ClipSetUv", scope: !93, file: !93, line: 108, type: !1456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1456 = !DISubroutineType(types: !1457)
!1457 = !{null, !1176, !1451, !1458}
!1458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1283, size: 64)
!1459 = !DISubprogram(name: "Num_Draw", scope: !7, file: !7, line: 202, type: !1460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1460 = !DISubroutineType(types: !1461)
!1461 = !{null, !1176, !1301, !11, !11, !11, !11, !11, !11}
!1462 = !DISubprogram(name: "Port_StoryBalanceAfter", scope: !104, file: !104, line: 11, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1463 = !DISubprogram(name: "FlashAnim_Scroll", scope: !93, file: !93, line: 115, type: !1464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1464 = !DISubroutineType(types: !1465)
!1465 = !{null, !1176, !1451, !1458, !1466, !1466, !182, !182}
!1466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !182, size: 64)
!1467 = !DISubprogram(name: "Flash_ClipSetTex", scope: !93, file: !93, line: 109, type: !1468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1468 = !DISubroutineType(types: !1469)
!1469 = !{null, !1176, !1451, !11}
!1470 = !DISubprogram(name: "Flash_Draw", scope: !93, file: !93, line: 102, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1471 = !DISubprogram(name: "GetWin_Draw", scope: !7, file: !7, line: 196, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1472 = distinct !DISubprogram(name: "HistResult_Update", scope: !104, file: !104, line: 372, type: !271, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1473, keyInstructions: true)
!1473 = !{!1474}
!1474 = !DILocalVariable(name: "i", scope: !1472, file: !104, line: 373, type: !11)
!1475 = !DILocation(line: 0, scope: !1472)
!1476 = !DILocation(line: 376, column: 24, scope: !1477)
!1477 = distinct !DILexicalBlock(scope: !1478, file: !104, line: 375, column: 29)
!1478 = distinct !DILexicalBlock(scope: !1472, file: !104, line: 375, column: 5)
!1479 = !DILocation(line: 376, column: 37, scope: !1477)
!1480 = !DILocation(line: 376, column: 23, scope: !1477)
!1481 = !DILocation(line: 376, column: 9, scope: !1477)
!1482 = !DILocation(line: 378, column: 9, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1472, file: !104, line: 378, column: 9)
!1484 = !DILocation(line: 378, column: 22, scope: !1483)
!1485 = !DILocation(line: 378, column: 28, scope: !1483)
!1486 = !DILocation(line: 378, column: 28, scope: !1483, atomGroup: 6, atomRank: 2)
!1487 = !DILocation(line: 378, column: 28, scope: !1483, atomGroup: 6, atomRank: 1)
!1488 = !DILocation(line: 379, column: 35, scope: !1489)
!1489 = distinct !DILexicalBlock(scope: !1490, file: !104, line: 379, column: 13)
!1490 = distinct !DILexicalBlock(scope: !1483, file: !104, line: 378, column: 36)
!1491 = !DILocation(line: 379, column: 40, scope: !1489)
!1492 = !DILocation(line: 379, column: 40, scope: !1489, atomGroup: 7, atomRank: 2)
!1493 = !DILocation(line: 379, column: 40, scope: !1489, atomGroup: 7, atomRank: 1)
!1494 = !DILocation(line: 380, column: 32, scope: !1495, atomGroup: 8, atomRank: 2)
!1495 = distinct !DILexicalBlock(scope: !1489, file: !104, line: 379, column: 45)
!1496 = !DILocation(line: 380, column: 32, scope: !1495, atomGroup: 8, atomRank: 1)
!1497 = !DILocation(line: 381, column: 13, scope: !1495)
!1498 = !DILocation(line: 381, column: 26, scope: !1495)
!1499 = !DILocation(line: 381, column: 32, scope: !1495)
!1500 = !DILocation(line: 381, column: 32, scope: !1495, atomGroup: 9, atomRank: 2)
!1501 = !DILocation(line: 381, column: 32, scope: !1495, atomGroup: 9, atomRank: 1)
!1502 = !DILocation(line: 382, column: 13, scope: !1495)
!1503 = !DILocation(line: 382, column: 26, scope: !1495)
!1504 = !DILocation(line: 382, column: 32, scope: !1495, atomGroup: 10, atomRank: 1)
!1505 = !DILocation(line: 383, column: 13, scope: !1495)
!1506 = !DILocation(line: 383, column: 26, scope: !1495)
!1507 = !DILocation(line: 383, column: 32, scope: !1495)
!1508 = !DILocation(line: 383, column: 32, scope: !1495, atomGroup: 11, atomRank: 2)
!1509 = !DILocation(line: 383, column: 32, scope: !1495, atomGroup: 11, atomRank: 1)
!1510 = !DILocation(line: 384, column: 9, scope: !1495)
!1511 = !DILocation(line: 386, column: 1, scope: !1472, atomGroup: 12, atomRank: 1)
!1512 = !DISubprogram(name: "Flash_Advance", scope: !93, file: !93, line: 101, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1513 = distinct !DISubprogram(name: "HistResult_Input", scope: !104, file: !104, line: 389, type: !1514, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1516, keyInstructions: true)
!1514 = !DISubroutineType(types: !1515)
!1515 = !{null, !204}
!1516 = !{!1517}
!1517 = !DILocalVariable(name: "result", arg: 1, scope: !1513, file: !104, line: 389, type: !204)
!1518 = !DILocation(line: 0, scope: !1513)
!1519 = !DILocation(line: 390, column: 11, scope: !1520)
!1520 = distinct !DILexicalBlock(scope: !1513, file: !104, line: 390, column: 9)
!1521 = !DILocation(line: 390, column: 33, scope: !1520)
!1522 = !DILocation(line: 390, column: 39, scope: !1520)
!1523 = !DILocation(line: 390, column: 39, scope: !1520, atomGroup: 1, atomRank: 2)
!1524 = !DILocation(line: 390, column: 9, scope: !1520, atomGroup: 1, atomRank: 1)
!1525 = !DILocation(line: 393, column: 24, scope: !1526)
!1526 = distinct !DILexicalBlock(scope: !1513, file: !104, line: 393, column: 9)
!1527 = !DILocation(line: 393, column: 30, scope: !1526)
!1528 = !DILocation(line: 393, column: 30, scope: !1526, atomGroup: 3, atomRank: 2)
!1529 = !DILocation(line: 393, column: 9, scope: !1526, atomGroup: 3, atomRank: 1)
!1530 = !DILocation(line: 394, column: 28, scope: !1531, atomGroup: 4, atomRank: 2)
!1531 = distinct !DILexicalBlock(scope: !1526, file: !104, line: 393, column: 36)
!1532 = !DILocation(line: 394, column: 28, scope: !1531, atomGroup: 4, atomRank: 1)
!1533 = !DILocation(line: 395, column: 15, scope: !1534)
!1534 = distinct !DILexicalBlock(scope: !1531, file: !104, line: 395, column: 13)
!1535 = !DILocation(line: 395, column: 28, scope: !1534)
!1536 = !DILocation(line: 395, column: 34, scope: !1534)
!1537 = !DILocation(line: 395, column: 34, scope: !1534, atomGroup: 5, atomRank: 2)
!1538 = !DILocation(line: 395, column: 13, scope: !1534, atomGroup: 5, atomRank: 1)
!1539 = !DILocation(line: 396, column: 26, scope: !1540)
!1540 = distinct !DILexicalBlock(scope: !1534, file: !104, line: 395, column: 43)
!1541 = !DILocation(line: 396, column: 32, scope: !1540, atomGroup: 6, atomRank: 1)
!1542 = !DILocation(line: 397, column: 13, scope: !1540, atomGroup: 7, atomRank: 1)
!1543 = !DILocation(line: 400, column: 9, scope: !1544)
!1544 = distinct !DILexicalBlock(scope: !1513, file: !104, line: 400, column: 9)
!1545 = !DILocation(line: 400, column: 22, scope: !1544)
!1546 = !DILocation(line: 400, column: 28, scope: !1544, atomGroup: 8, atomRank: 2)
!1547 = !DILocation(line: 400, column: 28, scope: !1544, atomGroup: 8, atomRank: 1)
!1548 = !DILocation(line: 403, column: 17, scope: !1549)
!1549 = distinct !DILexicalBlock(scope: !1513, file: !104, line: 403, column: 9)
!1550 = !DILocation(line: 403, column: 29, scope: !1549)
!1551 = !DILocation(line: 403, column: 29, scope: !1549, atomGroup: 10, atomRank: 2)
!1552 = !DILocation(line: 403, column: 29, scope: !1549, atomGroup: 10, atomRank: 1)
!1553 = !DILocation(line: 405, column: 13, scope: !1554)
!1554 = distinct !DILexicalBlock(scope: !1555, file: !104, line: 405, column: 13)
!1555 = distinct !DILexicalBlock(scope: !1549, file: !104, line: 403, column: 38)
!1556 = !DILocation(line: 405, column: 13, scope: !1554, atomGroup: 11, atomRank: 2)
!1557 = !DILocation(line: 405, column: 13, scope: !1554, atomGroup: 11, atomRank: 1)
!1558 = !DILocation(line: 409, column: 32, scope: !1559)
!1559 = distinct !DILexicalBlock(scope: !1554, file: !104, line: 409, column: 13)
!1560 = !DILocation(line: 409, column: 32, scope: !1559, atomGroup: 13, atomRank: 2)
!1561 = !DILocation(line: 409, column: 32, scope: !1559, atomGroup: 13, atomRank: 1)
!1562 = !DILocation(line: 411, column: 20, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1559, file: !104, line: 411, column: 20)
!1564 = !DILocation(line: 411, column: 20, scope: !1563, atomGroup: 15, atomRank: 2)
!1565 = !DILocation(line: 411, column: 20, scope: !1563, atomGroup: 15, atomRank: 1)
!1566 = !DILocation(line: 412, column: 45, scope: !1567)
!1567 = distinct !DILexicalBlock(scope: !1568, file: !104, line: 412, column: 17)
!1568 = distinct !DILexicalBlock(scope: !1563, file: !104, line: 411, column: 48)
!1569 = !DILocation(line: 412, column: 64, scope: !1567)
!1570 = !DILocation(line: 412, column: 69, scope: !1567)
!1571 = !DILocation(line: 412, column: 80, scope: !1567)
!1572 = !DILocation(line: 412, column: 17, scope: !1567)
!1573 = !DILocation(line: 412, column: 89, scope: !1567)
!1574 = !DILocation(line: 412, column: 95, scope: !1567)
!1575 = !DILocation(line: 412, column: 95, scope: !1567, atomGroup: 16, atomRank: 2)
!1576 = !DILocation(line: 0, scope: !1554)
!1577 = !DILocation(line: 420, column: 9, scope: !1555)
!1578 = !DILocation(line: 420, column: 22, scope: !1555)
!1579 = !DILocation(line: 420, column: 28, scope: !1555, atomGroup: 20, atomRank: 1)
!1580 = !DILocation(line: 421, column: 9, scope: !1555)
!1581 = !DILocation(line: 422, column: 5, scope: !1555)
!1582 = !DILocation(line: 423, column: 1, scope: !1513, atomGroup: 21, atomRank: 1)
!1583 = !DISubprogram(name: "Snd_PlaySe", scope: !93, file: !93, line: 130, type: !1584, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1584 = !DISubroutineType(types: !1585)
!1585 = !{!11, !76, !11}
!1586 = distinct !DISubprogram(name: "HistResult_UpdateState", scope: !104, file: !104, line: 426, type: !271, scopeLine: 426, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1587 = !DILocation(line: 427, column: 9, scope: !1588)
!1588 = distinct !DILexicalBlock(scope: !1586, file: !104, line: 427, column: 9)
!1589 = !DILocation(line: 427, column: 22, scope: !1588)
!1590 = !DILocation(line: 427, column: 28, scope: !1588, atomGroup: 1, atomRank: 2)
!1591 = !DILocation(line: 427, column: 28, scope: !1588, atomGroup: 1, atomRank: 1)
!1592 = !DILocation(line: 430, column: 22, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1586, file: !104, line: 430, column: 9)
!1594 = !DILocation(line: 430, column: 30, scope: !1593, atomGroup: 3, atomRank: 2)
!1595 = !DILocation(line: 430, column: 30, scope: !1593, atomGroup: 3, atomRank: 1)
!1596 = !DILocation(line: 433, column: 5, scope: !1586, atomGroup: 5, atomRank: 1)
!1597 = !DILocation(line: 435, column: 27, scope: !1598, atomGroup: 6, atomRank: 1)
!1598 = distinct !DILexicalBlock(scope: !1586, file: !104, line: 433, column: 33)
!1599 = !DILocation(line: 436, column: 9, scope: !1598, atomGroup: 7, atomRank: 1)
!1600 = !DILocation(line: 438, column: 21, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 438, column: 13)
!1602 = !DILocation(line: 438, column: 33, scope: !1601)
!1603 = !DILocation(line: 438, column: 33, scope: !1601, atomGroup: 8, atomRank: 2)
!1604 = !DILocation(line: 438, column: 33, scope: !1601, atomGroup: 8, atomRank: 1)
!1605 = !DILocation(line: 439, column: 48, scope: !1606)
!1606 = distinct !DILexicalBlock(scope: !1601, file: !104, line: 438, column: 42)
!1607 = !DILocation(line: 439, column: 48, scope: !1606, atomGroup: 9, atomRank: 2)
!1608 = !DILocation(line: 439, column: 26, scope: !1606)
!1609 = !DILocation(line: 439, column: 33, scope: !1606, atomGroup: 9, atomRank: 1)
!1610 = !DILocation(line: 440, column: 13, scope: !1606)
!1611 = !DILocation(line: 440, column: 26, scope: !1606)
!1612 = !DILocation(line: 440, column: 31, scope: !1606)
!1613 = !DILocation(line: 440, column: 31, scope: !1606, atomGroup: 10, atomRank: 2)
!1614 = !DILocation(line: 440, column: 31, scope: !1606, atomGroup: 10, atomRank: 1)
!1615 = !DILocation(line: 441, column: 13, scope: !1606)
!1616 = !DILocation(line: 442, column: 9, scope: !1606)
!1617 = !DILocation(line: 443, column: 26, scope: !1618)
!1618 = distinct !DILexicalBlock(scope: !1601, file: !104, line: 442, column: 16)
!1619 = !DILocation(line: 443, column: 33, scope: !1618)
!1620 = !DILocation(line: 443, column: 33, scope: !1618, atomGroup: 11, atomRank: 2)
!1621 = !DILocation(line: 443, column: 33, scope: !1618, atomGroup: 11, atomRank: 1)
!1622 = !DILocation(line: 444, column: 17, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1618, file: !104, line: 444, column: 17)
!1624 = !DILocation(line: 444, column: 30, scope: !1623)
!1625 = !DILocation(line: 444, column: 53, scope: !1623)
!1626 = !DILocation(line: 444, column: 37, scope: !1623, atomGroup: 12, atomRank: 2)
!1627 = !DILocation(line: 444, column: 37, scope: !1623, atomGroup: 12, atomRank: 1)
!1628 = !DILocation(line: 445, column: 37, scope: !1629, atomGroup: 13, atomRank: 1)
!1629 = distinct !DILexicalBlock(scope: !1623, file: !104, line: 444, column: 66)
!1630 = !DILocation(line: 446, column: 17, scope: !1629)
!1631 = !DILocation(line: 446, column: 30, scope: !1629)
!1632 = !DILocation(line: 446, column: 35, scope: !1629)
!1633 = !DILocation(line: 446, column: 35, scope: !1629, atomGroup: 14, atomRank: 2)
!1634 = !DILocation(line: 446, column: 35, scope: !1629, atomGroup: 14, atomRank: 1)
!1635 = !DILocation(line: 447, column: 13, scope: !1629)
!1636 = !DILocation(line: 452, column: 13, scope: !1637)
!1637 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 452, column: 13)
!1638 = !DILocation(line: 452, column: 13, scope: !1637, atomGroup: 16, atomRank: 2)
!1639 = !DILocation(line: 0, scope: !1598)
!1640 = !DILocation(line: 452, column: 13, scope: !1637, atomGroup: 16, atomRank: 1)
!1641 = !DILocation(line: 454, column: 45, scope: !1642, atomGroup: 17, atomRank: 1)
!1642 = distinct !DILexicalBlock(scope: !1643, file: !104, line: 454, column: 17)
!1643 = distinct !DILexicalBlock(scope: !1637, file: !104, line: 452, column: 34)
!1644 = !DILocation(line: 454, column: 61, scope: !1642)
!1645 = !DILocation(line: 454, column: 68, scope: !1642, atomGroup: 18, atomRank: 2)
!1646 = !DILocation(line: 454, column: 45, scope: !1642, atomGroup: 18, atomRank: 1)
!1647 = !DILocation(line: 455, column: 30, scope: !1648)
!1648 = distinct !DILexicalBlock(scope: !1642, file: !104, line: 454, column: 77)
!1649 = !DILocation(line: 455, column: 37, scope: !1648, atomGroup: 19, atomRank: 1)
!1650 = !DILocation(line: 456, column: 17, scope: !1648)
!1651 = !DILocation(line: 456, column: 30, scope: !1648)
!1652 = !DILocation(line: 456, column: 35, scope: !1648)
!1653 = !DILocation(line: 456, column: 35, scope: !1648, atomGroup: 20, atomRank: 2)
!1654 = !DILocation(line: 456, column: 35, scope: !1648, atomGroup: 20, atomRank: 1)
!1655 = !DILocation(line: 457, column: 29, scope: !1656)
!1656 = distinct !DILexicalBlock(scope: !1648, file: !104, line: 457, column: 21)
!1657 = !DILocation(line: 457, column: 41, scope: !1656)
!1658 = !DILocation(line: 457, column: 41, scope: !1656, atomGroup: 21, atomRank: 2)
!1659 = !DILocation(line: 457, column: 41, scope: !1656, atomGroup: 21, atomRank: 1)
!1660 = !DILocation(line: 457, column: 50, scope: !1656)
!1661 = !DILocation(line: 458, column: 40, scope: !1642, atomGroup: 22, atomRank: 2)
!1662 = !DILocation(line: 458, column: 40, scope: !1642, atomGroup: 22, atomRank: 1)
!1663 = !DILocation(line: 0, scope: !1664)
!1664 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 462, column: 13)
!1665 = !DILocation(line: 462, column: 33, scope: !1664, atomGroup: 24, atomRank: 1)
!1666 = !DILocation(line: 463, column: 13, scope: !1667)
!1667 = distinct !DILexicalBlock(scope: !1664, file: !104, line: 462, column: 42)
!1668 = !DILocation(line: 464, column: 13, scope: !1667)
!1669 = !DILocation(line: 464, column: 26, scope: !1667)
!1670 = !DILocation(line: 464, column: 33, scope: !1667, atomGroup: 25, atomRank: 1)
!1671 = !DILocation(line: 465, column: 13, scope: !1667)
!1672 = !DILocation(line: 465, column: 26, scope: !1667)
!1673 = !DILocation(line: 465, column: 31, scope: !1667)
!1674 = !DILocation(line: 465, column: 31, scope: !1667, atomGroup: 26, atomRank: 2)
!1675 = !DILocation(line: 465, column: 31, scope: !1667, atomGroup: 26, atomRank: 1)
!1676 = !DILocation(line: 466, column: 13, scope: !1667)
!1677 = !DILocation(line: 467, column: 9, scope: !1667)
!1678 = !DILocation(line: 467, column: 40, scope: !1679, atomGroup: 27, atomRank: 2)
!1679 = distinct !DILexicalBlock(scope: !1664, file: !104, line: 467, column: 20)
!1680 = !DILocation(line: 467, column: 40, scope: !1679, atomGroup: 27, atomRank: 1)
!1681 = !DILocation(line: 468, column: 13, scope: !1682)
!1682 = distinct !DILexicalBlock(scope: !1679, file: !104, line: 467, column: 49)
!1683 = !DILocation(line: 469, column: 13, scope: !1682)
!1684 = !DILocation(line: 469, column: 26, scope: !1682)
!1685 = !DILocation(line: 469, column: 33, scope: !1682, atomGroup: 28, atomRank: 1)
!1686 = !DILocation(line: 470, column: 13, scope: !1682)
!1687 = !DILocation(line: 470, column: 26, scope: !1682)
!1688 = !DILocation(line: 470, column: 31, scope: !1682)
!1689 = !DILocation(line: 470, column: 31, scope: !1682, atomGroup: 29, atomRank: 2)
!1690 = !DILocation(line: 470, column: 31, scope: !1682, atomGroup: 29, atomRank: 1)
!1691 = !DILocation(line: 471, column: 9, scope: !1682)
!1692 = !DILocation(line: 472, column: 33, scope: !1693, atomGroup: 30, atomRank: 2)
!1693 = distinct !DILexicalBlock(scope: !1679, file: !104, line: 471, column: 16)
!1694 = !DILocation(line: 472, column: 33, scope: !1693, atomGroup: 30, atomRank: 1)
!1695 = !DILocation(line: 473, column: 13, scope: !1693)
!1696 = !DILocation(line: 477, column: 21, scope: !1697)
!1697 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 477, column: 13)
!1698 = !DILocation(line: 477, column: 33, scope: !1697)
!1699 = !DILocation(line: 477, column: 33, scope: !1697, atomGroup: 32, atomRank: 2)
!1700 = !DILocation(line: 477, column: 33, scope: !1697, atomGroup: 32, atomRank: 1)
!1701 = !DILocation(line: 478, column: 31, scope: !1702, atomGroup: 33, atomRank: 1)
!1702 = distinct !DILexicalBlock(scope: !1697, file: !104, line: 477, column: 42)
!1703 = !DILocation(line: 479, column: 13, scope: !1702)
!1704 = !DILocation(line: 480, column: 9, scope: !1702)
!1705 = !DILocation(line: 483, column: 28, scope: !1598, atomGroup: 35, atomRank: 1)
!1706 = !DILocation(line: 484, column: 9, scope: !1598, atomGroup: 36, atomRank: 1)
!1707 = !DILocation(line: 486, column: 26, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 486, column: 13)
!1709 = !DILocation(line: 486, column: 38, scope: !1708, atomGroup: 37, atomRank: 2)
!1710 = !DILocation(line: 486, column: 38, scope: !1708, atomGroup: 37, atomRank: 1)
!1711 = !DILocation(line: 487, column: 32, scope: !1712, atomGroup: 38, atomRank: 1)
!1712 = distinct !DILexicalBlock(scope: !1708, file: !104, line: 486, column: 44)
!1713 = !DILocation(line: 488, column: 9, scope: !1712)
!1714 = !DILocation(line: 489, column: 31, scope: !1715, atomGroup: 39, atomRank: 1)
!1715 = distinct !DILexicalBlock(scope: !1708, file: !104, line: 488, column: 16)
!1716 = !DILocation(line: 490, column: 13, scope: !1715)
!1717 = !DILocation(line: 490, column: 26, scope: !1715)
!1718 = !DILocation(line: 490, column: 36, scope: !1715, atomGroup: 40, atomRank: 1)
!1719 = !DILocation(line: 494, column: 35, scope: !1598)
!1720 = !DILocation(line: 494, column: 55, scope: !1598)
!1721 = !DILocation(line: 494, column: 22, scope: !1598)
!1722 = !DILocation(line: 494, column: 66, scope: !1598)
!1723 = !DILocation(line: 494, column: 116, scope: !1598)
!1724 = !DILocation(line: 494, column: 9, scope: !1598)
!1725 = !DILocation(line: 495, column: 13, scope: !1726)
!1726 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 495, column: 13)
!1727 = !DILocation(line: 495, column: 26, scope: !1726)
!1728 = !DILocation(line: 495, column: 36, scope: !1726, atomGroup: 42, atomRank: 2)
!1729 = !DILocation(line: 495, column: 36, scope: !1726, atomGroup: 42, atomRank: 1)
!1730 = !DILocation(line: 496, column: 13, scope: !1731)
!1731 = distinct !DILexicalBlock(scope: !1726, file: !104, line: 495, column: 42)
!1732 = !DILocation(line: 497, column: 9, scope: !1731)
!1733 = !DILocation(line: 498, column: 13, scope: !1734)
!1734 = distinct !DILexicalBlock(scope: !1726, file: !104, line: 497, column: 16)
!1735 = !DILocation(line: 500, column: 9, scope: !1598)
!1736 = !DILocation(line: 500, column: 22, scope: !1598)
!1737 = !DILocation(line: 500, column: 31, scope: !1598)
!1738 = !DILocation(line: 500, column: 31, scope: !1598, atomGroup: 43, atomRank: 2)
!1739 = !DILocation(line: 500, column: 31, scope: !1598, atomGroup: 43, atomRank: 1)
!1740 = !DILocation(line: 501, column: 9, scope: !1598)
!1741 = !DILocation(line: 501, column: 22, scope: !1598)
!1742 = !DILocation(line: 501, column: 27, scope: !1598)
!1743 = !DILocation(line: 501, column: 27, scope: !1598, atomGroup: 44, atomRank: 2)
!1744 = !DILocation(line: 501, column: 27, scope: !1598, atomGroup: 44, atomRank: 1)
!1745 = !DILocation(line: 502, column: 9, scope: !1598, atomGroup: 45, atomRank: 1)
!1746 = !DILocation(line: 505, column: 13, scope: !1747)
!1747 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 505, column: 13)
!1748 = !DILocation(line: 505, column: 13, scope: !1747, atomGroup: 46, atomRank: 2)
!1749 = !DILocation(line: 505, column: 13, scope: !1747, atomGroup: 46, atomRank: 1)
!1750 = !DILocation(line: 506, column: 13, scope: !1751)
!1751 = distinct !DILexicalBlock(scope: !1747, file: !104, line: 505, column: 35)
!1752 = !DILocation(line: 506, column: 26, scope: !1751)
!1753 = !DILocation(line: 506, column: 31, scope: !1751)
!1754 = !DILocation(line: 506, column: 31, scope: !1751, atomGroup: 47, atomRank: 2)
!1755 = !DILocation(line: 506, column: 31, scope: !1751, atomGroup: 47, atomRank: 1)
!1756 = !DILocation(line: 507, column: 9, scope: !1751)
!1757 = !DILocation(line: 510, column: 21, scope: !1758)
!1758 = distinct !DILexicalBlock(scope: !1598, file: !104, line: 510, column: 13)
!1759 = !DILocation(line: 510, column: 33, scope: !1758)
!1760 = !DILocation(line: 510, column: 33, scope: !1758, atomGroup: 49, atomRank: 2)
!1761 = !DILocation(line: 510, column: 33, scope: !1758, atomGroup: 49, atomRank: 1)
!1762 = !DILocation(line: 511, column: 30, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1764, file: !104, line: 511, column: 17)
!1764 = distinct !DILexicalBlock(scope: !1758, file: !104, line: 510, column: 42)
!1765 = !DILocation(line: 511, column: 56, scope: !1763)
!1766 = !DILocation(line: 511, column: 40, scope: !1763, atomGroup: 50, atomRank: 2)
!1767 = !DILocation(line: 511, column: 40, scope: !1763, atomGroup: 50, atomRank: 1)
!1768 = !DILocation(line: 0, scope: !1763)
!1769 = !DILocation(line: 516, column: 13, scope: !1764)
!1770 = !DILocation(line: 517, column: 9, scope: !1764)
!1771 = !DILocation(line: 520, column: 27, scope: !1598, atomGroup: 54, atomRank: 1)
!1772 = !DILocation(line: 521, column: 9, scope: !1598)
!1773 = !DILocation(line: 522, column: 9, scope: !1598, atomGroup: 55, atomRank: 1)
!1774 = !DILocation(line: 524, column: 28, scope: !1598, atomGroup: 56, atomRank: 1)
!1775 = !DILocation(line: 525, column: 9, scope: !1598)
!1776 = !DILocation(line: 525, column: 22, scope: !1598)
!1777 = !DILocation(line: 525, column: 28, scope: !1598)
!1778 = !DILocation(line: 525, column: 28, scope: !1598, atomGroup: 57, atomRank: 2)
!1779 = !DILocation(line: 525, column: 28, scope: !1598, atomGroup: 57, atomRank: 1)
!1780 = !DILocation(line: 526, column: 26, scope: !1598)
!1781 = !DILocation(line: 526, column: 39, scope: !1598)
!1782 = !DILocation(line: 526, column: 25, scope: !1598)
!1783 = !DILocation(line: 526, column: 9, scope: !1598)
!1784 = !DILocation(line: 527, column: 9, scope: !1598, atomGroup: 58, atomRank: 1)
!1785 = !DILocation(line: 529, column: 1, scope: !1586, atomGroup: 59, atomRank: 1)
!1786 = !DISubprogram(name: "Save_AddMoney", scope: !7, file: !7, line: 193, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1787 = !DISubprogram(name: "GetWin_Setup", scope: !7, file: !7, line: 201, type: !1184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1788 = !DISubprogram(name: "GetWin_Next", scope: !7, file: !7, line: 199, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1789 = !DISubprogram(name: "GetWin_Open", scope: !7, file: !7, line: 197, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1790 = !DISubprogram(name: "GetWin_IsAnimating", scope: !7, file: !7, line: 200, type: !863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1791 = !DISubprogram(name: "GetWin_Close", scope: !7, file: !7, line: 198, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1792 = !DISubprogram(name: "Flash_GotoLabel", scope: !93, file: !93, line: 104, type: !1793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1793 = !DISubroutineType(types: !1794)
!1794 = !{null, !1176, !1301, !11}
!1795 = distinct !DISubprogram(name: "HistResult_UpdateSe", scope: !104, file: !104, line: 532, type: !271, scopeLine: 532, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1796 = !DILocation(line: 533, column: 9, scope: !1797)
!1797 = distinct !DILexicalBlock(scope: !1795, file: !104, line: 533, column: 9)
!1798 = !DILocation(line: 533, column: 22, scope: !1797)
!1799 = !DILocation(line: 533, column: 30, scope: !1797, atomGroup: 1, atomRank: 1)
!1800 = !DILocation(line: 538, column: 30, scope: !1801, atomGroup: 4, atomRank: 1)
!1801 = distinct !DILexicalBlock(scope: !1795, file: !104, line: 536, column: 35)
!1802 = !DILocation(line: 539, column: 9, scope: !1801, atomGroup: 5, atomRank: 1)
!1803 = !DILocation(line: 541, column: 13, scope: !1804)
!1804 = distinct !DILexicalBlock(scope: !1801, file: !104, line: 541, column: 13)
!1805 = !DILocation(line: 541, column: 33, scope: !1804, atomGroup: 6, atomRank: 2)
!1806 = !DILocation(line: 543, column: 13, scope: !1804, atomGroup: 6, atomRank: 1)
!1807 = !DILocation(line: 543, column: 16, scope: !1804)
!1808 = !DILocation(line: 543, column: 36, scope: !1804, atomGroup: 7, atomRank: 2)
!1809 = !DILocation(line: 543, column: 13, scope: !1804, atomGroup: 7, atomRank: 1)
!1810 = !DILocation(line: 546, column: 13, scope: !1811)
!1811 = distinct !DILexicalBlock(scope: !1804, file: !104, line: 545, column: 11)
!1812 = !DILocation(line: 546, column: 26, scope: !1811)
!1813 = !DILocation(line: 546, column: 33, scope: !1811)
!1814 = !DILocation(line: 546, column: 33, scope: !1811, atomGroup: 8, atomRank: 2)
!1815 = !DILocation(line: 546, column: 33, scope: !1811, atomGroup: 8, atomRank: 1)
!1816 = !DILocation(line: 547, column: 9, scope: !1811)
!1817 = !DILocation(line: 550, column: 9, scope: !1801)
!1818 = !DILocation(line: 551, column: 9, scope: !1801)
!1819 = !DILocation(line: 551, column: 22, scope: !1801)
!1820 = !DILocation(line: 551, column: 30, scope: !1801, atomGroup: 10, atomRank: 1)
!1821 = !DILocation(line: 552, column: 9, scope: !1801, atomGroup: 11, atomRank: 1)
!1822 = !DILocation(line: 554, column: 1, scope: !1795, atomGroup: 12, atomRank: 1)
!1823 = !DISubprogram(name: "StreamSe_GetStat", scope: !7, file: !7, line: 205, type: !1824, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1824 = !DISubroutineType(types: !1825)
!1825 = !{!11, !11}
!1826 = !DISubprogram(name: "Bgm_Play", scope: !93, file: !93, line: 163, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1827 = distinct !DISubprogram(name: "HistResult_Run", scope: !104, file: !104, line: 557, type: !1824, scopeLine: 557, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1828, keyInstructions: true)
!1828 = !{!1829, !1830}
!1829 = !DILocalVariable(name: "section", arg: 1, scope: !1827, file: !104, line: 557, type: !11)
!1830 = !DILocalVariable(name: "result", scope: !1827, file: !104, line: 558, type: !11)
!1831 = distinct !DIAssignID()
!1832 = !DILocation(line: 0, scope: !1827)
!1833 = !DILocation(line: 558, column: 5, scope: !1827)
!1834 = !DILocation(line: 558, column: 9, scope: !1827, atomGroup: 1, atomRank: 1)
!1835 = distinct !DIAssignID()
!1836 = !DILocation(line: 560, column: 5, scope: !1827)
!1837 = !DILocation(line: 561, column: 5, scope: !1827)
!1838 = !DILocation(line: 562, column: 5, scope: !1827)
!1839 = !DILocation(line: 563, column: 9, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1827, file: !104, line: 562, column: 15)
!1841 = !DILocation(line: 564, column: 9, scope: !1840)
!1842 = !DILocation(line: 565, column: 9, scope: !1840)
!1843 = !DILocation(line: 566, column: 9, scope: !1840)
!1844 = !DILocation(line: 567, column: 15, scope: !1845)
!1845 = distinct !DILexicalBlock(scope: !1840, file: !104, line: 567, column: 13)
!1846 = !DILocation(line: 567, column: 26, scope: !1845)
!1847 = !DILocation(line: 567, column: 32, scope: !1845)
!1848 = !DILocation(line: 567, column: 32, scope: !1845, atomGroup: 2, atomRank: 2)
!1849 = !DILocation(line: 567, column: 13, scope: !1845, atomGroup: 2, atomRank: 1)
!1850 = !DILocation(line: 0, scope: !1472, inlinedAt: !1851)
!1851 = distinct !DILocation(line: 568, column: 13, scope: !1852)
!1852 = distinct !DILexicalBlock(scope: !1845, file: !104, line: 567, column: 42)
!1853 = !DILocation(line: 376, column: 24, scope: !1477, inlinedAt: !1851)
!1854 = !DILocation(line: 376, column: 37, scope: !1477, inlinedAt: !1851)
!1855 = !DILocation(line: 376, column: 23, scope: !1477, inlinedAt: !1851)
!1856 = !DILocation(line: 376, column: 9, scope: !1477, inlinedAt: !1851)
!1857 = !DILocation(line: 378, column: 9, scope: !1483, inlinedAt: !1851)
!1858 = !DILocation(line: 378, column: 22, scope: !1483, inlinedAt: !1851)
!1859 = !DILocation(line: 378, column: 28, scope: !1483, inlinedAt: !1851)
!1860 = !DILocation(line: 378, column: 28, scope: !1483, inlinedAt: !1851, atomGroup: 6, atomRank: 2)
!1861 = !DILocation(line: 378, column: 28, scope: !1483, inlinedAt: !1851, atomGroup: 6, atomRank: 1)
!1862 = !DILocation(line: 379, column: 35, scope: !1489, inlinedAt: !1851)
!1863 = !DILocation(line: 379, column: 40, scope: !1489, inlinedAt: !1851)
!1864 = !DILocation(line: 379, column: 40, scope: !1489, inlinedAt: !1851, atomGroup: 7, atomRank: 2)
!1865 = !DILocation(line: 379, column: 40, scope: !1489, inlinedAt: !1851, atomGroup: 7, atomRank: 1)
!1866 = !DILocation(line: 380, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 8, atomRank: 2)
!1867 = !DILocation(line: 380, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 8, atomRank: 1)
!1868 = !DILocation(line: 381, column: 13, scope: !1495, inlinedAt: !1851)
!1869 = !DILocation(line: 381, column: 26, scope: !1495, inlinedAt: !1851)
!1870 = !DILocation(line: 381, column: 32, scope: !1495, inlinedAt: !1851)
!1871 = !DILocation(line: 381, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 9, atomRank: 2)
!1872 = !DILocation(line: 381, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 9, atomRank: 1)
!1873 = !DILocation(line: 382, column: 13, scope: !1495, inlinedAt: !1851)
!1874 = !DILocation(line: 382, column: 26, scope: !1495, inlinedAt: !1851)
!1875 = !DILocation(line: 382, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 10, atomRank: 1)
!1876 = !DILocation(line: 383, column: 13, scope: !1495, inlinedAt: !1851)
!1877 = !DILocation(line: 383, column: 26, scope: !1495, inlinedAt: !1851)
!1878 = !DILocation(line: 383, column: 32, scope: !1495, inlinedAt: !1851)
!1879 = !DILocation(line: 383, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 11, atomRank: 2)
!1880 = !DILocation(line: 383, column: 32, scope: !1495, inlinedAt: !1851, atomGroup: 11, atomRank: 1)
!1881 = !DILocation(line: 533, column: 9, scope: !1797, inlinedAt: !1882)
!1882 = distinct !DILocation(line: 569, column: 13, scope: !1852)
!1883 = !DILocation(line: 384, column: 9, scope: !1495, inlinedAt: !1851)
!1884 = !DILocation(line: 533, column: 22, scope: !1797, inlinedAt: !1882)
!1885 = !DILocation(line: 533, column: 30, scope: !1797, inlinedAt: !1882, atomGroup: 1, atomRank: 1)
!1886 = !DILocation(line: 538, column: 30, scope: !1801, inlinedAt: !1882, atomGroup: 4, atomRank: 1)
!1887 = !DILocation(line: 539, column: 9, scope: !1801, inlinedAt: !1882, atomGroup: 5, atomRank: 1)
!1888 = !DILocation(line: 541, column: 13, scope: !1804, inlinedAt: !1882)
!1889 = !DILocation(line: 541, column: 33, scope: !1804, inlinedAt: !1882, atomGroup: 6, atomRank: 2)
!1890 = !DILocation(line: 543, column: 13, scope: !1804, inlinedAt: !1882, atomGroup: 6, atomRank: 1)
!1891 = !DILocation(line: 543, column: 16, scope: !1804, inlinedAt: !1882)
!1892 = !DILocation(line: 543, column: 36, scope: !1804, inlinedAt: !1882, atomGroup: 7, atomRank: 2)
!1893 = !DILocation(line: 543, column: 13, scope: !1804, inlinedAt: !1882, atomGroup: 7, atomRank: 1)
!1894 = !DILocation(line: 546, column: 13, scope: !1811, inlinedAt: !1882)
!1895 = !DILocation(line: 546, column: 26, scope: !1811, inlinedAt: !1882)
!1896 = !DILocation(line: 546, column: 33, scope: !1811, inlinedAt: !1882)
!1897 = !DILocation(line: 546, column: 33, scope: !1811, inlinedAt: !1882, atomGroup: 8, atomRank: 2)
!1898 = !DILocation(line: 546, column: 33, scope: !1811, inlinedAt: !1882, atomGroup: 8, atomRank: 1)
!1899 = !DILocation(line: 547, column: 9, scope: !1811, inlinedAt: !1882)
!1900 = !DILocation(line: 550, column: 9, scope: !1801, inlinedAt: !1882)
!1901 = !DILocation(line: 551, column: 9, scope: !1801, inlinedAt: !1882)
!1902 = !DILocation(line: 551, column: 22, scope: !1801, inlinedAt: !1882)
!1903 = !DILocation(line: 551, column: 30, scope: !1801, inlinedAt: !1882, atomGroup: 10, atomRank: 1)
!1904 = !DILocation(line: 552, column: 9, scope: !1801, inlinedAt: !1882, atomGroup: 11, atomRank: 1)
!1905 = !DILocation(line: 570, column: 13, scope: !1852)
!1906 = !DILocation(line: 571, column: 9, scope: !1852)
!1907 = !DILocation(line: 572, column: 9, scope: !1840)
!1908 = !DILocation(line: 573, column: 9, scope: !1840)
!1909 = !DILocation(line: 574, column: 9, scope: !1840)
!1910 = !DILocation(line: 575, column: 9, scope: !1840)
!1911 = !DILocation(line: 576, column: 9, scope: !1840)
!1912 = !DILocation(line: 577, column: 13, scope: !1913)
!1913 = distinct !DILexicalBlock(scope: !1840, file: !104, line: 577, column: 13)
!1914 = !DILocation(line: 577, column: 24, scope: !1913)
!1915 = !DILocation(line: 577, column: 30, scope: !1913)
!1916 = !DILocation(line: 577, column: 30, scope: !1913, atomGroup: 3, atomRank: 2)
!1917 = !DILocation(line: 577, column: 30, scope: !1913, atomGroup: 3, atomRank: 1)
!1918 = !DILocation(line: 580, column: 13, scope: !1919)
!1919 = distinct !DILexicalBlock(scope: !1840, file: !104, line: 580, column: 13)
!1920 = !DILocation(line: 580, column: 13, scope: !1919, atomGroup: 5, atomRank: 2)
!1921 = !DILocation(line: 580, column: 13, scope: !1919, atomGroup: 5, atomRank: 1)
!1922 = !DILocation(line: 581, column: 19, scope: !1923)
!1923 = distinct !DILexicalBlock(scope: !1924, file: !104, line: 581, column: 17)
!1924 = distinct !DILexicalBlock(scope: !1919, file: !104, line: 580, column: 35)
!1925 = !DILocation(line: 581, column: 32, scope: !1923)
!1926 = !DILocation(line: 581, column: 38, scope: !1923)
!1927 = !DILocation(line: 581, column: 38, scope: !1923, atomGroup: 6, atomRank: 2)
!1928 = !DILocation(line: 581, column: 17, scope: !1923, atomGroup: 6, atomRank: 1)
!1929 = !DILocation(line: 582, column: 36, scope: !1930, atomGroup: 7, atomRank: 2)
!1930 = distinct !DILexicalBlock(scope: !1923, file: !104, line: 581, column: 44)
!1931 = !DILocation(line: 582, column: 36, scope: !1930, atomGroup: 7, atomRank: 1)
!1932 = !DILocation(line: 583, column: 17, scope: !1930)
!1933 = !DILocation(line: 583, column: 30, scope: !1930)
!1934 = !DILocation(line: 583, column: 38, scope: !1930, atomGroup: 8, atomRank: 1)
!1935 = !DILocation(line: 584, column: 17, scope: !1930)
!1936 = !DILocation(line: 585, column: 13, scope: !1930)
!1937 = !DILocation(line: 587, column: 13, scope: !1938)
!1938 = distinct !DILexicalBlock(scope: !1840, file: !104, line: 587, column: 13)
!1939 = !DILocation(line: 587, column: 13, scope: !1938, atomGroup: 9, atomRank: 2)
!1940 = !DILocation(line: 587, column: 13, scope: !1938, atomGroup: 9, atomRank: 1)
!1941 = !DILocation(line: 588, column: 13, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1938, file: !104, line: 587, column: 38)
!1943 = !DILocation(line: 589, column: 13, scope: !1942, atomGroup: 10, atomRank: 1)
!1944 = !DILocation(line: 591, column: 13, scope: !1945)
!1945 = distinct !DILexicalBlock(scope: !1840, file: !104, line: 591, column: 13)
!1946 = !DILocation(line: 591, column: 13, scope: !1945, atomGroup: 11, atomRank: 2)
!1947 = !DILocation(line: 591, column: 13, scope: !1945, atomGroup: 11, atomRank: 1)
!1948 = !DILocation(line: 594, column: 13, scope: !1949)
!1949 = distinct !DILexicalBlock(scope: !1840, file: !104, line: 594, column: 13)
!1950 = !DILocation(line: 594, column: 26, scope: !1949)
!1951 = !DILocation(line: 594, column: 32, scope: !1949)
!1952 = !DILocation(line: 594, column: 32, scope: !1949, atomGroup: 13, atomRank: 2)
!1953 = !DILocation(line: 594, column: 32, scope: !1949, atomGroup: 13, atomRank: 1)
!1954 = !DILocation(line: 595, column: 32, scope: !1955)
!1955 = distinct !DILexicalBlock(scope: !1956, file: !104, line: 595, column: 17)
!1956 = distinct !DILexicalBlock(scope: !1949, file: !104, line: 594, column: 37)
!1957 = !DILocation(line: 595, column: 17, scope: !1955)
!1958 = !DILocation(line: 595, column: 17, scope: !1955, atomGroup: 14, atomRank: 2)
!1959 = !DILocation(line: 595, column: 17, scope: !1955, atomGroup: 14, atomRank: 1)
!1960 = !DILocation(line: 595, column: 38, scope: !1955, atomGroup: 15, atomRank: 2)
!1961 = !DILocation(line: 595, column: 38, scope: !1955, atomGroup: 15, atomRank: 1)
!1962 = !DILocation(line: 596, column: 17, scope: !1963)
!1963 = distinct !DILexicalBlock(scope: !1955, file: !104, line: 595, column: 45)
!1964 = !DILocation(line: 597, column: 13, scope: !1963)
!1965 = !DILocation(line: 598, column: 33, scope: !1966)
!1966 = distinct !DILexicalBlock(scope: !1949, file: !104, line: 598, column: 20)
!1967 = !DILocation(line: 598, column: 41, scope: !1966, atomGroup: 16, atomRank: 2)
!1968 = !DILocation(line: 598, column: 46, scope: !1966, atomGroup: 16, atomRank: 1)
!1969 = !DILocation(line: 598, column: 62, scope: !1966)
!1970 = !DILocation(line: 598, column: 73, scope: !1966, atomGroup: 17, atomRank: 1)
!1971 = !DILocation(line: 599, column: 13, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1966, file: !104, line: 598, column: 106)
!1973 = !DILocation(line: 600, column: 9, scope: !1972)
!1974 = !DILocation(line: 602, column: 5, scope: !1827)
!1975 = !DILocation(line: 603, column: 5, scope: !1827)
!1976 = !DILocation(line: 604, column: 12, scope: !1827, atomGroup: 20, atomRank: 2)
!1977 = !DILocation(line: 605, column: 1, scope: !1827)
!1978 = !DILocation(line: 604, column: 5, scope: !1827, atomGroup: 20, atomRank: 1)
!1979 = !DISubprogram(name: "ColorFade_StartIn", scope: !93, file: !93, line: 139, type: !1980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1980 = !DISubroutineType(types: !1981)
!1981 = !{null, !11, !11, !11, !11}
!1982 = !DISubprogram(name: "Gfx_BeginFrame", scope: !93, file: !93, line: 133, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1983 = !DISubprogram(name: "Pad_Update", scope: !1984, file: !1984, line: 145, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1984 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!1985 = !DISubprogram(name: "Snd_Update", scope: !93, file: !93, line: 131, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1986 = !DISubprogram(name: "ColorFade_Update", scope: !93, file: !93, line: 141, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1987 = !DISubprogram(name: "ColorFade_Draw", scope: !93, file: !93, line: 142, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1988 = !DISubprogram(name: "Gfx_EndFrame", scope: !93, file: !93, line: 134, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1989 = !DISubprogram(name: "Dma_Flush", scope: !93, file: !93, line: 135, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1990 = !DISubprogram(name: "File_Stub264D90", scope: !93, file: !93, line: 137, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1991 = !DISubprogram(name: "ColorFade_IsInDone", scope: !93, file: !93, line: 143, type: !863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1992 = !DISubprogram(name: "StreamSe_Resume", scope: !7, file: !7, line: 204, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1993 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !93, file: !93, line: 145, type: !863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1994 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !93, file: !93, line: 129, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1995 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !93, file: !93, line: 144, type: !863, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1996 = !DISubprogram(name: "ColorFade_StartOut", scope: !93, file: !93, line: 140, type: !1980, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1997 = !DISubprogram(name: "Dma_ResetBuffers", scope: !93, file: !93, line: 136, type: !271, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
