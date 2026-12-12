; ModuleID = '/src/src/menu/menu_p_d.c'
source_filename = "/src/src/menu/menu_p_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.UbScoreLine = type { i32, i32, i32 }
%struct.UbScorePrice = type { [4 x i32], i32, i32 }
%struct.MFlashRef = type { i32, i32 }
%struct.UbSaveRank = type { i32, i32, i8 }
%struct.UbSaveBest = type { i8, i8, i8, i8, i8, i32 }
%struct.UbSaveBestB = type { i32, i32, i8, i8, i8, i8 }

@gUbRewardItems = dso_local local_unnamed_addr constant [6 x i32] [i32 126, i32 87, i32 107, i32 106, i32 127, i32 128], align 16, !dbg !0
@gUbScoreTimeSteps = dso_local local_unnamed_addr constant [100 x i32] [i32 999, i32 1999, i32 2999, i32 3999, i32 4999, i32 5999, i32 6999, i32 7999, i32 8999, i32 9999, i32 10999, i32 11999, i32 12999, i32 13999, i32 14999, i32 15999, i32 16999, i32 17999, i32 18999, i32 19999, i32 20999, i32 21999, i32 22999, i32 23999, i32 24999, i32 25999, i32 26999, i32 27999, i32 28999, i32 29999, i32 30999, i32 31999, i32 32999, i32 33999, i32 34999, i32 35999, i32 36999, i32 37999, i32 38999, i32 39999, i32 40999, i32 41999, i32 42999, i32 43999, i32 44999, i32 45999, i32 46999, i32 47999, i32 48999, i32 49999, i32 50999, i32 51999, i32 52999, i32 53999, i32 54999, i32 55999, i32 56999, i32 57999, i32 58999, i32 59999, i32 60999, i32 61999, i32 62999, i32 63999, i32 64999, i32 65999, i32 66999, i32 67999, i32 68999, i32 69999, i32 70999, i32 71999, i32 72999, i32 73999, i32 74999, i32 75999, i32 76999, i32 77999, i32 78999, i32 79999, i32 80999, i32 81999, i32 82999, i32 83999, i32 84999, i32 85999, i32 86999, i32 87999, i32 88999, i32 89999, i32 90999, i32 91999, i32 92999, i32 93999, i32 94999, i32 95999, i32 96999, i32 97999, i32 98999, i32 99989], align 16, !dbg !94
@__const.UbScore_CalcRank.limit = private unnamed_addr constant [2 x [4 x i32]] [[4 x i32] [i32 1599, i32 2199, i32 2799, i32 9999], [4 x i32] [i32 2099, i32 2499, i32 3199, i32 9999]], align 16
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [22 x i8] c"mc_pt_convert_plate%d\00", align 1, !dbg !99
@.str.1 = private unnamed_addr constant [21 x i8] c"mc_blue_yajirusi%02d\00", align 1, !dbg !105
@.str.2 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !110
@.str.3 = private unnamed_addr constant [11 x i8] c"fl_on_loop\00", align 1, !dbg !115
@.str.4 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !120
@.str.5 = private unnamed_addr constant [8 x i8] c"fl_stop\00", align 1, !dbg !125
@gSaveData = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @UbScore_Fill(i32 noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2) local_unnamed_addr #0 !dbg !141 {
    #dbg_value(i32 %0, !188, !DIExpression(), !217)
    #dbg_value(ptr %1, !189, !DIExpression(), !217)
    #dbg_value(ptr %2, !190, !DIExpression(), !217)
    #dbg_value(i32 2, !191, !DIExpression(), !217)
  %4 = tail call ptr @BattleResult_GetPtr() #11, !dbg !218
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !219
    #dbg_value(ptr addrspace(271) %5, !192, !DIExpression(), !217)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !220
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !220
  %8 = icmp eq i32 %7, 0, !dbg !222
  br i1 %8, label %11, label %9, !dbg !223

9:                                                ; preds = %3
    #dbg_value(i32 2, !191, !DIExpression(), !217)
  %10 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 680) #11, !dbg !224
  store i32 0, ptr %2, align 4, !dbg !225
  br label %88, !dbg !226

11:                                               ; preds = %3
  %12 = load i32, ptr addrspace(271) %5, align 8, !dbg !228
  %13 = and i32 %12, 1, !dbg !231
  %14 = xor i32 %13, 1
    #dbg_value(i32 %14, !191, !DIExpression(), !217)
  %15 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 680) #11, !dbg !224
  store i32 0, ptr %2, align 4, !dbg !232
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 44, !dbg !233
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !236
  %18 = fcmp ogt float %17, 0.000000e+00, !dbg !237
  %19 = fcmp olt float %17, 1.000000e+00
  %20 = and i1 %18, %19, !dbg !238
  %21 = fptosi float %17 to i32
  %22 = select i1 %20, i32 1, i32 %21, !dbg !238
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !239
  store i32 %22, ptr %23, align 4, !dbg !239
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !240
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !241
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !242
  store i32 %25, ptr %26, align 4, !dbg !243
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 28, !dbg !244
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !245
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !246
  store i32 %28, ptr %29, align 4, !dbg !247
  %30 = icmp eq i32 %0, 2, !dbg !248
  br i1 %30, label %31, label %34, !dbg !250

31:                                               ; preds = %11
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !251
  %33 = load i32, ptr addrspace(271) %32, align 8, !dbg !253
  br label %34, !dbg !254

34:                                               ; preds = %11, %31
  %35 = phi i32 [ %33, %31 ], [ 0, %11 ], !dbg !255
  %36 = phi i32 [ 4, %31 ], [ 3, %11 ], !dbg !255
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !255
  store i32 %35, ptr %37, align 4, !dbg !255
  %38 = getelementptr inbounds nuw i8, ptr %1, i64 652, !dbg !255
  store i32 %36, ptr %38, align 4, !dbg !255
  %39 = icmp sgt i32 %25, 100, !dbg !256
  br i1 %39, label %40, label %41, !dbg !258

40:                                               ; preds = %34
  store i32 100, ptr %26, align 4, !dbg !259
  br label %41, !dbg !261

41:                                               ; preds = %40, %34
  %42 = icmp sgt i32 %28, 99990, !dbg !262
  br i1 %42, label %43, label %44, !dbg !264

43:                                               ; preds = %41
  store i32 99990, ptr %29, align 4, !dbg !265
  br label %44, !dbg !267

44:                                               ; preds = %43, %41
    #dbg_value(i32 0, !213, !DIExpression(), !217)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 656
  br label %48, !dbg !268

48:                                               ; preds = %72, %44
  %49 = phi i64 [ 0, %44 ], [ %73, %72 ]
    #dbg_value(i64 %49, !213, !DIExpression(), !217)
  %50 = load i64, ptr addrspace(271) %45, align 8, !dbg !269
  %51 = shl nuw nsw i64 1, %49, !dbg !273
  %52 = and i64 %50, %51, !dbg !273
  %53 = icmp eq i64 %52, 0, !dbg !273
  br i1 %53, label %60, label %54, !dbg !274

54:                                               ; preds = %48
  %55 = load i32, ptr %47, align 4, !dbg !275
  %56 = add nsw i32 %55, 1, !dbg !277
  store i32 %56, ptr %47, align 4, !dbg !278
  %57 = sext i32 %55 to i64, !dbg !279
  %58 = getelementptr inbounds %struct.UbScoreLine, ptr %46, i64 %57, !dbg !279
  %59 = trunc nuw nsw i64 %49 to i32, !dbg !280
  store i32 %59, ptr %58, align 4, !dbg !280
  br label %60, !dbg !281

60:                                               ; preds = %48, %54
    #dbg_value(i64 %49, !213, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !217)
  %61 = load i64, ptr addrspace(271) %45, align 8, !dbg !269
  %62 = shl nuw nsw i64 2, %49, !dbg !282
  %63 = and i64 %61, %62, !dbg !282
  %64 = icmp eq i64 %63, 0, !dbg !282
  br i1 %64, label %72, label %65, !dbg !283

65:                                               ; preds = %60
    #dbg_value(i64 %49, !213, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !217)
  %66 = load i32, ptr %47, align 4, !dbg !275
  %67 = add nsw i32 %66, 1, !dbg !284
  store i32 %67, ptr %47, align 4, !dbg !285
  %68 = sext i32 %66 to i64, !dbg !279
  %69 = getelementptr inbounds %struct.UbScoreLine, ptr %46, i64 %68, !dbg !279
  %70 = trunc i64 %49 to i32, !dbg !286
  %71 = or disjoint i32 %70, 1, !dbg !286
  store i32 %71, ptr %69, align 4, !dbg !286
  br label %72, !dbg !281

72:                                               ; preds = %65, %60
  %73 = add nuw nsw i64 %49, 2, !dbg !287
    #dbg_value(i64 %73, !213, !DIExpression(), !217)
  %74 = icmp eq i64 %73, 48, !dbg !288
  br i1 %74, label %75, label %48, !dbg !289, !llvm.loop !290

75:                                               ; preds = %72
    #dbg_value(i32 3, !214, !DIExpression(), !217)
    #dbg_value(i32 3, !216, !DIExpression(), !217)
  %76 = load i32, ptr %47, align 4, !dbg !293
  %77 = sdiv i32 %76, 3, !dbg !294
    #dbg_value(i32 %77, !215, !DIExpression(), !217)
  %78 = srem i32 %76, 3, !dbg !295
  %79 = icmp ne i32 %78, 0, !dbg !297
  %80 = zext i1 %79 to i32, !dbg !298
  %81 = add nsw i32 %77, %80, !dbg !298
    #dbg_value(i32 %81, !215, !DIExpression(), !217)
  store i32 %81, ptr %2, align 4, !dbg !299
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 660, !dbg !300
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 52, !dbg !301
  %p32fix.1 = addrspacecast ptr addrspace(271) %83 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %82, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !302
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 664, !dbg !303
  %85 = load i16, ptr %84, align 4, !dbg !303
  %86 = icmp sgt i16 %85, 99, !dbg !305
  br i1 %86, label %87, label %88, !dbg !306

87:                                               ; preds = %75
  store i16 99, ptr %84, align 4, !dbg !307
  br label %88, !dbg !309

88:                                               ; preds = %9, %75, %87
  %89 = phi i32 [ %14, %75 ], [ %14, %87 ], [ 2, %9 ]
  ret i32 %89, !dbg !310
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !311 dso_local ptr @BattleResult_GetPtr() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !315 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local void @UbScore_CalcPoints(ptr noundef readonly captures(none) %0, ptr noundef captures(none) initializes((20, 28), (32, 40)) %1) local_unnamed_addr #4 !dbg !320 {
    #dbg_value(ptr %0, !332, !DIExpression(), !336)
    #dbg_value(ptr %1, !333, !DIExpression(), !336)
    #dbg_value(i32 0, !334, !DIExpression(), !336)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 44
    #dbg_value(i64 0, !334, !DIExpression(), !336)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %6 = load i32, ptr %5, align 4, !dbg !337
  %7 = sext i32 %6 to i64, !dbg !342
  %8 = getelementptr inbounds %struct.UbScorePrice, ptr %0, i64 %7, !dbg !342
  %9 = load i32, ptr %8, align 4, !dbg !343
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !344
  store i32 %9, ptr %10, align 4, !dbg !345
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !346
  store i32 %9, ptr %11, align 4, !dbg !347
    #dbg_value(i64 1, !334, !DIExpression(), !336)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !348
  %13 = load i32, ptr %12, align 4, !dbg !337
  %14 = sext i32 %13 to i64, !dbg !342
  %15 = getelementptr inbounds %struct.UbScorePrice, ptr %0, i64 %14, !dbg !342
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !342
  %17 = load i32, ptr %16, align 4, !dbg !349
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !344
  store i32 %17, ptr %18, align 4, !dbg !350
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !346
  store i32 %17, ptr %19, align 4, !dbg !351
    #dbg_value(i64 2, !334, !DIExpression(), !336)
  %20 = load i32, ptr %3, align 4
    #dbg_value(i32 0, !335, !DIExpression(), !336)
  br label %23, !dbg !352

21:                                               ; preds = %59
  %22 = getelementptr inbounds nuw i8, ptr %1, i64 64
  br label %73, !dbg !354

23:                                               ; preds = %53, %2
  %24 = phi i64 [ 0, %2 ], [ %54, %53 ]
    #dbg_value(i64 %24, !335, !DIExpression(), !336)
  %25 = getelementptr inbounds nuw i32, ptr @gUbScoreTimeSteps, i64 %24, !dbg !355
  %26 = load i32, ptr %25, align 4, !dbg !355
  %27 = icmp slt i32 %26, %20, !dbg !359
    #dbg_value(i64 %24, !335, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !336)
  br i1 %27, label %33, label %28, !dbg !360

28:                                               ; preds = %48, %43, %38, %33, %23
  %29 = phi i64 [ %24, %23 ], [ %34, %33 ], [ %39, %38 ], [ %44, %43 ], [ %49, %48 ]
  %30 = getelementptr inbounds nuw %struct.UbScorePrice, ptr %0, i64 %29, !dbg !361
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 8, !dbg !361
  %32 = load i32, ptr %31, align 4, !dbg !363
  store i32 %32, ptr %4, align 4, !dbg !364
  br label %59, !dbg !365

33:                                               ; preds = %23
  %34 = add nuw nsw i64 %24, 1, !dbg !366
    #dbg_value(i64 %34, !335, !DIExpression(), !336)
  %35 = getelementptr inbounds nuw i32, ptr @gUbScoreTimeSteps, i64 %34, !dbg !355
  %36 = load i32, ptr %35, align 4, !dbg !355
  %37 = icmp slt i32 %36, %20, !dbg !367
    #dbg_value(i64 %34, !335, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !336)
  br i1 %37, label %38, label %28, !dbg !368

38:                                               ; preds = %33
  %39 = add nuw nsw i64 %24, 2, !dbg !369
    #dbg_value(i64 %39, !335, !DIExpression(), !336)
  %40 = getelementptr inbounds nuw i32, ptr @gUbScoreTimeSteps, i64 %39, !dbg !355
  %41 = load i32, ptr %40, align 4, !dbg !355
  %42 = icmp slt i32 %41, %20, !dbg !370
    #dbg_value(i64 %39, !335, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !336)
  br i1 %42, label %43, label %28, !dbg !371

43:                                               ; preds = %38
  %44 = add nuw nsw i64 %24, 3, !dbg !372
    #dbg_value(i64 %44, !335, !DIExpression(), !336)
  %45 = getelementptr inbounds nuw i32, ptr @gUbScoreTimeSteps, i64 %44, !dbg !355
  %46 = load i32, ptr %45, align 4, !dbg !355
  %47 = icmp slt i32 %46, %20, !dbg !373
    #dbg_value(i64 %44, !335, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !336)
  br i1 %47, label %48, label %28, !dbg !374

48:                                               ; preds = %43
  %49 = add nuw nsw i64 %24, 4, !dbg !375
    #dbg_value(i64 %49, !335, !DIExpression(), !336)
  %50 = getelementptr inbounds nuw i32, ptr @gUbScoreTimeSteps, i64 %49, !dbg !355
  %51 = load i32, ptr %50, align 4, !dbg !355
  %52 = icmp slt i32 %51, %20, !dbg !376
    #dbg_value(i64 %49, !335, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !336)
  br i1 %52, label %53, label %28, !dbg !377

53:                                               ; preds = %48
  %54 = add nuw nsw i64 %24, 5, !dbg !378
    #dbg_value(i32 poison, !335, !DIExpression(), !336)
  %55 = icmp eq i64 %54, 100, !dbg !379
  br i1 %55, label %56, label %23, !dbg !380, !llvm.loop !381

56:                                               ; preds = %53
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %58 = load i32, ptr %57, align 4, !dbg !384
  br label %59, !dbg !385

59:                                               ; preds = %56, %28
  %60 = phi i32 [ %58, %56 ], [ %32, %28 ], !dbg !384
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !346
  store i32 %60, ptr %61, align 4, !dbg !386
    #dbg_value(i64 3, !334, !DIExpression(), !336)
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !348
  %63 = load i32, ptr %62, align 4, !dbg !337
  %64 = sext i32 %63 to i64, !dbg !342
  %65 = getelementptr inbounds %struct.UbScorePrice, ptr %0, i64 %64, !dbg !342
  %66 = getelementptr inbounds nuw i8, ptr %65, i64 12, !dbg !342
  %67 = load i32, ptr %66, align 4, !dbg !387
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !344
  store i32 %67, ptr %68, align 4, !dbg !388
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !346
  store i32 %67, ptr %69, align 4, !dbg !389
    #dbg_value(i64 4, !334, !DIExpression(), !336)
  %70 = getelementptr inbounds nuw i8, ptr %1, i64 656
    #dbg_value(i32 0, !334, !DIExpression(), !336)
  %71 = load i32, ptr %70, align 4, !dbg !390
  %72 = icmp sgt i32 %71, 0, !dbg !392
  br i1 %72, label %21, label %87, !dbg !354

