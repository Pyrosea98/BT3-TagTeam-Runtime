; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@D_002EC2A0 = external global %struct.Vec4, align 4
@.str = private unnamed_addr constant [45 x i8] c"rush catch: victim / attacker / reaction / -\00", align 1, !dbg !0
@sCase07Release = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !7
@.str.1 = private unnamed_addr constant [26 x i8] c"cinematic_external_damage\00", align 1, !dbg !18
@.str.2 = private unnamed_addr constant [24 x i8] c"cinematic_interruptions\00", align 1, !dbg !23
@.str.3 = private unnamed_addr constant [52 x i8] c"big beam accepted actor/tier/stockBefore/stockAfter\00", align 1, !dbg !28
@.str.4 = private unnamed_addr constant [15 x i8] c"match_ring_out\00", align 1, !dbg !33
@switch.table.BtlColl_ApplyRushNoFlinch = private unnamed_addr constant [3 x i32] [i32 8388864, i32 16777472, i32 33554688], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_StartThrow(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !49 {
    #dbg_value(ptr %0, !205, !DIExpression(), !212)
    #dbg_value(ptr %1, !206, !DIExpression(), !212)
    #dbg_value(i32 %2, !207, !DIExpression(), !212)
    #dbg_value(i32 %3, !208, !DIExpression(), !212)
  %5 = load i32, ptr %0, align 8, !dbg !213
  %6 = load i32, ptr %1, align 8, !dbg !215
  %7 = tail call i32 @Port_PowerArmorTier(i32 noundef %5, i32 noundef %6) #8, !dbg !216
  %8 = icmp sgt i32 %7, 1, !dbg !217
  br i1 %8, label %178, label %9, !dbg !218

9:                                                ; preds = %4
    #dbg_value(i32 0, !209, !DIExpression(), !212)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !219
  %11 = load i32, ptr %10, align 8, !dbg !221
  %12 = icmp sgt i32 %11, 2, !dbg !222
  br i1 %12, label %178, label %13, !dbg !223

13:                                               ; preds = %9
  %14 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %0) #8, !dbg !224
  %15 = icmp eq i32 %14, 0, !dbg !226
  br i1 %15, label %16, label %178, !dbg !227

16:                                               ; preds = %13
  %17 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %1) #8, !dbg !228
  %18 = icmp eq i32 %17, 0, !dbg !230
  br i1 %18, label %19, label %178, !dbg !231

19:                                               ; preds = %16
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 3) #8, !dbg !232
  %21 = icmp eq i32 %20, 0, !dbg !234
  br i1 %21, label %178, label %22, !dbg !235

22:                                               ; preds = %19
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 114) #8, !dbg !236
  %23 = tail call i32 @BtlSuper_GetId(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !237
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !238
  store i32 %23, ptr %24, align 8, !dbg !239
  %25 = load i32, ptr %0, align 8, !dbg !240
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !241
  store i32 %25, ptr %26, align 4, !dbg !242
  %27 = load i32, ptr %1, align 8, !dbg !243
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 3736, !dbg !244
  store i32 %27, ptr %28, align 8, !dbg !245
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 3740, !dbg !246
  store i32 %2, ptr %29, align 4, !dbg !247
  %30 = tail call i32 @BtlSuper_GetStepCount(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !248
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 3744, !dbg !249
  store i32 %30, ptr %31, align 8, !dbg !250
  %32 = tail call i32 @BtlSuper_GetThrowChara(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !251
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 3760, !dbg !252
  store i32 %32, ptr %33, align 8, !dbg !253
  %34 = tail call i32 @BtlSuper_GetThrowCostume(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !254
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 3764, !dbg !255
  store i32 %34, ptr %35, align 4, !dbg !256
  %36 = tail call i32 @BtlSuper_GetThrowGauge20(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !257
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 3768, !dbg !258
  store i32 %36, ptr %37, align 8, !dbg !259
  %38 = tail call i32 @BtlSuper_GetUnk226(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !260
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 3772, !dbg !261
  store i32 %38, ptr %39, align 4, !dbg !262
  %40 = tail call i32 @BtlSuper_GetUnk220(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !263
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 3752, !dbg !264
  store i32 %40, ptr %41, align 8, !dbg !265
  %42 = tail call i32 @BtlSuper_GetLastStep(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !266
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 3756, !dbg !267
  store i32 %42, ptr %43, align 4, !dbg !268
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 148) #8, !dbg !269
  %44 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !270
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 148, !dbg !271
  %46 = load float, ptr %45, align 4, !dbg !272
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !273
  store float %46, ptr %47, align 8, !dbg !274
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !275
  store float 0.000000e+00, ptr %48, align 4, !dbg !276
    #dbg_value(i32 0, !210, !DIExpression(), !212)
  %49 = lshr i32 %3, 28, !dbg !277
  %50 = and i32 %49, 1, !dbg !277
    #dbg_value(i32 %50, !210, !DIExpression(), !212)
  %51 = and i32 %3, 1024, !dbg !279
  %52 = icmp eq i32 %51, 0, !dbg !281
  br i1 %52, label %57, label %53, !dbg !282

53:                                               ; preds = %22
  %54 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !283
  %55 = icmp ne i32 %54, 0, !dbg !285
  %56 = zext i1 %55 to i32, !dbg !286
    #dbg_value(i32 %56, !209, !DIExpression(), !212)
  br label %57, !dbg !287

57:                                               ; preds = %53, %22
  %58 = phi i32 [ %56, %53 ], [ 0, %22 ], !dbg !212
    #dbg_value(i32 %58, !209, !DIExpression(), !212)
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 3780, !dbg !288
  store i32 %58, ptr %59, align 4, !dbg !289
  %60 = tail call i32 @BtlSuper_GetUnk14D(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !290
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 3748, !dbg !291
  store i32 %60, ptr %61, align 4, !dbg !292
  %62 = and i32 %3, 4194304, !dbg !293
  %63 = icmp eq i32 %62, 0, !dbg !295
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 3776, !dbg !296
  br i1 %63, label %69, label %65, !dbg !297

65:                                               ; preds = %57
  store i32 1, ptr %64, align 8, !dbg !298
  %66 = tail call float @BtlSuper_GetThrowAngleA(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !300
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !301
  store float %66, ptr %67, align 8, !dbg !302
  %68 = tail call float @BtlSuper_GetThrowAngleB(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !303
  br label %71, !dbg !304

69:                                               ; preds = %57
  store i32 0, ptr %64, align 8, !dbg !305
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !307
  store float 0.000000e+00, ptr %70, align 8, !dbg !308
  br label %71

71:                                               ; preds = %69, %65
  %72 = phi float [ 0.000000e+00, %69 ], [ %68, %65 ], !dbg !296
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 3828, !dbg !296
  store float %72, ptr %73, align 4, !dbg !296
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 3792, !dbg !309
  store i32 0, ptr %74, align 8, !dbg !310
  %75 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef nonnull %0, i32 noundef %2) #8, !dbg !311
  %76 = and i32 %75, 33554432, !dbg !313
  %77 = icmp eq i32 %76, 0, !dbg !314
  br i1 %77, label %79, label %78, !dbg !315

78:                                               ; preds = %71
  store i32 1, ptr %74, align 8, !dbg !316
  br label %79, !dbg !318

79:                                               ; preds = %78, %71
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 3796, !dbg !319
  store i32 0, ptr %80, align 4, !dbg !320
  %81 = getelementptr inbounds nuw i8, ptr %0, i64 3800, !dbg !321
  store i32 0, ptr %81, align 8, !dbg !322
  %82 = and i32 %3, 8192, !dbg !323
  %83 = icmp eq i32 %82, 0, !dbg !325
  br i1 %83, label %90, label %84, !dbg !326

84:                                               ; preds = %79
  %85 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %0) #8, !dbg !327
  %86 = getelementptr inbounds nuw i8, ptr %85, i64 32, !dbg !330
  %87 = load i32, ptr %86, align 4, !dbg !330
  %88 = icmp eq i32 %87, 0, !dbg !331
  br i1 %88, label %89, label %90, !dbg !332

89:                                               ; preds = %84
  store i32 1, ptr %81, align 8, !dbg !333
  br label %90, !dbg !335

90:                                               ; preds = %84, %89, %79
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 3804, !dbg !336
  store i32 0, ptr %91, align 4, !dbg !337
  %92 = and i32 %3, 524288, !dbg !338
  %93 = icmp eq i32 %92, 0, !dbg !340
  br i1 %93, label %100, label %94, !dbg !341

94:                                               ; preds = %90
  %95 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %1) #8, !dbg !342
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 32, !dbg !345
  %97 = load i32, ptr %96, align 4, !dbg !345
  %98 = icmp eq i32 %97, 0, !dbg !346
  br i1 %98, label %99, label %100, !dbg !347

99:                                               ; preds = %94
  store i32 1, ptr %91, align 4, !dbg !348
  br label %100, !dbg !350

100:                                              ; preds = %94, %99, %90
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 3808, !dbg !351
  %102 = lshr i32 %3, 11, !dbg !352
  %103 = and i32 %102, 1, !dbg !352
  store i32 %103, ptr %101, align 8, !dbg !212
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 3812, !dbg !354
  %105 = lshr i32 %3, 16, !dbg !355
  %106 = and i32 %105, 1, !dbg !355
  store i32 %106, ptr %104, align 4, !dbg !212
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 3816, !dbg !357
  store i32 0, ptr %107, align 8, !dbg !358
  %108 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %1) #8, !dbg !359
  %109 = tail call i32 @BtlAnim_GetFlags(i32 noundef %108) #8, !dbg !361
  %110 = and i32 %109, 2048, !dbg !362
  %111 = icmp eq i32 %110, 0, !dbg !363
  br i1 %111, label %113, label %112, !dbg !364

112:                                              ; preds = %100
  store i32 1, ptr %107, align 8, !dbg !365
  br label %113, !dbg !367

113:                                              ; preds = %112, %100
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 3820, !dbg !368
  %115 = lshr i32 %3, 26, !dbg !369
  %116 = and i32 %115, 1, !dbg !369
  store i32 %116, ptr %114, align 4, !dbg !212
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 4016, !dbg !371
  store i32 34, ptr %117, align 8, !dbg !372
  %118 = load i32, ptr %24, align 8, !dbg !373
  %119 = getelementptr inbounds nuw i8, ptr %1, i64 3728, !dbg !374
  store i32 %118, ptr %119, align 8, !dbg !375
  %120 = load i32, ptr %26, align 4, !dbg !376
  %121 = getelementptr inbounds nuw i8, ptr %1, i64 3732, !dbg !377
  store i32 %120, ptr %121, align 4, !dbg !378
  %122 = load i32, ptr %28, align 8, !dbg !379
  %123 = getelementptr inbounds nuw i8, ptr %1, i64 3736, !dbg !380
  store i32 %122, ptr %123, align 8, !dbg !381
  %124 = load i32, ptr %29, align 4, !dbg !382
  %125 = getelementptr inbounds nuw i8, ptr %1, i64 3740, !dbg !383
  store i32 %124, ptr %125, align 4, !dbg !384
  %126 = load i32, ptr %31, align 8, !dbg !385
  %127 = getelementptr inbounds nuw i8, ptr %1, i64 3744, !dbg !386
  store i32 %126, ptr %127, align 8, !dbg !387
  %128 = getelementptr inbounds nuw i8, ptr %1, i64 3760, !dbg !388
  store i32 -1, ptr %128, align 8, !dbg !389
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 3764, !dbg !390
  store i32 0, ptr %129, align 4, !dbg !391
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 3768, !dbg !392
  store i32 0, ptr %130, align 8, !dbg !393
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 3772, !dbg !394
  store i32 1, ptr %131, align 4, !dbg !395
  %132 = load i32, ptr %41, align 8, !dbg !396
  %133 = getelementptr inbounds nuw i8, ptr %1, i64 3752, !dbg !397
  store i32 %132, ptr %133, align 8, !dbg !398
  %134 = load i32, ptr %43, align 4, !dbg !399
  %135 = getelementptr inbounds nuw i8, ptr %1, i64 3756, !dbg !400
  store i32 %134, ptr %135, align 4, !dbg !401
  %136 = load i32, ptr %61, align 4, !dbg !402
  %137 = getelementptr inbounds nuw i8, ptr %1, i64 3748, !dbg !403
  store i32 %136, ptr %137, align 4, !dbg !404
  %138 = getelementptr inbounds nuw i8, ptr %0, i64 3776, !dbg !405
  %139 = load i32, ptr %138, align 8, !dbg !406
  %140 = getelementptr inbounds nuw i8, ptr %1, i64 3776, !dbg !407
  store i32 %139, ptr %140, align 8, !dbg !408
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !409
  %142 = load float, ptr %141, align 8, !dbg !410
  %143 = getelementptr inbounds nuw i8, ptr %1, i64 3824, !dbg !411
  store float %142, ptr %143, align 8, !dbg !412
  %144 = load float, ptr %73, align 4, !dbg !413
  %145 = getelementptr inbounds nuw i8, ptr %1, i64 3828, !dbg !414
  store float %144, ptr %145, align 4, !dbg !415
  %146 = load i32, ptr %59, align 4, !dbg !416
  %147 = getelementptr inbounds nuw i8, ptr %1, i64 3780, !dbg !417
  store i32 %146, ptr %147, align 4, !dbg !418
  %148 = load i32, ptr %74, align 8, !dbg !419
  %149 = getelementptr inbounds nuw i8, ptr %1, i64 3792, !dbg !420
  store i32 %148, ptr %149, align 8, !dbg !421
  %150 = load i32, ptr %80, align 4, !dbg !422
  %151 = getelementptr inbounds nuw i8, ptr %1, i64 3796, !dbg !423
  store i32 %150, ptr %151, align 4, !dbg !424
  %152 = load i32, ptr %81, align 8, !dbg !425
  %153 = getelementptr inbounds nuw i8, ptr %1, i64 3800, !dbg !426
  store i32 %152, ptr %153, align 8, !dbg !427
  %154 = load i32, ptr %91, align 4, !dbg !428
  %155 = getelementptr inbounds nuw i8, ptr %1, i64 3804, !dbg !429
  store i32 %154, ptr %155, align 4, !dbg !430
  %156 = load i32, ptr %101, align 8, !dbg !431
  %157 = getelementptr inbounds nuw i8, ptr %1, i64 3808, !dbg !432
  store i32 %156, ptr %157, align 8, !dbg !433
  %158 = load i32, ptr %104, align 4, !dbg !434
  %159 = getelementptr inbounds nuw i8, ptr %1, i64 3812, !dbg !435
  store i32 %158, ptr %159, align 4, !dbg !436
  %160 = load i32, ptr %107, align 8, !dbg !437
  %161 = getelementptr inbounds nuw i8, ptr %1, i64 3816, !dbg !438
  store i32 %160, ptr %161, align 8, !dbg !439
  %162 = load i32, ptr %114, align 4, !dbg !440
  %163 = getelementptr inbounds nuw i8, ptr %1, i64 3820, !dbg !441
  store i32 %162, ptr %163, align 4, !dbg !442
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 148) #8, !dbg !443
  %164 = load float, ptr %47, align 8, !dbg !444
    #dbg_value(float %164, !211, !DIExpression(), !212)
  %165 = getelementptr inbounds nuw i8, ptr %1, i64 4048, !dbg !445
  store float %164, ptr %165, align 8, !dbg !446
  %166 = load float, ptr %48, align 4, !dbg !447
  %167 = getelementptr inbounds nuw i8, ptr %1, i64 4052, !dbg !448
  store float %166, ptr %167, align 4, !dbg !449
  %168 = getelementptr inbounds nuw i8, ptr %1, i64 4044, !dbg !450
  store float %164, ptr %168, align 4, !dbg !451
  %169 = getelementptr inbounds nuw i8, ptr %1, i64 4028, !dbg !452
  store i32 %50, ptr %169, align 4, !dbg !453
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #8, !dbg !454
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #8, !dbg !455
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #8, !dbg !456
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 68) #8, !dbg !457
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 69) #8, !dbg !458
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 70) #8, !dbg !459
  tail call void @BtlChar_RaiseFirstClash(ptr noundef nonnull %0) #8, !dbg !460
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 296) #8, !dbg !461
  %170 = add i32 %2, -2, !dbg !462
  %171 = icmp ult i32 %170, 3, !dbg !462
  br i1 %171, label %172, label %175, !dbg !462

172:                                              ; preds = %113
  %173 = add nuw nsw i32 %2, 41, !dbg !462
  %174 = load i32, ptr %0, align 8, !dbg !463
  tail call void @BtlEvent_Raise(i32 noundef %174, i32 noundef %173) #8, !dbg !463
  br label %175, !dbg !465

175:                                              ; preds = %113, %172
  %176 = load i32, ptr %0, align 8, !dbg !465
  %177 = load i32, ptr %1, align 8, !dbg !467
  tail call void @Port_StoryPairedRushStarted(i32 noundef %176, i32 noundef %177, i32 noundef %2) #8, !dbg !468
  br label %178, !dbg !469

178:                                              ; preds = %175, %9, %13, %16, %19, %4
  %179 = phi i32 [ 0, %4 ], [ 0, %16 ], [ 0, %9 ], [ 0, %13 ], [ 1, %175 ], [ 0, %19 ], !dbg !212
  ret i32 %179, !dbg !470
}

; Function Attrs: noimplicitfloat
declare !dbg !471 dso_local i32 @Port_PowerArmorTier(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !474 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !480 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local i32 @BtlSuper_GetId(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !484 dso_local i32 @BtlSuper_GetStepCount(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !485 dso_local i32 @BtlSuper_GetThrowChara(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local i32 @BtlSuper_GetThrowCostume(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !487 dso_local i32 @BtlSuper_GetThrowGauge20(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local i32 @BtlSuper_GetUnk226(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local i32 @BtlSuper_GetUnk220(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !490 dso_local i32 @BtlSuper_GetLastStep(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !491 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !495 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !498 dso_local i32 @BtlSuper_GetUnk14D(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !499 dso_local float @BtlSuper_GetThrowAngleA(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !502 dso_local float @BtlSuper_GetThrowAngleB(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !503 dso_local i32 @BtlSuper_GetFlagsA(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !504 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !517 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !520 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !521 dso_local void @BtlChar_RaiseFirstClash(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !524 dso_local void @BtlEvent_Raise(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !527 dso_local void @Port_StoryPairedRushStarted(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_IsFacing(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !530 {
    #dbg_value(ptr %0, !534, !DIExpression(), !536)
    #dbg_value(float %1, !535, !DIExpression(), !536)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !537
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !539
  %5 = load float, ptr %4, align 4, !dbg !539
  %6 = fsub float %5, %1, !dbg !540
  %7 = tail call float @BtlUtil_WrapAngle(float noundef %6) #8, !dbg !541
  %8 = tail call float @llvm.fabs.f32(float %7), !dbg !542
  %9 = fcmp olt float %8, 0x3FF921FB40000000, !dbg !543
  %10 = zext i1 %9 to i32, !dbg !536
  ret i32 %10, !dbg !544
}

; Function Attrs: noimplicitfloat
declare !dbg !545 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !548 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !608
    #dbg_assign(i1 poison, !600, !DIExpression(), !608, ptr %4, !DIExpression(), !609)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !610
    #dbg_assign(i1 poison, !601, !DIExpression(), !610, ptr %5, !DIExpression(), !609)
    #dbg_value(ptr %0, !597, !DIExpression(), !609)
    #dbg_value(ptr %1, !598, !DIExpression(), !609)
    #dbg_value(ptr %2, !599, !DIExpression(), !609)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #9, !dbg !611
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #9, !dbg !612
    #dbg_value(i32 0, !602, !DIExpression(), !609)
    #dbg_value(i32 0, !603, !DIExpression(), !609)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !613
  %7 = load i32, ptr %6, align 4, !dbg !613
  %8 = icmp eq i32 %7, 0, !dbg !615
  br i1 %8, label %9, label %13, !dbg !616

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !617
  %11 = tail call float @Vec3_Length(ptr noundef nonnull %10) #8, !dbg !618
  %12 = fcmp olt float %11, 0x3F847AE140000000, !dbg !619
  br i1 %12, label %13, label %14, !dbg !620

13:                                               ; preds = %9, %3
    #dbg_value(i32 1, !602, !DIExpression(), !609)
  br label %14, !dbg !621

14:                                               ; preds = %13, %9
  %15 = phi i1 [ false, %13 ], [ true, %9 ], !dbg !609
    #dbg_value(i32 poison, !602, !DIExpression(), !609)
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !623
  %17 = load i32, ptr %16, align 4, !dbg !623
  %18 = icmp eq i32 %17, 1, !dbg !625
  br i1 %18, label %19, label %31, !dbg !626

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !627
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !627
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !628
  br i1 %22, label %31, label %23, !dbg !629

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !630
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !632
    #dbg_value(i32 %25, !606, !DIExpression(), !609)
  %26 = load i32, ptr addrspace(271) %21, align 4, !dbg !633
  %27 = tail call ptr @BtlChar_Get(i32 noundef %26) #8, !dbg !634
    #dbg_value(ptr addrspace(271) poison, !604, !DIExpression(), !609)
  switch i32 %25, label %31 [
    i32 0, label %36
    i32 1, label %36
    i32 2, label %28
    i32 3, label %28
    i32 4, label %28
  ], !dbg !635

28:                                               ; preds = %23, %23, %23
  %29 = tail call i32 @BtlSuper_GetHitDirKind(ptr noundef %27, i32 noundef %25) #8, !dbg !636
  %30 = icmp eq i32 %29, 3, !dbg !639
  br i1 %30, label %36, label %31, !dbg !640

31:                                               ; preds = %28, %23, %19, %14
    #dbg_value(i32 poison, !602, !DIExpression(), !609)
    #dbg_value(i32 poison, !603, !DIExpression(), !609)
  br i1 %15, label %41, label %32, !dbg !641

32:                                               ; preds = %31
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !643
  %34 = load i32, ptr %33, align 4, !dbg !643
  call void @BtlCharApi_GetNodePos(i32 noundef %34, i32 noundef 3, ptr noundef nonnull %5) #8, !dbg !645
  %35 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !646
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %5, ptr noundef nonnull %35) #8, !dbg !647
  br label %43, !dbg !648

36:                                               ; preds = %28, %23, %23
  call void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef nonnull %4) #8, !dbg !649
  %37 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef %0) #8, !dbg !652
  %38 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !653
  %39 = load float, ptr %38, align 4, !dbg !654
  %40 = fadd float %37, %39, !dbg !655
  store float %40, ptr %38, align 4, !dbg !656, !DIAssignID !657
    #dbg_assign(float %40, !600, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !657, ptr %38, !DIExpression(), !609)
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %4) #8, !dbg !658
  br label %43, !dbg !659

41:                                               ; preds = %31
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !660
  call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %42) #8, !dbg !662
  br label %43

43:                                               ; preds = %36, %41, %32
  %44 = load float, ptr %4, align 4, !dbg !663
  %45 = call float @llvm.fabs.f32(float %44), !dbg !665
  %46 = fcmp ogt float %45, 0x3F50624DC0000000, !dbg !666
  br i1 %46, label %52, label %47, !dbg !667

47:                                               ; preds = %43
  %48 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !668
  %49 = load float, ptr %48, align 4, !dbg !668
  %50 = call float @llvm.fabs.f32(float %49), !dbg !669
  %51 = fcmp ogt float %50, 0x3F50624DC0000000, !dbg !670
  br i1 %51, label %52, label %57, !dbg !671

52:                                               ; preds = %47, %43
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #8, !dbg !672
  %53 = load float, ptr %4, align 4, !dbg !674
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !675
  %55 = load float, ptr %54, align 4, !dbg !675
  %56 = call float @Port_atan2f(float noundef %53, float noundef %55) #8, !dbg !676
    #dbg_value(float %56, !607, !DIExpression(), !609)
  br label %63, !dbg !677

57:                                               ; preds = %47
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !678
  %59 = load float, ptr %58, align 4, !dbg !678
  %60 = call float @llvm.fabs.f32(float %59), !dbg !681
  %61 = fcmp ogt float %60, 0x3F50624DC0000000, !dbg !682
  br i1 %61, label %62, label %63, !dbg !683

62:                                               ; preds = %57
  call void @Vec3_Normalize(ptr noundef nonnull %4, ptr noundef nonnull %4) #8, !dbg !684
  br label %63, !dbg !686

63:                                               ; preds = %57, %62, %52
  %64 = phi float [ %56, %52 ], [ 0.000000e+00, %62 ], [ 0.000000e+00, %57 ], !dbg !687
    #dbg_value(float %64, !607, !DIExpression(), !609)
  %65 = icmp eq ptr %2, null, !dbg !688
  br i1 %65, label %67, label %66, !dbg !690

66:                                               ; preds = %63
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef nonnull %4) #8, !dbg !691
  br label %67, !dbg !693

67:                                               ; preds = %66, %63
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #9, !dbg !694
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #9, !dbg !694
  ret float %64, !dbg !695
}

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local i32 @BtlSuper_GetHitDirKind(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !703 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !709 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !712 dso_local float @BtlOpp_GetHalfHeightDiff(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !715 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_PlayHitSound(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !722 {
    #dbg_value(ptr %0, !726, !DIExpression(), !737)
    #dbg_value(ptr %1, !727, !DIExpression(), !737)
    #dbg_value(i32 %2, !728, !DIExpression(), !737)
  switch i32 %2, label %35 [
    i32 0, label %4
    i32 1, label %6
    i32 2, label %15
    i32 3, label %21
    i32 4, label %27
  ], !dbg !738

4:                                                ; preds = %3
  %5 = icmp eq ptr %0, null, !dbg !739
  br i1 %5, label %35, label %33, !dbg !741

6:                                                ; preds = %3
  %7 = icmp eq ptr %1, null, !dbg !742
  br i1 %7, label %13, label %8, !dbg !743

8:                                                ; preds = %6
    #dbg_value(float 1.500000e+03, !729, !DIExpression(), !744)
    #dbg_value(float 2.000000e+02, !734, !DIExpression(), !744)
  %9 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !745
  %10 = icmp eq i32 %9, 0, !dbg !745
  %11 = select i1 %10, i32 17, i32 27, !dbg !746
    #dbg_value(i32 %11, !735, !DIExpression(), !744)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !747
    #dbg_value(ptr %12, !736, !DIExpression(), !744)
  tail call void @BtlCharSnd_RequestAt(ptr noundef nonnull %12, i32 noundef 0, i32 noundef %11, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !748
  br label %13, !dbg !749

13:                                               ; preds = %8, %6
  %14 = icmp eq ptr %0, null, !dbg !750
  br i1 %14, label %35, label %33, !dbg !752

15:                                               ; preds = %3
  %16 = icmp eq ptr %1, null, !dbg !753
  br i1 %16, label %19, label %17, !dbg !755

17:                                               ; preds = %15
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !756
  tail call void @BtlCharSnd_RequestAt(ptr noundef nonnull %18, i32 noundef 0, i32 noundef 71, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !758
  br label %19, !dbg !759

19:                                               ; preds = %17, %15
  %20 = icmp eq ptr %0, null, !dbg !760
  br i1 %20, label %35, label %33, !dbg !762

21:                                               ; preds = %3
  %22 = icmp eq ptr %1, null, !dbg !763
  br i1 %22, label %25, label %23, !dbg !765

23:                                               ; preds = %21
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !766
  tail call void @BtlCharSnd_RequestAt(ptr noundef nonnull %24, i32 noundef 0, i32 noundef 74, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !768
  br label %25, !dbg !769

25:                                               ; preds = %23, %21
  %26 = icmp eq ptr %0, null, !dbg !770
  br i1 %26, label %35, label %33, !dbg !772

27:                                               ; preds = %3
  %28 = icmp eq ptr %1, null, !dbg !773
  br i1 %28, label %31, label %29, !dbg !775

29:                                               ; preds = %27
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !776
  tail call void @BtlCharSnd_RequestAt(ptr noundef nonnull %30, i32 noundef 0, i32 noundef 18, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !778
  br label %31, !dbg !779

31:                                               ; preds = %29, %27
  %32 = icmp eq ptr %0, null, !dbg !780
  br i1 %32, label %35, label %33, !dbg !782

33:                                               ; preds = %31, %25, %19, %13, %4
  %34 = phi i32 [ 3, %25 ], [ 1, %19 ], [ 0, %13 ], [ 0, %4 ], [ 3, %31 ]
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef %34) #8, !dbg !783
  br label %35, !dbg !784

35:                                               ; preds = %33, %31, %25, %19, %13, %4, %3
  ret void, !dbg !784
}

; Function Attrs: noimplicitfloat
declare !dbg !785 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !786 dso_local void @BtlCharSnd_RequestAt(ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_GuardBlast(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !789 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !816
    #dbg_assign(i1 poison, !795, !DIExpression(), !816, ptr %3, !DIExpression(), !817)
    #dbg_value(ptr %0, !793, !DIExpression(), !817)
    #dbg_value(ptr %1, !794, !DIExpression(), !817)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !818
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 68) #8, !dbg !819
  %5 = icmp eq i32 %4, 0, !dbg !821
  br i1 %5, label %6, label %73, !dbg !822

6:                                                ; preds = %2
  %7 = tail call i32 @BtlColl_GetGuardKind(ptr noundef %0) #8, !dbg !823
    #dbg_value(i32 %7, !796, !DIExpression(), !817)
  %8 = call float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef %1, ptr noundef nonnull %3) #10, !dbg !824
    #dbg_value(float %8, !797, !DIExpression(), !817)
  %9 = icmp eq i32 %7, 6, !dbg !825
  br i1 %9, label %22, label %10, !dbg !827

10:                                               ; preds = %6
  %11 = call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef %1) #8, !dbg !828
  %12 = and i32 %11, 1, !dbg !831
  %13 = icmp eq i32 %12, 0, !dbg !832
  br i1 %13, label %14, label %73, !dbg !833

14:                                               ; preds = %10
    #dbg_value(ptr %0, !534, !DIExpression(), !834)
    #dbg_value(float %8, !535, !DIExpression(), !834)
  %15 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !837
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !838
  %17 = load float, ptr %16, align 4, !dbg !838
  %18 = fsub float %17, %8, !dbg !839
  %19 = call float @BtlUtil_WrapAngle(float noundef %18) #8, !dbg !840
  %20 = call float @llvm.fabs.f32(float %19), !dbg !841
  %21 = fcmp uge float %20, 0x3FF921FB40000000, !dbg !842
  br i1 %21, label %22, label %73, !dbg !843

22:                                               ; preds = %14, %6
  %23 = call i32 @BtlKiBlast_GetGuardDamageOfHit(ptr noundef %1) #8, !dbg !844
    #dbg_value(i32 %23, !798, !DIExpression(), !817)
  %24 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !845
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !845
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 65, !dbg !847
  %27 = load i8, ptr addrspace(271) %26, align 1, !dbg !847
  %28 = icmp ugt i8 %27, 1, !dbg !848
  br i1 %28, label %29, label %32, !dbg !849

29:                                               ; preds = %22
  %30 = zext i8 %27 to i32, !dbg !850
  %31 = sdiv i32 %23, %30, !dbg !851
    #dbg_value(i32 %31, !798, !DIExpression(), !817)
  br label %32, !dbg !853

32:                                               ; preds = %29, %22
  %33 = phi i32 [ %31, %29 ], [ %23, %22 ], !dbg !817
    #dbg_value(i32 %33, !798, !DIExpression(), !817)
  switch i32 %7, label %34 [
    i32 5, label %73
    i32 0, label %73
  ], !dbg !854

34:                                               ; preds = %32
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !856
  %36 = load i16, ptr addrspace(271) %35, align 2, !dbg !856
  %37 = sext i16 %36 to i32, !dbg !858
  %38 = load i32, ptr %0, align 8, !dbg !859
  %39 = call i32 @Port_PowerArmorTier(i32 noundef %37, i32 noundef %38) #8, !dbg !860
  %40 = icmp sgt i32 %39, 1, !dbg !861
  br i1 %40, label %41, label %44, !dbg !862

41:                                               ; preds = %34
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !863
  store i32 2, ptr %42, align 8, !dbg !865
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 4072, !dbg !866
  store i32 3, ptr %43, align 8, !dbg !867
  br label %45, !dbg !868

44:                                               ; preds = %34
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 102) #8, !dbg !869
  br label %45

45:                                               ; preds = %44, %41
  %46 = load ptr addrspace(271), ptr %24, align 4, !dbg !870
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !871
  %48 = load i16, ptr addrspace(271) %47, align 2, !dbg !871
  %49 = sext i16 %48 to i32, !dbg !872
  %50 = call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %33, i32 noundef 12, i32 noundef %49) #8, !dbg !873
  %51 = call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %1) #8, !dbg !874
  switch i32 %51, label %56 [
    i32 2, label %60
    i32 3, label %52
  ], !dbg !875

52:                                               ; preds = %45
    #dbg_value(float 1.500000e+03, !800, !DIExpression(), !876)
    #dbg_value(float 2.000000e+02, !803, !DIExpression(), !876)
  %53 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !877
  %54 = icmp eq i32 %53, 0, !dbg !877
  %55 = select i1 %54, i32 13, i32 12, !dbg !878
    #dbg_value(i32 %55, !804, !DIExpression(), !876)
    #dbg_value(ptr %62, !805, !DIExpression(), !876)
  br label %60, !dbg !879

56:                                               ; preds = %45
    #dbg_value(float 1.500000e+03, !806, !DIExpression(), !880)
    #dbg_value(float 2.000000e+02, !808, !DIExpression(), !880)
  %57 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !881
  %58 = icmp eq i32 %57, 0, !dbg !881
  %59 = select i1 %58, i32 17, i32 27, !dbg !882
    #dbg_value(i32 %59, !809, !DIExpression(), !880)
    #dbg_value(ptr %62, !810, !DIExpression(), !880)
  br label %60, !dbg !883

60:                                               ; preds = %45, %56, %52
  %61 = phi i32 [ %59, %56 ], [ %55, %52 ], [ 66, %45 ]
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !884
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %62, i32 noundef 0, i32 noundef %61, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !884
    #dbg_value(float 0x3FB9999980000000, !799, !DIExpression(), !817)
  %63 = load ptr addrspace(271), ptr %24, align 4, !dbg !885
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !886
  %65 = load i16, ptr addrspace(271) %64, align 2, !dbg !886
  %66 = sext i16 %65 to i32, !dbg !887
  %67 = load i32, ptr %0, align 8, !dbg !888
  %68 = call i32 @Port_PowerArmorTier(i32 noundef %66, i32 noundef %67) #8, !dbg !889
  %69 = icmp slt i32 %68, 2, !dbg !890
  br i1 %69, label %70, label %72, !dbg !891

70:                                               ; preds = %60
  %71 = call float @BtlKiBlast_GetGuardPushOfHit(ptr noundef nonnull %1) #8, !dbg !892
    #dbg_value(float %71, !811, !DIExpression(), !893)
    #dbg_value(ptr %3, !814, !DIExpression(), !893)
    #dbg_value(ptr %0, !815, !DIExpression(), !893)
  call void @BtlMove_SetImpulseDir(ptr noundef nonnull %0, ptr noundef nonnull %3, float noundef %71) #8, !dbg !894
  br label %72, !dbg !895

72:                                               ; preds = %70, %60
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 3.000000e+00, float noundef 0x3FB9999980000000) #8, !dbg !896
  call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #8, !dbg !897
  br label %73, !dbg !898

73:                                               ; preds = %32, %32, %14, %10, %2, %72
  %74 = phi i32 [ 1, %72 ], [ 0, %2 ], [ 0, %10 ], [ 0, %14 ], [ 0, %32 ], [ 0, %32 ], !dbg !817
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !899
  ret i32 %74, !dbg !900
}

; Function Attrs: noimplicitfloat
declare !dbg !901 dso_local i32 @BtlColl_GetGuardKind(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !902 dso_local i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !905 dso_local i32 @BtlKiBlast_GetGuardDamageOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !906 dso_local i32 @Port_CombatDamageFrom(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !911 dso_local i32 @BtlKiBlast_GetTypeOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !912 dso_local float @BtlKiBlast_GetGuardPushOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !915 dso_local void @BtlMove_SetImpulseDir(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !918 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !921 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_GuardStrike(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !922 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !941
    #dbg_assign(i1 poison, !926, !DIExpression(), !941, ptr %3, !DIExpression(), !942)
    #dbg_value(ptr %0, !924, !DIExpression(), !942)
    #dbg_value(ptr %1, !925, !DIExpression(), !942)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !943
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 69) #8, !dbg !944
  %5 = icmp eq i32 %4, 0, !dbg !946
  br i1 %5, label %6, label %54, !dbg !947

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !948
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !948
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !950
  br i1 %9, label %54, label %10, !dbg !951

10:                                               ; preds = %6
  %11 = tail call i32 @BtlColl_GetGuardKind(ptr noundef %0) #8, !dbg !952
    #dbg_value(i32 %11, !927, !DIExpression(), !942)
  %12 = call float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %3) #10, !dbg !953
    #dbg_value(float %12, !931, !DIExpression(), !942)
  %13 = icmp eq i32 %11, 6, !dbg !954
  br i1 %13, label %22, label %14, !dbg !956

14:                                               ; preds = %10
    #dbg_value(ptr %0, !534, !DIExpression(), !957)
    #dbg_value(float %12, !535, !DIExpression(), !957)
  %15 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !961
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 20, !dbg !962
  %17 = load float, ptr %16, align 4, !dbg !962
  %18 = fsub float %17, %12, !dbg !963
  %19 = call float @BtlUtil_WrapAngle(float noundef %18) #8, !dbg !964
  %20 = call float @llvm.fabs.f32(float %19), !dbg !965
  %21 = fcmp uge float %20, 0x3FF921FB40000000, !dbg !966
  br i1 %21, label %22, label %54, !dbg !967

22:                                               ; preds = %14, %10
  %23 = load ptr addrspace(271), ptr %7, align 4, !dbg !968
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !969
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !970
    #dbg_value(i32 %25, !929, !DIExpression(), !942)
  %26 = load i32, ptr addrspace(271) %23, align 4, !dbg !971
  %27 = call ptr @BtlChar_Get(i32 noundef %26) #8, !dbg !972
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !973
    #dbg_value(ptr addrspace(271) %28, !928, !DIExpression(), !942)
  %29 = call i32 @BtlSkill_GetFlags(ptr noundef %27, i32 noundef %25) #8, !dbg !974
  %30 = and i32 %29, 2097152, !dbg !976
  %31 = icmp eq i32 %30, 0, !dbg !977
  br i1 %31, label %32, label %54, !dbg !978

32:                                               ; preds = %22
  %33 = call i32 @BtlSkill_GetGuardDamage(ptr noundef %27, i32 noundef %25, i32 noundef 0) #8, !dbg !979
    #dbg_value(i32 %33, !930, !DIExpression(), !942)
  switch i32 %11, label %34 [
    i32 5, label %54
    i32 0, label %54
  ], !dbg !980

34:                                               ; preds = %32
  %35 = load i32, ptr addrspace(271) %28, align 8, !dbg !982
  %36 = load i32, ptr %0, align 8, !dbg !984
  %37 = call i32 @Port_PowerArmorTier(i32 noundef %35, i32 noundef %36) #8, !dbg !985
  %38 = icmp sgt i32 %37, 1, !dbg !986
  br i1 %38, label %39, label %42, !dbg !987

39:                                               ; preds = %34
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !988
  store i32 2, ptr %40, align 8, !dbg !990
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 4072, !dbg !991
  store i32 3, ptr %41, align 8, !dbg !992
  br label %43, !dbg !993

42:                                               ; preds = %34
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 102) #8, !dbg !994
  br label %43

43:                                               ; preds = %42, %39
  %44 = load i32, ptr addrspace(271) %28, align 8, !dbg !995
  %45 = call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %33, i32 noundef 12, i32 noundef %44) #8, !dbg !996
    #dbg_value(float 0x3FC9999980000000, !932, !DIExpression(), !942)
  %46 = call i32 @BtlSkill_GetHitSound(ptr noundef %27, i32 noundef %25) #8, !dbg !997
    #dbg_value(i32 %46, !933, !DIExpression(), !998)
    #dbg_value(ptr %1, !935, !DIExpression(), !998)
  call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %1, i32 noundef %46) #10, !dbg !999
  %47 = load i32, ptr addrspace(271) %28, align 8, !dbg !1000
  %48 = load i32, ptr %0, align 8, !dbg !1001
  %49 = call i32 @Port_PowerArmorTier(i32 noundef %47, i32 noundef %48) #8, !dbg !1002
  %50 = icmp slt i32 %49, 2, !dbg !1003
  br i1 %50, label %51, label %53, !dbg !1004

51:                                               ; preds = %43
  %52 = call float @BtlSkill_GetGuardPush(ptr noundef %27, i32 noundef %25) #8, !dbg !1005
    #dbg_value(float %52, !936, !DIExpression(), !1006)
    #dbg_value(ptr %3, !939, !DIExpression(), !1006)
    #dbg_value(ptr %0, !940, !DIExpression(), !1006)
  call void @BtlMove_SetImpulseDir(ptr noundef nonnull %0, ptr noundef nonnull %3, float noundef %52) #8, !dbg !1007
  br label %53, !dbg !1008

53:                                               ; preds = %51, %43
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 3.000000e+00, float noundef 0x3FC9999980000000) #8, !dbg !1009
  call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FC9999980000000) #8, !dbg !1010
  br label %54, !dbg !1011

54:                                               ; preds = %32, %32, %22, %14, %6, %2, %53
  %55 = phi i32 [ 1, %53 ], [ 0, %2 ], [ 0, %6 ], [ 0, %14 ], [ 0, %22 ], [ 0, %32 ], [ 0, %32 ], !dbg !942
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1012
  ret i32 %55, !dbg !1013
}

; Function Attrs: noimplicitfloat
declare !dbg !1014 dso_local i32 @BtlSkill_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1017 dso_local i32 @BtlSkill_GetGuardDamage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1020 dso_local i32 @BtlSkill_GetHitSound(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local float @BtlSkill_GetGuardPush(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_GuardRush(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1022 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1062
    #dbg_assign(i1 poison, !1026, !DIExpression(), !1062, ptr %3, !DIExpression(), !1063)
    #dbg_value(ptr %0, !1024, !DIExpression(), !1063)
    #dbg_value(ptr %1, !1025, !DIExpression(), !1063)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1064
    #dbg_value(i32 0, !1027, !DIExpression(), !1063)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 70) #8, !dbg !1065
  %5 = icmp eq i32 %4, 0, !dbg !1067
  br i1 %5, label %6, label %110, !dbg !1068

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !1069
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1069
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1071
  br i1 %9, label %110, label %10, !dbg !1072

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1073
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1074
    #dbg_value(i32 %12, !1029, !DIExpression(), !1063)
  %13 = load i32, ptr addrspace(271) %8, align 4, !dbg !1075
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #8, !dbg !1076
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !1077
    #dbg_value(ptr addrspace(271) %15, !1028, !DIExpression(), !1063)
  %16 = tail call i32 @BtlColl_GetGuardKind(ptr noundef %0) #8, !dbg !1078
    #dbg_value(i32 %16, !1030, !DIExpression(), !1063)
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !1079
  %18 = load i32, ptr %17, align 4, !dbg !1079
  %19 = lshr i32 %18, 4, !dbg !1080
  %20 = and i32 %19, 1, !dbg !1081
    #dbg_value(i32 %20, !1031, !DIExpression(), !1063)
  %21 = tail call i32 @BtlSuper_GetReact(ptr noundef %14, i32 noundef %12) #8, !dbg !1082
  switch i32 %21, label %31 [
    i32 29, label %22
    i32 30, label %22
    i32 34, label %22
  ], !dbg !1083

22:                                               ; preds = %10, %10, %10
  %23 = tail call i32 @BtlParam_GetUnk2(ptr noundef %0) #8, !dbg !1084
  %24 = icmp eq i32 %23, 4, !dbg !1085
  br i1 %24, label %25, label %31, !dbg !1086

25:                                               ; preds = %22
  %26 = tail call i32 @BtlSuper_GetFlags(ptr noundef %14, i32 noundef %12) #8, !dbg !1087
  %27 = and i32 %26, 134217728, !dbg !1088
  %28 = icmp eq i32 %27, 0, !dbg !1089
  br i1 %28, label %29, label %31, !dbg !1090

29:                                               ; preds = %25
  %30 = tail call i32 @BtlSuper_GetHitSound(ptr noundef %14, i32 noundef %12, i32 noundef %20) #8, !dbg !1091
    #dbg_value(i32 %30, !1035, !DIExpression(), !1092)
    #dbg_value(ptr %1, !1040, !DIExpression(), !1092)
  tail call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %1, i32 noundef %30) #10, !dbg !1093
  br label %110, !dbg !1094

31:                                               ; preds = %22, %25, %10
  %32 = phi i1 [ false, %10 ], [ true, %25 ], [ true, %22 ], !dbg !1063
    #dbg_value(i32 poison, !1027, !DIExpression(), !1063)
  %33 = tail call i32 @BtlSuper_GetId(ptr noundef %14, i32 noundef %12) #8, !dbg !1095
  %34 = icmp eq i32 %33, 725, !dbg !1096
  br i1 %34, label %35, label %40, !dbg !1097

35:                                               ; preds = %31
  %36 = tail call float @BtlParam_GetUnkC7Scale(ptr noundef %0) #8, !dbg !1098
  %37 = fcmp olt float %36, 0x3F50624DC0000000, !dbg !1099
  br i1 %37, label %38, label %40, !dbg !1100

38:                                               ; preds = %35
  %39 = tail call i32 @BtlSuper_GetHitSound(ptr noundef %14, i32 noundef %12, i32 noundef %20) #8, !dbg !1101
    #dbg_value(i32 %39, !1041, !DIExpression(), !1102)
    #dbg_value(ptr %1, !1047, !DIExpression(), !1102)
  tail call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %1, i32 noundef %39) #10, !dbg !1103
  br label %110, !dbg !1104

40:                                               ; preds = %35, %31
  %41 = call float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %3) #10, !dbg !1105
    #dbg_value(float %41, !1033, !DIExpression(), !1063)
  %42 = icmp ne i32 %16, 6, !dbg !1106
  br i1 %42, label %43, label %51, !dbg !1108

43:                                               ; preds = %40
    #dbg_value(ptr %0, !534, !DIExpression(), !1109)
    #dbg_value(float %41, !535, !DIExpression(), !1109)
  %44 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1113
  %45 = getelementptr inbounds nuw i8, ptr %44, i64 20, !dbg !1114
  %46 = load float, ptr %45, align 4, !dbg !1114
  %47 = fsub float %46, %41, !dbg !1115
  %48 = call float @BtlUtil_WrapAngle(float noundef %47) #8, !dbg !1116
  %49 = call float @llvm.fabs.f32(float %48), !dbg !1117
  %50 = fcmp uge float %49, 0x3FF921FB40000000, !dbg !1118
  br i1 %50, label %51, label %110, !dbg !1119

51:                                               ; preds = %43, %40
  %52 = call i32 @BtlSuper_GetFlags(ptr noundef %14, i32 noundef %12) #8, !dbg !1120
  %53 = and i32 %52, 1, !dbg !1122
  %54 = icmp ne i32 %53, 0, !dbg !1123
  %55 = or i1 %42, %32
  %56 = and i1 %55, %54, !dbg !1124
  br i1 %56, label %110, label %57, !dbg !1124

57:                                               ; preds = %51
  %58 = call i32 @BtlSuper_GetType(ptr noundef %14, i32 noundef %12) #8, !dbg !1125
  %59 = and i32 %58, 2, !dbg !1127
  %60 = icmp eq i32 %59, 0, !dbg !1128
  br i1 %60, label %70, label %61, !dbg !1129

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 3652, !dbg !1130
  %63 = load float, ptr addrspace(271) %62, align 4, !dbg !1130
  %64 = fcmp ult float %63, 0x3FEFFF2E40000000, !dbg !1131
  br i1 %64, label %70, label %65, !dbg !1132

65:                                               ; preds = %61
  %66 = call i32 @BtlSuper_GetFlags(ptr noundef %14, i32 noundef %12) #8, !dbg !1133
  %67 = and i32 %66, 2, !dbg !1134
  %68 = icmp ne i32 %67, 0, !dbg !1135
  %69 = and i1 %42, %68, !dbg !1136
  br i1 %69, label %110, label %70, !dbg !1136

70:                                               ; preds = %65, %61, %57
  switch i32 %16, label %71 [
    i32 5, label %110
    i32 0, label %110
  ], !dbg !1137

71:                                               ; preds = %70
  %72 = load i32, ptr addrspace(271) %15, align 8, !dbg !1139
  %73 = load i32, ptr %0, align 8, !dbg !1141
  %74 = call i32 @Port_PowerArmorTier(i32 noundef %72, i32 noundef %73) #8, !dbg !1142
  %75 = icmp sgt i32 %74, 1, !dbg !1143
  br i1 %75, label %76, label %79, !dbg !1144

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1145
  store i32 2, ptr %77, align 8, !dbg !1147
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 4072, !dbg !1148
  store i32 3, ptr %78, align 8, !dbg !1149
  br label %83, !dbg !1150

79:                                               ; preds = %71
  %80 = call i32 @BtlSuper_GetGuardKind(ptr noundef %14, i32 noundef %12) #8, !dbg !1151
  switch i32 %80, label %83 [
    i32 0, label %81
    i32 1, label %82
  ], !dbg !1152

81:                                               ; preds = %79
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 102) #8, !dbg !1153
  br label %83, !dbg !1155

82:                                               ; preds = %79
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 103) #8, !dbg !1156
  br label %83, !dbg !1157

83:                                               ; preds = %81, %82, %79, %76
  %84 = load i32, ptr addrspace(271) %15, align 8, !dbg !1158
    #dbg_value(i32 %84, !1048, !DIExpression(), !1159)
  %85 = call i32 @BtlSuper_GetDamage(ptr noundef %14, i32 noundef %12, i32 noundef 1, i32 noundef 0) #8, !dbg !1160
    #dbg_value(i32 %85, !1050, !DIExpression(), !1159)
    #dbg_value(ptr %0, !1051, !DIExpression(), !1159)
  %86 = call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %85, i32 noundef 12, i32 noundef %84) #8, !dbg !1161
  %87 = call i32 @BtlSuper_GetHitSound(ptr noundef %14, i32 noundef %12, i32 noundef %20) #8, !dbg !1162
    #dbg_value(i32 %87, !1052, !DIExpression(), !1163)
    #dbg_value(ptr %1, !1054, !DIExpression(), !1163)
  call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %1, i32 noundef %87) #10, !dbg !1164
  %88 = icmp eq i32 %20, 0, !dbg !1165
  br i1 %88, label %96, label %89, !dbg !1166

89:                                               ; preds = %83
  %90 = load i32, ptr addrspace(271) %15, align 8, !dbg !1167
  %91 = load i32, ptr %0, align 8, !dbg !1168
  %92 = call i32 @Port_PowerArmorTier(i32 noundef %90, i32 noundef %91) #8, !dbg !1169
  %93 = icmp slt i32 %92, 2, !dbg !1170
  br i1 %93, label %94, label %96, !dbg !1171

94:                                               ; preds = %89
  %95 = call float @BtlSuper_GetGuardPush(ptr noundef %14, i32 noundef %12) #8, !dbg !1172
    #dbg_value(float %95, !1055, !DIExpression(), !1173)
    #dbg_value(ptr %3, !1060, !DIExpression(), !1173)
    #dbg_value(ptr %0, !1061, !DIExpression(), !1173)
  call void @BtlMove_SetImpulseDir(ptr noundef nonnull %0, ptr noundef nonnull %3, float noundef %95) #8, !dbg !1174
  br label %96, !dbg !1175

96:                                               ; preds = %89, %94, %83
    #dbg_value(float 0x3FD3333320000000, !1034, !DIExpression(), !1063)
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 5.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1176
  call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1177
  %97 = call i32 @BtlSuper_GetRecoilDamage(ptr noundef %14, i32 noundef %12) #8, !dbg !1178
    #dbg_value(i32 %97, !1032, !DIExpression(), !1063)
  %98 = icmp sgt i32 %97, 0, !dbg !1179
  br i1 %98, label %99, label %103, !dbg !1181

99:                                               ; preds = %96
  %100 = call i32 @BtlMember_Damage(ptr noundef %14, i32 noundef %97, i32 noundef 1067) #8, !dbg !1182
  %101 = icmp eq i32 %100, 0, !dbg !1185
  br i1 %101, label %103, label %102, !dbg !1186

102:                                              ; preds = %99
  call void @BtlChar_SetFlag(ptr noundef %14, i32 noundef 149) #8, !dbg !1187
  br label %103, !dbg !1189

103:                                              ; preds = %99, %102, %96
  switch i32 %12, label %110 [
    i32 2, label %104
    i32 3, label %106
    i32 4, label %108
  ], !dbg !1190

104:                                              ; preds = %103
  %105 = load i32, ptr %0, align 8, !dbg !1191
  call void @BtlEvent_Raise(i32 noundef %105, i32 noundef 46) #8, !dbg !1193
  br label %110, !dbg !1194

106:                                              ; preds = %103
  %107 = load i32, ptr %0, align 8, !dbg !1195
  call void @BtlEvent_Raise(i32 noundef %107, i32 noundef 47) #8, !dbg !1196
  br label %110, !dbg !1197

108:                                              ; preds = %103
  %109 = load i32, ptr %0, align 8, !dbg !1198
  call void @BtlEvent_Raise(i32 noundef %109, i32 noundef 48) #8, !dbg !1199
  br label %110, !dbg !1200

110:                                              ; preds = %104, %106, %108, %103, %70, %70, %65, %51, %43, %6, %2, %38, %29
  %111 = phi i32 [ 1, %29 ], [ 0, %2 ], [ 1, %38 ], [ 0, %6 ], [ 0, %43 ], [ 0, %51 ], [ 0, %65 ], [ 0, %70 ], [ 0, %70 ], [ 1, %103 ], [ 1, %108 ], [ 1, %106 ], [ 1, %104 ], !dbg !1063
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1201
  ret i32 %111, !dbg !1202
}

; Function Attrs: noimplicitfloat
declare !dbg !1203 dso_local i32 @BtlSuper_GetReact(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1204 dso_local i32 @BtlParam_GetUnk2(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1206 dso_local i32 @BtlSuper_GetHitSound(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1207 dso_local float @BtlParam_GetUnkC7Scale(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local i32 @BtlSuper_GetType(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1209 dso_local i32 @BtlSuper_GetGuardKind(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1210 dso_local i32 @BtlSuper_GetDamage(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1213 dso_local float @BtlSuper_GetGuardPush(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1214 dso_local i32 @BtlSuper_GetRecoilDamage(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local i32 @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_HitByBlast(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1216 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1291
    #dbg_assign(i1 poison, !1220, !DIExpression(), !1291, ptr %3, !DIExpression(), !1292)
    #dbg_value(ptr %0, !1218, !DIExpression(), !1292)
    #dbg_value(ptr %1, !1219, !DIExpression(), !1292)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1293
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1294
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1295
    #dbg_value(ptr addrspace(271) %5, !1221, !DIExpression(), !1292)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !1296
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !1296
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1298
  br i1 %8, label %193, label %9, !dbg !1299

9:                                                ; preds = %2
  %10 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !1300
  %11 = tail call i32 @BtlAnim_GetFlags(i32 noundef %10) #8, !dbg !1301
    #dbg_value(i32 %11, !1261, !DIExpression(), !1292)
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 68) #8, !dbg !1302
  %13 = icmp eq i32 %12, 0, !dbg !1304
  br i1 %13, label %22, label %14, !dbg !1305

14:                                               ; preds = %9
  %15 = load ptr addrspace(271), ptr %6, align 4, !dbg !1306
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !1307
  %17 = load i16, ptr addrspace(271) %16, align 2, !dbg !1307
  %18 = sext i16 %17 to i32, !dbg !1308
  %19 = load i32, ptr %0, align 8, !dbg !1309
  %20 = tail call i32 @Port_GrabThirdParty(i32 noundef %18, i32 noundef %19) #8, !dbg !1310
  %21 = icmp eq i32 %20, 0, !dbg !1311
  br i1 %21, label %193, label %22, !dbg !1312

22:                                               ; preds = %14, %9
  %23 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #8, !dbg !1313
  %24 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %23) #8, !dbg !1315
  %25 = icmp eq i32 %24, 0, !dbg !1316
  br i1 %25, label %26, label %193, !dbg !1317

26:                                               ; preds = %22
  %27 = load ptr addrspace(271), ptr %6, align 4, !dbg !1318
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 16, !dbg !1319
  %29 = load i16, ptr addrspace(271) %28, align 2, !dbg !1319
  %30 = sext i16 %29 to i32, !dbg !1320
  %31 = tail call ptr @BtlChar_Get(i32 noundef %30) #8, !dbg !1321
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !1322
    #dbg_value(ptr addrspace(271) %32, !1262, !DIExpression(), !1292)
  %33 = call float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %3) #10, !dbg !1323
    #dbg_value(float %33, !1263, !DIExpression(), !1292)
    #dbg_value(ptr %0, !534, !DIExpression(), !1324)
    #dbg_value(float %33, !535, !DIExpression(), !1324)
  %34 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1326
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 20, !dbg !1327
  %36 = load float, ptr %35, align 4, !dbg !1327
  %37 = fsub float %36, %33, !dbg !1328
  %38 = call float @BtlUtil_WrapAngle(float noundef %37) #8, !dbg !1329
  %39 = call float @llvm.fabs.f32(float %38), !dbg !1330
  %40 = fcmp olt float %39, 0x3FF921FB40000000, !dbg !1331
  %41 = zext i1 %40 to i32, !dbg !1324
    #dbg_value(i32 %41, !1264, !DIExpression(), !1292)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 3608, !dbg !1332
  %43 = load i32, ptr %42, align 8, !dbg !1332
  %44 = icmp sgt i32 %43, 0, !dbg !1334
  br i1 %44, label %136, label %45, !dbg !1335

45:                                               ; preds = %26
  %46 = and i32 %11, 16384, !dbg !1336
  %47 = icmp eq i32 %46, 0, !dbg !1338
  br i1 %47, label %48, label %51, !dbg !1339

48:                                               ; preds = %45
  %49 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #8, !dbg !1340
  %50 = icmp eq i32 %49, 223, !dbg !1341
  br i1 %50, label %51, label %53, !dbg !1342

51:                                               ; preds = %48, %45
  %52 = call i32 @BtlKiBlast_GetReactS4000OfHit(ptr noundef nonnull %1) #8, !dbg !1343
    #dbg_value(i32 %52, !1265, !DIExpression(), !1292)
  br label %136, !dbg !1345

53:                                               ; preds = %48
  %54 = and i32 %11, 2048, !dbg !1346
  %55 = icmp eq i32 %54, 0, !dbg !1348
  br i1 %55, label %58, label %56, !dbg !1349

56:                                               ; preds = %53
  %57 = call i32 @BtlKiBlast_GetReactS800OfHit(ptr noundef nonnull %1) #8, !dbg !1350
    #dbg_value(i32 %57, !1265, !DIExpression(), !1292)
  br label %136, !dbg !1352

58:                                               ; preds = %53
  %59 = and i32 %11, 512, !dbg !1353
  %60 = icmp eq i32 %59, 0, !dbg !1355
  br i1 %60, label %63, label %61, !dbg !1356

61:                                               ; preds = %58
  %62 = call i32 @BtlKiBlast_GetReactS200OfHit(ptr noundef nonnull %1) #8, !dbg !1357
    #dbg_value(i32 %62, !1265, !DIExpression(), !1292)
  br label %136, !dbg !1359

63:                                               ; preds = %58
    #dbg_value(i32 0, !1266, !DIExpression(), !1292)
  %64 = call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #8, !dbg !1360
  %65 = lshr i32 %64, 2, !dbg !1363
  %66 = and i32 %65, 1, !dbg !1363
    #dbg_value(i32 %66, !1266, !DIExpression(), !1292)
  %67 = call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #8, !dbg !1364
  %68 = shl i32 %67, 28, !dbg !1366
  %69 = ashr i32 %68, 31, !dbg !1366
  %70 = add nsw i32 %69, %66, !dbg !1366
    #dbg_value(i32 %70, !1266, !DIExpression(), !1292)
  %71 = call i32 @BtlParam_GetFlags(ptr noundef %31) #8, !dbg !1367
  %72 = shl i32 %71, 29, !dbg !1369
  %73 = ashr i32 %72, 31, !dbg !1369
  %74 = add nsw i32 %70, %73, !dbg !1369
    #dbg_value(i32 %74, !1266, !DIExpression(), !1292)
  %75 = call i32 @BtlParam_GetFlags(ptr noundef %31) #8, !dbg !1370
  %76 = lshr i32 %75, 3, !dbg !1372
  %77 = and i32 %76, 1, !dbg !1372
  %78 = add nsw i32 %74, %77, !dbg !1372
    #dbg_value(i32 %78, !1266, !DIExpression(), !1292)
  %79 = call i32 @BtlAct_TestPoweredSkill(ptr noundef nonnull %0, i32 noundef 64) #8, !dbg !1373
  %80 = icmp ne i32 %79, 0, !dbg !1375
  %81 = zext i1 %80 to i32, !dbg !1376
  %82 = add nsw i32 %78, %81, !dbg !1376
    #dbg_value(i32 %82, !1266, !DIExpression(), !1292)
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 3604, !dbg !1377
  %84 = load i32, ptr %83, align 4, !dbg !1377
  %85 = icmp sgt i32 %84, 0, !dbg !1379
  %86 = zext i1 %85 to i32, !dbg !1380
  %87 = add nsw i32 %82, %86, !dbg !1380
    #dbg_value(i32 %87, !1266, !DIExpression(), !1292)
  %88 = call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 69) #8, !dbg !1381
  %89 = icmp ne i32 %88, 0, !dbg !1383
  %90 = zext i1 %89 to i32, !dbg !1384
  %91 = add nsw i32 %87, %90, !dbg !1384
    #dbg_value(i32 %91, !1266, !DIExpression(), !1292)
  %92 = call i32 @BtlAct_TestPoweredSkill(ptr noundef %31, i32 noundef 256) #8, !dbg !1385
  %93 = icmp ne i32 %92, 0, !dbg !1387
  %94 = sext i1 %93 to i32, !dbg !1388
  %95 = add nsw i32 %91, %94, !dbg !1388
    #dbg_value(i32 %95, !1266, !DIExpression(), !1292)
  %96 = call i32 @BtlMember_HasAbility(ptr noundef %31, i32 noundef 71) #8, !dbg !1389
  %97 = icmp eq i32 %96, 0, !dbg !1391
  br i1 %97, label %100, label %98, !dbg !1392

98:                                               ; preds = %63
  %99 = add nsw i32 %95, -1, !dbg !1393
    #dbg_value(i32 %99, !1266, !DIExpression(), !1292)
  br label %108, !dbg !1395

100:                                              ; preds = %63
  %101 = call i32 @BtlMember_HasAbility(ptr noundef %31, i32 noundef 112) #8, !dbg !1396
  %102 = icmp eq i32 %101, 0, !dbg !1398
  br i1 %102, label %108, label %103, !dbg !1399

103:                                              ; preds = %100
  %104 = call i32 @BtlChar_TestFlag(ptr noundef %31, i32 noundef 6) #8, !dbg !1400
  %105 = icmp ne i32 %104, 0, !dbg !1403
  %106 = sext i1 %105 to i32, !dbg !1404
  %107 = add nsw i32 %95, %106, !dbg !1404
  br label %108, !dbg !1404

108:                                              ; preds = %103, %100, %98
  %109 = phi i32 [ %99, %98 ], [ %95, %100 ], [ %107, %103 ], !dbg !1405
    #dbg_value(i32 %109, !1266, !DIExpression(), !1292)
  %110 = icmp sgt i32 %109, 0, !dbg !1406
  br i1 %110, label %111, label %115, !dbg !1408

111:                                              ; preds = %108
  %112 = call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef nonnull %1) #8, !dbg !1409
  %113 = and i32 %112, 16, !dbg !1410
  %114 = icmp eq i32 %113, 0, !dbg !1411
  br i1 %114, label %115, label %136, !dbg !1412

115:                                              ; preds = %111, %108
  %116 = and i32 %11, 256, !dbg !1413
  %117 = icmp eq i32 %116, 0, !dbg !1415
  br i1 %117, label %134, label %118, !dbg !1416

118:                                              ; preds = %115
  %119 = call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef nonnull %1) #8, !dbg !1417
  %120 = and i32 %119, 16, !dbg !1418
  %121 = icmp eq i32 %120, 0, !dbg !1419
  br i1 %121, label %134, label %122, !dbg !1420

122:                                              ; preds = %118
  %123 = call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef 1, i32 noundef 0, i32 noundef 3) #8, !dbg !1421
  %124 = icmp eq i32 %123, 0, !dbg !1424
  br i1 %124, label %136, label %125, !dbg !1425

125:                                              ; preds = %122
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3245, !dbg !1426
  %127 = load i8, ptr addrspace(271) %126, align 1, !dbg !1426
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 3244, !dbg !1428
  %129 = load i8, ptr addrspace(271) %128, align 4, !dbg !1428
  %130 = xor i8 %129, %127, !dbg !1429
  %131 = icmp eq i8 %130, -1, !dbg !1429
  br i1 %131, label %132, label %136, !dbg !1430

132:                                              ; preds = %125
  %133 = call i32 @BtlKiBlast_GetReactOfHit(ptr noundef nonnull %1) #8, !dbg !1431
    #dbg_value(i32 %133, !1265, !DIExpression(), !1292)
  br label %136

134:                                              ; preds = %118, %115
  %135 = call i32 @BtlKiBlast_GetReactOfHit(ptr noundef nonnull %1) #8, !dbg !1433
    #dbg_value(i32 %135, !1265, !DIExpression(), !1292)
  br label %136

136:                                              ; preds = %125, %122, %111, %26, %51, %61, %134, %132, %56
  %137 = phi i32 [ %135, %134 ], [ %52, %51 ], [ %57, %56 ], [ %62, %61 ], [ 2, %26 ], [ 2, %111 ], [ 2, %122 ], [ %133, %132 ], [ 2, %125 ], !dbg !1435
    #dbg_value(i32 %137, !1265, !DIExpression(), !1292)
  %138 = load i32, ptr addrspace(271) %32, align 8, !dbg !1436
  %139 = load i32, ptr %0, align 8, !dbg !1438
  %140 = call i32 @Port_PowerArmorTier(i32 noundef %138, i32 noundef %139) #8, !dbg !1439
  %141 = icmp sgt i32 %140, 1, !dbg !1440
    #dbg_value(i32 poison, !1265, !DIExpression(), !1292)
  %142 = icmp eq i32 %137, 2, !dbg !1441
  %143 = select i1 %141, i1 true, i1 %142, !dbg !1441
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1442
  %145 = addrspacecast ptr %144 to ptr addrspace(271), !dbg !1442
  br i1 %143, label %146, label %148, !dbg !1443

146:                                              ; preds = %136
    #dbg_value(ptr addrspace(271) %145, !1269, !DIExpression(), !1444)
  store i32 2, ptr addrspace(271) %145, align 4, !dbg !1445
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 56, !dbg !1446
  store i32 3, ptr addrspace(271) %147, align 4, !dbg !1447
  br label %158, !dbg !1448

148:                                              ; preds = %136
    #dbg_value(ptr addrspace(271) %145, !1273, !DIExpression(), !1449)
  store i32 %137, ptr addrspace(271) %145, align 4, !dbg !1450
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 24, !dbg !1451
  store i32 0, ptr addrspace(271) %149, align 4, !dbg !1452
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !1453
  store float 0.000000e+00, ptr %150, align 8, !dbg !1454
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !1455
  store float 0.000000e+00, ptr %151, align 4, !dbg !1456
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 28, !dbg !1457
  store float %33, ptr addrspace(271) %152, align 4, !dbg !1458
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 12, !dbg !1459
  store i32 %41, ptr addrspace(271) %153, align 4, !dbg !1460
  %154 = call float @BtlKiBlast_GetPushOfHit(ptr noundef nonnull %1) #8, !dbg !1461
    #dbg_value(float %154, !1275, !DIExpression(), !1462)
    #dbg_value(i32 %137, !1277, !DIExpression(), !1462)
  %155 = load i32, ptr %0, align 8, !dbg !1463
    #dbg_value(i32 %155, !1278, !DIExpression(), !1462)
  %156 = load i32, ptr addrspace(271) %32, align 8, !dbg !1464
    #dbg_value(i32 %156, !1279, !DIExpression(), !1462)
  call void @Port_GrabRecoil(i32 noundef %156, i32 noundef %155, i32 noundef %137, float noundef %154) #8, !dbg !1465
  %157 = call float @BtlKiBlast_GetPushOfHit(ptr noundef nonnull %1) #8, !dbg !1466
    #dbg_value(float %157, !1280, !DIExpression(), !1467)
    #dbg_value(ptr %3, !1282, !DIExpression(), !1467)
    #dbg_value(ptr %0, !1283, !DIExpression(), !1467)
  call void @BtlMove_SetImpulseDir(ptr noundef nonnull %0, ptr noundef nonnull %3, float noundef %157) #8, !dbg !1468
  call void @BtlChar_PlayVoice(ptr noundef nonnull %0, i32 noundef 0) #8, !dbg !1469
  br label %158

158:                                              ; preds = %148, %146
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 29) #8, !dbg !1470
  %159 = call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %1) #8, !dbg !1471
  %160 = icmp eq i32 %159, 2, !dbg !1472
  br i1 %160, label %165, label %161, !dbg !1473

161:                                              ; preds = %158
    #dbg_value(float 1.500000e+03, !1284, !DIExpression(), !1474)
    #dbg_value(float 2.000000e+02, !1288, !DIExpression(), !1474)
  %162 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1475
  %163 = icmp eq i32 %162, 0, !dbg !1475
  %164 = select i1 %163, i32 17, i32 27, !dbg !1476
    #dbg_value(i32 %164, !1289, !DIExpression(), !1474)
    #dbg_value(ptr %167, !1290, !DIExpression(), !1474)
  br label %165

165:                                              ; preds = %158, %161
  %166 = phi i32 [ %164, %161 ], [ 66, %158 ]
  %167 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !1477
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %167, i32 noundef 0, i32 noundef %166, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1477
  %168 = call i32 @BtlKiBlast_GetDamageOfHit(ptr noundef nonnull %1) #8, !dbg !1478
    #dbg_value(i32 %168, !1267, !DIExpression(), !1292)
  %169 = load ptr addrspace(271), ptr %6, align 4, !dbg !1479
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 65, !dbg !1481
  %171 = load i8, ptr addrspace(271) %170, align 1, !dbg !1481
  %172 = icmp ugt i8 %171, 1, !dbg !1482
  br i1 %172, label %173, label %176, !dbg !1483

173:                                              ; preds = %165
  %174 = zext i8 %171 to i32, !dbg !1484
  %175 = sdiv i32 %168, %174, !dbg !1485
    #dbg_value(i32 %175, !1267, !DIExpression(), !1292)
  br label %176, !dbg !1487

176:                                              ; preds = %173, %165
  %177 = phi i32 [ %175, %173 ], [ %168, %165 ], !dbg !1292
    #dbg_value(i32 %177, !1267, !DIExpression(), !1292)
    #dbg_value(float 0x3FB9999980000000, !1268, !DIExpression(), !1292)
  %178 = load i32, ptr addrspace(271) %32, align 8, !dbg !1488
  %179 = call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %177, i32 noundef 0, i32 noundef %178) #8, !dbg !1489
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 3.000000e+00, float noundef 0x3FB9999980000000) #8, !dbg !1490
  call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #8, !dbg !1491
  %180 = load ptr addrspace(271), ptr %6, align 4, !dbg !1492
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 24, !dbg !1493
  %182 = load i16, ptr addrspace(271) %181, align 2, !dbg !1494
  %183 = add i16 %182, -1, !dbg !1495
  %184 = icmp ult i16 %183, 3, !dbg !1495
  br i1 %184, label %185, label %189, !dbg !1495

185:                                              ; preds = %176
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 16, !dbg !1496
  %187 = load i16, ptr addrspace(271) %186, align 2, !dbg !1496
  %188 = sext i16 %187 to i32, !dbg !1498
  call void @BtlEvent_Raise(i32 noundef %188, i32 noundef 54) #8, !dbg !1499
  br label %189, !dbg !1500

189:                                              ; preds = %176, %185
  %190 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 147) #8, !dbg !1501
  %191 = icmp eq i32 %190, 0, !dbg !1503
  br i1 %191, label %192, label %193, !dbg !1504

192:                                              ; preds = %189
  call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 5) #8, !dbg !1505
  br label %193, !dbg !1507

193:                                              ; preds = %189, %192, %22, %14, %2
  %194 = phi i32 [ 0, %2 ], [ 0, %14 ], [ 1, %22 ], [ 1, %192 ], [ 1, %189 ], !dbg !1292
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1508
  ret i32 %194, !dbg !1509
}

; Function Attrs: noimplicitfloat
declare !dbg !1510 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1514 dso_local i32 @Port_GrabThirdParty(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1516 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1517 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1518 dso_local i32 @BtlKiBlast_GetReactS4000OfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1519 dso_local i32 @BtlKiBlast_GetReactS800OfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1520 dso_local i32 @BtlKiBlast_GetReactS200OfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1521 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1522 dso_local i32 @BtlAct_TestPoweredSkill(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1523 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1524 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1527 dso_local i32 @BtlKiBlast_GetReactOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1528 dso_local float @BtlKiBlast_GetPushOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1529 dso_local void @Port_GrabRecoil(i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1532 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1533 dso_local i32 @BtlKiBlast_GetDamageOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1534 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_HitByStrike(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1535 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1564
    #dbg_assign(i1 poison, !1539, !DIExpression(), !1564, ptr %3, !DIExpression(), !1565)
    #dbg_value(ptr %0, !1537, !DIExpression(), !1565)
    #dbg_value(ptr %1, !1538, !DIExpression(), !1565)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !1566
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 69) #8, !dbg !1567
  %5 = icmp eq i32 %4, 0, !dbg !1569
  br i1 %5, label %15, label %6, !dbg !1570

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !1571
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1571
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1572
  br i1 %9, label %113, label %10, !dbg !1573

10:                                               ; preds = %6
  %11 = load i32, ptr addrspace(271) %8, align 4, !dbg !1574
  %12 = load i32, ptr %0, align 8, !dbg !1575
  %13 = tail call i32 @Port_GrabThirdParty(i32 noundef %11, i32 noundef %12) #8, !dbg !1576
  %14 = icmp eq i32 %13, 0, !dbg !1577
  br i1 %14, label %113, label %15, !dbg !1578

15:                                               ; preds = %10, %2
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !1579
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1579
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1581
  br i1 %18, label %113, label %19, !dbg !1582

19:                                               ; preds = %15
  %20 = call float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %3) #10, !dbg !1583
    #dbg_value(float %20, !1540, !DIExpression(), !1565)
    #dbg_value(ptr %0, !534, !DIExpression(), !1584)
    #dbg_value(float %20, !535, !DIExpression(), !1584)
  %21 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1586
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 20, !dbg !1587
  %23 = load float, ptr %22, align 4, !dbg !1587
  %24 = fsub float %23, %20, !dbg !1588
  %25 = call float @BtlUtil_WrapAngle(float noundef %24) #8, !dbg !1589
  %26 = call float @llvm.fabs.f32(float %25), !dbg !1590
  %27 = fcmp olt float %26, 0x3FF921FB40000000, !dbg !1591
  %28 = zext i1 %27 to i32, !dbg !1584
    #dbg_value(i32 %28, !1541, !DIExpression(), !1565)
  %29 = load ptr addrspace(271), ptr %16, align 4, !dbg !1592
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !1593
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1594
    #dbg_value(i32 %31, !1543, !DIExpression(), !1565)
  %32 = load i32, ptr addrspace(271) %29, align 4, !dbg !1595
  %33 = call ptr @BtlChar_Get(i32 noundef %32) #8, !dbg !1596
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !1597
    #dbg_value(ptr addrspace(271) %34, !1542, !DIExpression(), !1565)
  %35 = call i32 @BtlSkill_GetHitDirKind(ptr noundef %33, i32 noundef %31) #8, !dbg !1598
  %36 = icmp eq i32 %35, 4, !dbg !1600
  br i1 %36, label %41, label %37, !dbg !1601

37:                                               ; preds = %19
  %38 = call float @BtlOpp_GetYawFromFacing(ptr noundef %33) #8, !dbg !1602
  %39 = call float @llvm.fabs.f32(float %38), !dbg !1605
  %40 = fcmp ogt float %39, 0x3FF921FB40000000, !dbg !1606
  br i1 %40, label %113, label %41, !dbg !1607

41:                                               ; preds = %37, %19
  %42 = call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !1608
  %43 = call i32 @BtlAnim_GetFlags(i32 noundef %42) #8, !dbg !1610
  %44 = and i32 %43, 2048, !dbg !1611
  %45 = icmp eq i32 %44, 0, !dbg !1612
  br i1 %45, label %48, label %46, !dbg !1613

46:                                               ; preds = %41
  %47 = call i32 @BtlSkill_GetReactS800(ptr noundef %33, i32 noundef %31) #8, !dbg !1614
    #dbg_value(i32 %47, !1544, !DIExpression(), !1565)
  br label %50, !dbg !1616

48:                                               ; preds = %41
  %49 = call i32 @BtlSkill_GetReact(ptr noundef %33, i32 noundef %31) #8, !dbg !1617
    #dbg_value(i32 %49, !1544, !DIExpression(), !1565)
  br label %50

50:                                               ; preds = %48, %46
  %51 = phi i32 [ %47, %46 ], [ %49, %48 ], !dbg !1619
    #dbg_value(i32 %51, !1544, !DIExpression(), !1565)
  %52 = icmp eq i32 %51, 0, !dbg !1620
  %53 = select i1 %52, i32 3, i32 %51, !dbg !1622
    #dbg_value(i32 %53, !1544, !DIExpression(), !1565)
  %54 = icmp eq i32 %53, 1, !dbg !1623
  br i1 %54, label %113, label %55, !dbg !1625

55:                                               ; preds = %50
  %56 = load i32, ptr addrspace(271) %34, align 8, !dbg !1626
  %57 = load i32, ptr %0, align 8, !dbg !1628
  %58 = call i32 @Port_PowerArmorTier(i32 noundef %56, i32 noundef %57) #8, !dbg !1629
  %59 = icmp slt i32 %58, 2, !dbg !1630
  %60 = select i1 %59, i32 %53, i32 2, !dbg !1630
    #dbg_value(i32 %60, !1544, !DIExpression(), !1565)
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1631
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !1632
    #dbg_value(ptr addrspace(271) %62, !1545, !DIExpression(), !1565)
  %63 = getelementptr inbounds nuw i8, ptr %0, i64 3608, !dbg !1633
  %64 = load i32, ptr %63, align 8, !dbg !1633
  %65 = icmp sgt i32 %64, 0, !dbg !1635
  %66 = select i1 %65, i32 2, i32 %60, !dbg !1636
    #dbg_value(i32 %66, !1544, !DIExpression(), !1565)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 28, !dbg !1637
  store float %20, ptr addrspace(271) %67, align 4, !dbg !1638
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 12, !dbg !1639
  store i32 %28, ptr addrspace(271) %68, align 4, !dbg !1640
  store i32 %66, ptr addrspace(271) %62, align 8, !dbg !1641
  %69 = icmp eq i32 %66, 2, !dbg !1642
  br i1 %69, label %100, label %70, !dbg !1643

70:                                               ; preds = %55
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 24, !dbg !1644
  store i32 0, ptr addrspace(271) %71, align 4, !dbg !1645
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !1646
  store float 0.000000e+00, ptr %72, align 8, !dbg !1647
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !1648
  store float 0.000000e+00, ptr %73, align 4, !dbg !1649
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 148) #8, !dbg !1650
  br i1 %27, label %77, label %74, !dbg !1651

74:                                               ; preds = %70
  %75 = fadd float %20, 0x400921FB40000000, !dbg !1653
  %76 = call float @BtlUtil_WrapAngle(float noundef %75) #8, !dbg !1655
  br label %77

77:                                               ; preds = %70, %74
  %78 = phi float [ %76, %74 ], [ %20, %70 ], !dbg !1656
  store float %78, ptr %72, align 8, !dbg !1656
  store float 0.000000e+00, ptr %73, align 4, !dbg !1656
  %79 = call float @BtlSkill_GetPush(ptr noundef %33, i32 noundef %31) #8, !dbg !1657
    #dbg_value(float %79, !1549, !DIExpression(), !1658)
    #dbg_value(i32 %66, !1553, !DIExpression(), !1658)
  %80 = load i32, ptr %0, align 8, !dbg !1659
    #dbg_value(i32 %80, !1554, !DIExpression(), !1658)
  %81 = load i32, ptr addrspace(271) %34, align 8, !dbg !1660
    #dbg_value(i32 %81, !1555, !DIExpression(), !1658)
  call void @Port_GrabRecoil(i32 noundef %81, i32 noundef %80, i32 noundef %66, float noundef %79) #8, !dbg !1661
  %82 = call float @BtlSkill_GetPush(ptr noundef %33, i32 noundef %31) #8, !dbg !1662
    #dbg_value(float %82, !1556, !DIExpression(), !1663)
    #dbg_value(ptr %3, !1558, !DIExpression(), !1663)
    #dbg_value(ptr %0, !1559, !DIExpression(), !1663)
  call void @BtlMove_SetImpulseDir(ptr noundef nonnull %0, ptr noundef nonnull %3, float noundef %82) #8, !dbg !1664
  %83 = add i32 %66, -23, !dbg !1665
  %84 = icmp ult i32 %83, 6, !dbg !1665
  br i1 %84, label %85, label %100, !dbg !1665

85:                                               ; preds = %77
  %86 = call i32 @BtlSkill_GetFrames(ptr noundef %33, i32 noundef %31) #8, !dbg !1666
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 4064, !dbg !1668
  store i32 %86, ptr %87, align 8, !dbg !1669
  %88 = call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 58) #8, !dbg !1670
  %89 = icmp eq i32 %88, 0, !dbg !1672
  br i1 %89, label %93, label %90, !dbg !1673

90:                                               ; preds = %85
  %91 = load i32, ptr %87, align 8, !dbg !1674
  %92 = sdiv i32 %91, 2, !dbg !1676
  store i32 %92, ptr %87, align 8, !dbg !1677
  br label %93, !dbg !1678

93:                                               ; preds = %90, %85
  %94 = call i32 @BtlMember_HasAbility(ptr noundef %33, i32 noundef 59) #8, !dbg !1679
  %95 = icmp eq i32 %94, 0, !dbg !1681
  br i1 %95, label %100, label %96, !dbg !1682

96:                                               ; preds = %93
  %97 = load i32, ptr %87, align 8, !dbg !1683
  %98 = sdiv i32 %97, 2, !dbg !1685
  %99 = add nsw i32 %98, %97, !dbg !1686
  store i32 %99, ptr %87, align 8, !dbg !1687
  br label %100, !dbg !1688

100:                                              ; preds = %77, %96, %93, %55
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 29) #8, !dbg !1689
    #dbg_value(i32 0, !1546, !DIExpression(), !1565)
  %101 = call i32 @BtlSkill_GetHitSound(ptr noundef %33, i32 noundef %31) #8, !dbg !1690
    #dbg_value(i32 %101, !1560, !DIExpression(), !1691)
    #dbg_value(ptr %1, !1562, !DIExpression(), !1691)
    #dbg_value(ptr %0, !1563, !DIExpression(), !1691)
  call void @BtlColl_PlayHitSound(ptr noundef nonnull %0, ptr noundef nonnull %1, i32 noundef %101) #10, !dbg !1692
  %102 = call i32 @BtlSkill_GetDamage(ptr noundef %33, i32 noundef %31, i32 noundef 0) #8, !dbg !1693
    #dbg_value(i32 %102, !1547, !DIExpression(), !1565)
  %103 = icmp eq i32 %31, 1, !dbg !1694
  %104 = select i1 %103, i32 4194304, i32 0, !dbg !1694
  %105 = icmp eq i32 %31, 0, !dbg !1694
  %106 = select i1 %105, i32 2097152, i32 %104, !dbg !1694
    #dbg_value(i32 %106, !1546, !DIExpression(), !1565)
  %107 = load i32, ptr addrspace(271) %34, align 8, !dbg !1695
  %108 = call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %102, i32 noundef %106, i32 noundef %107) #8, !dbg !1696
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef 3.000000e+00, float noundef 0x3FC9999980000000) #8, !dbg !1697
  call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef 1.000000e+00, float noundef 0x3FC9999980000000) #8, !dbg !1698
  switch i32 %31, label %113 [
    i32 0, label %110
    i32 1, label %109
  ], !dbg !1699

109:                                              ; preds = %100
  br label %110, !dbg !1700

110:                                              ; preds = %100, %109
  %111 = phi i32 [ 42, %109 ], [ 41, %100 ]
  %112 = load i32, ptr addrspace(271) %34, align 8, !dbg !1702
  call void @BtlEvent_Raise(i32 noundef %112, i32 noundef %111) #8, !dbg !1702
  br label %113, !dbg !1703

113:                                              ; preds = %110, %100, %50, %37, %15, %6, %10
  %114 = phi i32 [ 0, %6 ], [ 0, %15 ], [ 0, %37 ], [ 0, %50 ], [ 0, %10 ], [ 1, %100 ], [ 1, %110 ], !dbg !1565
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !1703
  ret i32 %114, !dbg !1704
}

; Function Attrs: noimplicitfloat
declare !dbg !1705 dso_local i32 @BtlSkill_GetHitDirKind(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1706 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1707 dso_local i32 @BtlSkill_GetReactS800(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1708 dso_local i32 @BtlSkill_GetReact(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1709 dso_local float @BtlSkill_GetPush(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1710 dso_local i32 @BtlSkill_GetFrames(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1711 dso_local i32 @BtlSkill_GetDamage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_ApplyRushHit(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4, i32 noundef %5, ptr noundef %6) local_unnamed_addr #0 !dbg !1712 {
    #dbg_value(ptr %0, !1716, !DIExpression(), !1744)
    #dbg_value(ptr %1, !1717, !DIExpression(), !1744)
    #dbg_value(ptr %2, !1718, !DIExpression(), !1744)
    #dbg_value(i32 %3, !1719, !DIExpression(), !1744)
    #dbg_value(float %4, !1720, !DIExpression(), !1744)
    #dbg_value(i32 %5, !1721, !DIExpression(), !1744)
    #dbg_value(ptr %6, !1722, !DIExpression(), !1744)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1745
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1746
    #dbg_value(ptr addrspace(271) %9, !1723, !DIExpression(), !1744)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !1747
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !1747
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !1748
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1749
    #dbg_value(i32 %13, !1724, !DIExpression(), !1744)
  store i32 %3, ptr addrspace(271) %9, align 4, !dbg !1750
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 24, !dbg !1751
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !1752
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !1753
  store i32 %13, ptr addrspace(271) %15, align 4, !dbg !1754
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1755
  %17 = load i32, ptr %16, align 4, !dbg !1755
  %18 = lshr i32 %17, 4, !dbg !1756
  %19 = and i32 %18, 1, !dbg !1757
    #dbg_value(i32 %19, !1725, !DIExpression(), !1744)
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 148) #8, !dbg !1758
  %20 = icmp eq i32 %5, 0, !dbg !1759
  br i1 %20, label %21, label %24, !dbg !1761

21:                                               ; preds = %7
  %22 = fadd float %4, 0x400921FB40000000, !dbg !1762
  %23 = tail call float @BtlUtil_WrapAngle(float noundef %22) #8, !dbg !1764
  br label %24

24:                                               ; preds = %7, %21
  %25 = phi float [ %23, %21 ], [ %4, %7 ], !dbg !1765
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !1765
  store float %25, ptr %26, align 8, !dbg !1765
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !1765
  store float 0.000000e+00, ptr %27, align 4, !dbg !1765
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !1766
  store float %4, ptr addrspace(271) %28, align 4, !dbg !1767
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1768
  store i32 %5, ptr addrspace(271) %29, align 4, !dbg !1769
  %30 = icmp eq i32 %19, 0, !dbg !1770
  br i1 %30, label %36, label %31, !dbg !1771

31:                                               ; preds = %24
  %32 = tail call float @BtlSuper_GetPush(ptr noundef %1, i32 noundef %13) #8, !dbg !1772
    #dbg_value(float %32, !1729, !DIExpression(), !1773)
    #dbg_value(i32 %3, !1731, !DIExpression(), !1773)
  %33 = load i32, ptr %0, align 8, !dbg !1774
    #dbg_value(i32 %33, !1732, !DIExpression(), !1773)
  %34 = load i32, ptr %1, align 8, !dbg !1775
    #dbg_value(i32 %34, !1733, !DIExpression(), !1773)
  tail call void @Port_GrabRecoil(i32 noundef %34, i32 noundef %33, i32 noundef %3, float noundef %32) #8, !dbg !1776
  %35 = tail call float @BtlSuper_GetPush(ptr noundef nonnull %1, i32 noundef %13) #8, !dbg !1777
    #dbg_value(float %35, !1734, !DIExpression(), !1778)
    #dbg_value(ptr %6, !1738, !DIExpression(), !1778)
    #dbg_value(ptr %0, !1739, !DIExpression(), !1778)
  tail call void @BtlMove_SetImpulseDir(ptr noundef nonnull %0, ptr noundef %6, float noundef %35) #8, !dbg !1779
  br label %39, !dbg !1780

36:                                               ; preds = %24
    #dbg_value(float %32, !1729, !DIExpression(), !1773)
    #dbg_value(i32 %3, !1731, !DIExpression(), !1773)
  %37 = load i32, ptr %0, align 8, !dbg !1781
    #dbg_value(i32 %33, !1732, !DIExpression(), !1773)
  %38 = load i32, ptr %1, align 8, !dbg !1782
    #dbg_value(i32 %34, !1733, !DIExpression(), !1773)
  tail call void @Port_GrabRecoil(i32 noundef %38, i32 noundef %37, i32 noundef %3, float noundef 0.000000e+00) #8, !dbg !1776
  br label %39, !dbg !1783

39:                                               ; preds = %36, %31
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 29) #8, !dbg !1784
  %40 = tail call i32 @BtlSuper_GetHitSound(ptr noundef nonnull %1, i32 noundef %13, i32 noundef %19) #8, !dbg !1785
    #dbg_value(i32 %40, !1740, !DIExpression(), !1786)
    #dbg_value(ptr %2, !1742, !DIExpression(), !1786)
    #dbg_value(ptr %0, !1743, !DIExpression(), !1786)
  tail call void @BtlColl_PlayHitSound(ptr noundef nonnull %0, ptr noundef nonnull %2, i32 noundef %40) #10, !dbg !1787
    #dbg_value(i32 256, !1726, !DIExpression(), !1744)
  %41 = tail call i32 @BtlSuper_GetDamage(ptr noundef nonnull %1, i32 noundef %13, i32 noundef 0, i32 noundef 0) #8, !dbg !1788
    #dbg_value(i32 %41, !1727, !DIExpression(), !1744)
  %42 = add i32 %13, -2, !dbg !1789
  %43 = icmp ult i32 %42, 3, !dbg !1789
  br i1 %43, label %44, label %48, !dbg !1789

44:                                               ; preds = %39
  %45 = zext nneg i32 %42 to i64, !dbg !1789
  %46 = getelementptr inbounds nuw i32, ptr @switch.table.BtlColl_ApplyRushNoFlinch, i64 %45, !dbg !1789
  %47 = load i32, ptr %46, align 4, !dbg !1789
  br label %48, !dbg !1789

48:                                               ; preds = %44, %39
  %49 = phi i32 [ 256, %39 ], [ %47, %44 ], !dbg !1744
    #dbg_value(i32 %49, !1726, !DIExpression(), !1744)
  %50 = load i32, ptr %1, align 8, !dbg !1790
  %51 = tail call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %41, i32 noundef %49, i32 noundef %50) #8, !dbg !1791
  %52 = load i32, ptr %1, align 8, !dbg !1792
  %53 = load i32, ptr %0, align 8, !dbg !1794
  %54 = add nsw i32 %13, 256, !dbg !1795
  tail call void @Port_StoryAttackContact(i32 noundef %52, i32 noundef %53, i32 noundef %54) #8, !dbg !1796
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1797
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef nonnull %55, float noundef 1.000000e+02, float noundef 1.500000e+03, float noundef 5.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1798
  tail call void @BtlCharApi_RumbleNear(ptr noundef nonnull %55, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1799
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 29) #8, !dbg !1800
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 30) #8, !dbg !1801
  %56 = tail call i32 @BtlSuper_GetType(ptr noundef nonnull %1, i32 noundef %13) #8, !dbg !1802
  %57 = icmp eq i32 %56, 7, !dbg !1804
  br i1 %57, label %58, label %59, !dbg !1805

58:                                               ; preds = %48
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 115) #8, !dbg !1806
  br label %59, !dbg !1808

59:                                               ; preds = %58, %48
  %60 = tail call i32 @BtlSuper_GetType(ptr noundef nonnull %1, i32 noundef %13) #8, !dbg !1809
  %61 = icmp eq i32 %60, 8, !dbg !1811
  br i1 %61, label %62, label %69, !dbg !1812

62:                                               ; preds = %59
  %63 = tail call i32 @BtlSuper_GetRecoilDamage(ptr noundef nonnull %1, i32 noundef %13) #8, !dbg !1813
    #dbg_value(i32 %63, !1728, !DIExpression(), !1744)
  %64 = icmp sgt i32 %63, 0, !dbg !1815
  br i1 %64, label %65, label %69, !dbg !1817

65:                                               ; preds = %62
  %66 = tail call i32 @BtlMember_Damage(ptr noundef nonnull %1, i32 noundef %63, i32 noundef 1067) #8, !dbg !1818
  %67 = icmp eq i32 %66, 0, !dbg !1821
  br i1 %67, label %69, label %68, !dbg !1822

68:                                               ; preds = %65
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 149) #8, !dbg !1823
  br label %69, !dbg !1825

69:                                               ; preds = %62, %68, %65, %59
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 4204, !dbg !1826
  store i32 0, ptr %70, align 4, !dbg !1827
  switch i32 %13, label %78 [
    i32 2, label %71
    i32 3, label %71
    i32 4, label %72
  ], !dbg !1828

71:                                               ; preds = %69, %69
  tail call void @BtlChar_AddStageTimer(float noundef 2.000000e+00) #8, !dbg !1829
  br label %78, !dbg !1831

72:                                               ; preds = %69
  tail call void @BtlChar_AddStageTimer(float noundef 5.000000e+00) #8, !dbg !1833
  %73 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 19) #8, !dbg !1834
  %74 = icmp eq i32 %73, 0, !dbg !1837
  %75 = icmp ne i32 %3, 34
  %76 = and i1 %75, %74, !dbg !1838
  br i1 %76, label %77, label %82, !dbg !1838

77:                                               ; preds = %72
  tail call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 5) #8, !dbg !1839
  br label %82, !dbg !1841

78:                                               ; preds = %71, %69
  %79 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 147) #8, !dbg !1842
  %80 = icmp eq i32 %79, 0, !dbg !1845
  br i1 %80, label %81, label %82, !dbg !1846

81:                                               ; preds = %78
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 5) #8, !dbg !1847
  br label %82, !dbg !1849

82:                                               ; preds = %78, %81, %72, %77
  ret void, !dbg !1850
}

; Function Attrs: noimplicitfloat
declare !dbg !1851 dso_local float @BtlSuper_GetPush(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1852 dso_local void @Port_StoryAttackContact(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1853 dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1856 dso_local void @BtlCharApi_RumbleNear(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1857 dso_local void @BtlChar_AddStageTimer(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1860 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_ApplyRushNoFlinch(ptr noundef %0, ptr noundef %1, ptr noundef %2, float noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !1861 {
    #dbg_value(ptr %0, !1865, !DIExpression(), !1880)
    #dbg_value(ptr %1, !1866, !DIExpression(), !1880)
    #dbg_value(ptr %2, !1867, !DIExpression(), !1880)
    #dbg_value(float %3, !1868, !DIExpression(), !1880)
    #dbg_value(i32 %4, !1869, !DIExpression(), !1880)
    #dbg_value(i32 256, !1870, !DIExpression(), !1880)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1881
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1882
    #dbg_value(ptr addrspace(271) %7, !1871, !DIExpression(), !1880)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !1883
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !1883
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1884
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1885
    #dbg_value(i32 %11, !1872, !DIExpression(), !1880)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !1886
  store i32 %4, ptr addrspace(271) %12, align 4, !dbg !1887
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !1888
  store float %3, ptr addrspace(271) %13, align 4, !dbg !1889
  store i32 2, ptr addrspace(271) %7, align 4, !dbg !1890
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1891
  %15 = load i32, ptr %14, align 4, !dbg !1891
  %16 = lshr i32 %15, 4, !dbg !1892
  %17 = and i32 %16, 1, !dbg !1893
    #dbg_value(i32 %17, !1873, !DIExpression(), !1880)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 29) #8, !dbg !1894
  %18 = tail call i32 @BtlSuper_GetHitSound(ptr noundef %1, i32 noundef %11, i32 noundef %17) #8, !dbg !1895
    #dbg_value(i32 %18, !1876, !DIExpression(), !1896)
    #dbg_value(ptr %2, !1878, !DIExpression(), !1896)
    #dbg_value(ptr %0, !1879, !DIExpression(), !1896)
  tail call void @BtlColl_PlayHitSound(ptr noundef %0, ptr noundef %2, i32 noundef %18) #10, !dbg !1897
  %19 = tail call i32 @BtlSuper_GetDamage(ptr noundef %1, i32 noundef %11, i32 noundef 0, i32 noundef 0) #8, !dbg !1898
    #dbg_value(i32 %19, !1874, !DIExpression(), !1880)
  %20 = add i32 %11, -2, !dbg !1899
  %21 = icmp ult i32 %20, 3, !dbg !1899
  br i1 %21, label %22, label %26, !dbg !1899

22:                                               ; preds = %5
  %23 = zext nneg i32 %20 to i64, !dbg !1899
  %24 = getelementptr inbounds nuw i32, ptr @switch.table.BtlColl_ApplyRushNoFlinch, i64 %23, !dbg !1899
  %25 = load i32, ptr %24, align 4, !dbg !1899
  br label %26, !dbg !1899

26:                                               ; preds = %22, %5
  %27 = phi i32 [ 256, %5 ], [ %25, %22 ], !dbg !1880
    #dbg_value(i32 %27, !1870, !DIExpression(), !1880)
  %28 = load i32, ptr %1, align 8, !dbg !1900
  %29 = tail call i32 @Port_CombatDamageFrom(ptr noundef %0, i32 noundef %19, i32 noundef %27, i32 noundef %28) #8, !dbg !1901
  %30 = load i32, ptr %1, align 8, !dbg !1902
  %31 = load i32, ptr %0, align 8, !dbg !1904
  %32 = add nsw i32 %11, 256, !dbg !1905
  tail call void @Port_StoryAttackContact(i32 noundef %30, i32 noundef %31, i32 noundef %32) #8, !dbg !1906
  %33 = tail call i32 @BtlSuper_GetRecoilDamage(ptr noundef nonnull %1, i32 noundef %11) #8, !dbg !1907
    #dbg_value(i32 %33, !1875, !DIExpression(), !1880)
  %34 = icmp sgt i32 %33, 0, !dbg !1908
  br i1 %34, label %35, label %39, !dbg !1910

35:                                               ; preds = %26
  %36 = tail call i32 @BtlMember_Damage(ptr noundef nonnull %1, i32 noundef %33, i32 noundef 1067) #8, !dbg !1911
  %37 = icmp eq i32 %36, 0, !dbg !1914
  br i1 %37, label %39, label %38, !dbg !1915

38:                                               ; preds = %35
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 149) #8, !dbg !1916
  br label %39, !dbg !1918

39:                                               ; preds = %35, %38, %26
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !1919
  tail call void @BtlCharApi_ShakeCamsNear(ptr noundef nonnull %40, float noundef 1.000000e+02, float noundef 1.500000e+03, float noundef 5.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1920
  tail call void @BtlCharApi_RumbleNear(ptr noundef nonnull %40, float noundef 1.000000e+02, float noundef 1.000000e+03, float noundef 1.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1921
  ret void, !dbg !1922
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_StartRushCatch(ptr noundef %0, ptr noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !1923 {
    #dbg_value(ptr %0, !1927, !DIExpression(), !1940)
    #dbg_value(ptr %1, !1928, !DIExpression(), !1940)
    #dbg_value(ptr %2, !1929, !DIExpression(), !1940)
    #dbg_value(i32 %3, !1930, !DIExpression(), !1940)
    #dbg_value(float %4, !1931, !DIExpression(), !1940)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1941
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1942
    #dbg_value(ptr addrspace(271) %7, !1932, !DIExpression(), !1940)
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 100, !dbg !1943
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !1943
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1944
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1945
    #dbg_value(i32 %11, !1933, !DIExpression(), !1940)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4016, !dbg !1946
  %13 = load i32, ptr %12, align 8, !dbg !1948
  %14 = icmp sgt i32 %13, 2, !dbg !1949
  br i1 %14, label %128, label %15, !dbg !1950

15:                                               ; preds = %5
  %16 = tail call i32 @BtlChar_IsDead(ptr noundef nonnull %1) #8, !dbg !1951
  %17 = icmp eq i32 %16, 0, !dbg !1953
  br i1 %17, label %18, label %128, !dbg !1954

18:                                               ; preds = %15
  %19 = tail call i32 @BtlChar_IsDead(ptr noundef %0) #8, !dbg !1955
  %20 = icmp eq i32 %19, 0, !dbg !1957
  br i1 %20, label %21, label %128, !dbg !1958

21:                                               ; preds = %18
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %1, i32 noundef 3) #8, !dbg !1959
  %23 = icmp eq i32 %22, 0, !dbg !1961
  br i1 %23, label %128, label %24, !dbg !1962

24:                                               ; preds = %21
  %25 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1963
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1963
  %27 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !1965
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1965
  tail call void @Port_Dbg3(ptr noundef nonnull @.str, i32 noundef %26, i32 noundef %28, i32 noundef %3, i32 noundef 0) #8, !dbg !1966
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !1967
  %30 = load i32, ptr %29, align 4, !dbg !1967
  %31 = lshr i32 %30, 4, !dbg !1968
  %32 = and i32 %31, 1, !dbg !1969
    #dbg_value(i32 %32, !1936, !DIExpression(), !1940)
  store i32 %3, ptr addrspace(271) %7, align 4, !dbg !1970
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !1971
  store i32 0, ptr addrspace(271) %33, align 4, !dbg !1972
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 4048, !dbg !1973
  store float 0.000000e+00, ptr %34, align 8, !dbg !1974
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 4052, !dbg !1975
  store float 0.000000e+00, ptr %35, align 4, !dbg !1976
  %36 = tail call i32 @BtlSuper_GetId(ptr noundef nonnull %1, i32 noundef %11) #8, !dbg !1977
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 3728, !dbg !1978
  store i32 %36, ptr %37, align 8, !dbg !1979
  %38 = load i32, ptr %1, align 8, !dbg !1980
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 3732, !dbg !1981
  store i32 %38, ptr %39, align 4, !dbg !1982
  %40 = load i32, ptr %0, align 8, !dbg !1983
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 3736, !dbg !1984
  store i32 %40, ptr %41, align 8, !dbg !1985
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 3740, !dbg !1986
  store i32 %11, ptr %42, align 4, !dbg !1987
  %43 = tail call i32 @BtlSuper_GetUnk14D(ptr noundef nonnull %1, i32 noundef %11) #8, !dbg !1988
  %44 = getelementptr inbounds nuw i8, ptr %1, i64 3748, !dbg !1989
  store i32 %43, ptr %44, align 4, !dbg !1990
  %45 = tail call i32 @BtlSuper_GetFlags(ptr noundef nonnull %1, i32 noundef %11) #8, !dbg !1991
    #dbg_value(i32 %45, !1935, !DIExpression(), !1940)
    #dbg_value(i32 0, !1934, !DIExpression(), !1940)
  %46 = lshr i32 %45, 28, !dbg !1992
  %47 = and i32 %46, 1, !dbg !1992
    #dbg_value(i32 %47, !1934, !DIExpression(), !1940)
  %48 = and i32 %45, 4194304, !dbg !1994
  %49 = icmp eq i32 %48, 0, !dbg !1996
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 3776, !dbg !1997
  br i1 %49, label %55, label %51, !dbg !1998

51:                                               ; preds = %24
  store i32 1, ptr %50, align 8, !dbg !1999
  %52 = tail call float @BtlSuper_GetThrowAngleA(ptr noundef nonnull %1, i32 noundef %11) #8, !dbg !2001
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 3824, !dbg !2002
  store float %52, ptr %53, align 8, !dbg !2003
  %54 = tail call float @BtlSuper_GetThrowAngleB(ptr noundef nonnull %1, i32 noundef %11) #8, !dbg !2004
  br label %57, !dbg !2005

55:                                               ; preds = %24
  store i32 0, ptr %50, align 8, !dbg !2006
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 3824, !dbg !2008
  store float 0.000000e+00, ptr %56, align 8, !dbg !2009
  br label %57

57:                                               ; preds = %55, %51
  %58 = phi float [ 0.000000e+00, %55 ], [ %54, %51 ], !dbg !1997
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 3828, !dbg !1997
  store float %58, ptr %59, align 4, !dbg !1997
  %60 = lshr i32 %45, 20, !dbg !2010
  %61 = and i32 %60, 1, !dbg !2010
  %62 = getelementptr inbounds nuw i8, ptr %1, i64 3784, !dbg !2012
  store i32 %61, ptr %62, align 8, !dbg !2012
  %63 = lshr i32 %45, 23, !dbg !2013
  %64 = and i32 %63, 1, !dbg !2013
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 3788, !dbg !2015
  store i32 %64, ptr %65, align 4, !dbg !2015
  %66 = getelementptr inbounds nuw i8, ptr %1, i64 3796, !dbg !2016
  %67 = icmp eq i32 %3, 30, !dbg !2017
  %68 = zext i1 %67 to i32, !dbg !2019
  store i32 %68, ptr %66, align 4, !dbg !1940
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 3812, !dbg !2020
  %70 = lshr i32 %45, 16, !dbg !2021
  %71 = and i32 %70, 1, !dbg !2021
  store i32 %71, ptr %69, align 4, !dbg !1940
  %72 = getelementptr inbounds nuw i8, ptr %1, i64 3816, !dbg !2023
  store i32 0, ptr %72, align 8, !dbg !2024
  %73 = tail call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #8, !dbg !2025
  %74 = tail call i32 @BtlAnim_GetFlags(i32 noundef %73) #8, !dbg !2027
  %75 = and i32 %74, 2048, !dbg !2028
  %76 = icmp eq i32 %75, 0, !dbg !2029
  br i1 %76, label %78, label %77, !dbg !2030

77:                                               ; preds = %57
  store i32 1, ptr %72, align 8, !dbg !2031
  br label %78, !dbg !2033

78:                                               ; preds = %77, %57
  %79 = getelementptr inbounds nuw i8, ptr %1, i64 3800, !dbg !2034
  store i32 0, ptr %79, align 8, !dbg !2035
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 3752, !dbg !2036
  store i32 -1, ptr %80, align 8, !dbg !2037
  %81 = getelementptr inbounds nuw i8, ptr %1, i64 3756, !dbg !2038
  store i32 -1, ptr %81, align 4, !dbg !2039
  %82 = getelementptr inbounds nuw i8, ptr %1, i64 3804, !dbg !2040
  store i32 0, ptr %82, align 4, !dbg !2041
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 3808, !dbg !2042
  store i32 0, ptr %83, align 8, !dbg !2043
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 3820, !dbg !2044
  store i32 0, ptr %84, align 4, !dbg !2045
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 115) #8, !dbg !2046
  %85 = load i32, ptr %37, align 8, !dbg !2047
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !2048
  store i32 %85, ptr %86, align 8, !dbg !2049
  %87 = load i32, ptr %39, align 4, !dbg !2050
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 3732, !dbg !2051
  store i32 %87, ptr %88, align 4, !dbg !2052
  %89 = load i32, ptr %41, align 8, !dbg !2053
  %90 = getelementptr inbounds nuw i8, ptr %0, i64 3736, !dbg !2054
  store i32 %89, ptr %90, align 8, !dbg !2055
  %91 = load i32, ptr %42, align 4, !dbg !2056
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 3740, !dbg !2057
  store i32 %91, ptr %92, align 4, !dbg !2058
  %93 = load i32, ptr %44, align 4, !dbg !2059
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 3748, !dbg !2060
  store i32 %93, ptr %94, align 4, !dbg !2061
  %95 = getelementptr inbounds nuw i8, ptr %1, i64 3776, !dbg !2062
  %96 = load i32, ptr %95, align 8, !dbg !2063
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 3776, !dbg !2064
  store i32 %96, ptr %97, align 8, !dbg !2065
  %98 = load i32, ptr %62, align 8, !dbg !2066
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 3784, !dbg !2067
  store i32 %98, ptr %99, align 8, !dbg !2068
  %100 = load i32, ptr %65, align 4, !dbg !2069
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 3788, !dbg !2070
  store i32 %100, ptr %101, align 4, !dbg !2071
  %102 = getelementptr inbounds nuw i8, ptr %1, i64 3824, !dbg !2072
  %103 = load float, ptr %102, align 8, !dbg !2073
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 3824, !dbg !2074
  store float %103, ptr %104, align 8, !dbg !2075
  %105 = load float, ptr %59, align 4, !dbg !2076
  %106 = getelementptr inbounds nuw i8, ptr %0, i64 3828, !dbg !2077
  store float %105, ptr %106, align 4, !dbg !2078
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 4044, !dbg !2079
  store float %4, ptr %107, align 4, !dbg !2080
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 4028, !dbg !2081
  store i32 %47, ptr %108, align 4, !dbg !2082
  %109 = load i32, ptr %66, align 4, !dbg !2083
  %110 = getelementptr inbounds nuw i8, ptr %0, i64 3796, !dbg !2084
  store i32 %109, ptr %110, align 4, !dbg !2085
  %111 = load i32, ptr %79, align 8, !dbg !2086
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 3800, !dbg !2087
  store i32 %111, ptr %112, align 8, !dbg !2088
  %113 = load i32, ptr %82, align 4, !dbg !2089
  %114 = getelementptr inbounds nuw i8, ptr %0, i64 3804, !dbg !2090
  store i32 %113, ptr %114, align 4, !dbg !2091
  %115 = load i32, ptr %80, align 8, !dbg !2092
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 3752, !dbg !2093
  store i32 %115, ptr %116, align 8, !dbg !2094
  %117 = load i32, ptr %81, align 4, !dbg !2095
  %118 = getelementptr inbounds nuw i8, ptr %0, i64 3756, !dbg !2096
  store i32 %117, ptr %118, align 4, !dbg !2097
  %119 = load i32, ptr %83, align 8, !dbg !2098
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 3808, !dbg !2099
  store i32 %119, ptr %120, align 8, !dbg !2100
  %121 = load i32, ptr %69, align 4, !dbg !2101
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 3812, !dbg !2102
  store i32 %121, ptr %122, align 4, !dbg !2103
  %123 = load i32, ptr %72, align 8, !dbg !2104
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 3816, !dbg !2105
  store i32 %123, ptr %124, align 8, !dbg !2106
  %125 = load i32, ptr %84, align 4, !dbg !2107
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 3820, !dbg !2108
  store i32 %125, ptr %126, align 4, !dbg !2109
  %127 = tail call i32 @BtlSuper_GetHitSound(ptr noundef nonnull %1, i32 noundef %11, i32 noundef %32) #8, !dbg !2110
    #dbg_value(i32 %127, !1937, !DIExpression(), !2111)
    #dbg_value(ptr %2, !1939, !DIExpression(), !2111)
  tail call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %2, i32 noundef %127) #10, !dbg !2112
  br label %128, !dbg !2113

128:                                              ; preds = %21, %18, %15, %5, %78
  %129 = phi i32 [ 0, %18 ], [ 0, %5 ], [ 0, %15 ], [ 1, %78 ], [ 0, %21 ], !dbg !1940
  ret i32 %129, !dbg !2114
}

; Function Attrs: noimplicitfloat
declare !dbg !2115 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_Case07ConsumeRelease(i32 noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !2120 {
    #dbg_value(i32 %0, !2122, !DIExpression(), !2124)
    #dbg_value(i32 %1, !2123, !DIExpression(), !2124)
  %3 = icmp ugt i32 %0, 15, !dbg !2125
  br i1 %3, label %11, label %4, !dbg !2127

4:                                                ; preds = %2
  %5 = zext nneg i32 %0 to i64, !dbg !2128
  %6 = getelementptr inbounds nuw i32, ptr @sCase07Release, i64 %5, !dbg !2128
  %7 = load i32, ptr %6, align 4, !dbg !2128
  %8 = add nsw i32 %1, 1, !dbg !2129
  %9 = icmp eq i32 %7, %8, !dbg !2130
  br i1 %9, label %10, label %11, !dbg !2131

10:                                               ; preds = %4
  store i32 0, ptr %6, align 4, !dbg !2132
  br label %11, !dbg !2133

11:                                               ; preds = %2, %4, %10
  %12 = phi i32 [ 1, %10 ], [ 0, %4 ], [ 0, %2 ], !dbg !2124
  ret i32 %12, !dbg !2134
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_PowerArmorProtectsObjectFinish(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2135 {
    #dbg_value(i32 %0, !2137, !DIExpression(), !2141)
    #dbg_value(i32 %1, !2138, !DIExpression(), !2141)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !2142
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2143
    #dbg_value(ptr addrspace(271) %4, !2139, !DIExpression(), !2141)
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %1) #8, !dbg !2144
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2145
    #dbg_value(ptr addrspace(271) %6, !2140, !DIExpression(), !2141)
  %7 = icmp ne ptr addrspace(271) %4, null, !dbg !2146
  %8 = icmp ne ptr addrspace(271) %6, null
  %9 = select i1 %7, i1 %8, i1 false, !dbg !2147
  br i1 %9, label %10, label %16, !dbg !2147

10:                                               ; preds = %2
  %11 = load i32, ptr addrspace(271) %4, align 8, !dbg !2148
  %12 = load i32, ptr addrspace(271) %6, align 8, !dbg !2149
  %13 = tail call i32 @Port_PowerArmorProtectsFinish(i32 noundef %11, i32 noundef %12) #8, !dbg !2150
  %14 = icmp ne i32 %13, 0, !dbg !2151
  %15 = zext i1 %14 to i32, !dbg !2152
  br label %16

16:                                               ; preds = %10, %2
  %17 = phi i32 [ %15, %10 ], [ 0, %2 ], !dbg !2141
  ret i32 %17, !dbg !2153
}

; Function Attrs: noimplicitfloat
declare !dbg !2154 dso_local ptr @BtlChar_FindByObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2155 dso_local i32 @Port_PowerArmorProtectsFinish(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_Case07ExternalFinish(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2156 {
    #dbg_value(i32 %0, !2158, !DIExpression(), !2163)
    #dbg_value(i32 %1, !2159, !DIExpression(), !2163)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !2164
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2165
    #dbg_value(ptr addrspace(271) %4, !2160, !DIExpression(), !2163)
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %1) #8, !dbg !2166
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2167
    #dbg_value(ptr addrspace(271) %6, !2161, !DIExpression(), !2163)
  %7 = icmp eq ptr addrspace(271) %4, null, !dbg !2168
  %8 = icmp eq ptr addrspace(271) %6, null
  %9 = select i1 %7, i1 true, i1 %8, !dbg !2170
  %10 = icmp eq ptr addrspace(271) %4, %6
  %11 = select i1 %9, i1 true, i1 %10, !dbg !2170
  br i1 %11, label %51, label %12, !dbg !2170

12:                                               ; preds = %2
  %13 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #8, !dbg !2171
  %14 = icmp eq i32 %13, 0, !dbg !2172
  br i1 %14, label %15, label %31, !dbg !2173

15:                                               ; preds = %12
    #dbg_value(ptr %5, !2174, !DIExpression(), !2181)
  %16 = tail call i32 @BtlAct_GetCurrent(ptr noundef %5) #8, !dbg !2183
    #dbg_value(i32 %16, !2179, !DIExpression(), !2181)
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 3728, !dbg !2184
  %18 = load i32, ptr %17, align 8, !dbg !2185
  switch i32 %18, label %51 [
    i32 698, label %23
    i32 614, label %19
  ], !dbg !2186

19:                                               ; preds = %15
  %20 = load i32, ptr %5, align 8, !dbg !2187
  %21 = tail call i32 @Port_Case07DeathBallCommitted(i32 noundef %20) #8, !dbg !2188
  %22 = icmp eq i32 %21, 0, !dbg !2189
  br label %23

23:                                               ; preds = %19, %15
  %24 = phi i1 [ true, %15 ], [ %22, %19 ]
    #dbg_value(i1 %24, !2180, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2181)
  %25 = add i32 %16, -301, !dbg !2190
  %26 = icmp ult i32 %25, 3, !dbg !2190
  %27 = select i1 %24, i1 %26, i1 false, !dbg !2190
  br i1 %27, label %28, label %51, !dbg !2190

28:                                               ; preds = %23
  %29 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 0) #8, !dbg !2191
  %30 = icmp eq i32 %29, 0, !dbg !2192
  br i1 %30, label %51, label %31, !dbg !2193

31:                                               ; preds = %28, %12
  %32 = tail call i32 @Port_NetActive() #8, !dbg !2194
  %33 = icmp eq i32 %32, 0, !dbg !2195
  br i1 %33, label %34, label %51, !dbg !2196

34:                                               ; preds = %31
  %35 = tail call i32 @BattleReplay_IsActive() #8, !dbg !2197
  %36 = icmp eq i32 %35, 0, !dbg !2198
  br i1 %36, label %37, label %51, !dbg !2199

37:                                               ; preds = %34
  %38 = tail call i32 @Port_StoryActive() #8, !dbg !2200
  %39 = icmp eq i32 %38, 0, !dbg !2201
  br i1 %39, label %40, label %51, !dbg !2202

40:                                               ; preds = %37
  %41 = tail call i32 @Port_ScenarioActive() #8, !dbg !2203
  %42 = icmp eq i32 %41, 0, !dbg !2204
  br i1 %42, label %43, label %51, !dbg !2205

43:                                               ; preds = %40
  %44 = load i32, ptr addrspace(271) %6, align 8, !dbg !2206
  %45 = tail call i32 @Port_SequencePartner(i32 noundef %44) #8, !dbg !2207
    #dbg_value(i32 %45, !2162, !DIExpression(), !2163)
  %46 = icmp sgt i32 %45, -1, !dbg !2208
  br i1 %46, label %47, label %51, !dbg !2209

47:                                               ; preds = %43
  %48 = load i32, ptr addrspace(271) %4, align 8, !dbg !2210
  %49 = icmp ne i32 %48, %45, !dbg !2211
  %50 = zext i1 %49 to i32, !dbg !2212
  br label %51

51:                                               ; preds = %15, %23, %43, %47, %2, %28, %31, %34, %37, %40
  %52 = phi i32 [ 0, %2 ], [ 0, %40 ], [ 0, %37 ], [ 0, %34 ], [ 0, %31 ], [ 0, %28 ], [ 0, %43 ], [ %50, %47 ], [ 0, %23 ], [ 0, %15 ], !dbg !2163
  ret i32 %52, !dbg !2213
}

; Function Attrs: noimplicitfloat
declare !dbg !2214 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2217 dso_local i32 @Port_NetActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2220 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2221 dso_local i32 @Port_StoryActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2222 dso_local i32 @Port_ScenarioActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2223 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_HitByRush(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2226 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2261
    #dbg_assign(i1 poison, !2230, !DIExpression(), !2261, ptr %3, !DIExpression(), !2262)
    #dbg_value(ptr %0, !2228, !DIExpression(), !2262)
    #dbg_value(ptr %1, !2229, !DIExpression(), !2262)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !2263
  %4 = tail call fastcc i32 @case07_allow_external_technique(ptr noundef %0, ptr noundef %1) #10, !dbg !2264
    #dbg_value(i32 %4, !2236, !DIExpression(), !2262)
  %5 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 70) #8, !dbg !2265
  %6 = icmp eq i32 %5, 0, !dbg !2267
  %7 = icmp ne i32 %4, 0
  %8 = select i1 %6, i1 true, i1 %7, !dbg !2268
  br i1 %8, label %18, label %9, !dbg !2268

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2269
  %11 = load ptr addrspace(271), ptr %10, align 4, !dbg !2269
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2270
  br i1 %12, label %199, label %13, !dbg !2271

13:                                               ; preds = %9
  %14 = load i32, ptr addrspace(271) %11, align 4, !dbg !2272
  %15 = load i32, ptr %0, align 8, !dbg !2273
  %16 = tail call i32 @Port_GrabThirdParty(i32 noundef %14, i32 noundef %15) #8, !dbg !2274
  %17 = icmp eq i32 %16, 0, !dbg !2275
  br i1 %17, label %199, label %18, !dbg !2276

18:                                               ; preds = %13, %2
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2277
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !2277
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !2279
  br i1 %21, label %199, label %22, !dbg !2280

22:                                               ; preds = %18
  %23 = call float @BtlColl_GetHitDir(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %3) #10, !dbg !2281
    #dbg_value(float %23, !2231, !DIExpression(), !2262)
    #dbg_value(ptr %0, !534, !DIExpression(), !2282)
    #dbg_value(float %23, !535, !DIExpression(), !2282)
  %24 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !2284
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 20, !dbg !2285
  %26 = load float, ptr %25, align 4, !dbg !2285
  %27 = fsub float %26, %23, !dbg !2286
  %28 = call float @BtlUtil_WrapAngle(float noundef %27) #8, !dbg !2287
  %29 = call float @llvm.fabs.f32(float %28), !dbg !2288
  %30 = fcmp olt float %29, 0x3FF921FB40000000, !dbg !2289
  %31 = zext i1 %30 to i32, !dbg !2282
    #dbg_value(i32 %31, !2232, !DIExpression(), !2262)
  %32 = load ptr addrspace(271), ptr %19, align 4, !dbg !2290
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 4, !dbg !2291
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2292
    #dbg_value(i32 %34, !2234, !DIExpression(), !2262)
  %35 = load i32, ptr addrspace(271) %32, align 4, !dbg !2293
  %36 = call ptr @BtlChar_Get(i32 noundef %35) #8, !dbg !2294
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !2295
    #dbg_value(ptr addrspace(271) %37, !2233, !DIExpression(), !2262)
  %38 = call i32 @BtlSuper_GetHitDirKind(ptr noundef %36, i32 noundef %34) #8, !dbg !2296
  switch i32 %38, label %43 [
    i32 0, label %39
    i32 2, label %39
  ], !dbg !2297

39:                                               ; preds = %22, %22
  %40 = call float @BtlOpp_GetYawFromFacing(ptr noundef %36) #8, !dbg !2298
  %41 = call float @llvm.fabs.f32(float %40), !dbg !2301
  %42 = fcmp ogt float %41, 0x3FF921FB40000000, !dbg !2302
  br i1 %42, label %199, label %43, !dbg !2303

43:                                               ; preds = %39, %22
  %44 = call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !2304
  %45 = call i32 @BtlAnim_GetFlags(i32 noundef %44) #8, !dbg !2306
  %46 = and i32 %45, 2048, !dbg !2307
  %47 = icmp eq i32 %46, 0, !dbg !2308
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2309
  %49 = load i32, ptr %48, align 4, !dbg !2309
  %50 = and i32 %49, 16, !dbg !2309
  %51 = icmp eq i32 %50, 0, !dbg !2309
  br i1 %47, label %57, label %52, !dbg !2310

52:                                               ; preds = %43
  br i1 %51, label %55, label %53, !dbg !2311

53:                                               ; preds = %52
  %54 = call i32 @BtlSuper_GetReactAltS800(ptr noundef %36, i32 noundef %34) #8, !dbg !2314
    #dbg_value(i32 %54, !2235, !DIExpression(), !2262)
  br label %62, !dbg !2316

55:                                               ; preds = %52
  %56 = call i32 @BtlSuper_GetReactS800(ptr noundef %36, i32 noundef %34) #8, !dbg !2317
    #dbg_value(i32 %56, !2235, !DIExpression(), !2262)
  br label %62

57:                                               ; preds = %43
  br i1 %51, label %60, label %58, !dbg !2319

58:                                               ; preds = %57
  %59 = call i32 @BtlSuper_GetReactAlt(ptr noundef %36, i32 noundef %34) #8, !dbg !2322
    #dbg_value(i32 %59, !2235, !DIExpression(), !2262)
  br label %62, !dbg !2324

60:                                               ; preds = %57
  %61 = call i32 @BtlSuper_GetReact(ptr noundef %36, i32 noundef %34) #8, !dbg !2325
    #dbg_value(i32 %61, !2235, !DIExpression(), !2262)
  br label %62

62:                                               ; preds = %58, %60, %53, %55
  %63 = phi i32 [ %54, %53 ], [ %56, %55 ], [ %59, %58 ], [ %61, %60 ], !dbg !2309
    #dbg_value(i32 %63, !2235, !DIExpression(), !2262)
  %64 = load ptr addrspace(271), ptr %19, align 4, !dbg !2327
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !2330
  %66 = call i32 @Port_BigBeamReturned(ptr noundef %65) #8, !dbg !2331
  %67 = icmp eq i32 %66, 0, !dbg !2332
  br i1 %67, label %74, label %68, !dbg !2333

68:                                               ; preds = %62
  %69 = add i32 %63, -29, !dbg !2334
  %70 = icmp ult i32 %69, 2, !dbg !2334
  %71 = icmp eq i32 %63, 34
  %72 = or i1 %71, %70, !dbg !2334
  %73 = select i1 %72, i32 15, i32 %63, !dbg !2334
    #dbg_value(i32 %73, !2235, !DIExpression(), !2262)
  br label %74, !dbg !2334

74:                                               ; preds = %68, %62
  %75 = phi i32 [ %73, %68 ], [ %63, %62 ], !dbg !2262
    #dbg_value(i32 %75, !2235, !DIExpression(), !2262)
  %76 = icmp eq i32 %75, 0, !dbg !2335
  %77 = select i1 %76, i32 15, i32 %75, !dbg !2337
    #dbg_value(i32 %77, !2235, !DIExpression(), !2262)
  %78 = icmp eq i32 %77, 1, !dbg !2338
  br i1 %78, label %199, label %79, !dbg !2340

79:                                               ; preds = %74
  %80 = load i32, ptr addrspace(271) %37, align 8, !dbg !2341
  %81 = load i32, ptr %0, align 8, !dbg !2343
  %82 = call i32 @Port_PowerArmorTier(i32 noundef %80, i32 noundef %81) #8, !dbg !2344
  %83 = icmp slt i32 %82, 2, !dbg !2345
  %84 = select i1 %83, i32 %77, i32 2, !dbg !2345
    #dbg_value(i32 %84, !2235, !DIExpression(), !2262)
  %85 = load i32, ptr addrspace(271) %37, align 8, !dbg !2346
  %86 = load i32, ptr %0, align 8, !dbg !2348
  %87 = call i32 @Port_GrabThirdParty(i32 noundef %85, i32 noundef %86) #8, !dbg !2349
  %88 = icmp eq i32 %87, 0, !dbg !2350
  br i1 %88, label %95, label %89, !dbg !2351

89:                                               ; preds = %79
  %90 = add i32 %84, -29, !dbg !2352
  %91 = icmp ult i32 %90, 2, !dbg !2352
  %92 = icmp eq i32 %84, 34
  %93 = or i1 %92, %91, !dbg !2352
  %94 = select i1 %93, i32 15, i32 %84, !dbg !2352
    #dbg_value(i32 %94, !2235, !DIExpression(), !2262)
  br label %95, !dbg !2352

95:                                               ; preds = %89, %79
  %96 = phi i32 [ %94, %89 ], [ %84, %79 ], !dbg !2262
    #dbg_value(i32 %96, !2235, !DIExpression(), !2262)
  br i1 %7, label %97, label %171, !dbg !2353

97:                                               ; preds = %95
  switch i32 %96, label %98 [
    i32 34, label %199
    i32 30, label %199
    i32 29, label %199
  ], !dbg !2354

98:                                               ; preds = %97
  %99 = load i32, ptr addrspace(271) %37, align 8, !dbg !2356
  %100 = load i32, ptr %0, align 8, !dbg !2357
  %101 = call i32 @Port_Case07PowerTier(i32 noundef %99, i32 noundef %100) #8, !dbg !2358
    #dbg_value(i32 %101, !2238, !DIExpression(), !2359)
  %102 = load i32, ptr %0, align 8, !dbg !2360
  %103 = call i32 @Port_SequencePartner(i32 noundef %102) #8, !dbg !2361
    #dbg_value(i32 %103, !2241, !DIExpression(), !2359)
    #dbg_value(ptr %0, !2174, !DIExpression(), !2362)
  %104 = call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #8, !dbg !2364
    #dbg_value(i32 %104, !2179, !DIExpression(), !2362)
  %105 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !2365
  %106 = load i32, ptr %105, align 8, !dbg !2366
  switch i32 %106, label %161 [
    i32 698, label %111
    i32 614, label %107
  ], !dbg !2367

107:                                              ; preds = %98
  %108 = load i32, ptr %0, align 8, !dbg !2368
  %109 = call i32 @Port_Case07DeathBallCommitted(i32 noundef %108) #8, !dbg !2369
  %110 = icmp eq i32 %109, 0, !dbg !2370
  br label %111

111:                                              ; preds = %107, %98
  %112 = phi i1 [ true, %98 ], [ %110, %107 ]
    #dbg_value(i1 %112, !2180, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2362)
  %113 = add i32 %104, -301, !dbg !2371
  %114 = icmp ult i32 %113, 3, !dbg !2371
  %115 = select i1 %112, i1 %114, i1 false, !dbg !2371
  br i1 %115, label %116, label %161, !dbg !2371

116:                                              ; preds = %111
  %117 = call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 0) #8, !dbg !2372
  %118 = icmp ne i32 %117, 0, !dbg !2373
  %119 = icmp slt i32 %101, 2
  %120 = select i1 %118, i1 %119, i1 false, !dbg !2374
  %121 = icmp ult i32 %103, 16
  %122 = select i1 %120, i1 %121, i1 false, !dbg !2374
  br i1 %122, label %123, label %161, !dbg !2374

123:                                              ; preds = %116
  %124 = load i32, ptr %0, align 8, !dbg !2375
  %125 = icmp ult i32 %124, 16, !dbg !2376
  br i1 %125, label %126, label %161, !dbg !2377

126:                                              ; preds = %123
  %127 = call i32 @Port_SequencePartner(i32 noundef %103) #8, !dbg !2378
  %128 = load i32, ptr %0, align 8, !dbg !2379
  %129 = icmp eq i32 %127, %128, !dbg !2380
  br i1 %129, label %130, label %161, !dbg !2381

130:                                              ; preds = %126
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 80, !dbg !2382
  %132 = load i32, ptr %131, align 4, !dbg !2382
  %133 = and i32 %132, 16, !dbg !2383
  %134 = icmp eq i32 %133, 0, !dbg !2384
  br i1 %134, label %141, label %135, !dbg !2385

135:                                              ; preds = %130
  %136 = call float @BtlSuper_GetPush(ptr noundef %36, i32 noundef %34) #8, !dbg !2386
  %137 = fcmp une float %136, 0.000000e+00, !dbg !2387
  %138 = add i32 %96, -10
  %139 = icmp ult i32 %138, 10
  %140 = select i1 %137, i1 true, i1 %139, !dbg !2388
  br i1 %140, label %145, label %144, !dbg !2388

141:                                              ; preds = %130
  %142 = add i32 %96, -10, !dbg !2389
  %143 = icmp ult i32 %142, 10, !dbg !2389
  br i1 %143, label %145, label %144, !dbg !2389

144:                                              ; preds = %135, %141
  switch i32 %96, label %161 [
    i32 40, label %145
    i32 39, label %145
    i32 38, label %145
    i32 37, label %145
    i32 33, label %145
    i32 32, label %145
    i32 31, label %145
  ], !dbg !2390

145:                                              ; preds = %144, %144, %144, %144, %144, %144, %144, %141, %135
  %146 = call ptr @BtlChar_Get(i32 noundef %103) #8, !dbg !2391
  %147 = addrspacecast ptr %146 to ptr addrspace(271), !dbg !2392
    #dbg_value(ptr addrspace(271) %147, !2242, !DIExpression(), !2393)
  %148 = load i32, ptr %0, align 8, !dbg !2394
  %149 = call i32 @Port_FighterObjId(i32 noundef %148) #8, !dbg !2395
  %150 = add nsw i32 %149, 1, !dbg !2396
  %151 = load i32, ptr %0, align 8, !dbg !2397
  %152 = sext i32 %151 to i64, !dbg !2398
  %153 = getelementptr inbounds i32, ptr @sCase07Release, i64 %152, !dbg !2398
  store i32 %150, ptr %153, align 4, !dbg !2399
  %154 = load i32, ptr addrspace(271) %147, align 8, !dbg !2400
  %155 = call i32 @Port_FighterObjId(i32 noundef %154) #8, !dbg !2401
  %156 = add nsw i32 %155, 1, !dbg !2402
  %157 = load i32, ptr addrspace(271) %147, align 8, !dbg !2403
  %158 = sext i32 %157 to i64, !dbg !2404
  %159 = getelementptr inbounds i32, ptr @sCase07Release, i64 %158, !dbg !2404
  store i32 %156, ptr %159, align 4, !dbg !2405
  %160 = load i32, ptr %0, align 8, !dbg !2406
  call void @Port_GrabDiscardDamage(i32 noundef %160) #8, !dbg !2407
  call void @BtlColl_ApplyRushHit(ptr noundef nonnull %0, ptr noundef %36, ptr noundef nonnull %1, i32 noundef %96, float noundef %23, i32 noundef %31, ptr noundef nonnull %3) #10, !dbg !2408
  br label %199

161:                                              ; preds = %98, %111, %144, %126, %123, %116
  %162 = call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #8, !dbg !2409
  %163 = icmp eq i32 %162, 0, !dbg !2411
  br i1 %163, label %199, label %164, !dbg !2412

164:                                              ; preds = %161
  %165 = add nsw i32 %34, -2, !dbg !2413
  %166 = shl i32 8388608, %165, !dbg !2414
  %167 = or disjoint i32 %166, 1280, !dbg !2415
    #dbg_value(i32 %167, !2245, !DIExpression(), !2359)
  %168 = load i32, ptr addrspace(271) %37, align 8, !dbg !2416
    #dbg_value(i32 %168, !2246, !DIExpression(), !2417)
    #dbg_value(i32 %167, !2248, !DIExpression(), !2417)
  %169 = call i32 @BtlSuper_GetDamage(ptr noundef %36, i32 noundef %34, i32 noundef 0, i32 noundef 0) #8, !dbg !2418
    #dbg_value(i32 %169, !2249, !DIExpression(), !2417)
    #dbg_value(ptr %0, !2250, !DIExpression(), !2417)
  %170 = call i32 @Port_CombatDamageFrom(ptr noundef nonnull %0, i32 noundef %169, i32 noundef %167, i32 noundef %168) #8, !dbg !2419
  br label %199

171:                                              ; preds = %95
  %172 = icmp eq i32 %96, 2, !dbg !2420
  br i1 %172, label %173, label %174, !dbg !2421

173:                                              ; preds = %171
  call void @BtlColl_ApplyRushNoFlinch(ptr noundef nonnull %0, ptr noundef %36, ptr noundef nonnull %1, float noundef %23, i32 noundef %31) #10, !dbg !2422
  br label %192, !dbg !2424

174:                                              ; preds = %171
  %175 = add i32 %96, -29, !dbg !2425
  %176 = icmp ult i32 %175, 2, !dbg !2425
  br i1 %176, label %177, label %180, !dbg !2425

177:                                              ; preds = %174
  %178 = call i32 @BtlColl_StartRushCatch(ptr noundef nonnull %0, ptr noundef %36, ptr noundef nonnull %1, i32 noundef %96, float noundef %23) #10, !dbg !2426
  %179 = icmp eq i32 %178, 0, !dbg !2429
  br i1 %179, label %199, label %192, !dbg !2430

180:                                              ; preds = %174
  %181 = icmp eq i32 %96, 34, !dbg !2431
  br i1 %181, label %182, label %186, !dbg !2432

182:                                              ; preds = %180
  %183 = call i32 @BtlSuper_GetFlags(ptr noundef %36, i32 noundef %34) #8, !dbg !2433
    #dbg_value(i32 %183, !2251, !DIExpression(), !2434)
    #dbg_value(i32 %34, !2258, !DIExpression(), !2434)
    #dbg_value(ptr %0, !2259, !DIExpression(), !2434)
    #dbg_value(ptr addrspace(271) %37, !2260, !DIExpression(), !2434)
  %184 = call i32 @BtlColl_StartThrow(ptr noundef %36, ptr noundef nonnull %0, i32 noundef %34, i32 noundef %183) #10, !dbg !2435
  %185 = icmp eq i32 %184, 0, !dbg !2436
  br i1 %185, label %199, label %192, !dbg !2437

186:                                              ; preds = %180
  %187 = getelementptr inbounds nuw i8, ptr %0, i64 3608, !dbg !2438
  %188 = load i32, ptr %187, align 8, !dbg !2438
  %189 = icmp sgt i32 %188, 0, !dbg !2440
  br i1 %189, label %190, label %191, !dbg !2441

190:                                              ; preds = %186
  call void @BtlColl_ApplyRushNoFlinch(ptr noundef nonnull %0, ptr noundef %36, ptr noundef nonnull %1, float noundef %23, i32 noundef %31) #10, !dbg !2442
  br label %192, !dbg !2444

191:                                              ; preds = %186
  call void @BtlColl_ApplyRushHit(ptr noundef nonnull %0, ptr noundef %36, ptr noundef nonnull %1, i32 noundef %96, float noundef %23, i32 noundef %31, ptr noundef nonnull %3) #10, !dbg !2445
  br label %192

192:                                              ; preds = %177, %190, %191, %182, %173
  switch i32 %34, label %199 [
    i32 2, label %193
    i32 3, label %195
    i32 4, label %197
  ], !dbg !2447

193:                                              ; preds = %192
  %194 = load i32, ptr addrspace(271) %37, align 8, !dbg !2448
  call void @BtlEvent_Raise(i32 noundef %194, i32 noundef 43) #8, !dbg !2450
  br label %199, !dbg !2451

195:                                              ; preds = %192
  %196 = load i32, ptr addrspace(271) %37, align 8, !dbg !2452
  call void @BtlEvent_Raise(i32 noundef %196, i32 noundef 44) #8, !dbg !2453
  br label %199, !dbg !2454

197:                                              ; preds = %192
  %198 = load i32, ptr addrspace(271) %37, align 8, !dbg !2455
  call void @BtlEvent_Raise(i32 noundef %198, i32 noundef 45) #8, !dbg !2456
  br label %199, !dbg !2457

199:                                              ; preds = %193, %195, %197, %192, %182, %177, %145, %164, %161, %97, %97, %97, %74, %39, %18, %9, %13
  %200 = phi i32 [ 0, %9 ], [ 0, %39 ], [ 0, %74 ], [ 0, %97 ], [ 0, %182 ], [ 0, %161 ], [ 0, %177 ], [ 0, %18 ], [ 0, %13 ], [ 0, %97 ], [ 0, %97 ], [ 1, %145 ], [ 1, %164 ], [ 1, %192 ], [ 1, %197 ], [ 1, %195 ], [ 1, %193 ], !dbg !2262
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !2458
  ret i32 %200, !dbg !2459
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @case07_allow_external_technique(ptr noundef %0, ptr noundef readonly captures(none) %1) unnamed_addr #0 !dbg !2460 {
    #dbg_value(ptr %0, !2464, !DIExpression(), !2470)
    #dbg_value(ptr %1, !2465, !DIExpression(), !2470)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2471
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2471
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2473
  br i1 %5, label %71, label %6, !dbg !2474

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2475
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2475
  %9 = add i32 %8, -5, !dbg !2476
  %10 = icmp ult i32 %9, -3, !dbg !2476
  br i1 %10, label %71, label %11, !dbg !2476

11:                                               ; preds = %6
  %12 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 0) #8, !dbg !2477
  %13 = icmp eq i32 %12, 0, !dbg !2478
  br i1 %13, label %14, label %30, !dbg !2479

14:                                               ; preds = %11
    #dbg_value(ptr %0, !2174, !DIExpression(), !2480)
  %15 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #8, !dbg !2482
    #dbg_value(i32 %15, !2179, !DIExpression(), !2480)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 3728, !dbg !2483
  %17 = load i32, ptr %16, align 8, !dbg !2484
  switch i32 %17, label %71 [
    i32 698, label %22
    i32 614, label %18
  ], !dbg !2485

18:                                               ; preds = %14
  %19 = load i32, ptr %0, align 8, !dbg !2486
  %20 = tail call i32 @Port_Case07DeathBallCommitted(i32 noundef %19) #8, !dbg !2487
  %21 = icmp eq i32 %20, 0, !dbg !2488
  br label %22

22:                                               ; preds = %18, %14
  %23 = phi i1 [ true, %14 ], [ %21, %18 ]
    #dbg_value(i1 %23, !2180, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2480)
  %24 = add i32 %15, -301, !dbg !2489
  %25 = icmp ult i32 %24, 3, !dbg !2489
  %26 = select i1 %23, i1 %25, i1 false, !dbg !2489
  br i1 %26, label %27, label %71, !dbg !2489

27:                                               ; preds = %22
  %28 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 0) #8, !dbg !2490
  %29 = icmp eq i32 %28, 0, !dbg !2491
  br i1 %29, label %71, label %30, !dbg !2492

30:                                               ; preds = %27, %11
  %31 = tail call i32 @Port_NetActive() #8, !dbg !2493
  %32 = icmp eq i32 %31, 0, !dbg !2494
  br i1 %32, label %33, label %71, !dbg !2495

33:                                               ; preds = %30
  %34 = tail call i32 @BattleReplay_IsActive() #8, !dbg !2496
  %35 = icmp eq i32 %34, 0, !dbg !2497
  br i1 %35, label %36, label %71, !dbg !2498

36:                                               ; preds = %33
  %37 = tail call i32 @Port_StoryActive() #8, !dbg !2499
  %38 = icmp eq i32 %37, 0, !dbg !2500
  br i1 %38, label %39, label %71, !dbg !2501

39:                                               ; preds = %36
  %40 = tail call i32 @Port_ScenarioActive() #8, !dbg !2502
  %41 = icmp eq i32 %40, 0, !dbg !2503
  br i1 %41, label %42, label %71, !dbg !2504

42:                                               ; preds = %39
  %43 = load ptr addrspace(271), ptr %3, align 4, !dbg !2505
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !2506
    #dbg_value(i32 %44, !2466, !DIExpression(), !2470)
  %45 = load i32, ptr %0, align 8, !dbg !2507
  %46 = tail call i32 @Port_SequencePartner(i32 noundef %45) #8, !dbg !2508
    #dbg_value(i32 %46, !2467, !DIExpression(), !2470)
  %47 = icmp slt i32 %46, 0, !dbg !2509
  br i1 %47, label %71, label %48, !dbg !2511

48:                                               ; preds = %42
  %49 = load i32, ptr %0, align 8, !dbg !2512
  %50 = icmp eq i32 %44, %49, !dbg !2513
  %51 = icmp eq i32 %44, %46
  %52 = or i1 %51, %50, !dbg !2514
  br i1 %52, label %71, label %53, !dbg !2514

53:                                               ; preds = %48
  %54 = tail call i32 @BtlChar_GetCount() #8, !dbg !2515
  %55 = icmp ult i32 %44, %54, !dbg !2516
  br i1 %55, label %56, label %71, !dbg !2517

56:                                               ; preds = %53
  %57 = load i32, ptr %0, align 8, !dbg !2518
  %58 = tail call i32 @Port_IsEnemy(i32 noundef %44, i32 noundef %57) #8, !dbg !2519
  %59 = icmp eq i32 %58, 0, !dbg !2520
  br i1 %59, label %71, label %60, !dbg !2521

60:                                               ; preds = %56
  %61 = tail call i32 @Port_SequencePartner(i32 noundef %44) #8, !dbg !2522
  %62 = icmp sgt i32 %61, -1, !dbg !2523
  br i1 %62, label %71, label %63, !dbg !2524

63:                                               ; preds = %60
  %64 = tail call ptr @BtlChar_Get(i32 noundef %44) #8, !dbg !2525
    #dbg_value(ptr addrspace(271) poison, !2468, !DIExpression(), !2470)
  %65 = load ptr addrspace(271), ptr %3, align 4, !dbg !2526
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !2527
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !2527
  %68 = tail call i32 @BtlSuper_GetType(ptr noundef %64, i32 noundef %67) #8, !dbg !2528
    #dbg_value(i32 %68, !2469, !DIExpression(), !2470)
  %69 = icmp ult i32 %68, 7, !dbg !2529
  %70 = zext i1 %69 to i32, !dbg !2530
  br label %71

71:                                               ; preds = %14, %22, %63, %60, %56, %53, %48, %42, %2, %6, %27, %30, %33, %36, %39
  %72 = phi i32 [ 0, %2 ], [ 0, %39 ], [ 0, %36 ], [ 0, %33 ], [ 0, %30 ], [ 0, %27 ], [ 0, %6 ], [ %70, %63 ], [ 0, %60 ], [ 0, %56 ], [ 0, %53 ], [ 0, %48 ], [ 0, %42 ], [ 0, %22 ], [ 0, %14 ], !dbg !2470
  ret i32 %72, !dbg !2531
}

; Function Attrs: noimplicitfloat
declare !dbg !2532 dso_local i32 @BtlSuper_GetReactAltS800(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2533 dso_local i32 @BtlSuper_GetReactS800(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2534 dso_local i32 @BtlSuper_GetReactAlt(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2535 dso_local i32 @Port_BigBeamReturned(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2538 dso_local i32 @Port_Case07PowerTier(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2539 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2540 dso_local void @Port_GrabDiscardDamage(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_TryDodge(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2543 {
    #dbg_value(i32 %0, !2547, !DIExpression(), !2558)
    #dbg_value(ptr %1, !2548, !DIExpression(), !2558)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !2559
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2560
    #dbg_value(ptr addrspace(271) %4, !2549, !DIExpression(), !2558)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2561
  br i1 %5, label %170, label %6, !dbg !2563

6:                                                ; preds = %2
  %7 = load i32, ptr addrspace(271) %4, align 8, !dbg !2564
  %8 = tail call i32 @Port_ReviveProtected(i32 noundef %7) #8, !dbg !2567
  %9 = icmp eq i32 %8, 0, !dbg !2568
  br i1 %9, label %10, label %170, !dbg !2569

10:                                               ; preds = %6
  %11 = tail call i32 @BtlChar_IsFrozen(ptr noundef %3) #8, !dbg !2570
  %12 = icmp eq i32 %11, 0, !dbg !2572
  br i1 %12, label %13, label %170, !dbg !2573

13:                                               ; preds = %10
  %14 = tail call fastcc i32 @case07_allow_external_technique(ptr noundef %3, ptr noundef %1) #10, !dbg !2574
  %15 = icmp eq i32 %14, 0, !dbg !2576
  br i1 %15, label %16, label %170, !dbg !2577

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2578
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !2578
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !2581
  br i1 %19, label %27, label %20, !dbg !2582

20:                                               ; preds = %16
  %21 = load i32, ptr addrspace(271) %18, align 4, !dbg !2583
  %22 = load i32, ptr addrspace(271) %4, align 8, !dbg !2584
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !2585
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2585
  %25 = tail call i32 @Port_StoryAuthoredVictim(i32 noundef %21, i32 noundef %22, i32 noundef %24) #8, !dbg !2586
  %26 = icmp eq i32 %25, 0, !dbg !2587
  br i1 %26, label %27, label %170, !dbg !2588

27:                                               ; preds = %20, %16
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 170) #8, !dbg !2589
  %29 = icmp eq i32 %28, 0, !dbg !2591
  br i1 %29, label %30, label %170, !dbg !2592

30:                                               ; preds = %27
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 90) #8, !dbg !2593
  %32 = icmp eq i32 %31, 0, !dbg !2595
  br i1 %32, label %33, label %170, !dbg !2596

33:                                               ; preds = %30
  %34 = tail call i32 @BtlAct_GetCurrent(ptr noundef %3) #8, !dbg !2597
  %35 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %34) #8, !dbg !2599
  %36 = icmp eq i32 %35, 0, !dbg !2600
  br i1 %36, label %49, label %37, !dbg !2601

37:                                               ; preds = %33
  %38 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %3) #8, !dbg !2602
    #dbg_value(i32 %38, !2551, !DIExpression(), !2558)
  %39 = add i32 %38, -2, !dbg !2604
  %40 = icmp ult i32 %39, 3, !dbg !2604
  br i1 %40, label %41, label %49, !dbg !2604

41:                                               ; preds = %37
  %42 = tail call i32 @BtlSuper_GetType(ptr noundef %3, i32 noundef %38) #8, !dbg !2606
  %43 = icmp eq i32 %42, 8, !dbg !2609
  br i1 %43, label %44, label %49, !dbg !2610

44:                                               ; preds = %41
  %45 = tail call i32 @BtlSuper_GetUnk1E(ptr noundef %3, i32 noundef %38) #8, !dbg !2611
  %46 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2614
  %47 = load i32, ptr %46, align 4, !dbg !2614
  %48 = icmp slt i32 %45, %47, !dbg !2615
  br i1 %48, label %49, label %170, !dbg !2616

49:                                               ; preds = %37, %44, %41, %33
  %50 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2617
  %51 = load i32, ptr %50, align 4, !dbg !2617
  %52 = icmp eq i32 %51, 0, !dbg !2619
  br i1 %52, label %53, label %68, !dbg !2620

53:                                               ; preds = %49
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2621
  %55 = load ptr addrspace(271), ptr %54, align 4, !dbg !2621
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !2624
  br i1 %56, label %64, label %57, !dbg !2625

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !2626
  %59 = load i16, ptr addrspace(271) %58, align 2, !dbg !2626
  %60 = sext i16 %59 to i32, !dbg !2627
  %61 = load i32, ptr addrspace(271) %4, align 8, !dbg !2628
  %62 = tail call i32 @Port_GrabThirdParty(i32 noundef %60, i32 noundef %61) #8, !dbg !2629
  %63 = icmp eq i32 %62, 0, !dbg !2630
  br i1 %63, label %64, label %170, !dbg !2631

64:                                               ; preds = %57, %53
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 68) #8, !dbg !2632
  %66 = icmp ne i32 %65, 0, !dbg !2633
  %67 = zext i1 %66 to i32, !dbg !2634
  br label %170, !dbg !2635

68:                                               ; preds = %49
    #dbg_value(i32 0, !2552, !DIExpression(), !2558)
    #dbg_value(i32 0, !2553, !DIExpression(), !2558)
  %69 = load ptr addrspace(271), ptr %17, align 4, !dbg !2636
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !2638
  br i1 %70, label %170, label %71, !dbg !2639

71:                                               ; preds = %68
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !2640
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !2641
    #dbg_value(i32 %73, !2551, !DIExpression(), !2558)
  %74 = load i32, ptr addrspace(271) %69, align 4, !dbg !2642
  %75 = tail call ptr @BtlChar_Get(i32 noundef %74) #8, !dbg !2643
    #dbg_value(ptr addrspace(271) poison, !2550, !DIExpression(), !2558)
  %76 = load ptr addrspace(271), ptr %17, align 4, !dbg !2644
  %77 = icmp eq ptr addrspace(271) %76, null, !dbg !2646
  br i1 %77, label %101, label %78, !dbg !2647

78:                                               ; preds = %71
  switch i32 %73, label %101 [
    i32 0, label %79
    i32 1, label %79
    i32 2, label %92
    i32 3, label %92
    i32 4, label %92
  ], !dbg !2648

79:                                               ; preds = %78, %78
  %80 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 69) #8, !dbg !2650
  %81 = icmp eq i32 %80, 0, !dbg !2653
  br i1 %81, label %88, label %82, !dbg !2654

82:                                               ; preds = %79
  %83 = load ptr addrspace(271), ptr %17, align 4, !dbg !2655
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !2656
  %85 = load i32, ptr addrspace(271) %4, align 8, !dbg !2657
  %86 = tail call i32 @Port_GrabThirdParty(i32 noundef %84, i32 noundef %85) #8, !dbg !2658
  %87 = icmp eq i32 %86, 0, !dbg !2659
  br i1 %87, label %170, label %88, !dbg !2660

88:                                               ; preds = %82, %79
  %89 = tail call i32 @BtlSkill_GetFlags(ptr noundef %75, i32 noundef %73) #8, !dbg !2661
  %90 = and i32 %89, 4194304, !dbg !2663
  %91 = icmp eq i32 %90, 0, !dbg !2664
  br label %101, !dbg !2665

92:                                               ; preds = %78, %78, %78
  %93 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 70) #8, !dbg !2666
  %94 = icmp eq i32 %93, 0, !dbg !2668
  br i1 %94, label %101, label %95, !dbg !2669

95:                                               ; preds = %92
  %96 = load ptr addrspace(271), ptr %17, align 4, !dbg !2670
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !2671
  %98 = load i32, ptr addrspace(271) %4, align 8, !dbg !2672
  %99 = tail call i32 @Port_GrabThirdParty(i32 noundef %97, i32 noundef %98) #8, !dbg !2673
  %100 = icmp eq i32 %99, 0, !dbg !2674
  br i1 %100, label %170, label %101, !dbg !2675

101:                                              ; preds = %88, %92, %95, %78, %71
  %102 = phi i1 [ true, %78 ], [ true, %71 ], [ false, %92 ], [ %91, %88 ], [ false, %95 ], !dbg !2558
  %103 = phi i1 [ true, %78 ], [ true, %71 ], [ false, %92 ], [ true, %88 ], [ false, %95 ], !dbg !2558
    #dbg_value(i32 poison, !2553, !DIExpression(), !2558)
    #dbg_value(i32 poison, !2552, !DIExpression(), !2558)
  %104 = tail call i32 @BtlChar_IsFree(ptr noundef %3) #8, !dbg !2676
  %105 = icmp eq i32 %104, 0, !dbg !2678
  br i1 %105, label %170, label %106, !dbg !2679

106:                                              ; preds = %101
  %107 = tail call i32 @BtlAnim_GetId(ptr noundef %3) #8, !dbg !2680
  %108 = tail call i32 @BtlAnim_GetFlags(i32 noundef %107) #8, !dbg !2682
  %109 = and i32 %108, 177, !dbg !2683
  %110 = icmp eq i32 %109, 0, !dbg !2684
  br i1 %110, label %170, label %111, !dbg !2685

111:                                              ; preds = %106
  %112 = tail call i32 @EftHit_GetHitCount(ptr noundef nonnull %1) #8, !dbg !2686
  %113 = icmp ne i32 %112, 0, !dbg !2687
  %114 = select i1 %113, i1 true, i1 %102, !dbg !2688
  br i1 %114, label %170, label %115, !dbg !2688

115:                                              ; preds = %111
    #dbg_value(i32 0, !2554, !DIExpression(), !2558)
    #dbg_value(i32 0, !2555, !DIExpression(), !2558)
    #dbg_value(i32 0, !2556, !DIExpression(), !2558)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4204, !dbg !2689
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !2689
  %118 = icmp sgt i32 %117, 0, !dbg !2693
  br i1 %118, label %141, label %119, !dbg !2694

119:                                              ; preds = %115
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3584, !dbg !2695
  %121 = load i32, ptr addrspace(271) %120, align 8, !dbg !2695
  %122 = icmp sgt i32 %121, 0, !dbg !2698
  br i1 %122, label %123, label %125, !dbg !2699

123:                                              ; preds = %119
  %124 = add nsw i32 %121, -1, !dbg !2700
  store i32 %124, ptr addrspace(271) %120, align 8, !dbg !2702
    #dbg_value(i32 1, !2554, !DIExpression(), !2558)
    #dbg_value(i32 1, !2556, !DIExpression(), !2558)
  br label %125, !dbg !2703

125:                                              ; preds = %123, %119
  %126 = phi i32 [ 1, %123 ], [ 0, %119 ], !dbg !2704
    #dbg_value(i32 %126, !2556, !DIExpression(), !2558)
    #dbg_value(i32 %126, !2554, !DIExpression(), !2558)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3588, !dbg !2705
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !2705
  %129 = icmp sgt i32 %128, 0, !dbg !2707
  br i1 %129, label %130, label %132, !dbg !2708

130:                                              ; preds = %125
  %131 = add nsw i32 %128, -1, !dbg !2709
  store i32 %131, ptr addrspace(271) %127, align 4, !dbg !2711
    #dbg_value(i32 1, !2554, !DIExpression(), !2558)
    #dbg_value(i32 1, !2556, !DIExpression(), !2558)
  br label %132, !dbg !2712

132:                                              ; preds = %130, %125
  %133 = phi i32 [ 1, %130 ], [ %126, %125 ], !dbg !2713
    #dbg_value(i32 %133, !2556, !DIExpression(), !2558)
    #dbg_value(i32 %133, !2554, !DIExpression(), !2558)
  %134 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 86) #8, !dbg !2714
  %135 = icmp eq i32 %134, 0, !dbg !2716
  %136 = select i1 %135, i32 %133, i32 1, !dbg !2717
    #dbg_value(i32 %136, !2556, !DIExpression(), !2558)
    #dbg_value(i32 %136, !2554, !DIExpression(), !2558)
  %137 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 87) #8, !dbg !2718
  %138 = icmp eq i32 %137, 0, !dbg !2720
  br i1 %138, label %139, label %141, !dbg !2721

139:                                              ; preds = %132
    #dbg_value(i32 %136, !2556, !DIExpression(), !2558)
    #dbg_value(i32 poison, !2555, !DIExpression(), !2558)
    #dbg_value(i32 %136, !2554, !DIExpression(), !2558)
  %140 = icmp eq i32 %136, 0, !dbg !2722
  br i1 %140, label %170, label %141, !dbg !2724

141:                                              ; preds = %115, %132, %139
  %142 = phi i32 [ 1, %139 ], [ 0, %115 ], [ %136, %132 ]
  %143 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !2725
    #dbg_value(i32 %143, !2557, !DIExpression(), !2558)
  %144 = tail call i32 @BtlInput_IsHeld(ptr noundef %3, i32 noundef 64) #8, !dbg !2727
  %145 = icmp eq i32 %144, 0, !dbg !2729
  %146 = select i1 %145, i32 %143, i32 0, !dbg !2730
    #dbg_value(i32 %146, !2557, !DIExpression(), !2558)
  %147 = tail call i32 @BtlInput_IsHeld(ptr noundef %3, i32 noundef 128) #8, !dbg !2731
  %148 = icmp eq i32 %147, 0, !dbg !2733
  %149 = select i1 %148, i32 %146, i32 1, !dbg !2734
    #dbg_value(i32 %149, !2557, !DIExpression(), !2558)
  switch i32 %149, label %153 [
    i32 0, label %151
    i32 1, label %150
  ], !dbg !2735

150:                                              ; preds = %141
  br label %151, !dbg !2736

151:                                              ; preds = %141, %150
  %152 = phi i32 [ 117, %150 ], [ 116, %141 ]
  tail call void @BtlChar_SetFlag(ptr noundef %3, i32 noundef %152) #8, !dbg !2738
  br label %153, !dbg !2739

153:                                              ; preds = %151, %141
  tail call void @BtlChar_PlayVoice(ptr noundef %3, i32 noundef 31) #8, !dbg !2739
  br i1 %103, label %163, label %154, !dbg !2740

154:                                              ; preds = %153
  %155 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 128) #8, !dbg !2742
  %156 = icmp eq i32 %155, 0, !dbg !2745
  %157 = and i1 %118, %156, !dbg !2746
  br i1 %157, label %158, label %162, !dbg !2746

158:                                              ; preds = %154
  %159 = tail call i32 @BtlMember_HasAbility(ptr noundef %3, i32 noundef 34) #8, !dbg !2747
  %160 = icmp eq i32 %159, 0, !dbg !2752
  br i1 %160, label %162, label %161, !dbg !2753

161:                                              ; preds = %158
  tail call void @BtlMember_AddBlast(ptr noundef %3, i32 noundef 100000) #8, !dbg !2754
  br label %162, !dbg !2756

162:                                              ; preds = %161, %158, %154
  tail call void @BtlChar_SetHeldFlag(ptr noundef %3, i32 noundef 128) #8, !dbg !2757
  br label %163, !dbg !2758

163:                                              ; preds = %162, %153
  %164 = icmp eq i32 %142, 0, !dbg !2759
  br i1 %164, label %170, label %165, !dbg !2761

165:                                              ; preds = %163
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 3596, !dbg !2762
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !2764
  switch i32 %167, label %170 [
    i32 0, label %168
    i32 1, label %169
  ], !dbg !2765

168:                                              ; preds = %165
  tail call void @BtlChar_SetFlag(ptr noundef %3, i32 noundef 222) #8, !dbg !2766
  br label %170, !dbg !2768

169:                                              ; preds = %165
  tail call void @BtlChar_SetFlag(ptr noundef %3, i32 noundef 223) #8, !dbg !2769
  br label %170, !dbg !2770

170:                                              ; preds = %111, %139, %163, %165, %169, %168, %106, %101, %95, %82, %68, %57, %44, %30, %27, %20, %13, %10, %6, %2, %64
  %171 = phi i32 [ 1, %82 ], [ 0, %2 ], [ 1, %6 ], [ 1, %10 ], [ 0, %13 ], [ 0, %20 ], [ 1, %27 ], [ 0, %30 ], [ 1, %44 ], [ %67, %64 ], [ 0, %57 ], [ 0, %101 ], [ 0, %106 ], [ 1, %163 ], [ 1, %95 ], [ 0, %68 ], [ 0, %111 ], [ 1, %168 ], [ 1, %169 ], [ 1, %165 ], [ 0, %139 ], !dbg !2558
  ret i32 %171, !dbg !2771
}

; Function Attrs: noimplicitfloat
declare !dbg !2772 dso_local i32 @Port_ReviveProtected(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2773 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2774 dso_local i32 @Port_StoryAuthoredVictim(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2777 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2778 dso_local i32 @BtlSuper_GetUnk1E(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2779 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2780 dso_local i32 @EftHit_GetHitCount(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2781 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2784 dso_local void @BtlMember_AddBlast(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_BigBeamAccept(i32 noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2785 {
    #dbg_value(i32 %0, !2789, !DIExpression(), !2792)
    #dbg_value(ptr %1, !2790, !DIExpression(), !2792)
    #dbg_value(i32 %2, !2791, !DIExpression(), !2792)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2793
  %5 = load i32, ptr %4, align 4, !dbg !2793
  %6 = icmp eq i32 %5, 1, !dbg !2795
  br i1 %6, label %7, label %19, !dbg !2796

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !2797
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2797
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2798
  br i1 %10, label %19, label %11, !dbg !2799

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !2800
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2800
  %14 = add i32 %13, -5, !dbg !2801
  %15 = icmp ult i32 %14, -3, !dbg !2801
  br i1 %15, label %19, label %16, !dbg !2801

16:                                               ; preds = %11
  %17 = load i32, ptr %1, align 4, !dbg !2802
  %18 = tail call fastcc i32 @port_big_accept(i32 noundef %0, ptr noundef nonnull %1, i32 noundef %2, i32 noundef %17) #10, !dbg !2803
  br label %19, !dbg !2804

19:                                               ; preds = %3, %7, %11, %16
  %20 = phi i32 [ %18, %16 ], [ 0, %11 ], [ 0, %7 ], [ 0, %3 ], !dbg !2792
  ret i32 %20, !dbg !2805
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @port_big_accept(i32 noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) unnamed_addr #0 !dbg !2806 {
    #dbg_value(i32 %0, !2810, !DIExpression(), !2834)
    #dbg_value(ptr %1, !2811, !DIExpression(), !2834)
    #dbg_value(i32 %2, !2812, !DIExpression(), !2834)
    #dbg_value(i32 %3, !2813, !DIExpression(), !2834)
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !2835
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2836
    #dbg_value(ptr addrspace(271) %6, !2814, !DIExpression(), !2834)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !2837
  %8 = icmp ugt i32 %3, 15, !dbg !2839
  %9 = or i1 %8, %7, !dbg !2839
  br i1 %9, label %62, label %10, !dbg !2839

10:                                               ; preds = %4
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 82) #8, !dbg !2840
  %12 = icmp eq i32 %11, 0, !dbg !2842
  br i1 %12, label %62, label %13, !dbg !2843

13:                                               ; preds = %10
  %14 = tail call i32 @BtlChar_IsFree(ptr noundef %5) #8, !dbg !2844
  %15 = icmp eq i32 %14, 0, !dbg !2845
  br i1 %15, label %62, label %16, !dbg !2846

16:                                               ; preds = %13
  %17 = load i32, ptr addrspace(271) %6, align 8, !dbg !2847
  %18 = tail call i32 @Port_BigDeflectMatch(i32 noundef %17, i32 noundef %3) #8, !dbg !2849
  %19 = icmp eq i32 %18, 0, !dbg !2850
  br i1 %19, label %62, label %20, !dbg !2851

20:                                               ; preds = %16
  %21 = load i32, ptr addrspace(271) %6, align 8, !dbg !2852
  %22 = tail call i32 @Port_PowerArmorTier(i32 noundef %3, i32 noundef %21) #8, !dbg !2854
  %23 = icmp eq i32 %22, %2, !dbg !2855
  br i1 %23, label %24, label %62, !dbg !2856

24:                                               ; preds = %20
  %25 = tail call float @BtlColl_GetHitDir(ptr noundef %5, ptr noundef %1, ptr noundef null) #10, !dbg !2857
    #dbg_value(float %25, !2816, !DIExpression(), !2858)
    #dbg_value(ptr addrspace(271) %6, !2819, !DIExpression(), !2858)
    #dbg_value(ptr %5, !534, !DIExpression(), !2859)
    #dbg_value(float %25, !535, !DIExpression(), !2859)
  %26 = tail call ptr @BtlChar_GetPos(ptr noundef %5) #8, !dbg !2861
  %27 = getelementptr inbounds nuw i8, ptr %26, i64 20, !dbg !2862
  %28 = load float, ptr %27, align 4, !dbg !2862
  %29 = fsub float %28, %25, !dbg !2863
  %30 = tail call float @BtlUtil_WrapAngle(float noundef %29) #8, !dbg !2864
  %31 = tail call float @llvm.fabs.f32(float %30), !dbg !2865
  %32 = fcmp uge float %31, 0x3FF921FB40000000, !dbg !2866
  br i1 %32, label %33, label %62, !dbg !2867

33:                                               ; preds = %24
  %34 = tail call i32 @BtlMember_HasBlast(ptr addrspace(271) noundef nonnull %6, i32 noundef 300000) #8, !dbg !2868
  %35 = icmp eq i32 %34, 0, !dbg !2870
  br i1 %35, label %62, label %36, !dbg !2871

36:                                               ; preds = %33
  %37 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !2872
  %38 = tail call float @Vec3_Length(ptr noundef nonnull %37) #8, !dbg !2873
    #dbg_value(float %38, !2815, !DIExpression(), !2834)
  %39 = fcmp olt float %38, 0x3F50624DC0000000, !dbg !2874
  br i1 %39, label %40, label %45, !dbg !2875

40:                                               ; preds = %36
  %41 = tail call ptr @BtlChar_GetPos(ptr noundef %5) #8, !dbg !2876
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 128, !dbg !2877
    #dbg_value(ptr %42, !2820, !DIExpression(), !2878)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4960, !dbg !2879
    #dbg_value(ptr addrspace(271) %43, !2823, !DIExpression(), !2878)
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !2880
  tail call void @Vec4_Copy(ptr noundef %44, ptr noundef nonnull %42) #8, !dbg !2881
  br label %49, !dbg !2882

45:                                               ; preds = %36
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4960, !dbg !2883
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2884
  %48 = fdiv float -1.000000e+00, %38, !dbg !2885
  tail call void @Vec4_Scale(ptr noundef %47, ptr noundef nonnull %37, float noundef %48) #8, !dbg !2886
  br label %49

49:                                               ; preds = %45, %40
  %50 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #8, !dbg !2887
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !2888
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 20, !dbg !2888
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !2889
    #dbg_value(i32 %53, !2825, !DIExpression(), !2890)
  %54 = tail call i32 @BtlMember_SubBlast(ptr addrspace(271) noundef nonnull %6, i32 noundef 300000) #8, !dbg !2891
  %55 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #8, !dbg !2892
  %56 = addrspacecast ptr %55 to ptr addrspace(271), !dbg !2893
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 20, !dbg !2893
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2894
    #dbg_value(i32 %58, !2827, !DIExpression(), !2895)
    #dbg_value(i32 %53, !2829, !DIExpression(), !2895)
    #dbg_value(i32 %2, !2830, !DIExpression(), !2895)
  %59 = load i32, ptr addrspace(271) %6, align 8, !dbg !2896
    #dbg_value(i32 %59, !2831, !DIExpression(), !2895)
    #dbg_value(ptr @.str.3, !2832, !DIExpression(), !2895)
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.3, i32 noundef %59, i32 noundef %2, i32 noundef %53, i32 noundef %58) #8, !dbg !2897
  %60 = load i32, ptr addrspace(271) %6, align 8, !dbg !2898
  tail call void @Port_BigDeflectClear(i32 noundef %60) #8, !dbg !2899
  tail call void @BtlChar_SetFxBit(ptr noundef %5, i32 noundef 46) #8, !dbg !2900
  %61 = load i32, ptr addrspace(271) %6, align 8, !dbg !2901
  tail call void @BtlEvent_Raise(i32 noundef %61, i32 noundef 88) #8, !dbg !2902
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %5, i32 noundef 20) #8, !dbg !2903
  tail call void @BtlChar_PlayVoice(ptr noundef %5, i32 noundef 11) #8, !dbg !2904
  br label %62, !dbg !2905

62:                                               ; preds = %33, %24, %20, %16, %10, %13, %4, %49
  %63 = phi i32 [ 0, %4 ], [ 0, %16 ], [ 0, %20 ], [ 1, %49 ], [ 0, %24 ], [ 0, %10 ], [ 0, %13 ], [ 0, %33 ], !dbg !2834
  ret i32 %63, !dbg !2906
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_TryDeflect(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2907 {
    #dbg_value(i32 %0, !2909, !DIExpression(), !2934)
    #dbg_value(ptr %1, !2910, !DIExpression(), !2934)
    #dbg_value(i32 %0, !2935, !DIExpression(), !2940)
    #dbg_value(ptr %1, !2938, !DIExpression(), !2940)
    #dbg_value(i32 1, !2939, !DIExpression(), !2940)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !2943
  %4 = load i32, ptr %3, align 4, !dbg !2943
  %5 = icmp eq i32 %4, 0, !dbg !2945
  br i1 %5, label %6, label %20, !dbg !2946

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2947
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !2947
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !2948
  br i1 %9, label %20, label %10, !dbg !2949

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !2950
  %12 = load i32, ptr %11, align 4, !dbg !2950
  %13 = icmp eq i32 %12, 1, !dbg !2951
  br i1 %13, label %14, label %20, !dbg !2952

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !2953
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !2953
  %17 = sext i16 %16 to i32, !dbg !2954
  %18 = tail call fastcc i32 @port_big_accept(i32 noundef %0, ptr noundef nonnull %1, i32 noundef 1, i32 noundef %17) #10, !dbg !2955
  %19 = icmp eq i32 %18, 0, !dbg !2956
  br i1 %19, label %20, label %112, !dbg !2957

20:                                               ; preds = %2, %6, %10, %14
    #dbg_value(i32 0, !2912, !DIExpression(), !2934)
  %21 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !2958
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !2959
    #dbg_value(ptr addrspace(271) %22, !2911, !DIExpression(), !2934)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !2960
  br i1 %23, label %112, label %24, !dbg !2962

24:                                               ; preds = %20
  %25 = load i32, ptr %3, align 4, !dbg !2963
  %26 = icmp eq i32 %25, 0, !dbg !2965
  br i1 %26, label %27, label %112, !dbg !2966

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !2967
  %29 = load i32, ptr %28, align 4, !dbg !2967
  %30 = icmp eq i32 %29, 1, !dbg !2969
  br i1 %30, label %112, label %31, !dbg !2970

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2971
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !2971
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !2973
  br i1 %34, label %112, label %35, !dbg !2974

35:                                               ; preds = %31
  %36 = tail call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef nonnull %1) #8, !dbg !2975
  %37 = and i32 %36, 2, !dbg !2977
  %38 = icmp eq i32 %37, 0, !dbg !2978
  br i1 %38, label %39, label %112, !dbg !2979

39:                                               ; preds = %35
  %40 = tail call i32 @BtlChar_IsFree(ptr noundef %21) #8, !dbg !2980
  %41 = icmp eq i32 %40, 0, !dbg !2982
  br i1 %41, label %112, label %42, !dbg !2983

42:                                               ; preds = %39
  %43 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 82) #8, !dbg !2984
  %44 = icmp eq i32 %43, 0, !dbg !2985
  br i1 %44, label %45, label %60, !dbg !2986

45:                                               ; preds = %42
  %46 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 84) #8, !dbg !2987
  %47 = icmp eq i32 %46, 0, !dbg !2988
  br i1 %47, label %48, label %60, !dbg !2989

48:                                               ; preds = %45
  %49 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef %21, i32 noundef 128) #8, !dbg !2990
  %50 = icmp eq i32 %49, 0, !dbg !2991
  br i1 %50, label %60, label %51, !dbg !2992

51:                                               ; preds = %48
  %52 = tail call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %1) #8, !dbg !2993
  %53 = and i32 %52, -2, !dbg !2994
  %54 = icmp eq i32 %53, 2, !dbg !2994
  br i1 %54, label %55, label %59, !dbg !2994

55:                                               ; preds = %51
  %56 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !2995
  %57 = icmp eq i32 %56, 0, !dbg !2995
  %58 = select i1 %57, i32 13, i32 12, !dbg !2996
    #dbg_value(i32 %58, !2915, !DIExpression(), !2997)
    #dbg_value(ptr addrspace(271) %22, !2920, !DIExpression(), !2997)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %21, i32 noundef %58) #8, !dbg !2998
  br label %112, !dbg !2999

59:                                               ; preds = %51
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %21, i32 noundef 19) #8, !dbg !3000
  br label %112, !dbg !3001

60:                                               ; preds = %48, %45, %42
  %61 = tail call float @BtlColl_GetHitDir(ptr noundef %21, ptr noundef nonnull %1, ptr noundef null) #10, !dbg !3002
    #dbg_value(float %61, !2921, !DIExpression(), !3003)
    #dbg_value(ptr addrspace(271) %22, !2924, !DIExpression(), !3003)
  %62 = tail call i32 @BtlColl_IsFacing(ptr noundef %21, float noundef %61) #10, !dbg !3004
  %63 = icmp eq i32 %62, 0, !dbg !3005
  br i1 %63, label %64, label %112, !dbg !3006

64:                                               ; preds = %60
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 65) #8, !dbg !3007
  %66 = icmp eq i32 %65, 0, !dbg !3009
  br i1 %66, label %75, label %67, !dbg !3010

67:                                               ; preds = %64
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4212, !dbg !3011
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !3011
  %70 = icmp sgt i32 %69, 0, !dbg !3014
  br i1 %70, label %71, label %75, !dbg !3015

71:                                               ; preds = %67
  %72 = tail call i32 @BtlParam_GetFlags(ptr noundef %21) #8, !dbg !3016
  %73 = and i32 %72, 2, !dbg !3019
  %74 = icmp eq i32 %73, 0, !dbg !3020
    #dbg_value(i32 poison, !2912, !DIExpression(), !2934)
  br i1 %74, label %85, label %75, !dbg !3021

75:                                               ; preds = %67, %64, %71
  %76 = load ptr addrspace(271), ptr %32, align 4, !dbg !3023
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 24, !dbg !3025
  %78 = load i16, ptr addrspace(271) %77, align 2, !dbg !3026
  switch i16 %78, label %82 [
    i16 0, label %79
    i16 4, label %79
    i16 8, label %79
  ], !dbg !3027

79:                                               ; preds = %75, %75, %75
  %80 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 80) #8, !dbg !3028
  %81 = icmp eq i32 %80, 0, !dbg !3031
  br i1 %81, label %112, label %85, !dbg !3032

82:                                               ; preds = %75
  %83 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 81) #8, !dbg !3033
  %84 = icmp eq i32 %83, 0, !dbg !3035
  br i1 %84, label %112, label %85, !dbg !3036

85:                                               ; preds = %79, %82, %71
  %86 = phi i1 [ true, %79 ], [ true, %82 ], [ false, %71 ]
  %87 = tail call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %1) #8, !dbg !3037
  %88 = and i32 %87, -2, !dbg !3038
  %89 = icmp eq i32 %88, 2, !dbg !3038
  br i1 %89, label %90, label %94, !dbg !3038

90:                                               ; preds = %85
  %91 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !3039
  %92 = icmp eq i32 %91, 0, !dbg !3039
  %93 = select i1 %92, i32 13, i32 12, !dbg !3040
    #dbg_value(i32 %93, !2925, !DIExpression(), !3041)
    #dbg_value(ptr addrspace(271) %22, !2928, !DIExpression(), !3041)
  br label %94, !dbg !3042

94:                                               ; preds = %85, %90
  %95 = phi i32 [ %93, %90 ], [ 19, %85 ]
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %21, i32 noundef %95) #8, !dbg !3043
  tail call void @BtlChar_PlayVoice(ptr noundef %21, i32 noundef 11) #8, !dbg !3044
  tail call void @BtlMember_AddBlast(ptr noundef %21, i32 noundef 5000) #8, !dbg !3045
  br i1 %86, label %97, label %96, !dbg !3046

96:                                               ; preds = %94
  tail call void @BtlChar_SetFlag(ptr noundef %21, i32 noundef 107) #8, !dbg !3048
  br label %97, !dbg !3050

97:                                               ; preds = %96, %94
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !3051
    #dbg_value(ptr addrspace(271) poison, !2913, !DIExpression(), !2934)
  %99 = tail call float @Vec3_Length(ptr noundef nonnull %98) #8, !dbg !3052
    #dbg_value(float %99, !2914, !DIExpression(), !2934)
  %100 = fcmp olt float %99, 0x3F50624DC0000000, !dbg !3053
  br i1 %100, label %101, label %106, !dbg !3054

101:                                              ; preds = %97
  %102 = tail call ptr @BtlChar_GetPos(ptr noundef %21) #8, !dbg !3055
  %103 = getelementptr inbounds nuw i8, ptr %102, i64 128, !dbg !3056
    #dbg_value(ptr %103, !2929, !DIExpression(), !3057)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4960, !dbg !3058
    #dbg_value(ptr addrspace(271) %104, !2933, !DIExpression(), !3057)
  %105 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !3059
  tail call void @Vec4_Copy(ptr noundef %105, ptr noundef nonnull %103) #8, !dbg !3060
  br label %110, !dbg !3061

106:                                              ; preds = %97
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4960, !dbg !3062
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !3064
  %109 = fdiv float -1.000000e+00, %99, !dbg !3065
  tail call void @Vec4_Scale(ptr noundef %108, ptr noundef nonnull %98, float noundef %109) #8, !dbg !3066
  br label %110

110:                                              ; preds = %106, %101
  tail call void @BtlChar_SetFxBit(ptr noundef %21, i32 noundef 46) #8, !dbg !3067
  %111 = load i32, ptr addrspace(271) %22, align 8, !dbg !3068
  tail call void @BtlEvent_Raise(i32 noundef %111, i32 noundef 88) #8, !dbg !3069
  br label %112, !dbg !3070

112:                                              ; preds = %110, %20, %24, %27, %31, %35, %39, %59, %55, %60, %79, %82, %14
  %113 = phi i32 [ 1, %14 ], [ 0, %35 ], [ 0, %20 ], [ 0, %24 ], [ 0, %27 ], [ 0, %31 ], [ 1, %55 ], [ 1, %110 ], [ 0, %79 ], [ 0, %60 ], [ 0, %39 ], [ 1, %59 ], [ 0, %82 ], !dbg !2934
  ret i32 %113, !dbg !3071
}

; Function Attrs: noimplicitfloat
declare !dbg !3072 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3073 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_TryReflect(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3076 {
    #dbg_value(i32 %0, !3078, !DIExpression(), !3096)
    #dbg_value(ptr %1, !3079, !DIExpression(), !3096)
    #dbg_value(i32 %0, !2935, !DIExpression(), !3097)
    #dbg_value(ptr %1, !2938, !DIExpression(), !3097)
    #dbg_value(i32 2, !2939, !DIExpression(), !3097)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3100
  %4 = load i32, ptr %3, align 4, !dbg !3100
  %5 = icmp eq i32 %4, 0, !dbg !3101
  br i1 %5, label %6, label %20, !dbg !3102

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !3103
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !3103
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !3104
  br i1 %9, label %20, label %10, !dbg !3105

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !3106
  %12 = load i32, ptr %11, align 4, !dbg !3106
  %13 = icmp eq i32 %12, 1, !dbg !3107
  br i1 %13, label %14, label %20, !dbg !3108

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !3109
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !3109
  %17 = sext i16 %16 to i32, !dbg !3110
  %18 = tail call fastcc i32 @port_big_accept(i32 noundef %0, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %17) #10, !dbg !3111
  %19 = icmp eq i32 %18, 0, !dbg !3112
  br i1 %19, label %20, label %73, !dbg !3113

20:                                               ; preds = %2, %6, %10, %14
  %21 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !3114
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !3115
    #dbg_value(ptr addrspace(271) %22, !3080, !DIExpression(), !3096)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !3116
  br i1 %23, label %73, label %24, !dbg !3118

24:                                               ; preds = %20
  %25 = load i32, ptr %3, align 4, !dbg !3119
  %26 = icmp eq i32 %25, 0, !dbg !3121
  br i1 %26, label %27, label %73, !dbg !3122

27:                                               ; preds = %24
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !3123
  %29 = load i32, ptr %28, align 4, !dbg !3123
  %30 = icmp eq i32 %29, 1, !dbg !3125
  br i1 %30, label %73, label %31, !dbg !3126

31:                                               ; preds = %27
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !3127
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !3127
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !3129
  br i1 %34, label %73, label %35, !dbg !3130

35:                                               ; preds = %31
  %36 = tail call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef nonnull %1) #8, !dbg !3131
  %37 = and i32 %36, 2, !dbg !3133
  %38 = icmp eq i32 %37, 0, !dbg !3134
  br i1 %38, label %39, label %73, !dbg !3135

39:                                               ; preds = %35
  %40 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 82) #8, !dbg !3136
  %41 = icmp eq i32 %40, 0, !dbg !3138
  br i1 %41, label %73, label %42, !dbg !3139

42:                                               ; preds = %39
  %43 = tail call i32 @BtlChar_IsFree(ptr noundef %21) #8, !dbg !3140
  %44 = icmp eq i32 %43, 0, !dbg !3142
  br i1 %44, label %73, label %45, !dbg !3143

45:                                               ; preds = %42
  %46 = tail call float @BtlColl_GetHitDir(ptr noundef %21, ptr noundef nonnull %1, ptr noundef null) #10, !dbg !3144
    #dbg_value(float %46, !3083, !DIExpression(), !3145)
    #dbg_value(ptr addrspace(271) %22, !3086, !DIExpression(), !3145)
  %47 = tail call i32 @BtlColl_IsFacing(ptr noundef %21, float noundef %46) #10, !dbg !3146
  %48 = icmp eq i32 %47, 0, !dbg !3147
  br i1 %48, label %49, label %73, !dbg !3148

49:                                               ; preds = %45
  %50 = tail call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %1) #8, !dbg !3149
  %51 = and i32 %50, -2, !dbg !3150
  %52 = icmp eq i32 %51, 2, !dbg !3150
  br i1 %52, label %53, label %57, !dbg !3150

53:                                               ; preds = %49
  %54 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !3151
  %55 = icmp eq i32 %54, 0, !dbg !3151
  %56 = select i1 %55, i32 13, i32 12, !dbg !3152
    #dbg_value(i32 %56, !3087, !DIExpression(), !3153)
    #dbg_value(ptr addrspace(271) %22, !3090, !DIExpression(), !3153)
  br label %57, !dbg !3154

57:                                               ; preds = %49, %53
  %58 = phi i32 [ %56, %53 ], [ 20, %49 ]
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %21, i32 noundef %58) #8, !dbg !3155
  tail call void @BtlChar_PlayVoice(ptr noundef %21, i32 noundef 11) #8, !dbg !3156
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !3157
    #dbg_value(ptr addrspace(271) poison, !3081, !DIExpression(), !3096)
  %60 = tail call float @Vec3_Length(ptr noundef nonnull %59) #8, !dbg !3158
    #dbg_value(float %60, !3082, !DIExpression(), !3096)
  %61 = fcmp olt float %60, 0x3F50624DC0000000, !dbg !3159
  br i1 %61, label %62, label %67, !dbg !3160

62:                                               ; preds = %57
  %63 = tail call ptr @BtlChar_GetPos(ptr noundef %21) #8, !dbg !3161
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 128, !dbg !3162
    #dbg_value(ptr %64, !3091, !DIExpression(), !3163)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4960, !dbg !3164
    #dbg_value(ptr addrspace(271) %65, !3095, !DIExpression(), !3163)
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !3165
  tail call void @Vec4_Copy(ptr noundef %66, ptr noundef nonnull %64) #8, !dbg !3166
  br label %71, !dbg !3167

67:                                               ; preds = %57
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4960, !dbg !3168
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !3170
  %70 = fdiv float -1.000000e+00, %60, !dbg !3171
  tail call void @Vec4_Scale(ptr noundef %69, ptr noundef nonnull %59, float noundef %70) #8, !dbg !3172
  br label %71

71:                                               ; preds = %67, %62
  tail call void @BtlChar_SetFxBit(ptr noundef %21, i32 noundef 46) #8, !dbg !3173
  %72 = load i32, ptr addrspace(271) %22, align 8, !dbg !3174
  tail call void @BtlEvent_Raise(i32 noundef %72, i32 noundef 88) #8, !dbg !3175
  br label %73, !dbg !3176

73:                                               ; preds = %71, %20, %24, %27, %31, %35, %39, %42, %45, %14
  %74 = phi i32 [ 1, %14 ], [ 0, %35 ], [ 0, %20 ], [ 0, %24 ], [ 0, %27 ], [ 0, %31 ], [ 0, %42 ], [ 1, %71 ], [ 0, %39 ], [ 0, %45 ], !dbg !3096
  ret i32 %74, !dbg !3177
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_TryAbsorb(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3178 {
    #dbg_value(i32 %0, !3180, !DIExpression(), !3192)
    #dbg_value(ptr %1, !3181, !DIExpression(), !3192)
    #dbg_value(i32 0, !3185, !DIExpression(), !3192)
    #dbg_value(i32 0, !3186, !DIExpression(), !3192)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !3193
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3194
    #dbg_value(ptr addrspace(271) %4, !3182, !DIExpression(), !3192)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3195
  br i1 %5, label %88, label %6, !dbg !3197

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 84, !dbg !3198
  %8 = load i32, ptr %7, align 4, !dbg !3198
  %9 = icmp eq i32 %8, 1, !dbg !3200
  br i1 %9, label %88, label %10, !dbg !3201

10:                                               ; preds = %6
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 84) #8, !dbg !3202
  %12 = icmp eq i32 %11, 0, !dbg !3204
  br i1 %12, label %13, label %28, !dbg !3205

13:                                               ; preds = %10
  %14 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 65) #8, !dbg !3206
  %15 = icmp eq i32 %14, 0, !dbg !3209
  br i1 %15, label %88, label %16, !dbg !3210

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4212, !dbg !3211
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !3211
  %19 = icmp sgt i32 %18, 0, !dbg !3214
  br i1 %19, label %20, label %88, !dbg !3215

20:                                               ; preds = %16
  %21 = tail call i32 @BtlParam_GetFlags(ptr noundef %3) #8, !dbg !3216
  %22 = and i32 %21, 2, !dbg !3219
  %23 = icmp eq i32 %22, 0, !dbg !3220
  br i1 %23, label %88, label %24, !dbg !3221

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3222
  %26 = load i32, ptr %25, align 4, !dbg !3222
  %27 = icmp eq i32 %26, 0, !dbg !3224
    #dbg_value(i1 %27, !3186, !DIExpression(DW_OP_not, DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3192)
    #dbg_value(i32 poison, !3186, !DIExpression(), !3192)
  br i1 %27, label %28, label %88, !dbg !3225

28:                                               ; preds = %24, %10
    #dbg_value(i32 poison, !3186, !DIExpression(), !3192)
  %29 = tail call i32 @BtlChar_IsFree(ptr noundef %3) #8, !dbg !3227
  %30 = icmp eq i32 %29, 0, !dbg !3229
  br i1 %30, label %88, label %31, !dbg !3230

31:                                               ; preds = %28
  %32 = tail call float @BtlColl_GetHitDir(ptr noundef %3, ptr noundef nonnull %1, ptr noundef null) #10, !dbg !3231
    #dbg_value(float %32, !3188, !DIExpression(), !3232)
    #dbg_value(ptr addrspace(271) %4, !3191, !DIExpression(), !3232)
    #dbg_value(ptr %3, !534, !DIExpression(), !3233)
    #dbg_value(float %32, !535, !DIExpression(), !3233)
  %33 = tail call ptr @BtlChar_GetPos(ptr noundef %3) #8, !dbg !3235
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 20, !dbg !3236
  %35 = load float, ptr %34, align 4, !dbg !3236
  %36 = fsub float %35, %32, !dbg !3237
  %37 = tail call float @BtlUtil_WrapAngle(float noundef %36) #8, !dbg !3238
  %38 = tail call float @llvm.fabs.f32(float %37), !dbg !3239
  %39 = fcmp uge float %38, 0x3FF921FB40000000, !dbg !3240
  br i1 %39, label %40, label %88, !dbg !3241

40:                                               ; preds = %31
  %41 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3242
  %42 = load i32, ptr %41, align 4, !dbg !3242
  %43 = icmp eq i32 %42, 0, !dbg !3244
  br i1 %43, label %44, label %55, !dbg !3245

44:                                               ; preds = %40
  %45 = tail call i32 @BtlKiBlast_GetFlagsOfHit(ptr noundef nonnull %1) #8, !dbg !3246
  %46 = and i32 %45, 2, !dbg !3249
  %47 = icmp eq i32 %46, 0, !dbg !3250
  br i1 %47, label %48, label %88, !dbg !3251

48:                                               ; preds = %44
  %49 = tail call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %1) #8, !dbg !3252
  %50 = and i32 %49, -2, !dbg !3253
  %51 = icmp eq i32 %50, 2, !dbg !3253
  br i1 %51, label %88, label %52, !dbg !3253

52:                                               ; preds = %48
  %53 = tail call i32 @BtlKiBlast_GetKiCostOfHit(ptr noundef nonnull %1) #8, !dbg !3254
  %54 = mul nsw i32 %53, 3, !dbg !3255
    #dbg_value(i32 %54, !3185, !DIExpression(), !3192)
  br label %76, !dbg !3256

55:                                               ; preds = %40
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !3257
  %57 = load ptr addrspace(271), ptr %56, align 4, !dbg !3257
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !3260
  br i1 %58, label %88, label %59, !dbg !3261

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !3262
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !3263
    #dbg_value(i32 %61, !3184, !DIExpression(), !3192)
  %62 = load i32, ptr addrspace(271) %57, align 4, !dbg !3264
  %63 = tail call ptr @BtlChar_Get(i32 noundef %62) #8, !dbg !3265
    #dbg_value(ptr addrspace(271) poison, !3183, !DIExpression(), !3192)
  switch i32 %61, label %76 [
    i32 0, label %88
    i32 1, label %88
    i32 2, label %64
    i32 3, label %64
    i32 4, label %64
  ], !dbg !3266

64:                                               ; preds = %59, %59, %59
  %65 = tail call i32 @BtlSuper_GetFlags(ptr noundef %63, i32 noundef %61) #8, !dbg !3267
  %66 = and i32 %65, 4, !dbg !3270
  %67 = icmp eq i32 %66, 0, !dbg !3271
  br i1 %67, label %88, label %68, !dbg !3272

68:                                               ; preds = %64
  %69 = tail call i32 @BtlSuper_GetKiCost(ptr noundef %63, i32 noundef %61) #8, !dbg !3273
    #dbg_value(i32 %69, !3185, !DIExpression(), !3192)
  %70 = tail call i32 @BtlSuper_GetShots(ptr noundef %63, i32 noundef %61) #8, !dbg !3274
    #dbg_value(i32 %70, !3187, !DIExpression(), !3192)
  %71 = tail call i32 @BtlSuper_GetHitsB(ptr noundef %63, i32 noundef %61) #8, !dbg !3275
  %72 = mul nsw i32 %71, %70, !dbg !3276
    #dbg_value(i32 %72, !3187, !DIExpression(), !3192)
  %73 = icmp sgt i32 %72, 1, !dbg !3277
  br i1 %73, label %74, label %76, !dbg !3279

74:                                               ; preds = %68
  %75 = sdiv i32 %69, %72, !dbg !3280
    #dbg_value(i32 %75, !3185, !DIExpression(), !3192)
  br label %76, !dbg !3282

76:                                               ; preds = %59, %74, %68, %52
  %77 = phi i32 [ %54, %52 ], [ 0, %59 ], [ %75, %74 ], [ %69, %68 ], !dbg !3192
    #dbg_value(i32 %77, !3185, !DIExpression(), !3192)
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %3, i32 noundef 55) #8, !dbg !3283
  %78 = tail call i32 @BtlMember_AddKi(ptr noundef %3, i32 noundef %77) #8, !dbg !3284
  %79 = icmp sgt i32 %78, 0, !dbg !3286
  br i1 %79, label %80, label %86, !dbg !3287

80:                                               ; preds = %76
  %81 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 6) #8, !dbg !3288
  %82 = icmp eq i32 %81, 0, !dbg !3291
  br i1 %82, label %83, label %86, !dbg !3292

83:                                               ; preds = %80
  %84 = mul nsw i32 %77, 30000, !dbg !3293
  %85 = sdiv i32 %84, 100000, !dbg !3295
  tail call void @BtlMember_AddMaxPower(ptr noundef %3, i32 noundef %85) #8, !dbg !3296
  br label %86, !dbg !3297

86:                                               ; preds = %80, %83, %76
  tail call void @BtlChar_SetFxBit(ptr noundef %3, i32 noundef 55) #8, !dbg !3298
  br i1 %12, label %87, label %88, !dbg !3299

87:                                               ; preds = %86
  tail call void @BtlChar_SetFlag(ptr noundef %3, i32 noundef 107) #8, !dbg !3301
  br label %88, !dbg !3303

88:                                               ; preds = %20, %16, %13, %86, %87, %64, %59, %59, %55, %48, %44, %31, %28, %24, %6, %2
  %89 = phi i32 [ 0, %6 ], [ 0, %2 ], [ 0, %28 ], [ 0, %31 ], [ 0, %64 ], [ 0, %44 ], [ 0, %48 ], [ 0, %55 ], [ 0, %59 ], [ 0, %24 ], [ 1, %86 ], [ 0, %59 ], [ 1, %87 ], [ 0, %13 ], [ 0, %16 ], [ 0, %20 ], !dbg !3192
  ret i32 %89, !dbg !3304
}

; Function Attrs: noimplicitfloat
declare !dbg !3305 dso_local i32 @BtlKiBlast_GetKiCostOfHit(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3306 dso_local i32 @BtlSuper_GetKiCost(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3307 dso_local i32 @BtlSuper_GetShots(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3308 dso_local i32 @BtlSuper_GetHitsB(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3309 dso_local i32 @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3310 dso_local void @BtlMember_AddMaxPower(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_TryGuard(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3311 {
    #dbg_value(i32 %0, !3313, !DIExpression(), !3317)
    #dbg_value(ptr %1, !3314, !DIExpression(), !3317)
    #dbg_value(i32 0, !3316, !DIExpression(), !3317)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !3318
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3319
    #dbg_value(ptr addrspace(271) %4, !3315, !DIExpression(), !3317)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3320
  br i1 %5, label %26, label %6, !dbg !3322

6:                                                ; preds = %2
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %3, i32 noundef 89) #8, !dbg !3323
  %8 = icmp eq i32 %7, 0, !dbg !3325
  br i1 %8, label %9, label %26, !dbg !3326

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3327
  %11 = load i32, ptr %10, align 4, !dbg !3327
  %12 = icmp eq i32 %11, 0, !dbg !3329
  br i1 %12, label %13, label %15, !dbg !3330

13:                                               ; preds = %9
  %14 = tail call i32 @BtlColl_GuardBlast(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3331
    #dbg_value(i32 %14, !3316, !DIExpression(), !3317)
  br label %26, !dbg !3333

15:                                               ; preds = %9
  %16 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !3334
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !3334
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3336
  br i1 %18, label %26, label %19, !dbg !3337

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !3338
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !3340
  switch i32 %21, label %26 [
    i32 0, label %22
    i32 1, label %22
    i32 2, label %24
    i32 3, label %24
    i32 4, label %24
  ], !dbg !3341

22:                                               ; preds = %19, %19
  %23 = tail call i32 @BtlColl_GuardStrike(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3342
    #dbg_value(i32 %23, !3316, !DIExpression(), !3317)
  br label %26, !dbg !3344

24:                                               ; preds = %19, %19, %19
  %25 = tail call i32 @BtlColl_GuardRush(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3345
    #dbg_value(i32 %25, !3316, !DIExpression(), !3317)
  br label %26, !dbg !3346

26:                                               ; preds = %13, %22, %24, %19, %15, %6, %2
  %27 = phi i32 [ 1, %6 ], [ 0, %2 ], [ %14, %13 ], [ 0, %19 ], [ %23, %22 ], [ %25, %24 ], [ 0, %15 ], !dbg !3317
  ret i32 %27, !dbg !3347
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_Hit(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3348 {
    #dbg_value(i32 %0, !3350, !DIExpression(), !3354)
    #dbg_value(ptr %1, !3351, !DIExpression(), !3354)
    #dbg_value(i32 0, !3353, !DIExpression(), !3354)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #8, !dbg !3355
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !3356
    #dbg_value(ptr addrspace(271) %4, !3352, !DIExpression(), !3354)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !3357
  br i1 %5, label %44, label %6, !dbg !3359

6:                                                ; preds = %2
  %7 = load i32, ptr addrspace(271) %4, align 8, !dbg !3360
  %8 = tail call i32 @Port_StoryShieldBystander(i32 noundef %7) #8, !dbg !3363
  %9 = icmp eq i32 %8, 0, !dbg !3364
  br i1 %9, label %10, label %44, !dbg !3365

10:                                               ; preds = %6
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4016, !dbg !3366
  %12 = load i32, ptr addrspace(271) %11, align 8, !dbg !3367
  %13 = add i32 %12, -9, !dbg !3368
  %14 = icmp ult i32 %13, 33, !dbg !3368
  %15 = zext nneg i32 %13 to i64, !dbg !3369
  %16 = lshr i64 7821344015, %15, !dbg !3369
  %17 = trunc i64 %16 to i1, !dbg !3369
  %18 = select i1 %14, i1 %17, i1 false, !dbg !3368
  br i1 %18, label %44, label %19, !dbg !3368

19:                                               ; preds = %10
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3370
  %21 = load i32, ptr %20, align 4, !dbg !3370
  %22 = icmp eq i32 %21, 0, !dbg !3372
  br i1 %22, label %23, label %25, !dbg !3373

23:                                               ; preds = %19
  %24 = tail call i32 @BtlColl_HitByBlast(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3374
    #dbg_value(i32 %24, !3353, !DIExpression(), !3354)
  br label %38, !dbg !3376

25:                                               ; preds = %19
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 100, !dbg !3377
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !3377
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !3379
  br i1 %28, label %44, label %29, !dbg !3380

29:                                               ; preds = %25
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !3381
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !3383
  switch i32 %31, label %44 [
    i32 0, label %32
    i32 1, label %32
    i32 2, label %34
    i32 3, label %34
    i32 4, label %36
  ], !dbg !3384

32:                                               ; preds = %29, %29
  %33 = tail call i32 @BtlColl_HitByStrike(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3385
    #dbg_value(i32 %33, !3353, !DIExpression(), !3354)
  br label %38, !dbg !3387

34:                                               ; preds = %29, %29
  %35 = tail call i32 @BtlColl_HitByRush(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3388
    #dbg_value(i32 %35, !3353, !DIExpression(), !3354)
  br label %38, !dbg !3389

36:                                               ; preds = %29
  %37 = tail call i32 @BtlColl_HitByRush(ptr noundef %3, ptr noundef nonnull %1) #10, !dbg !3390
    #dbg_value(i32 %37, !3353, !DIExpression(), !3354)
  br label %38, !dbg !3391

38:                                               ; preds = %36, %34, %32, %23
  %39 = phi i32 [ %24, %23 ], [ %37, %36 ], [ %33, %32 ], [ %35, %34 ], !dbg !3354
    #dbg_value(i32 %39, !3353, !DIExpression(), !3354)
  %40 = icmp eq i32 %39, 0, !dbg !3392
  br i1 %40, label %44, label %41, !dbg !3394

41:                                               ; preds = %38
  %42 = load i32, ptr %1, align 4, !dbg !3395
  %43 = tail call ptr @BtlChar_Get(i32 noundef %42) #8, !dbg !3397
  tail call void @BtlChar_RaiseFirstClash(ptr noundef %43) #8, !dbg !3398
  br label %44, !dbg !3399

44:                                               ; preds = %10, %25, %29, %38, %41, %6, %2
  %45 = phi i32 [ 1, %6 ], [ 0, %2 ], [ 1, %41 ], [ 0, %25 ], [ 0, %29 ], [ 0, %38 ], [ 1, %10 ], !dbg !3354
  ret i32 %45, !dbg !3400
}

; Function Attrs: noimplicitfloat
declare !dbg !3401 dso_local i32 @Port_StoryShieldBystander(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_PlayContactSound(ptr noundef %0) local_unnamed_addr #0 !dbg !3402 {
    #dbg_value(ptr %0, !3406, !DIExpression(), !3420)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3421
  %3 = load i32, ptr %2, align 4, !dbg !3422
  switch i32 %3, label %31 [
    i32 0, label %4
    i32 1, label %17
  ], !dbg !3423

4:                                                ; preds = %1
  %5 = tail call i32 @BtlKiBlast_GetTypeOfHit(ptr noundef nonnull %0) #8, !dbg !3424
  switch i32 %5, label %10 [
    i32 2, label %14
    i32 3, label %6
  ], !dbg !3425

6:                                                ; preds = %4
  %7 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !3426
  %8 = icmp eq i32 %7, 0, !dbg !3426
  %9 = select i1 %8, i32 13, i32 12, !dbg !3428
    #dbg_value(i32 %9, !3409, !DIExpression(), !3420)
  br label %14, !dbg !3429

10:                                               ; preds = %4
  %11 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !3430
  %12 = icmp eq i32 %11, 0, !dbg !3430
  %13 = select i1 %12, i32 17, i32 27, !dbg !3431
    #dbg_value(i32 %13, !3409, !DIExpression(), !3420)
  br label %14, !dbg !3432

14:                                               ; preds = %6, %10, %4
  %15 = phi i32 [ %13, %10 ], [ %9, %6 ], [ 66, %4 ], !dbg !3433
    #dbg_value(i32 %15, !3409, !DIExpression(), !3420)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3434
  tail call void @BtlCharSnd_RequestAt(ptr noundef nonnull %16, i32 noundef 0, i32 noundef %15, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !3437
  br label %31, !dbg !3438

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 100, !dbg !3439
  %19 = load ptr addrspace(271), ptr %18, align 4, !dbg !3439
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !3440
  br i1 %20, label %31, label %21, !dbg !3441

21:                                               ; preds = %17
  %22 = load i32, ptr addrspace(271) %19, align 4, !dbg !3442
  %23 = tail call ptr @BtlChar_Get(i32 noundef %22) #8, !dbg !3443
    #dbg_value(ptr addrspace(271) poison, !3407, !DIExpression(), !3420)
  %24 = load ptr addrspace(271), ptr %18, align 4, !dbg !3444
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !3445
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !3446
    #dbg_value(i32 %26, !3408, !DIExpression(), !3420)
  switch i32 %26, label %31 [
    i32 0, label %27
    i32 1, label %27
    i32 2, label %29
    i32 3, label %29
    i32 4, label %29
  ], !dbg !3447

27:                                               ; preds = %21, %21
  %28 = tail call i32 @BtlSkill_GetHitSound(ptr noundef %23, i32 noundef %26) #8, !dbg !3448
    #dbg_value(i32 %28, !3410, !DIExpression(), !3449)
    #dbg_value(ptr %0, !3416, !DIExpression(), !3449)
  tail call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %0, i32 noundef %28) #10, !dbg !3450
  br label %31, !dbg !3451

29:                                               ; preds = %21, %21, %21
  %30 = tail call i32 @BtlSuper_GetHitSound(ptr noundef %23, i32 noundef %26, i32 noundef 1) #8, !dbg !3452
    #dbg_value(i32 %30, !3417, !DIExpression(), !3453)
    #dbg_value(ptr %0, !3419, !DIExpression(), !3453)
  tail call void @BtlColl_PlayHitSound(ptr noundef null, ptr noundef nonnull %0, i32 noundef %30) #10, !dbg !3454
  br label %31, !dbg !3455

31:                                               ; preds = %17, %21, %29, %27, %14, %1
  ret void, !dbg !3456
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_UpdateGround(ptr noundef %0) local_unnamed_addr #0 !dbg !3457 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3480
    #dbg_assign(i1 poison, !3460, !DIExpression(), !3480, ptr %2, !DIExpression(), !3481)
  %3 = alloca float, align 4, !DIAssignID !3482
    #dbg_assign(i1 poison, !3461, !DIExpression(), !3482, ptr %3, !DIExpression(), !3481)
    #dbg_value(ptr %0, !3459, !DIExpression(), !3481)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #9, !dbg !3483
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #9, !dbg !3484
    #dbg_value(i32 0, !3462, !DIExpression(), !3481)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !3485
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3486
    #dbg_value(ptr addrspace(271) %5, !3463, !DIExpression(), !3481)
  %6 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !3487
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !3488
    #dbg_value(ptr addrspace(271) %7, !3464, !DIExpression(), !3481)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 5728, !dbg !3489
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3489
    #dbg_value(ptr addrspace(271) %9, !3466, !DIExpression(DW_OP_plus_uconst, 98352, DW_OP_stack_value), !3481)
  call void @BtlChar_GetSnapDelta(ptr noundef %0, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 1) #8, !dbg !3490
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98356, !dbg !3491
  %11 = load float, ptr addrspace(271) %10, align 4, !dbg !3491
  %12 = fcmp ogt float %11, 1.000000e+05, !dbg !3493
  br i1 %12, label %21, label %13, !dbg !3494

13:                                               ; preds = %1
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98352, !dbg !3495
    #dbg_value(ptr addrspace(271) %14, !3466, !DIExpression(), !3481)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 176, !dbg !3496
  %p32fix.1 = addrspacecast ptr addrspace(271) %15 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %14 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.1, ptr noundef nonnull align 8 dereferenceable(16) %p32fix.2, i64 16, i1 false), !dbg !3498
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 192, !dbg !3499
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98368, !dbg !3500
  %p32fix.3 = addrspacecast ptr addrspace(271) %16 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %17 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %p32fix.3, ptr noundef nonnull align 8 dereferenceable(16) %p32fix.4, i64 16, i1 false), !dbg !3501
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98384, !dbg !3502
  %19 = load i32, ptr addrspace(271) %18, align 8, !dbg !3503
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 208, !dbg !3504
  store i32 %19, ptr addrspace(271) %20, align 8, !dbg !3505
  br label %21

21:                                               ; preds = %1, %13
  %22 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %2) #8, !dbg !3506
  %23 = fadd float %22, 1.000000e+00, !dbg !3507
    #dbg_value(float %23, !3468, !DIExpression(), !3481)
  %24 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 15) #8, !dbg !3508
  %25 = icmp eq i32 %24, 0, !dbg !3510
  %26 = select i1 %25, float 0.000000e+00, float %23, !dbg !3511
    #dbg_value(float %26, !3468, !DIExpression(), !3481)
  %27 = call i32 @BtlChar_IsStage4Or27() #8, !dbg !3512
  %28 = icmp eq i32 %27, 0, !dbg !3514
  br i1 %28, label %35, label %29, !dbg !3515

29:                                               ; preds = %21
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98384, !dbg !3516
  %31 = load i32, ptr addrspace(271) %30, align 8, !dbg !3516
  %32 = and i32 %31, 128, !dbg !3519
  %33 = icmp eq i32 %32, 0, !dbg !3520
  %34 = select i1 %33, float 0.000000e+00, float %26, !dbg !3521
  br label %35, !dbg !3521

35:                                               ; preds = %29, %21
  %36 = phi float [ %34, %29 ], [ %26, %21 ], !dbg !3481
    #dbg_value(float %36, !3468, !DIExpression(), !3481)
  %37 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 14) #8, !dbg !3522
  %38 = icmp eq i32 %37, 0, !dbg !3524
    #dbg_value(float poison, !3468, !DIExpression(), !3481)
  %39 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 88) #8, !dbg !3525
  %40 = icmp eq i32 %39, 0, !dbg !3527
    #dbg_value(float poison, !3468, !DIExpression(), !3481)
  %41 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 36) #8, !dbg !3528
  %42 = icmp eq i32 %41, 0, !dbg !3530
  %43 = select i1 %42, i1 %40, i1 false, !dbg !3531
  %44 = select i1 %43, i1 %38, i1 false, !dbg !3531
  %45 = select i1 %44, float %36, float 0.000000e+00, !dbg !3531
    #dbg_value(float %45, !3468, !DIExpression(), !3481)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 180, !dbg !3532
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !3532
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !3533
  %49 = load float, ptr addrspace(271) %48, align 4, !dbg !3533
  %50 = fsub float %47, %49, !dbg !3534
    #dbg_value(float %50, !3469, !DIExpression(), !3481)
  %51 = fsub float %50, %45, !dbg !3535
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3537
  %53 = load float, ptr addrspace(271) %52, align 4, !dbg !3537
  %54 = fcmp olt float %51, %53, !dbg !3538
  br i1 %54, label %55, label %61, !dbg !3539

55:                                               ; preds = %35
  store float %50, ptr addrspace(271) %52, align 4, !dbg !3540
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3542
  %57 = load float, ptr %56, align 4, !dbg !3542
  %58 = fcmp ogt float %57, 0.000000e+00, !dbg !3544
  br i1 %58, label %59, label %61, !dbg !3545

59:                                               ; preds = %55
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !3546
  store float 0.000000e+00, ptr addrspace(271) %60, align 4, !dbg !3548
    #dbg_value(i32 1, !3462, !DIExpression(), !3481)
  br label %61, !dbg !3549

61:                                               ; preds = %55, %59, %35
  %62 = phi i1 [ false, %59 ], [ true, %55 ], [ true, %35 ], !dbg !3481
  %63 = phi i32 [ 1, %59 ], [ 0, %55 ], [ 0, %35 ], !dbg !3481
    #dbg_value(i32 %63, !3462, !DIExpression(), !3481)
  %64 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 16) #8, !dbg !3550
  %65 = icmp eq i32 %64, 0, !dbg !3552
  br i1 %65, label %66, label %72, !dbg !3553

66:                                               ; preds = %61
    #dbg_value(i32 %63, !3462, !DIExpression(), !3481)
  %67 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3554
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 98336, !dbg !3556
  %69 = load i32, ptr addrspace(271) %68, align 8, !dbg !3556
  %70 = and i32 %69, 64, !dbg !3557
  %71 = icmp eq i32 %70, 0, !dbg !3558
  br i1 %71, label %112, label %82, !dbg !3559

72:                                               ; preds = %61
    #dbg_value(i32 1, !3462, !DIExpression(), !3481)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !3560
  store float 0.000000e+00, ptr addrspace(271) %73, align 4, !dbg !3562
  %74 = load float, ptr addrspace(271) %46, align 4, !dbg !3563
  %75 = load float, ptr addrspace(271) %48, align 4, !dbg !3564
  %76 = fsub float %74, %75, !dbg !3565
  store float %76, ptr addrspace(271) %52, align 4, !dbg !3566
  %77 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3554
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 98336, !dbg !3556
  %79 = load i32, ptr addrspace(271) %78, align 8, !dbg !3556
  %80 = and i32 %79, 64, !dbg !3557
  %81 = icmp eq i32 %80, 0, !dbg !3567
  br i1 %81, label %113, label %82, !dbg !3568

82:                                               ; preds = %72, %66
  %83 = phi i32 [ 1, %72 ], [ %63, %66 ]
  call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 32) #8, !dbg !3569
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 15) #8, !dbg !3571
  %84 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 10) #8, !dbg !3572
  %85 = icmp eq i32 %84, 0, !dbg !3574
  br i1 %85, label %115, label %86, !dbg !3575

86:                                               ; preds = %82
  %87 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3576
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 98336, !dbg !3579
  %89 = load i32, ptr addrspace(271) %88, align 8, !dbg !3579
  %90 = and i32 %89, 128, !dbg !3580
  %91 = icmp eq i32 %90, 0, !dbg !3581
  br i1 %91, label %97, label %92, !dbg !3582

92:                                               ; preds = %86
  %93 = call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 200, i32 noundef 0) #8, !dbg !3583
  %94 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3585
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 98336
  %96 = load i32, ptr addrspace(271) %95, align 8, !dbg !3587
  br label %97, !dbg !3588

97:                                               ; preds = %92, %86
  %98 = phi i32 [ %96, %92 ], [ %89, %86 ], !dbg !3587
  %99 = and i32 %98, 256, !dbg !3589
  %100 = icmp eq i32 %99, 0, !dbg !3590
  br i1 %100, label %106, label %101, !dbg !3591

101:                                              ; preds = %97
  %102 = call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 600, i32 noundef 0) #8, !dbg !3592
  %103 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3594
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 98336
  %105 = load i32, ptr addrspace(271) %104, align 8, !dbg !3596
  br label %106, !dbg !3597

106:                                              ; preds = %101, %97
  %107 = phi i32 [ %105, %101 ], [ %98, %97 ], !dbg !3596
  %108 = and i32 %107, 512, !dbg !3598
  %109 = icmp eq i32 %108, 0, !dbg !3599
  br i1 %109, label %115, label %110, !dbg !3600

110:                                              ; preds = %106
  %111 = call i32 @BtlMember_Damage(ptr noundef %0, i32 noundef 1000, i32 noundef 0) #8, !dbg !3601
  br label %115, !dbg !3603

112:                                              ; preds = %66
  br i1 %62, label %114, label %113, !dbg !3604

113:                                              ; preds = %72, %112
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 15) #8, !dbg !3606
  br label %115, !dbg !3608

114:                                              ; preds = %112
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 15) #8, !dbg !3609
  br label %115

115:                                              ; preds = %113, %114, %82, %110, %106
  %116 = phi i32 [ 1, %113 ], [ 0, %114 ], [ %83, %82 ], [ %83, %110 ], [ %83, %106 ]
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 17) #8, !dbg !3611
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 18) #8, !dbg !3612
  %117 = call i32 @BtlStage_GetWaterLevel(ptr noundef nonnull %3) #8, !dbg !3613
  %118 = icmp eq i32 %117, 0, !dbg !3614
  br i1 %118, label %169, label %119, !dbg !3615

119:                                              ; preds = %115
  %120 = load float, ptr %3, align 4, !dbg !3616
  %121 = load float, ptr addrspace(271) %10, align 4, !dbg !3617
  %122 = fcmp olt float %120, %121, !dbg !3618
  br i1 %122, label %123, label %169, !dbg !3619

123:                                              ; preds = %119
  %124 = load float, ptr addrspace(271) %52, align 4, !dbg !3620
  %125 = load float, ptr addrspace(271) %48, align 4, !dbg !3621
  %126 = fadd float %124, %125, !dbg !3622
  %127 = fcmp ult float %126, %120, !dbg !3623
  br i1 %127, label %144, label %128, !dbg !3624

128:                                              ; preds = %123
  %129 = call i32 @PortStages_IslandWaterAction() #8, !dbg !3625
    #dbg_value(i32 %129, !3473, !DIExpression(), !3626)
  switch i32 %129, label %144 [
    i32 2, label %143
    i32 1, label %130
  ], !dbg !3627

130:                                              ; preds = %128
  %131 = call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 7) #8, !dbg !3629
  %132 = icmp eq i32 %131, 0, !dbg !3633
  br i1 %132, label %133, label %142, !dbg !3634

133:                                              ; preds = %130
  %134 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3635
  %135 = load i32, ptr %134, align 4, !dbg !3635
  %136 = load float, ptr addrspace(271) %7, align 8, !dbg !3636
  %137 = load float, ptr %3, align 4, !dbg !3637
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !3638
  %139 = load float, ptr addrspace(271) %138, align 8, !dbg !3638
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !3639
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !3639
  call void @IslandWaterRingSplash(i32 noundef %135, float noundef %136, float noundef %137, float noundef %139, float noundef %141) #8, !dbg !3640
  br label %142, !dbg !3640

142:                                              ; preds = %133, %130
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 7) #8, !dbg !3641
  br label %144, !dbg !3642

143:                                              ; preds = %128
  call void @BtlChar_PlaceAtStart(ptr noundef %0) #8, !dbg !3643
  br label %238

144:                                              ; preds = %128, %142, %123
  %145 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3645
  %146 = load i32, ptr %145, align 4, !dbg !3645
  %147 = call float @BtlCharApi_GetHeight(i32 noundef %146) #8, !dbg !3646
    #dbg_value(float %147, !3470, !DIExpression(), !3481)
  %148 = load float, ptr %3, align 4, !dbg !3647
  %149 = load float, ptr addrspace(271) %52, align 4, !dbg !3649
  %150 = fmul float %147, 5.000000e-01, !dbg !3650
  %151 = fsub float %149, %150, !dbg !3651
  %152 = fcmp olt float %148, %151, !dbg !3652
  br i1 %152, label %153, label %156, !dbg !3653

153:                                              ; preds = %144
  call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 17) #8, !dbg !3654
  %154 = load float, ptr addrspace(271) %52, align 4, !dbg !3656
  %155 = load float, ptr %3, align 4, !dbg !3657
  br label %156, !dbg !3659

156:                                              ; preds = %153, %144
  %157 = phi float [ %155, %153 ], [ %148, %144 ], !dbg !3657
  %158 = phi float [ %154, %153 ], [ %149, %144 ], !dbg !3656
  %159 = fsub float %158, %147, !dbg !3660
    #dbg_value(float %159, !3471, !DIExpression(), !3481)
    #dbg_value(float poison, !3472, !DIExpression(), !3481)
  %160 = fcmp olt float %159, %157, !dbg !3661
  br i1 %160, label %161, label %169, !dbg !3662

161:                                              ; preds = %156
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 152, !dbg !3663
  %163 = load float, ptr addrspace(271) %162, align 8, !dbg !3663
  %164 = fmul float %163, 3.000000e+01, !dbg !3664
  %165 = fmul float %164, 0x3F947AE140000000, !dbg !3665
  %166 = fadd float %158, %165, !dbg !3666
    #dbg_value(float %166, !3472, !DIExpression(), !3481)
  %167 = fcmp olt float %157, %166, !dbg !3667
  br i1 %167, label %168, label %169, !dbg !3668

168:                                              ; preds = %161
  call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 18) #8, !dbg !3669
  br label %169, !dbg !3671

169:                                              ; preds = %119, %168, %161, %156, %115
  %170 = call i32 @BtlChar_IsFlagRaised(ptr noundef %0, i32 noundef 17) #8, !dbg !3672
  %171 = icmp eq i32 %170, 0, !dbg !3674
  br i1 %171, label %177, label %172, !dbg !3675

172:                                              ; preds = %169
  %173 = call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !3676
  %174 = getelementptr inbounds nuw i8, ptr %173, i64 156, !dbg !3678
  %175 = load float, ptr %174, align 4, !dbg !3679
  %176 = fmul float %175, 5.000000e-01, !dbg !3680
  store float %176, ptr %174, align 4, !dbg !3681
  br label %177, !dbg !3682

177:                                              ; preds = %172, %169
  %178 = call i32 @BtlChar_IsStage4Or27() #8, !dbg !3683
  %179 = icmp eq i32 %178, 0, !dbg !3685
  br i1 %179, label %230, label %180, !dbg !3686

180:                                              ; preds = %177
  %181 = load float, ptr addrspace(271) %46, align 4, !dbg !3687
  %182 = call float @BtlChar_RingOutHeight() #8, !dbg !3690
  %183 = fcmp olt float %181, %182, !dbg !3691
  br i1 %183, label %184, label %185, !dbg !3692

184:                                              ; preds = %180
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 23) #8, !dbg !3693
  br label %185, !dbg !3695

185:                                              ; preds = %184, %180
  %186 = call i32 @Battle_GetMode() #8, !dbg !3696
    #dbg_value(i32 %186, !3699, !DIExpression(), !3702)
  switch i32 %186, label %202 [
    i32 6, label %187
    i32 0, label %187
  ], !dbg !3703

187:                                              ; preds = %185, %185
  %188 = call i32 @BattleReplay_IsActive() #8, !dbg !3705
  %189 = icmp eq i32 %188, 0, !dbg !3706
  br i1 %189, label %190, label %202, !dbg !3707

190:                                              ; preds = %187
  %191 = call i32 @Port_NetActive() #8, !dbg !3708
  %192 = icmp eq i32 %191, 0, !dbg !3709
  br i1 %192, label %193, label %202, !dbg !3710

193:                                              ; preds = %190
  %194 = call i32 @Port_StoryActive() #8, !dbg !3711
  %195 = icmp eq i32 %194, 0, !dbg !3712
  br i1 %195, label %196, label %202, !dbg !3713

196:                                              ; preds = %193
  %197 = call i32 @Port_ScenarioActive() #8, !dbg !3714
  %198 = icmp eq i32 %197, 0, !dbg !3715
  br i1 %198, label %199, label %202, !dbg !3716

199:                                              ; preds = %196
  %200 = call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 1) #8, !dbg !3717
  %201 = icmp eq i32 %200, 0, !dbg !3719
  br i1 %201, label %230, label %202, !dbg !3720

202:                                              ; preds = %187, %190, %193, %196, %185, %199
  %203 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3721
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 98336, !dbg !3724
  %205 = load i32, ptr addrspace(271) %204, align 8, !dbg !3724
  %206 = and i32 %205, 32, !dbg !3725
  %207 = icmp eq i32 %206, 0, !dbg !3726
  br i1 %207, label %217, label %208, !dbg !3727

208:                                              ; preds = %202
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 98400, !dbg !3728
  %210 = load i32, ptr addrspace(271) %209, align 8, !dbg !3728
  %211 = and i32 %210, 192, !dbg !3729
  %212 = icmp eq i32 %211, 0, !dbg !3730
  br i1 %212, label %213, label %217, !dbg !3731

213:                                              ; preds = %208
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 7) #8, !dbg !3732
  %214 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3734
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 98336
  %216 = load i32, ptr addrspace(271) %215, align 8, !dbg !3736
  br label %217, !dbg !3737

217:                                              ; preds = %213, %208, %202
  %218 = phi i32 [ %216, %213 ], [ %205, %208 ], [ %205, %202 ], !dbg !3736
  %219 = and i32 %218, 64, !dbg !3738
  %220 = icmp eq i32 %219, 0, !dbg !3739
  br i1 %220, label %222, label %221, !dbg !3740

221:                                              ; preds = %217
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 7) #8, !dbg !3741
  br label %222, !dbg !3743

222:                                              ; preds = %221, %217
  %223 = icmp eq i32 %116, 0, !dbg !3744
  br i1 %223, label %230, label %224, !dbg !3746

224:                                              ; preds = %222
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 98384, !dbg !3747
  %226 = load i32, ptr addrspace(271) %225, align 8, !dbg !3747
  %227 = and i32 %226, 192, !dbg !3748
  %228 = icmp eq i32 %227, 0, !dbg !3749
  br i1 %228, label %229, label %230, !dbg !3750

229:                                              ; preds = %224
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 7) #8, !dbg !3751
  br label %230, !dbg !3753

230:                                              ; preds = %199, %229, %224, %222, %177
  %231 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !3754
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 98336, !dbg !3756
  %233 = load i32, ptr addrspace(271) %232, align 8, !dbg !3756
  %234 = and i32 %233, 32, !dbg !3757
  %235 = icmp eq i32 %234, 0, !dbg !3758
  br i1 %235, label %237, label %236, !dbg !3759

236:                                              ; preds = %230
  call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 31) #8, !dbg !3760
  br label %238, !dbg !3762

237:                                              ; preds = %230
  call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 31) #8, !dbg !3763
  br label %238

238:                                              ; preds = %143, %236, %237
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #9, !dbg !3765
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #9, !dbg !3765
  ret void, !dbg !3766
}

; Function Attrs: noimplicitfloat
declare !dbg !3767 dso_local void @BtlChar_GetSnapDelta(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !3770 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3771 dso_local i32 @BtlChar_IsStage4Or27() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3774 dso_local i32 @BtlStage_GetWaterLevel(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3778 dso_local i32 @PortStages_IslandWaterAction() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3779 dso_local void @BtlChar_PlaceAtStart(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3782 dso_local void @IslandWaterRingSplash(i32 noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3785 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3788 dso_local i32 @BtlChar_IsFlagRaised(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3789 dso_local float @BtlChar_RingOutHeight() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlColl_ClearActionBits(ptr noundef writeonly captures(none) initializes((4744, 4752), (4756, 4760)) %0) local_unnamed_addr #6 !dbg !3792 {
    #dbg_value(ptr %0, !3794, !DIExpression(), !3795)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4744, !dbg !3796
  store i64 0, ptr %2, align 8, !dbg !3797
    #dbg_value(ptr %0, !3798, !DIExpression(), !3802)
    #dbg_value(i32 -1, !3801, !DIExpression(), !3802)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4756, !dbg !3804
  store i32 -1, ptr %3, align 4, !dbg !3805
  ret void, !dbg !3806
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlColl_SetUnk1294(ptr noundef writeonly captures(none) initializes((4756, 4760)) %0, i32 noundef %1) local_unnamed_addr #6 !dbg !3799 {
    #dbg_value(ptr %0, !3798, !DIExpression(), !3807)
    #dbg_value(i32 %1, !3801, !DIExpression(), !3807)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4756, !dbg !3808
  store i32 %1, ptr %3, align 4, !dbg !3809
  ret void, !dbg !3810
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlColl_AddActionBit(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #7 !dbg !3811 {
    #dbg_value(ptr %0, !3813, !DIExpression(), !3816)
    #dbg_value(i32 %1, !3814, !DIExpression(), !3816)
    #dbg_value(i64 0, !3815, !DIExpression(), !3816)
  switch i32 %1, label %47 [
    i32 112, label %3
    i32 115, label %4
    i32 116, label %5
    i32 119, label %6
    i32 126, label %7
    i32 128, label %8
    i32 130, label %9
    i32 123, label %10
    i32 124, label %10
    i32 25, label %11
    i32 90, label %12
    i32 91, label %12
    i32 92, label %12
    i32 93, label %12
    i32 68, label %13
    i32 71, label %14
    i32 72, label %14
    i32 73, label %14
    i32 74, label %14
    i32 75, label %14
    i32 76, label %14
    i32 83, label %15
    i32 84, label %15
    i32 85, label %15
    i32 86, label %15
    i32 87, label %15
    i32 107, label %16
    i32 108, label %16
    i32 109, label %16
    i32 110, label %16
    i32 111, label %16
    i32 174, label %17
    i32 175, label %18
    i32 176, label %19
    i32 177, label %20
    i32 178, label %21
    i32 179, label %22
    i32 94, label %23
    i32 95, label %24
    i32 96, label %25
    i32 97, label %26
    i32 98, label %27
    i32 99, label %28
    i32 102, label %29
    i32 100, label %30
    i32 101, label %30
    i32 132, label %31
    i32 133, label %31
    i32 180, label %32
    i32 182, label %33
    i32 144, label %34
    i32 155, label %35
    i32 153, label %36
    i32 147, label %37
    i32 150, label %38
    i32 52, label %39
    i32 162, label %40
    i32 37, label %41
    i32 38, label %42
    i32 40, label %43
    i32 42, label %43
    i32 215, label %44
    i32 36, label %45
    i32 66, label %46
  ], !dbg !3817

3:                                                ; preds = %2
    #dbg_value(i64 1, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3818

4:                                                ; preds = %2
    #dbg_value(i64 2, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3820

5:                                                ; preds = %2
    #dbg_value(i64 4, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3821

6:                                                ; preds = %2
    #dbg_value(i64 8, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3822

7:                                                ; preds = %2
    #dbg_value(i64 16, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3823

8:                                                ; preds = %2
    #dbg_value(i64 32, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3824

9:                                                ; preds = %2
    #dbg_value(i64 64, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3825

10:                                               ; preds = %2, %2
    #dbg_value(i64 134217728, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3826

11:                                               ; preds = %2
    #dbg_value(i64 128, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3827

12:                                               ; preds = %2, %2, %2, %2
    #dbg_value(i64 256, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3828

13:                                               ; preds = %2
    #dbg_value(i64 512, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3829

14:                                               ; preds = %2, %2, %2, %2, %2, %2
    #dbg_value(i64 1024, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3830

15:                                               ; preds = %2, %2, %2, %2, %2
    #dbg_value(i64 2048, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3831

16:                                               ; preds = %2, %2, %2, %2, %2
    #dbg_value(i64 137438953472, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3832

17:                                               ; preds = %2
    #dbg_value(i64 4096, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3833

18:                                               ; preds = %2
    #dbg_value(i64 8192, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3834

19:                                               ; preds = %2
    #dbg_value(i64 16384, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3835

20:                                               ; preds = %2
    #dbg_value(i64 32768, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3836

21:                                               ; preds = %2
    #dbg_value(i64 65536, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3837

22:                                               ; preds = %2
    #dbg_value(i64 131072, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3838

23:                                               ; preds = %2
    #dbg_value(i64 262144, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3839

24:                                               ; preds = %2
    #dbg_value(i64 524288, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3840

25:                                               ; preds = %2
    #dbg_value(i64 1048576, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3841

26:                                               ; preds = %2
    #dbg_value(i64 2097152, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3842

27:                                               ; preds = %2
    #dbg_value(i64 4194304, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3843

28:                                               ; preds = %2
    #dbg_value(i64 8388608, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3844

29:                                               ; preds = %2
    #dbg_value(i64 16777216, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3845

30:                                               ; preds = %2, %2
    #dbg_value(i64 33554432, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3846

31:                                               ; preds = %2, %2
    #dbg_value(i64 2147483648, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3847

32:                                               ; preds = %2
    #dbg_value(i64 67108864, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3848

33:                                               ; preds = %2
    #dbg_value(i64 1073741824, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3849

34:                                               ; preds = %2
    #dbg_value(i64 536870912, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3850

35:                                               ; preds = %2
    #dbg_value(i64 268435456, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3851

36:                                               ; preds = %2
    #dbg_value(i64 4294967296, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3852

37:                                               ; preds = %2
    #dbg_value(i64 8589934592, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3853

38:                                               ; preds = %2
    #dbg_value(i64 17179869184, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3854

39:                                               ; preds = %2
    #dbg_value(i64 34359738368, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3855

40:                                               ; preds = %2
    #dbg_value(i64 68719476736, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3856

41:                                               ; preds = %2
    #dbg_value(i64 2199023255552, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3857

42:                                               ; preds = %2
    #dbg_value(i64 4398046511104, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3858

43:                                               ; preds = %2, %2
    #dbg_value(i64 8796093022208, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3859

44:                                               ; preds = %2
    #dbg_value(i64 17592186044416, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3860

45:                                               ; preds = %2
    #dbg_value(i64 35184372088832, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3861

46:                                               ; preds = %2
    #dbg_value(i64 70368744177664, !3815, !DIExpression(), !3816)
  br label %47, !dbg !3862

47:                                               ; preds = %2, %46, %45, %44, %43, %42, %41, %40, %39, %38, %37, %36, %35, %34, %33, %32, %31, %30, %29, %28, %27, %26, %25, %24, %23, %22, %21, %20, %19, %18, %17, %16, %15, %14, %13, %12, %11, %10, %9, %8, %7, %6, %5, %4, %3
  %48 = phi i64 [ 0, %2 ], [ 1, %3 ], [ 2, %4 ], [ 4, %5 ], [ 8, %6 ], [ 16, %7 ], [ 32, %8 ], [ 64, %9 ], [ 134217728, %10 ], [ 128, %11 ], [ 256, %12 ], [ 512, %13 ], [ 1024, %14 ], [ 2048, %15 ], [ 137438953472, %16 ], [ 4096, %17 ], [ 8192, %18 ], [ 16384, %19 ], [ 32768, %20 ], [ 65536, %21 ], [ 131072, %22 ], [ 262144, %23 ], [ 524288, %24 ], [ 1048576, %25 ], [ 2097152, %26 ], [ 4194304, %27 ], [ 8388608, %28 ], [ 16777216, %29 ], [ 33554432, %30 ], [ 2147483648, %31 ], [ 67108864, %32 ], [ 1073741824, %33 ], [ 536870912, %34 ], [ 268435456, %35 ], [ 4294967296, %36 ], [ 8589934592, %37 ], [ 17179869184, %38 ], [ 34359738368, %39 ], [ 68719476736, %40 ], [ 2199023255552, %41 ], [ 4398046511104, %42 ], [ 8796093022208, %43 ], [ 17592186044416, %44 ], [ 35184372088832, %45 ], [ 70368744177664, %46 ], !dbg !3816
    #dbg_value(i64 %48, !3815, !DIExpression(), !3816)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 4744, !dbg !3863
  %50 = load i64, ptr %49, align 8, !dbg !3864
  %51 = or i64 %50, %48, !dbg !3865
  store i64 %51, ptr %49, align 8, !dbg !3866
  ret void, !dbg !3867
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_SetFramesToReach(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !3868 {
    #dbg_value(ptr %0, !3872, !DIExpression(), !3878)
    #dbg_value(float %1, !3873, !DIExpression(), !3878)
  %3 = tail call float @BtlAnim_GetLength(ptr noundef %0) #8, !dbg !3879
    #dbg_value(float %3, !3874, !DIExpression(), !3878)
  %4 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #8, !dbg !3880
    #dbg_value(float %4, !3875, !DIExpression(), !3878)
  %5 = tail call float @BtlAnim_GetStep(ptr noundef %0) #8, !dbg !3881
    #dbg_value(float %5, !3876, !DIExpression(), !3878)
  %6 = fmul float %1, %3, !dbg !3882
    #dbg_value(float %6, !3877, !DIExpression(), !3878)
  %7 = fcmp ole float %6, %4, !dbg !3883
  %8 = fcmp olt float %5, 0x3F847AE140000000
  %9 = select i1 %7, i1 true, i1 %8, !dbg !3885
  br i1 %9, label %16, label %10, !dbg !3885

10:                                               ; preds = %2
  %11 = fsub float %6, %4, !dbg !3886
  %12 = fdiv float %11, %5, !dbg !3887
  %13 = fadd float %12, 0x3FEFAE1460000000, !dbg !3888
  %14 = fptosi float %13 to i32, !dbg !3889
    #dbg_value(ptr %0, !3798, !DIExpression(), !3890)
    #dbg_value(i32 %14, !3801, !DIExpression(), !3890)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4756, !dbg !3892
  store i32 %14, ptr %15, align 4, !dbg !3893
  br label %16, !dbg !3894

16:                                               ; preds = %2, %10
  ret void, !dbg !3895
}

; Function Attrs: noimplicitfloat
declare !dbg !3896 dso_local float @BtlAnim_GetLength(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3897 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3898 dso_local float @BtlAnim_GetStep(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3899 dso_local i32 @Port_Case07DeathBallCommitted(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3900 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3901 dso_local i32 @Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3902 dso_local i32 @Port_BigDeflectMatch(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3903 dso_local i32 @BtlMember_HasBlast(...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3904 dso_local i32 @BtlMember_SubBlast(...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3905 dso_local void @Port_BigDeflectClear(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3906 dso_local i32 @Battle_GetMode() local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nounwind }
attributes #10 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!41, !42, !43, !44, !45, !46, !47}
!llvm.ident = !{!48}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 992, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c", directory: "/tmp")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 360, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 45)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "sCase07Release", scope: !9, file: !2, line: 1075, type: !38, isLocal: true, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C89, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !11, globals: !17, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_coll_b.c", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!11 = !{!12, !16, !13}
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !14, line: 17, baseType: !15)
!14 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !{!0, !18, !7, !23, !28, !33}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1108, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !21)
!21 = !{!22}
!22 = !DISubrange(count: 26)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1091, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 192, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 24)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1442, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 416, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 52)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1820, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 15)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 512, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 16)
!41 = !{i32 7, !"Dwarf Version", i32 4}
!42 = !{i32 2, !"Debug Info Version", i32 3}
!43 = !{i32 1, !"wchar_size", i32 2}
!44 = !{i32 8, !"PIC Level", i32 2}
!45 = !{i32 7, !"uwtable", i32 2}
!46 = !{i32 1, !"MaxTLSAlign", i32 65536}
!47 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!48 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!49 = distinct !DISubprogram(name: "BtlColl_StartThrow", scope: !2, file: !2, line: 151, type: !50, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !204, keyInstructions: true)
!50 = !DISubroutineType(types: !51)
!51 = !{!13, !52, !52, !13, !203}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 64)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollChr", file: !54, line: 197, baseType: !55)
!54 = !DIFile(filename: "include/battle/btl_char_coll.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollChr", file: !54, line: 164, size: 45056, elements: !56)
!56 = !{!57, !58, !59, !60, !61, !101, !105, !106, !107, !108, !109, !110, !111, !112, !116, !117, !121, !151, !152, !153, !157, !178, !182, !183, !184, !185, !189, !192, !193, !194, !198, !199}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !55, file: !54, line: 165, baseType: !13, size: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !55, file: !54, line: 166, baseType: !13, size: 32, offset: 32)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !55, file: !54, line: 167, baseType: !13, size: 32, offset: 64)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !55, file: !54, line: 168, baseType: !13, size: 32, offset: 96)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !55, file: !54, line: 169, baseType: !62, size: 1728, offset: 128)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollPose", file: !54, line: 84, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollPose", file: !54, line: 70, size: 1728, elements: !64)
!64 = !{!65, !75, !76, !77, !83, !84, !86, !87, !88, !89, !91, !99, !100}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !63, file: !54, line: 71, baseType: !66, size: 128)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !67, line: 13, baseType: !68)
!67 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !67, line: 8, size: 128, elements: !69)
!69 = !{!70, !72, !73, !74}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !68, file: !67, line: 9, baseType: !71, size: 32)
!71 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !68, file: !67, line: 10, baseType: !71, size: 32, offset: 32)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !68, file: !67, line: 11, baseType: !71, size: 32, offset: 64)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !68, file: !67, line: 12, baseType: !71, size: 32, offset: 96)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !63, file: !54, line: 72, baseType: !66, size: 128, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !63, file: !54, line: 73, baseType: !66, size: 128, offset: 256)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !63, file: !54, line: 74, baseType: !78, size: 640, offset: 384)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 640, elements: !81)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !14, line: 14, baseType: !80)
!80 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!81 = !{!82}
!82 = !DISubrange(count: 80)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !63, file: !54, line: 75, baseType: !66, size: 128, offset: 1024)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !63, file: !54, line: 76, baseType: !85, size: 32, offset: 1152)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !14, line: 21, baseType: !71)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !63, file: !54, line: 77, baseType: !85, size: 32, offset: 1184)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !63, file: !54, line: 78, baseType: !85, size: 32, offset: 1216)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "velY", scope: !63, file: !54, line: 79, baseType: !85, size: 32, offset: 1248)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !63, file: !54, line: 80, baseType: !90, size: 128, offset: 1280)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 128, elements: !39)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "groundPos", scope: !63, file: !54, line: 81, baseType: !92, size: 128, align: 64, offset: 1408)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollVec", file: !54, line: 68, baseType: !93)
!93 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollVec", file: !54, line: 66, size: 128, align: 64, elements: !94)
!94 = !{!95, !96, !97, !98}
!95 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !93, file: !54, line: 67, baseType: !85, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !93, file: !54, line: 67, baseType: !85, size: 32, offset: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !93, file: !54, line: 67, baseType: !85, size: 32, offset: 64)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !93, file: !54, line: 67, baseType: !85, size: 32, offset: 96)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "groundNrm", scope: !63, file: !54, line: 82, baseType: !92, size: 128, align: 64, offset: 1536)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "groundFlags", scope: !63, file: !54, line: 83, baseType: !13, size: 32, offset: 1664)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unkE8", scope: !55, file: !54, line: 170, baseType: !102, size: 26816, offset: 1856)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 26816, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 3352)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "dodgeA", scope: !55, file: !54, line: 171, baseType: !13, size: 32, offset: 28672)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "dodgeB", scope: !55, file: !54, line: 172, baseType: !13, size: 32, offset: 28704)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unkE08", scope: !55, file: !54, line: 173, baseType: !13, size: 32, offset: 28736)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0C", scope: !55, file: !54, line: 174, baseType: !13, size: 32, offset: 28768)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "unkE10", scope: !55, file: !54, line: 175, baseType: !13, size: 32, offset: 28800)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unkE14", scope: !55, file: !54, line: 176, baseType: !13, size: 32, offset: 28832)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "noFlinch", scope: !55, file: !54, line: 177, baseType: !13, size: 32, offset: 28864)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "unkE1C", scope: !55, file: !54, line: 178, baseType: !113, size: 320, offset: 28896)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 320, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 40)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "unkE44", scope: !55, file: !54, line: 179, baseType: !85, size: 32, offset: 29216)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unkE48", scope: !55, file: !54, line: 180, baseType: !118, size: 576, offset: 29248)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 576, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 72)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "thr", scope: !55, file: !54, line: 181, baseType: !122, size: 832, offset: 29824)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollThrow", file: !54, line: 141, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollThrow", file: !54, line: 114, size: 832, elements: !124)
!124 = !{!125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "tech", scope: !123, file: !54, line: 115, baseType: !13, size: 32)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "atkSide", scope: !123, file: !54, line: 116, baseType: !13, size: 32, offset: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "defSide", scope: !123, file: !54, line: 117, baseType: !13, size: 32, offset: 64)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !123, file: !54, line: 118, baseType: !13, size: 32, offset: 96)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !123, file: !54, line: 119, baseType: !13, size: 32, offset: 128)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !123, file: !54, line: 120, baseType: !13, size: 32, offset: 160)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !123, file: !54, line: 121, baseType: !13, size: 32, offset: 192)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !123, file: !54, line: 122, baseType: !13, size: 32, offset: 224)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !123, file: !54, line: 123, baseType: !13, size: 32, offset: 256)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !123, file: !54, line: 124, baseType: !13, size: 32, offset: 288)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !123, file: !54, line: 125, baseType: !13, size: 32, offset: 320)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !123, file: !54, line: 126, baseType: !13, size: 32, offset: 352)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !123, file: !54, line: 127, baseType: !13, size: 32, offset: 384)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !123, file: !54, line: 128, baseType: !13, size: 32, offset: 416)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !123, file: !54, line: 129, baseType: !13, size: 32, offset: 448)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !123, file: !54, line: 130, baseType: !13, size: 32, offset: 480)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !123, file: !54, line: 131, baseType: !13, size: 32, offset: 512)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !123, file: !54, line: 132, baseType: !13, size: 32, offset: 544)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !123, file: !54, line: 133, baseType: !13, size: 32, offset: 576)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !123, file: !54, line: 134, baseType: !13, size: 32, offset: 608)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !123, file: !54, line: 135, baseType: !13, size: 32, offset: 640)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !123, file: !54, line: 136, baseType: !13, size: 32, offset: 672)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !123, file: !54, line: 137, baseType: !13, size: 32, offset: 704)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C", scope: !123, file: !54, line: 138, baseType: !13, size: 32, offset: 736)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk60", scope: !123, file: !54, line: 139, baseType: !85, size: 32, offset: 768)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !123, file: !54, line: 140, baseType: !85, size: 32, offset: 800)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unkEF8", scope: !55, file: !54, line: 182, baseType: !118, size: 576, offset: 30656)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unkF40", scope: !55, file: !54, line: 183, baseType: !13, size: 32, offset: 31232)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unkF44", scope: !55, file: !54, line: 184, baseType: !154, size: 864, offset: 31264)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 864, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 108)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !55, file: !54, line: 185, baseType: !158, size: 576, offset: 32128)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollReact", file: !54, line: 161, baseType: !159)
!159 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollReact", file: !54, line: 144, size: 576, elements: !160)
!160 = !{!161, !162, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !159, file: !54, line: 145, baseType: !13, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !159, file: !54, line: 147, baseType: !163, size: 64, offset: 32)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 64, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 2)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !159, file: !54, line: 148, baseType: !13, size: 32, offset: 96)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !159, file: !54, line: 150, baseType: !163, size: 64, offset: 128)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !159, file: !54, line: 151, baseType: !13, size: 32, offset: 192)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "dirYaw", scope: !159, file: !54, line: 152, baseType: !85, size: 32, offset: 224)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "faceYaw", scope: !159, file: !54, line: 153, baseType: !85, size: 32, offset: 256)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !159, file: !54, line: 154, baseType: !85, size: 32, offset: 288)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !159, file: !54, line: 155, baseType: !163, size: 64, offset: 320)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "stun", scope: !159, file: !54, line: 156, baseType: !13, size: 32, offset: 384)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk34", scope: !159, file: !54, line: 157, baseType: !13, size: 32, offset: 416)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !159, file: !54, line: 158, baseType: !13, size: 32, offset: 448)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !159, file: !54, line: 159, baseType: !163, size: 64, offset: 480)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !159, file: !54, line: 160, baseType: !13, size: 32, offset: 544)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unkFF8", scope: !55, file: !54, line: 186, baseType: !179, size: 928, offset: 32704)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 928, elements: !180)
!180 = !{!181}
!181 = !DISubrange(count: 116)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unk106C", scope: !55, file: !54, line: 187, baseType: !13, size: 32, offset: 33632)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk1070", scope: !55, file: !54, line: 188, baseType: !13, size: 32, offset: 33664)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk1074", scope: !55, file: !54, line: 189, baseType: !13, size: 32, offset: 33696)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk1078", scope: !55, file: !54, line: 190, baseType: !186, size: 4224, offset: 33728)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 4224, elements: !187)
!187 = !{!188}
!188 = !DISubrange(count: 528)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "actBits", scope: !55, file: !54, line: 191, baseType: !190, size: 64, offset: 37952)
!190 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !14, line: 20, baseType: !191)
!191 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk1290", scope: !55, file: !54, line: 192, baseType: !13, size: 32, offset: 38016)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk1294", scope: !55, file: !54, line: 193, baseType: !13, size: 32, offset: 38048)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk1298", scope: !55, file: !54, line: 194, baseType: !195, size: 1600, offset: 38080)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 1600, elements: !196)
!196 = !{!197}
!197 = !DISubrange(count: 200)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "deflectDir", scope: !55, file: !54, line: 195, baseType: !66, size: 128, offset: 39680)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "unk1370", scope: !55, file: !54, line: 196, baseType: !200, size: 5248, offset: 39808)
!200 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 5248, elements: !201)
!201 = !{!202}
!202 = !DISubrange(count: 656)
!203 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !14, line: 18, baseType: !16)
!204 = !{!205, !206, !207, !208, !209, !210, !211}
!205 = !DILocalVariable(name: "atk", arg: 1, scope: !49, file: !2, line: 151, type: !52)
!206 = !DILocalVariable(name: "def", arg: 2, scope: !49, file: !2, line: 151, type: !52)
!207 = !DILocalVariable(name: "slot", arg: 3, scope: !49, file: !2, line: 151, type: !13)
!208 = !DILocalVariable(name: "techFlags", arg: 4, scope: !49, file: !2, line: 151, type: !203)
!209 = !DILocalVariable(name: "pick", scope: !49, file: !2, line: 155, type: !13)
!210 = !DILocalVariable(name: "back", scope: !49, file: !2, line: 156, type: !13)
!211 = !DILocalVariable(name: "yaw", scope: !49, file: !2, line: 157, type: !85)
!212 = !DILocation(line: 0, scope: !49)
!213 = !DILocation(line: 153, column: 33, scope: !214)
!214 = distinct !DILexicalBlock(scope: !49, file: !2, line: 153, column: 8)
!215 = !DILocation(line: 153, column: 43, scope: !214)
!216 = !DILocation(line: 153, column: 8, scope: !214)
!217 = !DILocation(line: 153, column: 48, scope: !214, atomGroup: 1, atomRank: 2)
!218 = !DILocation(line: 153, column: 48, scope: !214, atomGroup: 1, atomRank: 1)
!219 = !DILocation(line: 159, column: 14, scope: !220)
!220 = distinct !DILexicalBlock(scope: !49, file: !2, line: 159, column: 9)
!221 = !DILocation(line: 159, column: 20, scope: !220)
!222 = !DILocation(line: 159, column: 23, scope: !220, atomGroup: 4, atomRank: 2)
!223 = !DILocation(line: 159, column: 23, scope: !220, atomGroup: 4, atomRank: 1)
!224 = !DILocation(line: 162, column: 9, scope: !225)
!225 = distinct !DILexicalBlock(scope: !49, file: !2, line: 162, column: 9)
!226 = !DILocation(line: 162, column: 9, scope: !225, atomGroup: 6, atomRank: 2)
!227 = !DILocation(line: 162, column: 9, scope: !225, atomGroup: 6, atomRank: 1)
!228 = !DILocation(line: 165, column: 9, scope: !229)
!229 = distinct !DILexicalBlock(scope: !49, file: !2, line: 165, column: 9)
!230 = !DILocation(line: 165, column: 9, scope: !229, atomGroup: 8, atomRank: 2)
!231 = !DILocation(line: 165, column: 9, scope: !229, atomGroup: 8, atomRank: 1)
!232 = !DILocation(line: 168, column: 10, scope: !233)
!233 = distinct !DILexicalBlock(scope: !49, file: !2, line: 168, column: 9)
!234 = !DILocation(line: 168, column: 10, scope: !233, atomGroup: 10, atomRank: 2)
!235 = !DILocation(line: 168, column: 9, scope: !233, atomGroup: 10, atomRank: 1)
!236 = !DILocation(line: 171, column: 5, scope: !49)
!237 = !DILocation(line: 172, column: 21, scope: !49, atomGroup: 12, atomRank: 2)
!238 = !DILocation(line: 172, column: 10, scope: !49)
!239 = !DILocation(line: 172, column: 19, scope: !49, atomGroup: 12, atomRank: 1)
!240 = !DILocation(line: 173, column: 29, scope: !49, atomGroup: 13, atomRank: 2)
!241 = !DILocation(line: 173, column: 14, scope: !49)
!242 = !DILocation(line: 173, column: 22, scope: !49, atomGroup: 13, atomRank: 1)
!243 = !DILocation(line: 174, column: 29, scope: !49, atomGroup: 14, atomRank: 2)
!244 = !DILocation(line: 174, column: 14, scope: !49)
!245 = !DILocation(line: 174, column: 22, scope: !49, atomGroup: 14, atomRank: 1)
!246 = !DILocation(line: 175, column: 14, scope: !49)
!247 = !DILocation(line: 175, column: 19, scope: !49, atomGroup: 15, atomRank: 1)
!248 = !DILocation(line: 176, column: 22, scope: !49, atomGroup: 16, atomRank: 2)
!249 = !DILocation(line: 176, column: 14, scope: !49)
!250 = !DILocation(line: 176, column: 20, scope: !49, atomGroup: 16, atomRank: 1)
!251 = !DILocation(line: 177, column: 22, scope: !49, atomGroup: 17, atomRank: 2)
!252 = !DILocation(line: 177, column: 14, scope: !49)
!253 = !DILocation(line: 177, column: 20, scope: !49, atomGroup: 17, atomRank: 1)
!254 = !DILocation(line: 178, column: 22, scope: !49, atomGroup: 18, atomRank: 2)
!255 = !DILocation(line: 178, column: 14, scope: !49)
!256 = !DILocation(line: 178, column: 20, scope: !49, atomGroup: 18, atomRank: 1)
!257 = !DILocation(line: 179, column: 22, scope: !49, atomGroup: 19, atomRank: 2)
!258 = !DILocation(line: 179, column: 14, scope: !49)
!259 = !DILocation(line: 179, column: 20, scope: !49, atomGroup: 19, atomRank: 1)
!260 = !DILocation(line: 180, column: 22, scope: !49, atomGroup: 20, atomRank: 2)
!261 = !DILocation(line: 180, column: 14, scope: !49)
!262 = !DILocation(line: 180, column: 20, scope: !49, atomGroup: 20, atomRank: 1)
!263 = !DILocation(line: 181, column: 22, scope: !49, atomGroup: 21, atomRank: 2)
!264 = !DILocation(line: 181, column: 14, scope: !49)
!265 = !DILocation(line: 181, column: 20, scope: !49, atomGroup: 21, atomRank: 1)
!266 = !DILocation(line: 182, column: 22, scope: !49, atomGroup: 22, atomRank: 2)
!267 = !DILocation(line: 182, column: 14, scope: !49)
!268 = !DILocation(line: 182, column: 20, scope: !49, atomGroup: 22, atomRank: 1)
!269 = !DILocation(line: 183, column: 5, scope: !49)
!270 = !DILocation(line: 184, column: 26, scope: !49)
!271 = !DILocation(line: 184, column: 47, scope: !49)
!272 = !DILocation(line: 184, column: 47, scope: !49, atomGroup: 23, atomRank: 2)
!273 = !DILocation(line: 184, column: 16, scope: !49)
!274 = !DILocation(line: 184, column: 24, scope: !49, atomGroup: 23, atomRank: 1)
!275 = !DILocation(line: 185, column: 16, scope: !49)
!276 = !DILocation(line: 185, column: 22, scope: !49, atomGroup: 24, atomRank: 1)
!277 = !DILocation(line: 187, column: 19, scope: !278, atomGroup: 26, atomRank: 1)
!278 = distinct !DILexicalBlock(scope: !49, file: !2, line: 187, column: 9)
!279 = !DILocation(line: 190, column: 19, scope: !280)
!280 = distinct !DILexicalBlock(scope: !49, file: !2, line: 190, column: 9)
!281 = !DILocation(line: 190, column: 19, scope: !280, atomGroup: 28, atomRank: 2)
!282 = !DILocation(line: 190, column: 19, scope: !280, atomGroup: 28, atomRank: 1)
!283 = !DILocation(line: 191, column: 16, scope: !284)
!284 = distinct !DILexicalBlock(scope: !280, file: !2, line: 190, column: 28)
!285 = !DILocation(line: 191, column: 36, scope: !284, atomGroup: 29, atomRank: 3)
!286 = !DILocation(line: 191, column: 36, scope: !284, atomGroup: 29, atomRank: 2)
!287 = !DILocation(line: 192, column: 5, scope: !284)
!288 = !DILocation(line: 193, column: 14, scope: !49)
!289 = !DILocation(line: 193, column: 20, scope: !49, atomGroup: 30, atomRank: 1)
!290 = !DILocation(line: 194, column: 22, scope: !49, atomGroup: 31, atomRank: 2)
!291 = !DILocation(line: 194, column: 14, scope: !49)
!292 = !DILocation(line: 194, column: 20, scope: !49, atomGroup: 31, atomRank: 1)
!293 = !DILocation(line: 195, column: 19, scope: !294)
!294 = distinct !DILexicalBlock(scope: !49, file: !2, line: 195, column: 9)
!295 = !DILocation(line: 195, column: 19, scope: !294, atomGroup: 32, atomRank: 2)
!296 = !DILocation(line: 0, scope: !294)
!297 = !DILocation(line: 195, column: 19, scope: !294, atomGroup: 32, atomRank: 1)
!298 = !DILocation(line: 196, column: 24, scope: !299, atomGroup: 33, atomRank: 1)
!299 = distinct !DILexicalBlock(scope: !294, file: !2, line: 195, column: 31)
!300 = !DILocation(line: 197, column: 26, scope: !299, atomGroup: 34, atomRank: 2)
!301 = !DILocation(line: 197, column: 18, scope: !299)
!302 = !DILocation(line: 197, column: 24, scope: !299, atomGroup: 34, atomRank: 1)
!303 = !DILocation(line: 198, column: 26, scope: !299, atomGroup: 35, atomRank: 2)
!304 = !DILocation(line: 199, column: 5, scope: !299)
!305 = !DILocation(line: 200, column: 24, scope: !306, atomGroup: 36, atomRank: 1)
!306 = distinct !DILexicalBlock(scope: !294, file: !2, line: 199, column: 12)
!307 = !DILocation(line: 201, column: 18, scope: !306)
!308 = !DILocation(line: 201, column: 24, scope: !306, atomGroup: 37, atomRank: 1)
!309 = !DILocation(line: 204, column: 14, scope: !49)
!310 = !DILocation(line: 204, column: 20, scope: !49, atomGroup: 39, atomRank: 1)
!311 = !DILocation(line: 205, column: 9, scope: !312)
!312 = distinct !DILexicalBlock(scope: !49, file: !2, line: 205, column: 9)
!313 = !DILocation(line: 205, column: 39, scope: !312)
!314 = !DILocation(line: 205, column: 39, scope: !312, atomGroup: 40, atomRank: 2)
!315 = !DILocation(line: 205, column: 39, scope: !312, atomGroup: 40, atomRank: 1)
!316 = !DILocation(line: 206, column: 24, scope: !317, atomGroup: 41, atomRank: 1)
!317 = distinct !DILexicalBlock(scope: !312, file: !2, line: 205, column: 52)
!318 = !DILocation(line: 207, column: 5, scope: !317)
!319 = !DILocation(line: 208, column: 14, scope: !49)
!320 = !DILocation(line: 208, column: 20, scope: !49, atomGroup: 42, atomRank: 1)
!321 = !DILocation(line: 209, column: 14, scope: !49)
!322 = !DILocation(line: 209, column: 20, scope: !49, atomGroup: 43, atomRank: 1)
!323 = !DILocation(line: 210, column: 19, scope: !324)
!324 = distinct !DILexicalBlock(scope: !49, file: !2, line: 210, column: 9)
!325 = !DILocation(line: 210, column: 19, scope: !324, atomGroup: 44, atomRank: 2)
!326 = !DILocation(line: 210, column: 19, scope: !324, atomGroup: 44, atomRank: 1)
!327 = !DILocation(line: 211, column: 13, scope: !328)
!328 = distinct !DILexicalBlock(scope: !329, file: !2, line: 211, column: 13)
!329 = distinct !DILexicalBlock(scope: !324, file: !2, line: 210, column: 29)
!330 = !DILocation(line: 211, column: 44, scope: !328)
!331 = !DILocation(line: 211, column: 50, scope: !328, atomGroup: 45, atomRank: 2)
!332 = !DILocation(line: 211, column: 50, scope: !328, atomGroup: 45, atomRank: 1)
!333 = !DILocation(line: 212, column: 28, scope: !334, atomGroup: 46, atomRank: 1)
!334 = distinct !DILexicalBlock(scope: !328, file: !2, line: 211, column: 56)
!335 = !DILocation(line: 213, column: 9, scope: !334)
!336 = !DILocation(line: 215, column: 14, scope: !49)
!337 = !DILocation(line: 215, column: 20, scope: !49, atomGroup: 47, atomRank: 1)
!338 = !DILocation(line: 216, column: 19, scope: !339)
!339 = distinct !DILexicalBlock(scope: !49, file: !2, line: 216, column: 9)
!340 = !DILocation(line: 216, column: 19, scope: !339, atomGroup: 48, atomRank: 2)
!341 = !DILocation(line: 216, column: 19, scope: !339, atomGroup: 48, atomRank: 1)
!342 = !DILocation(line: 217, column: 13, scope: !343)
!343 = distinct !DILexicalBlock(scope: !344, file: !2, line: 217, column: 13)
!344 = distinct !DILexicalBlock(scope: !339, file: !2, line: 216, column: 30)
!345 = !DILocation(line: 217, column: 44, scope: !343)
!346 = !DILocation(line: 217, column: 50, scope: !343, atomGroup: 49, atomRank: 2)
!347 = !DILocation(line: 217, column: 50, scope: !343, atomGroup: 49, atomRank: 1)
!348 = !DILocation(line: 218, column: 28, scope: !349, atomGroup: 50, atomRank: 1)
!349 = distinct !DILexicalBlock(scope: !343, file: !2, line: 217, column: 56)
!350 = !DILocation(line: 219, column: 9, scope: !349)
!351 = !DILocation(line: 221, column: 14, scope: !49)
!352 = !DILocation(line: 222, column: 19, scope: !353, atomGroup: 52, atomRank: 1)
!353 = distinct !DILexicalBlock(scope: !49, file: !2, line: 222, column: 9)
!354 = !DILocation(line: 225, column: 14, scope: !49)
!355 = !DILocation(line: 226, column: 19, scope: !356, atomGroup: 55, atomRank: 1)
!356 = distinct !DILexicalBlock(scope: !49, file: !2, line: 226, column: 9)
!357 = !DILocation(line: 229, column: 14, scope: !49)
!358 = !DILocation(line: 229, column: 20, scope: !49, atomGroup: 57, atomRank: 1)
!359 = !DILocation(line: 230, column: 26, scope: !360)
!360 = distinct !DILexicalBlock(scope: !49, file: !2, line: 230, column: 9)
!361 = !DILocation(line: 230, column: 9, scope: !360)
!362 = !DILocation(line: 230, column: 46, scope: !360)
!363 = !DILocation(line: 230, column: 46, scope: !360, atomGroup: 58, atomRank: 2)
!364 = !DILocation(line: 230, column: 46, scope: !360, atomGroup: 58, atomRank: 1)
!365 = !DILocation(line: 231, column: 24, scope: !366, atomGroup: 59, atomRank: 1)
!366 = distinct !DILexicalBlock(scope: !360, file: !2, line: 230, column: 55)
!367 = !DILocation(line: 232, column: 5, scope: !366)
!368 = !DILocation(line: 233, column: 14, scope: !49)
!369 = !DILocation(line: 234, column: 19, scope: !370, atomGroup: 61, atomRank: 1)
!370 = distinct !DILexicalBlock(scope: !49, file: !2, line: 234, column: 9)
!371 = !DILocation(line: 237, column: 10, scope: !49)
!372 = !DILocation(line: 237, column: 19, scope: !49, atomGroup: 63, atomRank: 1)
!373 = !DILocation(line: 238, column: 30, scope: !49, atomGroup: 64, atomRank: 2)
!374 = !DILocation(line: 238, column: 10, scope: !49)
!375 = !DILocation(line: 238, column: 19, scope: !49, atomGroup: 64, atomRank: 1)
!376 = !DILocation(line: 239, column: 33, scope: !49, atomGroup: 65, atomRank: 2)
!377 = !DILocation(line: 239, column: 14, scope: !49)
!378 = !DILocation(line: 239, column: 22, scope: !49, atomGroup: 65, atomRank: 1)
!379 = !DILocation(line: 240, column: 33, scope: !49, atomGroup: 66, atomRank: 2)
!380 = !DILocation(line: 240, column: 14, scope: !49)
!381 = !DILocation(line: 240, column: 22, scope: !49, atomGroup: 66, atomRank: 1)
!382 = !DILocation(line: 241, column: 30, scope: !49, atomGroup: 67, atomRank: 2)
!383 = !DILocation(line: 241, column: 14, scope: !49)
!384 = !DILocation(line: 241, column: 19, scope: !49, atomGroup: 67, atomRank: 1)
!385 = !DILocation(line: 242, column: 31, scope: !49, atomGroup: 68, atomRank: 2)
!386 = !DILocation(line: 242, column: 14, scope: !49)
!387 = !DILocation(line: 242, column: 20, scope: !49, atomGroup: 68, atomRank: 1)
!388 = !DILocation(line: 243, column: 14, scope: !49)
!389 = !DILocation(line: 243, column: 20, scope: !49, atomGroup: 69, atomRank: 1)
!390 = !DILocation(line: 244, column: 14, scope: !49)
!391 = !DILocation(line: 244, column: 20, scope: !49, atomGroup: 70, atomRank: 1)
!392 = !DILocation(line: 245, column: 14, scope: !49)
!393 = !DILocation(line: 245, column: 20, scope: !49, atomGroup: 71, atomRank: 1)
!394 = !DILocation(line: 246, column: 14, scope: !49)
!395 = !DILocation(line: 246, column: 20, scope: !49, atomGroup: 72, atomRank: 1)
!396 = !DILocation(line: 247, column: 31, scope: !49, atomGroup: 73, atomRank: 2)
!397 = !DILocation(line: 247, column: 14, scope: !49)
!398 = !DILocation(line: 247, column: 20, scope: !49, atomGroup: 73, atomRank: 1)
!399 = !DILocation(line: 248, column: 31, scope: !49, atomGroup: 74, atomRank: 2)
!400 = !DILocation(line: 248, column: 14, scope: !49)
!401 = !DILocation(line: 248, column: 20, scope: !49, atomGroup: 74, atomRank: 1)
!402 = !DILocation(line: 249, column: 31, scope: !49, atomGroup: 75, atomRank: 2)
!403 = !DILocation(line: 249, column: 14, scope: !49)
!404 = !DILocation(line: 249, column: 20, scope: !49, atomGroup: 75, atomRank: 1)
!405 = !DILocation(line: 250, column: 31, scope: !49)
!406 = !DILocation(line: 250, column: 31, scope: !49, atomGroup: 76, atomRank: 2)
!407 = !DILocation(line: 250, column: 14, scope: !49)
!408 = !DILocation(line: 250, column: 20, scope: !49, atomGroup: 76, atomRank: 1)
!409 = !DILocation(line: 251, column: 31, scope: !49)
!410 = !DILocation(line: 251, column: 31, scope: !49, atomGroup: 77, atomRank: 2)
!411 = !DILocation(line: 251, column: 14, scope: !49)
!412 = !DILocation(line: 251, column: 20, scope: !49, atomGroup: 77, atomRank: 1)
!413 = !DILocation(line: 252, column: 31, scope: !49, atomGroup: 78, atomRank: 2)
!414 = !DILocation(line: 252, column: 14, scope: !49)
!415 = !DILocation(line: 252, column: 20, scope: !49, atomGroup: 78, atomRank: 1)
!416 = !DILocation(line: 253, column: 31, scope: !49, atomGroup: 79, atomRank: 2)
!417 = !DILocation(line: 253, column: 14, scope: !49)
!418 = !DILocation(line: 253, column: 20, scope: !49, atomGroup: 79, atomRank: 1)
!419 = !DILocation(line: 254, column: 31, scope: !49, atomGroup: 80, atomRank: 2)
!420 = !DILocation(line: 254, column: 14, scope: !49)
!421 = !DILocation(line: 254, column: 20, scope: !49, atomGroup: 80, atomRank: 1)
!422 = !DILocation(line: 255, column: 31, scope: !49, atomGroup: 81, atomRank: 2)
!423 = !DILocation(line: 255, column: 14, scope: !49)
!424 = !DILocation(line: 255, column: 20, scope: !49, atomGroup: 81, atomRank: 1)
!425 = !DILocation(line: 256, column: 31, scope: !49, atomGroup: 82, atomRank: 2)
!426 = !DILocation(line: 256, column: 14, scope: !49)
!427 = !DILocation(line: 256, column: 20, scope: !49, atomGroup: 82, atomRank: 1)
!428 = !DILocation(line: 257, column: 31, scope: !49, atomGroup: 83, atomRank: 2)
!429 = !DILocation(line: 257, column: 14, scope: !49)
!430 = !DILocation(line: 257, column: 20, scope: !49, atomGroup: 83, atomRank: 1)
!431 = !DILocation(line: 258, column: 31, scope: !49, atomGroup: 84, atomRank: 2)
!432 = !DILocation(line: 258, column: 14, scope: !49)
!433 = !DILocation(line: 258, column: 20, scope: !49, atomGroup: 84, atomRank: 1)
!434 = !DILocation(line: 259, column: 31, scope: !49, atomGroup: 85, atomRank: 2)
!435 = !DILocation(line: 259, column: 14, scope: !49)
!436 = !DILocation(line: 259, column: 20, scope: !49, atomGroup: 85, atomRank: 1)
!437 = !DILocation(line: 260, column: 31, scope: !49, atomGroup: 86, atomRank: 2)
!438 = !DILocation(line: 260, column: 14, scope: !49)
!439 = !DILocation(line: 260, column: 20, scope: !49, atomGroup: 86, atomRank: 1)
!440 = !DILocation(line: 261, column: 31, scope: !49, atomGroup: 87, atomRank: 2)
!441 = !DILocation(line: 261, column: 14, scope: !49)
!442 = !DILocation(line: 261, column: 20, scope: !49, atomGroup: 87, atomRank: 1)
!443 = !DILocation(line: 262, column: 5, scope: !49)
!444 = !DILocation(line: 263, column: 22, scope: !49, atomGroup: 88, atomRank: 2)
!445 = !DILocation(line: 264, column: 16, scope: !49)
!446 = !DILocation(line: 264, column: 24, scope: !49, atomGroup: 89, atomRank: 1)
!447 = !DILocation(line: 265, column: 35, scope: !49, atomGroup: 90, atomRank: 2)
!448 = !DILocation(line: 265, column: 16, scope: !49)
!449 = !DILocation(line: 265, column: 22, scope: !49, atomGroup: 90, atomRank: 1)
!450 = !DILocation(line: 266, column: 16, scope: !49)
!451 = !DILocation(line: 266, column: 23, scope: !49, atomGroup: 91, atomRank: 1)
!452 = !DILocation(line: 267, column: 16, scope: !49)
!453 = !DILocation(line: 267, column: 21, scope: !49, atomGroup: 92, atomRank: 1)
!454 = !DILocation(line: 268, column: 5, scope: !49)
!455 = !DILocation(line: 269, column: 5, scope: !49)
!456 = !DILocation(line: 270, column: 5, scope: !49)
!457 = !DILocation(line: 271, column: 5, scope: !49)
!458 = !DILocation(line: 272, column: 5, scope: !49)
!459 = !DILocation(line: 273, column: 5, scope: !49)
!460 = !DILocation(line: 274, column: 5, scope: !49)
!461 = !DILocation(line: 275, column: 5, scope: !49)
!462 = !DILocation(line: 276, column: 5, scope: !49, atomGroup: 93, atomRank: 1)
!463 = !DILocation(line: 0, scope: !464)
!464 = distinct !DILexicalBlock(scope: !49, file: !2, line: 276, column: 19)
!465 = !DILocation(line: 288, column: 92, scope: !466)
!466 = distinct !DILexicalBlock(scope: !49, file: !2, line: 288, column: 5)
!467 = !DILocation(line: 288, column: 102, scope: !466)
!468 = !DILocation(line: 288, column: 59, scope: !466)
!469 = !DILocation(line: 290, column: 5, scope: !49, atomGroup: 97, atomRank: 1)
!470 = !DILocation(line: 291, column: 1, scope: !49, atomGroup: 98, atomRank: 1)
!471 = !DISubprogram(name: "Port_PowerArmorTier", scope: !2, file: !2, line: 9, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = !DISubroutineType(types: !473)
!473 = !{!15, !15, !15}
!474 = !DISubprogram(name: "BtlChar_IsDead", scope: !2, file: !2, line: 32, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!475 = !DISubroutineType(types: !476)
!476 = !{!13, !52}
!477 = !DISubprogram(name: "BtlChar_TestFlag", scope: !2, file: !2, line: 39, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = !DISubroutineType(types: !479)
!479 = !{!13, !52, !13}
!480 = !DISubprogram(name: "BtlChar_SetFlag", scope: !2, file: !2, line: 40, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!481 = !DISubroutineType(types: !482)
!482 = !{null, !52, !13}
!483 = !DISubprogram(name: "BtlSuper_GetId", scope: !2, file: !2, line: 110, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DISubprogram(name: "BtlSuper_GetStepCount", scope: !2, file: !2, line: 123, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!485 = !DISubprogram(name: "BtlSuper_GetThrowChara", scope: !2, file: !2, line: 130, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!486 = !DISubprogram(name: "BtlSuper_GetThrowCostume", scope: !2, file: !2, line: 131, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubprogram(name: "BtlSuper_GetThrowGauge20", scope: !2, file: !2, line: 132, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!488 = !DISubprogram(name: "BtlSuper_GetUnk226", scope: !2, file: !2, line: 134, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubprogram(name: "BtlSuper_GetUnk220", scope: !2, file: !2, line: 133, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DISubprogram(name: "BtlSuper_GetLastStep", scope: !2, file: !2, line: 135, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = !DISubprogram(name: "BtlChar_GetPos", scope: !2, file: !2, line: 29, type: !492, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!492 = !DISubroutineType(types: !493)
!493 = !{!494, !52}
!494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!495 = !DISubprogram(name: "BtlChar_FrameMod", scope: !2, file: !2, line: 33, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!496 = !DISubroutineType(types: !497)
!497 = !{!13, !13}
!498 = !DISubprogram(name: "BtlSuper_GetUnk14D", scope: !2, file: !2, line: 120, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!499 = !DISubprogram(name: "BtlSuper_GetThrowAngleA", scope: !2, file: !2, line: 128, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!500 = !DISubroutineType(types: !501)
!501 = !{!85, !52, !13}
!502 = !DISubprogram(name: "BtlSuper_GetThrowAngleB", scope: !2, file: !2, line: 129, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!503 = !DISubprogram(name: "BtlSuper_GetFlagsA", scope: !2, file: !2, line: 108, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!504 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !2, file: !2, line: 65, type: !505, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!505 = !DISubroutineType(types: !506)
!506 = !{!507, !52}
!507 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !508, size: 64)
!508 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollGauge", file: !54, line: 63, baseType: !509)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollGauge", file: !54, line: 59, size: 288, elements: !510)
!510 = !{!511, !512, !516}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !509, file: !54, line: 60, baseType: !13, size: 32)
!512 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !509, file: !54, line: 61, baseType: !513, size: 224, offset: 32)
!513 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 224, elements: !514)
!514 = !{!515}
!515 = !DISubrange(count: 28)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !509, file: !54, line: 62, baseType: !13, size: 32, offset: 256)
!517 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !2, file: !2, line: 61, type: !518, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!518 = !DISubroutineType(types: !519)
!519 = !{!203, !13}
!520 = !DISubprogram(name: "BtlAnim_GetId", scope: !2, file: !2, line: 60, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!521 = !DISubprogram(name: "BtlChar_RaiseFirstClash", scope: !2, file: !2, line: 76, type: !522, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!522 = !DISubroutineType(types: !523)
!523 = !{null, !52}
!524 = !DISubprogram(name: "BtlEvent_Raise", scope: !2, file: !2, line: 47, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!525 = !DISubroutineType(types: !526)
!526 = !{null, !13, !13}
!527 = !DISubprogram(name: "Port_StoryPairedRushStarted", scope: !2, file: !2, line: 288, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!528 = !DISubroutineType(types: !529)
!529 = !{null, !15, !15, !15}
!530 = distinct !DISubprogram(name: "BtlColl_IsFacing", scope: !2, file: !2, line: 295, type: !531, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !533, keyInstructions: true)
!531 = !DISubroutineType(types: !532)
!532 = !{!13, !52, !85}
!533 = !{!534, !535}
!534 = !DILocalVariable(name: "chr", arg: 1, scope: !530, file: !2, line: 295, type: !52)
!535 = !DILocalVariable(name: "yaw", arg: 2, scope: !530, file: !2, line: 295, type: !85)
!536 = !DILocation(line: 0, scope: !530)
!537 = !DILocation(line: 296, column: 43, scope: !538)
!538 = distinct !DILexicalBlock(scope: !530, file: !2, line: 296, column: 9)
!539 = !DILocation(line: 296, column: 68, scope: !538)
!540 = !DILocation(line: 296, column: 70, scope: !538)
!541 = !DILocation(line: 296, column: 25, scope: !538)
!542 = !DILocation(line: 296, column: 9, scope: !538)
!543 = !DILocation(line: 296, column: 78, scope: !538, atomGroup: 1, atomRank: 2)
!544 = !DILocation(line: 300, column: 1, scope: !530, atomGroup: 4, atomRank: 1)
!545 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !2, file: !2, line: 48, type: !546, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!546 = !DISubroutineType(types: !547)
!547 = !{!85, !85}
!548 = distinct !DISubprogram(name: "BtlColl_GetHitDir", scope: !2, file: !2, line: 303, type: !549, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !596, keyInstructions: true)
!549 = !DISubroutineType(types: !550)
!550 = !{!85, !52, !551, !595}
!551 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !552, size: 64)
!552 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollHit", file: !54, line: 56, baseType: !553)
!553 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollHit", file: !54, line: 41, size: 864, elements: !554)
!554 = !{!555, !556, !557, !558, !559, !560, !561, !562, !563, !564, !565, !569, !576}
!555 = !DIDerivedType(tag: DW_TAG_member, name: "ownerId", scope: !553, file: !54, line: 42, baseType: !13, size: 32)
!556 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !553, file: !54, line: 43, baseType: !13, size: 32, offset: 32)
!557 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !553, file: !54, line: 44, baseType: !13, size: 32, offset: 64)
!558 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !553, file: !54, line: 45, baseType: !13, size: 32, offset: 96)
!559 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !553, file: !54, line: 46, baseType: !90, size: 128, offset: 128)
!560 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !553, file: !54, line: 47, baseType: !66, size: 128, offset: 256)
!561 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !553, file: !54, line: 48, baseType: !90, size: 128, offset: 384)
!562 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !553, file: !54, line: 49, baseType: !66, size: 128, offset: 512)
!563 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !553, file: !54, line: 50, baseType: !13, size: 32, offset: 640)
!564 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !553, file: !54, line: 51, baseType: !13, size: 32, offset: 672)
!565 = !DIDerivedType(tag: DW_TAG_member, name: "unk58", scope: !553, file: !54, line: 53, baseType: !566, size: 96, offset: 704)
!566 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 96, elements: !567)
!567 = !{!568}
!568 = !DISubrange(count: 12)
!569 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !553, file: !54, line: 54, baseType: !570, size: 32, offset: 800)
!570 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !571, size: 32)
!571 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollOwner", file: !54, line: 27, baseType: !572)
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollOwner", file: !54, line: 23, size: 64, elements: !573)
!573 = !{!574, !575}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !572, file: !54, line: 24, baseType: !13, size: 32)
!575 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !572, file: !54, line: 25, baseType: !13, size: 32, offset: 32)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "atk", scope: !553, file: !54, line: 55, baseType: !577, size: 32, offset: 832)
!577 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !578, size: 32)
!578 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollAtk", file: !54, line: 37, baseType: !579)
!579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollAtk", file: !54, line: 30, size: 528, elements: !580)
!580 = !{!581, !582, !585, !589, !590, !594}
!581 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !579, file: !54, line: 31, baseType: !90, size: 128)
!582 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !579, file: !54, line: 32, baseType: !583, size: 16, offset: 128)
!583 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !14, line: 15, baseType: !584)
!584 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "unk12", scope: !579, file: !54, line: 33, baseType: !586, size: 48, offset: 144)
!586 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 48, elements: !587)
!587 = !{!588}
!588 = !DISubrange(count: 6)
!589 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !579, file: !54, line: 34, baseType: !583, size: 16, offset: 192)
!590 = !DIDerivedType(tag: DW_TAG_member, name: "unk1A", scope: !579, file: !54, line: 35, baseType: !591, size: 312, offset: 208)
!591 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 312, elements: !592)
!592 = !{!593}
!593 = !DISubrange(count: 39)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !579, file: !54, line: 36, baseType: !79, size: 8, offset: 520)
!595 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64)
!596 = !{!597, !598, !599, !600, !601, !602, !603, !604, !606, !607}
!597 = !DILocalVariable(name: "chr", arg: 1, scope: !548, file: !2, line: 303, type: !52)
!598 = !DILocalVariable(name: "hit", arg: 2, scope: !548, file: !2, line: 303, type: !551)
!599 = !DILocalVariable(name: "outDir", arg: 3, scope: !548, file: !2, line: 303, type: !595)
!600 = !DILocalVariable(name: "dir", scope: !548, file: !2, line: 304, type: !66)
!601 = !DILocalVariable(name: "p", scope: !548, file: !2, line: 305, type: !66)
!602 = !DILocalVariable(name: "fromPos", scope: !548, file: !2, line: 306, type: !13)
!603 = !DILocalVariable(name: "fromAtk", scope: !548, file: !2, line: 307, type: !13)
!604 = !DILocalVariable(name: "atk", scope: !548, file: !2, line: 308, type: !605)
!605 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !53, size: 32)
!606 = !DILocalVariable(name: "slot", scope: !548, file: !2, line: 309, type: !13)
!607 = !DILocalVariable(name: "yaw", scope: !548, file: !2, line: 310, type: !85)
!608 = distinct !DIAssignID()
!609 = !DILocation(line: 0, scope: !548)
!610 = distinct !DIAssignID()
!611 = !DILocation(line: 304, column: 5, scope: !548)
!612 = !DILocation(line: 305, column: 5, scope: !548)
!613 = !DILocation(line: 312, column: 14, scope: !614)
!614 = distinct !DILexicalBlock(scope: !548, file: !2, line: 312, column: 9)
!615 = !DILocation(line: 312, column: 20, scope: !614, atomGroup: 3, atomRank: 2)
!616 = !DILocation(line: 312, column: 25, scope: !614, atomGroup: 3, atomRank: 1)
!617 = !DILocation(line: 312, column: 46, scope: !614)
!618 = !DILocation(line: 312, column: 28, scope: !614)
!619 = !DILocation(line: 312, column: 51, scope: !614, atomGroup: 4, atomRank: 2)
!620 = !DILocation(line: 312, column: 25, scope: !614, atomGroup: 4, atomRank: 1)
!621 = !DILocation(line: 314, column: 5, scope: !622)
!622 = distinct !DILexicalBlock(scope: !614, file: !2, line: 312, column: 68)
!623 = !DILocation(line: 315, column: 14, scope: !624)
!624 = distinct !DILexicalBlock(scope: !548, file: !2, line: 315, column: 9)
!625 = !DILocation(line: 315, column: 19, scope: !624, atomGroup: 6, atomRank: 2)
!626 = !DILocation(line: 315, column: 24, scope: !624, atomGroup: 6, atomRank: 1)
!627 = !DILocation(line: 315, column: 32, scope: !624)
!628 = !DILocation(line: 315, column: 38, scope: !624, atomGroup: 7, atomRank: 2)
!629 = !DILocation(line: 315, column: 24, scope: !624, atomGroup: 7, atomRank: 1)
!630 = !DILocation(line: 316, column: 28, scope: !631)
!631 = distinct !DILexicalBlock(scope: !624, file: !2, line: 315, column: 44)
!632 = !DILocation(line: 316, column: 28, scope: !631, atomGroup: 8, atomRank: 2)
!633 = !DILocation(line: 317, column: 39, scope: !631)
!634 = !DILocation(line: 317, column: 15, scope: !631, atomGroup: 9, atomRank: 3)
!635 = !DILocation(line: 318, column: 9, scope: !631, atomGroup: 10, atomRank: 1)
!636 = !DILocation(line: 324, column: 17, scope: !637)
!637 = distinct !DILexicalBlock(scope: !638, file: !2, line: 324, column: 17)
!638 = distinct !DILexicalBlock(scope: !631, file: !2, line: 318, column: 23)
!639 = !DILocation(line: 324, column: 51, scope: !637, atomGroup: 14, atomRank: 2)
!640 = !DILocation(line: 324, column: 51, scope: !637, atomGroup: 14, atomRank: 1)
!641 = !DILocation(line: 331, column: 9, scope: !642, atomGroup: 18, atomRank: 1)
!642 = distinct !DILexicalBlock(scope: !548, file: !2, line: 331, column: 9)
!643 = !DILocation(line: 332, column: 36, scope: !644)
!644 = distinct !DILexicalBlock(scope: !642, file: !2, line: 331, column: 18)
!645 = !DILocation(line: 332, column: 9, scope: !644)
!646 = !DILocation(line: 333, column: 34, scope: !644)
!647 = !DILocation(line: 333, column: 9, scope: !644)
!648 = !DILocation(line: 334, column: 5, scope: !644)
!649 = !DILocation(line: 335, column: 9, scope: !650)
!650 = distinct !DILexicalBlock(scope: !651, file: !2, line: 334, column: 25)
!651 = distinct !DILexicalBlock(scope: !642, file: !2, line: 334, column: 16)
!652 = !DILocation(line: 336, column: 18, scope: !650)
!653 = !DILocation(line: 336, column: 13, scope: !650)
!654 = !DILocation(line: 336, column: 15, scope: !650)
!655 = !DILocation(line: 336, column: 15, scope: !650, atomGroup: 20, atomRank: 2)
!656 = !DILocation(line: 336, column: 15, scope: !650, atomGroup: 20, atomRank: 1)
!657 = distinct !DIAssignID()
!658 = !DILocation(line: 337, column: 9, scope: !650)
!659 = !DILocation(line: 338, column: 5, scope: !650)
!660 = !DILocation(line: 339, column: 31, scope: !661)
!661 = distinct !DILexicalBlock(scope: !651, file: !2, line: 338, column: 12)
!662 = !DILocation(line: 339, column: 9, scope: !661)
!663 = !DILocation(line: 341, column: 29, scope: !664)
!664 = distinct !DILexicalBlock(scope: !548, file: !2, line: 341, column: 9)
!665 = !DILocation(line: 341, column: 9, scope: !664)
!666 = !DILocation(line: 341, column: 32, scope: !664, atomGroup: 21, atomRank: 2)
!667 = !DILocation(line: 341, column: 48, scope: !664, atomGroup: 21, atomRank: 1)
!668 = !DILocation(line: 341, column: 71, scope: !664)
!669 = !DILocation(line: 341, column: 51, scope: !664)
!670 = !DILocation(line: 341, column: 74, scope: !664, atomGroup: 22, atomRank: 2)
!671 = !DILocation(line: 341, column: 48, scope: !664, atomGroup: 22, atomRank: 1)
!672 = !DILocation(line: 342, column: 9, scope: !673)
!673 = distinct !DILexicalBlock(scope: !664, file: !2, line: 341, column: 91)
!674 = !DILocation(line: 343, column: 31, scope: !673)
!675 = !DILocation(line: 343, column: 38, scope: !673)
!676 = !DILocation(line: 343, column: 15, scope: !673, atomGroup: 23, atomRank: 2)
!677 = !DILocation(line: 344, column: 5, scope: !673)
!678 = !DILocation(line: 345, column: 33, scope: !679)
!679 = distinct !DILexicalBlock(scope: !680, file: !2, line: 345, column: 13)
!680 = distinct !DILexicalBlock(scope: !664, file: !2, line: 344, column: 12)
!681 = !DILocation(line: 345, column: 13, scope: !679)
!682 = !DILocation(line: 345, column: 36, scope: !679, atomGroup: 24, atomRank: 2)
!683 = !DILocation(line: 345, column: 36, scope: !679, atomGroup: 24, atomRank: 1)
!684 = !DILocation(line: 346, column: 13, scope: !685)
!685 = distinct !DILexicalBlock(scope: !679, file: !2, line: 345, column: 53)
!686 = !DILocation(line: 347, column: 9, scope: !685)
!687 = !DILocation(line: 0, scope: !664)
!688 = !DILocation(line: 350, column: 16, scope: !689, atomGroup: 26, atomRank: 2)
!689 = distinct !DILexicalBlock(scope: !548, file: !2, line: 350, column: 9)
!690 = !DILocation(line: 350, column: 16, scope: !689, atomGroup: 26, atomRank: 1)
!691 = !DILocation(line: 351, column: 9, scope: !692)
!692 = distinct !DILexicalBlock(scope: !689, file: !2, line: 350, column: 22)
!693 = !DILocation(line: 352, column: 5, scope: !692)
!694 = !DILocation(line: 354, column: 1, scope: !548)
!695 = !DILocation(line: 353, column: 5, scope: !548, atomGroup: 28, atomRank: 1)
!696 = !DISubprogram(name: "Vec3_Length", scope: !2, file: !2, line: 54, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{!85, !595}
!699 = !DISubprogram(name: "BtlChar_Get", scope: !2, file: !2, line: 26, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{!52, !13}
!702 = !DISubprogram(name: "BtlSuper_GetHitDirKind", scope: !2, file: !2, line: 114, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !2, file: !2, line: 86, type: !704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!704 = !DISubroutineType(types: !705)
!705 = !{null, !13, !13, !595}
!706 = !DISubprogram(name: "Vec4_Sub", scope: !2, file: !2, line: 52, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{null, !595, !595, !595}
!709 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !2, file: !2, line: 77, type: !710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!710 = !DISubroutineType(types: !711)
!711 = !{null, !52, !595}
!712 = !DISubprogram(name: "BtlOpp_GetHalfHeightDiff", scope: !2, file: !2, line: 79, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!713 = !DISubroutineType(types: !714)
!714 = !{!85, !52}
!715 = !DISubprogram(name: "Vec4_Copy", scope: !2, file: !2, line: 51, type: !716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!716 = !DISubroutineType(types: !717)
!717 = !{null, !595, !595}
!718 = !DISubprogram(name: "Vec3_Normalize", scope: !2, file: !2, line: 55, type: !716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubprogram(name: "Port_atan2f", scope: !2, file: !2, line: 56, type: !720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubroutineType(types: !721)
!721 = !{!71, !85, !85}
!722 = distinct !DISubprogram(name: "BtlColl_PlayHitSound", scope: !2, file: !2, line: 357, type: !723, scopeLine: 357, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !725, keyInstructions: true)
!723 = !DISubroutineType(types: !724)
!724 = !{null, !52, !551, !203}
!725 = !{!726, !727, !728, !729, !734, !735, !736}
!726 = !DILocalVariable(name: "chr", arg: 1, scope: !722, file: !2, line: 357, type: !52)
!727 = !DILocalVariable(name: "hit", arg: 2, scope: !722, file: !2, line: 357, type: !551)
!728 = !DILocalVariable(name: "kind", arg: 3, scope: !722, file: !2, line: 357, type: !203)
!729 = !DILocalVariable(name: "__r2l1", scope: !730, file: !2, line: 366, type: !71)
!730 = distinct !DILexicalBlock(scope: !731, file: !2, line: 366, column: 14)
!731 = distinct !DILexicalBlock(scope: !732, file: !2, line: 365, column: 23)
!732 = distinct !DILexicalBlock(scope: !733, file: !2, line: 365, column: 13)
!733 = distinct !DILexicalBlock(scope: !722, file: !2, line: 358, column: 19)
!734 = !DILocalVariable(name: "__r2l2", scope: !730, file: !2, line: 366, type: !71)
!735 = !DILocalVariable(name: "__r2l3", scope: !730, file: !2, line: 366, type: !15)
!736 = !DILocalVariable(name: "__r2l4", scope: !730, file: !2, line: 366, type: !595)
!737 = !DILocation(line: 0, scope: !722)
!738 = !DILocation(line: 358, column: 5, scope: !722, atomGroup: 1, atomRank: 1)
!739 = !DILocation(line: 360, column: 17, scope: !740, atomGroup: 2, atomRank: 2)
!740 = distinct !DILexicalBlock(scope: !733, file: !2, line: 360, column: 13)
!741 = !DILocation(line: 360, column: 17, scope: !740, atomGroup: 2, atomRank: 1)
!742 = !DILocation(line: 365, column: 17, scope: !732, atomGroup: 4, atomRank: 2)
!743 = !DILocation(line: 365, column: 17, scope: !732, atomGroup: 4, atomRank: 1)
!744 = !DILocation(line: 0, scope: !730)
!745 = !DILocation(line: 366, column: 114, scope: !730)
!746 = !DILocation(line: 366, column: 114, scope: !730, atomGroup: 7, atomRank: 2)
!747 = !DILocation(line: 366, column: 178, scope: !730, atomGroup: 8, atomRank: 2)
!748 = !DILocation(line: 366, column: 184, scope: !730)
!749 = !DILocation(line: 367, column: 9, scope: !731)
!750 = !DILocation(line: 368, column: 17, scope: !751, atomGroup: 9, atomRank: 2)
!751 = distinct !DILexicalBlock(scope: !733, file: !2, line: 368, column: 13)
!752 = !DILocation(line: 368, column: 17, scope: !751, atomGroup: 9, atomRank: 1)
!753 = !DILocation(line: 373, column: 17, scope: !754, atomGroup: 11, atomRank: 2)
!754 = distinct !DILexicalBlock(scope: !733, file: !2, line: 373, column: 13)
!755 = !DILocation(line: 373, column: 17, scope: !754, atomGroup: 11, atomRank: 1)
!756 = !DILocation(line: 374, column: 40, scope: !757)
!757 = distinct !DILexicalBlock(scope: !754, file: !2, line: 373, column: 23)
!758 = !DILocation(line: 374, column: 13, scope: !757)
!759 = !DILocation(line: 375, column: 9, scope: !757)
!760 = !DILocation(line: 376, column: 17, scope: !761, atomGroup: 12, atomRank: 2)
!761 = distinct !DILexicalBlock(scope: !733, file: !2, line: 376, column: 13)
!762 = !DILocation(line: 376, column: 17, scope: !761, atomGroup: 12, atomRank: 1)
!763 = !DILocation(line: 381, column: 17, scope: !764, atomGroup: 14, atomRank: 2)
!764 = distinct !DILexicalBlock(scope: !733, file: !2, line: 381, column: 13)
!765 = !DILocation(line: 381, column: 17, scope: !764, atomGroup: 14, atomRank: 1)
!766 = !DILocation(line: 382, column: 40, scope: !767)
!767 = distinct !DILexicalBlock(scope: !764, file: !2, line: 381, column: 23)
!768 = !DILocation(line: 382, column: 13, scope: !767)
!769 = !DILocation(line: 383, column: 9, scope: !767)
!770 = !DILocation(line: 384, column: 17, scope: !771, atomGroup: 15, atomRank: 2)
!771 = distinct !DILexicalBlock(scope: !733, file: !2, line: 384, column: 13)
!772 = !DILocation(line: 384, column: 17, scope: !771, atomGroup: 15, atomRank: 1)
!773 = !DILocation(line: 389, column: 17, scope: !774, atomGroup: 17, atomRank: 2)
!774 = distinct !DILexicalBlock(scope: !733, file: !2, line: 389, column: 13)
!775 = !DILocation(line: 389, column: 17, scope: !774, atomGroup: 17, atomRank: 1)
!776 = !DILocation(line: 390, column: 40, scope: !777)
!777 = distinct !DILexicalBlock(scope: !774, file: !2, line: 389, column: 23)
!778 = !DILocation(line: 390, column: 13, scope: !777)
!779 = !DILocation(line: 391, column: 9, scope: !777)
!780 = !DILocation(line: 392, column: 17, scope: !781, atomGroup: 18, atomRank: 2)
!781 = distinct !DILexicalBlock(scope: !733, file: !2, line: 392, column: 13)
!782 = !DILocation(line: 392, column: 17, scope: !781, atomGroup: 18, atomRank: 1)
!783 = !DILocation(line: 0, scope: !733)
!784 = !DILocation(line: 397, column: 1, scope: !722, atomGroup: 20, atomRank: 1)
!785 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !2, file: !2, line: 38, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!786 = !DISubprogram(name: "BtlCharSnd_RequestAt", scope: !2, file: !2, line: 73, type: !787, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!787 = !DISubroutineType(types: !788)
!788 = !{null, !595, !13, !13, !85, !85}
!789 = distinct !DISubprogram(name: "BtlColl_GuardBlast", scope: !2, file: !2, line: 401, type: !790, scopeLine: 401, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !792, keyInstructions: true)
!790 = !DISubroutineType(types: !791)
!791 = !{!13, !52, !551}
!792 = !{!793, !794, !795, !796, !797, !798, !799, !800, !803, !804, !805, !806, !808, !809, !810, !811, !814, !815}
!793 = !DILocalVariable(name: "chr", arg: 1, scope: !789, file: !2, line: 401, type: !52)
!794 = !DILocalVariable(name: "hit", arg: 2, scope: !789, file: !2, line: 401, type: !551)
!795 = !DILocalVariable(name: "dir", scope: !789, file: !2, line: 402, type: !66)
!796 = !DILocalVariable(name: "kind", scope: !789, file: !2, line: 403, type: !13)
!797 = !DILocalVariable(name: "yaw", scope: !789, file: !2, line: 404, type: !85)
!798 = !DILocalVariable(name: "dmg", scope: !789, file: !2, line: 405, type: !13)
!799 = !DILocalVariable(name: "time", scope: !789, file: !2, line: 406, type: !85)
!800 = !DILocalVariable(name: "__r2l5", scope: !801, file: !2, line: 438, type: !71)
!801 = distinct !DILexicalBlock(scope: !802, file: !2, line: 438, column: 10)
!802 = distinct !DILexicalBlock(scope: !789, file: !2, line: 433, column: 43)
!803 = !DILocalVariable(name: "__r2l6", scope: !801, file: !2, line: 438, type: !71)
!804 = !DILocalVariable(name: "__r2l7", scope: !801, file: !2, line: 438, type: !15)
!805 = !DILocalVariable(name: "__r2l8", scope: !801, file: !2, line: 438, type: !595)
!806 = !DILocalVariable(name: "__r2l9", scope: !807, file: !2, line: 441, type: !71)
!807 = distinct !DILexicalBlock(scope: !802, file: !2, line: 441, column: 10)
!808 = !DILocalVariable(name: "__r2l10", scope: !807, file: !2, line: 441, type: !71)
!809 = !DILocalVariable(name: "__r2l11", scope: !807, file: !2, line: 441, type: !15)
!810 = !DILocalVariable(name: "__r2l12", scope: !807, file: !2, line: 441, type: !595)
!811 = !DILocalVariable(name: "__r2l13", scope: !812, file: !2, line: 448, type: !85)
!812 = distinct !DILexicalBlock(scope: !813, file: !2, line: 448, column: 6)
!813 = distinct !DILexicalBlock(scope: !789, file: !2, line: 446, column: 8)
!814 = !DILocalVariable(name: "__r2l14", scope: !812, file: !2, line: 448, type: !595)
!815 = !DILocalVariable(name: "__r2l15", scope: !812, file: !2, line: 448, type: !52)
!816 = distinct !DIAssignID()
!817 = !DILocation(line: 0, scope: !789)
!818 = !DILocation(line: 402, column: 5, scope: !789)
!819 = !DILocation(line: 408, column: 9, scope: !820)
!820 = distinct !DILexicalBlock(scope: !789, file: !2, line: 408, column: 9)
!821 = !DILocation(line: 408, column: 9, scope: !820, atomGroup: 1, atomRank: 2)
!822 = !DILocation(line: 408, column: 9, scope: !820, atomGroup: 1, atomRank: 1)
!823 = !DILocation(line: 411, column: 12, scope: !789, atomGroup: 3, atomRank: 2)
!824 = !DILocation(line: 412, column: 11, scope: !789, atomGroup: 4, atomRank: 2)
!825 = !DILocation(line: 413, column: 14, scope: !826, atomGroup: 5, atomRank: 2)
!826 = distinct !DILexicalBlock(scope: !789, file: !2, line: 413, column: 9)
!827 = !DILocation(line: 413, column: 14, scope: !826, atomGroup: 5, atomRank: 1)
!828 = !DILocation(line: 414, column: 13, scope: !829)
!829 = distinct !DILexicalBlock(scope: !830, file: !2, line: 414, column: 13)
!830 = distinct !DILexicalBlock(scope: !826, file: !2, line: 413, column: 20)
!831 = !DILocation(line: 414, column: 43, scope: !829)
!832 = !DILocation(line: 414, column: 43, scope: !829, atomGroup: 6, atomRank: 2)
!833 = !DILocation(line: 414, column: 43, scope: !829, atomGroup: 6, atomRank: 1)
!834 = !DILocation(line: 0, scope: !530, inlinedAt: !835)
!835 = distinct !DILocation(line: 417, column: 13, scope: !836)
!836 = distinct !DILexicalBlock(scope: !830, file: !2, line: 417, column: 13)
!837 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !835)
!838 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !835)
!839 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !835)
!840 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !835)
!841 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !835)
!842 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !835, atomGroup: 1, atomRank: 2)
!843 = !DILocation(line: 417, column: 13, scope: !836, atomGroup: 8, atomRank: 1)
!844 = !DILocation(line: 421, column: 11, scope: !789, atomGroup: 10, atomRank: 2)
!845 = !DILocation(line: 422, column: 14, scope: !846)
!846 = distinct !DILexicalBlock(scope: !789, file: !2, line: 422, column: 9)
!847 = !DILocation(line: 422, column: 19, scope: !846)
!848 = !DILocation(line: 422, column: 24, scope: !846, atomGroup: 11, atomRank: 2)
!849 = !DILocation(line: 422, column: 24, scope: !846, atomGroup: 11, atomRank: 1)
!850 = !DILocation(line: 422, column: 9, scope: !846)
!851 = !DILocation(line: 423, column: 13, scope: !852, atomGroup: 12, atomRank: 2)
!852 = distinct !DILexicalBlock(scope: !846, file: !2, line: 422, column: 30)
!853 = !DILocation(line: 424, column: 5, scope: !852)
!854 = !DILocation(line: 425, column: 19, scope: !855, atomGroup: 13, atomRank: 1)
!855 = distinct !DILexicalBlock(scope: !789, file: !2, line: 425, column: 9)
!856 = !DILocation(line: 429, column: 38, scope: !857)
!857 = distinct !DILexicalBlock(scope: !789, file: !2, line: 429, column: 8)
!858 = !DILocation(line: 429, column: 28, scope: !857)
!859 = !DILocation(line: 429, column: 48, scope: !857)
!860 = !DILocation(line: 429, column: 8, scope: !857)
!861 = !DILocation(line: 429, column: 53, scope: !857, atomGroup: 16, atomRank: 2)
!862 = !DILocation(line: 429, column: 53, scope: !857, atomGroup: 16, atomRank: 1)
!863 = !DILocation(line: 429, column: 63, scope: !864)
!864 = distinct !DILexicalBlock(scope: !857, file: !2, line: 429, column: 57)
!865 = !DILocation(line: 429, column: 71, scope: !864, atomGroup: 17, atomRank: 1)
!866 = !DILocation(line: 429, column: 85, scope: !864)
!867 = !DILocation(line: 429, column: 90, scope: !864, atomGroup: 18, atomRank: 1)
!868 = !DILocation(line: 429, column: 93, scope: !864)
!869 = !DILocation(line: 431, column: 5, scope: !857)
!870 = !DILocation(line: 432, column: 47, scope: !789)
!871 = !DILocation(line: 432, column: 52, scope: !789)
!872 = !DILocation(line: 432, column: 42, scope: !789)
!873 = !DILocation(line: 432, column: 5, scope: !789)
!874 = !DILocation(line: 433, column: 13, scope: !789, atomGroup: 19, atomRank: 2)
!875 = !DILocation(line: 433, column: 5, scope: !789, atomGroup: 19, atomRank: 1)
!876 = !DILocation(line: 0, scope: !801)
!877 = !DILocation(line: 438, column: 110, scope: !801)
!878 = !DILocation(line: 438, column: 110, scope: !801, atomGroup: 23, atomRank: 2)
!879 = !DILocation(line: 439, column: 9, scope: !802, atomGroup: 25, atomRank: 1)
!880 = !DILocation(line: 0, scope: !807)
!881 = !DILocation(line: 441, column: 112, scope: !807)
!882 = !DILocation(line: 441, column: 112, scope: !807, atomGroup: 28, atomRank: 2)
!883 = !DILocation(line: 442, column: 9, scope: !802, atomGroup: 30, atomRank: 1)
!884 = !DILocation(line: 0, scope: !802)
!885 = !DILocation(line: 446, column: 33, scope: !813)
!886 = !DILocation(line: 446, column: 38, scope: !813)
!887 = !DILocation(line: 446, column: 28, scope: !813)
!888 = !DILocation(line: 446, column: 48, scope: !813)
!889 = !DILocation(line: 446, column: 8, scope: !813)
!890 = !DILocation(line: 446, column: 53, scope: !813, atomGroup: 32, atomRank: 2)
!891 = !DILocation(line: 446, column: 53, scope: !813, atomGroup: 32, atomRank: 1)
!892 = !DILocation(line: 448, column: 31, scope: !812, atomGroup: 33, atomRank: 2)
!893 = !DILocation(line: 0, scope: !812)
!894 = !DILocation(line: 448, column: 126, scope: !812)
!895 = !DILocation(line: 448, column: 5, scope: !813)
!896 = !DILocation(line: 449, column: 5, scope: !789)
!897 = !DILocation(line: 450, column: 5, scope: !789)
!898 = !DILocation(line: 451, column: 5, scope: !789, atomGroup: 36, atomRank: 1)
!899 = !DILocation(line: 452, column: 1, scope: !789)
!900 = !DILocation(line: 452, column: 1, scope: !789, atomGroup: 37, atomRank: 1)
!901 = !DISubprogram(name: "BtlColl_GetGuardKind", scope: !2, file: !2, line: 58, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!902 = !DISubprogram(name: "BtlKiBlast_GetFlagsOfHit", scope: !2, file: !2, line: 95, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!903 = !DISubroutineType(types: !904)
!904 = !{!13, !551}
!905 = !DISubprogram(name: "BtlKiBlast_GetGuardDamageOfHit", scope: !2, file: !2, line: 97, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!906 = !DISubprogram(name: "Port_CombatDamageFrom", scope: !907, file: !907, line: 5, type: !908, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!907 = !DIFile(filename: "port/include/mod_combat_damage.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!908 = !DISubroutineType(types: !909)
!909 = !{!15, !910, !15, !15, !15}
!910 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!911 = !DISubprogram(name: "BtlKiBlast_GetTypeOfHit", scope: !2, file: !2, line: 103, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!912 = !DISubprogram(name: "BtlKiBlast_GetGuardPushOfHit", scope: !2, file: !2, line: 105, type: !913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!913 = !DISubroutineType(types: !914)
!914 = !{!85, !551}
!915 = !DISubprogram(name: "BtlMove_SetImpulseDir", scope: !2, file: !2, line: 80, type: !916, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!916 = !DISubroutineType(types: !917)
!917 = !{null, !52, !595, !85}
!918 = !DISubprogram(name: "ChrCam_AddShake", scope: !2, file: !2, line: 44, type: !919, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!919 = !DISubroutineType(types: !920)
!920 = !{null, !52, !85, !85}
!921 = !DISubprogram(name: "BtlChar_Vibrate", scope: !2, file: !2, line: 37, type: !919, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!922 = distinct !DISubprogram(name: "BtlColl_GuardStrike", scope: !2, file: !2, line: 455, type: !790, scopeLine: 455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !923, keyInstructions: true)
!923 = !{!924, !925, !926, !927, !928, !929, !930, !931, !932, !933, !935, !936, !939, !940}
!924 = !DILocalVariable(name: "chr", arg: 1, scope: !922, file: !2, line: 455, type: !52)
!925 = !DILocalVariable(name: "hit", arg: 2, scope: !922, file: !2, line: 455, type: !551)
!926 = !DILocalVariable(name: "dir", scope: !922, file: !2, line: 456, type: !66)
!927 = !DILocalVariable(name: "kind", scope: !922, file: !2, line: 457, type: !13)
!928 = !DILocalVariable(name: "atk", scope: !922, file: !2, line: 458, type: !605)
!929 = !DILocalVariable(name: "slot", scope: !922, file: !2, line: 459, type: !13)
!930 = !DILocalVariable(name: "dmg", scope: !922, file: !2, line: 460, type: !13)
!931 = !DILocalVariable(name: "yaw", scope: !922, file: !2, line: 461, type: !85)
!932 = !DILocalVariable(name: "time", scope: !922, file: !2, line: 462, type: !85)
!933 = !DILocalVariable(name: "__r2l16", scope: !934, file: !2, line: 492, type: !13)
!934 = distinct !DILexicalBlock(scope: !922, file: !2, line: 492, column: 6)
!935 = !DILocalVariable(name: "__r2l17", scope: !934, file: !2, line: 492, type: !551)
!936 = !DILocalVariable(name: "__r2l18", scope: !937, file: !2, line: 496, type: !85)
!937 = distinct !DILexicalBlock(scope: !938, file: !2, line: 496, column: 6)
!938 = distinct !DILexicalBlock(scope: !922, file: !2, line: 494, column: 8)
!939 = !DILocalVariable(name: "__r2l19", scope: !937, file: !2, line: 496, type: !595)
!940 = !DILocalVariable(name: "__r2l20", scope: !937, file: !2, line: 496, type: !52)
!941 = distinct !DIAssignID()
!942 = !DILocation(line: 0, scope: !922)
!943 = !DILocation(line: 456, column: 5, scope: !922)
!944 = !DILocation(line: 464, column: 9, scope: !945)
!945 = distinct !DILexicalBlock(scope: !922, file: !2, line: 464, column: 9)
!946 = !DILocation(line: 464, column: 9, scope: !945, atomGroup: 1, atomRank: 2)
!947 = !DILocation(line: 464, column: 9, scope: !945, atomGroup: 1, atomRank: 1)
!948 = !DILocation(line: 467, column: 14, scope: !949)
!949 = distinct !DILexicalBlock(scope: !922, file: !2, line: 467, column: 9)
!950 = !DILocation(line: 467, column: 20, scope: !949, atomGroup: 3, atomRank: 2)
!951 = !DILocation(line: 467, column: 20, scope: !949, atomGroup: 3, atomRank: 1)
!952 = !DILocation(line: 470, column: 12, scope: !922, atomGroup: 5, atomRank: 2)
!953 = !DILocation(line: 471, column: 11, scope: !922, atomGroup: 6, atomRank: 2)
!954 = !DILocation(line: 472, column: 14, scope: !955, atomGroup: 7, atomRank: 2)
!955 = distinct !DILexicalBlock(scope: !922, file: !2, line: 472, column: 9)
!956 = !DILocation(line: 472, column: 14, scope: !955, atomGroup: 7, atomRank: 1)
!957 = !DILocation(line: 0, scope: !530, inlinedAt: !958)
!958 = distinct !DILocation(line: 473, column: 13, scope: !959)
!959 = distinct !DILexicalBlock(scope: !960, file: !2, line: 473, column: 13)
!960 = distinct !DILexicalBlock(scope: !955, file: !2, line: 472, column: 20)
!961 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !958)
!962 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !958)
!963 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !958)
!964 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !958)
!965 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !958)
!966 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !958, atomGroup: 1, atomRank: 2)
!967 = !DILocation(line: 473, column: 13, scope: !959, atomGroup: 8, atomRank: 1)
!968 = !DILocation(line: 477, column: 17, scope: !922)
!969 = !DILocation(line: 477, column: 24, scope: !922)
!970 = !DILocation(line: 477, column: 24, scope: !922, atomGroup: 10, atomRank: 2)
!971 = !DILocation(line: 478, column: 35, scope: !922)
!972 = !DILocation(line: 478, column: 11, scope: !922, atomGroup: 11, atomRank: 3)
!973 = !DILocation(line: 478, column: 11, scope: !922, atomGroup: 11, atomRank: 2)
!974 = !DILocation(line: 479, column: 9, scope: !975)
!975 = distinct !DILexicalBlock(scope: !922, file: !2, line: 479, column: 9)
!976 = !DILocation(line: 479, column: 38, scope: !975)
!977 = !DILocation(line: 479, column: 38, scope: !975, atomGroup: 12, atomRank: 2)
!978 = !DILocation(line: 479, column: 38, scope: !975, atomGroup: 12, atomRank: 1)
!979 = !DILocation(line: 482, column: 11, scope: !922, atomGroup: 14, atomRank: 2)
!980 = !DILocation(line: 483, column: 19, scope: !981, atomGroup: 15, atomRank: 1)
!981 = distinct !DILexicalBlock(scope: !922, file: !2, line: 483, column: 9)
!982 = !DILocation(line: 487, column: 33, scope: !983)
!983 = distinct !DILexicalBlock(scope: !922, file: !2, line: 487, column: 8)
!984 = !DILocation(line: 487, column: 43, scope: !983)
!985 = !DILocation(line: 487, column: 8, scope: !983)
!986 = !DILocation(line: 487, column: 48, scope: !983, atomGroup: 18, atomRank: 2)
!987 = !DILocation(line: 487, column: 48, scope: !983, atomGroup: 18, atomRank: 1)
!988 = !DILocation(line: 487, column: 58, scope: !989)
!989 = distinct !DILexicalBlock(scope: !983, file: !2, line: 487, column: 52)
!990 = !DILocation(line: 487, column: 66, scope: !989, atomGroup: 19, atomRank: 1)
!991 = !DILocation(line: 487, column: 80, scope: !989)
!992 = !DILocation(line: 487, column: 85, scope: !989, atomGroup: 20, atomRank: 1)
!993 = !DILocation(line: 487, column: 88, scope: !989)
!994 = !DILocation(line: 489, column: 5, scope: !983)
!995 = !DILocation(line: 490, column: 47, scope: !922)
!996 = !DILocation(line: 490, column: 5, scope: !922)
!997 = !DILocation(line: 492, column: 31, scope: !934, atomGroup: 22, atomRank: 2)
!998 = !DILocation(line: 0, scope: !934)
!999 = !DILocation(line: 492, column: 94, scope: !934)
!1000 = !DILocation(line: 494, column: 33, scope: !938)
!1001 = !DILocation(line: 494, column: 43, scope: !938)
!1002 = !DILocation(line: 494, column: 8, scope: !938)
!1003 = !DILocation(line: 494, column: 48, scope: !938, atomGroup: 24, atomRank: 2)
!1004 = !DILocation(line: 494, column: 48, scope: !938, atomGroup: 24, atomRank: 1)
!1005 = !DILocation(line: 496, column: 31, scope: !937, atomGroup: 25, atomRank: 2)
!1006 = !DILocation(line: 0, scope: !937)
!1007 = !DILocation(line: 496, column: 125, scope: !937)
!1008 = !DILocation(line: 496, column: 5, scope: !938)
!1009 = !DILocation(line: 497, column: 5, scope: !922)
!1010 = !DILocation(line: 498, column: 5, scope: !922)
!1011 = !DILocation(line: 499, column: 5, scope: !922, atomGroup: 28, atomRank: 1)
!1012 = !DILocation(line: 500, column: 1, scope: !922)
!1013 = !DILocation(line: 500, column: 1, scope: !922, atomGroup: 29, atomRank: 1)
!1014 = !DISubprogram(name: "BtlSkill_GetFlags", scope: !2, file: !2, line: 139, type: !1015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1015 = !DISubroutineType(types: !1016)
!1016 = !{!203, !52, !13}
!1017 = !DISubprogram(name: "BtlSkill_GetGuardDamage", scope: !2, file: !2, line: 147, type: !1018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1018 = !DISubroutineType(types: !1019)
!1019 = !{!13, !52, !13, !13}
!1020 = !DISubprogram(name: "BtlSkill_GetHitSound", scope: !2, file: !2, line: 143, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1021 = !DISubprogram(name: "BtlSkill_GetGuardPush", scope: !2, file: !2, line: 145, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = distinct !DISubprogram(name: "BtlColl_GuardRush", scope: !2, file: !2, line: 504, type: !790, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1023, keyInstructions: true)
!1023 = !{!1024, !1025, !1026, !1027, !1028, !1029, !1030, !1031, !1032, !1033, !1034, !1035, !1040, !1041, !1047, !1048, !1050, !1051, !1052, !1054, !1055, !1060, !1061}
!1024 = !DILocalVariable(name: "chr", arg: 1, scope: !1022, file: !2, line: 504, type: !52)
!1025 = !DILocalVariable(name: "hit", arg: 2, scope: !1022, file: !2, line: 504, type: !551)
!1026 = !DILocalVariable(name: "dir", scope: !1022, file: !2, line: 505, type: !66)
!1027 = !DILocalVariable(name: "weak", scope: !1022, file: !2, line: 506, type: !13)
!1028 = !DILocalVariable(name: "atk", scope: !1022, file: !2, line: 507, type: !605)
!1029 = !DILocalVariable(name: "slot", scope: !1022, file: !2, line: 508, type: !13)
!1030 = !DILocalVariable(name: "kind", scope: !1022, file: !2, line: 509, type: !13)
!1031 = !DILocalVariable(name: "alt", scope: !1022, file: !2, line: 510, type: !13)
!1032 = !DILocalVariable(name: "n", scope: !1022, file: !2, line: 511, type: !13)
!1033 = !DILocalVariable(name: "yaw", scope: !1022, file: !2, line: 512, type: !85)
!1034 = !DILocalVariable(name: "time", scope: !1022, file: !2, line: 513, type: !85)
!1035 = !DILocalVariable(name: "__r2l21", scope: !1036, file: !2, line: 530, type: !13)
!1036 = distinct !DILexicalBlock(scope: !1037, file: !2, line: 530, column: 14)
!1037 = distinct !DILexicalBlock(scope: !1038, file: !2, line: 529, column: 88)
!1038 = distinct !DILexicalBlock(scope: !1039, file: !2, line: 529, column: 13)
!1039 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 525, column: 43)
!1040 = !DILocalVariable(name: "__r2l22", scope: !1036, file: !2, line: 530, type: !551)
!1041 = !DILocalVariable(name: "__r2l23", scope: !1042, file: !2, line: 538, type: !13)
!1042 = distinct !DILexicalBlock(scope: !1043, file: !2, line: 538, column: 14)
!1043 = distinct !DILexicalBlock(scope: !1044, file: !2, line: 537, column: 58)
!1044 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 537, column: 13)
!1045 = distinct !DILexicalBlock(scope: !1046, file: !2, line: 536, column: 45)
!1046 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 536, column: 9)
!1047 = !DILocalVariable(name: "__r2l24", scope: !1042, file: !2, line: 538, type: !551)
!1048 = !DILocalVariable(name: "__r2l25", scope: !1049, file: !2, line: 572, type: !13)
!1049 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 572, column: 6)
!1050 = !DILocalVariable(name: "__r2l26", scope: !1049, file: !2, line: 572, type: !13)
!1051 = !DILocalVariable(name: "__r2l27", scope: !1049, file: !2, line: 572, type: !52)
!1052 = !DILocalVariable(name: "__r2l28", scope: !1053, file: !2, line: 573, type: !13)
!1053 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 573, column: 6)
!1054 = !DILocalVariable(name: "__r2l29", scope: !1053, file: !2, line: 573, type: !551)
!1055 = !DILocalVariable(name: "__r2l30", scope: !1056, file: !2, line: 578, type: !85)
!1056 = distinct !DILexicalBlock(scope: !1057, file: !2, line: 578, column: 10)
!1057 = distinct !DILexicalBlock(scope: !1058, file: !2, line: 576, column: 8)
!1058 = distinct !DILexicalBlock(scope: !1059, file: !2, line: 574, column: 14)
!1059 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 574, column: 9)
!1060 = !DILocalVariable(name: "__r2l31", scope: !1056, file: !2, line: 578, type: !595)
!1061 = !DILocalVariable(name: "__r2l32", scope: !1056, file: !2, line: 578, type: !52)
!1062 = distinct !DIAssignID()
!1063 = !DILocation(line: 0, scope: !1022)
!1064 = !DILocation(line: 505, column: 5, scope: !1022)
!1065 = !DILocation(line: 515, column: 9, scope: !1066)
!1066 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 515, column: 9)
!1067 = !DILocation(line: 515, column: 9, scope: !1066, atomGroup: 2, atomRank: 2)
!1068 = !DILocation(line: 515, column: 9, scope: !1066, atomGroup: 2, atomRank: 1)
!1069 = !DILocation(line: 518, column: 14, scope: !1070)
!1070 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 518, column: 9)
!1071 = !DILocation(line: 518, column: 20, scope: !1070, atomGroup: 4, atomRank: 2)
!1072 = !DILocation(line: 518, column: 20, scope: !1070, atomGroup: 4, atomRank: 1)
!1073 = !DILocation(line: 521, column: 24, scope: !1022)
!1074 = !DILocation(line: 521, column: 24, scope: !1022, atomGroup: 6, atomRank: 2)
!1075 = !DILocation(line: 522, column: 35, scope: !1022)
!1076 = !DILocation(line: 522, column: 11, scope: !1022, atomGroup: 7, atomRank: 3)
!1077 = !DILocation(line: 522, column: 11, scope: !1022, atomGroup: 7, atomRank: 2)
!1078 = !DILocation(line: 523, column: 12, scope: !1022, atomGroup: 8, atomRank: 2)
!1079 = !DILocation(line: 524, column: 17, scope: !1022)
!1080 = !DILocation(line: 524, column: 23, scope: !1022)
!1081 = !DILocation(line: 524, column: 29, scope: !1022, atomGroup: 9, atomRank: 2)
!1082 = !DILocation(line: 525, column: 13, scope: !1022, atomGroup: 10, atomRank: 2)
!1083 = !DILocation(line: 525, column: 5, scope: !1022, atomGroup: 10, atomRank: 1)
!1084 = !DILocation(line: 529, column: 13, scope: !1038)
!1085 = !DILocation(line: 529, column: 35, scope: !1038, atomGroup: 11, atomRank: 2)
!1086 = !DILocation(line: 529, column: 40, scope: !1038, atomGroup: 11, atomRank: 1)
!1087 = !DILocation(line: 529, column: 45, scope: !1038)
!1088 = !DILocation(line: 529, column: 74, scope: !1038)
!1089 = !DILocation(line: 529, column: 74, scope: !1038, atomGroup: 12, atomRank: 2)
!1090 = !DILocation(line: 529, column: 40, scope: !1038, atomGroup: 12, atomRank: 1)
!1091 = !DILocation(line: 530, column: 39, scope: !1036, atomGroup: 13, atomRank: 2)
!1092 = !DILocation(line: 0, scope: !1036)
!1093 = !DILocation(line: 530, column: 107, scope: !1036)
!1094 = !DILocation(line: 531, column: 13, scope: !1037, atomGroup: 15, atomRank: 1)
!1095 = !DILocation(line: 536, column: 9, scope: !1046)
!1096 = !DILocation(line: 536, column: 35, scope: !1046, atomGroup: 18, atomRank: 2)
!1097 = !DILocation(line: 536, column: 35, scope: !1046, atomGroup: 18, atomRank: 1)
!1098 = !DILocation(line: 537, column: 13, scope: !1044)
!1099 = !DILocation(line: 537, column: 41, scope: !1044, atomGroup: 19, atomRank: 2)
!1100 = !DILocation(line: 537, column: 41, scope: !1044, atomGroup: 19, atomRank: 1)
!1101 = !DILocation(line: 538, column: 39, scope: !1042, atomGroup: 20, atomRank: 2)
!1102 = !DILocation(line: 0, scope: !1042)
!1103 = !DILocation(line: 538, column: 107, scope: !1042)
!1104 = !DILocation(line: 539, column: 13, scope: !1043, atomGroup: 22, atomRank: 1)
!1105 = !DILocation(line: 542, column: 11, scope: !1022, atomGroup: 23, atomRank: 2)
!1106 = !DILocation(line: 543, column: 14, scope: !1107, atomGroup: 24, atomRank: 2)
!1107 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 543, column: 9)
!1108 = !DILocation(line: 543, column: 14, scope: !1107, atomGroup: 24, atomRank: 1)
!1109 = !DILocation(line: 0, scope: !530, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 544, column: 13, scope: !1111)
!1111 = distinct !DILexicalBlock(scope: !1112, file: !2, line: 544, column: 13)
!1112 = distinct !DILexicalBlock(scope: !1107, file: !2, line: 543, column: 20)
!1113 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !1110)
!1114 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !1110)
!1115 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !1110)
!1116 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !1110)
!1117 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !1110)
!1118 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !1110, atomGroup: 1, atomRank: 2)
!1119 = !DILocation(line: 544, column: 13, scope: !1111, atomGroup: 25, atomRank: 1)
!1120 = !DILocation(line: 548, column: 9, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 548, column: 9)
!1122 = !DILocation(line: 548, column: 38, scope: !1121)
!1123 = !DILocation(line: 548, column: 38, scope: !1121, atomGroup: 27, atomRank: 2)
!1124 = !DILocation(line: 548, column: 38, scope: !1121, atomGroup: 27, atomRank: 1)
!1125 = !DILocation(line: 553, column: 10, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 553, column: 9)
!1127 = !DILocation(line: 553, column: 38, scope: !1126)
!1128 = !DILocation(line: 553, column: 38, scope: !1126, atomGroup: 31, atomRank: 2)
!1129 = !DILocation(line: 553, column: 43, scope: !1126, atomGroup: 31, atomRank: 1)
!1130 = !DILocation(line: 553, column: 51, scope: !1126)
!1131 = !DILocation(line: 553, column: 58, scope: !1126, atomGroup: 32, atomRank: 2)
!1132 = !DILocation(line: 553, column: 75, scope: !1126, atomGroup: 32, atomRank: 1)
!1133 = !DILocation(line: 553, column: 79, scope: !1126)
!1134 = !DILocation(line: 553, column: 108, scope: !1126)
!1135 = !DILocation(line: 553, column: 108, scope: !1126, atomGroup: 33, atomRank: 2)
!1136 = !DILocation(line: 553, column: 75, scope: !1126, atomGroup: 33, atomRank: 1)
!1137 = !DILocation(line: 558, column: 19, scope: !1138, atomGroup: 36, atomRank: 1)
!1138 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 558, column: 9)
!1139 = !DILocation(line: 562, column: 33, scope: !1140)
!1140 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 562, column: 8)
!1141 = !DILocation(line: 562, column: 43, scope: !1140)
!1142 = !DILocation(line: 562, column: 8, scope: !1140)
!1143 = !DILocation(line: 562, column: 48, scope: !1140, atomGroup: 39, atomRank: 2)
!1144 = !DILocation(line: 562, column: 48, scope: !1140, atomGroup: 39, atomRank: 1)
!1145 = !DILocation(line: 562, column: 58, scope: !1146)
!1146 = distinct !DILexicalBlock(scope: !1140, file: !2, line: 562, column: 52)
!1147 = !DILocation(line: 562, column: 66, scope: !1146, atomGroup: 40, atomRank: 1)
!1148 = !DILocation(line: 562, column: 80, scope: !1146)
!1149 = !DILocation(line: 562, column: 85, scope: !1146, atomGroup: 41, atomRank: 1)
!1150 = !DILocation(line: 562, column: 88, scope: !1146)
!1151 = !DILocation(line: 564, column: 13, scope: !1140, atomGroup: 42, atomRank: 2)
!1152 = !DILocation(line: 564, column: 5, scope: !1140, atomGroup: 42, atomRank: 1)
!1153 = !DILocation(line: 566, column: 9, scope: !1154)
!1154 = distinct !DILexicalBlock(scope: !1140, file: !2, line: 564, column: 47)
!1155 = !DILocation(line: 567, column: 9, scope: !1154, atomGroup: 43, atomRank: 1)
!1156 = !DILocation(line: 569, column: 9, scope: !1154)
!1157 = !DILocation(line: 570, column: 9, scope: !1154, atomGroup: 44, atomRank: 1)
!1158 = !DILocation(line: 572, column: 36, scope: !1049, atomGroup: 45, atomRank: 2)
!1159 = !DILocation(line: 0, scope: !1049)
!1160 = !DILocation(line: 572, column: 66, scope: !1049, atomGroup: 46, atomRank: 2)
!1161 = !DILocation(line: 572, column: 133, scope: !1049)
!1162 = !DILocation(line: 573, column: 31, scope: !1053, atomGroup: 48, atomRank: 2)
!1163 = !DILocation(line: 0, scope: !1053)
!1164 = !DILocation(line: 573, column: 99, scope: !1053)
!1165 = !DILocation(line: 574, column: 9, scope: !1059, atomGroup: 50, atomRank: 2)
!1166 = !DILocation(line: 574, column: 9, scope: !1059, atomGroup: 50, atomRank: 1)
!1167 = !DILocation(line: 576, column: 33, scope: !1057)
!1168 = !DILocation(line: 576, column: 43, scope: !1057)
!1169 = !DILocation(line: 576, column: 8, scope: !1057)
!1170 = !DILocation(line: 576, column: 48, scope: !1057, atomGroup: 51, atomRank: 2)
!1171 = !DILocation(line: 576, column: 48, scope: !1057, atomGroup: 51, atomRank: 1)
!1172 = !DILocation(line: 578, column: 35, scope: !1056, atomGroup: 52, atomRank: 2)
!1173 = !DILocation(line: 0, scope: !1056)
!1174 = !DILocation(line: 578, column: 129, scope: !1056)
!1175 = !DILocation(line: 578, column: 9, scope: !1057)
!1176 = !DILocation(line: 581, column: 5, scope: !1022)
!1177 = !DILocation(line: 582, column: 5, scope: !1022)
!1178 = !DILocation(line: 583, column: 9, scope: !1022, atomGroup: 56, atomRank: 2)
!1179 = !DILocation(line: 584, column: 11, scope: !1180, atomGroup: 57, atomRank: 2)
!1180 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 584, column: 9)
!1181 = !DILocation(line: 584, column: 11, scope: !1180, atomGroup: 57, atomRank: 1)
!1182 = !DILocation(line: 585, column: 13, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1184, file: !2, line: 585, column: 13)
!1184 = distinct !DILexicalBlock(scope: !1180, file: !2, line: 584, column: 16)
!1185 = !DILocation(line: 585, column: 13, scope: !1183, atomGroup: 58, atomRank: 2)
!1186 = !DILocation(line: 585, column: 13, scope: !1183, atomGroup: 58, atomRank: 1)
!1187 = !DILocation(line: 586, column: 13, scope: !1188)
!1188 = distinct !DILexicalBlock(scope: !1183, file: !2, line: 585, column: 46)
!1189 = !DILocation(line: 587, column: 9, scope: !1188)
!1190 = !DILocation(line: 589, column: 5, scope: !1022, atomGroup: 59, atomRank: 1)
!1191 = !DILocation(line: 591, column: 29, scope: !1192)
!1192 = distinct !DILexicalBlock(scope: !1022, file: !2, line: 589, column: 19)
!1193 = !DILocation(line: 591, column: 9, scope: !1192)
!1194 = !DILocation(line: 592, column: 9, scope: !1192, atomGroup: 60, atomRank: 1)
!1195 = !DILocation(line: 594, column: 29, scope: !1192)
!1196 = !DILocation(line: 594, column: 9, scope: !1192)
!1197 = !DILocation(line: 595, column: 9, scope: !1192, atomGroup: 61, atomRank: 1)
!1198 = !DILocation(line: 597, column: 29, scope: !1192)
!1199 = !DILocation(line: 597, column: 9, scope: !1192)
!1200 = !DILocation(line: 598, column: 9, scope: !1192, atomGroup: 62, atomRank: 1)
!1201 = !DILocation(line: 601, column: 1, scope: !1022)
!1202 = !DILocation(line: 601, column: 1, scope: !1022, atomGroup: 64, atomRank: 1)
!1203 = !DISubprogram(name: "BtlSuper_GetReact", scope: !2, file: !2, line: 116, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1204 = !DISubprogram(name: "BtlParam_GetUnk2", scope: !2, file: !2, line: 88, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1205 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !2, file: !2, line: 109, type: !1015, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DISubprogram(name: "BtlSuper_GetHitSound", scope: !2, file: !2, line: 122, type: !1018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1207 = !DISubprogram(name: "BtlParam_GetUnkC7Scale", scope: !2, file: !2, line: 89, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1208 = !DISubprogram(name: "BtlSuper_GetType", scope: !2, file: !2, line: 115, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubprogram(name: "BtlSuper_GetGuardKind", scope: !2, file: !2, line: 121, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1210 = !DISubprogram(name: "BtlSuper_GetDamage", scope: !2, file: !2, line: 136, type: !1211, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1211 = !DISubroutineType(types: !1212)
!1212 = !{!13, !52, !13, !13, !13}
!1213 = !DISubprogram(name: "BtlSuper_GetGuardPush", scope: !2, file: !2, line: 125, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1214 = !DISubprogram(name: "BtlSuper_GetRecoilDamage", scope: !2, file: !2, line: 127, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1215 = !DISubprogram(name: "BtlMember_Damage", scope: !2, file: !2, line: 66, type: !1018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = distinct !DISubprogram(name: "BtlColl_HitByBlast", scope: !2, file: !2, line: 605, type: !790, scopeLine: 605, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1217, keyInstructions: true)
!1217 = !{!1218, !1219, !1220, !1221, !1261, !1262, !1263, !1264, !1265, !1266, !1267, !1268, !1269, !1273, !1275, !1277, !1278, !1279, !1280, !1282, !1283, !1284, !1288, !1289, !1290}
!1218 = !DILocalVariable(name: "chr", arg: 1, scope: !1216, file: !2, line: 605, type: !52)
!1219 = !DILocalVariable(name: "hit", arg: 2, scope: !1216, file: !2, line: 605, type: !551)
!1220 = !DILocalVariable(name: "dir", scope: !1216, file: !2, line: 606, type: !66)
!1221 = !DILocalVariable(name: "obj", scope: !1216, file: !2, line: 607, type: !1222)
!1222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1223, size: 32)
!1223 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollObj", file: !54, line: 110, baseType: !1224)
!1224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollObj", file: !54, line: 104, size: 45856, elements: !1225)
!1225 = !{!1226, !1230, !1233, !1234, !1238}
!1226 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1224, file: !54, line: 105, baseType: !1227, size: 25952)
!1227 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 25952, elements: !1228)
!1228 = !{!1229}
!1229 = !DISubrange(count: 3244)
!1230 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAC", scope: !1224, file: !54, line: 106, baseType: !1231, size: 8, offset: 25952)
!1231 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !14, line: 13, baseType: !1232)
!1232 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!1233 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAD", scope: !1224, file: !54, line: 107, baseType: !1231, size: 8, offset: 25960)
!1234 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAE", scope: !1224, file: !54, line: 108, baseType: !1235, size: 19856, offset: 25968)
!1235 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 19856, elements: !1236)
!1236 = !{!1237}
!1237 = !DISubrange(count: 2482)
!1238 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !1224, file: !54, line: 109, baseType: !1239, size: 32, offset: 45824)
!1239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1240, size: 32)
!1240 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollObjWork", file: !54, line: 101, baseType: !1241)
!1241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollObjWork", file: !54, line: 94, size: 787264, elements: !1242)
!1242 = !{!1243, !1247, !1248, !1249, !1256, !1260}
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1241, file: !54, line: 95, baseType: !1244, size: 786688)
!1244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 786688, elements: !1245)
!1245 = !{!1246}
!1246 = !DISubrange(count: 98336)
!1247 = !DIDerivedType(tag: DW_TAG_member, name: "hitFlags", scope: !1241, file: !54, line: 96, baseType: !13, size: 32, offset: 786688)
!1248 = !DIDerivedType(tag: DW_TAG_member, name: "unk18024", scope: !1241, file: !54, line: 97, baseType: !566, size: 96, offset: 786720)
!1249 = !DIDerivedType(tag: DW_TAG_member, name: "ground", scope: !1241, file: !54, line: 98, baseType: !1250, size: 320, offset: 786816)
!1250 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCollGround", file: !54, line: 91, baseType: !1251)
!1251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCollGround", file: !54, line: 87, size: 320, elements: !1252)
!1252 = !{!1253, !1254, !1255}
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1251, file: !54, line: 88, baseType: !92, size: 128, align: 64)
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "nrm", scope: !1251, file: !54, line: 89, baseType: !92, size: 128, align: 64, offset: 128)
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1251, file: !54, line: 90, baseType: !13, size: 32, offset: 256)
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "unk18058", scope: !1241, file: !54, line: 99, baseType: !1257, size: 64, offset: 787136)
!1257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !79, size: 64, elements: !1258)
!1258 = !{!1259}
!1259 = !DISubrange(count: 8)
!1260 = !DIDerivedType(tag: DW_TAG_member, name: "unk18060", scope: !1241, file: !54, line: 100, baseType: !13, size: 32, offset: 787200)
!1261 = !DILocalVariable(name: "stFlags", scope: !1216, file: !2, line: 608, type: !203)
!1262 = !DILocalVariable(name: "atk", scope: !1216, file: !2, line: 609, type: !605)
!1263 = !DILocalVariable(name: "yaw", scope: !1216, file: !2, line: 610, type: !85)
!1264 = !DILocalVariable(name: "front", scope: !1216, file: !2, line: 611, type: !13)
!1265 = !DILocalVariable(name: "react", scope: !1216, file: !2, line: 612, type: !13)
!1266 = !DILocalVariable(name: "n", scope: !1216, file: !2, line: 613, type: !13)
!1267 = !DILocalVariable(name: "dmg", scope: !1216, file: !2, line: 614, type: !13)
!1268 = !DILocalVariable(name: "time", scope: !1216, file: !2, line: 615, type: !85)
!1269 = !DILocalVariable(name: "g", scope: !1270, file: !2, line: 693, type: !1272)
!1270 = distinct !DILexicalBlock(scope: !1271, file: !2, line: 692, column: 21)
!1271 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 692, column: 9)
!1272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 32)
!1273 = !DILocalVariable(name: "r", scope: !1274, file: !2, line: 698, type: !1272)
!1274 = distinct !DILexicalBlock(scope: !1271, file: !2, line: 697, column: 12)
!1275 = !DILocalVariable(name: "__r2l33", scope: !1276, file: !2, line: 707, type: !85)
!1276 = distinct !DILexicalBlock(scope: !1274, file: !2, line: 707, column: 10)
!1277 = !DILocalVariable(name: "__r2l34", scope: !1276, file: !2, line: 707, type: !13)
!1278 = !DILocalVariable(name: "__r2l35", scope: !1276, file: !2, line: 707, type: !13)
!1279 = !DILocalVariable(name: "__r2l36", scope: !1276, file: !2, line: 707, type: !13)
!1280 = !DILocalVariable(name: "__r2l37", scope: !1281, file: !2, line: 709, type: !85)
!1281 = distinct !DILexicalBlock(scope: !1274, file: !2, line: 709, column: 10)
!1282 = !DILocalVariable(name: "__r2l38", scope: !1281, file: !2, line: 709, type: !595)
!1283 = !DILocalVariable(name: "__r2l39", scope: !1281, file: !2, line: 709, type: !52)
!1284 = !DILocalVariable(name: "__r2l40", scope: !1285, file: !2, line: 716, type: !71)
!1285 = distinct !DILexicalBlock(scope: !1286, file: !2, line: 716, column: 10)
!1286 = distinct !DILexicalBlock(scope: !1287, file: !2, line: 715, column: 12)
!1287 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 713, column: 9)
!1288 = !DILocalVariable(name: "__r2l41", scope: !1285, file: !2, line: 716, type: !71)
!1289 = !DILocalVariable(name: "__r2l42", scope: !1285, file: !2, line: 716, type: !15)
!1290 = !DILocalVariable(name: "__r2l43", scope: !1285, file: !2, line: 716, type: !595)
!1291 = distinct !DIAssignID()
!1292 = !DILocation(line: 0, scope: !1216)
!1293 = !DILocation(line: 606, column: 5, scope: !1216)
!1294 = !DILocation(line: 607, column: 39, scope: !1216, atomGroup: 1, atomRank: 3)
!1295 = !DILocation(line: 607, column: 39, scope: !1216, atomGroup: 1, atomRank: 2)
!1296 = !DILocation(line: 617, column: 14, scope: !1297)
!1297 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 617, column: 9)
!1298 = !DILocation(line: 617, column: 18, scope: !1297, atomGroup: 2, atomRank: 2)
!1299 = !DILocation(line: 617, column: 18, scope: !1297, atomGroup: 2, atomRank: 1)
!1300 = !DILocation(line: 620, column: 32, scope: !1216)
!1301 = !DILocation(line: 620, column: 15, scope: !1216, atomGroup: 4, atomRank: 2)
!1302 = !DILocation(line: 621, column: 9, scope: !1303)
!1303 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 621, column: 9)
!1304 = !DILocation(line: 621, column: 9, scope: !1303, atomGroup: 5, atomRank: 2)
!1305 = !DILocation(line: 623, column: 9, scope: !1303, atomGroup: 5, atomRank: 1)
!1306 = !DILocation(line: 623, column: 38, scope: !1303)
!1307 = !DILocation(line: 623, column: 43, scope: !1303)
!1308 = !DILocation(line: 623, column: 33, scope: !1303)
!1309 = !DILocation(line: 623, column: 54, scope: !1303)
!1310 = !DILocation(line: 623, column: 13, scope: !1303)
!1311 = !DILocation(line: 623, column: 13, scope: !1303, atomGroup: 6, atomRank: 2)
!1312 = !DILocation(line: 623, column: 9, scope: !1303, atomGroup: 6, atomRank: 1)
!1313 = !DILocation(line: 628, column: 30, scope: !1314)
!1314 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 628, column: 9)
!1315 = !DILocation(line: 628, column: 9, scope: !1314)
!1316 = !DILocation(line: 628, column: 9, scope: !1314, atomGroup: 8, atomRank: 2)
!1317 = !DILocation(line: 628, column: 9, scope: !1314, atomGroup: 8, atomRank: 1)
!1318 = !DILocation(line: 631, column: 28, scope: !1216)
!1319 = !DILocation(line: 631, column: 33, scope: !1216)
!1320 = !DILocation(line: 631, column: 23, scope: !1216)
!1321 = !DILocation(line: 631, column: 11, scope: !1216, atomGroup: 10, atomRank: 3)
!1322 = !DILocation(line: 631, column: 11, scope: !1216, atomGroup: 10, atomRank: 2)
!1323 = !DILocation(line: 632, column: 11, scope: !1216, atomGroup: 11, atomRank: 2)
!1324 = !DILocation(line: 0, scope: !530, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 633, column: 13, scope: !1216)
!1326 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !1325)
!1327 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !1325)
!1328 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !1325)
!1329 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !1325)
!1330 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !1325)
!1331 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !1325, atomGroup: 1, atomRank: 2)
!1332 = !DILocation(line: 634, column: 14, scope: !1333)
!1333 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 634, column: 9)
!1334 = !DILocation(line: 634, column: 23, scope: !1333, atomGroup: 13, atomRank: 2)
!1335 = !DILocation(line: 634, column: 23, scope: !1333, atomGroup: 13, atomRank: 1)
!1336 = !DILocation(line: 636, column: 25, scope: !1337)
!1337 = distinct !DILexicalBlock(scope: !1333, file: !2, line: 636, column: 16)
!1338 = !DILocation(line: 636, column: 25, scope: !1337, atomGroup: 15, atomRank: 2)
!1339 = !DILocation(line: 636, column: 35, scope: !1337, atomGroup: 15, atomRank: 1)
!1340 = !DILocation(line: 636, column: 38, scope: !1337)
!1341 = !DILocation(line: 636, column: 61, scope: !1337, atomGroup: 16, atomRank: 2)
!1342 = !DILocation(line: 636, column: 35, scope: !1337, atomGroup: 16, atomRank: 1)
!1343 = !DILocation(line: 637, column: 17, scope: !1344, atomGroup: 17, atomRank: 2)
!1344 = distinct !DILexicalBlock(scope: !1337, file: !2, line: 636, column: 70)
!1345 = !DILocation(line: 638, column: 5, scope: !1344)
!1346 = !DILocation(line: 638, column: 24, scope: !1347)
!1347 = distinct !DILexicalBlock(scope: !1337, file: !2, line: 638, column: 16)
!1348 = !DILocation(line: 638, column: 24, scope: !1347, atomGroup: 18, atomRank: 2)
!1349 = !DILocation(line: 638, column: 24, scope: !1347, atomGroup: 18, atomRank: 1)
!1350 = !DILocation(line: 639, column: 17, scope: !1351, atomGroup: 19, atomRank: 2)
!1351 = distinct !DILexicalBlock(scope: !1347, file: !2, line: 638, column: 33)
!1352 = !DILocation(line: 640, column: 5, scope: !1351)
!1353 = !DILocation(line: 640, column: 24, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1347, file: !2, line: 640, column: 16)
!1355 = !DILocation(line: 640, column: 24, scope: !1354, atomGroup: 20, atomRank: 2)
!1356 = !DILocation(line: 640, column: 24, scope: !1354, atomGroup: 20, atomRank: 1)
!1357 = !DILocation(line: 641, column: 17, scope: !1358, atomGroup: 21, atomRank: 2)
!1358 = distinct !DILexicalBlock(scope: !1354, file: !2, line: 640, column: 33)
!1359 = !DILocation(line: 642, column: 5, scope: !1358)
!1360 = !DILocation(line: 644, column: 13, scope: !1361)
!1361 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 644, column: 13)
!1362 = distinct !DILexicalBlock(scope: !1354, file: !2, line: 642, column: 12)
!1363 = !DILocation(line: 644, column: 36, scope: !1361, atomGroup: 23, atomRank: 1)
!1364 = !DILocation(line: 647, column: 13, scope: !1365)
!1365 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 647, column: 13)
!1366 = !DILocation(line: 647, column: 36, scope: !1365, atomGroup: 25, atomRank: 1)
!1367 = !DILocation(line: 650, column: 13, scope: !1368)
!1368 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 650, column: 13)
!1369 = !DILocation(line: 650, column: 36, scope: !1368, atomGroup: 27, atomRank: 1)
!1370 = !DILocation(line: 653, column: 13, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 653, column: 13)
!1372 = !DILocation(line: 653, column: 36, scope: !1371, atomGroup: 29, atomRank: 1)
!1373 = !DILocation(line: 656, column: 13, scope: !1374)
!1374 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 656, column: 13)
!1375 = !DILocation(line: 656, column: 13, scope: !1374, atomGroup: 31, atomRank: 2)
!1376 = !DILocation(line: 656, column: 13, scope: !1374, atomGroup: 31, atomRank: 1)
!1377 = !DILocation(line: 659, column: 18, scope: !1378)
!1378 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 659, column: 13)
!1379 = !DILocation(line: 659, column: 25, scope: !1378, atomGroup: 33, atomRank: 2)
!1380 = !DILocation(line: 659, column: 25, scope: !1378, atomGroup: 33, atomRank: 1)
!1381 = !DILocation(line: 662, column: 13, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 662, column: 13)
!1383 = !DILocation(line: 662, column: 13, scope: !1382, atomGroup: 35, atomRank: 2)
!1384 = !DILocation(line: 662, column: 13, scope: !1382, atomGroup: 35, atomRank: 1)
!1385 = !DILocation(line: 665, column: 13, scope: !1386)
!1386 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 665, column: 13)
!1387 = !DILocation(line: 665, column: 13, scope: !1386, atomGroup: 37, atomRank: 2)
!1388 = !DILocation(line: 665, column: 13, scope: !1386, atomGroup: 37, atomRank: 1)
!1389 = !DILocation(line: 668, column: 13, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 668, column: 13)
!1391 = !DILocation(line: 668, column: 13, scope: !1390, atomGroup: 39, atomRank: 2)
!1392 = !DILocation(line: 668, column: 13, scope: !1390, atomGroup: 39, atomRank: 1)
!1393 = !DILocation(line: 669, column: 14, scope: !1394, atomGroup: 40, atomRank: 2)
!1394 = distinct !DILexicalBlock(scope: !1390, file: !2, line: 668, column: 46)
!1395 = !DILocation(line: 670, column: 9, scope: !1394)
!1396 = !DILocation(line: 670, column: 20, scope: !1397)
!1397 = distinct !DILexicalBlock(scope: !1390, file: !2, line: 670, column: 20)
!1398 = !DILocation(line: 670, column: 20, scope: !1397, atomGroup: 41, atomRank: 2)
!1399 = !DILocation(line: 670, column: 20, scope: !1397, atomGroup: 41, atomRank: 1)
!1400 = !DILocation(line: 671, column: 17, scope: !1401)
!1401 = distinct !DILexicalBlock(scope: !1402, file: !2, line: 671, column: 17)
!1402 = distinct !DILexicalBlock(scope: !1397, file: !2, line: 670, column: 53)
!1403 = !DILocation(line: 671, column: 17, scope: !1401, atomGroup: 42, atomRank: 2)
!1404 = !DILocation(line: 671, column: 17, scope: !1401, atomGroup: 42, atomRank: 1)
!1405 = !DILocation(line: 0, scope: !1362)
!1406 = !DILocation(line: 675, column: 15, scope: !1407, atomGroup: 44, atomRank: 2)
!1407 = distinct !DILexicalBlock(scope: !1362, file: !2, line: 675, column: 13)
!1408 = !DILocation(line: 675, column: 19, scope: !1407, atomGroup: 44, atomRank: 1)
!1409 = !DILocation(line: 675, column: 23, scope: !1407)
!1410 = !DILocation(line: 675, column: 53, scope: !1407)
!1411 = !DILocation(line: 675, column: 53, scope: !1407, atomGroup: 45, atomRank: 2)
!1412 = !DILocation(line: 675, column: 19, scope: !1407, atomGroup: 45, atomRank: 1)
!1413 = !DILocation(line: 677, column: 29, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1407, file: !2, line: 677, column: 20)
!1415 = !DILocation(line: 677, column: 29, scope: !1414, atomGroup: 47, atomRank: 2)
!1416 = !DILocation(line: 677, column: 38, scope: !1414, atomGroup: 47, atomRank: 1)
!1417 = !DILocation(line: 677, column: 42, scope: !1414)
!1418 = !DILocation(line: 677, column: 72, scope: !1414)
!1419 = !DILocation(line: 677, column: 72, scope: !1414, atomGroup: 48, atomRank: 2)
!1420 = !DILocation(line: 677, column: 38, scope: !1414, atomGroup: 48, atomRank: 1)
!1421 = !DILocation(line: 678, column: 17, scope: !1422)
!1422 = distinct !DILexicalBlock(scope: !1423, file: !2, line: 678, column: 17)
!1423 = distinct !DILexicalBlock(scope: !1414, file: !2, line: 677, column: 81)
!1424 = !DILocation(line: 678, column: 53, scope: !1422, atomGroup: 49, atomRank: 2)
!1425 = !DILocation(line: 678, column: 53, scope: !1422, atomGroup: 49, atomRank: 1)
!1426 = !DILocation(line: 680, column: 29, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1422, file: !2, line: 680, column: 24)
!1428 = !DILocation(line: 680, column: 45, scope: !1427)
!1429 = !DILocation(line: 680, column: 36, scope: !1427, atomGroup: 51, atomRank: 2)
!1430 = !DILocation(line: 680, column: 36, scope: !1427, atomGroup: 51, atomRank: 1)
!1431 = !DILocation(line: 683, column: 25, scope: !1432, atomGroup: 53, atomRank: 2)
!1432 = distinct !DILexicalBlock(scope: !1427, file: !2, line: 682, column: 20)
!1433 = !DILocation(line: 686, column: 21, scope: !1434, atomGroup: 54, atomRank: 2)
!1434 = distinct !DILexicalBlock(scope: !1414, file: !2, line: 685, column: 16)
!1435 = !DILocation(line: 0, scope: !1333)
!1436 = !DILocation(line: 690, column: 33, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 690, column: 8)
!1438 = !DILocation(line: 690, column: 43, scope: !1437)
!1439 = !DILocation(line: 690, column: 8, scope: !1437)
!1440 = !DILocation(line: 690, column: 48, scope: !1437, atomGroup: 55, atomRank: 1)
!1441 = !DILocation(line: 692, column: 15, scope: !1271, atomGroup: 57, atomRank: 2)
!1442 = !DILocation(line: 0, scope: !1271)
!1443 = !DILocation(line: 692, column: 15, scope: !1271, atomGroup: 57, atomRank: 1)
!1444 = !DILocation(line: 0, scope: !1270)
!1445 = !DILocation(line: 695, column: 15, scope: !1270, atomGroup: 59, atomRank: 1)
!1446 = !DILocation(line: 696, column: 12, scope: !1270)
!1447 = !DILocation(line: 696, column: 18, scope: !1270, atomGroup: 60, atomRank: 1)
!1448 = !DILocation(line: 697, column: 5, scope: !1270)
!1449 = !DILocation(line: 0, scope: !1274)
!1450 = !DILocation(line: 700, column: 15, scope: !1274, atomGroup: 62, atomRank: 1)
!1451 = !DILocation(line: 701, column: 12, scope: !1274)
!1452 = !DILocation(line: 701, column: 18, scope: !1274, atomGroup: 63, atomRank: 1)
!1453 = !DILocation(line: 702, column: 20, scope: !1274)
!1454 = !DILocation(line: 702, column: 28, scope: !1274, atomGroup: 64, atomRank: 1)
!1455 = !DILocation(line: 703, column: 20, scope: !1274)
!1456 = !DILocation(line: 703, column: 26, scope: !1274, atomGroup: 65, atomRank: 1)
!1457 = !DILocation(line: 704, column: 12, scope: !1274)
!1458 = !DILocation(line: 704, column: 19, scope: !1274, atomGroup: 66, atomRank: 1)
!1459 = !DILocation(line: 705, column: 12, scope: !1274)
!1460 = !DILocation(line: 705, column: 17, scope: !1274, atomGroup: 67, atomRank: 1)
!1461 = !DILocation(line: 707, column: 35, scope: !1276, atomGroup: 68, atomRank: 2)
!1462 = !DILocation(line: 0, scope: !1276)
!1463 = !DILocation(line: 707, column: 125, scope: !1276, atomGroup: 70, atomRank: 2)
!1464 = !DILocation(line: 707, column: 160, scope: !1276, atomGroup: 71, atomRank: 2)
!1465 = !DILocation(line: 707, column: 167, scope: !1276)
!1466 = !DILocation(line: 709, column: 35, scope: !1281, atomGroup: 72, atomRank: 2)
!1467 = !DILocation(line: 0, scope: !1281)
!1468 = !DILocation(line: 709, column: 125, scope: !1281)
!1469 = !DILocation(line: 710, column: 9, scope: !1274)
!1470 = !DILocation(line: 712, column: 5, scope: !1216)
!1471 = !DILocation(line: 713, column: 9, scope: !1287)
!1472 = !DILocation(line: 713, column: 38, scope: !1287, atomGroup: 75, atomRank: 2)
!1473 = !DILocation(line: 713, column: 38, scope: !1287, atomGroup: 75, atomRank: 1)
!1474 = !DILocation(line: 0, scope: !1285)
!1475 = !DILocation(line: 716, column: 113, scope: !1285)
!1476 = !DILocation(line: 716, column: 113, scope: !1285, atomGroup: 78, atomRank: 2)
!1477 = !DILocation(line: 0, scope: !1287)
!1478 = !DILocation(line: 718, column: 11, scope: !1216, atomGroup: 80, atomRank: 2)
!1479 = !DILocation(line: 719, column: 14, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 719, column: 9)
!1481 = !DILocation(line: 719, column: 19, scope: !1480)
!1482 = !DILocation(line: 719, column: 24, scope: !1480, atomGroup: 81, atomRank: 2)
!1483 = !DILocation(line: 719, column: 24, scope: !1480, atomGroup: 81, atomRank: 1)
!1484 = !DILocation(line: 719, column: 9, scope: !1480)
!1485 = !DILocation(line: 720, column: 13, scope: !1486, atomGroup: 82, atomRank: 2)
!1486 = distinct !DILexicalBlock(scope: !1480, file: !2, line: 719, column: 30)
!1487 = !DILocation(line: 721, column: 5, scope: !1486)
!1488 = !DILocation(line: 723, column: 45, scope: !1216)
!1489 = !DILocation(line: 723, column: 5, scope: !1216)
!1490 = !DILocation(line: 724, column: 5, scope: !1216)
!1491 = !DILocation(line: 725, column: 5, scope: !1216)
!1492 = !DILocation(line: 726, column: 18, scope: !1216)
!1493 = !DILocation(line: 726, column: 23, scope: !1216)
!1494 = !DILocation(line: 726, column: 23, scope: !1216, atomGroup: 84, atomRank: 3)
!1495 = !DILocation(line: 726, column: 5, scope: !1216, atomGroup: 84, atomRank: 1)
!1496 = !DILocation(line: 728, column: 34, scope: !1497)
!1497 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 726, column: 29)
!1498 = !DILocation(line: 728, column: 24, scope: !1497)
!1499 = !DILocation(line: 728, column: 9, scope: !1497)
!1500 = !DILocation(line: 729, column: 9, scope: !1497, atomGroup: 85, atomRank: 1)
!1501 = !DILocation(line: 731, column: 10, scope: !1502)
!1502 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 731, column: 9)
!1503 = !DILocation(line: 731, column: 10, scope: !1502, atomGroup: 86, atomRank: 2)
!1504 = !DILocation(line: 731, column: 9, scope: !1502, atomGroup: 86, atomRank: 1)
!1505 = !DILocation(line: 732, column: 9, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1502, file: !2, line: 731, column: 39)
!1507 = !DILocation(line: 733, column: 5, scope: !1506)
!1508 = !DILocation(line: 735, column: 1, scope: !1216)
!1509 = !DILocation(line: 735, column: 1, scope: !1216, atomGroup: 88, atomRank: 1)
!1510 = !DISubprogram(name: "BtlChar_GetObj", scope: !2, file: !2, line: 28, type: !1511, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1511 = !DISubroutineType(types: !1512)
!1512 = !{!1513, !52}
!1513 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1223, size: 64)
!1514 = !DISubprogram(name: "Port_GrabThirdParty", scope: !1515, file: !1515, line: 5, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1515 = !DIFile(filename: "port/include/mod_grab_interrupt.h", directory: "/tmp/bt3-isla-agua-rebase-20261209")
!1516 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !2, file: !2, line: 82, type: !496, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1517 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !2, file: !2, line: 81, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1518 = !DISubprogram(name: "BtlKiBlast_GetReactS4000OfHit", scope: !2, file: !2, line: 101, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1519 = !DISubprogram(name: "BtlKiBlast_GetReactS800OfHit", scope: !2, file: !2, line: 100, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1520 = !DISubprogram(name: "BtlKiBlast_GetReactS200OfHit", scope: !2, file: !2, line: 102, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1521 = !DISubprogram(name: "BtlParam_GetFlags", scope: !2, file: !2, line: 87, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1522 = !DISubprogram(name: "BtlAct_TestPoweredSkill", scope: !2, file: !2, line: 84, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1523 = !DISubprogram(name: "BtlMember_HasAbility", scope: !2, file: !2, line: 70, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1524 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !2, file: !2, line: 90, type: !1525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1525 = !DISubroutineType(types: !1526)
!1526 = !{!13, !1513, !190, !13, !13}
!1527 = !DISubprogram(name: "BtlKiBlast_GetReactOfHit", scope: !2, file: !2, line: 99, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1528 = !DISubprogram(name: "BtlKiBlast_GetPushOfHit", scope: !2, file: !2, line: 104, type: !913, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1529 = !DISubprogram(name: "Port_GrabRecoil", scope: !1515, file: !1515, line: 6, type: !1530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1530 = !DISubroutineType(types: !1531)
!1531 = !{null, !15, !15, !15, !71}
!1532 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !2, file: !2, line: 71, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1533 = !DISubprogram(name: "BtlKiBlast_GetDamageOfHit", scope: !2, file: !2, line: 96, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1534 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !2, file: !2, line: 41, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1535 = distinct !DISubprogram(name: "BtlColl_HitByStrike", scope: !2, file: !2, line: 738, type: !790, scopeLine: 738, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1536, keyInstructions: true)
!1536 = !{!1537, !1538, !1539, !1540, !1541, !1542, !1543, !1544, !1545, !1546, !1547, !1548, !1549, !1553, !1554, !1555, !1556, !1558, !1559, !1560, !1562, !1563}
!1537 = !DILocalVariable(name: "chr", arg: 1, scope: !1535, file: !2, line: 738, type: !52)
!1538 = !DILocalVariable(name: "hit", arg: 2, scope: !1535, file: !2, line: 738, type: !551)
!1539 = !DILocalVariable(name: "dir", scope: !1535, file: !2, line: 739, type: !66)
!1540 = !DILocalVariable(name: "yaw", scope: !1535, file: !2, line: 740, type: !85)
!1541 = !DILocalVariable(name: "front", scope: !1535, file: !2, line: 741, type: !13)
!1542 = !DILocalVariable(name: "atk", scope: !1535, file: !2, line: 742, type: !605)
!1543 = !DILocalVariable(name: "slot", scope: !1535, file: !2, line: 743, type: !13)
!1544 = !DILocalVariable(name: "react", scope: !1535, file: !2, line: 744, type: !13)
!1545 = !DILocalVariable(name: "r", scope: !1535, file: !2, line: 745, type: !1272)
!1546 = !DILocalVariable(name: "fl", scope: !1535, file: !2, line: 746, type: !13)
!1547 = !DILocalVariable(name: "dmg", scope: !1535, file: !2, line: 747, type: !13)
!1548 = !DILocalVariable(name: "time", scope: !1535, file: !2, line: 748, type: !85)
!1549 = !DILocalVariable(name: "__r2l44", scope: !1550, file: !2, line: 803, type: !85)
!1550 = distinct !DILexicalBlock(scope: !1551, file: !2, line: 803, column: 10)
!1551 = distinct !DILexicalBlock(scope: !1552, file: !2, line: 790, column: 21)
!1552 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 790, column: 9)
!1553 = !DILocalVariable(name: "__r2l45", scope: !1550, file: !2, line: 803, type: !13)
!1554 = !DILocalVariable(name: "__r2l46", scope: !1550, file: !2, line: 803, type: !13)
!1555 = !DILocalVariable(name: "__r2l47", scope: !1550, file: !2, line: 803, type: !13)
!1556 = !DILocalVariable(name: "__r2l48", scope: !1557, file: !2, line: 805, type: !85)
!1557 = distinct !DILexicalBlock(scope: !1551, file: !2, line: 805, column: 10)
!1558 = !DILocalVariable(name: "__r2l49", scope: !1557, file: !2, line: 805, type: !595)
!1559 = !DILocalVariable(name: "__r2l50", scope: !1557, file: !2, line: 805, type: !52)
!1560 = !DILocalVariable(name: "__r2l51", scope: !1561, file: !2, line: 820, type: !13)
!1561 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 820, column: 6)
!1562 = !DILocalVariable(name: "__r2l52", scope: !1561, file: !2, line: 820, type: !551)
!1563 = !DILocalVariable(name: "__r2l53", scope: !1561, file: !2, line: 820, type: !52)
!1564 = distinct !DIAssignID()
!1565 = !DILocation(line: 0, scope: !1535)
!1566 = !DILocation(line: 739, column: 5, scope: !1535)
!1567 = !DILocation(line: 750, column: 9, scope: !1568)
!1568 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 750, column: 9)
!1569 = !DILocation(line: 750, column: 9, scope: !1568, atomGroup: 1, atomRank: 2)
!1570 = !DILocation(line: 752, column: 9, scope: !1568, atomGroup: 1, atomRank: 1)
!1571 = !DILocation(line: 752, column: 19, scope: !1568)
!1572 = !DILocation(line: 752, column: 14, scope: !1568, atomGroup: 2, atomRank: 2)
!1573 = !DILocation(line: 752, column: 25, scope: !1568, atomGroup: 2, atomRank: 1)
!1574 = !DILocation(line: 752, column: 60, scope: !1568)
!1575 = !DILocation(line: 752, column: 71, scope: !1568)
!1576 = !DILocation(line: 752, column: 28, scope: !1568)
!1577 = !DILocation(line: 752, column: 28, scope: !1568, atomGroup: 3, atomRank: 2)
!1578 = !DILocation(line: 752, column: 9, scope: !1568, atomGroup: 3, atomRank: 1)
!1579 = !DILocation(line: 757, column: 14, scope: !1580)
!1580 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 757, column: 9)
!1581 = !DILocation(line: 757, column: 20, scope: !1580, atomGroup: 5, atomRank: 2)
!1582 = !DILocation(line: 757, column: 20, scope: !1580, atomGroup: 5, atomRank: 1)
!1583 = !DILocation(line: 760, column: 11, scope: !1535, atomGroup: 7, atomRank: 2)
!1584 = !DILocation(line: 0, scope: !530, inlinedAt: !1585)
!1585 = distinct !DILocation(line: 761, column: 13, scope: !1535)
!1586 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !1585)
!1587 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !1585)
!1588 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !1585)
!1589 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !1585)
!1590 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !1585)
!1591 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !1585, atomGroup: 1, atomRank: 2)
!1592 = !DILocation(line: 762, column: 17, scope: !1535)
!1593 = !DILocation(line: 762, column: 24, scope: !1535)
!1594 = !DILocation(line: 762, column: 24, scope: !1535, atomGroup: 9, atomRank: 2)
!1595 = !DILocation(line: 763, column: 35, scope: !1535)
!1596 = !DILocation(line: 763, column: 11, scope: !1535, atomGroup: 10, atomRank: 3)
!1597 = !DILocation(line: 763, column: 11, scope: !1535, atomGroup: 10, atomRank: 2)
!1598 = !DILocation(line: 764, column: 9, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 764, column: 9)
!1600 = !DILocation(line: 764, column: 43, scope: !1599, atomGroup: 11, atomRank: 2)
!1601 = !DILocation(line: 764, column: 43, scope: !1599, atomGroup: 11, atomRank: 1)
!1602 = !DILocation(line: 765, column: 29, scope: !1603)
!1603 = distinct !DILexicalBlock(scope: !1604, file: !2, line: 765, column: 13)
!1604 = distinct !DILexicalBlock(scope: !1599, file: !2, line: 764, column: 49)
!1605 = !DILocation(line: 765, column: 13, scope: !1603)
!1606 = !DILocation(line: 765, column: 59, scope: !1603, atomGroup: 12, atomRank: 2)
!1607 = !DILocation(line: 765, column: 59, scope: !1603, atomGroup: 12, atomRank: 1)
!1608 = !DILocation(line: 769, column: 26, scope: !1609)
!1609 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 769, column: 9)
!1610 = !DILocation(line: 769, column: 9, scope: !1609)
!1611 = !DILocation(line: 769, column: 46, scope: !1609)
!1612 = !DILocation(line: 769, column: 46, scope: !1609, atomGroup: 14, atomRank: 2)
!1613 = !DILocation(line: 769, column: 46, scope: !1609, atomGroup: 14, atomRank: 1)
!1614 = !DILocation(line: 770, column: 17, scope: !1615, atomGroup: 15, atomRank: 2)
!1615 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 769, column: 55)
!1616 = !DILocation(line: 771, column: 5, scope: !1615)
!1617 = !DILocation(line: 772, column: 17, scope: !1618, atomGroup: 16, atomRank: 2)
!1618 = distinct !DILexicalBlock(scope: !1609, file: !2, line: 771, column: 12)
!1619 = !DILocation(line: 0, scope: !1609)
!1620 = !DILocation(line: 774, column: 15, scope: !1621, atomGroup: 17, atomRank: 2)
!1621 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 774, column: 9)
!1622 = !DILocation(line: 774, column: 15, scope: !1621, atomGroup: 17, atomRank: 1)
!1623 = !DILocation(line: 777, column: 15, scope: !1624, atomGroup: 19, atomRank: 2)
!1624 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 777, column: 9)
!1625 = !DILocation(line: 777, column: 15, scope: !1624, atomGroup: 19, atomRank: 1)
!1626 = !DILocation(line: 781, column: 33, scope: !1627)
!1627 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 781, column: 8)
!1628 = !DILocation(line: 781, column: 43, scope: !1627)
!1629 = !DILocation(line: 781, column: 8, scope: !1627)
!1630 = !DILocation(line: 781, column: 48, scope: !1627, atomGroup: 21, atomRank: 1)
!1631 = !DILocation(line: 783, column: 15, scope: !1535, atomGroup: 23, atomRank: 3)
!1632 = !DILocation(line: 783, column: 9, scope: !1535, atomGroup: 23, atomRank: 2)
!1633 = !DILocation(line: 784, column: 14, scope: !1634)
!1634 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 784, column: 9)
!1635 = !DILocation(line: 784, column: 23, scope: !1634, atomGroup: 24, atomRank: 2)
!1636 = !DILocation(line: 784, column: 23, scope: !1634, atomGroup: 24, atomRank: 1)
!1637 = !DILocation(line: 787, column: 8, scope: !1535)
!1638 = !DILocation(line: 787, column: 15, scope: !1535, atomGroup: 26, atomRank: 1)
!1639 = !DILocation(line: 788, column: 8, scope: !1535)
!1640 = !DILocation(line: 788, column: 13, scope: !1535, atomGroup: 27, atomRank: 1)
!1641 = !DILocation(line: 789, column: 11, scope: !1535, atomGroup: 28, atomRank: 1)
!1642 = !DILocation(line: 790, column: 15, scope: !1552, atomGroup: 29, atomRank: 2)
!1643 = !DILocation(line: 790, column: 15, scope: !1552, atomGroup: 29, atomRank: 1)
!1644 = !DILocation(line: 791, column: 12, scope: !1551)
!1645 = !DILocation(line: 791, column: 18, scope: !1551, atomGroup: 30, atomRank: 1)
!1646 = !DILocation(line: 792, column: 20, scope: !1551)
!1647 = !DILocation(line: 792, column: 28, scope: !1551, atomGroup: 31, atomRank: 1)
!1648 = !DILocation(line: 793, column: 20, scope: !1551)
!1649 = !DILocation(line: 793, column: 26, scope: !1551, atomGroup: 32, atomRank: 1)
!1650 = !DILocation(line: 794, column: 9, scope: !1551)
!1651 = !DILocation(line: 795, column: 13, scope: !1652, atomGroup: 33, atomRank: 1)
!1652 = distinct !DILexicalBlock(scope: !1551, file: !2, line: 795, column: 13)
!1653 = !DILocation(line: 799, column: 56, scope: !1654)
!1654 = distinct !DILexicalBlock(scope: !1652, file: !2, line: 798, column: 16)
!1655 = !DILocation(line: 799, column: 34, scope: !1654, atomGroup: 36, atomRank: 2)
!1656 = !DILocation(line: 0, scope: !1652)
!1657 = !DILocation(line: 803, column: 35, scope: !1550, atomGroup: 38, atomRank: 2)
!1658 = !DILocation(line: 0, scope: !1550)
!1659 = !DILocation(line: 803, column: 124, scope: !1550, atomGroup: 40, atomRank: 2)
!1660 = !DILocation(line: 803, column: 159, scope: !1550, atomGroup: 41, atomRank: 2)
!1661 = !DILocation(line: 803, column: 166, scope: !1550)
!1662 = !DILocation(line: 805, column: 35, scope: !1557, atomGroup: 42, atomRank: 2)
!1663 = !DILocation(line: 0, scope: !1557)
!1664 = !DILocation(line: 805, column: 124, scope: !1557)
!1665 = !DILocation(line: 806, column: 9, scope: !1551, atomGroup: 45, atomRank: 1)
!1666 = !DILocation(line: 808, column: 31, scope: !1667, atomGroup: 46, atomRank: 2)
!1667 = distinct !DILexicalBlock(scope: !1551, file: !2, line: 806, column: 24)
!1668 = !DILocation(line: 808, column: 24, scope: !1667)
!1669 = !DILocation(line: 808, column: 29, scope: !1667, atomGroup: 46, atomRank: 1)
!1670 = !DILocation(line: 809, column: 17, scope: !1671)
!1671 = distinct !DILexicalBlock(scope: !1667, file: !2, line: 809, column: 17)
!1672 = !DILocation(line: 809, column: 17, scope: !1671, atomGroup: 47, atomRank: 2)
!1673 = !DILocation(line: 809, column: 17, scope: !1671, atomGroup: 47, atomRank: 1)
!1674 = !DILocation(line: 810, column: 33, scope: !1675)
!1675 = distinct !DILexicalBlock(scope: !1671, file: !2, line: 809, column: 50)
!1676 = !DILocation(line: 810, column: 33, scope: !1675, atomGroup: 48, atomRank: 2)
!1677 = !DILocation(line: 810, column: 33, scope: !1675, atomGroup: 48, atomRank: 1)
!1678 = !DILocation(line: 811, column: 13, scope: !1675)
!1679 = !DILocation(line: 812, column: 17, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1667, file: !2, line: 812, column: 17)
!1681 = !DILocation(line: 812, column: 17, scope: !1680, atomGroup: 49, atomRank: 2)
!1682 = !DILocation(line: 812, column: 17, scope: !1680, atomGroup: 49, atomRank: 1)
!1683 = !DILocation(line: 813, column: 47, scope: !1684)
!1684 = distinct !DILexicalBlock(scope: !1680, file: !2, line: 812, column: 50)
!1685 = !DILocation(line: 813, column: 52, scope: !1684)
!1686 = !DILocation(line: 813, column: 33, scope: !1684, atomGroup: 50, atomRank: 2)
!1687 = !DILocation(line: 813, column: 33, scope: !1684, atomGroup: 50, atomRank: 1)
!1688 = !DILocation(line: 814, column: 13, scope: !1684)
!1689 = !DILocation(line: 818, column: 5, scope: !1535)
!1690 = !DILocation(line: 820, column: 31, scope: !1561, atomGroup: 53, atomRank: 2)
!1691 = !DILocation(line: 0, scope: !1561)
!1692 = !DILocation(line: 820, column: 123, scope: !1561)
!1693 = !DILocation(line: 821, column: 11, scope: !1535, atomGroup: 56, atomRank: 2)
!1694 = !DILocation(line: 822, column: 5, scope: !1535, atomGroup: 57, atomRank: 1)
!1695 = !DILocation(line: 830, column: 46, scope: !1535)
!1696 = !DILocation(line: 830, column: 5, scope: !1535)
!1697 = !DILocation(line: 831, column: 5, scope: !1535)
!1698 = !DILocation(line: 832, column: 5, scope: !1535)
!1699 = !DILocation(line: 833, column: 5, scope: !1535, atomGroup: 62, atomRank: 1)
!1700 = !DILocation(line: 839, column: 9, scope: !1701, atomGroup: 64, atomRank: 1)
!1701 = distinct !DILexicalBlock(scope: !1535, file: !2, line: 833, column: 19)
!1702 = !DILocation(line: 0, scope: !1701)
!1703 = !DILocation(line: 842, column: 1, scope: !1535)
!1704 = !DILocation(line: 842, column: 1, scope: !1535, atomGroup: 66, atomRank: 1)
!1705 = !DISubprogram(name: "BtlSkill_GetHitDirKind", scope: !2, file: !2, line: 140, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1706 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !2, file: !2, line: 78, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1707 = !DISubprogram(name: "BtlSkill_GetReactS800", scope: !2, file: !2, line: 142, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1708 = !DISubprogram(name: "BtlSkill_GetReact", scope: !2, file: !2, line: 141, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1709 = !DISubprogram(name: "BtlSkill_GetPush", scope: !2, file: !2, line: 144, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1710 = !DISubprogram(name: "BtlSkill_GetFrames", scope: !2, file: !2, line: 148, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1711 = !DISubprogram(name: "BtlSkill_GetDamage", scope: !2, file: !2, line: 146, type: !1018, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1712 = distinct !DISubprogram(name: "BtlColl_ApplyRushHit", scope: !2, file: !2, line: 845, type: !1713, scopeLine: 845, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1715, keyInstructions: true)
!1713 = !DISubroutineType(types: !1714)
!1714 = !{null, !52, !52, !551, !13, !85, !13, !595}
!1715 = !{!1716, !1717, !1718, !1719, !1720, !1721, !1722, !1723, !1724, !1725, !1726, !1727, !1728, !1729, !1731, !1732, !1733, !1734, !1738, !1739, !1740, !1742, !1743}
!1716 = !DILocalVariable(name: "chr", arg: 1, scope: !1712, file: !2, line: 845, type: !52)
!1717 = !DILocalVariable(name: "atk", arg: 2, scope: !1712, file: !2, line: 845, type: !52)
!1718 = !DILocalVariable(name: "hit", arg: 3, scope: !1712, file: !2, line: 845, type: !551)
!1719 = !DILocalVariable(name: "react", arg: 4, scope: !1712, file: !2, line: 845, type: !13)
!1720 = !DILocalVariable(name: "yaw", arg: 5, scope: !1712, file: !2, line: 845, type: !85)
!1721 = !DILocalVariable(name: "front", arg: 6, scope: !1712, file: !2, line: 845, type: !13)
!1722 = !DILocalVariable(name: "dir", arg: 7, scope: !1712, file: !2, line: 845, type: !595)
!1723 = !DILocalVariable(name: "r", scope: !1712, file: !2, line: 846, type: !1272)
!1724 = !DILocalVariable(name: "slot", scope: !1712, file: !2, line: 847, type: !13)
!1725 = !DILocalVariable(name: "alt", scope: !1712, file: !2, line: 848, type: !13)
!1726 = !DILocalVariable(name: "fl", scope: !1712, file: !2, line: 849, type: !13)
!1727 = !DILocalVariable(name: "dmg", scope: !1712, file: !2, line: 850, type: !13)
!1728 = !DILocalVariable(name: "n", scope: !1712, file: !2, line: 851, type: !13)
!1729 = !DILocalVariable(name: "__r2l54", scope: !1730, file: !2, line: 868, type: !71)
!1730 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 868, column: 6)
!1731 = !DILocalVariable(name: "__r2l55", scope: !1730, file: !2, line: 868, type: !13)
!1732 = !DILocalVariable(name: "__r2l56", scope: !1730, file: !2, line: 868, type: !13)
!1733 = !DILocalVariable(name: "__r2l57", scope: !1730, file: !2, line: 868, type: !13)
!1734 = !DILocalVariable(name: "__r2l58", scope: !1735, file: !2, line: 871, type: !85)
!1735 = distinct !DILexicalBlock(scope: !1736, file: !2, line: 871, column: 10)
!1736 = distinct !DILexicalBlock(scope: !1737, file: !2, line: 870, column: 14)
!1737 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 870, column: 9)
!1738 = !DILocalVariable(name: "__r2l59", scope: !1735, file: !2, line: 871, type: !595)
!1739 = !DILocalVariable(name: "__r2l60", scope: !1735, file: !2, line: 871, type: !52)
!1740 = !DILocalVariable(name: "__r2l61", scope: !1741, file: !2, line: 874, type: !13)
!1741 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 874, column: 6)
!1742 = !DILocalVariable(name: "__r2l62", scope: !1741, file: !2, line: 874, type: !551)
!1743 = !DILocalVariable(name: "__r2l63", scope: !1741, file: !2, line: 874, type: !52)
!1744 = !DILocation(line: 0, scope: !1712)
!1745 = !DILocation(line: 846, column: 45, scope: !1712, atomGroup: 1, atomRank: 3)
!1746 = !DILocation(line: 846, column: 39, scope: !1712, atomGroup: 1, atomRank: 2)
!1747 = !DILocation(line: 847, column: 21, scope: !1712)
!1748 = !DILocation(line: 847, column: 28, scope: !1712)
!1749 = !DILocation(line: 847, column: 28, scope: !1712, atomGroup: 2, atomRank: 2)
!1750 = !DILocation(line: 853, column: 11, scope: !1712, atomGroup: 3, atomRank: 1)
!1751 = !DILocation(line: 854, column: 8, scope: !1712)
!1752 = !DILocation(line: 854, column: 14, scope: !1712, atomGroup: 4, atomRank: 1)
!1753 = !DILocation(line: 855, column: 8, scope: !1712)
!1754 = !DILocation(line: 855, column: 13, scope: !1712, atomGroup: 5, atomRank: 1)
!1755 = !DILocation(line: 856, column: 17, scope: !1712)
!1756 = !DILocation(line: 856, column: 23, scope: !1712)
!1757 = !DILocation(line: 856, column: 29, scope: !1712, atomGroup: 6, atomRank: 2)
!1758 = !DILocation(line: 857, column: 5, scope: !1712)
!1759 = !DILocation(line: 858, column: 9, scope: !1760, atomGroup: 7, atomRank: 2)
!1760 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 858, column: 9)
!1761 = !DILocation(line: 858, column: 9, scope: !1760, atomGroup: 7, atomRank: 1)
!1762 = !DILocation(line: 862, column: 52, scope: !1763)
!1763 = distinct !DILexicalBlock(scope: !1760, file: !2, line: 861, column: 12)
!1764 = !DILocation(line: 862, column: 30, scope: !1763, atomGroup: 10, atomRank: 2)
!1765 = !DILocation(line: 0, scope: !1760)
!1766 = !DILocation(line: 865, column: 8, scope: !1712)
!1767 = !DILocation(line: 865, column: 15, scope: !1712, atomGroup: 12, atomRank: 1)
!1768 = !DILocation(line: 866, column: 8, scope: !1712)
!1769 = !DILocation(line: 866, column: 13, scope: !1712, atomGroup: 13, atomRank: 1)
!1770 = !DILocation(line: 868, column: 31, scope: !1730, atomGroup: 15, atomRank: 2)
!1771 = !DILocation(line: 868, column: 31, scope: !1730, atomGroup: 15, atomRank: 1)
!1772 = !DILocation(line: 868, column: 37, scope: !1730)
!1773 = !DILocation(line: 0, scope: !1730)
!1774 = !DILocation(line: 868, column: 135, scope: !1730, atomGroup: 17, atomRank: 2)
!1775 = !DILocation(line: 868, column: 170, scope: !1730, atomGroup: 18, atomRank: 2)
!1776 = !DILocation(line: 868, column: 177, scope: !1730)
!1777 = !DILocation(line: 871, column: 35, scope: !1735, atomGroup: 20, atomRank: 2)
!1778 = !DILocation(line: 0, scope: !1735)
!1779 = !DILocation(line: 871, column: 123, scope: !1735)
!1780 = !DILocation(line: 872, column: 5, scope: !1736)
!1781 = !DILocation(line: 868, column: 135, scope: !1730, atomGroup: 99, atomRank: 2)
!1782 = !DILocation(line: 868, column: 170, scope: !1730, atomGroup: 100, atomRank: 2)
!1783 = !DILocation(line: 870, column: 9, scope: !1737, atomGroup: 19, atomRank: 1)
!1784 = !DILocation(line: 873, column: 5, scope: !1712)
!1785 = !DILocation(line: 874, column: 31, scope: !1741, atomGroup: 23, atomRank: 2)
!1786 = !DILocation(line: 0, scope: !1741)
!1787 = !DILocation(line: 874, column: 128, scope: !1741)
!1788 = !DILocation(line: 876, column: 11, scope: !1712, atomGroup: 27, atomRank: 2)
!1789 = !DILocation(line: 877, column: 5, scope: !1712, atomGroup: 28, atomRank: 1)
!1790 = !DILocation(line: 888, column: 46, scope: !1712)
!1791 = !DILocation(line: 888, column: 5, scope: !1712)
!1792 = !DILocation(line: 890, column: 84, scope: !1793)
!1793 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 890, column: 5)
!1794 = !DILocation(line: 890, column: 94, scope: !1793)
!1795 = !DILocation(line: 890, column: 104, scope: !1793)
!1796 = !DILocation(line: 890, column: 55, scope: !1793)
!1797 = !DILocation(line: 892, column: 36, scope: !1712)
!1798 = !DILocation(line: 892, column: 5, scope: !1712)
!1799 = !DILocation(line: 893, column: 5, scope: !1712)
!1800 = !DILocation(line: 894, column: 5, scope: !1712)
!1801 = !DILocation(line: 895, column: 5, scope: !1712)
!1802 = !DILocation(line: 896, column: 9, scope: !1803)
!1803 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 896, column: 9)
!1804 = !DILocation(line: 896, column: 37, scope: !1803, atomGroup: 35, atomRank: 2)
!1805 = !DILocation(line: 896, column: 37, scope: !1803, atomGroup: 35, atomRank: 1)
!1806 = !DILocation(line: 897, column: 9, scope: !1807)
!1807 = distinct !DILexicalBlock(scope: !1803, file: !2, line: 896, column: 43)
!1808 = !DILocation(line: 898, column: 5, scope: !1807)
!1809 = !DILocation(line: 899, column: 9, scope: !1810)
!1810 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 899, column: 9)
!1811 = !DILocation(line: 899, column: 37, scope: !1810, atomGroup: 36, atomRank: 2)
!1812 = !DILocation(line: 899, column: 37, scope: !1810, atomGroup: 36, atomRank: 1)
!1813 = !DILocation(line: 900, column: 13, scope: !1814, atomGroup: 37, atomRank: 2)
!1814 = distinct !DILexicalBlock(scope: !1810, file: !2, line: 899, column: 43)
!1815 = !DILocation(line: 901, column: 15, scope: !1816, atomGroup: 38, atomRank: 2)
!1816 = distinct !DILexicalBlock(scope: !1814, file: !2, line: 901, column: 13)
!1817 = !DILocation(line: 901, column: 15, scope: !1816, atomGroup: 38, atomRank: 1)
!1818 = !DILocation(line: 902, column: 17, scope: !1819)
!1819 = distinct !DILexicalBlock(scope: !1820, file: !2, line: 902, column: 17)
!1820 = distinct !DILexicalBlock(scope: !1816, file: !2, line: 901, column: 20)
!1821 = !DILocation(line: 902, column: 17, scope: !1819, atomGroup: 39, atomRank: 2)
!1822 = !DILocation(line: 902, column: 17, scope: !1819, atomGroup: 39, atomRank: 1)
!1823 = !DILocation(line: 903, column: 17, scope: !1824)
!1824 = distinct !DILexicalBlock(scope: !1819, file: !2, line: 902, column: 50)
!1825 = !DILocation(line: 904, column: 13, scope: !1824)
!1826 = !DILocation(line: 907, column: 10, scope: !1712)
!1827 = !DILocation(line: 907, column: 18, scope: !1712, atomGroup: 40, atomRank: 1)
!1828 = !DILocation(line: 908, column: 5, scope: !1712, atomGroup: 41, atomRank: 1)
!1829 = !DILocation(line: 911, column: 9, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 908, column: 19)
!1831 = !DILocation(line: 917, column: 14, scope: !1832, atomGroup: 44, atomRank: 1)
!1832 = distinct !DILexicalBlock(scope: !1712, file: !2, line: 917, column: 9)
!1833 = !DILocation(line: 914, column: 9, scope: !1830)
!1834 = !DILocation(line: 918, column: 14, scope: !1835)
!1835 = distinct !DILexicalBlock(scope: !1836, file: !2, line: 918, column: 13)
!1836 = distinct !DILexicalBlock(scope: !1832, file: !2, line: 917, column: 20)
!1837 = !DILocation(line: 918, column: 14, scope: !1835, atomGroup: 45, atomRank: 2)
!1838 = !DILocation(line: 918, column: 42, scope: !1835, atomGroup: 45, atomRank: 1)
!1839 = !DILocation(line: 919, column: 13, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1835, file: !2, line: 918, column: 60)
!1841 = !DILocation(line: 920, column: 9, scope: !1840)
!1842 = !DILocation(line: 922, column: 14, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1844, file: !2, line: 922, column: 13)
!1844 = distinct !DILexicalBlock(scope: !1832, file: !2, line: 921, column: 12)
!1845 = !DILocation(line: 922, column: 14, scope: !1843, atomGroup: 47, atomRank: 2)
!1846 = !DILocation(line: 922, column: 13, scope: !1843, atomGroup: 47, atomRank: 1)
!1847 = !DILocation(line: 923, column: 13, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1843, file: !2, line: 922, column: 43)
!1849 = !DILocation(line: 924, column: 9, scope: !1848)
!1850 = !DILocation(line: 926, column: 1, scope: !1712, atomGroup: 48, atomRank: 1)
!1851 = !DISubprogram(name: "BtlSuper_GetPush", scope: !2, file: !2, line: 124, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1852 = !DISubprogram(name: "Port_StoryAttackContact", scope: !2, file: !2, line: 890, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1853 = !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !2, file: !2, line: 45, type: !1854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1854 = !DISubroutineType(types: !1855)
!1855 = !{null, !595, !85, !85, !85, !85}
!1856 = !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !2, file: !2, line: 46, type: !1854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1857 = !DISubprogram(name: "BtlChar_AddStageTimer", scope: !2, file: !2, line: 36, type: !1858, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1858 = !DISubroutineType(types: !1859)
!1859 = !{null, !85}
!1860 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !2, file: !2, line: 42, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1861 = distinct !DISubprogram(name: "BtlColl_ApplyRushNoFlinch", scope: !2, file: !2, line: 929, type: !1862, scopeLine: 929, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1864, keyInstructions: true)
!1862 = !DISubroutineType(types: !1863)
!1863 = !{null, !52, !52, !551, !85, !13}
!1864 = !{!1865, !1866, !1867, !1868, !1869, !1870, !1871, !1872, !1873, !1874, !1875, !1876, !1878, !1879}
!1865 = !DILocalVariable(name: "chr", arg: 1, scope: !1861, file: !2, line: 929, type: !52)
!1866 = !DILocalVariable(name: "atk", arg: 2, scope: !1861, file: !2, line: 929, type: !52)
!1867 = !DILocalVariable(name: "hit", arg: 3, scope: !1861, file: !2, line: 929, type: !551)
!1868 = !DILocalVariable(name: "yaw", arg: 4, scope: !1861, file: !2, line: 929, type: !85)
!1869 = !DILocalVariable(name: "front", arg: 5, scope: !1861, file: !2, line: 929, type: !13)
!1870 = !DILocalVariable(name: "fl", scope: !1861, file: !2, line: 930, type: !13)
!1871 = !DILocalVariable(name: "r", scope: !1861, file: !2, line: 931, type: !1272)
!1872 = !DILocalVariable(name: "slot", scope: !1861, file: !2, line: 932, type: !13)
!1873 = !DILocalVariable(name: "alt", scope: !1861, file: !2, line: 933, type: !13)
!1874 = !DILocalVariable(name: "dmg", scope: !1861, file: !2, line: 934, type: !13)
!1875 = !DILocalVariable(name: "n", scope: !1861, file: !2, line: 935, type: !13)
!1876 = !DILocalVariable(name: "__r2l64", scope: !1877, file: !2, line: 942, type: !13)
!1877 = distinct !DILexicalBlock(scope: !1861, file: !2, line: 942, column: 6)
!1878 = !DILocalVariable(name: "__r2l65", scope: !1877, file: !2, line: 942, type: !551)
!1879 = !DILocalVariable(name: "__r2l66", scope: !1877, file: !2, line: 942, type: !52)
!1880 = !DILocation(line: 0, scope: !1861)
!1881 = !DILocation(line: 931, column: 45, scope: !1861, atomGroup: 2, atomRank: 3)
!1882 = !DILocation(line: 931, column: 39, scope: !1861, atomGroup: 2, atomRank: 2)
!1883 = !DILocation(line: 932, column: 21, scope: !1861)
!1884 = !DILocation(line: 932, column: 28, scope: !1861)
!1885 = !DILocation(line: 932, column: 28, scope: !1861, atomGroup: 3, atomRank: 2)
!1886 = !DILocation(line: 937, column: 8, scope: !1861)
!1887 = !DILocation(line: 937, column: 13, scope: !1861, atomGroup: 4, atomRank: 1)
!1888 = !DILocation(line: 938, column: 8, scope: !1861)
!1889 = !DILocation(line: 938, column: 15, scope: !1861, atomGroup: 5, atomRank: 1)
!1890 = !DILocation(line: 939, column: 11, scope: !1861, atomGroup: 6, atomRank: 1)
!1891 = !DILocation(line: 940, column: 17, scope: !1861)
!1892 = !DILocation(line: 940, column: 23, scope: !1861)
!1893 = !DILocation(line: 940, column: 29, scope: !1861, atomGroup: 7, atomRank: 2)
!1894 = !DILocation(line: 941, column: 5, scope: !1861)
!1895 = !DILocation(line: 942, column: 31, scope: !1877, atomGroup: 8, atomRank: 2)
!1896 = !DILocation(line: 0, scope: !1877)
!1897 = !DILocation(line: 942, column: 128, scope: !1877)
!1898 = !DILocation(line: 943, column: 11, scope: !1861, atomGroup: 11, atomRank: 2)
!1899 = !DILocation(line: 944, column: 5, scope: !1861, atomGroup: 12, atomRank: 1)
!1900 = !DILocation(line: 955, column: 46, scope: !1861)
!1901 = !DILocation(line: 955, column: 5, scope: !1861)
!1902 = !DILocation(line: 957, column: 84, scope: !1903)
!1903 = distinct !DILexicalBlock(scope: !1861, file: !2, line: 957, column: 5)
!1904 = !DILocation(line: 957, column: 94, scope: !1903)
!1905 = !DILocation(line: 957, column: 104, scope: !1903)
!1906 = !DILocation(line: 957, column: 55, scope: !1903)
!1907 = !DILocation(line: 959, column: 9, scope: !1861, atomGroup: 19, atomRank: 2)
!1908 = !DILocation(line: 960, column: 11, scope: !1909, atomGroup: 20, atomRank: 2)
!1909 = distinct !DILexicalBlock(scope: !1861, file: !2, line: 960, column: 9)
!1910 = !DILocation(line: 960, column: 11, scope: !1909, atomGroup: 20, atomRank: 1)
!1911 = !DILocation(line: 961, column: 13, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !1913, file: !2, line: 961, column: 13)
!1913 = distinct !DILexicalBlock(scope: !1909, file: !2, line: 960, column: 16)
!1914 = !DILocation(line: 961, column: 13, scope: !1912, atomGroup: 21, atomRank: 2)
!1915 = !DILocation(line: 961, column: 13, scope: !1912, atomGroup: 21, atomRank: 1)
!1916 = !DILocation(line: 962, column: 13, scope: !1917)
!1917 = distinct !DILexicalBlock(scope: !1912, file: !2, line: 961, column: 46)
!1918 = !DILocation(line: 963, column: 9, scope: !1917)
!1919 = !DILocation(line: 965, column: 36, scope: !1861)
!1920 = !DILocation(line: 965, column: 5, scope: !1861)
!1921 = !DILocation(line: 966, column: 5, scope: !1861)
!1922 = !DILocation(line: 967, column: 1, scope: !1861, atomGroup: 22, atomRank: 1)
!1923 = distinct !DISubprogram(name: "BtlColl_StartRushCatch", scope: !2, file: !2, line: 970, type: !1924, scopeLine: 970, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1926, keyInstructions: true)
!1924 = !DISubroutineType(types: !1925)
!1925 = !{!13, !52, !52, !551, !13, !85}
!1926 = !{!1927, !1928, !1929, !1930, !1931, !1932, !1933, !1934, !1935, !1936, !1937, !1939}
!1927 = !DILocalVariable(name: "chr", arg: 1, scope: !1923, file: !2, line: 970, type: !52)
!1928 = !DILocalVariable(name: "atk", arg: 2, scope: !1923, file: !2, line: 970, type: !52)
!1929 = !DILocalVariable(name: "hit", arg: 3, scope: !1923, file: !2, line: 970, type: !551)
!1930 = !DILocalVariable(name: "react", arg: 4, scope: !1923, file: !2, line: 970, type: !13)
!1931 = !DILocalVariable(name: "yaw", arg: 5, scope: !1923, file: !2, line: 970, type: !85)
!1932 = !DILocalVariable(name: "r", scope: !1923, file: !2, line: 971, type: !1272)
!1933 = !DILocalVariable(name: "slot", scope: !1923, file: !2, line: 972, type: !13)
!1934 = !DILocalVariable(name: "back", scope: !1923, file: !2, line: 973, type: !13)
!1935 = !DILocalVariable(name: "tf", scope: !1923, file: !2, line: 974, type: !203)
!1936 = !DILocalVariable(name: "alt", scope: !1923, file: !2, line: 975, type: !13)
!1937 = !DILocalVariable(name: "__r2l67", scope: !1938, file: !2, line: 1069, type: !13)
!1938 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1069, column: 6)
!1939 = !DILocalVariable(name: "__r2l68", scope: !1938, file: !2, line: 1069, type: !551)
!1940 = !DILocation(line: 0, scope: !1923)
!1941 = !DILocation(line: 971, column: 45, scope: !1923, atomGroup: 1, atomRank: 3)
!1942 = !DILocation(line: 971, column: 39, scope: !1923, atomGroup: 1, atomRank: 2)
!1943 = !DILocation(line: 972, column: 21, scope: !1923)
!1944 = !DILocation(line: 972, column: 28, scope: !1923)
!1945 = !DILocation(line: 972, column: 28, scope: !1923, atomGroup: 2, atomRank: 2)
!1946 = !DILocation(line: 977, column: 14, scope: !1947)
!1947 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 977, column: 9)
!1948 = !DILocation(line: 977, column: 20, scope: !1947)
!1949 = !DILocation(line: 977, column: 23, scope: !1947, atomGroup: 3, atomRank: 2)
!1950 = !DILocation(line: 977, column: 23, scope: !1947, atomGroup: 3, atomRank: 1)
!1951 = !DILocation(line: 980, column: 9, scope: !1952)
!1952 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 980, column: 9)
!1953 = !DILocation(line: 980, column: 9, scope: !1952, atomGroup: 5, atomRank: 2)
!1954 = !DILocation(line: 980, column: 9, scope: !1952, atomGroup: 5, atomRank: 1)
!1955 = !DILocation(line: 983, column: 9, scope: !1956)
!1956 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 983, column: 9)
!1957 = !DILocation(line: 983, column: 9, scope: !1956, atomGroup: 7, atomRank: 2)
!1958 = !DILocation(line: 983, column: 9, scope: !1956, atomGroup: 7, atomRank: 1)
!1959 = !DILocation(line: 986, column: 10, scope: !1960)
!1960 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 986, column: 9)
!1961 = !DILocation(line: 986, column: 10, scope: !1960, atomGroup: 9, atomRank: 2)
!1962 = !DILocation(line: 986, column: 9, scope: !1960, atomGroup: 9, atomRank: 1)
!1963 = !DILocation(line: 992, column: 67, scope: !1964)
!1964 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 990, column: 5)
!1965 = !DILocation(line: 992, column: 96, scope: !1964)
!1966 = !DILocation(line: 992, column: 9, scope: !1964)
!1967 = !DILocation(line: 995, column: 17, scope: !1923)
!1968 = !DILocation(line: 995, column: 23, scope: !1923)
!1969 = !DILocation(line: 995, column: 29, scope: !1923, atomGroup: 11, atomRank: 2)
!1970 = !DILocation(line: 996, column: 11, scope: !1923, atomGroup: 12, atomRank: 1)
!1971 = !DILocation(line: 997, column: 8, scope: !1923)
!1972 = !DILocation(line: 997, column: 14, scope: !1923, atomGroup: 13, atomRank: 1)
!1973 = !DILocation(line: 998, column: 16, scope: !1923)
!1974 = !DILocation(line: 998, column: 24, scope: !1923, atomGroup: 14, atomRank: 1)
!1975 = !DILocation(line: 999, column: 16, scope: !1923)
!1976 = !DILocation(line: 999, column: 22, scope: !1923, atomGroup: 15, atomRank: 1)
!1977 = !DILocation(line: 1000, column: 21, scope: !1923, atomGroup: 16, atomRank: 2)
!1978 = !DILocation(line: 1000, column: 10, scope: !1923)
!1979 = !DILocation(line: 1000, column: 19, scope: !1923, atomGroup: 16, atomRank: 1)
!1980 = !DILocation(line: 1001, column: 29, scope: !1923, atomGroup: 17, atomRank: 2)
!1981 = !DILocation(line: 1001, column: 14, scope: !1923)
!1982 = !DILocation(line: 1001, column: 22, scope: !1923, atomGroup: 17, atomRank: 1)
!1983 = !DILocation(line: 1002, column: 29, scope: !1923, atomGroup: 18, atomRank: 2)
!1984 = !DILocation(line: 1002, column: 14, scope: !1923)
!1985 = !DILocation(line: 1002, column: 22, scope: !1923, atomGroup: 18, atomRank: 1)
!1986 = !DILocation(line: 1003, column: 14, scope: !1923)
!1987 = !DILocation(line: 1003, column: 19, scope: !1923, atomGroup: 19, atomRank: 1)
!1988 = !DILocation(line: 1004, column: 22, scope: !1923, atomGroup: 20, atomRank: 2)
!1989 = !DILocation(line: 1004, column: 14, scope: !1923)
!1990 = !DILocation(line: 1004, column: 20, scope: !1923, atomGroup: 20, atomRank: 1)
!1991 = !DILocation(line: 1005, column: 10, scope: !1923, atomGroup: 21, atomRank: 2)
!1992 = !DILocation(line: 1007, column: 12, scope: !1993, atomGroup: 23, atomRank: 1)
!1993 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1007, column: 9)
!1994 = !DILocation(line: 1010, column: 12, scope: !1995)
!1995 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1010, column: 9)
!1996 = !DILocation(line: 1010, column: 12, scope: !1995, atomGroup: 25, atomRank: 2)
!1997 = !DILocation(line: 0, scope: !1995)
!1998 = !DILocation(line: 1010, column: 12, scope: !1995, atomGroup: 25, atomRank: 1)
!1999 = !DILocation(line: 1011, column: 24, scope: !2000, atomGroup: 26, atomRank: 1)
!2000 = distinct !DILexicalBlock(scope: !1995, file: !2, line: 1010, column: 24)
!2001 = !DILocation(line: 1012, column: 26, scope: !2000, atomGroup: 27, atomRank: 2)
!2002 = !DILocation(line: 1012, column: 18, scope: !2000)
!2003 = !DILocation(line: 1012, column: 24, scope: !2000, atomGroup: 27, atomRank: 1)
!2004 = !DILocation(line: 1013, column: 26, scope: !2000, atomGroup: 28, atomRank: 2)
!2005 = !DILocation(line: 1014, column: 5, scope: !2000)
!2006 = !DILocation(line: 1015, column: 24, scope: !2007, atomGroup: 29, atomRank: 1)
!2007 = distinct !DILexicalBlock(scope: !1995, file: !2, line: 1014, column: 12)
!2008 = !DILocation(line: 1016, column: 18, scope: !2007)
!2009 = !DILocation(line: 1016, column: 24, scope: !2007, atomGroup: 30, atomRank: 1)
!2010 = !DILocation(line: 1019, column: 12, scope: !2011, atomGroup: 32, atomRank: 1)
!2011 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1019, column: 9)
!2012 = !DILocation(line: 0, scope: !2011)
!2013 = !DILocation(line: 1024, column: 12, scope: !2014, atomGroup: 35, atomRank: 1)
!2014 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1024, column: 9)
!2015 = !DILocation(line: 0, scope: !2014)
!2016 = !DILocation(line: 1029, column: 14, scope: !1923)
!2017 = !DILocation(line: 1030, column: 15, scope: !2018, atomGroup: 39, atomRank: 2)
!2018 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1030, column: 9)
!2019 = !DILocation(line: 1030, column: 15, scope: !2018, atomGroup: 39, atomRank: 1)
!2020 = !DILocation(line: 1033, column: 14, scope: !1923)
!2021 = !DILocation(line: 1034, column: 12, scope: !2022, atomGroup: 42, atomRank: 1)
!2022 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1034, column: 9)
!2023 = !DILocation(line: 1037, column: 14, scope: !1923)
!2024 = !DILocation(line: 1037, column: 20, scope: !1923, atomGroup: 44, atomRank: 1)
!2025 = !DILocation(line: 1038, column: 26, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !1923, file: !2, line: 1038, column: 9)
!2027 = !DILocation(line: 1038, column: 9, scope: !2026)
!2028 = !DILocation(line: 1038, column: 46, scope: !2026)
!2029 = !DILocation(line: 1038, column: 46, scope: !2026, atomGroup: 45, atomRank: 2)
!2030 = !DILocation(line: 1038, column: 46, scope: !2026, atomGroup: 45, atomRank: 1)
!2031 = !DILocation(line: 1039, column: 24, scope: !2032, atomGroup: 46, atomRank: 1)
!2032 = distinct !DILexicalBlock(scope: !2026, file: !2, line: 1038, column: 55)
!2033 = !DILocation(line: 1040, column: 5, scope: !2032)
!2034 = !DILocation(line: 1041, column: 14, scope: !1923)
!2035 = !DILocation(line: 1041, column: 20, scope: !1923, atomGroup: 47, atomRank: 1)
!2036 = !DILocation(line: 1042, column: 14, scope: !1923)
!2037 = !DILocation(line: 1042, column: 20, scope: !1923, atomGroup: 48, atomRank: 1)
!2038 = !DILocation(line: 1043, column: 14, scope: !1923)
!2039 = !DILocation(line: 1043, column: 20, scope: !1923, atomGroup: 49, atomRank: 1)
!2040 = !DILocation(line: 1044, column: 14, scope: !1923)
!2041 = !DILocation(line: 1044, column: 20, scope: !1923, atomGroup: 50, atomRank: 1)
!2042 = !DILocation(line: 1045, column: 14, scope: !1923)
!2043 = !DILocation(line: 1045, column: 20, scope: !1923, atomGroup: 51, atomRank: 1)
!2044 = !DILocation(line: 1046, column: 14, scope: !1923)
!2045 = !DILocation(line: 1046, column: 20, scope: !1923, atomGroup: 52, atomRank: 1)
!2046 = !DILocation(line: 1047, column: 5, scope: !1923)
!2047 = !DILocation(line: 1048, column: 30, scope: !1923, atomGroup: 53, atomRank: 2)
!2048 = !DILocation(line: 1048, column: 10, scope: !1923)
!2049 = !DILocation(line: 1048, column: 19, scope: !1923, atomGroup: 53, atomRank: 1)
!2050 = !DILocation(line: 1049, column: 33, scope: !1923, atomGroup: 54, atomRank: 2)
!2051 = !DILocation(line: 1049, column: 14, scope: !1923)
!2052 = !DILocation(line: 1049, column: 22, scope: !1923, atomGroup: 54, atomRank: 1)
!2053 = !DILocation(line: 1050, column: 33, scope: !1923, atomGroup: 55, atomRank: 2)
!2054 = !DILocation(line: 1050, column: 14, scope: !1923)
!2055 = !DILocation(line: 1050, column: 22, scope: !1923, atomGroup: 55, atomRank: 1)
!2056 = !DILocation(line: 1051, column: 30, scope: !1923, atomGroup: 56, atomRank: 2)
!2057 = !DILocation(line: 1051, column: 14, scope: !1923)
!2058 = !DILocation(line: 1051, column: 19, scope: !1923, atomGroup: 56, atomRank: 1)
!2059 = !DILocation(line: 1052, column: 31, scope: !1923, atomGroup: 57, atomRank: 2)
!2060 = !DILocation(line: 1052, column: 14, scope: !1923)
!2061 = !DILocation(line: 1052, column: 20, scope: !1923, atomGroup: 57, atomRank: 1)
!2062 = !DILocation(line: 1053, column: 31, scope: !1923)
!2063 = !DILocation(line: 1053, column: 31, scope: !1923, atomGroup: 58, atomRank: 2)
!2064 = !DILocation(line: 1053, column: 14, scope: !1923)
!2065 = !DILocation(line: 1053, column: 20, scope: !1923, atomGroup: 58, atomRank: 1)
!2066 = !DILocation(line: 1054, column: 31, scope: !1923, atomGroup: 59, atomRank: 2)
!2067 = !DILocation(line: 1054, column: 14, scope: !1923)
!2068 = !DILocation(line: 1054, column: 20, scope: !1923, atomGroup: 59, atomRank: 1)
!2069 = !DILocation(line: 1055, column: 31, scope: !1923, atomGroup: 60, atomRank: 2)
!2070 = !DILocation(line: 1055, column: 14, scope: !1923)
!2071 = !DILocation(line: 1055, column: 20, scope: !1923, atomGroup: 60, atomRank: 1)
!2072 = !DILocation(line: 1056, column: 31, scope: !1923)
!2073 = !DILocation(line: 1056, column: 31, scope: !1923, atomGroup: 61, atomRank: 2)
!2074 = !DILocation(line: 1056, column: 14, scope: !1923)
!2075 = !DILocation(line: 1056, column: 20, scope: !1923, atomGroup: 61, atomRank: 1)
!2076 = !DILocation(line: 1057, column: 31, scope: !1923, atomGroup: 62, atomRank: 2)
!2077 = !DILocation(line: 1057, column: 14, scope: !1923)
!2078 = !DILocation(line: 1057, column: 20, scope: !1923, atomGroup: 62, atomRank: 1)
!2079 = !DILocation(line: 1058, column: 16, scope: !1923)
!2080 = !DILocation(line: 1058, column: 23, scope: !1923, atomGroup: 63, atomRank: 1)
!2081 = !DILocation(line: 1059, column: 16, scope: !1923)
!2082 = !DILocation(line: 1059, column: 21, scope: !1923, atomGroup: 64, atomRank: 1)
!2083 = !DILocation(line: 1060, column: 31, scope: !1923, atomGroup: 65, atomRank: 2)
!2084 = !DILocation(line: 1060, column: 14, scope: !1923)
!2085 = !DILocation(line: 1060, column: 20, scope: !1923, atomGroup: 65, atomRank: 1)
!2086 = !DILocation(line: 1061, column: 31, scope: !1923, atomGroup: 66, atomRank: 2)
!2087 = !DILocation(line: 1061, column: 14, scope: !1923)
!2088 = !DILocation(line: 1061, column: 20, scope: !1923, atomGroup: 66, atomRank: 1)
!2089 = !DILocation(line: 1062, column: 31, scope: !1923, atomGroup: 67, atomRank: 2)
!2090 = !DILocation(line: 1062, column: 14, scope: !1923)
!2091 = !DILocation(line: 1062, column: 20, scope: !1923, atomGroup: 67, atomRank: 1)
!2092 = !DILocation(line: 1063, column: 31, scope: !1923, atomGroup: 68, atomRank: 2)
!2093 = !DILocation(line: 1063, column: 14, scope: !1923)
!2094 = !DILocation(line: 1063, column: 20, scope: !1923, atomGroup: 68, atomRank: 1)
!2095 = !DILocation(line: 1064, column: 31, scope: !1923, atomGroup: 69, atomRank: 2)
!2096 = !DILocation(line: 1064, column: 14, scope: !1923)
!2097 = !DILocation(line: 1064, column: 20, scope: !1923, atomGroup: 69, atomRank: 1)
!2098 = !DILocation(line: 1065, column: 31, scope: !1923, atomGroup: 70, atomRank: 2)
!2099 = !DILocation(line: 1065, column: 14, scope: !1923)
!2100 = !DILocation(line: 1065, column: 20, scope: !1923, atomGroup: 70, atomRank: 1)
!2101 = !DILocation(line: 1066, column: 31, scope: !1923, atomGroup: 71, atomRank: 2)
!2102 = !DILocation(line: 1066, column: 14, scope: !1923)
!2103 = !DILocation(line: 1066, column: 20, scope: !1923, atomGroup: 71, atomRank: 1)
!2104 = !DILocation(line: 1067, column: 31, scope: !1923, atomGroup: 72, atomRank: 2)
!2105 = !DILocation(line: 1067, column: 14, scope: !1923)
!2106 = !DILocation(line: 1067, column: 20, scope: !1923, atomGroup: 72, atomRank: 1)
!2107 = !DILocation(line: 1068, column: 31, scope: !1923, atomGroup: 73, atomRank: 2)
!2108 = !DILocation(line: 1068, column: 14, scope: !1923)
!2109 = !DILocation(line: 1068, column: 20, scope: !1923, atomGroup: 73, atomRank: 1)
!2110 = !DILocation(line: 1069, column: 31, scope: !1938, atomGroup: 74, atomRank: 2)
!2111 = !DILocation(line: 0, scope: !1938)
!2112 = !DILocation(line: 1069, column: 99, scope: !1938)
!2113 = !DILocation(line: 1070, column: 5, scope: !1923, atomGroup: 76, atomRank: 1)
!2114 = !DILocation(line: 1071, column: 1, scope: !1923, atomGroup: 77, atomRank: 1)
!2115 = !DISubprogram(name: "Port_Dbg3", scope: !2, file: !2, line: 991, type: !2116, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2116 = !DISubroutineType(types: !2117)
!2117 = !{null, !2118, !15, !15, !15, !15}
!2118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2119, size: 64)
!2119 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!2120 = distinct !DISubprogram(name: "Port_Case07ConsumeRelease", scope: !2, file: !2, line: 1077, type: !472, scopeLine: 1077, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2121, keyInstructions: true)
!2121 = !{!2122, !2123}
!2122 = !DILocalVariable(name: "actor", arg: 1, scope: !2120, file: !2, line: 1077, type: !15)
!2123 = !DILocalVariable(name: "object", arg: 2, scope: !2120, file: !2, line: 1077, type: !15)
!2124 = !DILocation(line: 0, scope: !2120)
!2125 = !DILocation(line: 1078, column: 25, scope: !2126, atomGroup: 1, atomRank: 2)
!2126 = distinct !DILexicalBlock(scope: !2120, file: !2, line: 1078, column: 9)
!2127 = !DILocation(line: 1078, column: 31, scope: !2126, atomGroup: 1, atomRank: 1)
!2128 = !DILocation(line: 1078, column: 34, scope: !2126)
!2129 = !DILocation(line: 1078, column: 66, scope: !2126)
!2130 = !DILocation(line: 1078, column: 56, scope: !2126, atomGroup: 2, atomRank: 2)
!2131 = !DILocation(line: 1078, column: 31, scope: !2126, atomGroup: 2, atomRank: 1)
!2132 = !DILocation(line: 1080, column: 27, scope: !2120, atomGroup: 4, atomRank: 1)
!2133 = !DILocation(line: 1081, column: 5, scope: !2120, atomGroup: 5, atomRank: 1)
!2134 = !DILocation(line: 1082, column: 1, scope: !2120, atomGroup: 6, atomRank: 1)
!2135 = distinct !DISubprogram(name: "Port_PowerArmorProtectsObjectFinish", scope: !2, file: !2, line: 1094, type: !472, scopeLine: 1094, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2136, keyInstructions: true)
!2136 = !{!2137, !2138, !2139, !2140}
!2137 = !DILocalVariable(name: "source_obj", arg: 1, scope: !2135, file: !2, line: 1094, type: !15)
!2138 = !DILocalVariable(name: "target_obj", arg: 2, scope: !2135, file: !2, line: 1094, type: !15)
!2139 = !DILocalVariable(name: "source", scope: !2135, file: !2, line: 1096, type: !605)
!2140 = !DILocalVariable(name: "target", scope: !2135, file: !2, line: 1097, type: !605)
!2141 = !DILocation(line: 0, scope: !2135)
!2142 = !DILocation(line: 1096, column: 42, scope: !2135, atomGroup: 1, atomRank: 3)
!2143 = !DILocation(line: 1096, column: 42, scope: !2135, atomGroup: 1, atomRank: 2)
!2144 = !DILocation(line: 1097, column: 42, scope: !2135, atomGroup: 2, atomRank: 3)
!2145 = !DILocation(line: 1097, column: 42, scope: !2135, atomGroup: 2, atomRank: 2)
!2146 = !DILocation(line: 1098, column: 12, scope: !2135, atomGroup: 4, atomRank: 2)
!2147 = !DILocation(line: 1098, column: 19, scope: !2135, atomGroup: 4, atomRank: 1)
!2148 = !DILocation(line: 1098, column: 70, scope: !2135)
!2149 = !DILocation(line: 1098, column: 84, scope: !2135)
!2150 = !DILocation(line: 1098, column: 32, scope: !2135)
!2151 = !DILocation(line: 1098, column: 29, scope: !2135)
!2152 = !DILocation(line: 1098, column: 29, scope: !2135, atomGroup: 6, atomRank: 2)
!2153 = !DILocation(line: 1098, column: 5, scope: !2135, atomGroup: 6, atomRank: 1)
!2154 = !DISubprogram(name: "BtlChar_FindByObjId", scope: !2, file: !2, line: 27, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2155 = !DISubprogram(name: "Port_PowerArmorProtectsFinish", scope: !2, file: !2, line: 1095, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2156 = distinct !DISubprogram(name: "Port_Case07ExternalFinish", scope: !2, file: !2, line: 1101, type: !472, scopeLine: 1101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2157, keyInstructions: true)
!2157 = !{!2158, !2159, !2160, !2161, !2162}
!2158 = !DILocalVariable(name: "source_obj", arg: 1, scope: !2156, file: !2, line: 1101, type: !15)
!2159 = !DILocalVariable(name: "target_obj", arg: 2, scope: !2156, file: !2, line: 1101, type: !15)
!2160 = !DILocalVariable(name: "source", scope: !2156, file: !2, line: 1105, type: !605)
!2161 = !DILocalVariable(name: "target", scope: !2156, file: !2, line: 1106, type: !605)
!2162 = !DILocalVariable(name: "partner", scope: !2156, file: !2, line: 1111, type: !15)
!2163 = !DILocation(line: 0, scope: !2156)
!2164 = !DILocation(line: 1105, column: 42, scope: !2156, atomGroup: 1, atomRank: 3)
!2165 = !DILocation(line: 1105, column: 42, scope: !2156, atomGroup: 1, atomRank: 2)
!2166 = !DILocation(line: 1106, column: 42, scope: !2156, atomGroup: 2, atomRank: 3)
!2167 = !DILocation(line: 1106, column: 42, scope: !2156, atomGroup: 2, atomRank: 2)
!2168 = !DILocation(line: 1107, column: 10, scope: !2169, atomGroup: 3, atomRank: 2)
!2169 = distinct !DILexicalBlock(scope: !2156, file: !2, line: 1107, column: 9)
!2170 = !DILocation(line: 1107, column: 17, scope: !2169, atomGroup: 3, atomRank: 1)
!2171 = !DILocation(line: 1108, column: 11, scope: !2169)
!2172 = !DILocation(line: 1108, column: 11, scope: !2169, atomGroup: 6, atomRank: 2)
!2173 = !DILocation(line: 1108, column: 56, scope: !2169, atomGroup: 6, atomRank: 1)
!2174 = !DILocalVariable(name: "chr", arg: 1, scope: !2175, file: !2, line: 1084, type: !52)
!2175 = distinct !DISubprogram(name: "case07_interruptible", scope: !2, file: !2, line: 1084, type: !2176, scopeLine: 1084, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2178, keyInstructions: true)
!2176 = !DISubroutineType(types: !2177)
!2177 = !{!15, !52}
!2178 = !{!2174, !2179, !2180}
!2179 = !DILocalVariable(name: "action", scope: !2175, file: !2, line: 1086, type: !15)
!2180 = !DILocalVariable(name: "eligible", scope: !2175, file: !2, line: 1088, type: !15)
!2181 = !DILocation(line: 0, scope: !2175, inlinedAt: !2182)
!2182 = distinct !DILocation(line: 1108, column: 60, scope: !2169)
!2183 = !DILocation(line: 1086, column: 18, scope: !2175, inlinedAt: !2182, atomGroup: 1, atomRank: 2)
!2184 = !DILocation(line: 1088, column: 25, scope: !2175, inlinedAt: !2182)
!2185 = !DILocation(line: 1088, column: 29, scope: !2175, inlinedAt: !2182)
!2186 = !DILocation(line: 1088, column: 41, scope: !2175, inlinedAt: !2182, atomGroup: 3, atomRank: 1)
!2187 = !DILocation(line: 1089, column: 81, scope: !2175, inlinedAt: !2182)
!2188 = !DILocation(line: 1089, column: 46, scope: !2175, inlinedAt: !2182)
!2189 = !DILocation(line: 1089, column: 45, scope: !2175, inlinedAt: !2182)
!2190 = !DILocation(line: 1090, column: 21, scope: !2175, inlinedAt: !2182, atomGroup: 6, atomRank: 1)
!2191 = !DILocation(line: 1091, column: 12, scope: !2175, inlinedAt: !2182)
!2192 = !DILocation(line: 1090, column: 59, scope: !2175, inlinedAt: !2182)
!2193 = !DILocation(line: 1108, column: 90, scope: !2169, atomGroup: 7, atomRank: 1)
!2194 = !DILocation(line: 1108, column: 93, scope: !2169)
!2195 = !DILocation(line: 1108, column: 93, scope: !2169, atomGroup: 8, atomRank: 2)
!2196 = !DILocation(line: 1108, column: 110, scope: !2169, atomGroup: 8, atomRank: 1)
!2197 = !DILocation(line: 1109, column: 9, scope: !2169)
!2198 = !DILocation(line: 1109, column: 9, scope: !2169, atomGroup: 9, atomRank: 2)
!2199 = !DILocation(line: 1109, column: 33, scope: !2169, atomGroup: 9, atomRank: 1)
!2200 = !DILocation(line: 1109, column: 36, scope: !2169)
!2201 = !DILocation(line: 1109, column: 36, scope: !2169, atomGroup: 10, atomRank: 2)
!2202 = !DILocation(line: 1109, column: 55, scope: !2169, atomGroup: 10, atomRank: 1)
!2203 = !DILocation(line: 1109, column: 58, scope: !2169)
!2204 = !DILocation(line: 1109, column: 58, scope: !2169, atomGroup: 11, atomRank: 2)
!2205 = !DILocation(line: 1109, column: 55, scope: !2169, atomGroup: 11, atomRank: 1)
!2206 = !DILocation(line: 1111, column: 48, scope: !2156)
!2207 = !DILocation(line: 1111, column: 19, scope: !2156, atomGroup: 13, atomRank: 2)
!2208 = !DILocation(line: 1112, column: 20, scope: !2156, atomGroup: 15, atomRank: 2)
!2209 = !DILocation(line: 1112, column: 25, scope: !2156, atomGroup: 15, atomRank: 1)
!2210 = !DILocation(line: 1112, column: 36, scope: !2156)
!2211 = !DILocation(line: 1112, column: 41, scope: !2156)
!2212 = !DILocation(line: 1112, column: 25, scope: !2156, atomGroup: 14, atomRank: 2)
!2213 = !DILocation(line: 1113, column: 1, scope: !2156, atomGroup: 16, atomRank: 1)
!2214 = !DISubprogram(name: "Port_Setting", scope: !2, file: !2, line: 1102, type: !2215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2215 = !DISubroutineType(types: !2216)
!2216 = !{!15, !2118, !15}
!2217 = !DISubprogram(name: "Port_NetActive", scope: !2, file: !2, line: 1103, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2218 = !DISubroutineType(types: !2219)
!2219 = !{!15}
!2220 = !DISubprogram(name: "BattleReplay_IsActive", scope: !2, file: !2, line: 1103, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2221 = !DISubprogram(name: "Port_StoryActive", scope: !2, file: !2, line: 1104, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2222 = !DISubprogram(name: "Port_ScenarioActive", scope: !2, file: !2, line: 1104, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2223 = !DISubprogram(name: "Port_SequencePartner", scope: !2, file: !2, line: 1102, type: !2224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2224 = !DISubroutineType(types: !2225)
!2225 = !{!15, !15}
!2226 = distinct !DISubprogram(name: "BtlColl_HitByRush", scope: !2, file: !2, line: 1137, type: !790, scopeLine: 1137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2227, keyInstructions: true)
!2227 = !{!2228, !2229, !2230, !2231, !2232, !2233, !2234, !2235, !2236, !2238, !2241, !2242, !2245, !2246, !2248, !2249, !2250, !2251, !2258, !2259, !2260}
!2228 = !DILocalVariable(name: "chr", arg: 1, scope: !2226, file: !2, line: 1137, type: !52)
!2229 = !DILocalVariable(name: "hit", arg: 2, scope: !2226, file: !2, line: 1137, type: !551)
!2230 = !DILocalVariable(name: "dir", scope: !2226, file: !2, line: 1138, type: !66)
!2231 = !DILocalVariable(name: "yaw", scope: !2226, file: !2, line: 1139, type: !85)
!2232 = !DILocalVariable(name: "front", scope: !2226, file: !2, line: 1140, type: !13)
!2233 = !DILocalVariable(name: "atk", scope: !2226, file: !2, line: 1141, type: !605)
!2234 = !DILocalVariable(name: "slot", scope: !2226, file: !2, line: 1142, type: !13)
!2235 = !DILocalVariable(name: "react", scope: !2226, file: !2, line: 1143, type: !13)
!2236 = !DILocalVariable(name: "external", scope: !2226, file: !2, line: 1146, type: !2237)
!2237 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!2238 = !DILocalVariable(name: "tier", scope: !2239, file: !2, line: 1210, type: !15)
!2239 = distinct !DILexicalBlock(scope: !2240, file: !2, line: 1204, column: 19)
!2240 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1204, column: 9)
!2241 = !DILocalVariable(name: "partner", scope: !2239, file: !2, line: 1211, type: !15)
!2242 = !DILocalVariable(name: "paired", scope: !2243, file: !2, line: 1217, type: !605)
!2243 = distinct !DILexicalBlock(scope: !2244, file: !2, line: 1216, column: 45)
!2244 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1212, column: 13)
!2245 = !DILocalVariable(name: "damage_flags", scope: !2239, file: !2, line: 1227, type: !15)
!2246 = !DILocalVariable(name: "__r2l69", scope: !2247, file: !2, line: 1228, type: !13)
!2247 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1228, column: 10)
!2248 = !DILocalVariable(name: "__r2l70", scope: !2247, file: !2, line: 1228, type: !15)
!2249 = !DILocalVariable(name: "__r2l71", scope: !2247, file: !2, line: 1228, type: !13)
!2250 = !DILocalVariable(name: "__r2l72", scope: !2247, file: !2, line: 1228, type: !52)
!2251 = !DILocalVariable(name: "__r2l73", scope: !2252, file: !2, line: 1239, type: !203)
!2252 = distinct !DILexicalBlock(scope: !2253, file: !2, line: 1239, column: 15)
!2253 = distinct !DILexicalBlock(scope: !2254, file: !2, line: 1239, column: 13)
!2254 = distinct !DILexicalBlock(scope: !2255, file: !2, line: 1238, column: 31)
!2255 = distinct !DILexicalBlock(scope: !2256, file: !2, line: 1238, column: 16)
!2256 = distinct !DILexicalBlock(scope: !2257, file: !2, line: 1234, column: 16)
!2257 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1232, column: 9)
!2258 = !DILocalVariable(name: "__r2l74", scope: !2252, file: !2, line: 1239, type: !13)
!2259 = !DILocalVariable(name: "__r2l75", scope: !2252, file: !2, line: 1239, type: !52)
!2260 = !DILocalVariable(name: "__r2l76", scope: !2252, file: !2, line: 1239, type: !605)
!2261 = distinct !DIAssignID()
!2262 = !DILocation(line: 0, scope: !2226)
!2263 = !DILocation(line: 1138, column: 5, scope: !2226)
!2264 = !DILocation(line: 1146, column: 26, scope: !2226, atomGroup: 1, atomRank: 2)
!2265 = !DILocation(line: 1148, column: 9, scope: !2266)
!2266 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1148, column: 9)
!2267 = !DILocation(line: 1148, column: 9, scope: !2266, atomGroup: 2, atomRank: 2)
!2268 = !DILocation(line: 1150, column: 9, scope: !2266, atomGroup: 2, atomRank: 1)
!2269 = !DILocation(line: 1150, column: 32, scope: !2266)
!2270 = !DILocation(line: 1150, column: 27, scope: !2266, atomGroup: 4, atomRank: 2)
!2271 = !DILocation(line: 1150, column: 38, scope: !2266, atomGroup: 4, atomRank: 1)
!2272 = !DILocation(line: 1150, column: 73, scope: !2266)
!2273 = !DILocation(line: 1150, column: 84, scope: !2266)
!2274 = !DILocation(line: 1150, column: 41, scope: !2266)
!2275 = !DILocation(line: 1150, column: 41, scope: !2266, atomGroup: 5, atomRank: 2)
!2276 = !DILocation(line: 1150, column: 22, scope: !2266, atomGroup: 5, atomRank: 1)
!2277 = !DILocation(line: 1155, column: 14, scope: !2278)
!2278 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1155, column: 9)
!2279 = !DILocation(line: 1155, column: 20, scope: !2278, atomGroup: 7, atomRank: 2)
!2280 = !DILocation(line: 1155, column: 20, scope: !2278, atomGroup: 7, atomRank: 1)
!2281 = !DILocation(line: 1158, column: 11, scope: !2226, atomGroup: 9, atomRank: 2)
!2282 = !DILocation(line: 0, scope: !530, inlinedAt: !2283)
!2283 = distinct !DILocation(line: 1159, column: 13, scope: !2226)
!2284 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !2283)
!2285 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !2283)
!2286 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !2283)
!2287 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !2283)
!2288 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !2283)
!2289 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !2283, atomGroup: 1, atomRank: 2)
!2290 = !DILocation(line: 1160, column: 17, scope: !2226)
!2291 = !DILocation(line: 1160, column: 24, scope: !2226)
!2292 = !DILocation(line: 1160, column: 24, scope: !2226, atomGroup: 11, atomRank: 2)
!2293 = !DILocation(line: 1161, column: 35, scope: !2226)
!2294 = !DILocation(line: 1161, column: 11, scope: !2226, atomGroup: 12, atomRank: 3)
!2295 = !DILocation(line: 1161, column: 11, scope: !2226, atomGroup: 12, atomRank: 2)
!2296 = !DILocation(line: 1162, column: 13, scope: !2226, atomGroup: 13, atomRank: 2)
!2297 = !DILocation(line: 1162, column: 5, scope: !2226, atomGroup: 13, atomRank: 1)
!2298 = !DILocation(line: 1165, column: 29, scope: !2299)
!2299 = distinct !DILexicalBlock(scope: !2300, file: !2, line: 1165, column: 13)
!2300 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1162, column: 48)
!2301 = !DILocation(line: 1165, column: 13, scope: !2299)
!2302 = !DILocation(line: 1165, column: 59, scope: !2299, atomGroup: 14, atomRank: 2)
!2303 = !DILocation(line: 1165, column: 59, scope: !2299, atomGroup: 14, atomRank: 1)
!2304 = !DILocation(line: 1170, column: 26, scope: !2305)
!2305 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1170, column: 9)
!2306 = !DILocation(line: 1170, column: 9, scope: !2305)
!2307 = !DILocation(line: 1170, column: 46, scope: !2305)
!2308 = !DILocation(line: 1170, column: 46, scope: !2305, atomGroup: 17, atomRank: 2)
!2309 = !DILocation(line: 0, scope: !2305)
!2310 = !DILocation(line: 1170, column: 46, scope: !2305, atomGroup: 17, atomRank: 1)
!2311 = !DILocation(line: 1171, column: 24, scope: !2312, atomGroup: 18, atomRank: 1)
!2312 = distinct !DILexicalBlock(scope: !2313, file: !2, line: 1171, column: 13)
!2313 = distinct !DILexicalBlock(scope: !2305, file: !2, line: 1170, column: 55)
!2314 = !DILocation(line: 1172, column: 21, scope: !2315, atomGroup: 19, atomRank: 2)
!2315 = distinct !DILexicalBlock(scope: !2312, file: !2, line: 1171, column: 32)
!2316 = !DILocation(line: 1173, column: 9, scope: !2315)
!2317 = !DILocation(line: 1174, column: 21, scope: !2318, atomGroup: 20, atomRank: 2)
!2318 = distinct !DILexicalBlock(scope: !2312, file: !2, line: 1173, column: 16)
!2319 = !DILocation(line: 1177, column: 24, scope: !2320, atomGroup: 21, atomRank: 1)
!2320 = distinct !DILexicalBlock(scope: !2321, file: !2, line: 1177, column: 13)
!2321 = distinct !DILexicalBlock(scope: !2305, file: !2, line: 1176, column: 12)
!2322 = !DILocation(line: 1178, column: 21, scope: !2323, atomGroup: 22, atomRank: 2)
!2323 = distinct !DILexicalBlock(scope: !2320, file: !2, line: 1177, column: 32)
!2324 = !DILocation(line: 1179, column: 9, scope: !2323)
!2325 = !DILocation(line: 1180, column: 21, scope: !2326, atomGroup: 23, atomRank: 2)
!2326 = distinct !DILexicalBlock(scope: !2320, file: !2, line: 1179, column: 16)
!2327 = !DILocation(line: 1187, column: 35, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2329, file: !2, line: 1187, column: 9)
!2329 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1184, column: 5)
!2330 = !DILocation(line: 1187, column: 30, scope: !2328)
!2331 = !DILocation(line: 1187, column: 9, scope: !2328)
!2332 = !DILocation(line: 1187, column: 9, scope: !2328, atomGroup: 24, atomRank: 2)
!2333 = !DILocation(line: 1187, column: 41, scope: !2328, atomGroup: 24, atomRank: 1)
!2334 = !DILocation(line: 1187, column: 55, scope: !2328, atomGroup: 25, atomRank: 1)
!2335 = !DILocation(line: 1189, column: 15, scope: !2336, atomGroup: 29, atomRank: 2)
!2336 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1189, column: 9)
!2337 = !DILocation(line: 1189, column: 15, scope: !2336, atomGroup: 29, atomRank: 1)
!2338 = !DILocation(line: 1192, column: 15, scope: !2339, atomGroup: 31, atomRank: 2)
!2339 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1192, column: 9)
!2340 = !DILocation(line: 1192, column: 15, scope: !2339, atomGroup: 31, atomRank: 1)
!2341 = !DILocation(line: 1196, column: 33, scope: !2342)
!2342 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1196, column: 8)
!2343 = !DILocation(line: 1196, column: 43, scope: !2342)
!2344 = !DILocation(line: 1196, column: 8, scope: !2342)
!2345 = !DILocation(line: 1196, column: 48, scope: !2342, atomGroup: 33, atomRank: 1)
!2346 = !DILocation(line: 1199, column: 34, scope: !2347)
!2347 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1199, column: 9)
!2348 = !DILocation(line: 1199, column: 45, scope: !2347)
!2349 = !DILocation(line: 1199, column: 9, scope: !2347)
!2350 = !DILocation(line: 1199, column: 9, scope: !2347, atomGroup: 35, atomRank: 2)
!2351 = !DILocation(line: 1199, column: 51, scope: !2347, atomGroup: 35, atomRank: 1)
!2352 = !DILocation(line: 1200, column: 24, scope: !2347, atomGroup: 36, atomRank: 1)
!2353 = !DILocation(line: 1204, column: 9, scope: !2240, atomGroup: 40, atomRank: 1)
!2354 = !DILocation(line: 1205, column: 27, scope: !2355, atomGroup: 41, atomRank: 1)
!2355 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1205, column: 13)
!2356 = !DILocation(line: 1210, column: 46, scope: !2239)
!2357 = !DILocation(line: 1210, column: 57, scope: !2239)
!2358 = !DILocation(line: 1210, column: 20, scope: !2239, atomGroup: 45, atomRank: 2)
!2359 = !DILocation(line: 0, scope: !2239)
!2360 = !DILocation(line: 1211, column: 49, scope: !2239)
!2361 = !DILocation(line: 1211, column: 23, scope: !2239, atomGroup: 46, atomRank: 2)
!2362 = !DILocation(line: 0, scope: !2175, inlinedAt: !2363)
!2363 = distinct !DILocation(line: 1212, column: 13, scope: !2244)
!2364 = !DILocation(line: 1086, column: 18, scope: !2175, inlinedAt: !2363, atomGroup: 1, atomRank: 2)
!2365 = !DILocation(line: 1088, column: 25, scope: !2175, inlinedAt: !2363)
!2366 = !DILocation(line: 1088, column: 29, scope: !2175, inlinedAt: !2363)
!2367 = !DILocation(line: 1088, column: 41, scope: !2175, inlinedAt: !2363, atomGroup: 3, atomRank: 1)
!2368 = !DILocation(line: 1089, column: 81, scope: !2175, inlinedAt: !2363)
!2369 = !DILocation(line: 1089, column: 46, scope: !2175, inlinedAt: !2363)
!2370 = !DILocation(line: 1089, column: 45, scope: !2175, inlinedAt: !2363)
!2371 = !DILocation(line: 1090, column: 21, scope: !2175, inlinedAt: !2363, atomGroup: 6, atomRank: 1)
!2372 = !DILocation(line: 1091, column: 12, scope: !2175, inlinedAt: !2363)
!2373 = !DILocation(line: 1090, column: 59, scope: !2175, inlinedAt: !2363)
!2374 = !DILocation(line: 1212, column: 39, scope: !2244, atomGroup: 47, atomRank: 1)
!2375 = !DILocation(line: 1213, column: 54, scope: !2244)
!2376 = !DILocation(line: 1213, column: 59, scope: !2244, atomGroup: 51, atomRank: 2)
!2377 = !DILocation(line: 1213, column: 64, scope: !2244, atomGroup: 51, atomRank: 1)
!2378 = !DILocation(line: 1214, column: 13, scope: !2244)
!2379 = !DILocation(line: 1214, column: 51, scope: !2244)
!2380 = !DILocation(line: 1214, column: 43, scope: !2244, atomGroup: 52, atomRank: 2)
!2381 = !DILocation(line: 1214, column: 56, scope: !2244, atomGroup: 52, atomRank: 1)
!2382 = !DILocation(line: 1215, column: 21, scope: !2244)
!2383 = !DILocation(line: 1215, column: 27, scope: !2244)
!2384 = !DILocation(line: 1215, column: 27, scope: !2244, atomGroup: 53, atomRank: 2)
!2385 = !DILocation(line: 1215, column: 35, scope: !2244, atomGroup: 53, atomRank: 1)
!2386 = !DILocation(line: 1215, column: 38, scope: !2244)
!2387 = !DILocation(line: 1215, column: 66, scope: !2244, atomGroup: 54, atomRank: 2)
!2388 = !DILocation(line: 1215, column: 77, scope: !2244, atomGroup: 54, atomRank: 1)
!2389 = !DILocation(line: 1215, column: 93, scope: !2244, atomGroup: 55, atomRank: 1)
!2390 = !DILocation(line: 1215, column: 125, scope: !2244, atomGroup: 57, atomRank: 1)
!2391 = !DILocation(line: 1217, column: 50, scope: !2243, atomGroup: 61, atomRank: 3)
!2392 = !DILocation(line: 1217, column: 50, scope: !2243, atomGroup: 61, atomRank: 2)
!2393 = !DILocation(line: 0, scope: !2243)
!2394 = !DILocation(line: 1219, column: 64, scope: !2243)
!2395 = !DILocation(line: 1219, column: 41, scope: !2243)
!2396 = !DILocation(line: 1219, column: 70, scope: !2243, atomGroup: 62, atomRank: 2)
!2397 = !DILocation(line: 1219, column: 33, scope: !2243)
!2398 = !DILocation(line: 1219, column: 13, scope: !2243)
!2399 = !DILocation(line: 1219, column: 39, scope: !2243, atomGroup: 62, atomRank: 1)
!2400 = !DILocation(line: 1220, column: 70, scope: !2243)
!2401 = !DILocation(line: 1220, column: 44, scope: !2243)
!2402 = !DILocation(line: 1220, column: 76, scope: !2243, atomGroup: 63, atomRank: 2)
!2403 = !DILocation(line: 1220, column: 36, scope: !2243)
!2404 = !DILocation(line: 1220, column: 13, scope: !2243)
!2405 = !DILocation(line: 1220, column: 42, scope: !2243, atomGroup: 63, atomRank: 1)
!2406 = !DILocation(line: 1221, column: 41, scope: !2243)
!2407 = !DILocation(line: 1221, column: 13, scope: !2243)
!2408 = !DILocation(line: 1222, column: 13, scope: !2243)
!2409 = !DILocation(line: 1225, column: 14, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2239, file: !2, line: 1225, column: 13)
!2411 = !DILocation(line: 1225, column: 14, scope: !2410, atomGroup: 65, atomRank: 2)
!2412 = !DILocation(line: 1225, column: 13, scope: !2410, atomGroup: 65, atomRank: 1)
!2413 = !DILocation(line: 1227, column: 47, scope: !2239)
!2414 = !DILocation(line: 1227, column: 38, scope: !2239)
!2415 = !DILocation(line: 1227, column: 53, scope: !2239, atomGroup: 67, atomRank: 2)
!2416 = !DILocation(line: 1228, column: 40, scope: !2247, atomGroup: 68, atomRank: 2)
!2417 = !DILocation(line: 0, scope: !2247)
!2418 = !DILocation(line: 1228, column: 108, scope: !2247, atomGroup: 70, atomRank: 2)
!2419 = !DILocation(line: 1228, column: 175, scope: !2247)
!2420 = !DILocation(line: 1232, column: 15, scope: !2257, atomGroup: 73, atomRank: 2)
!2421 = !DILocation(line: 1232, column: 15, scope: !2257, atomGroup: 73, atomRank: 1)
!2422 = !DILocation(line: 1233, column: 9, scope: !2423)
!2423 = distinct !DILexicalBlock(scope: !2257, file: !2, line: 1232, column: 21)
!2424 = !DILocation(line: 1234, column: 5, scope: !2423)
!2425 = !DILocation(line: 1234, column: 30, scope: !2256, atomGroup: 74, atomRank: 1)
!2426 = !DILocation(line: 1235, column: 14, scope: !2427)
!2427 = distinct !DILexicalBlock(scope: !2428, file: !2, line: 1235, column: 13)
!2428 = distinct !DILexicalBlock(scope: !2256, file: !2, line: 1234, column: 48)
!2429 = !DILocation(line: 1235, column: 14, scope: !2427, atomGroup: 76, atomRank: 2)
!2430 = !DILocation(line: 1235, column: 13, scope: !2427, atomGroup: 76, atomRank: 1)
!2431 = !DILocation(line: 1238, column: 22, scope: !2255, atomGroup: 78, atomRank: 2)
!2432 = !DILocation(line: 1238, column: 22, scope: !2255, atomGroup: 78, atomRank: 1)
!2433 = !DILocation(line: 1239, column: 40, scope: !2252, atomGroup: 79, atomRank: 2)
!2434 = !DILocation(line: 0, scope: !2252)
!2435 = !DILocation(line: 1239, column: 159, scope: !2252)
!2436 = !DILocation(line: 1239, column: 14, scope: !2253, atomGroup: 83, atomRank: 2)
!2437 = !DILocation(line: 1239, column: 13, scope: !2253, atomGroup: 83, atomRank: 1)
!2438 = !DILocation(line: 1242, column: 21, scope: !2439)
!2439 = distinct !DILexicalBlock(scope: !2255, file: !2, line: 1242, column: 16)
!2440 = !DILocation(line: 1242, column: 30, scope: !2439, atomGroup: 85, atomRank: 2)
!2441 = !DILocation(line: 1242, column: 30, scope: !2439, atomGroup: 85, atomRank: 1)
!2442 = !DILocation(line: 1243, column: 9, scope: !2443)
!2443 = distinct !DILexicalBlock(scope: !2439, file: !2, line: 1242, column: 35)
!2444 = !DILocation(line: 1244, column: 5, scope: !2443)
!2445 = !DILocation(line: 1245, column: 9, scope: !2446)
!2446 = distinct !DILexicalBlock(scope: !2439, file: !2, line: 1244, column: 12)
!2447 = !DILocation(line: 1247, column: 5, scope: !2226, atomGroup: 86, atomRank: 1)
!2448 = !DILocation(line: 1249, column: 29, scope: !2449)
!2449 = distinct !DILexicalBlock(scope: !2226, file: !2, line: 1247, column: 19)
!2450 = !DILocation(line: 1249, column: 9, scope: !2449)
!2451 = !DILocation(line: 1250, column: 9, scope: !2449, atomGroup: 87, atomRank: 1)
!2452 = !DILocation(line: 1252, column: 29, scope: !2449)
!2453 = !DILocation(line: 1252, column: 9, scope: !2449)
!2454 = !DILocation(line: 1253, column: 9, scope: !2449, atomGroup: 88, atomRank: 1)
!2455 = !DILocation(line: 1255, column: 29, scope: !2449)
!2456 = !DILocation(line: 1255, column: 9, scope: !2449)
!2457 = !DILocation(line: 1256, column: 9, scope: !2449, atomGroup: 89, atomRank: 1)
!2458 = !DILocation(line: 1259, column: 1, scope: !2226)
!2459 = !DILocation(line: 1259, column: 1, scope: !2226, atomGroup: 91, atomRank: 1)
!2460 = distinct !DISubprogram(name: "case07_allow_external_technique", scope: !2, file: !2, line: 1115, type: !2461, scopeLine: 1115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2463, keyInstructions: true)
!2461 = !DISubroutineType(types: !2462)
!2462 = !{!15, !52, !551}
!2463 = !{!2464, !2465, !2466, !2467, !2468, !2469}
!2464 = !DILocalVariable(name: "victim", arg: 1, scope: !2460, file: !2, line: 1115, type: !52)
!2465 = !DILocalVariable(name: "hit", arg: 2, scope: !2460, file: !2, line: 1115, type: !551)
!2466 = !DILocalVariable(name: "by", scope: !2460, file: !2, line: 1124, type: !15)
!2467 = !DILocalVariable(name: "pair", scope: !2460, file: !2, line: 1125, type: !15)
!2468 = !DILocalVariable(name: "attacker", scope: !2460, file: !2, line: 1131, type: !605)
!2469 = !DILocalVariable(name: "type", scope: !2460, file: !2, line: 1132, type: !15)
!2470 = !DILocation(line: 0, scope: !2460)
!2471 = !DILocation(line: 1119, column: 14, scope: !2472)
!2472 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1119, column: 9)
!2473 = !DILocation(line: 1119, column: 20, scope: !2472, atomGroup: 1, atomRank: 2)
!2474 = !DILocation(line: 1119, column: 25, scope: !2472, atomGroup: 1, atomRank: 1)
!2475 = !DILocation(line: 1119, column: 40, scope: !2472)
!2476 = !DILocation(line: 1119, column: 49, scope: !2472, atomGroup: 2, atomRank: 1)
!2477 = !DILocation(line: 1120, column: 11, scope: !2472)
!2478 = !DILocation(line: 1120, column: 11, scope: !2472, atomGroup: 4, atomRank: 2)
!2479 = !DILocation(line: 1120, column: 56, scope: !2472, atomGroup: 4, atomRank: 1)
!2480 = !DILocation(line: 0, scope: !2175, inlinedAt: !2481)
!2481 = distinct !DILocation(line: 1120, column: 60, scope: !2472)
!2482 = !DILocation(line: 1086, column: 18, scope: !2175, inlinedAt: !2481, atomGroup: 1, atomRank: 2)
!2483 = !DILocation(line: 1088, column: 25, scope: !2175, inlinedAt: !2481)
!2484 = !DILocation(line: 1088, column: 29, scope: !2175, inlinedAt: !2481)
!2485 = !DILocation(line: 1088, column: 41, scope: !2175, inlinedAt: !2481, atomGroup: 3, atomRank: 1)
!2486 = !DILocation(line: 1089, column: 81, scope: !2175, inlinedAt: !2481)
!2487 = !DILocation(line: 1089, column: 46, scope: !2175, inlinedAt: !2481)
!2488 = !DILocation(line: 1089, column: 45, scope: !2175, inlinedAt: !2481)
!2489 = !DILocation(line: 1090, column: 21, scope: !2175, inlinedAt: !2481, atomGroup: 6, atomRank: 1)
!2490 = !DILocation(line: 1091, column: 12, scope: !2175, inlinedAt: !2481)
!2491 = !DILocation(line: 1090, column: 59, scope: !2175, inlinedAt: !2481)
!2492 = !DILocation(line: 1120, column: 90, scope: !2472, atomGroup: 5, atomRank: 1)
!2493 = !DILocation(line: 1120, column: 93, scope: !2472)
!2494 = !DILocation(line: 1120, column: 93, scope: !2472, atomGroup: 6, atomRank: 2)
!2495 = !DILocation(line: 1120, column: 110, scope: !2472, atomGroup: 6, atomRank: 1)
!2496 = !DILocation(line: 1121, column: 9, scope: !2472)
!2497 = !DILocation(line: 1121, column: 9, scope: !2472, atomGroup: 7, atomRank: 2)
!2498 = !DILocation(line: 1121, column: 33, scope: !2472, atomGroup: 7, atomRank: 1)
!2499 = !DILocation(line: 1121, column: 36, scope: !2472)
!2500 = !DILocation(line: 1121, column: 36, scope: !2472, atomGroup: 8, atomRank: 2)
!2501 = !DILocation(line: 1121, column: 55, scope: !2472, atomGroup: 8, atomRank: 1)
!2502 = !DILocation(line: 1121, column: 58, scope: !2472)
!2503 = !DILocation(line: 1121, column: 58, scope: !2472, atomGroup: 9, atomRank: 2)
!2504 = !DILocation(line: 1121, column: 55, scope: !2472, atomGroup: 9, atomRank: 1)
!2505 = !DILocation(line: 1124, column: 19, scope: !2460)
!2506 = !DILocation(line: 1124, column: 26, scope: !2460, atomGroup: 11, atomRank: 2)
!2507 = !DILocation(line: 1125, column: 45, scope: !2460)
!2508 = !DILocation(line: 1125, column: 16, scope: !2460, atomGroup: 12, atomRank: 2)
!2509 = !DILocation(line: 1126, column: 14, scope: !2510, atomGroup: 13, atomRank: 2)
!2510 = distinct !DILexicalBlock(scope: !2460, file: !2, line: 1126, column: 9)
!2511 = !DILocation(line: 1126, column: 18, scope: !2510, atomGroup: 13, atomRank: 1)
!2512 = !DILocation(line: 1126, column: 35, scope: !2510)
!2513 = !DILocation(line: 1126, column: 24, scope: !2510, atomGroup: 14, atomRank: 2)
!2514 = !DILocation(line: 1126, column: 40, scope: !2510, atomGroup: 14, atomRank: 1)
!2515 = !DILocation(line: 1127, column: 35, scope: !2510)
!2516 = !DILocation(line: 1127, column: 22, scope: !2510, atomGroup: 16, atomRank: 2)
!2517 = !DILocation(line: 1127, column: 54, scope: !2510, atomGroup: 16, atomRank: 1)
!2518 = !DILocation(line: 1128, column: 35, scope: !2510)
!2519 = !DILocation(line: 1128, column: 10, scope: !2510)
!2520 = !DILocation(line: 1128, column: 10, scope: !2510, atomGroup: 17, atomRank: 2)
!2521 = !DILocation(line: 1128, column: 41, scope: !2510, atomGroup: 17, atomRank: 1)
!2522 = !DILocation(line: 1128, column: 44, scope: !2510)
!2523 = !DILocation(line: 1128, column: 69, scope: !2510, atomGroup: 18, atomRank: 2)
!2524 = !DILocation(line: 1128, column: 41, scope: !2510, atomGroup: 18, atomRank: 1)
!2525 = !DILocation(line: 1131, column: 44, scope: !2460, atomGroup: 20, atomRank: 3)
!2526 = !DILocation(line: 1132, column: 48, scope: !2460)
!2527 = !DILocation(line: 1132, column: 55, scope: !2460)
!2528 = !DILocation(line: 1132, column: 16, scope: !2460, atomGroup: 21, atomRank: 2)
!2529 = !DILocation(line: 1133, column: 22, scope: !2460, atomGroup: 23, atomRank: 1)
!2530 = !DILocation(line: 1133, column: 22, scope: !2460, atomGroup: 22, atomRank: 2)
!2531 = !DILocation(line: 1134, column: 1, scope: !2460, atomGroup: 24, atomRank: 1)
!2532 = !DISubprogram(name: "BtlSuper_GetReactAltS800", scope: !2, file: !2, line: 119, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2533 = !DISubprogram(name: "BtlSuper_GetReactS800", scope: !2, file: !2, line: 118, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2534 = !DISubprogram(name: "BtlSuper_GetReactAlt", scope: !2, file: !2, line: 117, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2535 = !DISubprogram(name: "Port_BigBeamReturned", scope: !2, file: !2, line: 1184, type: !2536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2536 = !DISubroutineType(types: !2537)
!2537 = !{!15, !910}
!2538 = !DISubprogram(name: "Port_Case07PowerTier", scope: !2, file: !2, line: 1207, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2539 = !DISubprogram(name: "Port_FighterObjId", scope: !2, file: !2, line: 1218, type: !2224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2540 = !DISubprogram(name: "Port_GrabDiscardDamage", scope: !2, file: !2, line: 1209, type: !2541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2541 = !DISubroutineType(types: !2542)
!2542 = !{null, !15}
!2543 = distinct !DISubprogram(name: "BtlColl_TryDodge", scope: !2, file: !2, line: 1262, type: !2544, scopeLine: 1262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2546, keyInstructions: true)
!2544 = !DISubroutineType(types: !2545)
!2545 = !{!13, !13, !551}
!2546 = !{!2547, !2548, !2549, !2550, !2551, !2552, !2553, !2554, !2555, !2556, !2557}
!2547 = !DILocalVariable(name: "objId", arg: 1, scope: !2543, file: !2, line: 1262, type: !13)
!2548 = !DILocalVariable(name: "hit", arg: 2, scope: !2543, file: !2, line: 1262, type: !551)
!2549 = !DILocalVariable(name: "chr", scope: !2543, file: !2, line: 1263, type: !605)
!2550 = !DILocalVariable(name: "atk", scope: !2543, file: !2, line: 1264, type: !605)
!2551 = !DILocalVariable(name: "slot", scope: !2543, file: !2, line: 1265, type: !13)
!2552 = !DILocalVariable(name: "canDodge", scope: !2543, file: !2, line: 1266, type: !13)
!2553 = !DILocalVariable(name: "rush", scope: !2543, file: !2, line: 1267, type: !13)
!2554 = !DILocalVariable(name: "ok", scope: !2543, file: !2, line: 1268, type: !13)
!2555 = !DILocalVariable(name: "free", scope: !2543, file: !2, line: 1269, type: !13)
!2556 = !DILocalVariable(name: "used", scope: !2543, file: !2, line: 1270, type: !13)
!2557 = !DILocalVariable(name: "side", scope: !2543, file: !2, line: 1271, type: !13)
!2558 = !DILocation(line: 0, scope: !2543)
!2559 = !DILocation(line: 1263, column: 39, scope: !2543, atomGroup: 1, atomRank: 3)
!2560 = !DILocation(line: 1263, column: 39, scope: !2543, atomGroup: 1, atomRank: 2)
!2561 = !DILocation(line: 1273, column: 13, scope: !2562, atomGroup: 2, atomRank: 2)
!2562 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1273, column: 9)
!2563 = !DILocation(line: 1273, column: 13, scope: !2562, atomGroup: 2, atomRank: 1)
!2564 = !DILocation(line: 1277, column: 72, scope: !2565)
!2565 = distinct !DILexicalBlock(scope: !2566, file: !2, line: 1277, column: 46)
!2566 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1277, column: 5)
!2567 = !DILocation(line: 1277, column: 46, scope: !2565)
!2568 = !DILocation(line: 1277, column: 46, scope: !2565, atomGroup: 4, atomRank: 2)
!2569 = !DILocation(line: 1277, column: 46, scope: !2565, atomGroup: 4, atomRank: 1)
!2570 = !DILocation(line: 1279, column: 9, scope: !2571)
!2571 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1279, column: 9)
!2572 = !DILocation(line: 1279, column: 9, scope: !2571, atomGroup: 6, atomRank: 2)
!2573 = !DILocation(line: 1279, column: 9, scope: !2571, atomGroup: 6, atomRank: 1)
!2574 = !DILocation(line: 1283, column: 9, scope: !2575)
!2575 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1283, column: 9)
!2576 = !DILocation(line: 1283, column: 9, scope: !2575, atomGroup: 8, atomRank: 2)
!2577 = !DILocation(line: 1283, column: 9, scope: !2575, atomGroup: 8, atomRank: 1)
!2578 = !DILocation(line: 1288, column: 14, scope: !2579)
!2579 = distinct !DILexicalBlock(scope: !2580, file: !2, line: 1288, column: 9)
!2580 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1287, column: 5)
!2581 = !DILocation(line: 1288, column: 9, scope: !2579, atomGroup: 10, atomRank: 2)
!2582 = !DILocation(line: 1288, column: 19, scope: !2579, atomGroup: 10, atomRank: 1)
!2583 = !DILocation(line: 1288, column: 58, scope: !2579)
!2584 = !DILocation(line: 1288, column: 68, scope: !2579)
!2585 = !DILocation(line: 1288, column: 85, scope: !2579)
!2586 = !DILocation(line: 1288, column: 21, scope: !2579)
!2587 = !DILocation(line: 1288, column: 21, scope: !2579, atomGroup: 11, atomRank: 2)
!2588 = !DILocation(line: 1288, column: 19, scope: !2579, atomGroup: 11, atomRank: 1)
!2589 = !DILocation(line: 1290, column: 9, scope: !2590)
!2590 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1290, column: 9)
!2591 = !DILocation(line: 1290, column: 9, scope: !2590, atomGroup: 13, atomRank: 2)
!2592 = !DILocation(line: 1290, column: 9, scope: !2590, atomGroup: 13, atomRank: 1)
!2593 = !DILocation(line: 1293, column: 9, scope: !2594)
!2594 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1293, column: 9)
!2595 = !DILocation(line: 1293, column: 9, scope: !2594, atomGroup: 15, atomRank: 2)
!2596 = !DILocation(line: 1293, column: 9, scope: !2594, atomGroup: 15, atomRank: 1)
!2597 = !DILocation(line: 1296, column: 30, scope: !2598)
!2598 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1296, column: 9)
!2599 = !DILocation(line: 1296, column: 9, scope: !2598)
!2600 = !DILocation(line: 1296, column: 9, scope: !2598, atomGroup: 17, atomRank: 2)
!2601 = !DILocation(line: 1296, column: 9, scope: !2598, atomGroup: 17, atomRank: 1)
!2602 = !DILocation(line: 1297, column: 16, scope: !2603, atomGroup: 18, atomRank: 2)
!2603 = distinct !DILexicalBlock(scope: !2598, file: !2, line: 1296, column: 55)
!2604 = !DILocation(line: 1298, column: 23, scope: !2605, atomGroup: 19, atomRank: 1)
!2605 = distinct !DILexicalBlock(scope: !2603, file: !2, line: 1298, column: 13)
!2606 = !DILocation(line: 1299, column: 17, scope: !2607)
!2607 = distinct !DILexicalBlock(scope: !2608, file: !2, line: 1299, column: 17)
!2608 = distinct !DILexicalBlock(scope: !2605, file: !2, line: 1298, column: 36)
!2609 = !DILocation(line: 1299, column: 45, scope: !2607, atomGroup: 21, atomRank: 2)
!2610 = !DILocation(line: 1299, column: 45, scope: !2607, atomGroup: 21, atomRank: 1)
!2611 = !DILocation(line: 1300, column: 21, scope: !2612)
!2612 = distinct !DILexicalBlock(scope: !2613, file: !2, line: 1300, column: 21)
!2613 = distinct !DILexicalBlock(scope: !2607, file: !2, line: 1299, column: 51)
!2614 = !DILocation(line: 1300, column: 58, scope: !2612)
!2615 = !DILocation(line: 1300, column: 50, scope: !2612, atomGroup: 22, atomRank: 2)
!2616 = !DILocation(line: 1300, column: 50, scope: !2612, atomGroup: 22, atomRank: 1)
!2617 = !DILocation(line: 1306, column: 14, scope: !2618)
!2618 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1306, column: 9)
!2619 = !DILocation(line: 1306, column: 19, scope: !2618, atomGroup: 24, atomRank: 2)
!2620 = !DILocation(line: 1306, column: 19, scope: !2618, atomGroup: 24, atomRank: 1)
!2621 = !DILocation(line: 1308, column: 18, scope: !2622)
!2622 = distinct !DILexicalBlock(scope: !2623, file: !2, line: 1308, column: 13)
!2623 = distinct !DILexicalBlock(scope: !2618, file: !2, line: 1306, column: 25)
!2624 = !DILocation(line: 1308, column: 13, scope: !2622, atomGroup: 25, atomRank: 2)
!2625 = !DILocation(line: 1308, column: 22, scope: !2622, atomGroup: 25, atomRank: 1)
!2626 = !DILocation(line: 1308, column: 55, scope: !2622)
!2627 = !DILocation(line: 1308, column: 45, scope: !2622)
!2628 = !DILocation(line: 1308, column: 66, scope: !2622)
!2629 = !DILocation(line: 1308, column: 25, scope: !2622)
!2630 = !DILocation(line: 1308, column: 25, scope: !2622, atomGroup: 26, atomRank: 2)
!2631 = !DILocation(line: 1308, column: 22, scope: !2622, atomGroup: 26, atomRank: 1)
!2632 = !DILocation(line: 1311, column: 16, scope: !2623)
!2633 = !DILocation(line: 1311, column: 44, scope: !2623, atomGroup: 28, atomRank: 3)
!2634 = !DILocation(line: 1311, column: 44, scope: !2623, atomGroup: 28, atomRank: 2)
!2635 = !DILocation(line: 1311, column: 9, scope: !2623, atomGroup: 28, atomRank: 1)
!2636 = !DILocation(line: 1315, column: 14, scope: !2637)
!2637 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1315, column: 9)
!2638 = !DILocation(line: 1315, column: 20, scope: !2637, atomGroup: 31, atomRank: 2)
!2639 = !DILocation(line: 1315, column: 20, scope: !2637, atomGroup: 31, atomRank: 1)
!2640 = !DILocation(line: 1318, column: 24, scope: !2543)
!2641 = !DILocation(line: 1318, column: 24, scope: !2543, atomGroup: 33, atomRank: 2)
!2642 = !DILocation(line: 1319, column: 35, scope: !2543)
!2643 = !DILocation(line: 1319, column: 11, scope: !2543, atomGroup: 34, atomRank: 3)
!2644 = !DILocation(line: 1320, column: 14, scope: !2645)
!2645 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1320, column: 9)
!2646 = !DILocation(line: 1320, column: 20, scope: !2645, atomGroup: 35, atomRank: 2)
!2647 = !DILocation(line: 1320, column: 20, scope: !2645, atomGroup: 35, atomRank: 1)
!2648 = !DILocation(line: 1321, column: 9, scope: !2649, atomGroup: 36, atomRank: 1)
!2649 = distinct !DILexicalBlock(scope: !2645, file: !2, line: 1320, column: 26)
!2650 = !DILocation(line: 1323, column: 17, scope: !2651)
!2651 = distinct !DILexicalBlock(scope: !2652, file: !2, line: 1323, column: 17)
!2652 = distinct !DILexicalBlock(scope: !2649, file: !2, line: 1321, column: 23)
!2653 = !DILocation(line: 1323, column: 17, scope: !2651, atomGroup: 37, atomRank: 2)
!2654 = !DILocation(line: 1325, column: 17, scope: !2651, atomGroup: 37, atomRank: 1)
!2655 = !DILocation(line: 1325, column: 46, scope: !2651)
!2656 = !DILocation(line: 1325, column: 53, scope: !2651)
!2657 = !DILocation(line: 1325, column: 64, scope: !2651)
!2658 = !DILocation(line: 1325, column: 21, scope: !2651)
!2659 = !DILocation(line: 1325, column: 21, scope: !2651, atomGroup: 38, atomRank: 2)
!2660 = !DILocation(line: 1325, column: 17, scope: !2651, atomGroup: 38, atomRank: 1)
!2661 = !DILocation(line: 1330, column: 17, scope: !2662)
!2662 = distinct !DILexicalBlock(scope: !2652, file: !2, line: 1330, column: 17)
!2663 = !DILocation(line: 1330, column: 46, scope: !2662)
!2664 = !DILocation(line: 1330, column: 46, scope: !2662, atomGroup: 40, atomRank: 2)
!2665 = !DILocation(line: 1330, column: 46, scope: !2662, atomGroup: 40, atomRank: 1)
!2666 = !DILocation(line: 1335, column: 17, scope: !2667)
!2667 = distinct !DILexicalBlock(scope: !2652, file: !2, line: 1335, column: 17)
!2668 = !DILocation(line: 1335, column: 17, scope: !2667, atomGroup: 43, atomRank: 2)
!2669 = !DILocation(line: 1337, column: 17, scope: !2667, atomGroup: 43, atomRank: 1)
!2670 = !DILocation(line: 1337, column: 46, scope: !2667)
!2671 = !DILocation(line: 1337, column: 53, scope: !2667)
!2672 = !DILocation(line: 1337, column: 64, scope: !2667)
!2673 = !DILocation(line: 1337, column: 21, scope: !2667)
!2674 = !DILocation(line: 1337, column: 21, scope: !2667, atomGroup: 44, atomRank: 2)
!2675 = !DILocation(line: 1337, column: 17, scope: !2667, atomGroup: 44, atomRank: 1)
!2676 = !DILocation(line: 1347, column: 10, scope: !2677)
!2677 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1347, column: 9)
!2678 = !DILocation(line: 1347, column: 10, scope: !2677, atomGroup: 49, atomRank: 2)
!2679 = !DILocation(line: 1347, column: 9, scope: !2677, atomGroup: 49, atomRank: 1)
!2680 = !DILocation(line: 1350, column: 28, scope: !2681)
!2681 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1350, column: 9)
!2682 = !DILocation(line: 1350, column: 11, scope: !2681)
!2683 = !DILocation(line: 1350, column: 48, scope: !2681)
!2684 = !DILocation(line: 1350, column: 48, scope: !2681, atomGroup: 51, atomRank: 2)
!2685 = !DILocation(line: 1350, column: 56, scope: !2681, atomGroup: 51, atomRank: 1)
!2686 = !DILocation(line: 1350, column: 59, scope: !2681)
!2687 = !DILocation(line: 1350, column: 59, scope: !2681, atomGroup: 52, atomRank: 2)
!2688 = !DILocation(line: 1350, column: 56, scope: !2681, atomGroup: 52, atomRank: 1)
!2689 = !DILocation(line: 1357, column: 14, scope: !2690)
!2690 = distinct !DILexicalBlock(scope: !2691, file: !2, line: 1357, column: 9)
!2691 = distinct !DILexicalBlock(scope: !2692, file: !2, line: 1353, column: 19)
!2692 = distinct !DILexicalBlock(scope: !2543, file: !2, line: 1353, column: 9)
!2693 = !DILocation(line: 1357, column: 22, scope: !2690, atomGroup: 58, atomRank: 2)
!2694 = !DILocation(line: 1357, column: 22, scope: !2690, atomGroup: 58, atomRank: 1)
!2695 = !DILocation(line: 1361, column: 18, scope: !2696)
!2696 = distinct !DILexicalBlock(scope: !2697, file: !2, line: 1361, column: 13)
!2697 = distinct !DILexicalBlock(scope: !2690, file: !2, line: 1360, column: 12)
!2698 = !DILocation(line: 1361, column: 25, scope: !2696, atomGroup: 61, atomRank: 2)
!2699 = !DILocation(line: 1361, column: 25, scope: !2696, atomGroup: 61, atomRank: 1)
!2700 = !DILocation(line: 1362, column: 24, scope: !2701, atomGroup: 62, atomRank: 2)
!2701 = distinct !DILexicalBlock(scope: !2696, file: !2, line: 1361, column: 30)
!2702 = !DILocation(line: 1362, column: 24, scope: !2701, atomGroup: 62, atomRank: 1)
!2703 = !DILocation(line: 1365, column: 9, scope: !2701)
!2704 = !DILocation(line: 0, scope: !2691)
!2705 = !DILocation(line: 1366, column: 18, scope: !2706)
!2706 = distinct !DILexicalBlock(scope: !2697, file: !2, line: 1366, column: 13)
!2707 = !DILocation(line: 1366, column: 25, scope: !2706, atomGroup: 65, atomRank: 2)
!2708 = !DILocation(line: 1366, column: 25, scope: !2706, atomGroup: 65, atomRank: 1)
!2709 = !DILocation(line: 1367, column: 24, scope: !2710, atomGroup: 66, atomRank: 2)
!2710 = distinct !DILexicalBlock(scope: !2706, file: !2, line: 1366, column: 30)
!2711 = !DILocation(line: 1367, column: 24, scope: !2710, atomGroup: 66, atomRank: 1)
!2712 = !DILocation(line: 1370, column: 9, scope: !2710)
!2713 = !DILocation(line: 0, scope: !2697)
!2714 = !DILocation(line: 1371, column: 13, scope: !2715)
!2715 = distinct !DILexicalBlock(scope: !2697, file: !2, line: 1371, column: 13)
!2716 = !DILocation(line: 1371, column: 13, scope: !2715, atomGroup: 69, atomRank: 2)
!2717 = !DILocation(line: 1371, column: 13, scope: !2715, atomGroup: 69, atomRank: 1)
!2718 = !DILocation(line: 1375, column: 13, scope: !2719)
!2719 = distinct !DILexicalBlock(scope: !2697, file: !2, line: 1375, column: 13)
!2720 = !DILocation(line: 1375, column: 13, scope: !2719, atomGroup: 72, atomRank: 2)
!2721 = !DILocation(line: 1375, column: 13, scope: !2719, atomGroup: 72, atomRank: 1)
!2722 = !DILocation(line: 1379, column: 9, scope: !2723, atomGroup: 74, atomRank: 2)
!2723 = distinct !DILexicalBlock(scope: !2691, file: !2, line: 1379, column: 9)
!2724 = !DILocation(line: 1379, column: 9, scope: !2723, atomGroup: 74, atomRank: 1)
!2725 = !DILocation(line: 1380, column: 12, scope: !2726, atomGroup: 75, atomRank: 2)
!2726 = distinct !DILexicalBlock(scope: !2723, file: !2, line: 1379, column: 13)
!2727 = !DILocation(line: 1381, column: 9, scope: !2728)
!2728 = distinct !DILexicalBlock(scope: !2726, file: !2, line: 1381, column: 9)
!2729 = !DILocation(line: 1381, column: 9, scope: !2728, atomGroup: 76, atomRank: 2)
!2730 = !DILocation(line: 1381, column: 9, scope: !2728, atomGroup: 76, atomRank: 1)
!2731 = !DILocation(line: 1384, column: 9, scope: !2732)
!2732 = distinct !DILexicalBlock(scope: !2726, file: !2, line: 1384, column: 9)
!2733 = !DILocation(line: 1384, column: 9, scope: !2732, atomGroup: 78, atomRank: 2)
!2734 = !DILocation(line: 1384, column: 9, scope: !2732, atomGroup: 78, atomRank: 1)
!2735 = !DILocation(line: 1387, column: 5, scope: !2726, atomGroup: 80, atomRank: 1)
!2736 = !DILocation(line: 1393, column: 9, scope: !2737, atomGroup: 82, atomRank: 1)
!2737 = distinct !DILexicalBlock(scope: !2726, file: !2, line: 1387, column: 19)
!2738 = !DILocation(line: 0, scope: !2737)
!2739 = !DILocation(line: 1395, column: 5, scope: !2726)
!2740 = !DILocation(line: 1396, column: 9, scope: !2741, atomGroup: 83, atomRank: 1)
!2741 = distinct !DILexicalBlock(scope: !2726, file: !2, line: 1396, column: 9)
!2742 = !DILocation(line: 1397, column: 14, scope: !2743)
!2743 = distinct !DILexicalBlock(scope: !2744, file: !2, line: 1397, column: 13)
!2744 = distinct !DILexicalBlock(scope: !2741, file: !2, line: 1396, column: 15)
!2745 = !DILocation(line: 1397, column: 14, scope: !2743, atomGroup: 84, atomRank: 2)
!2746 = !DILocation(line: 1397, column: 13, scope: !2743, atomGroup: 84, atomRank: 1)
!2747 = !DILocation(line: 1399, column: 21, scope: !2748)
!2748 = distinct !DILexicalBlock(scope: !2749, file: !2, line: 1399, column: 21)
!2749 = distinct !DILexicalBlock(scope: !2750, file: !2, line: 1398, column: 23)
!2750 = distinct !DILexicalBlock(scope: !2751, file: !2, line: 1398, column: 17)
!2751 = distinct !DILexicalBlock(scope: !2743, file: !2, line: 1397, column: 43)
!2752 = !DILocation(line: 1399, column: 21, scope: !2748, atomGroup: 86, atomRank: 2)
!2753 = !DILocation(line: 1399, column: 21, scope: !2748, atomGroup: 86, atomRank: 1)
!2754 = !DILocation(line: 1400, column: 21, scope: !2755)
!2755 = distinct !DILexicalBlock(scope: !2748, file: !2, line: 1399, column: 54)
!2756 = !DILocation(line: 1401, column: 17, scope: !2755)
!2757 = !DILocation(line: 1404, column: 9, scope: !2744)
!2758 = !DILocation(line: 1405, column: 5, scope: !2744)
!2759 = !DILocation(line: 1406, column: 9, scope: !2760, atomGroup: 87, atomRank: 2)
!2760 = distinct !DILexicalBlock(scope: !2726, file: !2, line: 1406, column: 9)
!2761 = !DILocation(line: 1406, column: 9, scope: !2760, atomGroup: 87, atomRank: 1)
!2762 = !DILocation(line: 1407, column: 22, scope: !2763)
!2763 = distinct !DILexicalBlock(scope: !2760, file: !2, line: 1406, column: 15)
!2764 = !DILocation(line: 1407, column: 22, scope: !2763, atomGroup: 88, atomRank: 2)
!2765 = !DILocation(line: 1407, column: 9, scope: !2763, atomGroup: 88, atomRank: 1)
!2766 = !DILocation(line: 1409, column: 13, scope: !2767)
!2767 = distinct !DILexicalBlock(scope: !2763, file: !2, line: 1407, column: 30)
!2768 = !DILocation(line: 1410, column: 13, scope: !2767, atomGroup: 89, atomRank: 1)
!2769 = !DILocation(line: 1412, column: 13, scope: !2767)
!2770 = !DILocation(line: 1413, column: 13, scope: !2767, atomGroup: 90, atomRank: 1)
!2771 = !DILocation(line: 1420, column: 1, scope: !2543, atomGroup: 93, atomRank: 1)
!2772 = !DISubprogram(name: "Port_ReviveProtected", scope: !2, file: !2, line: 1277, type: !2224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2773 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !2, file: !2, line: 30, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2774 = !DISubprogram(name: "Port_StoryAuthoredVictim", scope: !2, file: !2, line: 1287, type: !2775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2775 = !DISubroutineType(types: !2776)
!2776 = !{!15, !15, !15, !15}
!2777 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !2, file: !2, line: 83, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2778 = !DISubprogram(name: "BtlSuper_GetUnk1E", scope: !2, file: !2, line: 111, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2779 = !DISubprogram(name: "BtlChar_IsFree", scope: !2, file: !2, line: 31, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2780 = !DISubprogram(name: "EftHit_GetHitCount", scope: !2, file: !2, line: 92, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2781 = !DISubprogram(name: "BtlInput_IsHeld", scope: !2, file: !2, line: 43, type: !2782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2782 = !DISubroutineType(types: !2783)
!2783 = !{!13, !52, !203}
!2784 = !DISubprogram(name: "BtlMember_AddBlast", scope: !2, file: !2, line: 68, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2785 = distinct !DISubprogram(name: "Port_BigBeamAccept", scope: !2, file: !2, line: 1455, type: !2786, scopeLine: 1455, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2788, keyInstructions: true)
!2786 = !DISubroutineType(types: !2787)
!2787 = !{!15, !13, !551, !15}
!2788 = !{!2789, !2790, !2791}
!2789 = !DILocalVariable(name: "objId", arg: 1, scope: !2785, file: !2, line: 1455, type: !13)
!2790 = !DILocalVariable(name: "hit", arg: 2, scope: !2785, file: !2, line: 1455, type: !551)
!2791 = !DILocalVariable(name: "wantedTier", arg: 3, scope: !2785, file: !2, line: 1455, type: !15)
!2792 = !DILocation(line: 0, scope: !2785)
!2793 = !DILocation(line: 1456, column: 13, scope: !2794)
!2794 = distinct !DILexicalBlock(scope: !2785, file: !2, line: 1456, column: 8)
!2795 = !DILocation(line: 1456, column: 17, scope: !2794, atomGroup: 1, atomRank: 2)
!2796 = !DILocation(line: 1456, column: 20, scope: !2794, atomGroup: 1, atomRank: 1)
!2797 = !DILocation(line: 1456, column: 28, scope: !2794)
!2798 = !DILocation(line: 1456, column: 23, scope: !2794, atomGroup: 2, atomRank: 2)
!2799 = !DILocation(line: 1456, column: 33, scope: !2794, atomGroup: 2, atomRank: 1)
!2800 = !DILocation(line: 1456, column: 47, scope: !2794)
!2801 = !DILocation(line: 1456, column: 53, scope: !2794, atomGroup: 3, atomRank: 1)
!2802 = !DILocation(line: 1457, column: 54, scope: !2785)
!2803 = !DILocation(line: 1457, column: 12, scope: !2785, atomGroup: 6, atomRank: 2)
!2804 = !DILocation(line: 1457, column: 5, scope: !2785, atomGroup: 6, atomRank: 1)
!2805 = !DILocation(line: 1458, column: 1, scope: !2785, atomGroup: 7, atomRank: 1)
!2806 = distinct !DISubprogram(name: "port_big_accept", scope: !2, file: !2, line: 1424, type: !2807, scopeLine: 1424, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2809, keyInstructions: true)
!2807 = !DISubroutineType(types: !2808)
!2808 = !{!15, !13, !551, !15, !15}
!2809 = !{!2810, !2811, !2812, !2813, !2814, !2815, !2816, !2819, !2820, !2823, !2825, !2827, !2829, !2830, !2831, !2832}
!2810 = !DILocalVariable(name: "objId", arg: 1, scope: !2806, file: !2, line: 1424, type: !13)
!2811 = !DILocalVariable(name: "hit", arg: 2, scope: !2806, file: !2, line: 1424, type: !551)
!2812 = !DILocalVariable(name: "wantedTier", arg: 3, scope: !2806, file: !2, line: 1424, type: !15)
!2813 = !DILocalVariable(name: "owner", arg: 4, scope: !2806, file: !2, line: 1424, type: !15)
!2814 = !DILocalVariable(name: "chr", scope: !2806, file: !2, line: 1427, type: !605)
!2815 = !DILocalVariable(name: "len", scope: !2806, file: !2, line: 1427, type: !71)
!2816 = !DILocalVariable(name: "__r2l77", scope: !2817, file: !2, line: 1432, type: !85)
!2817 = distinct !DILexicalBlock(scope: !2818, file: !2, line: 1432, column: 9)
!2818 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1432, column: 8)
!2819 = !DILocalVariable(name: "__r2l78", scope: !2817, file: !2, line: 1432, type: !605)
!2820 = !DILocalVariable(name: "__r2l79", scope: !2821, file: !2, line: 1435, type: !595)
!2821 = distinct !DILexicalBlock(scope: !2822, file: !2, line: 1435, column: 27)
!2822 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1435, column: 8)
!2823 = !DILocalVariable(name: "__r2l80", scope: !2821, file: !2, line: 1435, type: !2824)
!2824 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 32)
!2825 = !DILocalVariable(name: "before", scope: !2826, file: !2, line: 1440, type: !15)
!2826 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1437, column: 5)
!2827 = !DILocalVariable(name: "__r2l81", scope: !2828, file: !2, line: 1442, type: !13)
!2828 = distinct !DILexicalBlock(scope: !2826, file: !2, line: 1442, column: 8)
!2829 = !DILocalVariable(name: "__r2l82", scope: !2828, file: !2, line: 1442, type: !15)
!2830 = !DILocalVariable(name: "__r2l83", scope: !2828, file: !2, line: 1442, type: !15)
!2831 = !DILocalVariable(name: "__r2l84", scope: !2828, file: !2, line: 1442, type: !13)
!2832 = !DILocalVariable(name: "__r2l85", scope: !2828, file: !2, line: 1442, type: !2833)
!2833 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!2834 = !DILocation(line: 0, scope: !2806)
!2835 = !DILocation(line: 1427, column: 37, scope: !2806, atomGroup: 1, atomRank: 3)
!2836 = !DILocation(line: 1427, column: 37, scope: !2806, atomGroup: 1, atomRank: 2)
!2837 = !DILocation(line: 1428, column: 9, scope: !2838, atomGroup: 2, atomRank: 2)
!2838 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1428, column: 8)
!2839 = !DILocation(line: 1428, column: 12, scope: !2838, atomGroup: 2, atomRank: 1)
!2840 = !DILocation(line: 1429, column: 9, scope: !2841)
!2841 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1429, column: 8)
!2842 = !DILocation(line: 1429, column: 9, scope: !2841, atomGroup: 6, atomRank: 2)
!2843 = !DILocation(line: 1429, column: 35, scope: !2841, atomGroup: 6, atomRank: 1)
!2844 = !DILocation(line: 1429, column: 38, scope: !2841)
!2845 = !DILocation(line: 1429, column: 38, scope: !2841, atomGroup: 7, atomRank: 2)
!2846 = !DILocation(line: 1429, column: 35, scope: !2841, atomGroup: 7, atomRank: 1)
!2847 = !DILocation(line: 1430, column: 35, scope: !2848)
!2848 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1430, column: 8)
!2849 = !DILocation(line: 1430, column: 9, scope: !2848)
!2850 = !DILocation(line: 1430, column: 9, scope: !2848, atomGroup: 9, atomRank: 2)
!2851 = !DILocation(line: 1430, column: 8, scope: !2848, atomGroup: 9, atomRank: 1)
!2852 = !DILocation(line: 1431, column: 39, scope: !2853)
!2853 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1431, column: 8)
!2854 = !DILocation(line: 1431, column: 8, scope: !2853)
!2855 = !DILocation(line: 1431, column: 44, scope: !2853, atomGroup: 11, atomRank: 2)
!2856 = !DILocation(line: 1431, column: 44, scope: !2853, atomGroup: 11, atomRank: 1)
!2857 = !DILocation(line: 1432, column: 34, scope: !2817, atomGroup: 13, atomRank: 2)
!2858 = !DILocation(line: 0, scope: !2817)
!2859 = !DILocation(line: 0, scope: !530, inlinedAt: !2860)
!2860 = distinct !DILocation(line: 1432, column: 94, scope: !2817)
!2861 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !2860)
!2862 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !2860)
!2863 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !2860)
!2864 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !2860)
!2865 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !2860)
!2866 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !2860, atomGroup: 1, atomRank: 2)
!2867 = !DILocation(line: 1432, column: 8, scope: !2818, atomGroup: 15, atomRank: 1)
!2868 = !DILocation(line: 1433, column: 9, scope: !2869)
!2869 = distinct !DILexicalBlock(scope: !2806, file: !2, line: 1433, column: 8)
!2870 = !DILocation(line: 1433, column: 9, scope: !2869, atomGroup: 17, atomRank: 2)
!2871 = !DILocation(line: 1433, column: 8, scope: !2869, atomGroup: 17, atomRank: 1)
!2872 = !DILocation(line: 1434, column: 27, scope: !2806)
!2873 = !DILocation(line: 1434, column: 9, scope: !2806, atomGroup: 19, atomRank: 2)
!2874 = !DILocation(line: 1435, column: 11, scope: !2822, atomGroup: 20, atomRank: 2)
!2875 = !DILocation(line: 1435, column: 11, scope: !2822, atomGroup: 20, atomRank: 1)
!2876 = !DILocation(line: 1435, column: 53, scope: !2821)
!2877 = !DILocation(line: 1435, column: 74, scope: !2821, atomGroup: 21, atomRank: 2)
!2878 = !DILocation(line: 0, scope: !2821)
!2879 = !DILocation(line: 1435, column: 111, scope: !2821, atomGroup: 22, atomRank: 2)
!2880 = !DILocation(line: 1435, column: 134, scope: !2821)
!2881 = !DILocation(line: 1435, column: 124, scope: !2821)
!2882 = !DILocation(line: 1435, column: 26, scope: !2822)
!2883 = !DILocation(line: 1436, column: 27, scope: !2822)
!2884 = !DILocation(line: 1436, column: 21, scope: !2822)
!2885 = !DILocation(line: 1436, column: 62, scope: !2822)
!2886 = !DILocation(line: 1436, column: 10, scope: !2822)
!2887 = !DILocation(line: 1440, column: 41, scope: !2826)
!2888 = !DILocation(line: 1440, column: 18, scope: !2826)
!2889 = !DILocation(line: 1440, column: 18, scope: !2826, atomGroup: 23, atomRank: 2)
!2890 = !DILocation(line: 0, scope: !2826)
!2891 = !DILocation(line: 1441, column: 7, scope: !2826)
!2892 = !DILocation(line: 1442, column: 56, scope: !2828)
!2893 = !DILocation(line: 1442, column: 33, scope: !2828)
!2894 = !DILocation(line: 1442, column: 33, scope: !2828, atomGroup: 24, atomRank: 2)
!2895 = !DILocation(line: 0, scope: !2828)
!2896 = !DILocation(line: 1442, column: 188, scope: !2828, atomGroup: 27, atomRank: 2)
!2897 = !DILocation(line: 1442, column: 274, scope: !2828)
!2898 = !DILocation(line: 1444, column: 31, scope: !2806)
!2899 = !DILocation(line: 1444, column: 5, scope: !2806)
!2900 = !DILocation(line: 1445, column: 5, scope: !2806)
!2901 = !DILocation(line: 1445, column: 52, scope: !2806)
!2902 = !DILocation(line: 1445, column: 32, scope: !2806)
!2903 = !DILocation(line: 1446, column: 5, scope: !2806)
!2904 = !DILocation(line: 1446, column: 37, scope: !2806)
!2905 = !DILocation(line: 1447, column: 5, scope: !2806, atomGroup: 29, atomRank: 1)
!2906 = !DILocation(line: 1448, column: 1, scope: !2806, atomGroup: 30, atomRank: 1)
!2907 = distinct !DISubprogram(name: "BtlColl_TryDeflect", scope: !2, file: !2, line: 1462, type: !2544, scopeLine: 1462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2908, keyInstructions: true)
!2908 = !{!2909, !2910, !2911, !2912, !2913, !2914, !2915, !2920, !2921, !2924, !2925, !2928, !2929, !2933}
!2909 = !DILocalVariable(name: "objId", arg: 1, scope: !2907, file: !2, line: 1462, type: !13)
!2910 = !DILocalVariable(name: "hit", arg: 2, scope: !2907, file: !2, line: 1462, type: !551)
!2911 = !DILocalVariable(name: "chr", scope: !2907, file: !2, line: 1466, type: !605)
!2912 = !DILocalVariable(name: "perfect", scope: !2907, file: !2, line: 1467, type: !13)
!2913 = !DILocalVariable(name: "vel", scope: !2907, file: !2, line: 1468, type: !2824)
!2914 = !DILocalVariable(name: "len", scope: !2907, file: !2, line: 1469, type: !85)
!2915 = !DILocalVariable(name: "__r2l86", scope: !2916, file: !2, line: 1493, type: !15)
!2916 = distinct !DILexicalBlock(scope: !2917, file: !2, line: 1493, column: 14)
!2917 = distinct !DILexicalBlock(scope: !2918, file: !2, line: 1491, column: 47)
!2918 = distinct !DILexicalBlock(scope: !2919, file: !2, line: 1490, column: 109)
!2919 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1490, column: 9)
!2920 = !DILocalVariable(name: "__r2l87", scope: !2916, file: !2, line: 1493, type: !605)
!2921 = !DILocalVariable(name: "__r2l88", scope: !2922, file: !2, line: 1501, type: !85)
!2922 = distinct !DILexicalBlock(scope: !2923, file: !2, line: 1501, column: 10)
!2923 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1501, column: 9)
!2924 = !DILocalVariable(name: "__r2l89", scope: !2922, file: !2, line: 1501, type: !605)
!2925 = !DILocalVariable(name: "__r2l90", scope: !2926, file: !2, line: 1529, type: !15)
!2926 = distinct !DILexicalBlock(scope: !2927, file: !2, line: 1529, column: 10)
!2927 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1527, column: 43)
!2928 = !DILocalVariable(name: "__r2l91", scope: !2926, file: !2, line: 1529, type: !605)
!2929 = !DILocalVariable(name: "__r2l92", scope: !2930, file: !2, line: 1543, type: !595)
!2930 = distinct !DILexicalBlock(scope: !2931, file: !2, line: 1543, column: 10)
!2931 = distinct !DILexicalBlock(scope: !2932, file: !2, line: 1542, column: 30)
!2932 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1542, column: 9)
!2933 = !DILocalVariable(name: "__r2l93", scope: !2930, file: !2, line: 1543, type: !2824)
!2934 = !DILocation(line: 0, scope: !2907)
!2935 = !DILocalVariable(name: "objId", arg: 1, scope: !2936, file: !2, line: 1449, type: !13)
!2936 = distinct !DISubprogram(name: "port_big_contact", scope: !2, file: !2, line: 1449, type: !2786, scopeLine: 1449, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !2937, keyInstructions: true)
!2937 = !{!2935, !2938, !2939}
!2938 = !DILocalVariable(name: "hit", arg: 2, scope: !2936, file: !2, line: 1449, type: !551)
!2939 = !DILocalVariable(name: "wantedTier", arg: 3, scope: !2936, file: !2, line: 1449, type: !15)
!2940 = !DILocation(line: 0, scope: !2936, inlinedAt: !2941)
!2941 = distinct !DILocation(line: 1464, column: 8, scope: !2942)
!2942 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1464, column: 8)
!2943 = !DILocation(line: 1450, column: 13, scope: !2944, inlinedAt: !2941)
!2944 = distinct !DILexicalBlock(scope: !2936, file: !2, line: 1450, column: 8)
!2945 = !DILocation(line: 1450, column: 17, scope: !2944, inlinedAt: !2941, atomGroup: 1, atomRank: 2)
!2946 = !DILocation(line: 1450, column: 20, scope: !2944, inlinedAt: !2941, atomGroup: 1, atomRank: 1)
!2947 = !DILocation(line: 1450, column: 28, scope: !2944, inlinedAt: !2941)
!2948 = !DILocation(line: 1450, column: 23, scope: !2944, inlinedAt: !2941, atomGroup: 2, atomRank: 2)
!2949 = !DILocation(line: 1450, column: 31, scope: !2944, inlinedAt: !2941, atomGroup: 2, atomRank: 1)
!2950 = !DILocation(line: 1450, column: 38, scope: !2944, inlinedAt: !2941)
!2951 = !DILocation(line: 1450, column: 43, scope: !2944, inlinedAt: !2941, atomGroup: 3, atomRank: 2)
!2952 = !DILocation(line: 1450, column: 31, scope: !2944, inlinedAt: !2941, atomGroup: 3, atomRank: 1)
!2953 = !DILocation(line: 1451, column: 59, scope: !2936, inlinedAt: !2941)
!2954 = !DILocation(line: 1451, column: 49, scope: !2936, inlinedAt: !2941)
!2955 = !DILocation(line: 1451, column: 12, scope: !2936, inlinedAt: !2941, atomGroup: 5, atomRank: 2)
!2956 = !DILocation(line: 1464, column: 8, scope: !2942, atomGroup: 1, atomRank: 2)
!2957 = !DILocation(line: 1464, column: 8, scope: !2942, atomGroup: 1, atomRank: 1)
!2958 = !DILocation(line: 1471, column: 11, scope: !2907, atomGroup: 4, atomRank: 3)
!2959 = !DILocation(line: 1471, column: 11, scope: !2907, atomGroup: 4, atomRank: 2)
!2960 = !DILocation(line: 1472, column: 13, scope: !2961, atomGroup: 5, atomRank: 2)
!2961 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1472, column: 9)
!2962 = !DILocation(line: 1472, column: 13, scope: !2961, atomGroup: 5, atomRank: 1)
!2963 = !DILocation(line: 1475, column: 14, scope: !2964)
!2964 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1475, column: 9)
!2965 = !DILocation(line: 1475, column: 19, scope: !2964, atomGroup: 7, atomRank: 2)
!2966 = !DILocation(line: 1475, column: 19, scope: !2964, atomGroup: 7, atomRank: 1)
!2967 = !DILocation(line: 1478, column: 14, scope: !2968)
!2968 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1478, column: 9)
!2969 = !DILocation(line: 1478, column: 20, scope: !2968, atomGroup: 9, atomRank: 2)
!2970 = !DILocation(line: 1478, column: 20, scope: !2968, atomGroup: 9, atomRank: 1)
!2971 = !DILocation(line: 1481, column: 14, scope: !2972)
!2972 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1481, column: 9)
!2973 = !DILocation(line: 1481, column: 18, scope: !2972, atomGroup: 11, atomRank: 2)
!2974 = !DILocation(line: 1481, column: 18, scope: !2972, atomGroup: 11, atomRank: 1)
!2975 = !DILocation(line: 1484, column: 9, scope: !2976)
!2976 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1484, column: 9)
!2977 = !DILocation(line: 1484, column: 39, scope: !2976)
!2978 = !DILocation(line: 1484, column: 39, scope: !2976, atomGroup: 13, atomRank: 2)
!2979 = !DILocation(line: 1484, column: 39, scope: !2976, atomGroup: 13, atomRank: 1)
!2980 = !DILocation(line: 1487, column: 10, scope: !2981)
!2981 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1487, column: 9)
!2982 = !DILocation(line: 1487, column: 10, scope: !2981, atomGroup: 15, atomRank: 2)
!2983 = !DILocation(line: 1487, column: 9, scope: !2981, atomGroup: 15, atomRank: 1)
!2984 = !DILocation(line: 1490, column: 10, scope: !2919)
!2985 = !DILocation(line: 1490, column: 10, scope: !2919, atomGroup: 17, atomRank: 2)
!2986 = !DILocation(line: 1490, column: 38, scope: !2919, atomGroup: 17, atomRank: 1)
!2987 = !DILocation(line: 1490, column: 42, scope: !2919)
!2988 = !DILocation(line: 1490, column: 42, scope: !2919, atomGroup: 18, atomRank: 2)
!2989 = !DILocation(line: 1490, column: 70, scope: !2919, atomGroup: 18, atomRank: 1)
!2990 = !DILocation(line: 1490, column: 73, scope: !2919)
!2991 = !DILocation(line: 1490, column: 73, scope: !2919, atomGroup: 19, atomRank: 2)
!2992 = !DILocation(line: 1490, column: 70, scope: !2919, atomGroup: 19, atomRank: 1)
!2993 = !DILocation(line: 1491, column: 17, scope: !2918, atomGroup: 20, atomRank: 2)
!2994 = !DILocation(line: 1491, column: 9, scope: !2918, atomGroup: 20, atomRank: 1)
!2995 = !DILocation(line: 1493, column: 39, scope: !2916)
!2996 = !DILocation(line: 1493, column: 39, scope: !2916, atomGroup: 21, atomRank: 2)
!2997 = !DILocation(line: 0, scope: !2916)
!2998 = !DILocation(line: 1493, column: 102, scope: !2916)
!2999 = !DILocation(line: 1494, column: 13, scope: !2917, atomGroup: 23, atomRank: 1)
!3000 = !DILocation(line: 1496, column: 13, scope: !2917)
!3001 = !DILocation(line: 1497, column: 13, scope: !2917, atomGroup: 24, atomRank: 1)
!3002 = !DILocation(line: 1501, column: 35, scope: !2922, atomGroup: 26, atomRank: 2)
!3003 = !DILocation(line: 0, scope: !2922)
!3004 = !DILocation(line: 1501, column: 97, scope: !2922)
!3005 = !DILocation(line: 1501, column: 9, scope: !2923, atomGroup: 28, atomRank: 2)
!3006 = !DILocation(line: 1501, column: 9, scope: !2923, atomGroup: 28, atomRank: 1)
!3007 = !DILocation(line: 1504, column: 9, scope: !3008)
!3008 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1504, column: 9)
!3009 = !DILocation(line: 1504, column: 9, scope: !3008, atomGroup: 30, atomRank: 2)
!3010 = !DILocation(line: 1504, column: 9, scope: !3008, atomGroup: 30, atomRank: 1)
!3011 = !DILocation(line: 1505, column: 18, scope: !3012)
!3012 = distinct !DILexicalBlock(scope: !3013, file: !2, line: 1505, column: 13)
!3013 = distinct !DILexicalBlock(scope: !3008, file: !2, line: 1504, column: 38)
!3014 = !DILocation(line: 1505, column: 26, scope: !3012, atomGroup: 31, atomRank: 2)
!3015 = !DILocation(line: 1505, column: 26, scope: !3012, atomGroup: 31, atomRank: 1)
!3016 = !DILocation(line: 1506, column: 19, scope: !3017)
!3017 = distinct !DILexicalBlock(scope: !3018, file: !2, line: 1506, column: 17)
!3018 = distinct !DILexicalBlock(scope: !3012, file: !2, line: 1505, column: 31)
!3019 = !DILocation(line: 1506, column: 42, scope: !3017)
!3020 = !DILocation(line: 1506, column: 42, scope: !3017, atomGroup: 32, atomRank: 2)
!3021 = !DILocation(line: 1511, column: 9, scope: !3022, atomGroup: 34, atomRank: 1)
!3022 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1511, column: 9)
!3023 = !DILocation(line: 1512, column: 22, scope: !3024)
!3024 = distinct !DILexicalBlock(scope: !3022, file: !2, line: 1511, column: 19)
!3025 = !DILocation(line: 1512, column: 27, scope: !3024)
!3026 = !DILocation(line: 1512, column: 27, scope: !3024, atomGroup: 35, atomRank: 3)
!3027 = !DILocation(line: 1512, column: 9, scope: !3024, atomGroup: 35, atomRank: 1)
!3028 = !DILocation(line: 1516, column: 18, scope: !3029)
!3029 = distinct !DILexicalBlock(scope: !3030, file: !2, line: 1516, column: 17)
!3030 = distinct !DILexicalBlock(scope: !3024, file: !2, line: 1512, column: 33)
!3031 = !DILocation(line: 1516, column: 18, scope: !3029, atomGroup: 36, atomRank: 2)
!3032 = !DILocation(line: 1516, column: 17, scope: !3029, atomGroup: 36, atomRank: 1)
!3033 = !DILocation(line: 1521, column: 18, scope: !3034)
!3034 = distinct !DILexicalBlock(scope: !3030, file: !2, line: 1521, column: 17)
!3035 = !DILocation(line: 1521, column: 18, scope: !3034, atomGroup: 39, atomRank: 2)
!3036 = !DILocation(line: 1521, column: 17, scope: !3034, atomGroup: 39, atomRank: 1)
!3037 = !DILocation(line: 1527, column: 13, scope: !2907, atomGroup: 42, atomRank: 2)
!3038 = !DILocation(line: 1527, column: 5, scope: !2907, atomGroup: 42, atomRank: 1)
!3039 = !DILocation(line: 1529, column: 35, scope: !2926)
!3040 = !DILocation(line: 1529, column: 35, scope: !2926, atomGroup: 43, atomRank: 2)
!3041 = !DILocation(line: 0, scope: !2926)
!3042 = !DILocation(line: 1530, column: 9, scope: !2927, atomGroup: 45, atomRank: 1)
!3043 = !DILocation(line: 0, scope: !2927)
!3044 = !DILocation(line: 1535, column: 5, scope: !2907)
!3045 = !DILocation(line: 1536, column: 5, scope: !2907)
!3046 = !DILocation(line: 1537, column: 9, scope: !3047, atomGroup: 47, atomRank: 1)
!3047 = distinct !DILexicalBlock(scope: !2907, file: !2, line: 1537, column: 9)
!3048 = !DILocation(line: 1538, column: 9, scope: !3049)
!3049 = distinct !DILexicalBlock(scope: !3047, file: !2, line: 1537, column: 18)
!3050 = !DILocation(line: 1539, column: 5, scope: !3049)
!3051 = !DILocation(line: 1540, column: 17, scope: !2907, atomGroup: 48, atomRank: 3)
!3052 = !DILocation(line: 1541, column: 11, scope: !2907, atomGroup: 49, atomRank: 2)
!3053 = !DILocation(line: 1542, column: 13, scope: !2932, atomGroup: 50, atomRank: 2)
!3054 = !DILocation(line: 1542, column: 13, scope: !2932, atomGroup: 50, atomRank: 1)
!3055 = !DILocation(line: 1543, column: 36, scope: !2930)
!3056 = !DILocation(line: 1543, column: 57, scope: !2930, atomGroup: 51, atomRank: 2)
!3057 = !DILocation(line: 0, scope: !2930)
!3058 = !DILocation(line: 1543, column: 94, scope: !2930, atomGroup: 52, atomRank: 2)
!3059 = !DILocation(line: 1543, column: 117, scope: !2930)
!3060 = !DILocation(line: 1543, column: 107, scope: !2930)
!3061 = !DILocation(line: 1544, column: 5, scope: !2931)
!3062 = !DILocation(line: 1545, column: 26, scope: !3063)
!3063 = distinct !DILexicalBlock(scope: !2932, file: !2, line: 1544, column: 12)
!3064 = !DILocation(line: 1545, column: 20, scope: !3063)
!3065 = !DILocation(line: 1545, column: 58, scope: !3063)
!3066 = !DILocation(line: 1545, column: 9, scope: !3063)
!3067 = !DILocation(line: 1547, column: 5, scope: !2907)
!3068 = !DILocation(line: 1548, column: 25, scope: !2907)
!3069 = !DILocation(line: 1548, column: 5, scope: !2907)
!3070 = !DILocation(line: 1549, column: 5, scope: !2907, atomGroup: 53, atomRank: 1)
!3071 = !DILocation(line: 1550, column: 1, scope: !2907, atomGroup: 54, atomRank: 1)
!3072 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !2, file: !2, line: 74, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3073 = !DISubprogram(name: "Vec4_Scale", scope: !2, file: !2, line: 53, type: !3074, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3074 = !DISubroutineType(types: !3075)
!3075 = !{null, !595, !595, !85}
!3076 = distinct !DISubprogram(name: "BtlColl_TryReflect", scope: !2, file: !2, line: 1553, type: !2544, scopeLine: 1553, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3077, keyInstructions: true)
!3077 = !{!3078, !3079, !3080, !3081, !3082, !3083, !3086, !3087, !3090, !3091, !3095}
!3078 = !DILocalVariable(name: "objId", arg: 1, scope: !3076, file: !2, line: 1553, type: !13)
!3079 = !DILocalVariable(name: "hit", arg: 2, scope: !3076, file: !2, line: 1553, type: !551)
!3080 = !DILocalVariable(name: "chr", scope: !3076, file: !2, line: 1557, type: !605)
!3081 = !DILocalVariable(name: "vel", scope: !3076, file: !2, line: 1558, type: !2824)
!3082 = !DILocalVariable(name: "len", scope: !3076, file: !2, line: 1559, type: !85)
!3083 = !DILocalVariable(name: "__r2l94", scope: !3084, file: !2, line: 1583, type: !85)
!3084 = distinct !DILexicalBlock(scope: !3085, file: !2, line: 1583, column: 10)
!3085 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1583, column: 9)
!3086 = !DILocalVariable(name: "__r2l95", scope: !3084, file: !2, line: 1583, type: !605)
!3087 = !DILocalVariable(name: "__r2l96", scope: !3088, file: !2, line: 1588, type: !15)
!3088 = distinct !DILexicalBlock(scope: !3089, file: !2, line: 1588, column: 10)
!3089 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1586, column: 43)
!3090 = !DILocalVariable(name: "__r2l97", scope: !3088, file: !2, line: 1588, type: !605)
!3091 = !DILocalVariable(name: "__r2l98", scope: !3092, file: !2, line: 1598, type: !595)
!3092 = distinct !DILexicalBlock(scope: !3093, file: !2, line: 1598, column: 10)
!3093 = distinct !DILexicalBlock(scope: !3094, file: !2, line: 1597, column: 30)
!3094 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1597, column: 9)
!3095 = !DILocalVariable(name: "__r2l99", scope: !3092, file: !2, line: 1598, type: !2824)
!3096 = !DILocation(line: 0, scope: !3076)
!3097 = !DILocation(line: 0, scope: !2936, inlinedAt: !3098)
!3098 = distinct !DILocation(line: 1555, column: 8, scope: !3099)
!3099 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1555, column: 8)
!3100 = !DILocation(line: 1450, column: 13, scope: !2944, inlinedAt: !3098)
!3101 = !DILocation(line: 1450, column: 17, scope: !2944, inlinedAt: !3098, atomGroup: 1, atomRank: 2)
!3102 = !DILocation(line: 1450, column: 20, scope: !2944, inlinedAt: !3098, atomGroup: 1, atomRank: 1)
!3103 = !DILocation(line: 1450, column: 28, scope: !2944, inlinedAt: !3098)
!3104 = !DILocation(line: 1450, column: 23, scope: !2944, inlinedAt: !3098, atomGroup: 2, atomRank: 2)
!3105 = !DILocation(line: 1450, column: 31, scope: !2944, inlinedAt: !3098, atomGroup: 2, atomRank: 1)
!3106 = !DILocation(line: 1450, column: 38, scope: !2944, inlinedAt: !3098)
!3107 = !DILocation(line: 1450, column: 43, scope: !2944, inlinedAt: !3098, atomGroup: 3, atomRank: 2)
!3108 = !DILocation(line: 1450, column: 31, scope: !2944, inlinedAt: !3098, atomGroup: 3, atomRank: 1)
!3109 = !DILocation(line: 1451, column: 59, scope: !2936, inlinedAt: !3098)
!3110 = !DILocation(line: 1451, column: 49, scope: !2936, inlinedAt: !3098)
!3111 = !DILocation(line: 1451, column: 12, scope: !2936, inlinedAt: !3098, atomGroup: 5, atomRank: 2)
!3112 = !DILocation(line: 1555, column: 8, scope: !3099, atomGroup: 1, atomRank: 2)
!3113 = !DILocation(line: 1555, column: 8, scope: !3099, atomGroup: 1, atomRank: 1)
!3114 = !DILocation(line: 1561, column: 11, scope: !3076, atomGroup: 3, atomRank: 3)
!3115 = !DILocation(line: 1561, column: 11, scope: !3076, atomGroup: 3, atomRank: 2)
!3116 = !DILocation(line: 1562, column: 13, scope: !3117, atomGroup: 4, atomRank: 2)
!3117 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1562, column: 9)
!3118 = !DILocation(line: 1562, column: 13, scope: !3117, atomGroup: 4, atomRank: 1)
!3119 = !DILocation(line: 1565, column: 14, scope: !3120)
!3120 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1565, column: 9)
!3121 = !DILocation(line: 1565, column: 19, scope: !3120, atomGroup: 6, atomRank: 2)
!3122 = !DILocation(line: 1565, column: 19, scope: !3120, atomGroup: 6, atomRank: 1)
!3123 = !DILocation(line: 1568, column: 14, scope: !3124)
!3124 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1568, column: 9)
!3125 = !DILocation(line: 1568, column: 20, scope: !3124, atomGroup: 8, atomRank: 2)
!3126 = !DILocation(line: 1568, column: 20, scope: !3124, atomGroup: 8, atomRank: 1)
!3127 = !DILocation(line: 1571, column: 14, scope: !3128)
!3128 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1571, column: 9)
!3129 = !DILocation(line: 1571, column: 18, scope: !3128, atomGroup: 10, atomRank: 2)
!3130 = !DILocation(line: 1571, column: 18, scope: !3128, atomGroup: 10, atomRank: 1)
!3131 = !DILocation(line: 1574, column: 9, scope: !3132)
!3132 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1574, column: 9)
!3133 = !DILocation(line: 1574, column: 39, scope: !3132)
!3134 = !DILocation(line: 1574, column: 39, scope: !3132, atomGroup: 12, atomRank: 2)
!3135 = !DILocation(line: 1574, column: 39, scope: !3132, atomGroup: 12, atomRank: 1)
!3136 = !DILocation(line: 1577, column: 10, scope: !3137)
!3137 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1577, column: 9)
!3138 = !DILocation(line: 1577, column: 10, scope: !3137, atomGroup: 14, atomRank: 2)
!3139 = !DILocation(line: 1577, column: 9, scope: !3137, atomGroup: 14, atomRank: 1)
!3140 = !DILocation(line: 1580, column: 10, scope: !3141)
!3141 = distinct !DILexicalBlock(scope: !3076, file: !2, line: 1580, column: 9)
!3142 = !DILocation(line: 1580, column: 10, scope: !3141, atomGroup: 16, atomRank: 2)
!3143 = !DILocation(line: 1580, column: 9, scope: !3141, atomGroup: 16, atomRank: 1)
!3144 = !DILocation(line: 1583, column: 35, scope: !3084, atomGroup: 18, atomRank: 2)
!3145 = !DILocation(line: 0, scope: !3084)
!3146 = !DILocation(line: 1583, column: 97, scope: !3084)
!3147 = !DILocation(line: 1583, column: 9, scope: !3085, atomGroup: 20, atomRank: 2)
!3148 = !DILocation(line: 1583, column: 9, scope: !3085, atomGroup: 20, atomRank: 1)
!3149 = !DILocation(line: 1586, column: 13, scope: !3076, atomGroup: 22, atomRank: 2)
!3150 = !DILocation(line: 1586, column: 5, scope: !3076, atomGroup: 22, atomRank: 1)
!3151 = !DILocation(line: 1588, column: 35, scope: !3088)
!3152 = !DILocation(line: 1588, column: 35, scope: !3088, atomGroup: 23, atomRank: 2)
!3153 = !DILocation(line: 0, scope: !3088)
!3154 = !DILocation(line: 1589, column: 9, scope: !3089, atomGroup: 25, atomRank: 1)
!3155 = !DILocation(line: 0, scope: !3089)
!3156 = !DILocation(line: 1594, column: 5, scope: !3076)
!3157 = !DILocation(line: 1595, column: 17, scope: !3076, atomGroup: 27, atomRank: 3)
!3158 = !DILocation(line: 1596, column: 11, scope: !3076, atomGroup: 28, atomRank: 2)
!3159 = !DILocation(line: 1597, column: 13, scope: !3094, atomGroup: 29, atomRank: 2)
!3160 = !DILocation(line: 1597, column: 13, scope: !3094, atomGroup: 29, atomRank: 1)
!3161 = !DILocation(line: 1598, column: 36, scope: !3092)
!3162 = !DILocation(line: 1598, column: 57, scope: !3092, atomGroup: 30, atomRank: 2)
!3163 = !DILocation(line: 0, scope: !3092)
!3164 = !DILocation(line: 1598, column: 94, scope: !3092, atomGroup: 31, atomRank: 2)
!3165 = !DILocation(line: 1598, column: 117, scope: !3092)
!3166 = !DILocation(line: 1598, column: 107, scope: !3092)
!3167 = !DILocation(line: 1599, column: 5, scope: !3093)
!3168 = !DILocation(line: 1600, column: 26, scope: !3169)
!3169 = distinct !DILexicalBlock(scope: !3094, file: !2, line: 1599, column: 12)
!3170 = !DILocation(line: 1600, column: 20, scope: !3169)
!3171 = !DILocation(line: 1600, column: 58, scope: !3169)
!3172 = !DILocation(line: 1600, column: 9, scope: !3169)
!3173 = !DILocation(line: 1602, column: 5, scope: !3076)
!3174 = !DILocation(line: 1603, column: 25, scope: !3076)
!3175 = !DILocation(line: 1603, column: 5, scope: !3076)
!3176 = !DILocation(line: 1604, column: 5, scope: !3076, atomGroup: 32, atomRank: 1)
!3177 = !DILocation(line: 1605, column: 1, scope: !3076, atomGroup: 33, atomRank: 1)
!3178 = distinct !DISubprogram(name: "BtlColl_TryAbsorb", scope: !2, file: !2, line: 1608, type: !2544, scopeLine: 1608, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3179, keyInstructions: true)
!3179 = !{!3180, !3181, !3182, !3183, !3184, !3185, !3186, !3187, !3188, !3191}
!3180 = !DILocalVariable(name: "objId", arg: 1, scope: !3178, file: !2, line: 1608, type: !13)
!3181 = !DILocalVariable(name: "hit", arg: 2, scope: !3178, file: !2, line: 1608, type: !551)
!3182 = !DILocalVariable(name: "chr", scope: !3178, file: !2, line: 1609, type: !605)
!3183 = !DILocalVariable(name: "atk", scope: !3178, file: !2, line: 1610, type: !605)
!3184 = !DILocalVariable(name: "slot", scope: !3178, file: !2, line: 1611, type: !13)
!3185 = !DILocalVariable(name: "amount", scope: !3178, file: !2, line: 1612, type: !13)
!3186 = !DILocalVariable(name: "alt", scope: !3178, file: !2, line: 1613, type: !13)
!3187 = !DILocalVariable(name: "n", scope: !3178, file: !2, line: 1614, type: !13)
!3188 = !DILocalVariable(name: "__r2l100", scope: !3189, file: !2, line: 1638, type: !85)
!3189 = distinct !DILexicalBlock(scope: !3190, file: !2, line: 1638, column: 10)
!3190 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1638, column: 9)
!3191 = !DILocalVariable(name: "__r2l101", scope: !3189, file: !2, line: 1638, type: !605)
!3192 = !DILocation(line: 0, scope: !3178)
!3193 = !DILocation(line: 1616, column: 11, scope: !3178, atomGroup: 3, atomRank: 3)
!3194 = !DILocation(line: 1616, column: 11, scope: !3178, atomGroup: 3, atomRank: 2)
!3195 = !DILocation(line: 1617, column: 13, scope: !3196, atomGroup: 4, atomRank: 2)
!3196 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1617, column: 9)
!3197 = !DILocation(line: 1617, column: 13, scope: !3196, atomGroup: 4, atomRank: 1)
!3198 = !DILocation(line: 1620, column: 14, scope: !3199)
!3199 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1620, column: 9)
!3200 = !DILocation(line: 1620, column: 20, scope: !3199, atomGroup: 6, atomRank: 2)
!3201 = !DILocation(line: 1620, column: 20, scope: !3199, atomGroup: 6, atomRank: 1)
!3202 = !DILocation(line: 1623, column: 10, scope: !3203)
!3203 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1623, column: 9)
!3204 = !DILocation(line: 1623, column: 10, scope: !3203, atomGroup: 8, atomRank: 2)
!3205 = !DILocation(line: 1623, column: 9, scope: !3203, atomGroup: 8, atomRank: 1)
!3206 = !DILocation(line: 1624, column: 13, scope: !3207)
!3207 = distinct !DILexicalBlock(scope: !3208, file: !2, line: 1624, column: 13)
!3208 = distinct !DILexicalBlock(scope: !3203, file: !2, line: 1623, column: 39)
!3209 = !DILocation(line: 1624, column: 13, scope: !3207, atomGroup: 9, atomRank: 2)
!3210 = !DILocation(line: 1624, column: 13, scope: !3207, atomGroup: 9, atomRank: 1)
!3211 = !DILocation(line: 1625, column: 22, scope: !3212)
!3212 = distinct !DILexicalBlock(scope: !3213, file: !2, line: 1625, column: 17)
!3213 = distinct !DILexicalBlock(scope: !3207, file: !2, line: 1624, column: 42)
!3214 = !DILocation(line: 1625, column: 30, scope: !3212, atomGroup: 10, atomRank: 2)
!3215 = !DILocation(line: 1625, column: 30, scope: !3212, atomGroup: 10, atomRank: 1)
!3216 = !DILocation(line: 1626, column: 21, scope: !3217)
!3217 = distinct !DILexicalBlock(scope: !3218, file: !2, line: 1626, column: 21)
!3218 = distinct !DILexicalBlock(scope: !3212, file: !2, line: 1625, column: 35)
!3219 = !DILocation(line: 1626, column: 44, scope: !3217)
!3220 = !DILocation(line: 1626, column: 44, scope: !3217, atomGroup: 11, atomRank: 2)
!3221 = !DILocation(line: 1626, column: 44, scope: !3217, atomGroup: 11, atomRank: 1)
!3222 = !DILocation(line: 1627, column: 32, scope: !3223)
!3223 = distinct !DILexicalBlock(scope: !3217, file: !2, line: 1626, column: 49)
!3224 = !DILocation(line: 1627, column: 37, scope: !3223, atomGroup: 12, atomRank: 3)
!3225 = !DILocation(line: 1631, column: 13, scope: !3226, atomGroup: 13, atomRank: 1)
!3226 = distinct !DILexicalBlock(scope: !3208, file: !2, line: 1631, column: 13)
!3227 = !DILocation(line: 1635, column: 10, scope: !3228)
!3228 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1635, column: 9)
!3229 = !DILocation(line: 1635, column: 10, scope: !3228, atomGroup: 15, atomRank: 2)
!3230 = !DILocation(line: 1635, column: 9, scope: !3228, atomGroup: 15, atomRank: 1)
!3231 = !DILocation(line: 1638, column: 36, scope: !3189, atomGroup: 17, atomRank: 2)
!3232 = !DILocation(line: 0, scope: !3189)
!3233 = !DILocation(line: 0, scope: !530, inlinedAt: !3234)
!3234 = distinct !DILocation(line: 1638, column: 99, scope: !3189)
!3235 = !DILocation(line: 296, column: 43, scope: !538, inlinedAt: !3234)
!3236 = !DILocation(line: 296, column: 68, scope: !538, inlinedAt: !3234)
!3237 = !DILocation(line: 296, column: 70, scope: !538, inlinedAt: !3234)
!3238 = !DILocation(line: 296, column: 25, scope: !538, inlinedAt: !3234)
!3239 = !DILocation(line: 296, column: 9, scope: !538, inlinedAt: !3234)
!3240 = !DILocation(line: 296, column: 78, scope: !538, inlinedAt: !3234, atomGroup: 1, atomRank: 2)
!3241 = !DILocation(line: 1638, column: 9, scope: !3190, atomGroup: 19, atomRank: 1)
!3242 = !DILocation(line: 1641, column: 14, scope: !3243)
!3243 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1641, column: 9)
!3244 = !DILocation(line: 1641, column: 19, scope: !3243, atomGroup: 21, atomRank: 2)
!3245 = !DILocation(line: 1641, column: 19, scope: !3243, atomGroup: 21, atomRank: 1)
!3246 = !DILocation(line: 1642, column: 13, scope: !3247)
!3247 = distinct !DILexicalBlock(scope: !3248, file: !2, line: 1642, column: 13)
!3248 = distinct !DILexicalBlock(scope: !3243, file: !2, line: 1641, column: 25)
!3249 = !DILocation(line: 1642, column: 43, scope: !3247)
!3250 = !DILocation(line: 1642, column: 43, scope: !3247, atomGroup: 22, atomRank: 2)
!3251 = !DILocation(line: 1642, column: 43, scope: !3247, atomGroup: 22, atomRank: 1)
!3252 = !DILocation(line: 1645, column: 17, scope: !3248, atomGroup: 24, atomRank: 2)
!3253 = !DILocation(line: 1645, column: 9, scope: !3248, atomGroup: 24, atomRank: 1)
!3254 = !DILocation(line: 1649, column: 18, scope: !3248)
!3255 = !DILocation(line: 1649, column: 49, scope: !3248, atomGroup: 26, atomRank: 2)
!3256 = !DILocation(line: 1650, column: 5, scope: !3248)
!3257 = !DILocation(line: 1651, column: 18, scope: !3258)
!3258 = distinct !DILexicalBlock(scope: !3259, file: !2, line: 1651, column: 13)
!3259 = distinct !DILexicalBlock(scope: !3243, file: !2, line: 1650, column: 12)
!3260 = !DILocation(line: 1651, column: 24, scope: !3258, atomGroup: 27, atomRank: 2)
!3261 = !DILocation(line: 1651, column: 24, scope: !3258, atomGroup: 27, atomRank: 1)
!3262 = !DILocation(line: 1654, column: 28, scope: !3259)
!3263 = !DILocation(line: 1654, column: 28, scope: !3259, atomGroup: 29, atomRank: 2)
!3264 = !DILocation(line: 1655, column: 39, scope: !3259)
!3265 = !DILocation(line: 1655, column: 15, scope: !3259, atomGroup: 30, atomRank: 3)
!3266 = !DILocation(line: 1656, column: 9, scope: !3259, atomGroup: 31, atomRank: 1)
!3267 = !DILocation(line: 1660, column: 19, scope: !3268)
!3268 = distinct !DILexicalBlock(scope: !3269, file: !2, line: 1660, column: 17)
!3269 = distinct !DILexicalBlock(scope: !3259, file: !2, line: 1656, column: 23)
!3270 = !DILocation(line: 1660, column: 48, scope: !3268)
!3271 = !DILocation(line: 1660, column: 48, scope: !3268, atomGroup: 33, atomRank: 2)
!3272 = !DILocation(line: 1660, column: 17, scope: !3268, atomGroup: 33, atomRank: 1)
!3273 = !DILocation(line: 1663, column: 22, scope: !3269, atomGroup: 35, atomRank: 2)
!3274 = !DILocation(line: 1664, column: 17, scope: !3269, atomGroup: 36, atomRank: 2)
!3275 = !DILocation(line: 1665, column: 18, scope: !3269)
!3276 = !DILocation(line: 1665, column: 15, scope: !3269, atomGroup: 37, atomRank: 2)
!3277 = !DILocation(line: 1666, column: 19, scope: !3278, atomGroup: 38, atomRank: 2)
!3278 = distinct !DILexicalBlock(scope: !3269, file: !2, line: 1666, column: 17)
!3279 = !DILocation(line: 1666, column: 19, scope: !3278, atomGroup: 38, atomRank: 1)
!3280 = !DILocation(line: 1667, column: 24, scope: !3281, atomGroup: 39, atomRank: 2)
!3281 = distinct !DILexicalBlock(scope: !3278, file: !2, line: 1666, column: 25)
!3282 = !DILocation(line: 1668, column: 13, scope: !3281)
!3283 = !DILocation(line: 1672, column: 5, scope: !3178)
!3284 = !DILocation(line: 1673, column: 9, scope: !3285)
!3285 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1673, column: 9)
!3286 = !DILocation(line: 1673, column: 38, scope: !3285, atomGroup: 41, atomRank: 2)
!3287 = !DILocation(line: 1673, column: 38, scope: !3285, atomGroup: 41, atomRank: 1)
!3288 = !DILocation(line: 1674, column: 14, scope: !3289)
!3289 = distinct !DILexicalBlock(scope: !3290, file: !2, line: 1674, column: 13)
!3290 = distinct !DILexicalBlock(scope: !3285, file: !2, line: 1673, column: 48)
!3291 = !DILocation(line: 1674, column: 14, scope: !3289, atomGroup: 42, atomRank: 2)
!3292 = !DILocation(line: 1674, column: 13, scope: !3289, atomGroup: 42, atomRank: 1)
!3293 = !DILocation(line: 1675, column: 47, scope: !3294)
!3294 = distinct !DILexicalBlock(scope: !3289, file: !2, line: 1674, column: 40)
!3295 = !DILocation(line: 1675, column: 55, scope: !3294)
!3296 = !DILocation(line: 1675, column: 13, scope: !3294)
!3297 = !DILocation(line: 1676, column: 9, scope: !3294)
!3298 = !DILocation(line: 1678, column: 5, scope: !3178)
!3299 = !DILocation(line: 1679, column: 9, scope: !3300, atomGroup: 43, atomRank: 1)
!3300 = distinct !DILexicalBlock(scope: !3178, file: !2, line: 1679, column: 9)
!3301 = !DILocation(line: 1680, column: 9, scope: !3302)
!3302 = distinct !DILexicalBlock(scope: !3300, file: !2, line: 1679, column: 14)
!3303 = !DILocation(line: 1681, column: 5, scope: !3302)
!3304 = !DILocation(line: 1683, column: 1, scope: !3178, atomGroup: 45, atomRank: 1)
!3305 = !DISubprogram(name: "BtlKiBlast_GetKiCostOfHit", scope: !2, file: !2, line: 98, type: !903, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3306 = !DISubprogram(name: "BtlSuper_GetKiCost", scope: !2, file: !2, line: 126, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3307 = !DISubprogram(name: "BtlSuper_GetShots", scope: !2, file: !2, line: 112, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3308 = !DISubprogram(name: "BtlSuper_GetHitsB", scope: !2, file: !2, line: 113, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3309 = !DISubprogram(name: "BtlMember_AddKi", scope: !2, file: !2, line: 67, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3310 = !DISubprogram(name: "BtlMember_AddMaxPower", scope: !2, file: !2, line: 69, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3311 = distinct !DISubprogram(name: "BtlColl_TryGuard", scope: !2, file: !2, line: 1687, type: !2544, scopeLine: 1687, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3312, keyInstructions: true)
!3312 = !{!3313, !3314, !3315, !3316}
!3313 = !DILocalVariable(name: "objId", arg: 1, scope: !3311, file: !2, line: 1687, type: !13)
!3314 = !DILocalVariable(name: "hit", arg: 2, scope: !3311, file: !2, line: 1687, type: !551)
!3315 = !DILocalVariable(name: "chr", scope: !3311, file: !2, line: 1688, type: !605)
!3316 = !DILocalVariable(name: "ret", scope: !3311, file: !2, line: 1689, type: !13)
!3317 = !DILocation(line: 0, scope: !3311)
!3318 = !DILocation(line: 1691, column: 11, scope: !3311, atomGroup: 2, atomRank: 3)
!3319 = !DILocation(line: 1691, column: 11, scope: !3311, atomGroup: 2, atomRank: 2)
!3320 = !DILocation(line: 1692, column: 13, scope: !3321, atomGroup: 3, atomRank: 2)
!3321 = distinct !DILexicalBlock(scope: !3311, file: !2, line: 1692, column: 9)
!3322 = !DILocation(line: 1692, column: 13, scope: !3321, atomGroup: 3, atomRank: 1)
!3323 = !DILocation(line: 1695, column: 9, scope: !3324)
!3324 = distinct !DILexicalBlock(scope: !3311, file: !2, line: 1695, column: 9)
!3325 = !DILocation(line: 1695, column: 9, scope: !3324, atomGroup: 5, atomRank: 2)
!3326 = !DILocation(line: 1695, column: 9, scope: !3324, atomGroup: 5, atomRank: 1)
!3327 = !DILocation(line: 1698, column: 14, scope: !3328)
!3328 = distinct !DILexicalBlock(scope: !3311, file: !2, line: 1698, column: 9)
!3329 = !DILocation(line: 1698, column: 19, scope: !3328, atomGroup: 7, atomRank: 2)
!3330 = !DILocation(line: 1698, column: 19, scope: !3328, atomGroup: 7, atomRank: 1)
!3331 = !DILocation(line: 1699, column: 15, scope: !3332, atomGroup: 8, atomRank: 2)
!3332 = distinct !DILexicalBlock(scope: !3328, file: !2, line: 1698, column: 25)
!3333 = !DILocation(line: 1700, column: 5, scope: !3332)
!3334 = !DILocation(line: 1700, column: 21, scope: !3335)
!3335 = distinct !DILexicalBlock(scope: !3328, file: !2, line: 1700, column: 16)
!3336 = !DILocation(line: 1700, column: 27, scope: !3335, atomGroup: 9, atomRank: 2)
!3337 = !DILocation(line: 1700, column: 27, scope: !3335, atomGroup: 9, atomRank: 1)
!3338 = !DILocation(line: 1701, column: 29, scope: !3339)
!3339 = distinct !DILexicalBlock(scope: !3335, file: !2, line: 1700, column: 33)
!3340 = !DILocation(line: 1701, column: 29, scope: !3339, atomGroup: 10, atomRank: 2)
!3341 = !DILocation(line: 1701, column: 9, scope: !3339, atomGroup: 10, atomRank: 1)
!3342 = !DILocation(line: 1703, column: 19, scope: !3343, atomGroup: 11, atomRank: 2)
!3343 = distinct !DILexicalBlock(scope: !3339, file: !2, line: 1701, column: 35)
!3344 = !DILocation(line: 1704, column: 13, scope: !3343, atomGroup: 12, atomRank: 1)
!3345 = !DILocation(line: 1706, column: 19, scope: !3343, atomGroup: 13, atomRank: 2)
!3346 = !DILocation(line: 1707, column: 13, scope: !3343, atomGroup: 14, atomRank: 1)
!3347 = !DILocation(line: 1711, column: 1, scope: !3311, atomGroup: 16, atomRank: 1)
!3348 = distinct !DISubprogram(name: "BtlColl_Hit", scope: !2, file: !2, line: 1715, type: !2544, scopeLine: 1715, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3349, keyInstructions: true)
!3349 = !{!3350, !3351, !3352, !3353}
!3350 = !DILocalVariable(name: "objId", arg: 1, scope: !3348, file: !2, line: 1715, type: !13)
!3351 = !DILocalVariable(name: "hit", arg: 2, scope: !3348, file: !2, line: 1715, type: !551)
!3352 = !DILocalVariable(name: "chr", scope: !3348, file: !2, line: 1716, type: !605)
!3353 = !DILocalVariable(name: "ret", scope: !3348, file: !2, line: 1717, type: !13)
!3354 = !DILocation(line: 0, scope: !3348)
!3355 = !DILocation(line: 1719, column: 11, scope: !3348, atomGroup: 2, atomRank: 3)
!3356 = !DILocation(line: 1719, column: 11, scope: !3348, atomGroup: 2, atomRank: 2)
!3357 = !DILocation(line: 1720, column: 13, scope: !3358, atomGroup: 3, atomRank: 2)
!3358 = distinct !DILexicalBlock(scope: !3348, file: !2, line: 1720, column: 9)
!3359 = !DILocation(line: 1720, column: 13, scope: !3358, atomGroup: 3, atomRank: 1)
!3360 = !DILocation(line: 1727, column: 40, scope: !3361)
!3361 = distinct !DILexicalBlock(scope: !3362, file: !2, line: 1727, column: 9)
!3362 = distinct !DILexicalBlock(scope: !3348, file: !2, line: 1726, column: 5)
!3363 = !DILocation(line: 1727, column: 9, scope: !3361)
!3364 = !DILocation(line: 1727, column: 9, scope: !3361, atomGroup: 5, atomRank: 2)
!3365 = !DILocation(line: 1727, column: 9, scope: !3361, atomGroup: 5, atomRank: 1)
!3366 = !DILocation(line: 1729, column: 18, scope: !3348)
!3367 = !DILocation(line: 1729, column: 24, scope: !3348, atomGroup: 7, atomRank: 2)
!3368 = !DILocation(line: 1729, column: 5, scope: !3348, atomGroup: 7, atomRank: 1)
!3369 = !DILocation(line: 1729, column: 5, scope: !3348, atomGroup: 115, atomRank: 1)
!3370 = !DILocation(line: 1748, column: 14, scope: !3371)
!3371 = distinct !DILexicalBlock(scope: !3348, file: !2, line: 1748, column: 9)
!3372 = !DILocation(line: 1748, column: 19, scope: !3371, atomGroup: 9, atomRank: 2)
!3373 = !DILocation(line: 1748, column: 19, scope: !3371, atomGroup: 9, atomRank: 1)
!3374 = !DILocation(line: 1749, column: 15, scope: !3375, atomGroup: 10, atomRank: 2)
!3375 = distinct !DILexicalBlock(scope: !3371, file: !2, line: 1748, column: 25)
!3376 = !DILocation(line: 1750, column: 5, scope: !3375)
!3377 = !DILocation(line: 1750, column: 21, scope: !3378)
!3378 = distinct !DILexicalBlock(scope: !3371, file: !2, line: 1750, column: 16)
!3379 = !DILocation(line: 1750, column: 27, scope: !3378, atomGroup: 11, atomRank: 2)
!3380 = !DILocation(line: 1750, column: 27, scope: !3378, atomGroup: 11, atomRank: 1)
!3381 = !DILocation(line: 1751, column: 29, scope: !3382)
!3382 = distinct !DILexicalBlock(scope: !3378, file: !2, line: 1750, column: 33)
!3383 = !DILocation(line: 1751, column: 29, scope: !3382, atomGroup: 12, atomRank: 2)
!3384 = !DILocation(line: 1751, column: 9, scope: !3382, atomGroup: 12, atomRank: 1)
!3385 = !DILocation(line: 1754, column: 19, scope: !3386, atomGroup: 13, atomRank: 2)
!3386 = distinct !DILexicalBlock(scope: !3382, file: !2, line: 1751, column: 35)
!3387 = !DILocation(line: 1755, column: 13, scope: !3386, atomGroup: 14, atomRank: 1)
!3388 = !DILocation(line: 1758, column: 19, scope: !3386, atomGroup: 15, atomRank: 2)
!3389 = !DILocation(line: 1759, column: 13, scope: !3386, atomGroup: 16, atomRank: 1)
!3390 = !DILocation(line: 1761, column: 19, scope: !3386, atomGroup: 17, atomRank: 2)
!3391 = !DILocation(line: 1762, column: 13, scope: !3386, atomGroup: 18, atomRank: 1)
!3392 = !DILocation(line: 1765, column: 9, scope: !3393, atomGroup: 19, atomRank: 2)
!3393 = distinct !DILexicalBlock(scope: !3348, file: !2, line: 1765, column: 9)
!3394 = !DILocation(line: 1765, column: 9, scope: !3393, atomGroup: 19, atomRank: 1)
!3395 = !DILocation(line: 1766, column: 50, scope: !3396)
!3396 = distinct !DILexicalBlock(scope: !3393, file: !2, line: 1765, column: 14)
!3397 = !DILocation(line: 1766, column: 33, scope: !3396)
!3398 = !DILocation(line: 1766, column: 9, scope: !3396)
!3399 = !DILocation(line: 1767, column: 5, scope: !3396)
!3400 = !DILocation(line: 1769, column: 1, scope: !3348, atomGroup: 21, atomRank: 1)
!3401 = !DISubprogram(name: "Port_StoryShieldBystander", scope: !2, file: !2, line: 1726, type: !2224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3402 = distinct !DISubprogram(name: "BtlColl_PlayContactSound", scope: !2, file: !2, line: 1772, type: !3403, scopeLine: 1772, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3405, keyInstructions: true)
!3403 = !DISubroutineType(types: !3404)
!3404 = !{null, !551}
!3405 = !{!3406, !3407, !3408, !3409, !3410, !3416, !3417, !3419}
!3406 = !DILocalVariable(name: "hit", arg: 1, scope: !3402, file: !2, line: 1772, type: !551)
!3407 = !DILocalVariable(name: "atk", scope: !3402, file: !2, line: 1773, type: !605)
!3408 = !DILocalVariable(name: "slot", scope: !3402, file: !2, line: 1774, type: !13)
!3409 = !DILocalVariable(name: "sound", scope: !3402, file: !2, line: 1775, type: !13)
!3410 = !DILocalVariable(name: "__r2l102", scope: !3411, file: !2, line: 1800, type: !13)
!3411 = distinct !DILexicalBlock(scope: !3412, file: !2, line: 1800, column: 18)
!3412 = distinct !DILexicalBlock(scope: !3413, file: !2, line: 1798, column: 27)
!3413 = distinct !DILexicalBlock(scope: !3414, file: !2, line: 1795, column: 30)
!3414 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1795, column: 13)
!3415 = distinct !DILexicalBlock(scope: !3402, file: !2, line: 1777, column: 24)
!3416 = !DILocalVariable(name: "__r2l103", scope: !3411, file: !2, line: 1800, type: !551)
!3417 = !DILocalVariable(name: "__r2l104", scope: !3418, file: !2, line: 1803, type: !13)
!3418 = distinct !DILexicalBlock(scope: !3412, file: !2, line: 1803, column: 18)
!3419 = !DILocalVariable(name: "__r2l105", scope: !3418, file: !2, line: 1803, type: !551)
!3420 = !DILocation(line: 0, scope: !3402)
!3421 = !DILocation(line: 1777, column: 18, scope: !3402)
!3422 = !DILocation(line: 1777, column: 18, scope: !3402, atomGroup: 1, atomRank: 2)
!3423 = !DILocation(line: 1777, column: 5, scope: !3402, atomGroup: 1, atomRank: 1)
!3424 = !DILocation(line: 1779, column: 17, scope: !3415, atomGroup: 2, atomRank: 2)
!3425 = !DILocation(line: 1779, column: 9, scope: !3415, atomGroup: 2, atomRank: 1)
!3426 = !DILocation(line: 1784, column: 21, scope: !3427)
!3427 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1779, column: 47)
!3428 = !DILocation(line: 1784, column: 21, scope: !3427, atomGroup: 5, atomRank: 2)
!3429 = !DILocation(line: 1785, column: 13, scope: !3427, atomGroup: 6, atomRank: 1)
!3430 = !DILocation(line: 1787, column: 21, scope: !3427)
!3431 = !DILocation(line: 1787, column: 21, scope: !3427, atomGroup: 7, atomRank: 2)
!3432 = !DILocation(line: 1788, column: 13, scope: !3427, atomGroup: 8, atomRank: 1)
!3433 = !DILocation(line: 0, scope: !3427)
!3434 = !DILocation(line: 1791, column: 40, scope: !3435)
!3435 = distinct !DILexicalBlock(scope: !3436, file: !2, line: 1790, column: 25)
!3436 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 1790, column: 13)
!3437 = !DILocation(line: 1791, column: 13, scope: !3435)
!3438 = !DILocation(line: 1792, column: 9, scope: !3435)
!3439 = !DILocation(line: 1795, column: 18, scope: !3414)
!3440 = !DILocation(line: 1795, column: 24, scope: !3414, atomGroup: 11, atomRank: 2)
!3441 = !DILocation(line: 1795, column: 24, scope: !3414, atomGroup: 11, atomRank: 1)
!3442 = !DILocation(line: 1796, column: 43, scope: !3413)
!3443 = !DILocation(line: 1796, column: 19, scope: !3413, atomGroup: 12, atomRank: 3)
!3444 = !DILocation(line: 1797, column: 25, scope: !3413)
!3445 = !DILocation(line: 1797, column: 32, scope: !3413)
!3446 = !DILocation(line: 1797, column: 32, scope: !3413, atomGroup: 13, atomRank: 2)
!3447 = !DILocation(line: 1798, column: 13, scope: !3413, atomGroup: 14, atomRank: 1)
!3448 = !DILocation(line: 1800, column: 44, scope: !3411, atomGroup: 15, atomRank: 2)
!3449 = !DILocation(line: 0, scope: !3411)
!3450 = !DILocation(line: 1800, column: 108, scope: !3411)
!3451 = !DILocation(line: 1801, column: 17, scope: !3412, atomGroup: 17, atomRank: 1)
!3452 = !DILocation(line: 1803, column: 44, scope: !3418, atomGroup: 18, atomRank: 2)
!3453 = !DILocation(line: 0, scope: !3418)
!3454 = !DILocation(line: 1803, column: 111, scope: !3418)
!3455 = !DILocation(line: 1804, column: 17, scope: !3412, atomGroup: 20, atomRank: 1)
!3456 = !DILocation(line: 1809, column: 1, scope: !3402, atomGroup: 22, atomRank: 1)
!3457 = distinct !DISubprogram(name: "BtlColl_UpdateGround", scope: !2, file: !2, line: 1826, type: !522, scopeLine: 1826, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3458, keyInstructions: true)
!3458 = !{!3459, !3460, !3461, !3462, !3463, !3464, !3466, !3468, !3469, !3470, !3471, !3472, !3473}
!3459 = !DILocalVariable(name: "chr", arg: 1, scope: !3457, file: !2, line: 1826, type: !52)
!3460 = !DILocalVariable(name: "vel", scope: !3457, file: !2, line: 1827, type: !66)
!3461 = !DILocalVariable(name: "water", scope: !3457, file: !2, line: 1828, type: !85)
!3462 = !DILocalVariable(name: "landed", scope: !3457, file: !2, line: 1829, type: !13)
!3463 = !DILocalVariable(name: "obj", scope: !3457, file: !2, line: 1830, type: !1222)
!3464 = !DILocalVariable(name: "pose", scope: !3457, file: !2, line: 1831, type: !3465)
!3465 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!3466 = !DILocalVariable(name: "g", scope: !3457, file: !2, line: 1832, type: !3467)
!3467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1250, size: 32)
!3468 = !DILocalVariable(name: "margin", scope: !3457, file: !2, line: 1833, type: !85)
!3469 = !DILocalVariable(name: "floorY", scope: !3457, file: !2, line: 1834, type: !85)
!3470 = !DILocalVariable(name: "size", scope: !3457, file: !2, line: 1835, type: !85)
!3471 = !DILocalVariable(name: "lo", scope: !3457, file: !2, line: 1836, type: !85)
!3472 = !DILocalVariable(name: "hi", scope: !3457, file: !2, line: 1837, type: !85)
!3473 = !DILocalVariable(name: "action", scope: !3474, file: !2, line: 1904, type: !15)
!3474 = distinct !DILexicalBlock(scope: !3475, file: !2, line: 1903, column: 55)
!3475 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 1903, column: 17)
!3476 = distinct !DILexicalBlock(scope: !3477, file: !2, line: 1899, column: 31)
!3477 = distinct !DILexicalBlock(scope: !3478, file: !2, line: 1899, column: 13)
!3478 = distinct !DILexicalBlock(scope: !3479, file: !2, line: 1898, column: 41)
!3479 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1898, column: 9)
!3480 = distinct !DIAssignID()
!3481 = !DILocation(line: 0, scope: !3457)
!3482 = distinct !DIAssignID()
!3483 = !DILocation(line: 1827, column: 5, scope: !3457)
!3484 = !DILocation(line: 1828, column: 5, scope: !3457)
!3485 = !DILocation(line: 1830, column: 39, scope: !3457, atomGroup: 2, atomRank: 3)
!3486 = !DILocation(line: 1830, column: 39, scope: !3457, atomGroup: 2, atomRank: 2)
!3487 = !DILocation(line: 1831, column: 41, scope: !3457, atomGroup: 3, atomRank: 3)
!3488 = !DILocation(line: 1831, column: 41, scope: !3457, atomGroup: 3, atomRank: 2)
!3489 = !DILocation(line: 1832, column: 46, scope: !3457)
!3490 = !DILocation(line: 1839, column: 5, scope: !3457)
!3491 = !DILocation(line: 1840, column: 16, scope: !3492)
!3492 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1840, column: 9)
!3493 = !DILocation(line: 1840, column: 18, scope: !3492, atomGroup: 5, atomRank: 2)
!3494 = !DILocation(line: 1840, column: 18, scope: !3492, atomGroup: 5, atomRank: 1)
!3495 = !DILocation(line: 1832, column: 52, scope: !3457, atomGroup: 4, atomRank: 2)
!3496 = !DILocation(line: 1842, column: 15, scope: !3497)
!3497 = distinct !DILexicalBlock(scope: !3492, file: !2, line: 1841, column: 12)
!3498 = !DILocation(line: 1842, column: 30, scope: !3497, atomGroup: 6, atomRank: 1)
!3499 = !DILocation(line: 1843, column: 15, scope: !3497)
!3500 = !DILocation(line: 1843, column: 30, scope: !3497)
!3501 = !DILocation(line: 1843, column: 30, scope: !3497, atomGroup: 7, atomRank: 1)
!3502 = !DILocation(line: 1844, column: 32, scope: !3497)
!3503 = !DILocation(line: 1844, column: 32, scope: !3497, atomGroup: 8, atomRank: 2)
!3504 = !DILocation(line: 1844, column: 15, scope: !3497)
!3505 = !DILocation(line: 1844, column: 27, scope: !3497, atomGroup: 8, atomRank: 1)
!3506 = !DILocation(line: 1846, column: 14, scope: !3457)
!3507 = !DILocation(line: 1846, column: 37, scope: !3457, atomGroup: 9, atomRank: 2)
!3508 = !DILocation(line: 1847, column: 10, scope: !3509)
!3509 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1847, column: 9)
!3510 = !DILocation(line: 1847, column: 10, scope: !3509, atomGroup: 10, atomRank: 2)
!3511 = !DILocation(line: 1847, column: 9, scope: !3509, atomGroup: 10, atomRank: 1)
!3512 = !DILocation(line: 1850, column: 9, scope: !3513)
!3513 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1850, column: 9)
!3514 = !DILocation(line: 1850, column: 9, scope: !3513, atomGroup: 12, atomRank: 2)
!3515 = !DILocation(line: 1850, column: 9, scope: !3513, atomGroup: 12, atomRank: 1)
!3516 = !DILocation(line: 1851, column: 18, scope: !3517)
!3517 = distinct !DILexicalBlock(scope: !3518, file: !2, line: 1851, column: 13)
!3518 = distinct !DILexicalBlock(scope: !3513, file: !2, line: 1850, column: 33)
!3519 = !DILocation(line: 1851, column: 24, scope: !3517)
!3520 = !DILocation(line: 1851, column: 24, scope: !3517, atomGroup: 13, atomRank: 2)
!3521 = !DILocation(line: 1851, column: 13, scope: !3517, atomGroup: 13, atomRank: 1)
!3522 = !DILocation(line: 1855, column: 9, scope: !3523)
!3523 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1855, column: 9)
!3524 = !DILocation(line: 1855, column: 9, scope: !3523, atomGroup: 15, atomRank: 2)
!3525 = !DILocation(line: 1858, column: 9, scope: !3526)
!3526 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1858, column: 9)
!3527 = !DILocation(line: 1858, column: 9, scope: !3526, atomGroup: 17, atomRank: 2)
!3528 = !DILocation(line: 1861, column: 9, scope: !3529)
!3529 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1861, column: 9)
!3530 = !DILocation(line: 1861, column: 9, scope: !3529, atomGroup: 19, atomRank: 2)
!3531 = !DILocation(line: 1861, column: 9, scope: !3529, atomGroup: 19, atomRank: 1)
!3532 = !DILocation(line: 1864, column: 30, scope: !3457)
!3533 = !DILocation(line: 1864, column: 46, scope: !3457)
!3534 = !DILocation(line: 1864, column: 32, scope: !3457, atomGroup: 21, atomRank: 2)
!3535 = !DILocation(line: 1865, column: 16, scope: !3536)
!3536 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1865, column: 9)
!3537 = !DILocation(line: 1865, column: 37, scope: !3536)
!3538 = !DILocation(line: 1865, column: 25, scope: !3536, atomGroup: 22, atomRank: 2)
!3539 = !DILocation(line: 1865, column: 25, scope: !3536, atomGroup: 22, atomRank: 1)
!3540 = !DILocation(line: 1866, column: 21, scope: !3541, atomGroup: 23, atomRank: 1)
!3541 = distinct !DILexicalBlock(scope: !3536, file: !2, line: 1865, column: 40)
!3542 = !DILocation(line: 1867, column: 17, scope: !3543)
!3543 = distinct !DILexicalBlock(scope: !3541, file: !2, line: 1867, column: 13)
!3544 = !DILocation(line: 1867, column: 19, scope: !3543, atomGroup: 24, atomRank: 2)
!3545 = !DILocation(line: 1867, column: 19, scope: !3543, atomGroup: 24, atomRank: 1)
!3546 = !DILocation(line: 1868, column: 19, scope: !3547)
!3547 = distinct !DILexicalBlock(scope: !3543, file: !2, line: 1867, column: 29)
!3548 = !DILocation(line: 1868, column: 24, scope: !3547, atomGroup: 25, atomRank: 1)
!3549 = !DILocation(line: 1870, column: 9, scope: !3547)
!3550 = !DILocation(line: 1872, column: 9, scope: !3551)
!3551 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1872, column: 9)
!3552 = !DILocation(line: 1872, column: 9, scope: !3551, atomGroup: 27, atomRank: 2)
!3553 = !DILocation(line: 1872, column: 9, scope: !3551, atomGroup: 27, atomRank: 1)
!3554 = !DILocation(line: 1877, column: 14, scope: !3555)
!3555 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1877, column: 9)
!3556 = !DILocation(line: 1877, column: 20, scope: !3555)
!3557 = !DILocation(line: 1877, column: 29, scope: !3555)
!3558 = !DILocation(line: 1877, column: 29, scope: !3555, atomGroup: 31, atomRank: 2)
!3559 = !DILocation(line: 1877, column: 29, scope: !3555, atomGroup: 31, atomRank: 1)
!3560 = !DILocation(line: 1874, column: 15, scope: !3561)
!3561 = distinct !DILexicalBlock(scope: !3551, file: !2, line: 1872, column: 38)
!3562 = !DILocation(line: 1874, column: 20, scope: !3561, atomGroup: 29, atomRank: 1)
!3563 = !DILocation(line: 1875, column: 39, scope: !3561)
!3564 = !DILocation(line: 1875, column: 55, scope: !3561)
!3565 = !DILocation(line: 1875, column: 41, scope: !3561, atomGroup: 30, atomRank: 2)
!3566 = !DILocation(line: 1875, column: 21, scope: !3561, atomGroup: 30, atomRank: 1)
!3567 = !DILocation(line: 1877, column: 29, scope: !3555, atomGroup: 112, atomRank: 2)
!3568 = !DILocation(line: 1877, column: 29, scope: !3555, atomGroup: 112, atomRank: 1)
!3569 = !DILocation(line: 1878, column: 9, scope: !3570)
!3570 = distinct !DILexicalBlock(scope: !3555, file: !2, line: 1877, column: 37)
!3571 = !DILocation(line: 1879, column: 9, scope: !3570)
!3572 = !DILocation(line: 1880, column: 13, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3570, file: !2, line: 1880, column: 13)
!3574 = !DILocation(line: 1880, column: 13, scope: !3573, atomGroup: 32, atomRank: 2)
!3575 = !DILocation(line: 1880, column: 13, scope: !3573, atomGroup: 32, atomRank: 1)
!3576 = !DILocation(line: 1881, column: 22, scope: !3577)
!3577 = distinct !DILexicalBlock(scope: !3578, file: !2, line: 1881, column: 17)
!3578 = distinct !DILexicalBlock(scope: !3573, file: !2, line: 1880, column: 41)
!3579 = !DILocation(line: 1881, column: 28, scope: !3577)
!3580 = !DILocation(line: 1881, column: 37, scope: !3577)
!3581 = !DILocation(line: 1881, column: 37, scope: !3577, atomGroup: 33, atomRank: 2)
!3582 = !DILocation(line: 1881, column: 37, scope: !3577, atomGroup: 33, atomRank: 1)
!3583 = !DILocation(line: 1882, column: 17, scope: !3584)
!3584 = distinct !DILexicalBlock(scope: !3577, file: !2, line: 1881, column: 45)
!3585 = !DILocation(line: 1884, column: 22, scope: !3586)
!3586 = distinct !DILexicalBlock(scope: !3578, file: !2, line: 1884, column: 17)
!3587 = !DILocation(line: 1884, column: 28, scope: !3586)
!3588 = !DILocation(line: 1883, column: 13, scope: !3584)
!3589 = !DILocation(line: 1884, column: 37, scope: !3586)
!3590 = !DILocation(line: 1884, column: 37, scope: !3586, atomGroup: 34, atomRank: 2)
!3591 = !DILocation(line: 1884, column: 37, scope: !3586, atomGroup: 34, atomRank: 1)
!3592 = !DILocation(line: 1885, column: 17, scope: !3593)
!3593 = distinct !DILexicalBlock(scope: !3586, file: !2, line: 1884, column: 46)
!3594 = !DILocation(line: 1887, column: 22, scope: !3595)
!3595 = distinct !DILexicalBlock(scope: !3578, file: !2, line: 1887, column: 17)
!3596 = !DILocation(line: 1887, column: 28, scope: !3595)
!3597 = !DILocation(line: 1886, column: 13, scope: !3593)
!3598 = !DILocation(line: 1887, column: 37, scope: !3595)
!3599 = !DILocation(line: 1887, column: 37, scope: !3595, atomGroup: 35, atomRank: 2)
!3600 = !DILocation(line: 1887, column: 37, scope: !3595, atomGroup: 35, atomRank: 1)
!3601 = !DILocation(line: 1888, column: 17, scope: !3602)
!3602 = distinct !DILexicalBlock(scope: !3595, file: !2, line: 1887, column: 46)
!3603 = !DILocation(line: 1889, column: 13, scope: !3602)
!3604 = !DILocation(line: 1891, column: 16, scope: !3605, atomGroup: 36, atomRank: 1)
!3605 = distinct !DILexicalBlock(scope: !3555, file: !2, line: 1891, column: 16)
!3606 = !DILocation(line: 1892, column: 9, scope: !3607)
!3607 = distinct !DILexicalBlock(scope: !3605, file: !2, line: 1891, column: 24)
!3608 = !DILocation(line: 1893, column: 5, scope: !3607)
!3609 = !DILocation(line: 1894, column: 9, scope: !3610)
!3610 = distinct !DILexicalBlock(scope: !3605, file: !2, line: 1893, column: 12)
!3611 = !DILocation(line: 1896, column: 5, scope: !3457)
!3612 = !DILocation(line: 1897, column: 5, scope: !3457)
!3613 = !DILocation(line: 1898, column: 9, scope: !3479)
!3614 = !DILocation(line: 1898, column: 9, scope: !3479, atomGroup: 37, atomRank: 2)
!3615 = !DILocation(line: 1898, column: 9, scope: !3479, atomGroup: 37, atomRank: 1)
!3616 = !DILocation(line: 1899, column: 13, scope: !3477)
!3617 = !DILocation(line: 1899, column: 28, scope: !3477)
!3618 = !DILocation(line: 1899, column: 19, scope: !3477, atomGroup: 38, atomRank: 2)
!3619 = !DILocation(line: 1899, column: 19, scope: !3477, atomGroup: 38, atomRank: 1)
!3620 = !DILocation(line: 1903, column: 27, scope: !3475)
!3621 = !DILocation(line: 1903, column: 43, scope: !3475)
!3622 = !DILocation(line: 1903, column: 29, scope: !3475)
!3623 = !DILocation(line: 1903, column: 45, scope: !3475, atomGroup: 39, atomRank: 2)
!3624 = !DILocation(line: 1903, column: 45, scope: !3475, atomGroup: 39, atomRank: 1)
!3625 = !DILocation(line: 1904, column: 30, scope: !3474, atomGroup: 40, atomRank: 2)
!3626 = !DILocation(line: 0, scope: !3474)
!3627 = !DILocation(line: 1905, column: 28, scope: !3628, atomGroup: 41, atomRank: 1)
!3628 = distinct !DILexicalBlock(scope: !3474, file: !2, line: 1905, column: 21)
!3629 = !DILocation(line: 1911, column: 26, scope: !3630)
!3630 = distinct !DILexicalBlock(scope: !3631, file: !2, line: 1911, column: 25)
!3631 = distinct !DILexicalBlock(scope: !3632, file: !2, line: 1909, column: 34)
!3632 = distinct !DILexicalBlock(scope: !3474, file: !2, line: 1909, column: 21)
!3633 = !DILocation(line: 1911, column: 26, scope: !3630, atomGroup: 44, atomRank: 2)
!3634 = !DILocation(line: 1911, column: 25, scope: !3630, atomGroup: 44, atomRank: 1)
!3635 = !DILocation(line: 1912, column: 52, scope: !3630)
!3636 = !DILocation(line: 1912, column: 69, scope: !3630)
!3637 = !DILocation(line: 1912, column: 72, scope: !3630)
!3638 = !DILocation(line: 1912, column: 89, scope: !3630)
!3639 = !DILocation(line: 1912, column: 98, scope: !3630)
!3640 = !DILocation(line: 1912, column: 25, scope: !3630)
!3641 = !DILocation(line: 1913, column: 21, scope: !3631)
!3642 = !DILocation(line: 1914, column: 17, scope: !3631)
!3643 = !DILocation(line: 1906, column: 21, scope: !3644)
!3644 = distinct !DILexicalBlock(scope: !3628, file: !2, line: 1905, column: 34)
!3645 = !DILocation(line: 1917, column: 46, scope: !3476)
!3646 = !DILocation(line: 1917, column: 20, scope: !3476, atomGroup: 45, atomRank: 2)
!3647 = !DILocation(line: 1918, column: 17, scope: !3648)
!3648 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 1918, column: 17)
!3649 = !DILocation(line: 1918, column: 35, scope: !3648)
!3650 = !DILocation(line: 1918, column: 44, scope: !3648)
!3651 = !DILocation(line: 1918, column: 37, scope: !3648)
!3652 = !DILocation(line: 1918, column: 23, scope: !3648, atomGroup: 46, atomRank: 2)
!3653 = !DILocation(line: 1918, column: 23, scope: !3648, atomGroup: 46, atomRank: 1)
!3654 = !DILocation(line: 1919, column: 17, scope: !3655)
!3655 = distinct !DILexicalBlock(scope: !3648, file: !2, line: 1918, column: 61)
!3656 = !DILocation(line: 1921, column: 28, scope: !3476)
!3657 = !DILocation(line: 1923, column: 22, scope: !3658)
!3658 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 1923, column: 17)
!3659 = !DILocation(line: 1920, column: 13, scope: !3655)
!3660 = !DILocation(line: 1921, column: 30, scope: !3476, atomGroup: 47, atomRank: 2)
!3661 = !DILocation(line: 1923, column: 20, scope: !3658, atomGroup: 49, atomRank: 2)
!3662 = !DILocation(line: 1923, column: 28, scope: !3658, atomGroup: 49, atomRank: 1)
!3663 = !DILocation(line: 1922, column: 38, scope: !3476)
!3664 = !DILocation(line: 1922, column: 44, scope: !3476)
!3665 = !DILocation(line: 1922, column: 60, scope: !3476)
!3666 = !DILocation(line: 1922, column: 30, scope: !3476, atomGroup: 48, atomRank: 2)
!3667 = !DILocation(line: 1923, column: 37, scope: !3658, atomGroup: 50, atomRank: 2)
!3668 = !DILocation(line: 1923, column: 28, scope: !3658, atomGroup: 50, atomRank: 1)
!3669 = !DILocation(line: 1924, column: 17, scope: !3670)
!3670 = distinct !DILexicalBlock(scope: !3658, file: !2, line: 1923, column: 43)
!3671 = !DILocation(line: 1925, column: 13, scope: !3670)
!3672 = !DILocation(line: 1928, column: 9, scope: !3673)
!3673 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1928, column: 9)
!3674 = !DILocation(line: 1928, column: 9, scope: !3673, atomGroup: 51, atomRank: 2)
!3675 = !DILocation(line: 1928, column: 9, scope: !3673, atomGroup: 51, atomRank: 1)
!3676 = !DILocation(line: 1929, column: 9, scope: !3677)
!3677 = distinct !DILexicalBlock(scope: !3673, file: !2, line: 1928, column: 42)
!3678 = !DILocation(line: 1929, column: 30, scope: !3677)
!3679 = !DILocation(line: 1929, column: 35, scope: !3677)
!3680 = !DILocation(line: 1929, column: 35, scope: !3677, atomGroup: 52, atomRank: 2)
!3681 = !DILocation(line: 1929, column: 35, scope: !3677, atomGroup: 52, atomRank: 1)
!3682 = !DILocation(line: 1930, column: 5, scope: !3677)
!3683 = !DILocation(line: 1931, column: 9, scope: !3684)
!3684 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1931, column: 9)
!3685 = !DILocation(line: 1931, column: 9, scope: !3684, atomGroup: 53, atomRank: 2)
!3686 = !DILocation(line: 1931, column: 9, scope: !3684, atomGroup: 53, atomRank: 1)
!3687 = !DILocation(line: 1932, column: 29, scope: !3688)
!3688 = distinct !DILexicalBlock(scope: !3689, file: !2, line: 1932, column: 13)
!3689 = distinct !DILexicalBlock(scope: !3684, file: !2, line: 1931, column: 33)
!3690 = !DILocation(line: 1932, column: 33, scope: !3688)
!3691 = !DILocation(line: 1932, column: 31, scope: !3688, atomGroup: 54, atomRank: 2)
!3692 = !DILocation(line: 1932, column: 31, scope: !3688, atomGroup: 54, atomRank: 1)
!3693 = !DILocation(line: 1933, column: 13, scope: !3694)
!3694 = distinct !DILexicalBlock(scope: !3688, file: !2, line: 1932, column: 58)
!3695 = !DILocation(line: 1934, column: 9, scope: !3694)
!3696 = !DILocation(line: 1816, column: 16, scope: !3697, inlinedAt: !3700, atomGroup: 1, atomRank: 2)
!3697 = distinct !DISubprogram(name: "BtlColl_RingOutEnabled", scope: !2, file: !2, line: 1812, type: !2218, scopeLine: 1812, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3698, keyInstructions: true)
!3698 = !{!3699}
!3699 = !DILocalVariable(name: "mode", scope: !3697, file: !2, line: 1816, type: !15)
!3700 = distinct !DILocation(line: 1935, column: 13, scope: !3701)
!3701 = distinct !DILexicalBlock(scope: !3689, file: !2, line: 1935, column: 13)
!3702 = !DILocation(line: 0, scope: !3697, inlinedAt: !3700)
!3703 = !DILocation(line: 1818, column: 20, scope: !3704, inlinedAt: !3700, atomGroup: 2, atomRank: 1)
!3704 = distinct !DILexicalBlock(scope: !3697, file: !2, line: 1818, column: 9)
!3705 = !DILocation(line: 1818, column: 38, scope: !3704, inlinedAt: !3700)
!3706 = !DILocation(line: 1818, column: 38, scope: !3704, inlinedAt: !3700, atomGroup: 4, atomRank: 2)
!3707 = !DILocation(line: 1818, column: 62, scope: !3704, inlinedAt: !3700, atomGroup: 4, atomRank: 1)
!3708 = !DILocation(line: 1818, column: 66, scope: !3704, inlinedAt: !3700)
!3709 = !DILocation(line: 1818, column: 66, scope: !3704, inlinedAt: !3700, atomGroup: 5, atomRank: 2)
!3710 = !DILocation(line: 1818, column: 83, scope: !3704, inlinedAt: !3700, atomGroup: 5, atomRank: 1)
!3711 = !DILocation(line: 1819, column: 10, scope: !3704, inlinedAt: !3700)
!3712 = !DILocation(line: 1819, column: 10, scope: !3704, inlinedAt: !3700, atomGroup: 6, atomRank: 2)
!3713 = !DILocation(line: 1819, column: 29, scope: !3704, inlinedAt: !3700, atomGroup: 6, atomRank: 1)
!3714 = !DILocation(line: 1819, column: 33, scope: !3704, inlinedAt: !3700)
!3715 = !DILocation(line: 1819, column: 33, scope: !3704, inlinedAt: !3700, atomGroup: 7, atomRank: 2)
!3716 = !DILocation(line: 1819, column: 29, scope: !3704, inlinedAt: !3700, atomGroup: 7, atomRank: 1)
!3717 = !DILocation(line: 1820, column: 16, scope: !3718, inlinedAt: !3700)
!3718 = distinct !DILexicalBlock(scope: !3704, file: !2, line: 1819, column: 56)
!3719 = !DILocation(line: 1820, column: 50, scope: !3718, inlinedAt: !3700, atomGroup: 8, atomRank: 3)
!3720 = !DILocation(line: 1935, column: 13, scope: !3701, atomGroup: 55, atomRank: 1)
!3721 = !DILocation(line: 1936, column: 23, scope: !3722)
!3722 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1936, column: 17)
!3723 = distinct !DILexicalBlock(scope: !3701, file: !2, line: 1935, column: 39)
!3724 = !DILocation(line: 1936, column: 29, scope: !3722)
!3725 = !DILocation(line: 1936, column: 38, scope: !3722)
!3726 = !DILocation(line: 1936, column: 38, scope: !3722, atomGroup: 56, atomRank: 2)
!3727 = !DILocation(line: 1936, column: 46, scope: !3722, atomGroup: 56, atomRank: 1)
!3728 = !DILocation(line: 1936, column: 62, scope: !3722)
!3729 = !DILocation(line: 1936, column: 71, scope: !3722)
!3730 = !DILocation(line: 1936, column: 71, scope: !3722, atomGroup: 57, atomRank: 2)
!3731 = !DILocation(line: 1936, column: 46, scope: !3722, atomGroup: 57, atomRank: 1)
!3732 = !DILocation(line: 1937, column: 17, scope: !3733)
!3733 = distinct !DILexicalBlock(scope: !3722, file: !2, line: 1936, column: 80)
!3734 = !DILocation(line: 1939, column: 22, scope: !3735)
!3735 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1939, column: 17)
!3736 = !DILocation(line: 1939, column: 28, scope: !3735)
!3737 = !DILocation(line: 1938, column: 13, scope: !3733)
!3738 = !DILocation(line: 1939, column: 37, scope: !3735)
!3739 = !DILocation(line: 1939, column: 37, scope: !3735, atomGroup: 58, atomRank: 2)
!3740 = !DILocation(line: 1939, column: 37, scope: !3735, atomGroup: 58, atomRank: 1)
!3741 = !DILocation(line: 1940, column: 17, scope: !3742)
!3742 = distinct !DILexicalBlock(scope: !3735, file: !2, line: 1939, column: 45)
!3743 = !DILocation(line: 1941, column: 13, scope: !3742)
!3744 = !DILocation(line: 1942, column: 17, scope: !3745, atomGroup: 59, atomRank: 2)
!3745 = distinct !DILexicalBlock(scope: !3723, file: !2, line: 1942, column: 17)
!3746 = !DILocation(line: 1942, column: 24, scope: !3745, atomGroup: 59, atomRank: 1)
!3747 = !DILocation(line: 1942, column: 32, scope: !3745)
!3748 = !DILocation(line: 1942, column: 38, scope: !3745)
!3749 = !DILocation(line: 1942, column: 38, scope: !3745, atomGroup: 60, atomRank: 2)
!3750 = !DILocation(line: 1942, column: 24, scope: !3745, atomGroup: 60, atomRank: 1)
!3751 = !DILocation(line: 1943, column: 17, scope: !3752)
!3752 = distinct !DILexicalBlock(scope: !3745, file: !2, line: 1942, column: 47)
!3753 = !DILocation(line: 1944, column: 13, scope: !3752)
!3754 = !DILocation(line: 1947, column: 14, scope: !3755)
!3755 = distinct !DILexicalBlock(scope: !3457, file: !2, line: 1947, column: 9)
!3756 = !DILocation(line: 1947, column: 20, scope: !3755)
!3757 = !DILocation(line: 1947, column: 29, scope: !3755)
!3758 = !DILocation(line: 1947, column: 29, scope: !3755, atomGroup: 61, atomRank: 2)
!3759 = !DILocation(line: 1947, column: 29, scope: !3755, atomGroup: 61, atomRank: 1)
!3760 = !DILocation(line: 1948, column: 9, scope: !3761)
!3761 = distinct !DILexicalBlock(scope: !3755, file: !2, line: 1947, column: 37)
!3762 = !DILocation(line: 1949, column: 5, scope: !3761)
!3763 = !DILocation(line: 1950, column: 9, scope: !3764)
!3764 = distinct !DILexicalBlock(scope: !3755, file: !2, line: 1949, column: 12)
!3765 = !DILocation(line: 1952, column: 1, scope: !3457)
!3766 = !DILocation(line: 1952, column: 1, scope: !3457, atomGroup: 62, atomRank: 1)
!3767 = !DISubprogram(name: "BtlChar_GetSnapDelta", scope: !2, file: !2, line: 72, type: !3768, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3768 = !DISubroutineType(types: !3769)
!3769 = !{null, !52, !595, !13, !13}
!3770 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !2, file: !2, line: 49, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3771 = !DISubprogram(name: "BtlChar_IsStage4Or27", scope: !2, file: !2, line: 34, type: !3772, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3772 = !DISubroutineType(types: !3773)
!3773 = !{!13}
!3774 = !DISubprogram(name: "BtlStage_GetWaterLevel", scope: !2, file: !2, line: 91, type: !3775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3775 = !DISubroutineType(types: !3776)
!3776 = !{!13, !3777}
!3777 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!3778 = !DISubprogram(name: "PortStages_IslandWaterAction", scope: !2, file: !2, line: 1901, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3779 = !DISubprogram(name: "BtlChar_PlaceAtStart", scope: !2, file: !2, line: 1902, type: !3780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3780 = !DISubroutineType(types: !3781)
!3781 = !{null, !910}
!3782 = !DISubprogram(name: "IslandWaterRingSplash", scope: !2, file: !2, line: 1910, type: !3783, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3783 = !DISubroutineType(types: !3784)
!3784 = !{null, !15, !71, !71, !71, !71}
!3785 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !2, file: !2, line: 85, type: !3786, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3786 = !DISubroutineType(types: !3787)
!3787 = !{!85, !13}
!3788 = !DISubprogram(name: "BtlChar_IsFlagRaised", scope: !2, file: !2, line: 75, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3789 = !DISubprogram(name: "BtlChar_RingOutHeight", scope: !2, file: !2, line: 35, type: !3790, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3790 = !DISubroutineType(types: !3791)
!3791 = !{!85}
!3792 = distinct !DISubprogram(name: "BtlColl_ClearActionBits", scope: !2, file: !2, line: 1955, type: !522, scopeLine: 1955, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3793, keyInstructions: true)
!3793 = !{!3794}
!3794 = !DILocalVariable(name: "chr", arg: 1, scope: !3792, file: !2, line: 1955, type: !52)
!3795 = !DILocation(line: 0, scope: !3792)
!3796 = !DILocation(line: 1956, column: 10, scope: !3792)
!3797 = !DILocation(line: 1956, column: 18, scope: !3792, atomGroup: 1, atomRank: 1)
!3798 = !DILocalVariable(name: "chr", arg: 1, scope: !3799, file: !2, line: 2104, type: !52)
!3799 = distinct !DISubprogram(name: "BtlColl_SetUnk1294", scope: !2, file: !2, line: 2104, type: !481, scopeLine: 2104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3800, keyInstructions: true)
!3800 = !{!3798, !3801}
!3801 = !DILocalVariable(name: "v", arg: 2, scope: !3799, file: !2, line: 2104, type: !13)
!3802 = !DILocation(line: 0, scope: !3799, inlinedAt: !3803)
!3803 = distinct !DILocation(line: 1957, column: 5, scope: !3792)
!3804 = !DILocation(line: 2105, column: 10, scope: !3799, inlinedAt: !3803)
!3805 = !DILocation(line: 2105, column: 18, scope: !3799, inlinedAt: !3803, atomGroup: 1, atomRank: 1)
!3806 = !DILocation(line: 1958, column: 1, scope: !3792, atomGroup: 2, atomRank: 1)
!3807 = !DILocation(line: 0, scope: !3799)
!3808 = !DILocation(line: 2105, column: 10, scope: !3799)
!3809 = !DILocation(line: 2105, column: 18, scope: !3799, atomGroup: 1, atomRank: 1)
!3810 = !DILocation(line: 2106, column: 1, scope: !3799, atomGroup: 2, atomRank: 1)
!3811 = distinct !DISubprogram(name: "BtlColl_AddActionBit", scope: !2, file: !2, line: 1961, type: !481, scopeLine: 1961, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3812, keyInstructions: true)
!3812 = !{!3813, !3814, !3815}
!3813 = !DILocalVariable(name: "chr", arg: 1, scope: !3811, file: !2, line: 1961, type: !52)
!3814 = !DILocalVariable(name: "action", arg: 2, scope: !3811, file: !2, line: 1961, type: !13)
!3815 = !DILocalVariable(name: "bit", scope: !3811, file: !2, line: 1962, type: !190)
!3816 = !DILocation(line: 0, scope: !3811)
!3817 = !DILocation(line: 1964, column: 5, scope: !3811, atomGroup: 2, atomRank: 1)
!3818 = !DILocation(line: 1967, column: 9, scope: !3819, atomGroup: 4, atomRank: 1)
!3819 = distinct !DILexicalBlock(scope: !3811, file: !2, line: 1964, column: 21)
!3820 = !DILocation(line: 1970, column: 9, scope: !3819, atomGroup: 6, atomRank: 1)
!3821 = !DILocation(line: 1973, column: 9, scope: !3819, atomGroup: 8, atomRank: 1)
!3822 = !DILocation(line: 1976, column: 9, scope: !3819, atomGroup: 10, atomRank: 1)
!3823 = !DILocation(line: 1979, column: 9, scope: !3819, atomGroup: 12, atomRank: 1)
!3824 = !DILocation(line: 1982, column: 9, scope: !3819, atomGroup: 14, atomRank: 1)
!3825 = !DILocation(line: 1985, column: 9, scope: !3819, atomGroup: 16, atomRank: 1)
!3826 = !DILocation(line: 1988, column: 9, scope: !3819, atomGroup: 18, atomRank: 1)
!3827 = !DILocation(line: 1991, column: 9, scope: !3819, atomGroup: 20, atomRank: 1)
!3828 = !DILocation(line: 1994, column: 9, scope: !3819, atomGroup: 22, atomRank: 1)
!3829 = !DILocation(line: 1997, column: 9, scope: !3819, atomGroup: 24, atomRank: 1)
!3830 = !DILocation(line: 2000, column: 9, scope: !3819, atomGroup: 26, atomRank: 1)
!3831 = !DILocation(line: 2003, column: 9, scope: !3819, atomGroup: 28, atomRank: 1)
!3832 = !DILocation(line: 2006, column: 9, scope: !3819, atomGroup: 30, atomRank: 1)
!3833 = !DILocation(line: 2009, column: 9, scope: !3819, atomGroup: 32, atomRank: 1)
!3834 = !DILocation(line: 2012, column: 9, scope: !3819, atomGroup: 34, atomRank: 1)
!3835 = !DILocation(line: 2015, column: 9, scope: !3819, atomGroup: 36, atomRank: 1)
!3836 = !DILocation(line: 2018, column: 9, scope: !3819, atomGroup: 38, atomRank: 1)
!3837 = !DILocation(line: 2021, column: 9, scope: !3819, atomGroup: 40, atomRank: 1)
!3838 = !DILocation(line: 2024, column: 9, scope: !3819, atomGroup: 42, atomRank: 1)
!3839 = !DILocation(line: 2027, column: 9, scope: !3819, atomGroup: 44, atomRank: 1)
!3840 = !DILocation(line: 2030, column: 9, scope: !3819, atomGroup: 46, atomRank: 1)
!3841 = !DILocation(line: 2033, column: 9, scope: !3819, atomGroup: 48, atomRank: 1)
!3842 = !DILocation(line: 2036, column: 9, scope: !3819, atomGroup: 50, atomRank: 1)
!3843 = !DILocation(line: 2039, column: 9, scope: !3819, atomGroup: 52, atomRank: 1)
!3844 = !DILocation(line: 2042, column: 9, scope: !3819, atomGroup: 54, atomRank: 1)
!3845 = !DILocation(line: 2045, column: 9, scope: !3819, atomGroup: 56, atomRank: 1)
!3846 = !DILocation(line: 2048, column: 9, scope: !3819, atomGroup: 58, atomRank: 1)
!3847 = !DILocation(line: 2051, column: 9, scope: !3819, atomGroup: 60, atomRank: 1)
!3848 = !DILocation(line: 2054, column: 9, scope: !3819, atomGroup: 62, atomRank: 1)
!3849 = !DILocation(line: 2057, column: 9, scope: !3819, atomGroup: 64, atomRank: 1)
!3850 = !DILocation(line: 2060, column: 9, scope: !3819, atomGroup: 66, atomRank: 1)
!3851 = !DILocation(line: 2063, column: 9, scope: !3819, atomGroup: 68, atomRank: 1)
!3852 = !DILocation(line: 2066, column: 9, scope: !3819, atomGroup: 70, atomRank: 1)
!3853 = !DILocation(line: 2069, column: 9, scope: !3819, atomGroup: 72, atomRank: 1)
!3854 = !DILocation(line: 2072, column: 9, scope: !3819, atomGroup: 74, atomRank: 1)
!3855 = !DILocation(line: 2075, column: 9, scope: !3819, atomGroup: 76, atomRank: 1)
!3856 = !DILocation(line: 2078, column: 9, scope: !3819, atomGroup: 78, atomRank: 1)
!3857 = !DILocation(line: 2081, column: 9, scope: !3819, atomGroup: 80, atomRank: 1)
!3858 = !DILocation(line: 2084, column: 9, scope: !3819, atomGroup: 82, atomRank: 1)
!3859 = !DILocation(line: 2087, column: 9, scope: !3819, atomGroup: 84, atomRank: 1)
!3860 = !DILocation(line: 2090, column: 9, scope: !3819, atomGroup: 86, atomRank: 1)
!3861 = !DILocation(line: 2093, column: 9, scope: !3819, atomGroup: 88, atomRank: 1)
!3862 = !DILocation(line: 2096, column: 9, scope: !3819, atomGroup: 90, atomRank: 1)
!3863 = !DILocation(line: 2100, column: 10, scope: !3811)
!3864 = !DILocation(line: 2100, column: 18, scope: !3811)
!3865 = !DILocation(line: 2100, column: 18, scope: !3811, atomGroup: 92, atomRank: 2)
!3866 = !DILocation(line: 2100, column: 18, scope: !3811, atomGroup: 92, atomRank: 1)
!3867 = !DILocation(line: 2101, column: 1, scope: !3811, atomGroup: 93, atomRank: 1)
!3868 = distinct !DISubprogram(name: "BtlColl_SetFramesToReach", scope: !2, file: !2, line: 2109, type: !3869, scopeLine: 2109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !3871, keyInstructions: true)
!3869 = !DISubroutineType(types: !3870)
!3870 = !{null, !52, !85}
!3871 = !{!3872, !3873, !3874, !3875, !3876, !3877}
!3872 = !DILocalVariable(name: "chr", arg: 1, scope: !3868, file: !2, line: 2109, type: !52)
!3873 = !DILocalVariable(name: "scale", arg: 2, scope: !3868, file: !2, line: 2109, type: !85)
!3874 = !DILocalVariable(name: "len", scope: !3868, file: !2, line: 2110, type: !85)
!3875 = !DILocalVariable(name: "have", scope: !3868, file: !2, line: 2111, type: !85)
!3876 = !DILocalVariable(name: "rate", scope: !3868, file: !2, line: 2112, type: !85)
!3877 = !DILocalVariable(name: "need", scope: !3868, file: !2, line: 2113, type: !85)
!3878 = !DILocation(line: 0, scope: !3868)
!3879 = !DILocation(line: 2115, column: 11, scope: !3868, atomGroup: 1, atomRank: 2)
!3880 = !DILocation(line: 2116, column: 12, scope: !3868, atomGroup: 2, atomRank: 2)
!3881 = !DILocation(line: 2117, column: 12, scope: !3868, atomGroup: 3, atomRank: 2)
!3882 = !DILocation(line: 2118, column: 16, scope: !3868, atomGroup: 4, atomRank: 2)
!3883 = !DILocation(line: 2119, column: 14, scope: !3884, atomGroup: 5, atomRank: 2)
!3884 = distinct !DILexicalBlock(scope: !3868, file: !2, line: 2119, column: 9)
!3885 = !DILocation(line: 2119, column: 14, scope: !3884, atomGroup: 5, atomRank: 1)
!3886 = !DILocation(line: 2125, column: 41, scope: !3868)
!3887 = !DILocation(line: 2125, column: 49, scope: !3868)
!3888 = !DILocation(line: 2125, column: 56, scope: !3868)
!3889 = !DILocation(line: 2125, column: 29, scope: !3868)
!3890 = !DILocation(line: 0, scope: !3799, inlinedAt: !3891)
!3891 = distinct !DILocation(line: 2125, column: 5, scope: !3868)
!3892 = !DILocation(line: 2105, column: 10, scope: !3799, inlinedAt: !3891)
!3893 = !DILocation(line: 2105, column: 18, scope: !3799, inlinedAt: !3891, atomGroup: 1, atomRank: 1)
!3894 = !DILocation(line: 2126, column: 1, scope: !3868)
!3895 = !DILocation(line: 2126, column: 1, scope: !3868, atomGroup: 9, atomRank: 1)
!3896 = !DISubprogram(name: "BtlAnim_GetLength", scope: !2, file: !2, line: 63, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3897 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !2, file: !2, line: 62, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3898 = !DISubprogram(name: "BtlAnim_GetStep", scope: !2, file: !2, line: 64, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3899 = !DISubprogram(name: "Port_Case07DeathBallCommitted", scope: !2, file: !2, line: 1087, type: !2224, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3900 = !DISubprogram(name: "BtlChar_GetCount", scope: !2, file: !2, line: 25, type: !3772, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3901 = !DISubprogram(name: "Port_IsEnemy", scope: !2, file: !2, line: 1117, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3902 = !DISubprogram(name: "Port_BigDeflectMatch", scope: !2, file: !2, line: 1425, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3903 = !DISubprogram(name: "BtlMember_HasBlast", scope: !2, file: !2, line: 1433, type: !2218, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!3904 = !DISubprogram(name: "BtlMember_SubBlast", scope: !2, file: !2, line: 1441, type: !2218, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!3905 = !DISubprogram(name: "Port_BigDeflectClear", scope: !2, file: !2, line: 1426, type: !2541, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3906 = !DISubprogram(name: "Battle_GetMode", scope: !2, file: !2, line: 1814, type: !2218, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