73:                                               ; preds = %21, %73
  %74 = phi i64 [ 0, %21 ], [ %83, %73 ]
    #dbg_value(i64 %74, !334, !DIExpression(), !336)
  %75 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %22, i64 %74, !dbg !393
  %76 = load i32, ptr %75, align 4, !dbg !395
  %77 = sext i32 %76 to i64, !dbg !396
  %78 = getelementptr inbounds %struct.UbScorePrice, ptr %0, i64 %77, !dbg !396
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 16, !dbg !397
  %80 = load i32, ptr %79, align 4, !dbg !398
  %81 = getelementptr inbounds nuw i8, ptr %75, i64 4, !dbg !399
  store i32 %80, ptr %81, align 4, !dbg !400
  %82 = getelementptr inbounds nuw i8, ptr %75, i64 8, !dbg !401
  store i32 %80, ptr %82, align 4, !dbg !402
  %83 = add nuw nsw i64 %74, 1, !dbg !403
    #dbg_value(i64 %83, !334, !DIExpression(), !336)
  %84 = load i32, ptr %70, align 4, !dbg !390
  %85 = sext i32 %84 to i64, !dbg !404
  %86 = icmp slt i64 %83, %85, !dbg !404
  br i1 %86, label %73, label %87, !dbg !405, !llvm.loop !406

87:                                               ; preds = %73, %59
  ret void, !dbg !409
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable
define dso_local i32 @UbScore_CalcRank(i32 noundef %0, ptr noundef captures(none) initializes((676, 680)) %1) local_unnamed_addr #4 !dbg !410 {
    #dbg_value(i32 %0, !414, !DIExpression(), !422)
    #dbg_value(ptr %1, !415, !DIExpression(), !422)
  %3 = add i32 %0, -2, !dbg !423
  %4 = and i32 %3, -3, !dbg !423
  %5 = icmp eq i32 %4, 0, !dbg !423
  %6 = zext i1 %5 to i64, !dbg !423
    #dbg_value(i64 %6, !419, !DIExpression(), !422)
    #dbg_value(i32 0, !420, !DIExpression(), !422)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 676, !dbg !425
  store i32 0, ptr %7, align 4, !dbg !426
    #dbg_value(i32 0, !421, !DIExpression(), !422)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 652
  %9 = load i32, ptr %8, align 4
  %10 = icmp sgt i32 %9, 0, !dbg !427
  br i1 %10, label %11, label %34, !dbg !429

11:                                               ; preds = %2
  %12 = zext nneg i32 %9 to i64, !dbg !430
  %13 = and i64 %12, 3, !dbg !431
  %14 = icmp ult i32 %9, 4, !dbg !431
  br i1 %14, label %19, label %15, !dbg !431

15:                                               ; preds = %11
  %16 = and i64 %12, 2147483644, !dbg !431
  br label %45, !dbg !431

17:                                               ; preds = %45
  %18 = icmp eq i64 %13, 0, !dbg !431
  br i1 %18, label %34, label %19, !dbg !431

19:                                               ; preds = %17, %11
  %20 = phi i64 [ 0, %11 ], [ %65, %17 ]
  %21 = phi i32 [ 0, %11 ], [ %64, %17 ]
  %22 = icmp ne i64 %13, 0, !dbg !432
  tail call void @llvm.assume(i1 %22), !dbg !432
  br label %23, !dbg !432

23:                                               ; preds = %23, %19
  %24 = phi i64 [ %20, %19 ], [ %31, %23 ]
  %25 = phi i32 [ %21, %19 ], [ %30, %23 ]
  %26 = phi i64 [ 0, %19 ], [ %32, %23 ]
    #dbg_value(i64 %24, !421, !DIExpression(), !422)
    #dbg_value(i32 %25, !420, !DIExpression(), !422)
  %27 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %24, !dbg !433
  %28 = getelementptr inbounds nuw i8, ptr %27, i64 20, !dbg !435
  %29 = load i32, ptr %28, align 4, !dbg !435
  %30 = add nsw i32 %29, %25, !dbg !436
    #dbg_value(i32 %30, !420, !DIExpression(), !422)
  %31 = add nuw nsw i64 %24, 1, !dbg !437
    #dbg_value(i64 %31, !421, !DIExpression(), !422)
  %32 = add i64 %26, 1, !dbg !438
  %33 = icmp eq i64 %32, %13, !dbg !438
  br i1 %33, label %34, label %23, !dbg !438, !llvm.loop !439

34:                                               ; preds = %17, %23, %2
  %35 = phi i32 [ 0, %2 ], [ %64, %17 ], [ %30, %23 ], !dbg !422
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 656
  %37 = load i32, ptr %36, align 4
    #dbg_value(i32 0, !421, !DIExpression(), !422)
    #dbg_value(i32 %35, !420, !DIExpression(), !422)
  %38 = icmp sgt i32 %37, 0, !dbg !441
  br i1 %38, label %39, label %85, !dbg !443

39:                                               ; preds = %34
  %40 = zext nneg i32 %37 to i64, !dbg !444
  %41 = and i64 %40, 3, !dbg !445
  %42 = icmp ult i32 %37, 4, !dbg !445
  br i1 %42, label %70, label %43, !dbg !445

43:                                               ; preds = %39
  %44 = and i64 %40, 2147483644, !dbg !445
  br label %90, !dbg !445

45:                                               ; preds = %45, %15
  %46 = phi i64 [ 0, %15 ], [ %65, %45 ]
  %47 = phi i32 [ 0, %15 ], [ %64, %45 ]
  %48 = phi i64 [ 0, %15 ], [ %66, %45 ]
    #dbg_value(i64 %46, !421, !DIExpression(), !422)
    #dbg_value(i32 %47, !420, !DIExpression(), !422)
  %49 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %46, !dbg !433
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 20, !dbg !435
  %51 = load i32, ptr %50, align 4, !dbg !435
  %52 = add nsw i32 %51, %47, !dbg !446
    #dbg_value(i32 %52, !420, !DIExpression(), !422)
    #dbg_value(i64 %46, !421, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !422)
  %53 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %46, !dbg !433
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 32, !dbg !435
  %55 = load i32, ptr %54, align 4, !dbg !435
  %56 = add nsw i32 %55, %52, !dbg !447
    #dbg_value(i32 %56, !420, !DIExpression(), !422)
    #dbg_value(i64 %46, !421, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !422)
  %57 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %46, !dbg !433
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 44, !dbg !435
  %59 = load i32, ptr %58, align 4, !dbg !435
  %60 = add nsw i32 %59, %56, !dbg !448
    #dbg_value(i32 %60, !420, !DIExpression(), !422)
    #dbg_value(i64 %46, !421, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !422)
  %61 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %46, !dbg !433
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 56, !dbg !435
  %63 = load i32, ptr %62, align 4, !dbg !435
  %64 = add nsw i32 %63, %60, !dbg !449
    #dbg_value(i32 %64, !420, !DIExpression(), !422)
  %65 = add nuw nsw i64 %46, 4, !dbg !450
    #dbg_value(i64 %65, !421, !DIExpression(), !422)
  %66 = add i64 %48, 4, !dbg !451
  %67 = icmp eq i64 %66, %16, !dbg !451
  br i1 %67, label %17, label %45, !dbg !451, !llvm.loop !452

68:                                               ; preds = %90
  %69 = icmp eq i64 %41, 0, !dbg !445
  br i1 %69, label %85, label %70, !dbg !445

70:                                               ; preds = %68, %39
  %71 = phi i64 [ 0, %39 ], [ %110, %68 ]
  %72 = phi i32 [ %35, %39 ], [ %109, %68 ]
  %73 = icmp ne i64 %41, 0, !dbg !454
  tail call void @llvm.assume(i1 %73), !dbg !454
  br label %74, !dbg !454

74:                                               ; preds = %74, %70
  %75 = phi i64 [ %71, %70 ], [ %82, %74 ]
  %76 = phi i32 [ %72, %70 ], [ %81, %74 ]
  %77 = phi i64 [ 0, %70 ], [ %83, %74 ]
    #dbg_value(i64 %75, !421, !DIExpression(), !422)
    #dbg_value(i32 %76, !420, !DIExpression(), !422)
  %78 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %75, !dbg !455
  %79 = getelementptr inbounds nuw i8, ptr %78, i64 68, !dbg !457
  %80 = load i32, ptr %79, align 4, !dbg !457
  %81 = add nsw i32 %80, %76, !dbg !458
    #dbg_value(i32 %81, !420, !DIExpression(), !422)
  %82 = add nuw nsw i64 %75, 1, !dbg !459
    #dbg_value(i64 %82, !421, !DIExpression(), !422)
  %83 = add i64 %77, 1, !dbg !460
  %84 = icmp eq i64 %83, %41, !dbg !460
  br i1 %84, label %85, label %74, !dbg !460, !llvm.loop !461

85:                                               ; preds = %68, %74, %34
  %86 = phi i32 [ %35, %34 ], [ %109, %68 ], [ %81, %74 ], !dbg !422
  %87 = getelementptr inbounds nuw [4 x i32], ptr @__const.UbScore_CalcRank.limit, i64 %6
    #dbg_value(i64 0, !421, !DIExpression(), !422)
  %88 = load i32, ptr %87, align 16, !dbg !462
  %89 = icmp slt i32 %88, %86, !dbg !466
  br i1 %89, label %115, label %113, !dbg !467

90:                                               ; preds = %90, %43
  %91 = phi i64 [ 0, %43 ], [ %110, %90 ]
  %92 = phi i32 [ %35, %43 ], [ %109, %90 ]
  %93 = phi i64 [ 0, %43 ], [ %111, %90 ]
    #dbg_value(i64 %91, !421, !DIExpression(), !422)
    #dbg_value(i32 %92, !420, !DIExpression(), !422)
  %94 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %91, !dbg !455
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 68, !dbg !457
  %96 = load i32, ptr %95, align 4, !dbg !457
  %97 = add nsw i32 %96, %92, !dbg !468
    #dbg_value(i32 %97, !420, !DIExpression(), !422)
    #dbg_value(i64 %91, !421, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !422)
  %98 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %91, !dbg !455
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 80, !dbg !457
  %100 = load i32, ptr %99, align 4, !dbg !457
  %101 = add nsw i32 %100, %97, !dbg !469
    #dbg_value(i32 %101, !420, !DIExpression(), !422)
    #dbg_value(i64 %91, !421, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !422)
  %102 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %91, !dbg !455
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 92, !dbg !457
  %104 = load i32, ptr %103, align 4, !dbg !457
  %105 = add nsw i32 %104, %101, !dbg !470
    #dbg_value(i32 %105, !420, !DIExpression(), !422)
    #dbg_value(i64 %91, !421, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !422)
  %106 = getelementptr inbounds nuw %struct.UbScoreLine, ptr %1, i64 %91, !dbg !455
  %107 = getelementptr inbounds nuw i8, ptr %106, i64 104, !dbg !457
  %108 = load i32, ptr %107, align 4, !dbg !457
  %109 = add nsw i32 %108, %105, !dbg !471
    #dbg_value(i32 %109, !420, !DIExpression(), !422)
  %110 = add nuw nsw i64 %91, 4, !dbg !472
    #dbg_value(i64 %110, !421, !DIExpression(), !422)
  %111 = add i64 %93, 4, !dbg !473
  %112 = icmp eq i64 %111, %44, !dbg !473
  br i1 %112, label %68, label %90, !dbg !473, !llvm.loop !474

113:                                              ; preds = %123, %119, %115, %85
  %114 = phi i32 [ 1, %85 ], [ 2, %115 ], [ 3, %119 ], [ 4, %123 ]
  store i32 %114, ptr %7, align 4, !dbg !476
  br label %127, !dbg !478

115:                                              ; preds = %85
    #dbg_value(i64 1, !421, !DIExpression(), !422)
  %116 = getelementptr inbounds nuw i8, ptr %87, i64 4, !dbg !462
  %117 = load i32, ptr %116, align 4, !dbg !462
  %118 = icmp slt i32 %117, %86, !dbg !479
  br i1 %118, label %119, label %113, !dbg !480

119:                                              ; preds = %115
    #dbg_value(i64 2, !421, !DIExpression(), !422)
  %120 = getelementptr inbounds nuw i8, ptr %87, i64 8, !dbg !462
  %121 = load i32, ptr %120, align 8, !dbg !462
  %122 = icmp slt i32 %121, %86, !dbg !481
  br i1 %122, label %123, label %113, !dbg !482

123:                                              ; preds = %119
    #dbg_value(i64 3, !421, !DIExpression(), !422)
  %124 = getelementptr inbounds nuw i8, ptr %87, i64 12, !dbg !462
  %125 = load i32, ptr %124, align 4, !dbg !462
  %126 = icmp slt i32 %125, %86, !dbg !483
  br i1 %126, label %127, label %113, !dbg !484

127:                                              ; preds = %123, %113
  ret i32 %86, !dbg !485
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @UbScore_Transfer(ptr noundef captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !486 {
    #dbg_value(ptr %0, !490, !DIExpression(), !494)
    #dbg_value(ptr %1, !491, !DIExpression(), !494)
    #dbg_value(i32 %2, !492, !DIExpression(), !494)
    #dbg_value(float %3, !493, !DIExpression(), !494)
  %5 = load i32, ptr %0, align 4, !dbg !495
  %6 = icmp slt i32 %5, 1, !dbg !497
  br i1 %6, label %27, label %7, !dbg !498

7:                                                ; preds = %4
  %8 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 5) #11, !dbg !499
  %9 = load i32, ptr %0, align 4, !dbg !500
  %10 = icmp slt i32 %9, %2, !dbg !502
  %11 = load i32, ptr %1, align 4, !dbg !503
  br i1 %10, label %19, label %12, !dbg !504

12:                                               ; preds = %7
  %13 = sitofp i32 %2 to float, !dbg !505
  %14 = fmul float %3, %13, !dbg !507
  %15 = fptosi float %14 to i32, !dbg !508
  %16 = add nsw i32 %11, %15, !dbg !509
  store i32 %16, ptr %1, align 4, !dbg !510
  %17 = load i32, ptr %0, align 4, !dbg !511
  %18 = sub nsw i32 %17, %2, !dbg !512
  br label %24, !dbg !513

19:                                               ; preds = %7
  %20 = sitofp i32 %9 to float, !dbg !514
  %21 = fmul float %3, %20, !dbg !516
  %22 = fptosi float %21 to i32, !dbg !517
  %23 = add nsw i32 %11, %22, !dbg !518
  store i32 %23, ptr %1, align 4, !dbg !519
  br label %24, !dbg !520

24:                                               ; preds = %19, %12
  %25 = phi i32 [ %18, %12 ], [ 0, %19 ]
  %26 = phi i32 [ 0, %12 ], [ 1, %19 ]
  store i32 %25, ptr %0, align 4, !dbg !503
  br label %27, !dbg !521

27:                                               ; preds = %24, %4
  %28 = phi i32 [ 1, %4 ], [ %26, %24 ], !dbg !494
  ret i32 %28, !dbg !521
}

; Function Attrs: noimplicitfloat
declare dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @UbScore_CountLine(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !522 {
    #dbg_value(ptr %0, !526, !DIExpression(), !533)
    #dbg_value(i32 %1, !527, !DIExpression(), !533)
    #dbg_value(i32 %2, !528, !DIExpression(), !533)
    #dbg_value(i32 %3, !529, !DIExpression(), !533)
    #dbg_value(ptr addrspace(271) null, !530, !DIExpression(), !533)
  switch i32 %1, label %15 [
    i32 0, label %5
    i32 1, label %10
  ], !dbg !534

5:                                                ; preds = %4
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !535
  %7 = sext i32 %2 to i64, !dbg !537
  %8 = getelementptr inbounds %struct.UbScoreLine, ptr %6, i64 %7, !dbg !538
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !539
    #dbg_value(ptr addrspace(271) %9, !530, !DIExpression(), !533)
  br label %15, !dbg !540

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !541
  %12 = sext i32 %2 to i64, !dbg !542
  %13 = getelementptr inbounds %struct.UbScoreLine, ptr %11, i64 %12, !dbg !543
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !544
    #dbg_value(ptr addrspace(271) %14, !530, !DIExpression(), !533)
  br label %15, !dbg !545

15:                                               ; preds = %4, %10, %5
  %16 = phi ptr addrspace(271) [ null, %4 ], [ %9, %5 ], [ %14, %10 ], !dbg !533
    #dbg_value(ptr addrspace(271) %16, !530, !DIExpression(), !533)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !546
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !547
    #dbg_value(ptr %18, !490, !DIExpression(), !548)
    #dbg_value(ptr %0, !491, !DIExpression(), !548)
    #dbg_value(i32 %3, !492, !DIExpression(), !548)
    #dbg_value(float 1.000000e+00, !493, !DIExpression(), !548)
  %19 = load i32, ptr %18, align 4, !dbg !550
  %20 = icmp slt i32 %19, 1, !dbg !551
  br i1 %20, label %39, label %21, !dbg !552

21:                                               ; preds = %15
  %22 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 5) #11, !dbg !553
  %23 = load i32, ptr %18, align 4, !dbg !554
  %24 = icmp slt i32 %23, %3, !dbg !555
  %25 = load i32, ptr %0, align 4, !dbg !556
  br i1 %24, label %32, label %26, !dbg !557

26:                                               ; preds = %21
  %27 = sitofp i32 %3 to float, !dbg !558
  %28 = fptosi float %27 to i32, !dbg !559
  %29 = add nsw i32 %25, %28, !dbg !560
  store i32 %29, ptr %0, align 4, !dbg !561
  %30 = load i32, ptr %18, align 4, !dbg !562
  %31 = sub nsw i32 %30, %3, !dbg !563
  br label %36, !dbg !564

32:                                               ; preds = %21
  %33 = sitofp i32 %23 to float, !dbg !565
  %34 = fptosi float %33 to i32, !dbg !566
  %35 = add nsw i32 %25, %34, !dbg !567
  store i32 %35, ptr %0, align 4, !dbg !568
  br label %36, !dbg !569

36:                                               ; preds = %32, %26
  %37 = phi i32 [ %31, %26 ], [ 0, %32 ]
  %38 = phi i32 [ 0, %26 ], [ 1, %32 ]
  store i32 %37, ptr %18, align 4, !dbg !556
  br label %39, !dbg !570

39:                                               ; preds = %15, %36
  %40 = phi i32 [ 1, %15 ], [ %38, %36 ], !dbg !548
    #dbg_value(i32 %40, !532, !DIExpression(), !533)
  %41 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !571
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 1592, !dbg !573
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !573
  %44 = icmp eq i32 %43, 0, !dbg !574
  br i1 %44, label %45, label %49, !dbg !575

45:                                               ; preds = %39
  %46 = load i32, ptr %0, align 4, !dbg !576
  %47 = icmp sgt i32 %46, 65535, !dbg !579
  br i1 %47, label %48, label %49, !dbg !580

48:                                               ; preds = %45
  store i32 65535, ptr %0, align 4, !dbg !581
  br label %49, !dbg !583

49:                                               ; preds = %45, %48, %39
  ret i32 %40, !dbg !584
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @UbScore_ConvertStep(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !585 {
    #dbg_value(ptr %0, !589, !DIExpression(), !591)
    #dbg_value(i32 %1, !590, !DIExpression(), !591)
    #dbg_value(ptr %0, !490, !DIExpression(), !592)
    #dbg_value(ptr %0, !491, !DIExpression(DW_OP_plus_uconst, 8, DW_OP_stack_value), !592)
    #dbg_value(i32 %1, !492, !DIExpression(), !592)
    #dbg_value(float 0x3FB9999980000000, !493, !DIExpression(), !592)
  %3 = load i32, ptr %0, align 4, !dbg !594
  %4 = icmp slt i32 %3, 1, !dbg !595
  br i1 %4, label %19, label %5, !dbg !596

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !597
    #dbg_value(ptr %6, !491, !DIExpression(), !592)
  %7 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 5) #11, !dbg !598
  %8 = load i32, ptr %0, align 4, !dbg !599
  %9 = icmp slt i32 %8, %1, !dbg !600
  %10 = load i32, ptr %6, align 4, !dbg !601
  %11 = sub nsw i32 %8, %1, !dbg !602
  %12 = tail call i32 @llvm.smin.i32(i32 %8, i32 %1), !dbg !602
  %13 = select i1 %9, i32 0, i32 %11, !dbg !602
  %14 = zext i1 %9 to i32, !dbg !602
  %15 = sitofp i32 %12 to float, !dbg !601
  %16 = fmul float %15, 0x3FB9999980000000, !dbg !601
  %17 = fptosi float %16 to i32, !dbg !601
  %18 = add nsw i32 %10, %17, !dbg !601
  store i32 %18, ptr %6, align 4, !dbg !601
  store i32 %13, ptr %0, align 4, !dbg !601
  br label %19, !dbg !603

19:                                               ; preds = %2, %5
  %20 = phi i32 [ 1, %2 ], [ %14, %5 ], !dbg !592
  ret i32 %20, !dbg !604
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @UbScore_SetPage(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !605 {
    #dbg_value(ptr %0, !609, !DIExpression(), !613)
    #dbg_value(i32 %1, !610, !DIExpression(), !613)
  %3 = icmp sgt i32 %1, 0, !dbg !614
  br i1 %3, label %4, label %24, !dbg !616

4:                                                ; preds = %2
  %5 = mul nuw nsw i32 %1, 3, !dbg !617
  %6 = add nsw i32 %5, -3, !dbg !619
    #dbg_value(i32 %6, !612, !DIExpression(), !613)
    #dbg_value(i32 0, !611, !DIExpression(), !613)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 656
  %8 = zext nneg i32 %6 to i64, !dbg !620
    #dbg_value(i64 0, !611, !DIExpression(), !613)
  %9 = load i32, ptr %7, align 4, !dbg !622
  %10 = sext i32 %9 to i64, !dbg !623
  %11 = icmp slt i32 %6, %9, !dbg !623
  br i1 %11, label %12, label %24, !dbg !624

12:                                               ; preds = %4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 640
  store i32 %6, ptr %13, align 4, !dbg !625
    #dbg_value(i64 1, !611, !DIExpression(), !613)
  %14 = add nuw nsw i64 %8, 1, !dbg !627
  %15 = icmp slt i64 %14, %10, !dbg !623
  br i1 %15, label %16, label %24, !dbg !628

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 644, !dbg !629
  %18 = trunc nuw nsw i64 %14 to i32, !dbg !630
  store i32 %18, ptr %17, align 4, !dbg !630
    #dbg_value(i64 2, !611, !DIExpression(), !613)
  %19 = add nuw nsw i64 %8, 2, !dbg !627
  %20 = icmp samesign ult i64 %19, %10, !dbg !623
  br i1 %20, label %21, label %24, !dbg !631

21:                                               ; preds = %16
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 648, !dbg !629
  %23 = trunc nuw nsw i64 %19 to i32, !dbg !632
  store i32 %23, ptr %22, align 4, !dbg !632
    #dbg_value(i64 3, !611, !DIExpression(), !613)
  br label %24, !dbg !633

24:                                               ; preds = %4, %12, %16, %21, %2
  ret void, !dbg !634
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbScore_PlateGoto(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !635 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !669
    #dbg_assign(i1 poison, !656, !DIExpression(), !669, ptr %4, !DIExpression(), !670)
  %5 = alloca [64 x i8], align 16, !DIAssignID !671
    #dbg_assign(i1 poison, !662, !DIExpression(), !671, ptr %5, !DIExpression(), !670)
    #dbg_value(ptr %0, !653, !DIExpression(), !670)
    #dbg_value(i32 %1, !654, !DIExpression(), !670)
    #dbg_value(i32 %2, !655, !DIExpression(), !670)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !672
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !673
    #dbg_value(ptr addrspace(271) poison, !666, !DIExpression(), !670)
    #dbg_value(ptr addrspace(271) poison, !668, !DIExpression(), !670)
  %6 = icmp eq i32 %2, 0, !dbg !674
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str, i32 noundef %1) #11, !dbg !676
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !676
  %8 = select i1 %6, ptr @.str.4, ptr @.str.2
  %9 = select i1 %6, ptr @.str.5, ptr @.str.3
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %8) #11, !dbg !676
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.1, i32 noundef %1) #11, !dbg !676
  call void @Flash_FindLabel(ptr noundef %0, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #11, !dbg !676
  call void @Flash_ClipGotoLabel(ptr noundef %0, ptr noundef nonnull %4, ptr noundef nonnull %9) #11, !dbg !676
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !677
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !677
  ret void, !dbg !678
}

; Function Attrs: noimplicitfloat
declare !dbg !679 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !685 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !689 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @UbScore_AddRanking(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #6 !dbg !692 {
    #dbg_value(i32 %0, !696, !DIExpression(), !703)
    #dbg_value(i32 %1, !697, !DIExpression(), !703)
    #dbg_value(i32 %2, !698, !DIExpression(), !703)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !704
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 528, !dbg !705
    #dbg_value(ptr addrspace(271) %5, !699, !DIExpression(), !703)
    #dbg_value(i32 0, !701, !DIExpression(), !703)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 532, !dbg !706
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !706
  %8 = icmp slt i32 %7, %0, !dbg !710
  br i1 %8, label %12, label %57, !dbg !711

9:                                                ; preds = %97
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 636, !dbg !712
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 640
    #dbg_value(i32 8, !702, !DIExpression(), !703)
  br label %51, !dbg !713

12:                                               ; preds = %3, %57, %62, %67, %72, %77, %82, %87, %92
  %13 = phi i32 [ 8, %92 ], [ 7, %87 ], [ 6, %82 ], [ 5, %77 ], [ 4, %72 ], [ 3, %67 ], [ 2, %62 ], [ 1, %57 ], [ 0, %3 ]
  %14 = phi ptr addrspace(271) [ %93, %92 ], [ %88, %87 ], [ %83, %82 ], [ %78, %77 ], [ %73, %72 ], [ %68, %67 ], [ %63, %62 ], [ %58, %57 ], [ %5, %3 ]
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4
    #dbg_value(i32 8, !702, !DIExpression(), !703)
  %16 = sub nsw i32 9, %13, !dbg !715
  %17 = and i32 %16, 3, !dbg !715
  %18 = add nsw i32 %13, -6, !dbg !715
  %19 = icmp ult i32 %18, 3, !dbg !715
  br i1 %19, label %40, label %20, !dbg !715

20:                                               ; preds = %12
  %21 = and i32 %16, -4, !dbg !715
  br label %22, !dbg !715

22:                                               ; preds = %22, %20
  %23 = phi i32 [ 8, %20 ], [ %35, %22 ]
  %24 = phi i32 [ 0, %20 ], [ %36, %22 ]
    #dbg_value(i32 %23, !702, !DIExpression(), !703)
  %25 = getelementptr %struct.UbSaveRank, ptr addrspace(271) %5, i32 %23, !dbg !716
  %26 = getelementptr i8, ptr addrspace(271) %25, i32 12, !dbg !716
  %p32fix.5 = addrspacecast ptr addrspace(271) %26 to ptr
  %p32fix.6 = addrspacecast ptr addrspace(271) %25 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.5, ptr noundef align 4 dereferenceable(12) %p32fix.6, i64 12, i1 false), !dbg !719
    #dbg_value(i32 %23, !702, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !703)
  %27 = getelementptr %struct.UbSaveRank, ptr addrspace(271) %5, i32 %23, !dbg !716
  %28 = getelementptr i8, ptr addrspace(271) %27, i32 -12, !dbg !716
  %p32fix.7 = addrspacecast ptr addrspace(271) %27 to ptr
  %p32fix.8 = addrspacecast ptr addrspace(271) %28 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.7, ptr noundef align 4 dereferenceable(12) %p32fix.8, i64 12, i1 false), !dbg !720
    #dbg_value(i32 %23, !702, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !703)
  %29 = getelementptr %struct.UbSaveRank, ptr addrspace(271) %5, i32 %23, !dbg !716
  %30 = getelementptr i8, ptr addrspace(271) %29, i32 -24, !dbg !716
  %31 = getelementptr i8, ptr addrspace(271) %29, i32 -12, !dbg !716
  %p32fix.9 = addrspacecast ptr addrspace(271) %31 to ptr
  %p32fix.10 = addrspacecast ptr addrspace(271) %30 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.9, ptr noundef align 4 dereferenceable(12) %p32fix.10, i64 12, i1 false), !dbg !721
    #dbg_value(i32 %23, !702, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !703)
  %32 = getelementptr %struct.UbSaveRank, ptr addrspace(271) %5, i32 %23, !dbg !716
  %33 = getelementptr i8, ptr addrspace(271) %32, i32 -36, !dbg !716
  %34 = getelementptr i8, ptr addrspace(271) %32, i32 -24, !dbg !716
  %p32fix.11 = addrspacecast ptr addrspace(271) %34 to ptr
  %p32fix.12 = addrspacecast ptr addrspace(271) %33 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.11, ptr noundef align 4 dereferenceable(12) %p32fix.12, i64 12, i1 false), !dbg !722
  %35 = add nsw i32 %23, -4, !dbg !723
    #dbg_value(i32 %35, !702, !DIExpression(), !703)
  %36 = add i32 %24, 4, !dbg !724
  %37 = icmp eq i32 %36, %21, !dbg !724
  br i1 %37, label %38, label %22, !dbg !724, !llvm.loop !725

38:                                               ; preds = %22
  %39 = icmp eq i32 %17, 0, !dbg !715
  br i1 %39, label %51, label %40, !dbg !715

40:                                               ; preds = %38, %12
  %41 = phi i32 [ 8, %12 ], [ %35, %38 ]
  %42 = icmp ne i32 %17, 0, !dbg !727
  tail call void @llvm.assume(i1 %42), !dbg !727
  br label %43, !dbg !727

43:                                               ; preds = %43, %40
  %44 = phi i32 [ %48, %43 ], [ %41, %40 ]
  %45 = phi i32 [ %49, %43 ], [ 0, %40 ]
    #dbg_value(i32 %44, !702, !DIExpression(), !703)
  %46 = getelementptr %struct.UbSaveRank, ptr addrspace(271) %5, i32 %44, !dbg !716
  %47 = getelementptr i8, ptr addrspace(271) %46, i32 12, !dbg !716
  %p32fix.13 = addrspacecast ptr addrspace(271) %47 to ptr
  %p32fix.14 = addrspacecast ptr addrspace(271) %46 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(12) %p32fix.13, ptr noundef align 4 dereferenceable(12) %p32fix.14, i64 12, i1 false), !dbg !728
  %48 = add nsw i32 %44, -1, !dbg !729
    #dbg_value(i32 %48, !702, !DIExpression(), !703)
  %49 = add i32 %45, 1, !dbg !730
  %50 = icmp eq i32 %49, %17, !dbg !730
  br i1 %50, label %51, label %43, !dbg !730, !llvm.loop !731

51:                                               ; preds = %38, %43, %9
  %52 = phi ptr addrspace(271) [ %11, %9 ], [ %15, %43 ], [ %15, %38 ]
  %53 = phi ptr addrspace(271) [ %10, %9 ], [ %14, %43 ], [ %14, %38 ]
  store i32 %0, ptr addrspace(271) %52, align 4, !dbg !732
  store i32 %1, ptr addrspace(271) %53, align 4, !dbg !733
  %54 = icmp ne i32 %2, 0, !dbg !734
  %55 = zext i1 %54 to i8, !dbg !735
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 8, !dbg !736
  store i8 %55, ptr addrspace(271) %56, align 4, !dbg !737
  br label %101, !dbg !738

57:                                               ; preds = %3
    #dbg_value(i32 1, !701, !DIExpression(), !703)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 540, !dbg !712
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 544, !dbg !706
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !706
  %61 = icmp slt i32 %60, %0, !dbg !739
  br i1 %61, label %12, label %62, !dbg !740

62:                                               ; preds = %57
    #dbg_value(i32 2, !701, !DIExpression(), !703)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 552, !dbg !712
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 556, !dbg !706
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !706
  %66 = icmp slt i32 %65, %0, !dbg !741
  br i1 %66, label %12, label %67, !dbg !742

67:                                               ; preds = %62
    #dbg_value(i32 3, !701, !DIExpression(), !703)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 564, !dbg !712
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 568, !dbg !706
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !706
  %71 = icmp slt i32 %70, %0, !dbg !743
  br i1 %71, label %12, label %72, !dbg !744

72:                                               ; preds = %67
    #dbg_value(i32 4, !701, !DIExpression(), !703)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 576, !dbg !712
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 580, !dbg !706
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !706
  %76 = icmp slt i32 %75, %0, !dbg !745
  br i1 %76, label %12, label %77, !dbg !746

77:                                               ; preds = %72
    #dbg_value(i32 5, !701, !DIExpression(), !703)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 588, !dbg !712
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 592, !dbg !706
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !706
  %81 = icmp slt i32 %80, %0, !dbg !747
  br i1 %81, label %12, label %82, !dbg !748

82:                                               ; preds = %77
    #dbg_value(i32 6, !701, !DIExpression(), !703)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 600, !dbg !712
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 604, !dbg !706
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !706
  %86 = icmp slt i32 %85, %0, !dbg !749
  br i1 %86, label %12, label %87, !dbg !750

87:                                               ; preds = %82
    #dbg_value(i32 7, !701, !DIExpression(), !703)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 612, !dbg !712
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 616, !dbg !706
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !706
  %91 = icmp slt i32 %90, %0, !dbg !751
  br i1 %91, label %12, label %92, !dbg !752

92:                                               ; preds = %87
    #dbg_value(i32 8, !701, !DIExpression(), !703)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 624, !dbg !712
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 628, !dbg !706
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !706
  %96 = icmp slt i32 %95, %0, !dbg !753
  br i1 %96, label %12, label %97, !dbg !754

97:                                               ; preds = %92
    #dbg_value(i32 9, !701, !DIExpression(), !703)
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 640, !dbg !706
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !706
  %100 = icmp slt i32 %99, %0, !dbg !755
  br i1 %100, label %9, label %101, !dbg !756

101:                                              ; preds = %97, %51
  ret void, !dbg !757
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @UbScore_SaveMissionBest(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #7 !dbg !758 {
    #dbg_value(i32 %0, !762, !DIExpression(), !766)
    #dbg_value(i32 %1, !763, !DIExpression(), !766)
    #dbg_value(ptr %2, !764, !DIExpression(), !766)
    #dbg_value(i32 0, !765, !DIExpression(), !766)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !767
  %5 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %4, i32 %0, !dbg !769
  %6 = getelementptr i8, ptr addrspace(271) %5, i32 660, !dbg !770
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !770
  %8 = icmp slt i32 %7, %1, !dbg !771
  br i1 %8, label %9, label %34, !dbg !772

9:                                                ; preds = %3
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !773
    #dbg_value(i32 1, !765, !DIExpression(), !766)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 676, !dbg !775
  %11 = load i32, ptr %10, align 4, !dbg !776
  %12 = trunc i32 %11 to i8, !dbg !777
  %13 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !778
  %14 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %13, i32 %0, !dbg !779
  %15 = getelementptr i8, ptr addrspace(271) %14, i32 653, !dbg !780
  store i8 %12, ptr addrspace(271) %15, align 1, !dbg !781
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 664, !dbg !782
  %17 = load i16, ptr %16, align 4, !dbg !783
  %18 = trunc i16 %17 to i8, !dbg !784
  %19 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !785
  %20 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %19, i32 %0, !dbg !786
  %21 = getelementptr i8, ptr addrspace(271) %20, i32 654, !dbg !787
  store i8 %18, ptr addrspace(271) %21, align 2, !dbg !788
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 666, !dbg !789
  %23 = load i16, ptr %22, align 2, !dbg !790
  %24 = trunc i16 %23 to i8, !dbg !791
  %25 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !792
  %26 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %25, i32 %0, !dbg !793
  %27 = getelementptr i8, ptr addrspace(271) %26, i32 655, !dbg !794
  store i8 %24, ptr addrspace(271) %27, align 1, !dbg !795
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 668, !dbg !796
  %29 = load i16, ptr %28, align 4, !dbg !797
  %30 = trunc i16 %29 to i8, !dbg !798
  %31 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !799
  %32 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %31, i32 %0, !dbg !800
  %33 = getelementptr i8, ptr addrspace(271) %32, i32 656, !dbg !801
  store i8 %30, ptr addrspace(271) %33, align 4, !dbg !802
  br label %34, !dbg !803

34:                                               ; preds = %9, %3
  %35 = phi i32 [ 1, %9 ], [ 0, %3 ], !dbg !766
    #dbg_value(i32 %35, !765, !DIExpression(), !766)
  ret i32 %35, !dbg !804
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @UbScore_SaveBestB(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #7 !dbg !805 {
    #dbg_value(i32 %0, !807, !DIExpression(), !811)
    #dbg_value(i32 %1, !808, !DIExpression(), !811)
    #dbg_value(ptr %2, !809, !DIExpression(), !811)
    #dbg_value(i32 0, !810, !DIExpression(), !811)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !812
  %5 = getelementptr %struct.UbSaveBestB, ptr addrspace(271) %4, i32 %0, !dbg !814
  %6 = getelementptr i8, ptr addrspace(271) %5, i32 1856, !dbg !815
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !815
  %8 = icmp slt i32 %7, %1, !dbg !816
  br i1 %8, label %9, label %39, !dbg !817

9:                                                ; preds = %3
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !818
    #dbg_value(i32 1, !810, !DIExpression(), !811)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 676, !dbg !820
  %11 = load i32, ptr %10, align 4, !dbg !821
  %12 = trunc i32 %11 to i8, !dbg !822
  %13 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !823
  %14 = getelementptr %struct.UbSaveBestB, ptr addrspace(271) %13, i32 %0, !dbg !824
  %15 = getelementptr i8, ptr addrspace(271) %14, i32 1860, !dbg !825
  store i8 %12, ptr addrspace(271) %15, align 4, !dbg !826
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 664, !dbg !827
  %17 = load i16, ptr %16, align 4, !dbg !828
  %18 = trunc i16 %17 to i8, !dbg !829
  %19 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !830
  %20 = getelementptr %struct.UbSaveBestB, ptr addrspace(271) %19, i32 %0, !dbg !831
  %21 = getelementptr i8, ptr addrspace(271) %20, i32 1861, !dbg !832
  store i8 %18, ptr addrspace(271) %21, align 1, !dbg !833
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 666, !dbg !834
  %23 = load i16, ptr %22, align 2, !dbg !835
  %24 = trunc i16 %23 to i8, !dbg !836
  %25 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !837
  %26 = getelementptr %struct.UbSaveBestB, ptr addrspace(271) %25, i32 %0, !dbg !838
  %27 = getelementptr i8, ptr addrspace(271) %26, i32 1862, !dbg !839
  store i8 %24, ptr addrspace(271) %27, align 2, !dbg !840
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 668, !dbg !841
  %29 = load i16, ptr %28, align 4, !dbg !842
  %30 = trunc i16 %29 to i8, !dbg !843
  %31 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !844
  %32 = getelementptr %struct.UbSaveBestB, ptr addrspace(271) %31, i32 %0, !dbg !845
  %33 = getelementptr i8, ptr addrspace(271) %32, i32 1863, !dbg !846
  store i8 %30, ptr addrspace(271) %33, align 1, !dbg !847
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !848
  %35 = load i32, ptr %34, align 4, !dbg !849
  %36 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !850
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 1852, !dbg !851
  %38 = getelementptr inbounds %struct.UbSaveBestB, ptr addrspace(271) %37, i32 %0, !dbg !852
  store i32 %35, ptr addrspace(271) %38, align 4, !dbg !853
  br label %39, !dbg !854

39:                                               ; preds = %9, %3
  %40 = phi i32 [ 1, %9 ], [ 0, %3 ], !dbg !811
    #dbg_value(i32 %40, !810, !DIExpression(), !811)
  ret i32 %40, !dbg !855
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @UbScore_SaveBestC(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #7 !dbg !856 {
    #dbg_value(i32 %0, !858, !DIExpression(), !862)
    #dbg_value(i32 %1, !859, !DIExpression(), !862)
    #dbg_value(ptr %2, !860, !DIExpression(), !862)
    #dbg_value(i32 0, !861, !DIExpression(), !862)
  %4 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !863
  %5 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %4, i32 %0, !dbg !865
  %6 = getelementptr i8, ptr addrspace(271) %5, i32 1928, !dbg !866
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !866
  %8 = icmp slt i32 %7, %1, !dbg !867
  br i1 %8, label %9, label %34, !dbg !868

9:                                                ; preds = %3
  store i32 %1, ptr addrspace(271) %6, align 4, !dbg !869
    #dbg_value(i32 1, !861, !DIExpression(), !862)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 676, !dbg !871
  %11 = load i32, ptr %10, align 4, !dbg !872
  %12 = trunc i32 %11 to i8, !dbg !873
  %13 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !874
  %14 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %13, i32 %0, !dbg !875
  %15 = getelementptr i8, ptr addrspace(271) %14, i32 1921, !dbg !876
  store i8 %12, ptr addrspace(271) %15, align 1, !dbg !877
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 664, !dbg !878
  %17 = load i16, ptr %16, align 4, !dbg !879
  %18 = trunc i16 %17 to i8, !dbg !880
  %19 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !881
  %20 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %19, i32 %0, !dbg !882
  %21 = getelementptr i8, ptr addrspace(271) %20, i32 1922, !dbg !883
  store i8 %18, ptr addrspace(271) %21, align 2, !dbg !884
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 666, !dbg !885
  %23 = load i16, ptr %22, align 2, !dbg !886
  %24 = trunc i16 %23 to i8, !dbg !887
  %25 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !888
  %26 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %25, i32 %0, !dbg !889
  %27 = getelementptr i8, ptr addrspace(271) %26, i32 1923, !dbg !890
  store i8 %24, ptr addrspace(271) %27, align 1, !dbg !891
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 668, !dbg !892
  %29 = load i16, ptr %28, align 4, !dbg !893
  %30 = trunc i16 %29 to i8, !dbg !894
  %31 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !895
  %32 = getelementptr %struct.UbSaveBest, ptr addrspace(271) %31, i32 %0, !dbg !896
  %33 = getelementptr i8, ptr addrspace(271) %32, i32 1924, !dbg !897
  store i8 %30, ptr addrspace(271) %33, align 4, !dbg !898
  br label %34, !dbg !899

34:                                               ; preds = %9, %3
  %35 = phi i32 [ 1, %9 ], [ 0, %3 ], !dbg !862
    #dbg_value(i32 %35, !861, !DIExpression(), !862)
  ret i32 %35, !dbg !900
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local i32 @UbScore_GetRewardItem(i32 noundef %0) local_unnamed_addr #8 !dbg !901 {
    #dbg_value(i32 %0, !905, !DIExpression(), !906)
  %2 = sext i32 %0 to i64, !dbg !907
  %3 = getelementptr inbounds i32, ptr @gUbRewardItems, i64 %2, !dbg !907
  %4 = load i32, ptr %3, align 4, !dbg !908
  ret i32 %4, !dbg !909
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!133, !134, !135, !136, !137, !138, !139}
!llvm.ident = !{!140}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gUbRewardItems", scope: !2, file: !96, line: 17, type: !130, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !93, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_p_d.c", directory: "/src")
!4 = !{!5, !8, !13, !33}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DISubroutineType(types: !7)
!7 = !{!8, !11, !8}
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !9, line: 17, baseType: !10)
!9 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !9, line: 18, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "PProgress", file: !15, line: 127, baseType: !16)
!15 = !DIFile(filename: "include/menu/menu_p.h", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PProgress", file: !15, line: 119, size: 12832, elements: !17)
!17 = !{!18, !24, !25, !26, !30, !31, !32}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !16, file: !15, line: 120, baseType: !19, size: 160)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 160, elements: !22)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !9, line: 14, baseType: !21)
!21 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 20)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !16, file: !15, line: 121, baseType: !8, size: 32, offset: 160)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !16, file: !15, line: 122, baseType: !8, size: 32, offset: 192)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !16, file: !15, line: 123, baseType: !27, size: 12512, offset: 224)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 12512, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 1564)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "ubCursor", scope: !16, file: !15, line: 124, baseType: !8, size: 32, offset: 12736)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "misRank", scope: !16, file: !15, line: 125, baseType: !8, size: 32, offset: 12768)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "misRow", scope: !16, file: !15, line: 126, baseType: !8, size: 32, offset: 12800)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 32)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbSave", file: !15, line: 229, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbSave", file: !15, line: 226, size: 20544, elements: !36)
!36 = !{!37, !41}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !35, file: !15, line: 227, baseType: !38, size: 64)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 2)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !35, file: !15, line: 228, baseType: !42, size: 20480, offset: 64)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbSaveBody", file: !15, line: 224, baseType: !43)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbSaveBody", file: !15, line: 214, size: 20480, elements: !44)
!44 = !{!45, !49, !50, !51, !61, !62, !75, !88, !89}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !43, file: !15, line: 215, baseType: !46, size: 4096)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 4096, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 512)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "ubFlags", scope: !43, file: !15, line: 216, baseType: !8, size: 32, offset: 4096)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !43, file: !15, line: 217, baseType: !8, size: 32, offset: 4128)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !43, file: !15, line: 218, baseType: !52, size: 960, offset: 4160)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !53, size: 960, elements: !59)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbSaveRank", file: !15, line: 190, baseType: !54)
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbSaveRank", file: !15, line: 186, size: 96, elements: !55)
!55 = !{!56, !57, !58}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !54, file: !15, line: 187, baseType: !8, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !54, file: !15, line: 188, baseType: !8, size: 32, offset: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !54, file: !15, line: 189, baseType: !20, size: 8, offset: 64)
!59 = !{!60}
!60 = !DISubrange(count: 10)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk288", scope: !43, file: !15, line: 219, baseType: !8, size: 32, offset: 5120)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "mission", scope: !43, file: !15, line: 220, baseType: !63, size: 9600, offset: 5152)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 9600, elements: !73)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbSaveBest", file: !15, line: 202, baseType: !65)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbSaveBest", file: !15, line: 195, size: 96, elements: !66)
!66 = !{!67, !68, !69, !70, !71, !72}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !65, file: !15, line: 196, baseType: !20, size: 8)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !65, file: !15, line: 197, baseType: !20, size: 8, offset: 8)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !65, file: !15, line: 198, baseType: !20, size: 8, offset: 16)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !65, file: !15, line: 199, baseType: !20, size: 8, offset: 24)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !65, file: !15, line: 200, baseType: !20, size: 8, offset: 32)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !65, file: !15, line: 201, baseType: !8, size: 32, offset: 64)
!73 = !{!74}
!74 = !DISubrange(count: 100)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "bestB", scope: !43, file: !15, line: 221, baseType: !76, size: 480, offset: 14752)
!76 = !DICompositeType(tag: DW_TAG_array_type, baseType: !77, size: 480, elements: !86)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbSaveBestB", file: !15, line: 212, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbSaveBestB", file: !15, line: 205, size: 96, elements: !79)
!79 = !{!80, !81, !82, !83, !84, !85}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !78, file: !15, line: 206, baseType: !8, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !78, file: !15, line: 207, baseType: !8, size: 32, offset: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !78, file: !15, line: 208, baseType: !20, size: 8, offset: 64)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !78, file: !15, line: 209, baseType: !20, size: 8, offset: 72)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !78, file: !15, line: 210, baseType: !20, size: 8, offset: 80)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !78, file: !15, line: 211, baseType: !20, size: 8, offset: 88)
!86 = !{!87}
!87 = !DISubrange(count: 5)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "unk778", scope: !43, file: !15, line: 222, baseType: !38, size: 64, offset: 15232)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "bestC", scope: !43, file: !15, line: 223, baseType: !90, size: 5184, offset: 15296)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !64, size: 5184, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 54)
!93 = !{!0, !94, !99, !105, !110, !115, !120, !125}
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(name: "gUbScoreTimeSteps", scope: !2, file: !96, line: 20, type: !97, isLocal: false, isDefinition: true)
!96 = !DIFile(filename: "src/menu/menu_p_d.c", directory: "/src")
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 3200, elements: !73)
!98 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !96, line: 213, type: !101, isLocal: true, isDefinition: true)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 176, elements: !103)
!102 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!103 = !{!104}
!104 = !DISubrange(count: 22)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !96, line: 214, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 168, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 21)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !96, line: 219, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 96, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 12)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !96, line: 222, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 88, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 11)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !96, line: 226, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 104, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 13)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !96, line: 229, type: !127, isLocal: true, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 64, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 8)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 192, elements: !131)
!131 = !{!132}
!132 = !DISubrange(count: 6)
!133 = !{i32 7, !"Dwarf Version", i32 4}
!134 = !{i32 2, !"Debug Info Version", i32 3}
!135 = !{i32 1, !"wchar_size", i32 2}
!136 = !{i32 8, !"PIC Level", i32 2}
!137 = !{i32 7, !"uwtable", i32 2}
!138 = !{i32 1, !"MaxTLSAlign", i32 65536}
!139 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!140 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!141 = distinct !DISubprogram(name: "UbScore_Fill", scope: !96, file: !96, line: 34, type: !142, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !187, keyInstructions: true)
!142 = !DISubroutineType(types: !143)
!143 = !{!8, !8, !144, !186}
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !145, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbScore", file: !15, line: 156, baseType: !146)
!146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbScore", file: !15, line: 144, size: 5440, elements: !147)
!147 = !{!148, !149, !150, !151, !152, !162, !166, !170, !171, !172, !185}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "total", scope: !146, file: !15, line: 145, baseType: !8, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "saved", scope: !146, file: !15, line: 146, baseType: !8, size: 32, offset: 32)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !146, file: !15, line: 147, baseType: !8, size: 32, offset: 64)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !146, file: !15, line: 148, baseType: !8, size: 32, offset: 96)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !146, file: !15, line: 149, baseType: !153, size: 384, offset: 128)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !154, size: 384, elements: !160)
!154 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbScoreLine", file: !15, line: 138, baseType: !155)
!155 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbScoreLine", file: !15, line: 134, size: 96, elements: !156)
!156 = !{!157, !158, !159}
!157 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !155, file: !15, line: 135, baseType: !8, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "remain", scope: !155, file: !15, line: 136, baseType: !8, size: 32, offset: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !155, file: !15, line: 137, baseType: !8, size: 32, offset: 64)
!160 = !{!161}
!161 = !DISubrange(count: 4)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !146, file: !15, line: 150, baseType: !163, size: 4608, offset: 512)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !154, size: 4608, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 48)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "shown", scope: !146, file: !15, line: 151, baseType: !167, size: 96, offset: 5120)
!167 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !168)
!168 = !{!169}
!169 = !DISubrange(count: 3)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "lineCount", scope: !146, file: !15, line: 152, baseType: !8, size: 32, offset: 5216)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "bonusCount", scope: !146, file: !15, line: 153, baseType: !8, size: 32, offset: 5248)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !146, file: !15, line: 154, baseType: !173, size: 128, offset: 5280)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "PClock", file: !15, line: 59, baseType: !174)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PClock", file: !15, line: 51, size: 128, elements: !175)
!175 = !{!176, !177, !180, !181, !182, !183, !184}
!176 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !174, file: !15, line: 52, baseType: !11, size: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !174, file: !15, line: 53, baseType: !178, size: 16, offset: 32)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !9, line: 15, baseType: !179)
!179 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !174, file: !15, line: 54, baseType: !178, size: 16, offset: 48)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !174, file: !15, line: 55, baseType: !178, size: 16, offset: 64)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !174, file: !15, line: 56, baseType: !178, size: 16, offset: 80)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !174, file: !15, line: 57, baseType: !178, size: 16, offset: 96)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !174, file: !15, line: 58, baseType: !178, size: 16, offset: 112)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !146, file: !15, line: 155, baseType: !8, size: 32, offset: 5408)
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!187 = !{!188, !189, !190, !191, !192, !213, !214, !215, !216}
!188 = !DILocalVariable(name: "kind", arg: 1, scope: !141, file: !96, line: 34, type: !8)
!189 = !DILocalVariable(name: "score", arg: 2, scope: !141, file: !96, line: 34, type: !144)
!190 = !DILocalVariable(name: "pages", arg: 3, scope: !141, file: !96, line: 34, type: !186)
!191 = !DILocalVariable(name: "outcome", scope: !141, file: !96, line: 35, type: !8)
!192 = !DILocalVariable(name: "result", scope: !141, file: !96, line: 36, type: !193)
!193 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !194, size: 32)
!194 = !DIDerivedType(tag: DW_TAG_typedef, name: "PBattleResult", file: !15, line: 73, baseType: !195)
!195 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PBattleResult", file: !15, line: 61, size: 576, elements: !196)
!196 = !{!197, !198, !199, !200, !201, !204, !205, !206, !207, !211, !212}
!197 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !195, file: !15, line: 62, baseType: !8, size: 32)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !195, file: !15, line: 63, baseType: !8, size: 32, offset: 32)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "aborted", scope: !195, file: !15, line: 64, baseType: !8, size: 32, offset: 64)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !195, file: !15, line: 65, baseType: !8, size: 32, offset: 96)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !195, file: !15, line: 66, baseType: !202, size: 64, offset: 128)
!202 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !9, line: 20, baseType: !203)
!203 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !195, file: !15, line: 67, baseType: !8, size: 32, offset: 192)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !195, file: !15, line: 68, baseType: !38, size: 64, offset: 224)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !195, file: !15, line: 69, baseType: !38, size: 64, offset: 288)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !195, file: !15, line: 70, baseType: !208, size: 64, offset: 352)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !209, size: 64, elements: !39)
!209 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !9, line: 21, baseType: !210)
!210 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !195, file: !15, line: 71, baseType: !173, size: 128, offset: 416)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !195, file: !15, line: 72, baseType: !8, size: 32, offset: 544)
!213 = !DILocalVariable(name: "i", scope: !141, file: !96, line: 37, type: !8)
!214 = !DILocalVariable(name: "n", scope: !141, file: !96, line: 38, type: !8)
!215 = !DILocalVariable(name: "q", scope: !141, file: !96, line: 39, type: !8)
!216 = !DILocalVariable(name: "m", scope: !141, file: !96, line: 40, type: !8)
!217 = !DILocation(line: 0, scope: !141)
!218 = !DILocation(line: 36, column: 45, scope: !141, atomGroup: 2, atomRank: 3)
!219 = !DILocation(line: 36, column: 45, scope: !141, atomGroup: 2, atomRank: 2)
!220 = !DILocation(line: 42, column: 17, scope: !221)
!221 = distinct !DILexicalBlock(scope: !141, file: !96, line: 42, column: 9)
!222 = !DILocation(line: 42, column: 25, scope: !221, atomGroup: 3, atomRank: 2)
!223 = !DILocation(line: 42, column: 25, scope: !221, atomGroup: 3, atomRank: 1)
!224 = !DILocation(line: 49, column: 5, scope: !141)
!225 = !DILocation(line: 50, column: 12, scope: !141, atomGroup: 7, atomRank: 1)
!226 = !DILocation(line: 51, column: 17, scope: !227, atomGroup: 8, atomRank: 1)
!227 = distinct !DILexicalBlock(scope: !141, file: !96, line: 51, column: 9)
!228 = !DILocation(line: 43, column: 21, scope: !229)
!229 = distinct !DILexicalBlock(scope: !230, file: !96, line: 43, column: 13)
!230 = distinct !DILexicalBlock(scope: !221, file: !96, line: 42, column: 31)
!231 = !DILocation(line: 43, column: 28, scope: !229)
!232 = !DILocation(line: 50, column: 12, scope: !141, atomGroup: 43, atomRank: 1)
!233 = !DILocation(line: 52, column: 30, scope: !234)
!234 = distinct !DILexicalBlock(scope: !235, file: !96, line: 52, column: 13)
!235 = distinct !DILexicalBlock(scope: !227, file: !96, line: 51, column: 23)
!236 = !DILocation(line: 52, column: 22, scope: !234)
!237 = !DILocation(line: 52, column: 20, scope: !234, atomGroup: 9, atomRank: 2)
!238 = !DILocation(line: 52, column: 40, scope: !234, atomGroup: 9, atomRank: 1)
!239 = !DILocation(line: 0, scope: !234)
!240 = !DILocation(line: 57, column: 40, scope: !235)
!241 = !DILocation(line: 57, column: 32, scope: !235, atomGroup: 13, atomRank: 2)
!242 = !DILocation(line: 57, column: 9, scope: !235)
!243 = !DILocation(line: 57, column: 30, scope: !235, atomGroup: 13, atomRank: 1)
!244 = !DILocation(line: 58, column: 40, scope: !235)
!245 = !DILocation(line: 58, column: 32, scope: !235, atomGroup: 14, atomRank: 2)
!246 = !DILocation(line: 58, column: 9, scope: !235)
!247 = !DILocation(line: 58, column: 30, scope: !235, atomGroup: 14, atomRank: 1)
!248 = !DILocation(line: 59, column: 18, scope: !249, atomGroup: 15, atomRank: 2)
!249 = distinct !DILexicalBlock(scope: !235, file: !96, line: 59, column: 13)
!250 = !DILocation(line: 59, column: 18, scope: !249, atomGroup: 15, atomRank: 1)
!251 = !DILocation(line: 60, column: 44, scope: !252)
!252 = distinct !DILexicalBlock(scope: !249, file: !96, line: 59, column: 24)
!253 = !DILocation(line: 60, column: 44, scope: !252, atomGroup: 16, atomRank: 2)
!254 = !DILocation(line: 62, column: 9, scope: !252)
!255 = !DILocation(line: 0, scope: !249)
!256 = !DILocation(line: 66, column: 34, scope: !257, atomGroup: 20, atomRank: 2)
!257 = distinct !DILexicalBlock(scope: !235, file: !96, line: 66, column: 13)
!258 = !DILocation(line: 66, column: 34, scope: !257, atomGroup: 20, atomRank: 1)
!259 = !DILocation(line: 67, column: 34, scope: !260, atomGroup: 21, atomRank: 1)
!260 = distinct !DILexicalBlock(scope: !257, file: !96, line: 66, column: 41)
!261 = !DILocation(line: 68, column: 9, scope: !260)
!262 = !DILocation(line: 69, column: 34, scope: !263, atomGroup: 22, atomRank: 2)
!263 = distinct !DILexicalBlock(scope: !235, file: !96, line: 69, column: 13)
!264 = !DILocation(line: 69, column: 34, scope: !263, atomGroup: 22, atomRank: 1)
!265 = !DILocation(line: 70, column: 34, scope: !266, atomGroup: 23, atomRank: 1)
!266 = distinct !DILexicalBlock(scope: !263, file: !96, line: 69, column: 43)
!267 = !DILocation(line: 71, column: 9, scope: !266)
!268 = !DILocation(line: 72, column: 9, scope: !235, atomGroup: 45, atomRank: 1)
!269 = !DILocation(line: 73, column: 26, scope: !270)
!270 = distinct !DILexicalBlock(scope: !271, file: !96, line: 73, column: 17)
!271 = distinct !DILexicalBlock(scope: !272, file: !96, line: 72, column: 34)
!272 = distinct !DILexicalBlock(scope: !235, file: !96, line: 72, column: 9)
!273 = !DILocation(line: 73, column: 45, scope: !270, atomGroup: 27, atomRank: 2)
!274 = !DILocation(line: 73, column: 45, scope: !270, atomGroup: 27, atomRank: 1)
!275 = !DILocation(line: 74, column: 47, scope: !276)
!276 = distinct !DILexicalBlock(scope: !270, file: !96, line: 73, column: 50)
!277 = !DILocation(line: 74, column: 47, scope: !276, atomGroup: 29, atomRank: 2)
!278 = !DILocation(line: 74, column: 47, scope: !276, atomGroup: 29, atomRank: 1)
!279 = !DILocation(line: 74, column: 17, scope: !276)
!280 = !DILocation(line: 74, column: 57, scope: !276, atomGroup: 28, atomRank: 1)
!281 = !DILocation(line: 75, column: 13, scope: !276)
!282 = !DILocation(line: 73, column: 45, scope: !270, atomGroup: 158, atomRank: 2)
!283 = !DILocation(line: 73, column: 45, scope: !270, atomGroup: 158, atomRank: 1)
!284 = !DILocation(line: 74, column: 47, scope: !276, atomGroup: 159, atomRank: 2)
!285 = !DILocation(line: 74, column: 47, scope: !276, atomGroup: 159, atomRank: 1)
!286 = !DILocation(line: 74, column: 57, scope: !276, atomGroup: 160, atomRank: 1)
!287 = !DILocation(line: 72, column: 30, scope: !272, atomGroup: 161, atomRank: 2)
!288 = !DILocation(line: 72, column: 23, scope: !272, atomGroup: 162, atomRank: 1)
!289 = !DILocation(line: 72, column: 9, scope: !235, atomGroup: 163, atomRank: 1)
!290 = distinct !{!290, !291, !292}
!291 = !DILocation(line: 72, column: 9, scope: !235)
!292 = !DILocation(line: 76, column: 9, scope: !235)
!293 = !DILocation(line: 79, column: 20, scope: !235)
!294 = !DILocation(line: 79, column: 31, scope: !235, atomGroup: 34, atomRank: 2)
!295 = !DILocation(line: 80, column: 31, scope: !296)
!296 = distinct !DILexicalBlock(scope: !235, file: !96, line: 80, column: 13)
!297 = !DILocation(line: 80, column: 31, scope: !296, atomGroup: 35, atomRank: 2)
!298 = !DILocation(line: 80, column: 31, scope: !296, atomGroup: 35, atomRank: 1)
!299 = !DILocation(line: 83, column: 16, scope: !235, atomGroup: 37, atomRank: 1)
!300 = !DILocation(line: 84, column: 16, scope: !235)
!301 = !DILocation(line: 84, column: 32, scope: !235)
!302 = !DILocation(line: 84, column: 32, scope: !235, atomGroup: 38, atomRank: 1)
!303 = !DILocation(line: 85, column: 26, scope: !304)
!304 = distinct !DILexicalBlock(scope: !235, file: !96, line: 85, column: 13)
!305 = !DILocation(line: 85, column: 32, scope: !304, atomGroup: 39, atomRank: 2)
!306 = !DILocation(line: 85, column: 32, scope: !304, atomGroup: 39, atomRank: 1)
!307 = !DILocation(line: 86, column: 32, scope: !308, atomGroup: 40, atomRank: 1)
!308 = distinct !DILexicalBlock(scope: !304, file: !96, line: 85, column: 40)
!309 = !DILocation(line: 87, column: 9, scope: !308)
!310 = !DILocation(line: 89, column: 5, scope: !141, atomGroup: 42, atomRank: 1)
!311 = !DISubprogram(name: "BattleResult_GetPtr", scope: !15, file: !15, line: 75, type: !312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!312 = !DISubroutineType(types: !313)
!313 = !{!314}
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !194, size: 64)
!315 = !DISubprogram(name: "memset", scope: !316, file: !316, line: 88, type: !317, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!316 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!317 = !DISubroutineType(types: !318)
!318 = !{!319, !319, !8, !11}
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!320 = distinct !DISubprogram(name: "UbScore_CalcPoints", scope: !96, file: !96, line: 93, type: !321, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !331, keyInstructions: true)
!321 = !DISubroutineType(types: !322)
!322 = !{null, !323, !144}
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !324, size: 64)
!324 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbScorePrice", file: !15, line: 163, baseType: !325)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbScorePrice", file: !15, line: 159, size: 192, elements: !326)
!326 = !{!327, !329, !330}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !325, file: !15, line: 160, baseType: !328, size: 128)
!328 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !160)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !325, file: !15, line: 161, baseType: !8, size: 32, offset: 128)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !325, file: !15, line: 162, baseType: !8, size: 32, offset: 160)
!331 = !{!332, !333, !334, !335}
!332 = !DILocalVariable(name: "price", arg: 1, scope: !320, file: !96, line: 93, type: !323)
!333 = !DILocalVariable(name: "score", arg: 2, scope: !320, file: !96, line: 93, type: !144)
!334 = !DILocalVariable(name: "i", scope: !320, file: !96, line: 94, type: !8)
!335 = !DILocalVariable(name: "j", scope: !320, file: !96, line: 95, type: !8)
!336 = !DILocation(line: 0, scope: !320)
!337 = !DILocation(line: 99, column: 58, scope: !338)
!338 = distinct !DILexicalBlock(scope: !339, file: !96, line: 98, column: 21)
!339 = distinct !DILexicalBlock(scope: !340, file: !96, line: 98, column: 13)
!340 = distinct !DILexicalBlock(scope: !341, file: !96, line: 97, column: 29)
!341 = distinct !DILexicalBlock(scope: !320, file: !96, line: 97, column: 5)
!342 = !DILocation(line: 99, column: 37, scope: !338)
!343 = !DILocation(line: 99, column: 37, scope: !338, atomGroup: 5, atomRank: 2)
!344 = !DILocation(line: 99, column: 28, scope: !338)
!345 = !DILocation(line: 99, column: 35, scope: !338, atomGroup: 5, atomRank: 1)
!346 = !DILocation(line: 112, column: 24, scope: !340)
!347 = !DILocation(line: 112, column: 31, scope: !340, atomGroup: 16, atomRank: 1)
!348 = !DILocation(line: 99, column: 43, scope: !338)
!349 = !DILocation(line: 99, column: 37, scope: !338, atomGroup: 53, atomRank: 2)
!350 = !DILocation(line: 99, column: 35, scope: !338, atomGroup: 53, atomRank: 1)
!351 = !DILocation(line: 112, column: 31, scope: !340, atomGroup: 61, atomRank: 1)
!352 = !DILocation(line: 101, column: 13, scope: !353, atomGroup: 67, atomRank: 1)
!353 = distinct !DILexicalBlock(scope: !339, file: !96, line: 100, column: 16)
!354 = !DILocation(line: 114, column: 5, scope: !320, atomGroup: 51, atomRank: 1)
!355 = !DILocation(line: 102, column: 23, scope: !356)
!356 = distinct !DILexicalBlock(scope: !357, file: !96, line: 102, column: 21)
!357 = distinct !DILexicalBlock(scope: !358, file: !96, line: 101, column: 39)
!358 = distinct !DILexicalBlock(scope: !353, file: !96, line: 101, column: 13)
!359 = !DILocation(line: 102, column: 44, scope: !356, atomGroup: 68, atomRank: 2)
!360 = !DILocation(line: 102, column: 21, scope: !356, atomGroup: 68, atomRank: 1)
!361 = !DILocation(line: 103, column: 45, scope: !362)
!362 = distinct !DILexicalBlock(scope: !356, file: !96, line: 102, column: 69)
!363 = !DILocation(line: 103, column: 45, scope: !362, atomGroup: 69, atomRank: 2)
!364 = !DILocation(line: 103, column: 43, scope: !362, atomGroup: 69, atomRank: 1)
!365 = !DILocation(line: 104, column: 21, scope: !362, atomGroup: 70, atomRank: 1)
!366 = !DILocation(line: 101, column: 35, scope: !358, atomGroup: 71, atomRank: 2)
!367 = !DILocation(line: 102, column: 44, scope: !356, atomGroup: 164, atomRank: 2)
!368 = !DILocation(line: 102, column: 21, scope: !356, atomGroup: 164, atomRank: 1)
!369 = !DILocation(line: 101, column: 35, scope: !358, atomGroup: 165, atomRank: 2)
!370 = !DILocation(line: 102, column: 44, scope: !356, atomGroup: 168, atomRank: 2)
!371 = !DILocation(line: 102, column: 21, scope: !356, atomGroup: 168, atomRank: 1)
!372 = !DILocation(line: 101, column: 35, scope: !358, atomGroup: 169, atomRank: 2)
!373 = !DILocation(line: 102, column: 44, scope: !356, atomGroup: 172, atomRank: 2)
!374 = !DILocation(line: 102, column: 21, scope: !356, atomGroup: 172, atomRank: 1)
!375 = !DILocation(line: 101, column: 35, scope: !358, atomGroup: 173, atomRank: 2)
!376 = !DILocation(line: 102, column: 44, scope: !356, atomGroup: 176, atomRank: 2)
!377 = !DILocation(line: 102, column: 21, scope: !356, atomGroup: 176, atomRank: 1)
!378 = !DILocation(line: 101, column: 35, scope: !358, atomGroup: 177, atomRank: 2)
!379 = !DILocation(line: 101, column: 27, scope: !358, atomGroup: 178, atomRank: 1)
!380 = !DILocation(line: 101, column: 13, scope: !353, atomGroup: 179, atomRank: 1)
!381 = distinct !{!381, !382, !383}
!382 = !DILocation(line: 101, column: 13, scope: !353)
!383 = !DILocation(line: 110, column: 13, scope: !353)
!384 = !DILocation(line: 112, column: 48, scope: !340, atomGroup: 74, atomRank: 2)
!385 = !DILocation(line: 112, column: 33, scope: !340)
!386 = !DILocation(line: 112, column: 31, scope: !340, atomGroup: 74, atomRank: 1)
!387 = !DILocation(line: 99, column: 37, scope: !338, atomGroup: 79, atomRank: 2)
!388 = !DILocation(line: 99, column: 35, scope: !338, atomGroup: 79, atomRank: 1)
!389 = !DILocation(line: 112, column: 31, scope: !340, atomGroup: 87, atomRank: 1)
!390 = !DILocation(line: 114, column: 28, scope: !391)
!391 = distinct !DILexicalBlock(scope: !320, file: !96, line: 114, column: 5)
!392 = !DILocation(line: 114, column: 19, scope: !391, atomGroup: 50, atomRank: 1)
!393 = !DILocation(line: 115, column: 40, scope: !394)
!394 = distinct !DILexicalBlock(scope: !391, file: !96, line: 114, column: 45)
!395 = !DILocation(line: 115, column: 56, scope: !394)
!396 = !DILocation(line: 115, column: 34, scope: !394)
!397 = !DILocation(line: 115, column: 63, scope: !394)
!398 = !DILocation(line: 115, column: 63, scope: !394, atomGroup: 22, atomRank: 2)
!399 = !DILocation(line: 115, column: 25, scope: !394)
!400 = !DILocation(line: 115, column: 32, scope: !394, atomGroup: 22, atomRank: 1)
!401 = !DILocation(line: 116, column: 25, scope: !394)
!402 = !DILocation(line: 116, column: 32, scope: !394, atomGroup: 23, atomRank: 1)
!403 = !DILocation(line: 114, column: 41, scope: !391, atomGroup: 24, atomRank: 2)
!404 = !DILocation(line: 114, column: 19, scope: !391, atomGroup: 20, atomRank: 1)
!405 = !DILocation(line: 114, column: 5, scope: !320, atomGroup: 21, atomRank: 1)
!406 = distinct !{!406, !407, !408}
!407 = !DILocation(line: 114, column: 5, scope: !320)
!408 = !DILocation(line: 117, column: 5, scope: !320)
!409 = !DILocation(line: 118, column: 1, scope: !320, atomGroup: 26, atomRank: 1)
!410 = distinct !DISubprogram(name: "UbScore_CalcRank", scope: !96, file: !96, line: 121, type: !411, scopeLine: 121, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !413, keyInstructions: true)
!411 = !DISubroutineType(types: !412)
!412 = !{!8, !8, !144}
!413 = !{!414, !415, !416, !419, !420, !421}
!414 = !DILocalVariable(name: "kind", arg: 1, scope: !410, file: !96, line: 121, type: !8)
!415 = !DILocalVariable(name: "score", arg: 2, scope: !410, file: !96, line: 121, type: !144)
!416 = !DILocalVariable(name: "limit", scope: !410, file: !96, line: 122, type: !417)
!417 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !418)
!418 = !{!40, !161}
!419 = !DILocalVariable(name: "row", scope: !410, file: !96, line: 123, type: !8)
!420 = !DILocalVariable(name: "total", scope: !410, file: !96, line: 124, type: !8)
!421 = !DILocalVariable(name: "i", scope: !410, file: !96, line: 125, type: !8)
!422 = !DILocation(line: 0, scope: !410)
!423 = !DILocation(line: 127, column: 19, scope: !424, atomGroup: 2, atomRank: 1)
!424 = distinct !DILexicalBlock(scope: !410, file: !96, line: 127, column: 9)
!425 = !DILocation(line: 133, column: 12, scope: !410)
!426 = !DILocation(line: 133, column: 17, scope: !410, atomGroup: 7, atomRank: 1)
!427 = !DILocation(line: 134, column: 19, scope: !428, atomGroup: 91, atomRank: 1)
!428 = distinct !DILexicalBlock(scope: !410, file: !96, line: 134, column: 5)
!429 = !DILocation(line: 134, column: 5, scope: !410, atomGroup: 92, atomRank: 1)
!430 = !DILocation(line: 134, column: 19, scope: !428, atomGroup: 9, atomRank: 1)
!431 = !DILocation(line: 134, column: 5, scope: !410)
!432 = !DILocation(line: 134, column: 5, scope: !410, atomGroup: 10, atomRank: 1)
!433 = !DILocation(line: 135, column: 18, scope: !434)
!434 = distinct !DILexicalBlock(scope: !428, file: !96, line: 134, column: 44)
!435 = !DILocation(line: 135, column: 33, scope: !434)
!436 = !DILocation(line: 135, column: 15, scope: !434, atomGroup: 180, atomRank: 2)
!437 = !DILocation(line: 134, column: 40, scope: !428, atomGroup: 181, atomRank: 2)
!438 = !DILocation(line: 134, column: 5, scope: !410, atomGroup: 183, atomRank: 1)
!439 = distinct !{!439, !440}
!440 = !{!"llvm.loop.unroll.disable"}
!441 = !DILocation(line: 137, column: 19, scope: !442, atomGroup: 93, atomRank: 1)
!442 = distinct !DILexicalBlock(scope: !410, file: !96, line: 137, column: 5)
!443 = !DILocation(line: 137, column: 5, scope: !410, atomGroup: 94, atomRank: 1)
!444 = !DILocation(line: 137, column: 19, scope: !442, atomGroup: 15, atomRank: 1)
!445 = !DILocation(line: 137, column: 5, scope: !410)
!446 = !DILocation(line: 135, column: 15, scope: !434, atomGroup: 11, atomRank: 2)
!447 = !DILocation(line: 135, column: 15, scope: !434, atomGroup: 184, atomRank: 2)
!448 = !DILocation(line: 135, column: 15, scope: !434, atomGroup: 188, atomRank: 2)
!449 = !DILocation(line: 135, column: 15, scope: !434, atomGroup: 192, atomRank: 2)
!450 = !DILocation(line: 134, column: 40, scope: !428, atomGroup: 193, atomRank: 2)
!451 = !DILocation(line: 134, column: 5, scope: !410, atomGroup: 195, atomRank: 1)
!452 = distinct !{!452, !431, !453}
!453 = !DILocation(line: 136, column: 5, scope: !410)
!454 = !DILocation(line: 137, column: 5, scope: !410, atomGroup: 16, atomRank: 1)
!455 = !DILocation(line: 138, column: 18, scope: !456)
!456 = distinct !DILexicalBlock(scope: !442, file: !96, line: 137, column: 45)
!457 = !DILocation(line: 138, column: 34, scope: !456)
!458 = !DILocation(line: 138, column: 15, scope: !456, atomGroup: 196, atomRank: 2)
!459 = !DILocation(line: 137, column: 41, scope: !442, atomGroup: 197, atomRank: 2)
!460 = !DILocation(line: 137, column: 5, scope: !410, atomGroup: 199, atomRank: 1)
!461 = distinct !{!461, !440}
!462 = !DILocation(line: 141, column: 15, scope: !463)
!463 = distinct !DILexicalBlock(scope: !464, file: !96, line: 141, column: 13)
!464 = distinct !DILexicalBlock(scope: !465, file: !96, line: 140, column: 29)
!465 = distinct !DILexicalBlock(scope: !410, file: !96, line: 140, column: 5)
!466 = !DILocation(line: 141, column: 29, scope: !463, atomGroup: 23, atomRank: 2)
!467 = !DILocation(line: 141, column: 13, scope: !463, atomGroup: 23, atomRank: 1)
!468 = !DILocation(line: 138, column: 15, scope: !456, atomGroup: 17, atomRank: 2)
!469 = !DILocation(line: 138, column: 15, scope: !456, atomGroup: 200, atomRank: 2)
!470 = !DILocation(line: 138, column: 15, scope: !456, atomGroup: 204, atomRank: 2)
!471 = !DILocation(line: 138, column: 15, scope: !456, atomGroup: 208, atomRank: 2)
!472 = !DILocation(line: 137, column: 41, scope: !442, atomGroup: 209, atomRank: 2)
!473 = !DILocation(line: 137, column: 5, scope: !410, atomGroup: 211, atomRank: 1)
!474 = distinct !{!474, !445, !475}
!475 = !DILocation(line: 139, column: 5, scope: !410)
!476 = !DILocation(line: 142, column: 25, scope: !477, atomGroup: 24, atomRank: 1)
!477 = distinct !DILexicalBlock(scope: !463, file: !96, line: 141, column: 39)
!478 = !DILocation(line: 143, column: 13, scope: !477, atomGroup: 25, atomRank: 1)
!479 = !DILocation(line: 141, column: 29, scope: !463, atomGroup: 97, atomRank: 2)
!480 = !DILocation(line: 141, column: 13, scope: !463, atomGroup: 97, atomRank: 1)
!481 = !DILocation(line: 141, column: 29, scope: !463, atomGroup: 101, atomRank: 2)
!482 = !DILocation(line: 141, column: 13, scope: !463, atomGroup: 101, atomRank: 1)
!483 = !DILocation(line: 141, column: 29, scope: !463, atomGroup: 105, atomRank: 2)
!484 = !DILocation(line: 141, column: 13, scope: !463, atomGroup: 105, atomRank: 1)
!485 = !DILocation(line: 146, column: 5, scope: !410, atomGroup: 29, atomRank: 1)
!486 = distinct !DISubprogram(name: "UbScore_Transfer", scope: !96, file: !96, line: 153, type: !487, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !489, keyInstructions: true)
!487 = !DISubroutineType(types: !488)
!488 = !{!8, !186, !186, !8, !209}
!489 = !{!490, !491, !492, !493}
!490 = !DILocalVariable(name: "from", arg: 1, scope: !486, file: !96, line: 153, type: !186)
!491 = !DILocalVariable(name: "to", arg: 2, scope: !486, file: !96, line: 153, type: !186)
!492 = !DILocalVariable(name: "step", arg: 3, scope: !486, file: !96, line: 153, type: !8)
!493 = !DILocalVariable(name: "rate", arg: 4, scope: !486, file: !96, line: 153, type: !209)
!494 = !DILocation(line: 0, scope: !486)
!495 = !DILocation(line: 154, column: 9, scope: !496)
!496 = distinct !DILexicalBlock(scope: !486, file: !96, line: 154, column: 9)
!497 = !DILocation(line: 154, column: 15, scope: !496, atomGroup: 1, atomRank: 2)
!498 = !DILocation(line: 154, column: 15, scope: !496, atomGroup: 1, atomRank: 1)
!499 = !DILocation(line: 157, column: 5, scope: !486)
!500 = !DILocation(line: 158, column: 9, scope: !501)
!501 = distinct !DILexicalBlock(scope: !486, file: !96, line: 158, column: 9)
!502 = !DILocation(line: 158, column: 15, scope: !501, atomGroup: 3, atomRank: 2)
!503 = !DILocation(line: 0, scope: !501)
!504 = !DILocation(line: 158, column: 15, scope: !501, atomGroup: 3, atomRank: 1)
!505 = !DILocation(line: 159, column: 22, scope: !506)
!506 = distinct !DILexicalBlock(scope: !501, file: !96, line: 158, column: 24)
!507 = !DILocation(line: 159, column: 27, scope: !506)
!508 = !DILocation(line: 159, column: 16, scope: !506)
!509 = !DILocation(line: 159, column: 13, scope: !506, atomGroup: 4, atomRank: 2)
!510 = !DILocation(line: 159, column: 13, scope: !506, atomGroup: 4, atomRank: 1)
!511 = !DILocation(line: 160, column: 15, scope: !506)
!512 = !DILocation(line: 160, column: 15, scope: !506, atomGroup: 5, atomRank: 2)
!513 = !DILocation(line: 166, column: 5, scope: !486, atomGroup: 9, atomRank: 1)
!514 = !DILocation(line: 162, column: 22, scope: !515)
!515 = distinct !DILexicalBlock(scope: !501, file: !96, line: 161, column: 12)
!516 = !DILocation(line: 162, column: 28, scope: !515)
!517 = !DILocation(line: 162, column: 16, scope: !515)
!518 = !DILocation(line: 162, column: 13, scope: !515, atomGroup: 6, atomRank: 2)
!519 = !DILocation(line: 162, column: 13, scope: !515, atomGroup: 6, atomRank: 1)
!520 = !DILocation(line: 164, column: 9, scope: !515, atomGroup: 8, atomRank: 1)
!521 = !DILocation(line: 167, column: 1, scope: !486, atomGroup: 10, atomRank: 1)
!522 = distinct !DISubprogram(name: "UbScore_CountLine", scope: !96, file: !96, line: 170, type: !523, scopeLine: 170, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !525, keyInstructions: true)
!523 = !DISubroutineType(types: !524)
!524 = !{!8, !144, !8, !8, !8}
!525 = !{!526, !527, !528, !529, !530, !532}
!526 = !DILocalVariable(name: "score", arg: 1, scope: !522, file: !96, line: 170, type: !144)
!527 = !DILocalVariable(name: "isBonus", arg: 2, scope: !522, file: !96, line: 170, type: !8)
!528 = !DILocalVariable(name: "index", arg: 3, scope: !522, file: !96, line: 170, type: !8)
!529 = !DILocalVariable(name: "step", arg: 4, scope: !522, file: !96, line: 170, type: !8)
!530 = !DILocalVariable(name: "line", scope: !522, file: !96, line: 171, type: !531)
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !154, size: 32)
!532 = !DILocalVariable(name: "done", scope: !522, file: !96, line: 172, type: !8)
!533 = !DILocation(line: 0, scope: !522)
!534 = !DILocation(line: 174, column: 5, scope: !522, atomGroup: 2, atomRank: 1)
!535 = !DILocation(line: 176, column: 24, scope: !536)
!536 = distinct !DILexicalBlock(scope: !522, file: !96, line: 174, column: 22)
!537 = !DILocation(line: 176, column: 17, scope: !536)
!538 = !DILocation(line: 176, column: 17, scope: !536, atomGroup: 3, atomRank: 3)
!539 = !DILocation(line: 176, column: 16, scope: !536, atomGroup: 3, atomRank: 2)
!540 = !DILocation(line: 177, column: 9, scope: !536, atomGroup: 4, atomRank: 1)
!541 = !DILocation(line: 179, column: 24, scope: !536)
!542 = !DILocation(line: 179, column: 17, scope: !536)
!543 = !DILocation(line: 179, column: 17, scope: !536, atomGroup: 5, atomRank: 3)
!544 = !DILocation(line: 179, column: 16, scope: !536, atomGroup: 5, atomRank: 2)
!545 = !DILocation(line: 180, column: 9, scope: !536, atomGroup: 6, atomRank: 1)
!546 = !DILocation(line: 182, column: 36, scope: !522)
!547 = !DILocation(line: 182, column: 29, scope: !522)
!548 = !DILocation(line: 0, scope: !486, inlinedAt: !549)
!549 = distinct !DILocation(line: 182, column: 12, scope: !522)
!550 = !DILocation(line: 154, column: 9, scope: !496, inlinedAt: !549)
!551 = !DILocation(line: 154, column: 15, scope: !496, inlinedAt: !549, atomGroup: 1, atomRank: 2)
!552 = !DILocation(line: 154, column: 15, scope: !496, inlinedAt: !549, atomGroup: 1, atomRank: 1)
!553 = !DILocation(line: 157, column: 5, scope: !486, inlinedAt: !549)
!554 = !DILocation(line: 158, column: 9, scope: !501, inlinedAt: !549)
!555 = !DILocation(line: 158, column: 15, scope: !501, inlinedAt: !549, atomGroup: 3, atomRank: 2)
!556 = !DILocation(line: 0, scope: !501, inlinedAt: !549)
!557 = !DILocation(line: 158, column: 15, scope: !501, inlinedAt: !549, atomGroup: 3, atomRank: 1)
!558 = !DILocation(line: 159, column: 22, scope: !506, inlinedAt: !549)
!559 = !DILocation(line: 159, column: 16, scope: !506, inlinedAt: !549)
!560 = !DILocation(line: 159, column: 13, scope: !506, inlinedAt: !549, atomGroup: 4, atomRank: 2)
!561 = !DILocation(line: 159, column: 13, scope: !506, inlinedAt: !549, atomGroup: 4, atomRank: 1)
!562 = !DILocation(line: 160, column: 15, scope: !506, inlinedAt: !549)
!563 = !DILocation(line: 160, column: 15, scope: !506, inlinedAt: !549, atomGroup: 5, atomRank: 2)
!564 = !DILocation(line: 166, column: 5, scope: !486, inlinedAt: !549, atomGroup: 9, atomRank: 1)
!565 = !DILocation(line: 162, column: 22, scope: !515, inlinedAt: !549)
!566 = !DILocation(line: 162, column: 16, scope: !515, inlinedAt: !549)
!567 = !DILocation(line: 162, column: 13, scope: !515, inlinedAt: !549, atomGroup: 6, atomRank: 2)
!568 = !DILocation(line: 162, column: 13, scope: !515, inlinedAt: !549, atomGroup: 6, atomRank: 1)
!569 = !DILocation(line: 164, column: 9, scope: !515, inlinedAt: !549, atomGroup: 8, atomRank: 1)
!570 = !DILocation(line: 167, column: 1, scope: !486, inlinedAt: !549, atomGroup: 10, atomRank: 1)
!571 = !DILocation(line: 183, column: 39, scope: !572)
!572 = distinct !DILexicalBlock(scope: !522, file: !96, line: 183, column: 9)
!573 = !DILocation(line: 183, column: 51, scope: !572)
!574 = !DILocation(line: 183, column: 60, scope: !572, atomGroup: 8, atomRank: 2)
!575 = !DILocation(line: 183, column: 60, scope: !572, atomGroup: 8, atomRank: 1)
!576 = !DILocation(line: 184, column: 20, scope: !577)
!577 = distinct !DILexicalBlock(scope: !578, file: !96, line: 184, column: 13)
!578 = distinct !DILexicalBlock(scope: !572, file: !96, line: 183, column: 66)
!579 = !DILocation(line: 184, column: 26, scope: !577, atomGroup: 9, atomRank: 2)
!580 = !DILocation(line: 184, column: 26, scope: !577, atomGroup: 9, atomRank: 1)
!581 = !DILocation(line: 185, column: 26, scope: !582, atomGroup: 10, atomRank: 1)
!582 = distinct !DILexicalBlock(scope: !577, file: !96, line: 184, column: 36)
!583 = !DILocation(line: 186, column: 9, scope: !582)
!584 = !DILocation(line: 188, column: 5, scope: !522, atomGroup: 12, atomRank: 1)
!585 = distinct !DISubprogram(name: "UbScore_ConvertStep", scope: !96, file: !96, line: 192, type: !586, scopeLine: 192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !588, keyInstructions: true)
!586 = !DISubroutineType(types: !587)
!587 = !{!8, !144, !8}
!588 = !{!589, !590}
!589 = !DILocalVariable(name: "score", arg: 1, scope: !585, file: !96, line: 192, type: !144)
!590 = !DILocalVariable(name: "step", arg: 2, scope: !585, file: !96, line: 192, type: !8)
!591 = !DILocation(line: 0, scope: !585)
!592 = !DILocation(line: 0, scope: !486, inlinedAt: !593)
!593 = distinct !DILocation(line: 193, column: 12, scope: !585)
!594 = !DILocation(line: 154, column: 9, scope: !496, inlinedAt: !593)
!595 = !DILocation(line: 154, column: 15, scope: !496, inlinedAt: !593, atomGroup: 1, atomRank: 2)
!596 = !DILocation(line: 154, column: 15, scope: !496, inlinedAt: !593, atomGroup: 1, atomRank: 1)
!597 = !DILocation(line: 193, column: 52, scope: !585)
!598 = !DILocation(line: 157, column: 5, scope: !486, inlinedAt: !593)
!599 = !DILocation(line: 158, column: 9, scope: !501, inlinedAt: !593)
!600 = !DILocation(line: 158, column: 15, scope: !501, inlinedAt: !593, atomGroup: 3, atomRank: 2)
!601 = !DILocation(line: 0, scope: !501, inlinedAt: !593)
!602 = !DILocation(line: 158, column: 15, scope: !501, inlinedAt: !593, atomGroup: 3, atomRank: 1)
!603 = !DILocation(line: 167, column: 1, scope: !486, inlinedAt: !593, atomGroup: 10, atomRank: 1)
!604 = !DILocation(line: 193, column: 5, scope: !585, atomGroup: 1, atomRank: 1)
!605 = distinct !DISubprogram(name: "UbScore_SetPage", scope: !96, file: !96, line: 197, type: !606, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !608, keyInstructions: true)
!606 = !DISubroutineType(types: !607)
!607 = !{null, !144, !8}
!608 = !{!609, !610, !611, !612}
!609 = !DILocalVariable(name: "score", arg: 1, scope: !605, file: !96, line: 197, type: !144)
!610 = !DILocalVariable(name: "page", arg: 2, scope: !605, file: !96, line: 197, type: !8)
!611 = !DILocalVariable(name: "i", scope: !605, file: !96, line: 198, type: !8)
!612 = !DILocalVariable(name: "first", scope: !605, file: !96, line: 199, type: !8)
!613 = !DILocation(line: 0, scope: !605)
!614 = !DILocation(line: 201, column: 14, scope: !615, atomGroup: 1, atomRank: 2)
!615 = distinct !DILexicalBlock(scope: !605, file: !96, line: 201, column: 9)
!616 = !DILocation(line: 201, column: 14, scope: !615, atomGroup: 1, atomRank: 1)
!617 = !DILocation(line: 202, column: 22, scope: !618)
!618 = distinct !DILexicalBlock(scope: !615, file: !96, line: 201, column: 19)
!619 = !DILocation(line: 202, column: 26, scope: !618, atomGroup: 2, atomRank: 2)
!620 = !DILocation(line: 203, column: 27, scope: !621, atomGroup: 109, atomRank: 1)
!621 = distinct !DILexicalBlock(scope: !618, file: !96, line: 203, column: 9)
!622 = !DILocation(line: 203, column: 49, scope: !621)
!623 = !DILocation(line: 203, column: 40, scope: !621)
!624 = !DILocation(line: 203, column: 9, scope: !618, atomGroup: 5, atomRank: 1)
!625 = !DILocation(line: 204, column: 29, scope: !626, atomGroup: 6, atomRank: 1)
!626 = distinct !DILexicalBlock(scope: !621, file: !96, line: 203, column: 66)
!627 = !DILocation(line: 203, column: 36, scope: !621)
!628 = !DILocation(line: 203, column: 9, scope: !618, atomGroup: 110, atomRank: 1)
!629 = !DILocation(line: 204, column: 13, scope: !626)
!630 = !DILocation(line: 204, column: 29, scope: !626, atomGroup: 111, atomRank: 1)
!631 = !DILocation(line: 203, column: 9, scope: !618, atomGroup: 114, atomRank: 1)
!632 = !DILocation(line: 204, column: 29, scope: !626, atomGroup: 115, atomRank: 1)
!633 = !DILocation(line: 203, column: 27, scope: !621, atomGroup: 117, atomRank: 1)
!634 = !DILocation(line: 207, column: 1, scope: !605, atomGroup: 9, atomRank: 1)
!635 = distinct !DISubprogram(name: "UbScore_PlateGoto", scope: !96, file: !96, line: 210, type: !636, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !652, keyInstructions: true)
!636 = !DISubroutineType(types: !637)
!637 = !{null, !638, !8, !8}
!638 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !639, size: 64)
!639 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !316, line: 27, baseType: !640)
!640 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !316, line: 20, size: 352, elements: !641)
!641 = !{!642, !644, !647, !648, !649, !650}
!642 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !640, file: !316, line: 21, baseType: !643, size: 32)
!643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!644 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !640, file: !316, line: 22, baseType: !645, size: 32, offset: 32)
!645 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !646, size: 32)
!646 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!647 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !640, file: !316, line: 23, baseType: !11, size: 32, offset: 64)
!648 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !640, file: !316, line: 24, baseType: !11, size: 32, offset: 96)
!649 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !640, file: !316, line: 25, baseType: !11, size: 32, offset: 128)
!650 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !640, file: !316, line: 26, baseType: !651, size: 192, offset: 160)
!651 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 192, elements: !131)
!652 = !{!653, !654, !655, !656, !662, !666, !668}
!653 = !DILocalVariable(name: "flash", arg: 1, scope: !635, file: !96, line: 210, type: !638)
!654 = !DILocalVariable(name: "plate", arg: 2, scope: !635, file: !96, line: 210, type: !8)
!655 = !DILocalVariable(name: "on", arg: 3, scope: !635, file: !96, line: 210, type: !8)
!656 = !DILocalVariable(name: "ref", scope: !635, file: !96, line: 211, type: !657)
!657 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !316, line: 35, baseType: !658)
!658 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !316, line: 32, size: 64, elements: !659)
!659 = !{!660, !661}
!660 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !658, file: !316, line: 33, baseType: !8, size: 32)
!661 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !658, file: !316, line: 34, baseType: !8, size: 32, offset: 32)
!662 = !DILocalVariable(name: "name", scope: !635, file: !96, line: 212, type: !663)
!663 = !DICompositeType(tag: DW_TAG_array_type, baseType: !102, size: 512, elements: !664)
!664 = !{!665}
!665 = !DISubrange(count: 64)
!666 = !DILocalVariable(name: "plateFmt", scope: !635, file: !96, line: 213, type: !667)
!667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 32)
!668 = !DILocalVariable(name: "arrowFmt", scope: !635, file: !96, line: 214, type: !667)
!669 = distinct !DIAssignID()
!670 = !DILocation(line: 0, scope: !635)
!671 = distinct !DIAssignID()
!672 = !DILocation(line: 211, column: 5, scope: !635)
!673 = !DILocation(line: 212, column: 5, scope: !635)
!674 = !DILocation(line: 216, column: 9, scope: !675, atomGroup: 3, atomRank: 2)
!675 = distinct !DILexicalBlock(scope: !635, file: !96, line: 216, column: 9)
!676 = !DILocation(line: 0, scope: !675)
!677 = !DILocation(line: 231, column: 1, scope: !635)
!678 = !DILocation(line: 231, column: 1, scope: !635, atomGroup: 4, atomRank: 1)
!679 = !DISubprogram(name: "sprintf", scope: !316, file: !316, line: 87, type: !680, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!680 = !DISubroutineType(types: !681)
!681 = !{!8, !682, !683, null}
!682 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !102, size: 64)
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !684, size: 64)
!684 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !102)
!685 = !DISubprogram(name: "Flash_FindLabel", scope: !316, file: !316, line: 105, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!686 = !DISubroutineType(types: !687)
!687 = !{null, !638, !682, !682, !688}
!688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !657, size: 64)
!689 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !316, file: !316, line: 106, type: !690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!690 = !DISubroutineType(types: !691)
!691 = !{null, !638, !688, !682}
!692 = distinct !DISubprogram(name: "UbScore_AddRanking", scope: !96, file: !96, line: 234, type: !693, scopeLine: 234, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !695, keyInstructions: true)
!693 = !DISubroutineType(types: !694)
!694 = !{null, !8, !8, !8}
!695 = !{!696, !697, !698, !699, !701, !702}
!696 = !DILocalVariable(name: "score", arg: 1, scope: !692, file: !96, line: 234, type: !8)
!697 = !DILocalVariable(name: "chara", arg: 2, scope: !692, file: !96, line: 234, type: !8)
!698 = !DILocalVariable(name: "cleared", arg: 3, scope: !692, file: !96, line: 234, type: !8)
!699 = !DILocalVariable(name: "rank", scope: !692, file: !96, line: 235, type: !700)
!700 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!701 = !DILocalVariable(name: "i", scope: !692, file: !96, line: 236, type: !8)
!702 = !DILocalVariable(name: "j", scope: !692, file: !96, line: 237, type: !8)
!703 = !DILocation(line: 0, scope: !692)
!704 = !DILocation(line: 235, column: 69, scope: !692)
!705 = !DILocation(line: 235, column: 88, scope: !692)
!706 = !DILocation(line: 240, column: 21, scope: !707)
!707 = distinct !DILexicalBlock(scope: !708, file: !96, line: 240, column: 13)
!708 = distinct !DILexicalBlock(scope: !709, file: !96, line: 239, column: 30)
!709 = distinct !DILexicalBlock(scope: !692, file: !96, line: 239, column: 5)
!710 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 5, atomRank: 2)
!711 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 5, atomRank: 1)
!712 = !DILocation(line: 240, column: 13, scope: !707)
!713 = !DILocation(line: 241, column: 13, scope: !714, atomGroup: 121, atomRank: 1)
!714 = distinct !DILexicalBlock(scope: !707, file: !96, line: 240, column: 36)
!715 = !DILocation(line: 241, column: 13, scope: !714)
!716 = !DILocation(line: 242, column: 17, scope: !717)
!717 = distinct !DILexicalBlock(scope: !718, file: !96, line: 241, column: 43)
!718 = distinct !DILexicalBlock(scope: !714, file: !96, line: 241, column: 13)
!719 = !DILocation(line: 242, column: 31, scope: !717, atomGroup: 9, atomRank: 1)
!720 = !DILocation(line: 242, column: 31, scope: !717, atomGroup: 216, atomRank: 1)
!721 = !DILocation(line: 242, column: 31, scope: !717, atomGroup: 220, atomRank: 1)
!722 = !DILocation(line: 242, column: 31, scope: !717, atomGroup: 224, atomRank: 1)
!723 = !DILocation(line: 241, column: 39, scope: !718, atomGroup: 225, atomRank: 2)
!724 = !DILocation(line: 241, column: 13, scope: !714, atomGroup: 227, atomRank: 1)
!725 = distinct !{!725, !715, !726}
!726 = !DILocation(line: 243, column: 13, scope: !714)
!727 = !DILocation(line: 241, column: 13, scope: !714, atomGroup: 8, atomRank: 1)
!728 = !DILocation(line: 242, column: 31, scope: !717, atomGroup: 212, atomRank: 1)
!729 = !DILocation(line: 241, column: 39, scope: !718, atomGroup: 213, atomRank: 2)
!730 = !DILocation(line: 241, column: 13, scope: !714, atomGroup: 215, atomRank: 1)
!731 = distinct !{!731, !440}
!732 = !DILocation(line: 244, column: 27, scope: !714, atomGroup: 12, atomRank: 1)
!733 = !DILocation(line: 245, column: 27, scope: !714, atomGroup: 13, atomRank: 1)
!734 = !DILocation(line: 246, column: 39, scope: !714, atomGroup: 14, atomRank: 4)
!735 = !DILocation(line: 246, column: 31, scope: !714, atomGroup: 14, atomRank: 2)
!736 = !DILocation(line: 246, column: 21, scope: !714)
!737 = !DILocation(line: 246, column: 29, scope: !714, atomGroup: 14, atomRank: 1)
!738 = !DILocation(line: 247, column: 13, scope: !714, atomGroup: 15, atomRank: 1)
!739 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 122, atomRank: 2)
!740 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 122, atomRank: 1)
!741 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 126, atomRank: 2)
!742 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 126, atomRank: 1)
!743 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 130, atomRank: 2)
!744 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 130, atomRank: 1)
!745 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 134, atomRank: 2)
!746 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 134, atomRank: 1)
!747 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 138, atomRank: 2)
!748 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 138, atomRank: 1)
!749 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 142, atomRank: 2)
!750 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 142, atomRank: 1)
!751 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 146, atomRank: 2)
!752 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 146, atomRank: 1)
!753 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 150, atomRank: 2)
!754 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 150, atomRank: 1)
!755 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 154, atomRank: 2)
!756 = !DILocation(line: 240, column: 27, scope: !707, atomGroup: 154, atomRank: 1)
!757 = !DILocation(line: 250, column: 1, scope: !692, atomGroup: 18, atomRank: 1)
!758 = distinct !DISubprogram(name: "UbScore_SaveMissionBest", scope: !96, file: !96, line: 253, type: !759, scopeLine: 253, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !761, keyInstructions: true)
!759 = !DISubroutineType(types: !760)
!760 = !{!8, !8, !8, !144}
!761 = !{!762, !763, !764, !765}
!762 = !DILocalVariable(name: "mission", arg: 1, scope: !758, file: !96, line: 253, type: !8)
!763 = !DILocalVariable(name: "total", arg: 2, scope: !758, file: !96, line: 253, type: !8)
!764 = !DILocalVariable(name: "score", arg: 3, scope: !758, file: !96, line: 253, type: !144)
!765 = !DILocalVariable(name: "record", scope: !758, file: !96, line: 254, type: !8)
!766 = !DILocation(line: 0, scope: !758)
!767 = !DILocation(line: 256, column: 38, scope: !768)
!768 = distinct !DILexicalBlock(scope: !758, file: !96, line: 256, column: 9)
!769 = !DILocation(line: 256, column: 9, scope: !768)
!770 = !DILocation(line: 256, column: 74, scope: !768)
!771 = !DILocation(line: 256, column: 80, scope: !768, atomGroup: 2, atomRank: 2)
!772 = !DILocation(line: 256, column: 80, scope: !768, atomGroup: 2, atomRank: 1)
!773 = !DILocation(line: 257, column: 80, scope: !774, atomGroup: 3, atomRank: 1)
!774 = distinct !DILexicalBlock(scope: !768, file: !96, line: 256, column: 89)
!775 = !DILocation(line: 259, column: 88, scope: !774)
!776 = !DILocation(line: 259, column: 88, scope: !774, atomGroup: 5, atomRank: 3)
!777 = !DILocation(line: 259, column: 81, scope: !774, atomGroup: 5, atomRank: 2)
!778 = !DILocation(line: 259, column: 38, scope: !774)
!779 = !DILocation(line: 259, column: 9, scope: !774)
!780 = !DILocation(line: 259, column: 74, scope: !774)
!781 = !DILocation(line: 259, column: 79, scope: !774, atomGroup: 5, atomRank: 1)
!782 = !DILocation(line: 260, column: 95, scope: !774)
!783 = !DILocation(line: 260, column: 95, scope: !774, atomGroup: 6, atomRank: 3)
!784 = !DILocation(line: 260, column: 82, scope: !774, atomGroup: 6, atomRank: 2)
!785 = !DILocation(line: 260, column: 38, scope: !774)
!786 = !DILocation(line: 260, column: 9, scope: !774)
!787 = !DILocation(line: 260, column: 74, scope: !774)
!788 = !DILocation(line: 260, column: 80, scope: !774, atomGroup: 6, atomRank: 1)
!789 = !DILocation(line: 261, column: 97, scope: !774)
!790 = !DILocation(line: 261, column: 97, scope: !774, atomGroup: 7, atomRank: 3)
!791 = !DILocation(line: 261, column: 84, scope: !774, atomGroup: 7, atomRank: 2)
!792 = !DILocation(line: 261, column: 38, scope: !774)
!793 = !DILocation(line: 261, column: 9, scope: !774)
!794 = !DILocation(line: 261, column: 74, scope: !774)
!795 = !DILocation(line: 261, column: 82, scope: !774, atomGroup: 7, atomRank: 1)
!796 = !DILocation(line: 262, column: 97, scope: !774)
!797 = !DILocation(line: 262, column: 97, scope: !774, atomGroup: 8, atomRank: 3)
!798 = !DILocation(line: 262, column: 84, scope: !774, atomGroup: 8, atomRank: 2)
!799 = !DILocation(line: 262, column: 38, scope: !774)
!800 = !DILocation(line: 262, column: 9, scope: !774)
!801 = !DILocation(line: 262, column: 74, scope: !774)
!802 = !DILocation(line: 262, column: 82, scope: !774, atomGroup: 8, atomRank: 1)
!803 = !DILocation(line: 263, column: 5, scope: !774)
!804 = !DILocation(line: 264, column: 5, scope: !758, atomGroup: 10, atomRank: 1)
!805 = distinct !DISubprogram(name: "UbScore_SaveBestB", scope: !96, file: !96, line: 268, type: !759, scopeLine: 268, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !806, keyInstructions: true)
!806 = !{!807, !808, !809, !810}
!807 = !DILocalVariable(name: "course", arg: 1, scope: !805, file: !96, line: 268, type: !8)
!808 = !DILocalVariable(name: "total", arg: 2, scope: !805, file: !96, line: 268, type: !8)
!809 = !DILocalVariable(name: "score", arg: 3, scope: !805, file: !96, line: 268, type: !144)
!810 = !DILocalVariable(name: "record", scope: !805, file: !96, line: 269, type: !8)
!811 = !DILocation(line: 0, scope: !805)
!812 = !DILocation(line: 271, column: 38, scope: !813)
!813 = distinct !DILexicalBlock(scope: !805, file: !96, line: 271, column: 9)
!814 = !DILocation(line: 271, column: 9, scope: !813)
!815 = !DILocation(line: 271, column: 71, scope: !813)
!816 = !DILocation(line: 271, column: 77, scope: !813, atomGroup: 2, atomRank: 2)
!817 = !DILocation(line: 271, column: 77, scope: !813, atomGroup: 2, atomRank: 1)
!818 = !DILocation(line: 272, column: 77, scope: !819, atomGroup: 3, atomRank: 1)
!819 = distinct !DILexicalBlock(scope: !813, file: !96, line: 271, column: 86)
!820 = !DILocation(line: 274, column: 85, scope: !819)
!821 = !DILocation(line: 274, column: 85, scope: !819, atomGroup: 5, atomRank: 3)
!822 = !DILocation(line: 274, column: 78, scope: !819, atomGroup: 5, atomRank: 2)
!823 = !DILocation(line: 274, column: 38, scope: !819)
!824 = !DILocation(line: 274, column: 9, scope: !819)
!825 = !DILocation(line: 274, column: 71, scope: !819)
!826 = !DILocation(line: 274, column: 76, scope: !819, atomGroup: 5, atomRank: 1)
!827 = !DILocation(line: 275, column: 92, scope: !819)
!828 = !DILocation(line: 275, column: 92, scope: !819, atomGroup: 6, atomRank: 3)
!829 = !DILocation(line: 275, column: 79, scope: !819, atomGroup: 6, atomRank: 2)
!830 = !DILocation(line: 275, column: 38, scope: !819)
!831 = !DILocation(line: 275, column: 9, scope: !819)
!832 = !DILocation(line: 275, column: 71, scope: !819)
!833 = !DILocation(line: 275, column: 77, scope: !819, atomGroup: 6, atomRank: 1)
!834 = !DILocation(line: 276, column: 94, scope: !819)
!835 = !DILocation(line: 276, column: 94, scope: !819, atomGroup: 7, atomRank: 3)
!836 = !DILocation(line: 276, column: 81, scope: !819, atomGroup: 7, atomRank: 2)
!837 = !DILocation(line: 276, column: 38, scope: !819)
!838 = !DILocation(line: 276, column: 9, scope: !819)
!839 = !DILocation(line: 276, column: 71, scope: !819)
!840 = !DILocation(line: 276, column: 79, scope: !819, atomGroup: 7, atomRank: 1)
!841 = !DILocation(line: 277, column: 94, scope: !819)
!842 = !DILocation(line: 277, column: 94, scope: !819, atomGroup: 8, atomRank: 3)
!843 = !DILocation(line: 277, column: 81, scope: !819, atomGroup: 8, atomRank: 2)
!844 = !DILocation(line: 277, column: 38, scope: !819)
!845 = !DILocation(line: 277, column: 9, scope: !819)
!846 = !DILocation(line: 277, column: 71, scope: !819)
!847 = !DILocation(line: 277, column: 79, scope: !819, atomGroup: 8, atomRank: 1)
!848 = !DILocation(line: 278, column: 79, scope: !819)
!849 = !DILocation(line: 278, column: 94, scope: !819, atomGroup: 9, atomRank: 2)
!850 = !DILocation(line: 278, column: 38, scope: !819)
!851 = !DILocation(line: 278, column: 57, scope: !819)
!852 = !DILocation(line: 278, column: 9, scope: !819)
!853 = !DILocation(line: 278, column: 77, scope: !819, atomGroup: 9, atomRank: 1)
!854 = !DILocation(line: 279, column: 5, scope: !819)
!855 = !DILocation(line: 280, column: 5, scope: !805, atomGroup: 11, atomRank: 1)
!856 = distinct !DISubprogram(name: "UbScore_SaveBestC", scope: !96, file: !96, line: 284, type: !759, scopeLine: 284, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !857, keyInstructions: true)
!857 = !{!858, !859, !860, !861}
!858 = !DILocalVariable(name: "course", arg: 1, scope: !856, file: !96, line: 284, type: !8)
!859 = !DILocalVariable(name: "total", arg: 2, scope: !856, file: !96, line: 284, type: !8)
!860 = !DILocalVariable(name: "score", arg: 3, scope: !856, file: !96, line: 284, type: !144)
!861 = !DILocalVariable(name: "record", scope: !856, file: !96, line: 285, type: !8)
!862 = !DILocation(line: 0, scope: !856)
!863 = !DILocation(line: 287, column: 38, scope: !864)
!864 = distinct !DILexicalBlock(scope: !856, file: !96, line: 287, column: 9)
!865 = !DILocation(line: 287, column: 9, scope: !864)
!866 = !DILocation(line: 287, column: 71, scope: !864)
!867 = !DILocation(line: 287, column: 77, scope: !864, atomGroup: 2, atomRank: 2)
!868 = !DILocation(line: 287, column: 77, scope: !864, atomGroup: 2, atomRank: 1)
!869 = !DILocation(line: 288, column: 77, scope: !870, atomGroup: 3, atomRank: 1)
!870 = distinct !DILexicalBlock(scope: !864, file: !96, line: 287, column: 86)
!871 = !DILocation(line: 290, column: 85, scope: !870)
!872 = !DILocation(line: 290, column: 85, scope: !870, atomGroup: 5, atomRank: 3)
!873 = !DILocation(line: 290, column: 78, scope: !870, atomGroup: 5, atomRank: 2)
!874 = !DILocation(line: 290, column: 38, scope: !870)
!875 = !DILocation(line: 290, column: 9, scope: !870)
!876 = !DILocation(line: 290, column: 71, scope: !870)
!877 = !DILocation(line: 290, column: 76, scope: !870, atomGroup: 5, atomRank: 1)
!878 = !DILocation(line: 291, column: 92, scope: !870)
!879 = !DILocation(line: 291, column: 92, scope: !870, atomGroup: 6, atomRank: 3)
!880 = !DILocation(line: 291, column: 79, scope: !870, atomGroup: 6, atomRank: 2)
!881 = !DILocation(line: 291, column: 38, scope: !870)
!882 = !DILocation(line: 291, column: 9, scope: !870)
!883 = !DILocation(line: 291, column: 71, scope: !870)
!884 = !DILocation(line: 291, column: 77, scope: !870, atomGroup: 6, atomRank: 1)
!885 = !DILocation(line: 292, column: 94, scope: !870)
!886 = !DILocation(line: 292, column: 94, scope: !870, atomGroup: 7, atomRank: 3)
!887 = !DILocation(line: 292, column: 81, scope: !870, atomGroup: 7, atomRank: 2)
!888 = !DILocation(line: 292, column: 38, scope: !870)
!889 = !DILocation(line: 292, column: 9, scope: !870)
!890 = !DILocation(line: 292, column: 71, scope: !870)
!891 = !DILocation(line: 292, column: 79, scope: !870, atomGroup: 7, atomRank: 1)
!892 = !DILocation(line: 293, column: 94, scope: !870)
!893 = !DILocation(line: 293, column: 94, scope: !870, atomGroup: 8, atomRank: 3)
!894 = !DILocation(line: 293, column: 81, scope: !870, atomGroup: 8, atomRank: 2)
!895 = !DILocation(line: 293, column: 38, scope: !870)
!896 = !DILocation(line: 293, column: 9, scope: !870)
!897 = !DILocation(line: 293, column: 71, scope: !870)
!898 = !DILocation(line: 293, column: 79, scope: !870, atomGroup: 8, atomRank: 1)
!899 = !DILocation(line: 294, column: 5, scope: !870)
!900 = !DILocation(line: 295, column: 5, scope: !856, atomGroup: 10, atomRank: 1)
!901 = distinct !DISubprogram(name: "UbScore_GetRewardItem", scope: !96, file: !96, line: 299, type: !902, scopeLine: 299, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !904, keyInstructions: true)
!902 = !DISubroutineType(types: !903)
!903 = !{!8, !8}
!904 = !{!905}
!905 = !DILocalVariable(name: "idx", arg: 1, scope: !901, file: !96, line: 299, type: !8)
!906 = !DILocation(line: 0, scope: !901)
!907 = !DILocation(line: 300, column: 12, scope: !901)
!908 = !DILocation(line: 300, column: 12, scope: !901, atomGroup: 1, atomRank: 2)
!909 = !DILocation(line: 300, column: 5, scope: !901, atomGroup: 1, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
