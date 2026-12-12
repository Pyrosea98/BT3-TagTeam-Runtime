; ModuleID = '/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c'
source_filename = "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.TourMatch = type { i16, [2 x i16], i16, i16, i16, i16, i16 }
%struct.BrkEntrant = type { i16, i16, i32, i32, i32, i32, float, [8 x i16] }
%struct.TTBracketView = type { i32, i32, i32, i32, i32, i32, %struct.GrandGroupView, [17 x i32], [17 x i32], [17 x i32], [17 x i32], [17 x [5 x i32]], [17 x [5 x i32]], [16 x i32], [16 x [2 x i32]], [16 x i32] }
%struct.GrandGroupView = type { i32, i32, i32, i32, i32, [10 x %struct.TTFighter] }
%struct.TTFighter = type { i32, i32, [8 x i16] }
%struct.TTTeam = type { i32, [5 x i32], i32, i32, [5 x %struct.TTFighter] }

@gBracket = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@sPortBracketGrid = internal unnamed_addr global i32 0, align 4, !dbg !89
@gProgress = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str = private unnamed_addr constant [13 x i8] c"fl_guide_out\00", align 1, !dbg !82
@sPortTournamentConfirm = internal unnamed_addr global i1 false, align 4, !dbg !216
@switch.table.Bracket_Update = private unnamed_addr constant [5 x i32] [i32 68393, i32 68376, i32 68388, i32 68376, i32 68376], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Bracket_OnSaveDone() #0 !dbg !225 {
  %1 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !228
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 732, !dbg !229
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !230
  %4 = or i32 %3, 1, !dbg !231
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !232
  %5 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !233
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 732, !dbg !234
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !235
  %8 = or i32 %7, 2, !dbg !236
  store i32 %8, ptr addrspace(271) %6, align 4, !dbg !237
  %9 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !238
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 6708, !dbg !239
  store i32 15, ptr addrspace(271) %10, align 4, !dbg !240
  %11 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !241
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 744, !dbg !242
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !243
  ret void, !dbg !244
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_Init() local_unnamed_addr #1 !dbg !245 {
  %1 = tail call ptr @Heap_Alloc(i32 noundef 8336, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !251
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !252
  store ptr addrspace(271) %2, ptr @gBracket, align 4, !dbg !253
  %3 = tail call ptr @memset(ptr noundef %1, i32 noundef 0, i32 noundef 8336) #7, !dbg !254
  %4 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !255
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !255
  tail call void @Bracket_Load(ptr noundef %5) #7, !dbg !256
  tail call void @McFlow_Init(i32 noundef 1) #7, !dbg !257
  tail call void @McFlow_SetDoneCb(i32 noundef 0, ptr noundef nonnull @Bracket_OnSaveDone, ptr noundef null) #7, !dbg !258
  tail call void @McFlow_SetDoneCb(i32 noundef 1, ptr noundef nonnull @Bracket_OnSaveDone, ptr noundef null) #7, !dbg !259
  %6 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !260
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 756, !dbg !261
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !261
  %9 = add i32 %8, -1, !dbg !262
  %10 = icmp ult i32 %9, 1024, !dbg !262
  br i1 %10, label %11, label %31, !dbg !262

11:                                               ; preds = %0
    #dbg_value(i32 %8, !263, !DIExpression(), !270)
  %12 = tail call i32 @llvm.umax.i32(i32 range(i32 1, 1025) %8, i32 165), !dbg !272
    #dbg_value(i32 %12, !269, !DIExpression(), !270)
  %13 = add nuw nsw i32 %12, 6, !dbg !273
  %14 = trunc nuw nsw i32 %13 to i16, !dbg !274
  %15 = urem i16 %14, 7, !dbg !274
  %16 = zext nneg i16 %15 to i32, !dbg !274
  %17 = sub nuw nsw i32 %13, %16, !dbg !274
    #dbg_value(i32 %17, !248, !DIExpression(), !275)
  %18 = mul nuw nsw i32 %17, 36, !dbg !276
  %19 = tail call ptr @Heap_Alloc(i32 noundef %18, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !277
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !278
  store ptr addrspace(271) %20, ptr @sPortBracketGrid, align 4, !dbg !279
  %21 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !280
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 764, !dbg !281
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !282
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 756, !dbg !283
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !284
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 760, !dbg !285
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !285
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !286
  tail call void @ChrGrid_Build(ptr noundef %23, ptr noundef %19, ptr noundef %25, ptr noundef %28, ptr noundef null, ptr noundef null) #7, !dbg !287
  %29 = load ptr addrspace(271), ptr @sPortBracketGrid, align 4, !dbg !288
  %30 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !289
  br label %42, !dbg !290

31:                                               ; preds = %0
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 764, !dbg !291
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !293
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 768, !dbg !294
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !295
  %36 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !296
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 760, !dbg !297
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !297
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !298
  tail call void @ChrGrid_Build(ptr noundef %33, ptr noundef %35, ptr noundef %36, ptr noundef %39, ptr noundef null, ptr noundef null) #7, !dbg !299
  %40 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !300
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 768, !dbg !301
  br label %42

42:                                               ; preds = %31, %11
  %43 = phi ptr addrspace(271) [ %40, %31 ], [ %30, %11 ]
  %44 = phi ptr addrspace(271) [ %41, %31 ], [ %29, %11 ]
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 760, !dbg !302
  store ptr addrspace(271) %44, ptr addrspace(271) %45, align 4, !dbg !302
  %46 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !303
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 764, !dbg !304
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !305
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 756, !dbg !306
  store i32 %48, ptr addrspace(271) %49, align 4, !dbg !307
  %50 = tail call ptr @Heap_Alloc(i32 noundef 133120, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !308
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !309
  %52 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !310
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 8, !dbg !311
  store ptr addrspace(271) %51, ptr addrspace(271) %53, align 4, !dbg !312
  %54 = tail call ptr @Heap_Alloc(i32 noundef 133120, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !313
  %55 = addrspacecast ptr %54 to ptr addrspace(271), !dbg !314
  %56 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !315
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 12, !dbg !315
  store ptr addrspace(271) %55, ptr addrspace(271) %57, align 4, !dbg !316
  %58 = tail call ptr @Heap_Alloc(i32 noundef 133120, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !317
  %59 = addrspacecast ptr %58 to ptr addrspace(271), !dbg !318
  %60 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !319
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 16, !dbg !320
  store ptr addrspace(271) %59, ptr addrspace(271) %61, align 4, !dbg !321
  %62 = tail call ptr @Heap_Alloc(i32 noundef 133120, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !322
  %63 = addrspacecast ptr %62 to ptr addrspace(271), !dbg !323
  %64 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !324
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 20, !dbg !324
  store ptr addrspace(271) %63, ptr addrspace(271) %65, align 4, !dbg !325
  %66 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !326
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 6760, !dbg !327
  %68 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !328
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 152, !dbg !329
  %p32fix.1 = addrspacecast ptr addrspace(271) %67 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %69 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(680) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(680) %p32fix.2, i64 680, i1 false), !dbg !330
  %70 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !331
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 20, !dbg !333
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !333
  %73 = and i32 %72, 16, !dbg !334
  %74 = icmp eq i32 %73, 0, !dbg !335
  br i1 %74, label %75, label %98, !dbg !336

75:                                               ; preds = %42
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 832, !dbg !337
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !339
  %78 = tail call ptr @memset(ptr noundef %77, i32 noundef 0, i32 noundef 256) #7, !dbg !340
  %79 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !341
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 144, !dbg !342
  store i32 0, ptr addrspace(271) %80, align 4, !dbg !343
  %81 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !344
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 148, !dbg !345
  store i32 0, ptr addrspace(271) %82, align 4, !dbg !346
  %83 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !347
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !347
  tail call void @Bracket_FillEntrants(ptr noundef %84) #7, !dbg !348
  %85 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !349
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !349
  tail call void @Bracket_ShuffleEntrants(ptr noundef %86) #7, !dbg !350
  %87 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !351
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !351
  tail call void @Bracket_InitMatches(ptr noundef %88) #7, !dbg !352
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68554) #7, !dbg !353
  %89 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !354
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 732, !dbg !355
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !356
  %92 = or i32 %91, 524288, !dbg !357
  store i32 %92, ptr addrspace(271) %90, align 4, !dbg !358
  %93 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !359
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 20
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !361
  %96 = and i32 %95, 16, !dbg !362
  %97 = icmp eq i32 %96, 0, !dbg !363
  br i1 %97, label %131, label %98, !dbg !364

98:                                               ; preds = %42, %75
  %99 = phi ptr addrspace(271) [ %93, %75 ], [ %70, %42 ]
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 144, !dbg !365
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !367
  %102 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !368
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 6724, !dbg !369
  store i32 %101, ptr addrspace(271) %103, align 4, !dbg !370
  %104 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !371
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 148, !dbg !372
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !373
  %107 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !374
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 6728, !dbg !375
  store i32 %106, ptr addrspace(271) %108, align 4, !dbg !376
  %109 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !377
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 7440, !dbg !378
  %111 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !379
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 832, !dbg !380
  %p32fix.3 = addrspacecast ptr addrspace(271) %110 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %112 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(256) %p32fix.3, ptr noundef nonnull align 4 dereferenceable(256) %p32fix.4, i64 256, i1 false), !dbg !381
  %113 = tail call i32 @Grand_Count() #7, !dbg !382
  %114 = icmp eq i32 %113, 0, !dbg !384
  br i1 %114, label %115, label %122, !dbg !385

115:                                              ; preds = %98
  %116 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !386
  %117 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !386
  tail call void @Bracket_LoadImages(ptr noundef %117) #7, !dbg !388
  %118 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !389
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !389
  tail call void @Bracket_ApplyResult(ptr noundef %119) #7, !dbg !390
  %120 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !391
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !391
  tail call void @Bracket_PlayCpuMatches(ptr noundef %121) #7, !dbg !392
  br label %122, !dbg !393

122:                                              ; preds = %115, %98
  %123 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !394
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 132, !dbg !395
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !396
  %126 = icmp ult i32 %125, 5, !dbg !397
  br i1 %126, label %127, label %131, !dbg !397

127:                                              ; preds = %122
  %128 = zext nneg i32 %125 to i64, !dbg !397
  %129 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_Update, i64 %128, !dbg !397
  %130 = load i32, ptr %129, align 4, !dbg !397
  tail call void @Bgm_Play(i32 noundef %130) #7, !dbg !398
  br label %131, !dbg !400

131:                                              ; preds = %122, %127, %75
  %132 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !400
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 6760, !dbg !403
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 6728, !dbg !404
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !404
  %136 = getelementptr %struct.TourMatch, ptr addrspace(271) %132, i32 %135, !dbg !405
  %137 = getelementptr i8, ptr addrspace(271) %136, i32 7442, !dbg !406
  %138 = load i16, ptr addrspace(271) %137, align 2, !dbg !407
  %139 = zext i16 %138 to i32, !dbg !400
  %140 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %133, i32 %139, !dbg !400
  %141 = load i16, ptr addrspace(271) %140, align 4, !dbg !408
  %142 = and i16 %141, 1, !dbg !409
  %143 = icmp eq i16 %142, 0, !dbg !410
  br i1 %143, label %144, label %171, !dbg !411

144:                                              ; preds = %131, %157
  %145 = phi ptr addrspace(271) [ %163, %157 ], [ %136, %131 ]
  %146 = phi i32 [ %162, %157 ], [ %135, %131 ]
  %147 = phi ptr addrspace(271) [ %161, %157 ], [ %134, %131 ]
  %148 = phi ptr addrspace(271) [ %159, %157 ], [ %132, %131 ]
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 6760, !dbg !403
  %150 = getelementptr i8, ptr addrspace(271) %145, i32 7444, !dbg !412
  %151 = load i16, ptr addrspace(271) %150, align 2, !dbg !412
  %152 = zext i16 %151 to i32, !dbg !413
  %153 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %149, i32 %152, !dbg !413
  %154 = load i16, ptr addrspace(271) %153, align 4, !dbg !414
  %155 = and i16 %154, 1, !dbg !415
  %156 = icmp eq i16 %155, 0, !dbg !416
  br i1 %156, label %157, label %171, !dbg !417

157:                                              ; preds = %144
  %158 = add nsw i32 %146, 1, !dbg !418
  store i32 %158, ptr addrspace(271) %147, align 4, !dbg !419
  %159 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !400
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 6760, !dbg !403
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 6728, !dbg !404
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !404
  %163 = getelementptr %struct.TourMatch, ptr addrspace(271) %159, i32 %162, !dbg !405
  %164 = getelementptr i8, ptr addrspace(271) %163, i32 7442, !dbg !406
  %165 = load i16, ptr addrspace(271) %164, align 2, !dbg !407
  %166 = zext i16 %165 to i32, !dbg !400
  %167 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %160, i32 %166, !dbg !400
  %168 = load i16, ptr addrspace(271) %167, align 4, !dbg !408
  %169 = and i16 %168, 1, !dbg !409
  %170 = icmp eq i16 %169, 0, !dbg !420
  br i1 %170, label %144, label %171, !dbg !421, !llvm.loop !422

171:                                              ; preds = %144, %157, %131
  %172 = phi ptr addrspace(271) [ %132, %131 ], [ %159, %157 ], [ %148, %144 ], !dbg !400
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !425
  tail call void @Bracket_SetChipTex(ptr noundef %173) #7, !dbg !426
  %174 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !427
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 736, !dbg !428
  store i32 -1, ptr addrspace(271) %175, align 4, !dbg !429
    #dbg_value(i32 0, !247, !DIExpression(), !430)
  %176 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !431
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 7696, !dbg !434
  %178 = addrspacecast ptr addrspace(271) %177 to ptr, !dbg !435
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 36, !dbg !436
  %180 = load ptr addrspace(271), ptr addrspace(271) %179, align 4, !dbg !436
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !437
  tail call void @TextBox_Init(ptr noundef %178, ptr noundef %181, i32 noundef 1) #7, !dbg !438
  %182 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !439
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 7976, !dbg !440
  %184 = addrspacecast ptr addrspace(271) %183 to ptr, !dbg !441
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 40, !dbg !442
  %186 = load ptr addrspace(271), ptr addrspace(271) %185, align 4, !dbg !442
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !443
  tail call void @TextBox_Init(ptr noundef %184, ptr noundef %187, i32 noundef 3) #7, !dbg !444
    #dbg_value(i32 1, !247, !DIExpression(), !430)
  %188 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !431
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 7836, !dbg !431
  %190 = addrspacecast ptr addrspace(271) %189 to ptr, !dbg !435
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 36, !dbg !436
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !436
  %193 = addrspacecast ptr addrspace(271) %192 to ptr, !dbg !437
  tail call void @TextBox_Init(ptr noundef %190, ptr noundef %193, i32 noundef 2) #7, !dbg !438
  %194 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !439
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 8116, !dbg !439
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !441
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 40, !dbg !442
  %198 = load ptr addrspace(271), ptr addrspace(271) %197, align 4, !dbg !442
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !443
  tail call void @TextBox_Init(ptr noundef %196, ptr noundef %199, i32 noundef 4) #7, !dbg !444
    #dbg_value(i32 2, !247, !DIExpression(), !430)
  ret void, !dbg !445
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !446 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !450 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !453 dso_local void @Bracket_Load(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !457 dso_local void @McFlow_Init(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !460 dso_local void @McFlow_SetDoneCb(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !463 dso_local void @ChrGrid_Build(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !468 dso_local void @Bracket_FillEntrants(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !469 dso_local void @Bracket_ShuffleEntrants(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local void @Bracket_InitMatches(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !471 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !474 dso_local i32 @Grand_Count() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local void @Bracket_LoadImages(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !479 dso_local void @Bracket_ApplyResult(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !480 dso_local void @Bracket_PlayCpuMatches(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !482 dso_local void @Bracket_SetChipTex(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_Term() local_unnamed_addr #1 !dbg !487 {
  %1 = alloca %struct.TTBracketView, align 4, !DIAssignID !538
    #dbg_assign(i1 poison, !489, !DIExpression(), !538, ptr %1, !DIExpression(), !539)
  %2 = load ptr addrspace(271), ptr @sPortBracketGrid, align 4, !dbg !540
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !542
  br i1 %3, label %6, label %4, !dbg !543

4:                                                ; preds = %0
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !544
  tail call void @Heap_Free(ptr noundef %5) #7, !dbg !546
  store ptr addrspace(271) null, ptr @sPortBracketGrid, align 4, !dbg !547
  br label %6, !dbg !548

6:                                                ; preds = %4, %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !549
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1492) %1, i8 0, i64 1492, i1 false), !dbg !550, !DIAssignID !551
    #dbg_assign(i8 0, !489, !DIExpression(), !551, ptr %1, !DIExpression(), !539)
  call void @Port_TagTourBracketPublish(ptr noundef nonnull %1) #7, !dbg !552
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !553
  call void @Port_WorldSceneReset() #7, !dbg !554
  call void @Port_WorldBracketContext(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #7, !dbg !555
  call void @Port_TournamentFrame(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0) #7, !dbg !556
  call void @GetWin_Term() #7, !dbg !557
  call void @Dialog_Term() #7, !dbg !558
  call void @MsgWin_Term() #7, !dbg !559
  call void @McFlow_Term() #7, !dbg !560
  call void @TourBg_Term() #7, !dbg !561
    #dbg_value(i32 0, !537, !DIExpression(), !562)
    #dbg_value(i32 0, !537, !DIExpression(), !562)
  %7 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !563
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !566
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !567
  call void @Flash_Destroy(ptr noundef %9) #7, !dbg !568
    #dbg_value(i32 1, !537, !DIExpression(), !562)
  %10 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !563
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 92, !dbg !563
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !567
  call void @Flash_Destroy(ptr noundef %12) #7, !dbg !568
    #dbg_value(i32 2, !537, !DIExpression(), !562)
  %13 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !563
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 136, !dbg !563
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !567
  call void @Flash_Destroy(ptr noundef %15) #7, !dbg !568
    #dbg_value(i32 3, !537, !DIExpression(), !562)
  %16 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !563
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 180, !dbg !563
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !567
  call void @Flash_Destroy(ptr noundef %18) #7, !dbg !568
    #dbg_value(i32 4, !537, !DIExpression(), !562)
  %19 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !563
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 224, !dbg !563
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !567
  call void @Flash_Destroy(ptr noundef %21) #7, !dbg !568
    #dbg_value(i32 5, !537, !DIExpression(), !562)
  %22 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !563
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 268, !dbg !563
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !567
  call void @Flash_Destroy(ptr noundef %24) #7, !dbg !568
    #dbg_value(i32 6, !537, !DIExpression(), !562)
  call void @Port_BracketFreePortraits() #7, !dbg !569
  %25 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !571
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 8, !dbg !573
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !571
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !574
  br i1 %28, label %34, label %29, !dbg !575

29:                                               ; preds = %6
  %30 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !576
  call void @Heap_Free(ptr noundef %30) #7, !dbg !578
  %31 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !579
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !580
  store ptr addrspace(271) null, ptr addrspace(271) %32, align 4, !dbg !581
  %33 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !582
  br label %34, !dbg !584

34:                                               ; preds = %29, %6
  %35 = phi ptr addrspace(271) [ %33, %29 ], [ %25, %6 ], !dbg !582
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !582
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !582
  %38 = icmp eq ptr addrspace(271) %37, null, !dbg !585
  br i1 %38, label %44, label %39, !dbg !586

39:                                               ; preds = %34
  %40 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !587
  call void @Heap_Free(ptr noundef %40) #7, !dbg !589
  %41 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !590
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 12, !dbg !590
  store ptr addrspace(271) null, ptr addrspace(271) %42, align 4, !dbg !591
  %43 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !592
  br label %44, !dbg !594

44:                                               ; preds = %39, %34
  %45 = phi ptr addrspace(271) [ %43, %39 ], [ %35, %34 ], !dbg !592
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !595
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !592
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !596
  br i1 %48, label %54, label %49, !dbg !597

49:                                               ; preds = %44
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !598
  call void @Heap_Free(ptr noundef %50) #7, !dbg !600
  %51 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !601
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !602
  store ptr addrspace(271) null, ptr addrspace(271) %52, align 4, !dbg !603
  %53 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !604
  br label %54, !dbg !606

54:                                               ; preds = %49, %44
  %55 = phi ptr addrspace(271) [ %53, %49 ], [ %45, %44 ], !dbg !604
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 20, !dbg !604
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !604
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !607
  br i1 %58, label %64, label %59, !dbg !608

59:                                               ; preds = %54
  %60 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !609
  call void @Heap_Free(ptr noundef %60) #7, !dbg !611
  %61 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !612
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 20, !dbg !612
  store ptr addrspace(271) null, ptr addrspace(271) %62, align 4, !dbg !613
  %63 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !614
  br label %64, !dbg !616

64:                                               ; preds = %59, %54
  %65 = phi ptr addrspace(271) [ %63, %59 ], [ %55, %54 ], !dbg !614
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !617
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !617
  %68 = icmp eq ptr addrspace(271) %67, null, !dbg !618
  br i1 %68, label %74, label %69, !dbg !619

69:                                               ; preds = %64
  %70 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !620
  call void @Heap_Free(ptr noundef %70) #7, !dbg !622
  %71 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !623
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !624
  store ptr addrspace(271) null, ptr addrspace(271) %72, align 4, !dbg !625
  %73 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !626
  br label %74, !dbg !628

74:                                               ; preds = %69, %64
  %75 = phi ptr addrspace(271) [ %73, %69 ], [ %65, %64 ], !dbg !626
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 44, !dbg !629
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !629
  %78 = icmp eq ptr addrspace(271) %77, null, !dbg !630
  br i1 %78, label %84, label %79, !dbg !631

79:                                               ; preds = %74
  %80 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !632
  call void @Heap_Free(ptr noundef %80) #7, !dbg !634
  %81 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !635
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 44, !dbg !636
  store ptr addrspace(271) null, ptr addrspace(271) %82, align 4, !dbg !637
  %83 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !638
  br label %84, !dbg !640

84:                                               ; preds = %79, %74
  %85 = phi ptr addrspace(271) [ %83, %79 ], [ %75, %74 ], !dbg !638
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !641
  %87 = icmp eq ptr addrspace(271) %86, null, !dbg !642
  br i1 %87, label %92, label %88, !dbg !643

88:                                               ; preds = %84
  %89 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !644
  call void @Heap_Free(ptr noundef %89) #7, !dbg !646
  %90 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !647
  store ptr addrspace(271) null, ptr addrspace(271) %90, align 4, !dbg !648
  %91 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !649
  br label %92, !dbg !651

92:                                               ; preds = %88, %84
  %93 = phi ptr addrspace(271) [ %91, %88 ], [ %85, %84 ], !dbg !649
  %94 = icmp eq ptr addrspace(271) %93, null, !dbg !652
  br i1 %94, label %97, label %95, !dbg !653

95:                                               ; preds = %92
  %96 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !654
  call void @Heap_Free(ptr noundef %96) #7, !dbg !656
  store ptr addrspace(271) null, ptr @gBracket, align 4, !dbg !657
  br label %97, !dbg !658

97:                                               ; preds = %95, %92
  ret void, !dbg !659
}

; Function Attrs: noimplicitfloat
declare !dbg !660 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local void @Port_TagTourBracketPublish(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local void @Port_WorldSceneReset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !669 dso_local void @Port_WorldBracketContext(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !672 dso_local void @Port_TournamentFrame(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local void @GetWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local void @Dialog_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local void @MsgWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !676 dso_local void @McFlow_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !677 dso_local void @TourBg_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !682 dso_local void @Port_BracketFreePortraits() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_Draw() local_unnamed_addr #1 !dbg !683 {
  %1 = alloca %struct.TTBracketView, align 4, !DIAssignID !719
    #dbg_assign(i1 poison, !695, !DIExpression(), !719, ptr %1, !DIExpression(), !720)
  %2 = alloca %struct.TTTeam, align 4, !DIAssignID !721
    #dbg_assign(i1 poison, !705, !DIExpression(), !721, ptr %2, !DIExpression(), !722)
  %3 = tail call i32 @Port_TagTourActive() #7, !dbg !723
  %4 = icmp ne i32 %3, 0, !dbg !724
  %5 = zext i1 %4 to i32, !dbg !725
    #dbg_value(i32 %5, !685, !DIExpression(), !726)
  %6 = tail call i32 @Port_SeriesKind() #7, !dbg !727
    #dbg_value(i32 %6, !686, !DIExpression(), !726)
  %7 = tail call i32 @Port_BigTournamentHostEnabled() #7, !dbg !728
  %8 = icmp ne i32 %7, 0, !dbg !729
  %9 = icmp ne i32 %6, 0, !dbg !730
  %10 = select i1 %8, i1 true, i1 %9, !dbg !730
    #dbg_value(i1 %10, !687, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !726)
  br i1 %10, label %11, label %13, !dbg !731

11:                                               ; preds = %0
  %12 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !733
  tail call void @Port_BigTournamentVoiceState(i32 noundef %12) #7, !dbg !734
  br label %13, !dbg !734

13:                                               ; preds = %11, %0
  %14 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !735
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !735
  %16 = tail call i32 @Port_WorldSceneDialogue(ptr noundef %15) #7, !dbg !736
  %17 = icmp ne i32 %16, 0, !dbg !737
  %18 = select i1 %17, i1 true, i1 %9, !dbg !738
  %19 = xor i1 %10, true, !dbg !738
  %20 = or i1 %18, %19, !dbg !738
  br i1 %20, label %27, label %21, !dbg !738

21:                                               ; preds = %13
  %22 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !739
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 736, !dbg !740
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !740
  %25 = tail call i32 @Port_BigTournamentUsesCaption(i32 noundef %24) #7, !dbg !741
  %26 = icmp ne i32 %25, 0, !dbg !742
  br label %27

27:                                               ; preds = %13, %21
  %28 = phi i1 [ %18, %13 ], [ %26, %21 ]
    #dbg_value(i1 %28, !688, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !726)
  %29 = tail call i32 @Port_WorldSceneEnabled() #7, !dbg !743
    #dbg_value(i32 %29, !689, !DIExpression(), !726)
  %30 = icmp ne i32 %29, 0, !dbg !744
  %31 = or i1 %10, %30, !dbg !745
  br i1 %31, label %32, label %48, !dbg !745

32:                                               ; preds = %27
  %33 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 336), align 16, !dbg !746
  %34 = lshr i32 %33, 21, !dbg !747
  %35 = and i32 %34, 1, !dbg !747
    #dbg_value(i32 %35, !690, !DIExpression(), !748)
  %36 = shl i32 %33, 11, !dbg !749
  %37 = ashr i32 %36, 31, !dbg !749
  %38 = add nsw i32 %37, %35, !dbg !750
    #dbg_value(i32 %38, !690, !DIExpression(), !748)
  %39 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !751
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 6712, !dbg !752
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !752
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 732, !dbg !753
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !753
  %44 = lshr i32 %43, 2, !dbg !754
  %45 = and i32 %44, 1, !dbg !754
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 6716, !dbg !755
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !755
  tail call void @Port_WorldBracketContext(i32 noundef %41, i32 noundef %45, i32 noundef %38, i32 noundef %47) #7, !dbg !756
  br label %48, !dbg !757

48:                                               ; preds = %27, %32
  %49 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !758
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 6724, !dbg !759
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !759
  tail call void @Port_TournamentFrame(i32 noundef 3, i32 noundef 0, i32 noundef 0, i32 noundef %51) #7, !dbg !760
  %52 = tail call i32 @Port_TagTourActive() #7, !dbg !761
  %53 = icmp eq i32 %52, 0, !dbg !762
  br i1 %53, label %65, label %54, !dbg !763

54:                                               ; preds = %48
  %55 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !764
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 732, !dbg !765
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !765
  %58 = and i32 %57, 4, !dbg !766
  %59 = icmp eq i32 %58, 0, !dbg !767
  br i1 %59, label %65, label %60, !dbg !768

60:                                               ; preds = %54
  %61 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !769
  %62 = tail call i32 @Port_TagTourCpuMatch(ptr noundef %61) #7, !dbg !770
  %63 = icmp ne i32 %62, 0, !dbg !771
  %64 = zext i1 %63 to i32, !dbg !772
  br label %65

65:                                               ; preds = %60, %54, %48
  %66 = phi i32 [ 0, %54 ], [ 0, %48 ], [ %64, %60 ], !dbg !773
    #dbg_value(i32 %66, !693, !DIExpression(), !773)
  tail call void @Port_TagTourHudState(i32 noundef -1, i32 noundef -1, i32 noundef -1, i32 noundef %66) #7, !dbg !774
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #8, !dbg !775
  %67 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 1492) #7, !dbg !776
  store i32 %5, ptr %1, align 4, !dbg !777, !DIAssignID !778
    #dbg_assign(i32 %5, !695, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !778, ptr %1, !DIExpression(), !720)
  %68 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !779
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 6724, !dbg !780
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !781
  %71 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !782
  store i32 %70, ptr %71, align 4, !dbg !783, !DIAssignID !784
    #dbg_assign(i32 %70, !695, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !784, ptr %71, !DIExpression(), !720)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 6728, !dbg !785
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !786
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !787
  store i32 %73, ptr %74, align 4, !dbg !788, !DIAssignID !789
    #dbg_assign(i32 %73, !695, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !789, ptr %74, !DIExpression(), !720)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 732, !dbg !790
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !791
  %77 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !792
  store i32 %76, ptr %77, align 4, !dbg !793, !DIAssignID !794
    #dbg_assign(i32 %76, !695, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !794, ptr %77, !DIExpression(), !720)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 740, !dbg !795
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !796
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !797
  store i32 %79, ptr %80, align 4, !dbg !798, !DIAssignID !799
    #dbg_assign(i32 %79, !695, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !799, ptr %80, !DIExpression(), !720)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 6716, !dbg !800
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !801
  %83 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !802
  store i32 %82, ptr %83, align 4, !dbg !803, !DIAssignID !804
    #dbg_assign(i32 %82, !695, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !804, ptr %83, !DIExpression(), !720)
  br i1 %4, label %84, label %219, !dbg !805

84:                                               ; preds = %65
  %85 = icmp ult i32 %73, 16, !dbg !806
  br i1 %85, label %86, label %109, !dbg !806

86:                                               ; preds = %84
  %87 = getelementptr inbounds nuw %struct.TourMatch, ptr addrspace(271) %68, i32 %73, !dbg !807
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 7442, !dbg !808
  %89 = load i16, ptr addrspace(271) %88, align 2, !dbg !809
    #dbg_value(i16 %89, !699, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !810)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 7444, !dbg !811
  %91 = load i16, ptr addrspace(271) %90, align 2, !dbg !812
    #dbg_value(i16 %91, !704, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !810)
  %92 = icmp ult i16 %89, 17
  %93 = icmp ult i16 %91, 17
  %94 = select i1 %92, i1 %93, i1 false, !dbg !813
  br i1 %94, label %95, label %109, !dbg !813

95:                                               ; preds = %86
    #dbg_value(i16 %91, !704, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !810)
    #dbg_value(i16 %89, !699, !DIExpression(DW_OP_LLVM_convert, 16, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !810)
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 6760, !dbg !815
  %97 = zext nneg i16 %89 to i32, !dbg !816
  %98 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %96, i32 %97, !dbg !816
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 2, !dbg !817
  %100 = load i16, ptr addrspace(271) %99, align 2, !dbg !817
  %101 = zext i16 %100 to i32, !dbg !816
  %102 = add nsw i32 %101, -21504, !dbg !818
  %103 = zext nneg i16 %91 to i32, !dbg !819
  %104 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %96, i32 %103, !dbg !819
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 2, !dbg !820
  %106 = load i16, ptr addrspace(271) %105, align 2, !dbg !820
  %107 = zext i16 %106 to i32, !dbg !819
  %108 = add nsw i32 %107, -21504, !dbg !821
  call void @Port_TourPair(i32 noundef %102, i32 noundef %108) #7, !dbg !822
  br label %109, !dbg !822

109:                                              ; preds = %86, %95, %84
    #dbg_value(i32 0, !697, !DIExpression(), !720)
  %110 = getelementptr inbounds nuw i8, ptr %1, i64 284
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 352
  %112 = getelementptr inbounds nuw i8, ptr %1, i64 420
  %113 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 488
  %115 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %116 = getelementptr inbounds nuw i8, ptr %1, i64 556
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 896
  %118 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %119 = getelementptr inbounds nuw i8, ptr %2, i64 56
  %120 = getelementptr inbounds nuw i8, ptr %2, i64 60
  %121 = getelementptr inbounds nuw i8, ptr %2, i64 80
  %122 = getelementptr inbounds nuw i8, ptr %2, i64 84
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 104
  %124 = getelementptr inbounds nuw i8, ptr %2, i64 108
  %125 = getelementptr inbounds nuw i8, ptr %2, i64 128
  %126 = getelementptr inbounds nuw i8, ptr %2, i64 132
  br label %133, !dbg !823

127:                                              ; preds = %185
  %128 = load ptr addrspace(271), ptr @gBracket, align 4
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 7440
  %130 = getelementptr inbounds nuw i8, ptr %1, i64 1236
  %131 = getelementptr inbounds nuw i8, ptr %1, i64 1300
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 1428
    #dbg_value(i32 0, !697, !DIExpression(), !720)
  br label %188, !dbg !824

133:                                              ; preds = %109, %185
  %134 = phi i64 [ 0, %109 ], [ %186, %185 ]
    #dbg_value(i64 %134, !697, !DIExpression(), !720)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #8, !dbg !825
  %135 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !826
  %136 = trunc nuw nsw i64 %134 to i32, !dbg !826
  %137 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %135, i32 %136, !dbg !826
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 6762, !dbg !827
  %139 = load i16, ptr addrspace(271) %138, align 2, !dbg !827
  %140 = zext i16 %139 to i32, !dbg !826
  %141 = add nsw i32 %140, -21504, !dbg !828
    #dbg_value(i32 %141, !718, !DIExpression(), !722)
  %142 = getelementptr inbounds nuw i32, ptr %110, i64 %134, !dbg !829
  store i32 %141, ptr %142, align 4, !dbg !830
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 6760, !dbg !831
  %144 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %143, i32 %136, !dbg !832
  %145 = load i16, ptr addrspace(271) %144, align 4, !dbg !833
  %146 = zext i16 %145 to i32, !dbg !834
  %147 = getelementptr inbounds nuw i32, ptr %111, i64 %134, !dbg !835
  store i32 %146, ptr %147, align 4, !dbg !836
  %148 = call i32 @Port_TagTourTeam(i32 noundef %141, ptr noundef nonnull %2) #7, !dbg !837
  %149 = icmp eq i32 %148, 0, !dbg !839
  br i1 %149, label %185, label %150, !dbg !840

150:                                              ; preds = %133
  %151 = load i32, ptr %2, align 4, !dbg !841
  %152 = getelementptr inbounds nuw i32, ptr %112, i64 %134, !dbg !843
  store i32 %151, ptr %152, align 4, !dbg !844
  %153 = load i32, ptr %113, align 4, !dbg !845
  %154 = getelementptr inbounds nuw i32, ptr %114, i64 %134, !dbg !846
  store i32 %153, ptr %154, align 4, !dbg !847
    #dbg_value(i32 0, !698, !DIExpression(), !720)
  %155 = icmp sgt i32 %151, 0, !dbg !848
  br i1 %155, label %156, label %185, !dbg !850

156:                                              ; preds = %150
  %157 = getelementptr inbounds nuw [5 x i32], ptr %116, i64 %134
  %158 = getelementptr inbounds nuw [5 x i32], ptr %117, i64 %134
    #dbg_value(i64 0, !698, !DIExpression(), !720)
  %159 = load i32, ptr %115, align 4, !dbg !851
  store i32 %159, ptr %157, align 4, !dbg !853
  %160 = load i32, ptr %118, align 4, !dbg !854
  store i32 %160, ptr %158, align 4, !dbg !855
    #dbg_value(i64 1, !698, !DIExpression(), !720)
  %161 = icmp eq i32 %151, 1, !dbg !856
  br i1 %161, label %185, label %162, !dbg !857, !llvm.loop !858

162:                                              ; preds = %156
    #dbg_value(i64 1, !698, !DIExpression(), !720)
  %163 = load i32, ptr %119, align 4, !dbg !861
  %164 = getelementptr inbounds nuw i8, ptr %157, i64 4, !dbg !862
  store i32 %163, ptr %164, align 4, !dbg !863
  %165 = load i32, ptr %120, align 4, !dbg !864
  %166 = getelementptr inbounds nuw i8, ptr %158, i64 4, !dbg !865
  store i32 %165, ptr %166, align 4, !dbg !866
    #dbg_value(i64 2, !698, !DIExpression(), !720)
  %167 = icmp eq i32 %151, 2, !dbg !867
  br i1 %167, label %185, label %168, !dbg !868, !llvm.loop !858

168:                                              ; preds = %162
    #dbg_value(i64 2, !698, !DIExpression(), !720)
  %169 = load i32, ptr %121, align 4, !dbg !869
  %170 = getelementptr inbounds nuw i8, ptr %157, i64 8, !dbg !862
  store i32 %169, ptr %170, align 4, !dbg !870
  %171 = load i32, ptr %122, align 4, !dbg !871
  %172 = getelementptr inbounds nuw i8, ptr %158, i64 8, !dbg !865
  store i32 %171, ptr %172, align 4, !dbg !872
    #dbg_value(i64 3, !698, !DIExpression(), !720)
  %173 = icmp eq i32 %151, 3, !dbg !873
  br i1 %173, label %185, label %174, !dbg !874, !llvm.loop !858

174:                                              ; preds = %168
    #dbg_value(i64 3, !698, !DIExpression(), !720)
  %175 = load i32, ptr %123, align 4, !dbg !875
  %176 = getelementptr inbounds nuw i8, ptr %157, i64 12, !dbg !862
  store i32 %175, ptr %176, align 4, !dbg !876
  %177 = load i32, ptr %124, align 4, !dbg !877
  %178 = getelementptr inbounds nuw i8, ptr %158, i64 12, !dbg !865
  store i32 %177, ptr %178, align 4, !dbg !878
    #dbg_value(i64 4, !698, !DIExpression(), !720)
  %179 = icmp eq i32 %151, 4, !dbg !879
  br i1 %179, label %185, label %180, !dbg !880, !llvm.loop !858

180:                                              ; preds = %174
    #dbg_value(i64 4, !698, !DIExpression(), !720)
  %181 = load i32, ptr %125, align 4, !dbg !881
  %182 = getelementptr inbounds nuw i8, ptr %157, i64 16, !dbg !862
  store i32 %181, ptr %182, align 4, !dbg !882
  %183 = load i32, ptr %126, align 4, !dbg !883
  %184 = getelementptr inbounds nuw i8, ptr %158, i64 16, !dbg !865
  store i32 %183, ptr %184, align 4, !dbg !884
    #dbg_value(i64 5, !698, !DIExpression(), !720)
  br label %185, !dbg !885

185:                                              ; preds = %156, %162, %168, %174, %180, %150, %133
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #8, !dbg !886
  %186 = add nuw nsw i64 %134, 1, !dbg !887
    #dbg_value(i64 %186, !697, !DIExpression(), !720)
  %187 = icmp eq i64 %186, 17, !dbg !888
  br i1 %187, label %127, label %133, !dbg !889, !llvm.loop !890

188:                                              ; preds = %127, %188
  %189 = phi i64 [ 0, %127 ], [ %208, %188 ]
    #dbg_value(i64 %189, !697, !DIExpression(), !720)
  %190 = trunc nuw nsw i64 %189 to i32, !dbg !893
  %191 = getelementptr inbounds nuw %struct.TourMatch, ptr addrspace(271) %129, i32 %190, !dbg !893
  %192 = load i16, ptr addrspace(271) %191, align 4, !dbg !896
  %193 = zext i16 %192 to i32, !dbg !897
  %194 = getelementptr inbounds nuw i32, ptr %130, i64 %189, !dbg !898
  store i32 %193, ptr %194, align 4, !dbg !899
  %195 = getelementptr inbounds nuw %struct.TourMatch, ptr addrspace(271) %128, i32 %190, !dbg !900
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 7442, !dbg !901
  %197 = load i16, ptr addrspace(271) %196, align 2, !dbg !902
  %198 = zext i16 %197 to i32, !dbg !903
  %199 = getelementptr inbounds nuw [2 x i32], ptr %131, i64 %189, !dbg !904
  store i32 %198, ptr %199, align 4, !dbg !905
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 7444, !dbg !906
  %201 = load i16, ptr addrspace(271) %200, align 2, !dbg !907
  %202 = zext i16 %201 to i32, !dbg !908
  %203 = getelementptr inbounds nuw i8, ptr %199, i64 4, !dbg !909
  store i32 %202, ptr %203, align 4, !dbg !910
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 7446, !dbg !911
  %205 = load i16, ptr addrspace(271) %204, align 2, !dbg !912
  %206 = zext i16 %205 to i32, !dbg !913
  %207 = getelementptr inbounds nuw i32, ptr %132, i64 %189, !dbg !914
  store i32 %206, ptr %207, align 4, !dbg !915
  %208 = add nuw nsw i64 %189, 1, !dbg !916
    #dbg_value(i64 %208, !697, !DIExpression(), !720)
  %209 = icmp eq i64 %208, 16, !dbg !917
  br i1 %209, label %210, label %188, !dbg !918, !llvm.loop !919

210:                                              ; preds = %188
  %211 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !922
  call void @Grand_View(ptr noundef nonnull %211) #7, !dbg !923
  call void @Port_TagTourBracketPublish(ptr noundef nonnull %1) #7, !dbg !924
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !925
  call void @TourBg_Draw() #7, !dbg !926
  %212 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !927
  %213 = addrspacecast ptr addrspace(271) %212 to ptr, !dbg !927
  call void @Bracket_SetupDraw(ptr noundef %213) #7, !dbg !928
  %214 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !929
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 732, !dbg !931
  %216 = load i32, ptr addrspace(271) %215, align 4, !dbg !931
  %217 = and i32 %216, 262144, !dbg !932
  %218 = icmp eq i32 %217, 0, !dbg !933
  br i1 %218, label %261, label %240, !dbg !934

219:                                              ; preds = %65
  %220 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !922
  call void @Grand_View(ptr noundef nonnull %220) #7, !dbg !923
  call void @Port_TagTourBracketPublish(ptr noundef nonnull %1) #7, !dbg !924
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #8, !dbg !925
  call void @TourBg_Draw() #7, !dbg !926
  %221 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !927
  %222 = addrspacecast ptr addrspace(271) %221 to ptr, !dbg !927
  call void @Bracket_SetupDraw(ptr noundef %222) #7, !dbg !928
  %223 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !935
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 48, !dbg !937
  %225 = addrspacecast ptr addrspace(271) %224 to ptr, !dbg !938
  call void @Port_TournamentDraw(ptr noundef %225, ptr noundef null) #7, !dbg !939
  %226 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !940
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 92, !dbg !940
  %228 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !942
  call void @Port_TournamentDraw(ptr noundef %228, ptr noundef null) #7, !dbg !943
  %229 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !944
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 136, !dbg !944
  %231 = addrspacecast ptr addrspace(271) %230 to ptr, !dbg !946
  call void @Port_TournamentDraw(ptr noundef %231, ptr noundef null) #7, !dbg !947
  %232 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !929
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 732, !dbg !931
  %234 = load i32, ptr addrspace(271) %233, align 4, !dbg !931
  %235 = and i32 %234, 262144, !dbg !932
  %236 = icmp eq i32 %235, 0, !dbg !948
  br i1 %236, label %261, label %237, !dbg !949

237:                                              ; preds = %219
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 224, !dbg !950
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !953
  call void @Port_TournamentDraw(ptr noundef %239, ptr noundef null) #7, !dbg !954
  br label %240, !dbg !954

240:                                              ; preds = %210, %237
  br i1 %10, label %245, label %241, !dbg !955

241:                                              ; preds = %240
  %242 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !957
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 268, !dbg !957
  %244 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !958
  call void @Port_TournamentDraw(ptr noundef %244, ptr noundef null) #7, !dbg !959
  br label %245, !dbg !959

245:                                              ; preds = %241, %240
  br i1 %28, label %257, label %246, !dbg !960

246:                                              ; preds = %245
  %247 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !962
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 732, !dbg !963
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !963
  %250 = and i32 %249, 8, !dbg !964
  %251 = icmp eq i32 %250, 0, !dbg !965
  br i1 %251, label %252, label %255, !dbg !966

252:                                              ; preds = %246
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 736, !dbg !967
  %254 = load i32, ptr addrspace(271) %253, align 4, !dbg !967
  br label %255, !dbg !968

255:                                              ; preds = %246, %252
  %256 = phi i32 [ %254, %252 ], [ -1, %246 ], !dbg !968
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %256) #7, !dbg !969
  br label %257, !dbg !969

257:                                              ; preds = %255, %245
  %258 = call i32 @Port_WorldSceneEnabled() #7, !dbg !970
  %259 = icmp ne i32 %258, 0, !dbg !972
  %260 = or i1 %10, %259, !dbg !973
  br i1 %260, label %291, label %286, !dbg !973

261:                                              ; preds = %219, %210
  %262 = phi i32 [ %234, %219 ], [ %216, %210 ]
  %263 = phi ptr addrspace(271) [ %232, %219 ], [ %214, %210 ]
  br i1 %28, label %272, label %264, !dbg !974

264:                                              ; preds = %261
  %265 = and i32 %262, 8, !dbg !977
  %266 = icmp eq i32 %265, 0, !dbg !978
  br i1 %266, label %267, label %270, !dbg !979

267:                                              ; preds = %264
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 736, !dbg !980
  %269 = load i32, ptr addrspace(271) %268, align 4, !dbg !980
  br label %270, !dbg !981

270:                                              ; preds = %264, %267
  %271 = phi i32 [ %269, %267 ], [ -1, %264 ], !dbg !981
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %271) #7, !dbg !982
  br label %272, !dbg !982

272:                                              ; preds = %270, %261
  %273 = call i32 @Port_WorldSceneEnabled() #7, !dbg !983
  %274 = icmp ne i32 %273, 0, !dbg !985
  %275 = or i1 %10, %274, !dbg !986
  br i1 %275, label %280, label %276, !dbg !986

276:                                              ; preds = %272
  %277 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !987
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 180, !dbg !987
  %279 = addrspacecast ptr addrspace(271) %278 to ptr, !dbg !988
  call void @Port_TournamentDraw(ptr noundef %279, ptr noundef null) #7, !dbg !989
  br label %280, !dbg !989

280:                                              ; preds = %276, %272
  br i1 %4, label %285, label %281, !dbg !990

281:                                              ; preds = %280
  %282 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !992
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 224, !dbg !992
  %284 = addrspacecast ptr addrspace(271) %283 to ptr, !dbg !993
  call void @Port_TournamentDraw(ptr noundef %284, ptr noundef null) #7, !dbg !994
  br label %285, !dbg !994

285:                                              ; preds = %281, %280
  br i1 %10, label %291, label %286, !dbg !995

286:                                              ; preds = %285, %257
  %287 = phi i32 [ 180, %257 ], [ 268, %285 ]
  %288 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !997
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 %287, !dbg !997
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !997
  call void @Port_TournamentDraw(ptr noundef %290, ptr noundef null) #7, !dbg !997
  br label %291, !dbg !998

291:                                              ; preds = %286, %285, %257
  call void @GetWin_Draw() #7, !dbg !998
  ret void, !dbg !999
}

; Function Attrs: noimplicitfloat
declare !dbg !1000 dso_local i32 @Port_TagTourActive() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1002 dso_local i32 @Port_SeriesKind() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1004 dso_local i32 @Port_BigTournamentHostEnabled() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1005 dso_local void @Port_BigTournamentVoiceState(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1008 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1011 dso_local i32 @Port_WorldSceneDialogue(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1014 dso_local i32 @Port_BigTournamentUsesCaption(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1015 dso_local i32 @Port_WorldSceneEnabled() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1016 dso_local i32 @Port_TagTourCpuMatch(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1017 dso_local void @Port_TagTourHudState(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1018 dso_local void @Port_TourPair(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local i32 @Port_TagTourTeam(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1025 dso_local void @Grand_View(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1029 dso_local void @TourBg_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1030 dso_local void @Bracket_SetupDraw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1031 dso_local void @Port_TournamentDraw(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1036 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1039 dso_local void @GetWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_Update() local_unnamed_addr #1 !dbg !1040 {
    #dbg_value(i32 0, !1042, !DIExpression(), !1055)
  %1 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1056
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1057
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1058
  tail call void @Flash_Advance(ptr noundef %3) #7, !dbg !1059
  %4 = tail call i32 @Port_WorldSceneEnabled() #7, !dbg !1060
  %5 = icmp eq i32 %4, 0, !dbg !1061
  br i1 %5, label %6, label %9, !dbg !1062

6:                                                ; preds = %0
  %7 = tail call i32 @Port_SeriesKind() #7, !dbg !1063
  %8 = icmp eq i32 %7, 0, !dbg !1064
  br i1 %8, label %34, label %9, !dbg !1065

9:                                                ; preds = %6, %0
  %10 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1066
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 56, !dbg !1067
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1067
  %13 = and i32 %12, 9, !dbg !1068
  %14 = icmp eq i32 %13, 1, !dbg !1068
  br i1 %14, label %15, label %34, !dbg !1068

15:                                               ; preds = %9
    #dbg_value(i32 0, !1043, !DIExpression(), !1069)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !1070
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1072
  tail call void @Flash_Advance(ptr noundef %17) #7, !dbg !1073
    #dbg_value(i32 1, !1043, !DIExpression(), !1069)
  %18 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1074
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 56, !dbg !1075
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1075
  %21 = and i32 %20, 8, !dbg !1076
  %22 = icmp eq i32 %21, 0, !dbg !1077
  br i1 %22, label %23, label %34, !dbg !1078

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 48, !dbg !1070
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1072
  tail call void @Flash_Advance(ptr noundef %25) #7, !dbg !1073
    #dbg_value(i32 2, !1043, !DIExpression(), !1069)
  %26 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1074
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 56, !dbg !1075
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1075
  %29 = and i32 %28, 8, !dbg !1076
  %30 = icmp eq i32 %29, 0, !dbg !1077
  br i1 %30, label %31, label %34, !dbg !1079

31:                                               ; preds = %23
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !1070
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1072
  tail call void @Flash_Advance(ptr noundef %33) #7, !dbg !1073
    #dbg_value(i32 3, !1043, !DIExpression(), !1069)
  br label %34, !dbg !1080

34:                                               ; preds = %15, %23, %31, %9, %6
    #dbg_value(i32 1, !1042, !DIExpression(), !1055)
  %35 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1056
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 92, !dbg !1056
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1058
  tail call void @Flash_Advance(ptr noundef %37) #7, !dbg !1059
    #dbg_value(i32 2, !1042, !DIExpression(), !1055)
  %38 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1056
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 136, !dbg !1056
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1058
  tail call void @Flash_Advance(ptr noundef %40) #7, !dbg !1059
    #dbg_value(i32 3, !1042, !DIExpression(), !1055)
  %41 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1056
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 180, !dbg !1056
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !1058
  tail call void @Flash_Advance(ptr noundef %43) #7, !dbg !1059
    #dbg_value(i32 4, !1042, !DIExpression(), !1055)
  %44 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1056
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 224, !dbg !1056
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1058
  tail call void @Flash_Advance(ptr noundef %46) #7, !dbg !1059
    #dbg_value(i32 5, !1042, !DIExpression(), !1055)
  %47 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1056
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 268, !dbg !1056
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1058
  tail call void @Flash_Advance(ptr noundef %49) #7, !dbg !1059
    #dbg_value(i32 6, !1042, !DIExpression(), !1055)
  %50 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1081
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 732, !dbg !1083
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1083
  %53 = and i32 %52, 524288, !dbg !1084
  %54 = icmp eq i32 %53, 0, !dbg !1085
  br i1 %54, label %72, label %55, !dbg !1086

55:                                               ; preds = %34
  %56 = tail call i32 @StreamSe_GetStat(i32 noundef 0) #7, !dbg !1087
  %57 = icmp eq i32 %56, 5, !dbg !1090
  br i1 %57, label %58, label %72, !dbg !1091

58:                                               ; preds = %55
  %59 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1092
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 132, !dbg !1094
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1095
  %62 = icmp ult i32 %61, 5, !dbg !1096
  br i1 %62, label %63, label %67, !dbg !1096

63:                                               ; preds = %58
  %64 = zext nneg i32 %61 to i64, !dbg !1096
  %65 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_Update, i64 %64, !dbg !1096
  %66 = load i32, ptr %65, align 4, !dbg !1096
  tail call void @Bgm_Play(i32 noundef %66) #7, !dbg !1097
  br label %67, !dbg !1099

67:                                               ; preds = %58, %63
  %68 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1099
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 732, !dbg !1100
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1101
  %71 = and i32 %70, -524289, !dbg !1102
  store i32 %71, ptr addrspace(271) %69, align 4, !dbg !1103
  br label %72, !dbg !1104

72:                                               ; preds = %55, %67, %34
  %73 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1105
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 732, !dbg !1107
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1107
  %76 = and i32 %75, 1024, !dbg !1108
  %77 = icmp eq i32 %76, 0, !dbg !1109
  br i1 %77, label %95, label %78, !dbg !1110

78:                                               ; preds = %72
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 6736, !dbg !1111
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1111
  %81 = sitofp i32 %80 to float, !dbg !1113
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 6740, !dbg !1114
  %83 = load float, ptr addrspace(271) %82, align 4, !dbg !1115
  %84 = fadd float %83, %81, !dbg !1116
  store float %84, ptr addrspace(271) %82, align 4, !dbg !1117
  %85 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1118
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 6740, !dbg !1120
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !1120
  %88 = fptosi float %87 to i32, !dbg !1121
  %89 = icmp sgt i32 %88, 511, !dbg !1122
  br i1 %89, label %90, label %95, !dbg !1123

90:                                               ; preds = %78
  store float 5.120000e+02, ptr addrspace(271) %86, align 4, !dbg !1124
  %91 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1126
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 732, !dbg !1127
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1128
  %94 = xor i32 %93, 1024, !dbg !1129
  store i32 %94, ptr addrspace(271) %92, align 4, !dbg !1130
  br label %95, !dbg !1131

95:                                               ; preds = %78, %90, %72
  %96 = tail call i32 @Grand_Count() #7, !dbg !1132
  %97 = icmp eq i32 %96, 0, !dbg !1134
  %98 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1055
  br i1 %97, label %114, label %99, !dbg !1135

99:                                               ; preds = %95
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 6712, !dbg !1136
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1136
  %102 = icmp eq i32 %101, 0, !dbg !1139
  br i1 %102, label %358, label %103, !dbg !1140

103:                                              ; preds = %99
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 6716, !dbg !1141
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1141
  %106 = icmp eq i32 %105, 0, !dbg !1142
  br i1 %106, label %107, label %358, !dbg !1143

107:                                              ; preds = %103
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 732, !dbg !1144
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1144
  %110 = and i32 %109, 130, !dbg !1145
  %111 = icmp eq i32 %110, 0, !dbg !1146
  br i1 %111, label %112, label %358, !dbg !1147

112:                                              ; preds = %107
  %113 = or i32 %109, 4, !dbg !1148
  store i32 %113, ptr addrspace(271) %108, align 4, !dbg !1149
  br label %358, !dbg !1150

114:                                              ; preds = %95
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 732, !dbg !1151
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1151
  %117 = and i32 %116, 128, !dbg !1153
  %118 = icmp eq i32 %117, 0, !dbg !1154
  br i1 %118, label %119, label %358, !dbg !1155

119:                                              ; preds = %114
  %120 = and i32 %116, 36, !dbg !1156
  %121 = icmp eq i32 %120, 0, !dbg !1158
  br i1 %121, label %122, label %137, !dbg !1159

122:                                              ; preds = %119
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 56, !dbg !1160
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1160
  %125 = and i32 %124, 9, !dbg !1163
  %126 = icmp eq i32 %125, 9, !dbg !1163
  br i1 %126, label %127, label %137, !dbg !1163

127:                                              ; preds = %122
  %128 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1164
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 20, !dbg !1169
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1169
  %131 = and i32 %130, 16, !dbg !1170
  %132 = icmp eq i32 %131, 0, !dbg !1171
  br i1 %132, label %135, label %133, !dbg !1172

133:                                              ; preds = %127
  %134 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !1173
  tail call void @Bracket_StartWin(ptr noundef %134) #7, !dbg !1175
  br label %137, !dbg !1176

135:                                              ; preds = %127
  %136 = or disjoint i32 %116, 4, !dbg !1177
  store i32 %136, ptr addrspace(271) %115, align 4, !dbg !1179
  br label %137

137:                                              ; preds = %122, %133, %135, %119
  %138 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1180
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 732, !dbg !1181
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1181
  %141 = and i32 %140, 64, !dbg !1182
  %142 = icmp eq i32 %141, 0, !dbg !1183
  br i1 %142, label %190, label %143, !dbg !1184

143:                                              ; preds = %137
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 100, !dbg !1185
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1185
  %146 = and i32 %145, 1, !dbg !1186
  %147 = icmp eq i32 %146, 0, !dbg !1187
  br i1 %147, label %190, label %148, !dbg !1188

148:                                              ; preds = %143
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 108, !dbg !1189
  %150 = load i32, ptr addrspace(271) %149, align 4, !dbg !1189
  %151 = and i32 %150, 1, !dbg !1191
  %152 = icmp eq i32 %151, 0, !dbg !1192
  br i1 %152, label %158, label %153, !dbg !1193

153:                                              ; preds = %148
  %154 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 58) #7, !dbg !1194
  %155 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1196
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 100
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !1197
  br label %158, !dbg !1198

158:                                              ; preds = %153, %148
  %159 = phi i32 [ %157, %153 ], [ %145, %148 ], !dbg !1197
  %160 = phi ptr addrspace(271) [ %155, %153 ], [ %138, %148 ], !dbg !1196
  %161 = and i32 %159, 8, !dbg !1199
  %162 = icmp eq i32 %161, 0, !dbg !1200
  br i1 %162, label %190, label %163, !dbg !1201

163:                                              ; preds = %158
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 732, !dbg !1202
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1203
  %166 = xor i32 %165, 64, !dbg !1204
  store i32 %166, ptr addrspace(271) %164, align 4, !dbg !1205
  %167 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1206
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 6716, !dbg !1207
  store i32 1, ptr addrspace(271) %168, align 4, !dbg !1208
  %169 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1209
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 224, !dbg !1209
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !1210
  tail call void @Flash_Reset(ptr noundef %171, i32 noundef 1) #7, !dbg !1211
  %172 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1212
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 224, !dbg !1212
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !1213
  tail call void @Flash_Play(ptr noundef %174, i32 noundef 1) #7, !dbg !1214
  %175 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1215
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 180, !dbg !1215
  %177 = addrspacecast ptr addrspace(271) %176 to ptr, !dbg !1216
  tail call void @Flash_GotoLabel(ptr noundef %177, ptr noundef nonnull @.str, i32 noundef 1) #7, !dbg !1217
  tail call void @MsgWin_Close() #7, !dbg !1218
  %178 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1219
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 732, !dbg !1220
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !1221
  %181 = or i32 %180, 1024, !dbg !1222
  store i32 %181, ptr addrspace(271) %179, align 4, !dbg !1223
    #dbg_value(i32 30, !1048, !DIExpression(), !1224)
  %182 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1225
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 6740, !dbg !1226
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !1226
  %185 = fptosi float %184 to i32, !dbg !1227
  %186 = sub nsw i32 512, %185, !dbg !1228
  %187 = sdiv i32 %186, 30, !dbg !1229
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 6736, !dbg !1230
  store i32 %187, ptr addrspace(271) %188, align 4, !dbg !1231
  %189 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1232
  br label %190, !dbg !1234

190:                                              ; preds = %143, %163, %158, %137
  %191 = phi ptr addrspace(271) [ %138, %143 ], [ %189, %163 ], [ %160, %158 ], [ %138, %137 ], !dbg !1232
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 732, !dbg !1235
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !1235
  %194 = and i32 %193, 32, !dbg !1236
  %195 = icmp eq i32 %194, 0, !dbg !1237
  br i1 %195, label %358, label %196, !dbg !1238

196:                                              ; preds = %190
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 144, !dbg !1239
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1239
  %199 = and i32 %198, 8, !dbg !1242
  %200 = icmp eq i32 %199, 0, !dbg !1243
  br i1 %200, label %358, label %201, !dbg !1244

201:                                              ; preds = %196
  %202 = and i32 %193, -33, !dbg !1245
  store i32 %202, ptr addrspace(271) %192, align 4, !dbg !1247
  %203 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1248
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 732, !dbg !1249
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !1250
  %206 = or i32 %205, 4, !dbg !1251
  store i32 %206, ptr addrspace(271) %204, align 4, !dbg !1252
  %207 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1253
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 6760, !dbg !1254
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 6728, !dbg !1255
  %210 = load i32, ptr addrspace(271) %209, align 4, !dbg !1255
  %211 = getelementptr %struct.TourMatch, ptr addrspace(271) %207, i32 %210, !dbg !1256
  %212 = getelementptr i8, ptr addrspace(271) %211, i32 7442, !dbg !1257
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 740, !dbg !1258
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !1258
  %215 = xor i32 %214, 1, !dbg !1259
  %216 = getelementptr inbounds i16, ptr addrspace(271) %212, i32 %215, !dbg !1260
  %217 = load i16, ptr addrspace(271) %216, align 2, !dbg !1260
  %218 = zext i16 %217 to i32, !dbg !1253
  %219 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %208, i32 %218, !dbg !1253
  %220 = load i16, ptr addrspace(271) %219, align 4, !dbg !1261
  %221 = or i16 %220, 2, !dbg !1262
  store i16 %221, ptr addrspace(271) %219, align 4, !dbg !1263
  %222 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1264
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 6760, !dbg !1265
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 6728, !dbg !1266
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !1266
  %226 = getelementptr %struct.TourMatch, ptr addrspace(271) %222, i32 %225, !dbg !1267
  %227 = getelementptr i8, ptr addrspace(271) %226, i32 7442, !dbg !1268
  %228 = load i16, ptr addrspace(271) %227, align 2, !dbg !1269
  %229 = zext i16 %228 to i32, !dbg !1264
  %230 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %223, i32 %229, !dbg !1264
  %231 = load i16, ptr addrspace(271) %230, align 4, !dbg !1270
  %232 = and i16 %231, -9, !dbg !1271
  store i16 %232, ptr addrspace(271) %230, align 4, !dbg !1272
  %233 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1273
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 6760, !dbg !1274
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 6728, !dbg !1275
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !1275
  %237 = getelementptr %struct.TourMatch, ptr addrspace(271) %233, i32 %236, !dbg !1276
  %238 = getelementptr i8, ptr addrspace(271) %237, i32 7444, !dbg !1277
  %239 = load i16, ptr addrspace(271) %238, align 2, !dbg !1277
  %240 = zext i16 %239 to i32, !dbg !1273
  %241 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %234, i32 %240, !dbg !1273
  %242 = load i16, ptr addrspace(271) %241, align 4, !dbg !1278
  %243 = and i16 %242, -9, !dbg !1279
  store i16 %243, ptr addrspace(271) %241, align 4, !dbg !1280
  %244 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1281
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 136, !dbg !1281
  %246 = addrspacecast ptr addrspace(271) %245 to ptr, !dbg !1282
  tail call void @Flash_SetFlag(ptr noundef %246, i32 noundef 4, i8 noundef 1) #7, !dbg !1283
  %247 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1284
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 7440, !dbg !1285
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 6728, !dbg !1286
  %250 = load i32, ptr addrspace(271) %249, align 4, !dbg !1286
  %251 = getelementptr inbounds %struct.TourMatch, ptr addrspace(271) %248, i32 %250, !dbg !1284
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 8, !dbg !1287
  %253 = load i16, ptr addrspace(271) %252, align 4, !dbg !1288
  %254 = zext i16 %253 to i32, !dbg !1289
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 2, !dbg !1290
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 740, !dbg !1291
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !1291
  %258 = getelementptr inbounds i16, ptr addrspace(271) %255, i32 %257, !dbg !1292
  %259 = load i16, ptr addrspace(271) %258, align 2, !dbg !1292
  %260 = zext i16 %259 to i32, !dbg !1293
  %261 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %247, i32 %260, !dbg !1293
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 6776, !dbg !1294
  store i32 %254, ptr addrspace(271) %262, align 4, !dbg !1295
  %263 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1296
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 732, !dbg !1298
  %265 = load i32, ptr addrspace(271) %264, align 4, !dbg !1298
  %266 = and i32 %265, 16384, !dbg !1299
  %267 = icmp eq i32 %266, 0, !dbg !1300
  br i1 %267, label %295, label %268, !dbg !1301

268:                                              ; preds = %201
  %269 = or i32 %265, 128, !dbg !1302
  store i32 %269, ptr addrspace(271) %264, align 4, !dbg !1304
  %270 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1305
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 732, !dbg !1306
  %272 = load i32, ptr addrspace(271) %271, align 4, !dbg !1307
  %273 = xor i32 %272, 4, !dbg !1308
  store i32 %273, ptr addrspace(271) %271, align 4, !dbg !1309
  %274 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1310
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 128, !dbg !1312
  %276 = load i32, ptr addrspace(271) %275, align 4, !dbg !1312
  %277 = icmp eq i32 %276, 0, !dbg !1313
  %278 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1314
  br i1 %277, label %279, label %293, !dbg !1316

279:                                              ; preds = %268
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 7440, !dbg !1317
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 6728, !dbg !1318
  %282 = load i32, ptr addrspace(271) %281, align 4, !dbg !1318
  %283 = getelementptr inbounds %struct.TourMatch, ptr addrspace(271) %280, i32 %282, !dbg !1319
  %284 = load i16, ptr addrspace(271) %283, align 4, !dbg !1320
  %285 = and i16 %284, 16, !dbg !1321
  %286 = icmp eq i16 %285, 0, !dbg !1322
  br i1 %286, label %293, label %287, !dbg !1323

287:                                              ; preds = %279
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 732, !dbg !1324
  %289 = load i32, ptr addrspace(271) %288, align 4, !dbg !1326
  %290 = or i32 %289, 4096, !dbg !1327
  store i32 %290, ptr addrspace(271) %288, align 4, !dbg !1328
  %291 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1329
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 6716, !dbg !1330
  store i32 351, ptr addrspace(271) %292, align 4, !dbg !1331
  br label %358, !dbg !1332

293:                                              ; preds = %279, %268
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 6716, !dbg !1333
  store i32 201, ptr addrspace(271) %294, align 4, !dbg !1334
  br label %358

295:                                              ; preds = %201
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 7440, !dbg !1335
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 6728, !dbg !1338
  %298 = load i32, ptr addrspace(271) %297, align 4, !dbg !1338
  %299 = getelementptr inbounds %struct.TourMatch, ptr addrspace(271) %296, i32 %298, !dbg !1339
  %300 = load i16, ptr addrspace(271) %299, align 4, !dbg !1340
  %301 = zext i16 %300 to i32, !dbg !1341
  %302 = and i32 %301, 16, !dbg !1342
  %303 = icmp eq i32 %302, 0, !dbg !1343
  br i1 %303, label %337, label %304, !dbg !1344

304:                                              ; preds = %295
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 6760, !dbg !1345
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 2, !dbg !1348
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 740, !dbg !1349
  %308 = load i32, ptr addrspace(271) %307, align 4, !dbg !1349
  %309 = getelementptr inbounds i16, ptr addrspace(271) %306, i32 %308, !dbg !1350
  %310 = load i16, ptr addrspace(271) %309, align 2, !dbg !1350
  %311 = zext i16 %310 to i32, !dbg !1351
  %312 = getelementptr inbounds nuw %struct.BrkEntrant, ptr addrspace(271) %305, i32 %311, !dbg !1351
  %313 = load i16, ptr addrspace(271) %312, align 4, !dbg !1352
  %314 = and i16 %313, 1, !dbg !1353
  %315 = icmp eq i16 %314, 0, !dbg !1354
  br i1 %315, label %355, label %316, !dbg !1355

316:                                              ; preds = %304
  %317 = xor i32 %265, 4, !dbg !1356
  store i32 %317, ptr addrspace(271) %264, align 4, !dbg !1358
  %318 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1359
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 128, !dbg !1361
  %320 = load i32, ptr addrspace(271) %319, align 4, !dbg !1361
  %321 = icmp eq i32 %320, 0, !dbg !1362
  br i1 %321, label %329, label %322, !dbg !1363

322:                                              ; preds = %316
  %323 = tail call i32 @Port_TagTourActive() #7, !dbg !1364
  %324 = icmp eq i32 %323, 0, !dbg !1365
  br i1 %324, label %328, label %325, !dbg !1366

325:                                              ; preds = %322
  %326 = tail call i32 @Port_TagTourConfig(i32 noundef 0) #7, !dbg !1367
  %327 = icmp sgt i32 %326, 0, !dbg !1368
  br i1 %327, label %329, label %328, !dbg !1369

328:                                              ; preds = %325, %322
  br label %329

329:                                              ; preds = %316, %325, %328
  %330 = phi i32 [ 301, %328 ], [ 251, %325 ], [ 251, %316 ]
  %331 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1370
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 6716, !dbg !1370
  store i32 %330, ptr addrspace(271) %332, align 4, !dbg !1370
  %333 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1371
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 732, !dbg !1372
  %335 = load i32, ptr addrspace(271) %334, align 4, !dbg !1373
  %336 = or i32 %335, 128, !dbg !1374
  store i32 %336, ptr addrspace(271) %334, align 4, !dbg !1375
  br label %358, !dbg !1376

337:                                              ; preds = %295
  %338 = and i32 %301, 4, !dbg !1377
  %339 = icmp eq i32 %338, 0, !dbg !1379
  br i1 %339, label %340, label %343, !dbg !1380

340:                                              ; preds = %337
  %341 = and i32 %301, 8, !dbg !1381
  %342 = icmp eq i32 %341, 0, !dbg !1383
  br i1 %342, label %355, label %343, !dbg !1384

343:                                              ; preds = %340, %337
  %344 = phi i32 [ 2, %337 ], [ 4, %340 ]
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 2, !dbg !1385
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 740, !dbg !1385
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !1385
  %348 = getelementptr inbounds i16, ptr addrspace(271) %345, i32 %347, !dbg !1385
  %349 = load i16, ptr addrspace(271) %348, align 2, !dbg !1385
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 6, !dbg !1385
  %351 = load i16, ptr addrspace(271) %350, align 2, !dbg !1385
  %352 = zext i16 %351 to i32, !dbg !1385
  %353 = getelementptr inbounds nuw %struct.TourMatch, ptr addrspace(271) %296, i32 %352, !dbg !1385
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 %344, !dbg !1385
  store i16 %349, ptr addrspace(271) %354, align 2, !dbg !1385
  br label %355, !dbg !1386

355:                                              ; preds = %343, %340, %304
  %356 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1386
  %357 = addrspacecast ptr addrspace(271) %356 to ptr, !dbg !1386
  tail call void @Bracket_NextMatch(ptr noundef %357) #7, !dbg !1387
  br label %358

358:                                              ; preds = %190, %355, %293, %287, %196, %114, %99, %103, %107, %112, %329
  ret void, !dbg !1388
}

; Function Attrs: noimplicitfloat
declare !dbg !1389 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1390 dso_local i32 @StreamSe_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1391 dso_local void @Bracket_StartWin(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1392 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1395 dso_local void @Flash_Reset(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1398 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1399 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1403 dso_local void @MsgWin_Close() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1404 dso_local void @Flash_SetFlag(ptr noundef, i32 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1407 dso_local i32 @Port_TagTourConfig(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1408 dso_local void @Bracket_NextMatch(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_Input(ptr readnone captures(none) %0) local_unnamed_addr #1 !dbg !1409 {
    #dbg_value(ptr poison, !1413, !DIExpression(), !1414)
  %2 = tail call i32 @Grand_Count() #7, !dbg !1415
  %3 = icmp eq i32 %2, 0, !dbg !1417
  br i1 %3, label %36, label %4, !dbg !1418

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1419
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 6716, !dbg !1422
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1422
  %8 = icmp eq i32 %7, 0, !dbg !1423
  br i1 %8, label %9, label %138, !dbg !1424

9:                                                ; preds = %4
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 732, !dbg !1425
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1425
  %12 = and i32 %11, 4, !dbg !1426
  %13 = icmp eq i32 %12, 0, !dbg !1427
  br i1 %13, label %138, label %14, !dbg !1428

14:                                               ; preds = %9
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1429
  %16 = and i32 %15, 1024, !dbg !1432
  %17 = icmp eq i32 %16, 0, !dbg !1433
  br i1 %17, label %28, label %18, !dbg !1434

18:                                               ; preds = %14
  %19 = or i32 %11, 1, !dbg !1435
  store i32 %19, ptr addrspace(271) %10, align 4, !dbg !1438
  %20 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1439
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 732, !dbg !1440
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1441
  %23 = or i32 %22, 2, !dbg !1442
  store i32 %23, ptr addrspace(271) %21, align 4, !dbg !1443
  %24 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1444
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 6708, !dbg !1445
  store i32 15, ptr addrspace(271) %25, align 4, !dbg !1446
  %26 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1447
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 744, !dbg !1448
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !1449
  br label %138, !dbg !1450

28:                                               ; preds = %14
  %29 = and i32 %15, 512, !dbg !1451
  %30 = icmp eq i32 %29, 0, !dbg !1453
  br i1 %30, label %138, label %31, !dbg !1454

31:                                               ; preds = %28
  %32 = and i32 %11, -5, !dbg !1455
  store i32 %32, ptr addrspace(271) %10, align 4, !dbg !1457
  %33 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1458
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 6716, !dbg !1459
  store i32 1, ptr addrspace(271) %34, align 4, !dbg !1460
  %35 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1461
  br label %138, !dbg !1462

36:                                               ; preds = %1
  %37 = tail call i32 @Port_TagTourActive() #7, !dbg !1463
  %38 = icmp eq i32 %37, 0, !dbg !1465
  br i1 %38, label %44, label %39, !dbg !1466

39:                                               ; preds = %36
  %40 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 336), align 16, !dbg !1467
  %41 = and i32 %40, 16384, !dbg !1468
  %42 = icmp eq i32 %41, 0, !dbg !1469
  br i1 %42, label %44, label %43, !dbg !1470

43:                                               ; preds = %39
  store i1 true, ptr @sPortTournamentConfirm, align 4, !dbg !1471
  br label %44, !dbg !1472

44:                                               ; preds = %43, %39, %36
  %45 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1473
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 732, !dbg !1475
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1475
  %48 = and i32 %47, 4, !dbg !1476
  %49 = icmp eq i32 %48, 0, !dbg !1477
  br i1 %49, label %138, label %50, !dbg !1478

50:                                               ; preds = %44
  %51 = tail call i32 @Port_TagTourActive() #7, !dbg !1479
  %52 = icmp eq i32 %51, 0, !dbg !1482
  br i1 %52, label %70, label %53, !dbg !1483

53:                                               ; preds = %50
  %54 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1484
  %55 = and i32 %54, 1024, !dbg !1485
  %56 = icmp eq i32 %55, 0, !dbg !1486
  br i1 %56, label %70, label %57, !dbg !1487

57:                                               ; preds = %53
  %58 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1488
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 732, !dbg !1490
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1491
  %61 = or i32 %60, 130, !dbg !1492
  store i32 %61, ptr addrspace(271) %59, align 4, !dbg !1493
  %62 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1494
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 732, !dbg !1495
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1496
  %65 = and i32 %64, -5, !dbg !1497
  store i32 %65, ptr addrspace(271) %63, align 4, !dbg !1498
  %66 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1499
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 744, !dbg !1500
  store i32 0, ptr addrspace(271) %67, align 4, !dbg !1501
  %68 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1502
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 6708, !dbg !1503
  store i32 15, ptr addrspace(271) %69, align 4, !dbg !1504
  br label %138, !dbg !1505

70:                                               ; preds = %53, %50
  %71 = tail call i32 @Port_TagTourActive() #7, !dbg !1506
  %72 = icmp eq i32 %71, 0, !dbg !1508
  br i1 %72, label %90, label %73, !dbg !1509

73:                                               ; preds = %70
  %74 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1510
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1510
  %76 = tail call i32 @Port_TagTourCpuMatch(ptr noundef %75) #7, !dbg !1511
  %77 = icmp eq i32 %76, 0, !dbg !1512
  br i1 %77, label %90, label %78, !dbg !1513

78:                                               ; preds = %73
  %79 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1514
  %80 = and i32 %79, 2048, !dbg !1515
  %81 = icmp eq i32 %80, 0, !dbg !1516
  br i1 %81, label %90, label %82, !dbg !1517

82:                                               ; preds = %78
  %83 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1518
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 732, !dbg !1520
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1521
  %86 = and i32 %85, -5, !dbg !1522
  store i32 %86, ptr addrspace(271) %84, align 4, !dbg !1523
  %87 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1524
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !1524
  tail call void @Port_TagTourSkip(ptr noundef %88) #7, !dbg !1525
  %89 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1526
  br label %138, !dbg !1527

90:                                               ; preds = %78, %73, %70
  %91 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 392), align 8, !dbg !1528
  %92 = and i32 %91, 1, !dbg !1530
  %93 = icmp eq i32 %92, 0, !dbg !1531
  br i1 %93, label %106, label %94, !dbg !1532

94:                                               ; preds = %90
  %95 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1533
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 6740, !dbg !1536
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !1536
  %98 = fcmp olt float %97, 0.000000e+00, !dbg !1537
  br i1 %98, label %99, label %138, !dbg !1538

99:                                               ; preds = %94
  %100 = fadd float %97, 3.000000e+00, !dbg !1539
  store float %100, ptr addrspace(271) %96, align 4, !dbg !1541
  %101 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1542
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 6740, !dbg !1544
  %103 = load float, ptr addrspace(271) %102, align 4, !dbg !1544
  %104 = fcmp ogt float %103, 0.000000e+00, !dbg !1545
  br i1 %104, label %105, label %138, !dbg !1546

105:                                              ; preds = %99
  store float 0.000000e+00, ptr addrspace(271) %102, align 4, !dbg !1547
  br label %138, !dbg !1549

106:                                              ; preds = %90
  %107 = and i32 %91, 2, !dbg !1550
  %108 = icmp eq i32 %107, 0, !dbg !1552
  br i1 %108, label %121, label %109, !dbg !1553

109:                                              ; preds = %106
  %110 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1554
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 6740, !dbg !1557
  %112 = load float, ptr addrspace(271) %111, align 4, !dbg !1557
  %113 = fcmp ogt float %112, -5.120000e+02, !dbg !1558
  br i1 %113, label %114, label %138, !dbg !1559

114:                                              ; preds = %109
  %115 = fadd float %112, -3.000000e+00, !dbg !1560
  store float %115, ptr addrspace(271) %111, align 4, !dbg !1562
  %116 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1563
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 6740, !dbg !1565
  %118 = load float, ptr addrspace(271) %117, align 4, !dbg !1565
  %119 = fcmp olt float %118, -5.120000e+02, !dbg !1566
  br i1 %119, label %120, label %138, !dbg !1567

120:                                              ; preds = %114
  store float -5.120000e+02, ptr addrspace(271) %117, align 4, !dbg !1568
  br label %138, !dbg !1570

121:                                              ; preds = %106
  %122 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1571
  %123 = and i32 %122, 512, !dbg !1573
  %124 = icmp eq i32 %123, 0, !dbg !1574
  br i1 %124, label %125, label %130, !dbg !1575

125:                                              ; preds = %121
  %126 = tail call i32 @Port_TagTourActive() #7, !dbg !1576
  %127 = icmp ne i32 %126, 0, !dbg !1577
  %128 = load i1, ptr @sPortTournamentConfirm, align 4
  %129 = select i1 %127, i1 %128, i1 false, !dbg !1578
  br i1 %129, label %130, label %138, !dbg !1578

130:                                              ; preds = %125, %121
  store i1 false, ptr @sPortTournamentConfirm, align 4, !dbg !1579
  %131 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1581
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1581
  tail call void @Bracket_StartVs(ptr noundef %132) #7, !dbg !1582
  %133 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1583
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 732, !dbg !1584
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !1585
  %136 = xor i32 %135, 4, !dbg !1586
  store i32 %136, ptr addrspace(271) %134, align 4, !dbg !1587
  %137 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1588
  br label %138, !dbg !1589

138:                                              ; preds = %99, %105, %94, %125, %130, %109, %120, %114, %4, %9, %31, %28, %18, %57, %82, %44
  ret void, !dbg !1590
}

; Function Attrs: noimplicitfloat
declare !dbg !1591 dso_local void @Port_TagTourSkip(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1592 dso_local void @Bracket_StartVs(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Bracket_Run() local_unnamed_addr #1 !dbg !1593 {
    #dbg_value(i32 1, !1597, !DIExpression(), !1598)
  tail call void @Bracket_Init() #9, !dbg !1599
  store i1 false, ptr @sPortTournamentConfirm, align 4, !dbg !1600
  tail call void @PortInput_KeyboardContext(i32 noundef 1) #7, !dbg !1601
  %1 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1602
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 744, !dbg !1603
  store i32 1, ptr addrspace(271) %2, align 4, !dbg !1604
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1605
  br label %3, !dbg !1606

3:                                                ; preds = %77, %0
  tail call void @Gfx_BeginFrame() #7, !dbg !1607
  %4 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1609
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1609
  tail call void @Bracket_UpdateImages(ptr noundef %5) #7, !dbg !1610
  tail call void @Pad_Update() #7, !dbg !1611
  tail call void @Snd_Update() #7, !dbg !1612
  tail call void @ColorFade_Update() #7, !dbg !1613
  %6 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1614
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1616
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1616
  %9 = and i32 %8, 256, !dbg !1617
  %10 = icmp eq i32 %9, 0, !dbg !1618
  br i1 %10, label %11, label %14, !dbg !1619

11:                                               ; preds = %3
  %12 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1620
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1620
  tail call void @Bracket_UpdateSeq(ptr noundef %13) #7, !dbg !1622
  tail call void @Bracket_Update() #9, !dbg !1623
  br label %14, !dbg !1624

14:                                               ; preds = %11, %3
  tail call void @Bracket_Draw() #9, !dbg !1625
  %15 = tail call i32 @McFlow_Update() #7, !dbg !1626
  %16 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1627
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 6732, !dbg !1628
  store i32 %15, ptr addrspace(271) %17, align 4, !dbg !1629
  tail call void @ColorFade_Draw() #7, !dbg !1630
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !1631
  tail call void @Dma_Flush() #7, !dbg !1632
  tail call void @File_Stub264D90() #7, !dbg !1633
  %18 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1634
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !1636
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1636
  %21 = and i32 %20, 256, !dbg !1637
  %22 = icmp eq i32 %21, 0, !dbg !1638
  br i1 %22, label %23, label %77, !dbg !1639

23:                                               ; preds = %14
  %24 = tail call i32 @ColorFade_IsInDone() #7, !dbg !1640
  %25 = icmp eq i32 %24, 0, !dbg !1642
  br i1 %25, label %54, label %26, !dbg !1643

26:                                               ; preds = %23
  %27 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1644
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 20, !dbg !1647
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1647
  %30 = and i32 %29, 16, !dbg !1648
  %31 = icmp eq i32 %30, 0, !dbg !1649
  %32 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1650
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 6712, !dbg !1650
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1650
  %35 = icmp eq i32 %34, 0, !dbg !1650
  br i1 %31, label %36, label %38, !dbg !1651

36:                                               ; preds = %26
  br i1 %35, label %37, label %54, !dbg !1652

37:                                               ; preds = %36
  store i32 1, ptr addrspace(271) %33, align 4, !dbg !1655
  br label %50, !dbg !1657

38:                                               ; preds = %26
  br i1 %35, label %39, label %54, !dbg !1658

39:                                               ; preds = %38
  store i32 1, ptr addrspace(271) %33, align 4, !dbg !1660
  %40 = tail call i32 @Grand_Count() #7, !dbg !1662
  %41 = icmp eq i32 %40, 0, !dbg !1664
  br i1 %41, label %50, label %42, !dbg !1665

42:                                               ; preds = %39
  %43 = tail call i32 @Grand_Eliminated() #7, !dbg !1666
  %44 = icmp eq i32 %43, 0, !dbg !1667
  br i1 %44, label %50, label %45, !dbg !1668

45:                                               ; preds = %42
  %46 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1669
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 732, !dbg !1671
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1672
  %49 = or i32 %48, 128, !dbg !1673
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !1674
  br label %50, !dbg !1675

50:                                               ; preds = %39, %42, %45, %37
  %51 = phi i32 [ 51, %37 ], [ 201, %45 ], [ 151, %42 ], [ 151, %39 ]
  %52 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1650
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 6716, !dbg !1650
  store i32 %51, ptr addrspace(271) %53, align 4, !dbg !1650
  br label %54, !dbg !1676

54:                                               ; preds = %50, %36, %38, %23
  %55 = tail call i32 @ColorFade_IsFadingOut() #7, !dbg !1676
  %56 = icmp eq i32 %55, 0, !dbg !1678
  br i1 %56, label %58, label %57, !dbg !1679

57:                                               ; preds = %54
  tail call void @Voice_FadeOutStep(i32 noundef 0) #7, !dbg !1680
  tail call void @Bgm_FadeOutStep() #7, !dbg !1682
  br label %77, !dbg !1683

58:                                               ; preds = %54
  %59 = tail call i32 @ColorFade_IsOutDone() #7, !dbg !1684
  %60 = icmp eq i32 %59, 0, !dbg !1686
  %61 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1687
  br i1 %60, label %66, label %62, !dbg !1688

62:                                               ; preds = %58
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 6720, !dbg !1689
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1689
  %65 = icmp eq i32 %64, 0, !dbg !1692
  br i1 %65, label %83, label %77, !dbg !1693

66:                                               ; preds = %58
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 732, !dbg !1694
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1694
  %69 = and i32 %68, 2, !dbg !1696
  %70 = icmp eq i32 %69, 0, !dbg !1697
  br i1 %70, label %78, label %71, !dbg !1698

71:                                               ; preds = %66
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 6708, !dbg !1699
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1702
  %74 = add nsw i32 %73, -1, !dbg !1703
  store i32 %74, ptr addrspace(271) %72, align 4, !dbg !1704
  %75 = icmp eq i32 %73, 0, !dbg !1705
  br i1 %75, label %76, label %77, !dbg !1706

76:                                               ; preds = %71
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1707
  br label %77, !dbg !1709

77:                                               ; preds = %76, %71, %82, %78, %57, %14, %62
  br label %3, !dbg !1607

78:                                               ; preds = %66
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 6732, !dbg !1710
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1710
  %81 = icmp eq i32 %80, 0, !dbg !1712
  br i1 %81, label %82, label %77, !dbg !1713

82:                                               ; preds = %78
  tail call void @Bracket_Input(ptr poison) #9, !dbg !1714
  br label %77, !dbg !1716

83:                                               ; preds = %62
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 744, !dbg !1717
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1717
  %86 = icmp eq i32 %85, 0, !dbg !1719
  %87 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1720
  br i1 %86, label %110, label %88, !dbg !1721

88:                                               ; preds = %83
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 20, !dbg !1722
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1724
  %91 = or i32 %90, 16, !dbg !1725
  store i32 %91, ptr addrspace(271) %89, align 4, !dbg !1726
  %92 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1727
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 6724, !dbg !1728
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !1729
  %95 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1730
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 144, !dbg !1731
  store i32 %94, ptr addrspace(271) %96, align 4, !dbg !1732
  %97 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1733
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 6728, !dbg !1734
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1735
  %100 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1736
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 148, !dbg !1737
  store i32 %99, ptr addrspace(271) %101, align 4, !dbg !1738
  %102 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1739
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 152, !dbg !1740
  %104 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1741
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 6760, !dbg !1742
  %p32fix.5 = addrspacecast ptr addrspace(271) %103 to ptr
  %p32fix.6 = addrspacecast ptr addrspace(271) %105 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(680) %p32fix.5, ptr noundef nonnull align 4 dereferenceable(680) %p32fix.6, i64 680, i1 false), !dbg !1743
  %106 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1744
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 832, !dbg !1745
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 7440, !dbg !1746
  %p32fix.7 = addrspacecast ptr addrspace(271) %107 to ptr
  %p32fix.8 = addrspacecast ptr addrspace(271) %108 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(256) %p32fix.7, ptr noundef nonnull align 4 dereferenceable(256) %p32fix.8, i64 256, i1 false), !dbg !1747
  %109 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !1748
  tail call void @Bracket_SetupBattle(ptr noundef %109) #7, !dbg !1749
  br label %130, !dbg !1750

110:                                              ; preds = %83
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 144, !dbg !1751
  store i32 0, ptr addrspace(271) %111, align 4, !dbg !1753
  %112 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1754
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 148, !dbg !1755
  store i32 0, ptr addrspace(271) %113, align 4, !dbg !1756
  %114 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1757
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 152, !dbg !1758
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !1759
  %117 = tail call ptr @memset(ptr noundef %116, i32 noundef 0, i32 noundef 680) #7, !dbg !1760
  %118 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1761
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 832, !dbg !1762
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !1763
  %121 = tail call ptr @memset(ptr noundef %120, i32 noundef 0, i32 noundef 256) #7, !dbg !1764
  %122 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1765
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 20, !dbg !1766
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1767
  %125 = and i32 %124, -17, !dbg !1768
  store i32 %125, ptr addrspace(271) %123, align 4, !dbg !1769
  %126 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1770
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 20, !dbg !1771
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !1772
  %129 = and i32 %128, -33, !dbg !1773
  store i32 %129, ptr addrspace(271) %127, align 4, !dbg !1774
  br label %130

130:                                              ; preds = %110, %88
  %131 = load ptr addrspace(271), ptr @gBracket, align 4, !dbg !1775
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 744, !dbg !1776
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1777
    #dbg_value(i32 %133, !1597, !DIExpression(), !1598)
  tail call void @Bracket_Term() #9, !dbg !1778
  tail call void @Dma_ResetBuffers() #7, !dbg !1779
  ret i32 %133, !dbg !1780
}

; Function Attrs: noimplicitfloat
declare !dbg !1781 dso_local void @PortInput_KeyboardContext(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1784 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1787 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1788 dso_local void @Bracket_UpdateImages(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1789 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1791 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1792 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1793 dso_local void @Bracket_UpdateSeq(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1794 dso_local i32 @McFlow_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1795 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1796 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1797 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1798 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1799 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1800 dso_local i32 @Grand_Eliminated() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1801 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1802 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1803 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1804 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1805 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local void @Bracket_SetupBattle(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1807 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #6

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nounwind }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!217, !218, !219, !220, !221, !222, !223}
!llvm.ident = !{!224}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gBracket", scope: !2, file: !84, line: 29, type: !93, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !81, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!4 = !{!5, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourProgress2", file: !7, line: 143, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_k.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourProgress2", file: !7, line: 128, size: 8704, elements: !9)
!9 = !{!10, !14, !15, !20, !21, !22, !28, !29, !30, !31, !32, !33, !34, !60}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 129, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 130, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 131, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !18)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!18 = !{!19}
!19 = !DISubrange(count: 3)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 132, baseType: !11, size: 32, offset: 160)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 133, baseType: !11, size: 32, offset: 192)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !8, file: !7, line: 134, baseType: !23, size: 800, offset: 224)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 800, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 100)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !8, file: !7, line: 135, baseType: !11, size: 32, offset: 1024)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "tour", scope: !8, file: !7, line: 136, baseType: !11, size: 32, offset: 1056)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !8, file: !7, line: 137, baseType: !11, size: 32, offset: 1088)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "entryNum", scope: !8, file: !7, line: 138, baseType: !11, size: 32, offset: 1120)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !8, file: !7, line: 139, baseType: !11, size: 32, offset: 1152)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !8, file: !7, line: 140, baseType: !11, size: 32, offset: 1184)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "ents", scope: !8, file: !7, line: 141, baseType: !35, size: 5440, offset: 1216)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourEntrants", file: !7, line: 122, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourEntrants", file: !7, line: 120, size: 5440, elements: !37)
!37 = !{!38}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !36, file: !7, line: 121, baseType: !39, size: 5440)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 5440, elements: !58)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "BrkEntrant", file: !7, line: 89, baseType: !41)
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BrkEntrant", file: !7, line: 80, size: 320, elements: !42)
!42 = !{!43, !46, !47, !48, !49, !50, !51, !54}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !41, file: !7, line: 81, baseType: !44, size: 16)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !45)
!45 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !41, file: !7, line: 82, baseType: !44, size: 16, offset: 16)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !41, file: !7, line: 83, baseType: !11, size: 32, offset: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !41, file: !7, line: 84, baseType: !11, size: 32, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !41, file: !7, line: 85, baseType: !11, size: 32, offset: 96)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !41, file: !7, line: 86, baseType: !11, size: 32, offset: 128)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !41, file: !7, line: 87, baseType: !52, size: 32, offset: 160)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !53)
!53 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !41, file: !7, line: 88, baseType: !55, size: 128, offset: 192)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 8)
!58 = !{!59}
!59 = !DISubrange(count: 17)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !8, file: !7, line: 142, baseType: !61, size: 2048, offset: 6656)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMatches", file: !7, line: 126, baseType: !62)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMatches", file: !7, line: 124, size: 2048, elements: !63)
!63 = !{!64}
!64 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !62, file: !7, line: 125, baseType: !65, size: 2048)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !66, size: 2048, elements: !79)
!66 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMatch", file: !7, line: 109, baseType: !67)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMatch", file: !7, line: 101, size: 128, elements: !68)
!68 = !{!69, !70, !74, !75, !76, !77, !78}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !67, file: !7, line: 102, baseType: !44, size: 16)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !67, file: !7, line: 103, baseType: !71, size: 32, offset: 16)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 32, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 2)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !67, file: !7, line: 104, baseType: !44, size: 16, offset: 48)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !67, file: !7, line: 105, baseType: !44, size: 16, offset: 64)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "vsAnim", scope: !67, file: !7, line: 106, baseType: !44, size: 16, offset: 80)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !67, file: !7, line: 107, baseType: !44, size: 16, offset: 96)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "winAnim", scope: !67, file: !7, line: 108, baseType: !44, size: 16, offset: 112)
!79 = !{!80}
!80 = !DISubrange(count: 16)
!81 = !{!0, !82, !89, !91}
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !84, line: 355, type: !85, isLocal: true, isDefinition: true)
!84 = !DIFile(filename: "bt3-gran-torneo-umbral-20261209/src/menu/menu_k_b.c", directory: "/tmp")
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !86, size: 104, elements: !87)
!86 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!87 = !{!88}
!88 = !DISubrange(count: 13)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(name: "sPortBracketGrid", scope: !2, file: !84, line: 5, type: !17, isLocal: true, isDefinition: true)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "sPortTournamentConfirm", scope: !2, file: !84, line: 406, type: !13, isLocal: true, isDefinition: true)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_typedef, name: "Bracket", file: !7, line: 228, baseType: !95)
!95 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Bracket", file: !7, line: 177, size: 66688, elements: !96)
!96 = !{!97, !98, !102, !104, !105, !106, !107, !108, !109, !110, !111, !128, !129, !140, !141, !145, !149, !153, !155, !156, !158, !159, !160, !161, !162, !163, !164, !165, !176, !177, !181, !182, !183, !184, !185, !186, !187, !188, !189, !190, !192, !193, !194, !195, !204, !205, !206, !207, !214, !215}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !95, file: !7, line: 178, baseType: !17, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !95, file: !7, line: 179, baseType: !99, size: 32, offset: 32)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !101)
!101 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "imageFile", scope: !95, file: !7, line: 180, baseType: !103, size: 64, offset: 64)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 64, elements: !72)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "imageRes", scope: !95, file: !7, line: 181, baseType: !103, size: 64, offset: 128)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "chips", scope: !95, file: !7, line: 182, baseType: !99, size: 32, offset: 192)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !95, file: !7, line: 183, baseType: !17, size: 32, offset: 224)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !95, file: !7, line: 184, baseType: !17, size: 32, offset: 256)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "nameText", scope: !95, file: !7, line: 185, baseType: !17, size: 32, offset: 288)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "formText", scope: !95, file: !7, line: 186, baseType: !17, size: 32, offset: 320)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !95, file: !7, line: 187, baseType: !17, size: 32, offset: 352)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !95, file: !7, line: 188, baseType: !112, size: 2112, offset: 384)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 2112, elements: !126)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !114, line: 27, baseType: !115)
!114 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !114, line: 20, size: 352, elements: !116)
!116 = !{!117, !119, !121, !122, !123, !124}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !115, file: !114, line: 21, baseType: !118, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !115, file: !114, line: 22, baseType: !120, size: 32, offset: 32)
!120 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !115, file: !114, line: 23, baseType: !100, size: 32, offset: 64)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !115, file: !114, line: 24, baseType: !100, size: 32, offset: 96)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !115, file: !114, line: 25, baseType: !100, size: 32, offset: 128)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !115, file: !114, line: 26, baseType: !125, size: 192, offset: 160)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !126)
!126 = !{!127}
!127 = !DISubrange(count: 6)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !95, file: !7, line: 189, baseType: !11, size: 32, offset: 2496)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "guideTex", scope: !95, file: !7, line: 190, baseType: !130, size: 64, offset: 2528)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !131, size: 64, elements: !72)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !132, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !114, line: 50, baseType: !133)
!133 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !114, line: 47, size: 160, elements: !134)
!134 = !{!135, !139}
!135 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !133, file: !114, line: 48, baseType: !136, size: 128)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !137)
!137 = !{!138}
!138 = !DISubrange(count: 4)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !133, file: !114, line: 49, baseType: !118, size: 32, offset: 128)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !95, file: !7, line: 191, baseType: !11, size: 32, offset: 2592)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "texTree", scope: !95, file: !7, line: 192, baseType: !142, size: 832, offset: 2624)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 832, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 26)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "texTitle", scope: !95, file: !7, line: 193, baseType: !146, size: 1216, offset: 3456)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 1216, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 38)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "texGuide", scope: !95, file: !7, line: 194, baseType: !150, size: 288, offset: 4672)
!150 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 288, elements: !151)
!151 = !{!152}
!152 = !DISubrange(count: 9)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "texMoveA", scope: !95, file: !7, line: 195, baseType: !154, size: 192, offset: 4960)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 192, elements: !126)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "texMoveB", scope: !95, file: !7, line: 196, baseType: !154, size: 192, offset: 5152)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "texVs", scope: !95, file: !7, line: 197, baseType: !157, size: 512, offset: 5344)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 512, elements: !79)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !95, file: !7, line: 198, baseType: !11, size: 32, offset: 5856)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !95, file: !7, line: 199, baseType: !11, size: 32, offset: 5888)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "winSide", scope: !95, file: !7, line: 200, baseType: !11, size: 32, offset: 5920)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !95, file: !7, line: 201, baseType: !11, size: 32, offset: 5952)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !95, file: !7, line: 202, baseType: !11, size: 32, offset: 5984)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "talker", scope: !95, file: !7, line: 203, baseType: !11, size: 32, offset: 6016)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "gridCount", scope: !95, file: !7, line: 204, baseType: !11, size: 32, offset: 6048)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "grid", scope: !95, file: !7, line: 205, baseType: !166, size: 32, offset: 6080)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 32)
!167 = !DIDerivedType(tag: DW_TAG_typedef, name: "BrkCell", file: !7, line: 61, baseType: !168)
!168 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BrkCell", file: !7, line: 57, size: 288, elements: !169)
!169 = !{!170, !171, !172}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !168, file: !7, line: 58, baseType: !11, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "formCount", scope: !168, file: !7, line: 59, baseType: !11, size: 32, offset: 32)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !168, file: !7, line: 60, baseType: !173, size: 224, offset: 64)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !174)
!174 = !{!175}
!175 = !DISubrange(count: 7)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "gridOutCount", scope: !95, file: !7, line: 206, baseType: !11, size: 32, offset: 6112)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "gridBuf", scope: !95, file: !7, line: 207, baseType: !178, size: 47520, offset: 6144)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !167, size: 47520, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 165)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !95, file: !7, line: 208, baseType: !11, size: 32, offset: 53664)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "started", scope: !95, file: !7, line: 209, baseType: !11, size: 32, offset: 53696)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !95, file: !7, line: 210, baseType: !11, size: 32, offset: 53728)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "loadState", scope: !95, file: !7, line: 211, baseType: !11, size: 32, offset: 53760)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !95, file: !7, line: 212, baseType: !11, size: 32, offset: 53792)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !95, file: !7, line: 213, baseType: !11, size: 32, offset: 53824)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !95, file: !7, line: 214, baseType: !11, size: 32, offset: 53856)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "scrollSpeed", scope: !95, file: !7, line: 215, baseType: !11, size: 32, offset: 53888)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !95, file: !7, line: 216, baseType: !52, size: 32, offset: 53920)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !95, file: !7, line: 217, baseType: !191, size: 64, offset: 53952)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !72)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !95, file: !7, line: 218, baseType: !191, size: 64, offset: 54016)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "ents", scope: !95, file: !7, line: 219, baseType: !35, size: 5440, offset: 54080)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !95, file: !7, line: 220, baseType: !61, size: 2048, offset: 59520)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "nameBox", scope: !95, file: !7, line: 221, baseType: !196, size: 2240, offset: 61568)
!196 = !DICompositeType(tag: DW_TAG_array_type, baseType: !197, size: 2240, elements: !72)
!197 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !114, line: 270, baseType: !198)
!198 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !114, line: 268, size: 1120, elements: !199)
!199 = !{!200}
!200 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !198, file: !114, line: 269, baseType: !201, size: 1120)
!201 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 1120, elements: !202)
!202 = !{!203}
!203 = !DISubrange(count: 140)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "formBox", scope: !95, file: !7, line: 222, baseType: !196, size: 2240, offset: 63808)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !95, file: !7, line: 223, baseType: !17, size: 32, offset: 66048)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "prize", scope: !95, file: !7, line: 224, baseType: !17, size: 32, offset: 66080)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !95, file: !7, line: 225, baseType: !208, size: 512, offset: 66112)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !209, size: 512, elements: !56)
!209 = !DIDerivedType(tag: DW_TAG_typedef, name: "BracketReward", file: !7, line: 175, baseType: !210)
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BracketReward", file: !7, line: 172, size: 64, elements: !211)
!211 = !{!212, !213}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !210, file: !7, line: 173, baseType: !11, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !210, file: !7, line: 174, baseType: !11, size: 32, offset: 32)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "rewardCount", scope: !95, file: !7, line: 226, baseType: !11, size: 32, offset: 66624)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "rewardIdx", scope: !95, file: !7, line: 227, baseType: !11, size: 32, offset: 66656)
!216 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!217 = !{i32 7, !"Dwarf Version", i32 4}
!218 = !{i32 2, !"Debug Info Version", i32 3}
!219 = !{i32 1, !"wchar_size", i32 2}
!220 = !{i32 8, !"PIC Level", i32 2}
!221 = !{i32 7, !"uwtable", i32 2}
!222 = !{i32 1, !"MaxTLSAlign", i32 65536}
!223 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!224 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!225 = distinct !DISubprogram(name: "Bracket_OnSaveDone", scope: !84, file: !84, line: 35, type: !226, scopeLine: 35, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!226 = !DISubroutineType(types: !227)
!227 = !{null}
!228 = !DILocation(line: 36, column: 5, scope: !225)
!229 = !DILocation(line: 36, column: 15, scope: !225)
!230 = !DILocation(line: 36, column: 21, scope: !225)
!231 = !DILocation(line: 36, column: 21, scope: !225, atomGroup: 1, atomRank: 2)
!232 = !DILocation(line: 36, column: 21, scope: !225, atomGroup: 1, atomRank: 1)
!233 = !DILocation(line: 37, column: 5, scope: !225)
!234 = !DILocation(line: 37, column: 15, scope: !225)
!235 = !DILocation(line: 37, column: 21, scope: !225)
!236 = !DILocation(line: 37, column: 21, scope: !225, atomGroup: 2, atomRank: 2)
!237 = !DILocation(line: 37, column: 21, scope: !225, atomGroup: 2, atomRank: 1)
!238 = !DILocation(line: 38, column: 5, scope: !225)
!239 = !DILocation(line: 38, column: 15, scope: !225)
!240 = !DILocation(line: 38, column: 21, scope: !225, atomGroup: 3, atomRank: 1)
!241 = !DILocation(line: 39, column: 5, scope: !225)
!242 = !DILocation(line: 39, column: 15, scope: !225)
!243 = !DILocation(line: 39, column: 22, scope: !225, atomGroup: 4, atomRank: 1)
!244 = !DILocation(line: 40, column: 1, scope: !225, atomGroup: 5, atomRank: 1)
!245 = distinct !DISubprogram(name: "Bracket_Init", scope: !84, file: !84, line: 43, type: !226, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !246, keyInstructions: true)
!246 = !{!247, !248}
!247 = !DILocalVariable(name: "i", scope: !245, file: !84, line: 44, type: !11)
!248 = !DILocalVariable(name: "capacity", scope: !249, file: !84, line: 54, type: !11)
!249 = distinct !DILexicalBlock(scope: !250, file: !84, line: 53, column: 57)
!250 = distinct !DILexicalBlock(scope: !245, file: !84, line: 53, column: 8)
!251 = !DILocation(line: 46, column: 16, scope: !245, atomGroup: 1, atomRank: 3)
!252 = !DILocation(line: 46, column: 16, scope: !245, atomGroup: 1, atomRank: 2)
!253 = !DILocation(line: 46, column: 14, scope: !245, atomGroup: 1, atomRank: 1)
!254 = !DILocation(line: 47, column: 5, scope: !245)
!255 = !DILocation(line: 48, column: 18, scope: !245)
!256 = !DILocation(line: 48, column: 5, scope: !245)
!257 = !DILocation(line: 49, column: 5, scope: !245)
!258 = !DILocation(line: 50, column: 5, scope: !245)
!259 = !DILocation(line: 51, column: 5, scope: !245)
!260 = !DILocation(line: 53, column: 8, scope: !250)
!261 = !DILocation(line: 53, column: 18, scope: !250)
!262 = !DILocation(line: 53, column: 29, scope: !250, atomGroup: 2, atomRank: 1)
!263 = !DILocalVariable(name: "masterCount", arg: 1, scope: !264, file: !265, line: 9, type: !13)
!264 = distinct !DISubprogram(name: "TT_GridCapacity", scope: !265, file: !265, line: 9, type: !266, scopeLine: 9, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !268, keyInstructions: true)
!265 = !DIFile(filename: "port/include/tag_tournament_grid.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!266 = !DISubroutineType(types: !267)
!267 = !{!13, !13}
!268 = !{!263, !269}
!269 = !DILocalVariable(name: "cells", scope: !264, file: !265, line: 10, type: !13)
!270 = !DILocation(line: 0, scope: !264, inlinedAt: !271)
!271 = distinct !DILocation(line: 54, column: 22, scope: !249)
!272 = !DILocation(line: 10, column: 12, scope: !264, inlinedAt: !271, atomGroup: 2, atomRank: 1)
!273 = !DILocation(line: 11, column: 15, scope: !264, inlinedAt: !271)
!274 = !DILocation(line: 11, column: 20, scope: !264, inlinedAt: !271, atomGroup: 4, atomRank: 2)
!275 = !DILocation(line: 0, scope: !249)
!276 = !DILocation(line: 55, column: 45, scope: !249)
!277 = !DILocation(line: 55, column: 26, scope: !249, atomGroup: 5, atomRank: 3)
!278 = !DILocation(line: 55, column: 26, scope: !249, atomGroup: 5, atomRank: 2)
!279 = !DILocation(line: 55, column: 25, scope: !249, atomGroup: 5, atomRank: 1)
!280 = !DILocation(line: 56, column: 24, scope: !249)
!281 = !DILocation(line: 56, column: 34, scope: !249)
!282 = !DILocation(line: 56, column: 23, scope: !249)
!283 = !DILocation(line: 56, column: 75, scope: !249)
!284 = !DILocation(line: 56, column: 64, scope: !249)
!285 = !DILocation(line: 56, column: 95, scope: !249)
!286 = !DILocation(line: 56, column: 85, scope: !249)
!287 = !DILocation(line: 56, column: 9, scope: !249)
!288 = !DILocation(line: 57, column: 24, scope: !249, atomGroup: 6, atomRank: 2)
!289 = !DILocation(line: 57, column: 9, scope: !249)
!290 = !DILocation(line: 58, column: 5, scope: !249)
!291 = !DILocation(line: 61, column: 34, scope: !292)
!292 = distinct !DILexicalBlock(scope: !250, file: !84, line: 60, column: 5)
!293 = !DILocation(line: 61, column: 23, scope: !292)
!294 = !DILocation(line: 61, column: 57, scope: !292)
!295 = !DILocation(line: 61, column: 47, scope: !292)
!296 = !DILocation(line: 61, column: 65, scope: !292)
!297 = !DILocation(line: 61, column: 96, scope: !292)
!298 = !DILocation(line: 61, column: 86, scope: !292)
!299 = !DILocation(line: 61, column: 9, scope: !292)
!300 = !DILocation(line: 62, column: 24, scope: !292)
!301 = !DILocation(line: 62, column: 34, scope: !292)
!302 = !DILocation(line: 0, scope: !250)
!303 = !DILocation(line: 64, column: 25, scope: !245)
!304 = !DILocation(line: 64, column: 35, scope: !245)
!305 = !DILocation(line: 64, column: 35, scope: !245, atomGroup: 8, atomRank: 2)
!306 = !DILocation(line: 64, column: 15, scope: !245)
!307 = !DILocation(line: 64, column: 24, scope: !245, atomGroup: 8, atomRank: 1)
!308 = !DILocation(line: 65, column: 30, scope: !245, atomGroup: 9, atomRank: 3)
!309 = !DILocation(line: 65, column: 30, scope: !245, atomGroup: 9, atomRank: 2)
!310 = !DILocation(line: 65, column: 5, scope: !245)
!311 = !DILocation(line: 65, column: 15, scope: !245)
!312 = !DILocation(line: 65, column: 28, scope: !245, atomGroup: 9, atomRank: 1)
!313 = !DILocation(line: 66, column: 30, scope: !245, atomGroup: 10, atomRank: 3)
!314 = !DILocation(line: 66, column: 30, scope: !245, atomGroup: 10, atomRank: 2)
!315 = !DILocation(line: 66, column: 5, scope: !245)
!316 = !DILocation(line: 66, column: 28, scope: !245, atomGroup: 10, atomRank: 1)
!317 = !DILocation(line: 67, column: 29, scope: !245, atomGroup: 11, atomRank: 3)
!318 = !DILocation(line: 67, column: 29, scope: !245, atomGroup: 11, atomRank: 2)
!319 = !DILocation(line: 67, column: 5, scope: !245)
!320 = !DILocation(line: 67, column: 15, scope: !245)
!321 = !DILocation(line: 67, column: 27, scope: !245, atomGroup: 11, atomRank: 1)
!322 = !DILocation(line: 68, column: 29, scope: !245, atomGroup: 12, atomRank: 3)
!323 = !DILocation(line: 68, column: 29, scope: !245, atomGroup: 12, atomRank: 2)
!324 = !DILocation(line: 68, column: 5, scope: !245)
!325 = !DILocation(line: 68, column: 27, scope: !245, atomGroup: 12, atomRank: 1)
!326 = !DILocation(line: 69, column: 5, scope: !245)
!327 = !DILocation(line: 69, column: 15, scope: !245)
!328 = !DILocation(line: 69, column: 56, scope: !245)
!329 = !DILocation(line: 69, column: 68, scope: !245)
!330 = !DILocation(line: 69, column: 68, scope: !245, atomGroup: 13, atomRank: 1)
!331 = !DILocation(line: 70, column: 11, scope: !332)
!332 = distinct !DILexicalBlock(scope: !245, file: !84, line: 70, column: 9)
!333 = !DILocation(line: 70, column: 22, scope: !332)
!334 = !DILocation(line: 70, column: 28, scope: !332)
!335 = !DILocation(line: 70, column: 28, scope: !332, atomGroup: 14, atomRank: 2)
!336 = !DILocation(line: 70, column: 9, scope: !332, atomGroup: 14, atomRank: 1)
!337 = !DILocation(line: 72, column: 63, scope: !338)
!338 = distinct !DILexicalBlock(scope: !332, file: !84, line: 70, column: 37)
!339 = !DILocation(line: 72, column: 16, scope: !338)
!340 = !DILocation(line: 72, column: 9, scope: !338)
!341 = !DILocation(line: 73, column: 43, scope: !338)
!342 = !DILocation(line: 73, column: 55, scope: !338)
!343 = !DILocation(line: 73, column: 61, scope: !338, atomGroup: 15, atomRank: 1)
!344 = !DILocation(line: 74, column: 43, scope: !338)
!345 = !DILocation(line: 74, column: 55, scope: !338)
!346 = !DILocation(line: 74, column: 61, scope: !338, atomGroup: 16, atomRank: 1)
!347 = !DILocation(line: 75, column: 30, scope: !338)
!348 = !DILocation(line: 75, column: 9, scope: !338)
!349 = !DILocation(line: 76, column: 33, scope: !338)
!350 = !DILocation(line: 76, column: 9, scope: !338)
!351 = !DILocation(line: 77, column: 29, scope: !338)
!352 = !DILocation(line: 77, column: 9, scope: !338)
!353 = !DILocation(line: 78, column: 9, scope: !338)
!354 = !DILocation(line: 79, column: 9, scope: !338)
!355 = !DILocation(line: 79, column: 19, scope: !338)
!356 = !DILocation(line: 79, column: 25, scope: !338)
!357 = !DILocation(line: 79, column: 25, scope: !338, atomGroup: 17, atomRank: 2)
!358 = !DILocation(line: 79, column: 25, scope: !338, atomGroup: 17, atomRank: 1)
!359 = !DILocation(line: 81, column: 9, scope: !360)
!360 = distinct !DILexicalBlock(scope: !245, file: !84, line: 81, column: 9)
!361 = !DILocation(line: 81, column: 20, scope: !360)
!362 = !DILocation(line: 81, column: 26, scope: !360)
!363 = !DILocation(line: 81, column: 26, scope: !360, atomGroup: 18, atomRank: 2)
!364 = !DILocation(line: 81, column: 26, scope: !360, atomGroup: 18, atomRank: 1)
!365 = !DILocation(line: 83, column: 73, scope: !366)
!366 = distinct !DILexicalBlock(scope: !360, file: !84, line: 81, column: 34)
!367 = !DILocation(line: 83, column: 73, scope: !366, atomGroup: 19, atomRank: 2)
!368 = !DILocation(line: 83, column: 9, scope: !366)
!369 = !DILocation(line: 83, column: 19, scope: !366)
!370 = !DILocation(line: 83, column: 25, scope: !366, atomGroup: 19, atomRank: 1)
!371 = !DILocation(line: 84, column: 61, scope: !366)
!372 = !DILocation(line: 84, column: 73, scope: !366)
!373 = !DILocation(line: 84, column: 73, scope: !366, atomGroup: 20, atomRank: 2)
!374 = !DILocation(line: 84, column: 9, scope: !366)
!375 = !DILocation(line: 84, column: 19, scope: !366)
!376 = !DILocation(line: 84, column: 25, scope: !366, atomGroup: 20, atomRank: 1)
!377 = !DILocation(line: 85, column: 9, scope: !366)
!378 = !DILocation(line: 85, column: 19, scope: !366)
!379 = !DILocation(line: 85, column: 63, scope: !366)
!380 = !DILocation(line: 85, column: 75, scope: !366)
!381 = !DILocation(line: 85, column: 75, scope: !366, atomGroup: 21, atomRank: 1)
!382 = !DILocation(line: 86, column: 13, scope: !383)
!383 = distinct !DILexicalBlock(scope: !366, file: !84, line: 86, column: 12)
!384 = !DILocation(line: 86, column: 13, scope: !383, atomGroup: 22, atomRank: 2)
!385 = !DILocation(line: 86, column: 12, scope: !383, atomGroup: 22, atomRank: 1)
!386 = !DILocation(line: 87, column: 32, scope: !387)
!387 = distinct !DILexicalBlock(scope: !383, file: !84, line: 86, column: 27)
!388 = !DILocation(line: 87, column: 13, scope: !387)
!389 = !DILocation(line: 88, column: 33, scope: !387)
!390 = !DILocation(line: 88, column: 13, scope: !387)
!391 = !DILocation(line: 89, column: 36, scope: !387)
!392 = !DILocation(line: 89, column: 13, scope: !387)
!393 = !DILocation(line: 90, column: 9, scope: !387)
!394 = !DILocation(line: 91, column: 51, scope: !366)
!395 = !DILocation(line: 91, column: 63, scope: !366)
!396 = !DILocation(line: 91, column: 63, scope: !366, atomGroup: 23, atomRank: 2)
!397 = !DILocation(line: 91, column: 9, scope: !366, atomGroup: 23, atomRank: 1)
!398 = !DILocation(line: 0, scope: !399)
!399 = distinct !DILexicalBlock(scope: !366, file: !84, line: 91, column: 69)
!400 = !DILocation(line: 109, column: 15, scope: !401)
!401 = distinct !DILexicalBlock(scope: !402, file: !84, line: 109, column: 13)
!402 = distinct !DILexicalBlock(scope: !245, file: !84, line: 108, column: 15)
!403 = !DILocation(line: 109, column: 25, scope: !401)
!404 = !DILocation(line: 109, column: 63, scope: !401)
!405 = !DILocation(line: 109, column: 33, scope: !401)
!406 = !DILocation(line: 109, column: 71, scope: !401)
!407 = !DILocation(line: 109, column: 32, scope: !401)
!408 = !DILocation(line: 109, column: 80, scope: !401)
!409 = !DILocation(line: 109, column: 86, scope: !401)
!410 = !DILocation(line: 109, column: 86, scope: !401, atomGroup: 82, atomRank: 2)
!411 = !DILocation(line: 109, column: 91, scope: !401, atomGroup: 82, atomRank: 1)
!412 = !DILocation(line: 109, column: 113, scope: !401)
!413 = !DILocation(line: 109, column: 96, scope: !401)
!414 = !DILocation(line: 109, column: 161, scope: !401)
!415 = !DILocation(line: 109, column: 167, scope: !401)
!416 = !DILocation(line: 109, column: 167, scope: !401, atomGroup: 29, atomRank: 2)
!417 = !DILocation(line: 109, column: 91, scope: !401, atomGroup: 29, atomRank: 1)
!418 = !DILocation(line: 112, column: 24, scope: !402, atomGroup: 31, atomRank: 2)
!419 = !DILocation(line: 112, column: 24, scope: !402, atomGroup: 31, atomRank: 1)
!420 = !DILocation(line: 109, column: 86, scope: !401, atomGroup: 28, atomRank: 2)
!421 = !DILocation(line: 109, column: 91, scope: !401, atomGroup: 28, atomRank: 1)
!422 = distinct !{!422, !423, !424}
!423 = !DILocation(line: 108, column: 5, scope: !245)
!424 = !DILocation(line: 113, column: 5, scope: !245)
!425 = !DILocation(line: 114, column: 24, scope: !245)
!426 = !DILocation(line: 114, column: 5, scope: !245)
!427 = !DILocation(line: 115, column: 5, scope: !245)
!428 = !DILocation(line: 115, column: 15, scope: !245)
!429 = !DILocation(line: 115, column: 25, scope: !245, atomGroup: 32, atomRank: 1)
!430 = !DILocation(line: 0, scope: !245)
!431 = !DILocation(line: 117, column: 23, scope: !432)
!432 = distinct !DILexicalBlock(scope: !433, file: !84, line: 116, column: 29)
!433 = distinct !DILexicalBlock(scope: !245, file: !84, line: 116, column: 5)
!434 = !DILocation(line: 117, column: 33, scope: !432)
!435 = !DILocation(line: 117, column: 22, scope: !432)
!436 = !DILocation(line: 117, column: 55, scope: !432)
!437 = !DILocation(line: 117, column: 45, scope: !432)
!438 = !DILocation(line: 117, column: 9, scope: !432)
!439 = !DILocation(line: 118, column: 23, scope: !432)
!440 = !DILocation(line: 118, column: 33, scope: !432)
!441 = !DILocation(line: 118, column: 22, scope: !432)
!442 = !DILocation(line: 118, column: 55, scope: !432)
!443 = !DILocation(line: 118, column: 45, scope: !432)
!444 = !DILocation(line: 118, column: 9, scope: !432)
!445 = !DILocation(line: 120, column: 1, scope: !245, atomGroup: 38, atomRank: 1)
!446 = !DISubprogram(name: "Heap_Alloc", scope: !114, file: !114, line: 90, type: !447, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!447 = !DISubroutineType(types: !448)
!448 = !{!449, !11, !100, !11, !11}
!449 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!450 = !DISubprogram(name: "memset", scope: !114, file: !114, line: 88, type: !451, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!451 = !DISubroutineType(types: !452)
!452 = !{!449, !449, !11, !100}
!453 = !DISubprogram(name: "Bracket_Load", scope: !7, file: !7, line: 280, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!454 = !DISubroutineType(types: !455)
!455 = !{null, !456}
!456 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !94, size: 64)
!457 = !DISubprogram(name: "McFlow_Init", scope: !114, file: !114, line: 150, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!458 = !DISubroutineType(types: !459)
!459 = !{null, !11}
!460 = !DISubprogram(name: "McFlow_SetDoneCb", scope: !114, file: !114, line: 154, type: !461, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!461 = !DISubroutineType(types: !462)
!462 = !{null, !11, !449, !449}
!463 = !DISubprogram(name: "ChrGrid_Build", scope: !7, file: !7, line: 65, type: !464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!464 = !DISubroutineType(types: !465)
!465 = !{null, !466, !467, !466, !467, !466, !467}
!466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!467 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 64)
!468 = !DISubprogram(name: "Bracket_FillEntrants", scope: !7, file: !7, line: 257, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!469 = !DISubprogram(name: "Bracket_ShuffleEntrants", scope: !7, file: !7, line: 258, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!470 = !DISubprogram(name: "Bracket_InitMatches", scope: !7, file: !7, line: 256, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !114, file: !114, line: 165, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = !DISubroutineType(types: !473)
!473 = !{null, !11, !11}
!474 = !DISubprogram(name: "Grand_Count", scope: !475, file: !475, line: 13, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!475 = !DIFile(filename: "port/include/grand_individual.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!476 = !DISubroutineType(types: !477)
!477 = !{!13}
!478 = !DISubprogram(name: "Bracket_LoadImages", scope: !7, file: !7, line: 266, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubprogram(name: "Bracket_ApplyResult", scope: !7, file: !7, line: 262, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!480 = !DISubprogram(name: "Bracket_PlayCpuMatches", scope: !7, file: !7, line: 260, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!481 = !DISubprogram(name: "Bgm_Play", scope: !114, file: !114, line: 163, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = !DISubprogram(name: "Bracket_SetChipTex", scope: !7, file: !7, line: 259, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!483 = !DISubprogram(name: "TextBox_Init", scope: !7, file: !7, line: 45, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DISubroutineType(types: !485)
!485 = !{null, !486, !449, !100}
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !197, size: 64)
!487 = distinct !DISubprogram(name: "Bracket_Term", scope: !84, file: !84, line: 123, type: !226, scopeLine: 123, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !488, keyInstructions: true)
!488 = !{!489, !537}
!489 = !DILocalVariable(name: "v", scope: !490, file: !84, line: 126, type: !491)
!490 = distinct !DILexicalBlock(scope: !487, file: !84, line: 126, column: 5)
!491 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TTBracketView", file: !492, line: 5, size: 11936, elements: !493)
!492 = !DIFile(filename: "port/include/tag_tournament_view.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!493 = !{!494, !495, !496, !497, !498, !499, !500, !521, !523, !524, !525, !526, !530, !531, !533, !536}
!494 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !491, file: !492, line: 6, baseType: !13, size: 32)
!495 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !491, file: !492, line: 6, baseType: !13, size: 32, offset: 32)
!496 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !491, file: !492, line: 6, baseType: !13, size: 32, offset: 64)
!497 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !491, file: !492, line: 6, baseType: !13, size: 32, offset: 96)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "win_side", scope: !491, file: !492, line: 6, baseType: !13, size: 32, offset: 128)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "sequence", scope: !491, file: !492, line: 7, baseType: !13, size: 32, offset: 160)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "individual", scope: !491, file: !492, line: 8, baseType: !501, size: 2080, offset: 192)
!501 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "GrandGroupView", file: !475, line: 5, size: 2080, elements: !502)
!502 = !{!503, !504, !505, !506, !507, !508}
!503 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !501, file: !475, line: 6, baseType: !13, size: 32)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "group", scope: !501, file: !475, line: 6, baseType: !13, size: 32, offset: 32)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !501, file: !475, line: 6, baseType: !13, size: 32, offset: 64)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !501, file: !475, line: 6, baseType: !13, size: 32, offset: 96)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "eliminated", scope: !501, file: !475, line: 6, baseType: !13, size: 32, offset: 128)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "fighter", scope: !501, file: !475, line: 7, baseType: !509, size: 1920, offset: 160)
!509 = !DICompositeType(tag: DW_TAG_array_type, baseType: !510, size: 1920, elements: !519)
!510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TTFighter", file: !511, line: 10, size: 192, elements: !512)
!511 = !DIFile(filename: "port/include/tag_tournament_core.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!512 = !{!513, !514, !515}
!513 = !DIDerivedType(tag: DW_TAG_member, name: "character", scope: !510, file: !511, line: 10, baseType: !13, size: 32)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !510, file: !511, line: 10, baseType: !13, size: 32, offset: 32)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !510, file: !511, line: 10, baseType: !516, size: 128, offset: 64)
!516 = !DICompositeType(tag: DW_TAG_array_type, baseType: !517, size: 128, elements: !56)
!517 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !518, line: 38, baseType: !45)
!518 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!519 = !{!520}
!520 = !DISubrange(count: 10)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !491, file: !492, line: 9, baseType: !522, size: 544, offset: 2272)
!522 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 544, elements: !58)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "entry_flags", scope: !491, file: !492, line: 9, baseType: !522, size: 544, offset: 2816)
!524 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !491, file: !492, line: 9, baseType: !522, size: 544, offset: 3360)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "human", scope: !491, file: !492, line: 9, baseType: !522, size: 544, offset: 3904)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "character", scope: !491, file: !492, line: 10, baseType: !527, size: 2720, offset: 4448)
!527 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 2720, elements: !528)
!528 = !{!59, !529}
!529 = !DISubrange(count: 5)
!530 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !491, file: !492, line: 10, baseType: !527, size: 2720, offset: 7168)
!531 = !DIDerivedType(tag: DW_TAG_member, name: "match_flags", scope: !491, file: !492, line: 11, baseType: !532, size: 512, offset: 9888)
!532 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 512, elements: !79)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "entrant", scope: !491, file: !492, line: 11, baseType: !534, size: 1024, offset: 10400)
!534 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1024, elements: !535)
!535 = !{!80, !73}
!536 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !491, file: !492, line: 11, baseType: !532, size: 512, offset: 11424)
!537 = !DILocalVariable(name: "i", scope: !487, file: !84, line: 131, type: !11)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 0, scope: !490)
!540 = !DILocation(line: 125, column: 8, scope: !541)
!541 = distinct !DILexicalBlock(scope: !487, file: !84, line: 125, column: 8)
!542 = !DILocation(line: 125, column: 8, scope: !541, atomGroup: 1, atomRank: 2)
!543 = !DILocation(line: 125, column: 8, scope: !541, atomGroup: 1, atomRank: 1)
!544 = !DILocation(line: 125, column: 36, scope: !545)
!545 = distinct !DILexicalBlock(scope: !541, file: !84, line: 125, column: 25)
!546 = !DILocation(line: 125, column: 26, scope: !545)
!547 = !DILocation(line: 125, column: 70, scope: !545, atomGroup: 2, atomRank: 1)
!548 = !DILocation(line: 125, column: 73, scope: !545)
!549 = !DILocation(line: 126, column: 6, scope: !490)
!550 = !DILocation(line: 126, column: 27, scope: !490, atomGroup: 3, atomRank: 1)
!551 = distinct !DIAssignID()
!552 = !DILocation(line: 126, column: 33, scope: !490)
!553 = !DILocation(line: 126, column: 64, scope: !487)
!554 = !DILocation(line: 127, column: 5, scope: !487)
!555 = !DILocation(line: 128, column: 5, scope: !487)
!556 = !DILocation(line: 129, column: 5, scope: !487)
!557 = !DILocation(line: 133, column: 5, scope: !487)
!558 = !DILocation(line: 134, column: 5, scope: !487)
!559 = !DILocation(line: 135, column: 5, scope: !487)
!560 = !DILocation(line: 136, column: 5, scope: !487)
!561 = !DILocation(line: 137, column: 5, scope: !487)
!562 = !DILocation(line: 0, scope: !487)
!563 = !DILocation(line: 139, column: 24, scope: !564)
!564 = distinct !DILexicalBlock(scope: !565, file: !84, line: 138, column: 29)
!565 = distinct !DILexicalBlock(scope: !487, file: !84, line: 138, column: 5)
!566 = !DILocation(line: 139, column: 34, scope: !564)
!567 = !DILocation(line: 139, column: 23, scope: !564)
!568 = !DILocation(line: 139, column: 9, scope: !564)
!569 = !DILocation(line: 142, column: 52, scope: !570)
!570 = distinct !DILexicalBlock(scope: !487, file: !84, line: 142, column: 5)
!571 = !DILocation(line: 144, column: 9, scope: !572)
!572 = distinct !DILexicalBlock(scope: !487, file: !84, line: 144, column: 9)
!573 = !DILocation(line: 144, column: 19, scope: !572)
!574 = !DILocation(line: 144, column: 32, scope: !572, atomGroup: 9, atomRank: 2)
!575 = !DILocation(line: 144, column: 32, scope: !572, atomGroup: 9, atomRank: 1)
!576 = !DILocation(line: 145, column: 19, scope: !577)
!577 = distinct !DILexicalBlock(scope: !572, file: !84, line: 144, column: 38)
!578 = !DILocation(line: 145, column: 9, scope: !577)
!579 = !DILocation(line: 146, column: 9, scope: !577)
!580 = !DILocation(line: 146, column: 19, scope: !577)
!581 = !DILocation(line: 146, column: 32, scope: !577, atomGroup: 10, atomRank: 1)
!582 = !DILocation(line: 148, column: 9, scope: !583)
!583 = distinct !DILexicalBlock(scope: !487, file: !84, line: 148, column: 9)
!584 = !DILocation(line: 147, column: 5, scope: !577)
!585 = !DILocation(line: 148, column: 32, scope: !583, atomGroup: 11, atomRank: 2)
!586 = !DILocation(line: 148, column: 32, scope: !583, atomGroup: 11, atomRank: 1)
!587 = !DILocation(line: 149, column: 19, scope: !588)
!588 = distinct !DILexicalBlock(scope: !583, file: !84, line: 148, column: 38)
!589 = !DILocation(line: 149, column: 9, scope: !588)
!590 = !DILocation(line: 150, column: 9, scope: !588)
!591 = !DILocation(line: 150, column: 32, scope: !588, atomGroup: 12, atomRank: 1)
!592 = !DILocation(line: 152, column: 9, scope: !593)
!593 = distinct !DILexicalBlock(scope: !487, file: !84, line: 152, column: 9)
!594 = !DILocation(line: 151, column: 5, scope: !588)
!595 = !DILocation(line: 152, column: 19, scope: !593)
!596 = !DILocation(line: 152, column: 31, scope: !593, atomGroup: 13, atomRank: 2)
!597 = !DILocation(line: 152, column: 31, scope: !593, atomGroup: 13, atomRank: 1)
!598 = !DILocation(line: 153, column: 19, scope: !599)
!599 = distinct !DILexicalBlock(scope: !593, file: !84, line: 152, column: 37)
!600 = !DILocation(line: 153, column: 9, scope: !599)
!601 = !DILocation(line: 154, column: 9, scope: !599)
!602 = !DILocation(line: 154, column: 19, scope: !599)
!603 = !DILocation(line: 154, column: 31, scope: !599, atomGroup: 14, atomRank: 1)
!604 = !DILocation(line: 156, column: 9, scope: !605)
!605 = distinct !DILexicalBlock(scope: !487, file: !84, line: 156, column: 9)
!606 = !DILocation(line: 155, column: 5, scope: !599)
!607 = !DILocation(line: 156, column: 31, scope: !605, atomGroup: 15, atomRank: 2)
!608 = !DILocation(line: 156, column: 31, scope: !605, atomGroup: 15, atomRank: 1)
!609 = !DILocation(line: 157, column: 19, scope: !610)
!610 = distinct !DILexicalBlock(scope: !605, file: !84, line: 156, column: 37)
!611 = !DILocation(line: 157, column: 9, scope: !610)
!612 = !DILocation(line: 158, column: 9, scope: !610)
!613 = !DILocation(line: 158, column: 31, scope: !610, atomGroup: 16, atomRank: 1)
!614 = !DILocation(line: 160, column: 9, scope: !615)
!615 = distinct !DILexicalBlock(scope: !487, file: !84, line: 160, column: 9)
!616 = !DILocation(line: 159, column: 5, scope: !610)
!617 = !DILocation(line: 160, column: 19, scope: !615)
!618 = !DILocation(line: 160, column: 23, scope: !615, atomGroup: 17, atomRank: 2)
!619 = !DILocation(line: 160, column: 23, scope: !615, atomGroup: 17, atomRank: 1)
!620 = !DILocation(line: 161, column: 19, scope: !621)
!621 = distinct !DILexicalBlock(scope: !615, file: !84, line: 160, column: 29)
!622 = !DILocation(line: 161, column: 9, scope: !621)
!623 = !DILocation(line: 162, column: 9, scope: !621)
!624 = !DILocation(line: 162, column: 19, scope: !621)
!625 = !DILocation(line: 162, column: 23, scope: !621, atomGroup: 18, atomRank: 1)
!626 = !DILocation(line: 164, column: 9, scope: !627)
!627 = distinct !DILexicalBlock(scope: !487, file: !84, line: 164, column: 9)
!628 = !DILocation(line: 163, column: 5, scope: !621)
!629 = !DILocation(line: 164, column: 19, scope: !627)
!630 = !DILocation(line: 164, column: 24, scope: !627, atomGroup: 19, atomRank: 2)
!631 = !DILocation(line: 164, column: 24, scope: !627, atomGroup: 19, atomRank: 1)
!632 = !DILocation(line: 165, column: 19, scope: !633)
!633 = distinct !DILexicalBlock(scope: !627, file: !84, line: 164, column: 30)
!634 = !DILocation(line: 165, column: 9, scope: !633)
!635 = !DILocation(line: 166, column: 9, scope: !633)
!636 = !DILocation(line: 166, column: 19, scope: !633)
!637 = !DILocation(line: 166, column: 24, scope: !633, atomGroup: 20, atomRank: 1)
!638 = !DILocation(line: 168, column: 9, scope: !639)
!639 = distinct !DILexicalBlock(scope: !487, file: !84, line: 168, column: 9)
!640 = !DILocation(line: 167, column: 5, scope: !633)
!641 = !DILocation(line: 168, column: 19, scope: !639)
!642 = !DILocation(line: 168, column: 24, scope: !639, atomGroup: 21, atomRank: 2)
!643 = !DILocation(line: 168, column: 24, scope: !639, atomGroup: 21, atomRank: 1)
!644 = !DILocation(line: 169, column: 19, scope: !645)
!645 = distinct !DILexicalBlock(scope: !639, file: !84, line: 168, column: 30)
!646 = !DILocation(line: 169, column: 9, scope: !645)
!647 = !DILocation(line: 170, column: 9, scope: !645)
!648 = !DILocation(line: 170, column: 24, scope: !645, atomGroup: 22, atomRank: 1)
!649 = !DILocation(line: 172, column: 9, scope: !650)
!650 = distinct !DILexicalBlock(scope: !487, file: !84, line: 172, column: 9)
!651 = !DILocation(line: 171, column: 5, scope: !645)
!652 = !DILocation(line: 172, column: 18, scope: !650, atomGroup: 23, atomRank: 2)
!653 = !DILocation(line: 172, column: 18, scope: !650, atomGroup: 23, atomRank: 1)
!654 = !DILocation(line: 173, column: 19, scope: !655)
!655 = distinct !DILexicalBlock(scope: !650, file: !84, line: 172, column: 24)
!656 = !DILocation(line: 173, column: 9, scope: !655)
!657 = !DILocation(line: 174, column: 18, scope: !655, atomGroup: 24, atomRank: 1)
!658 = !DILocation(line: 175, column: 5, scope: !655)
!659 = !DILocation(line: 176, column: 1, scope: !487, atomGroup: 25, atomRank: 1)
!660 = !DISubprogram(name: "Heap_Free", scope: !114, file: !114, line: 91, type: !661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!661 = !DISubroutineType(types: !662)
!662 = !{null, !449}
!663 = !DISubprogram(name: "Port_TagTourBracketPublish", scope: !492, file: !492, line: 25, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{null, !666}
!666 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !667, size: 64)
!667 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !491)
!668 = !DISubprogram(name: "Port_WorldSceneReset", scope: !84, file: !84, line: 16, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = !DISubprogram(name: "Port_WorldBracketContext", scope: !84, file: !84, line: 17, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!670 = !DISubroutineType(types: !671)
!671 = !{null, !13, !13, !13, !13}
!672 = !DISubprogram(name: "Port_TournamentFrame", scope: !84, file: !84, line: 13, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!673 = !DISubprogram(name: "GetWin_Term", scope: !7, file: !7, line: 38, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubprogram(name: "Dialog_Term", scope: !114, file: !114, line: 149, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubprogram(name: "MsgWin_Term", scope: !114, file: !114, line: 117, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubprogram(name: "McFlow_Term", scope: !114, file: !114, line: 151, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!677 = !DISubprogram(name: "TourBg_Term", scope: !7, file: !7, line: 296, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!678 = !DISubprogram(name: "Flash_Destroy", scope: !114, file: !114, line: 100, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !681}
!681 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!682 = !DISubprogram(name: "Port_BracketFreePortraits", scope: !84, file: !84, line: 142, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!683 = distinct !DISubprogram(name: "Bracket_Draw", scope: !84, file: !84, line: 185, type: !226, scopeLine: 185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !684, keyInstructions: true)
!684 = !{!685, !686, !687, !688, !689, !690, !693, !695, !697, !698, !699, !704, !705, !718}
!685 = !DILocalVariable(name: "modern", scope: !683, file: !84, line: 187, type: !13)
!686 = !DILocalVariable(name: "series", scope: !683, file: !84, line: 188, type: !13)
!687 = !DILocalVariable(name: "bigScene", scope: !683, file: !84, line: 189, type: !13)
!688 = !DILocalVariable(name: "customCaption", scope: !683, file: !84, line: 191, type: !13)
!689 = !DILocalVariable(name: "worldScene", scope: !683, file: !84, line: 192, type: !13)
!690 = !DILocalVariable(name: "stick", scope: !691, file: !84, line: 194, type: !13)
!691 = distinct !DILexicalBlock(scope: !692, file: !84, line: 193, column: 33)
!692 = distinct !DILexicalBlock(scope: !683, file: !84, line: 193, column: 9)
!693 = !DILocalVariable(name: "__r2l1", scope: !694, file: !84, line: 201, type: !13)
!694 = distinct !DILexicalBlock(scope: !683, file: !84, line: 201, column: 6)
!695 = !DILocalVariable(name: "v", scope: !696, file: !84, line: 204, type: !491)
!696 = distinct !DILexicalBlock(scope: !683, file: !84, line: 204, column: 5)
!697 = !DILocalVariable(name: "i", scope: !696, file: !84, line: 204, type: !13)
!698 = !DILocalVariable(name: "j", scope: !696, file: !84, line: 204, type: !13)
!699 = !DILocalVariable(name: "left", scope: !700, file: !84, line: 208, type: !13)
!700 = distinct !DILexicalBlock(scope: !701, file: !84, line: 207, column: 35)
!701 = distinct !DILexicalBlock(scope: !702, file: !84, line: 207, column: 10)
!702 = distinct !DILexicalBlock(scope: !703, file: !84, line: 206, column: 18)
!703 = distinct !DILexicalBlock(scope: !696, file: !84, line: 206, column: 9)
!704 = !DILocalVariable(name: "right", scope: !700, file: !84, line: 208, type: !13)
!705 = !DILocalVariable(name: "team", scope: !706, file: !84, line: 213, type: !708)
!706 = distinct !DILexicalBlock(scope: !707, file: !84, line: 213, column: 24)
!707 = distinct !DILexicalBlock(scope: !702, file: !84, line: 213, column: 7)
!708 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TTTeam", file: !511, line: 11, size: 1216, elements: !709)
!709 = !{!710, !711, !714, !715, !716}
!710 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !708, file: !511, line: 11, baseType: !13, size: 32)
!711 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !708, file: !511, line: 11, baseType: !712, size: 160, offset: 32)
!712 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 160, elements: !713)
!713 = !{!529}
!714 = !DIDerivedType(tag: DW_TAG_member, name: "human", scope: !708, file: !511, line: 11, baseType: !13, size: 32, offset: 192)
!715 = !DIDerivedType(tag: DW_TAG_member, name: "eliminated", scope: !708, file: !511, line: 11, baseType: !13, size: 32, offset: 224)
!716 = !DIDerivedType(tag: DW_TAG_member, name: "fighter", scope: !708, file: !511, line: 11, baseType: !717, size: 960, offset: 256)
!717 = !DICompositeType(tag: DW_TAG_array_type, baseType: !510, size: 960, elements: !713)
!718 = !DILocalVariable(name: "id", scope: !706, file: !84, line: 213, type: !13)
!719 = distinct !DIAssignID()
!720 = !DILocation(line: 0, scope: !696)
!721 = distinct !DIAssignID()
!722 = !DILocation(line: 0, scope: !706)
!723 = !DILocation(line: 187, column: 16, scope: !683)
!724 = !DILocation(line: 187, column: 16, scope: !683, atomGroup: 2, atomRank: 2)
!725 = !DILocation(line: 187, column: 36, scope: !683, atomGroup: 1, atomRank: 2)
!726 = !DILocation(line: 0, scope: !683)
!727 = !DILocation(line: 188, column: 16, scope: !683, atomGroup: 3, atomRank: 2)
!728 = !DILocation(line: 189, column: 18, scope: !683)
!729 = !DILocation(line: 189, column: 18, scope: !683, atomGroup: 5, atomRank: 2)
!730 = !DILocation(line: 189, column: 50, scope: !683, atomGroup: 5, atomRank: 1)
!731 = !DILocation(line: 190, column: 8, scope: !732, atomGroup: 6, atomRank: 1)
!732 = distinct !DILexicalBlock(scope: !683, file: !84, line: 190, column: 8)
!733 = !DILocation(line: 190, column: 47, scope: !732)
!734 = !DILocation(line: 190, column: 18, scope: !732)
!735 = !DILocation(line: 191, column: 47, scope: !683)
!736 = !DILocation(line: 191, column: 23, scope: !683)
!737 = !DILocation(line: 191, column: 23, scope: !683, atomGroup: 8, atomRank: 2)
!738 = !DILocation(line: 191, column: 57, scope: !683, atomGroup: 8, atomRank: 1)
!739 = !DILocation(line: 191, column: 113, scope: !683)
!740 = !DILocation(line: 191, column: 123, scope: !683)
!741 = !DILocation(line: 191, column: 83, scope: !683)
!742 = !DILocation(line: 191, column: 80, scope: !683)
!743 = !DILocation(line: 192, column: 20, scope: !683, atomGroup: 11, atomRank: 2)
!744 = !DILocation(line: 193, column: 9, scope: !692, atomGroup: 12, atomRank: 2)
!745 = !DILocation(line: 193, column: 20, scope: !692, atomGroup: 12, atomRank: 1)
!746 = !DILocation(line: 194, column: 28, scope: !691)
!747 = !DILocation(line: 194, column: 47, scope: !691, atomGroup: 14, atomRank: 2)
!748 = !DILocation(line: 0, scope: !691)
!749 = !DILocation(line: 195, column: 44, scope: !691)
!750 = !DILocation(line: 195, column: 14, scope: !691, atomGroup: 15, atomRank: 2)
!751 = !DILocation(line: 196, column: 34, scope: !691)
!752 = !DILocation(line: 196, column: 44, scope: !691)
!753 = !DILocation(line: 196, column: 63, scope: !691)
!754 = !DILocation(line: 196, column: 71, scope: !691)
!755 = !DILocation(line: 196, column: 91, scope: !691)
!756 = !DILocation(line: 196, column: 9, scope: !691)
!757 = !DILocation(line: 197, column: 5, scope: !691)
!758 = !DILocation(line: 200, column: 32, scope: !683)
!759 = !DILocation(line: 200, column: 42, scope: !683)
!760 = !DILocation(line: 200, column: 5, scope: !683)
!761 = !DILocation(line: 201, column: 30, scope: !694)
!762 = !DILocation(line: 201, column: 30, scope: !694, atomGroup: 17, atomRank: 2)
!763 = !DILocation(line: 201, column: 50, scope: !694, atomGroup: 17, atomRank: 1)
!764 = !DILocation(line: 201, column: 53, scope: !694)
!765 = !DILocation(line: 201, column: 63, scope: !694)
!766 = !DILocation(line: 201, column: 68, scope: !694)
!767 = !DILocation(line: 201, column: 68, scope: !694, atomGroup: 18, atomRank: 2)
!768 = !DILocation(line: 201, column: 71, scope: !694, atomGroup: 18, atomRank: 1)
!769 = !DILocation(line: 201, column: 94, scope: !694)
!770 = !DILocation(line: 201, column: 73, scope: !694)
!771 = !DILocation(line: 201, column: 71, scope: !694)
!772 = !DILocation(line: 201, column: 71, scope: !694, atomGroup: 16, atomRank: 2)
!773 = !DILocation(line: 0, scope: !694)
!774 = !DILocation(line: 201, column: 106, scope: !694)
!775 = !DILocation(line: 204, column: 6, scope: !696)
!776 = !DILocation(line: 204, column: 37, scope: !696)
!777 = !DILocation(line: 205, column: 14, scope: !696, atomGroup: 19, atomRank: 1)
!778 = distinct !DIAssignID()
!779 = !DILocation(line: 205, column: 30, scope: !696)
!780 = !DILocation(line: 205, column: 40, scope: !696)
!781 = !DILocation(line: 205, column: 40, scope: !696, atomGroup: 20, atomRank: 2)
!782 = !DILocation(line: 205, column: 24, scope: !696)
!783 = !DILocation(line: 205, column: 29, scope: !696, atomGroup: 20, atomRank: 1)
!784 = distinct !DIAssignID()
!785 = !DILocation(line: 205, column: 64, scope: !696)
!786 = !DILocation(line: 205, column: 64, scope: !696, atomGroup: 21, atomRank: 2)
!787 = !DILocation(line: 205, column: 48, scope: !696)
!788 = !DILocation(line: 205, column: 53, scope: !696, atomGroup: 21, atomRank: 1)
!789 = distinct !DIAssignID()
!790 = !DILocation(line: 205, column: 88, scope: !696)
!791 = !DILocation(line: 205, column: 88, scope: !696, atomGroup: 22, atomRank: 2)
!792 = !DILocation(line: 205, column: 72, scope: !696)
!793 = !DILocation(line: 205, column: 77, scope: !696, atomGroup: 22, atomRank: 1)
!794 = distinct !DIAssignID()
!795 = !DILocation(line: 205, column: 115, scope: !696)
!796 = !DILocation(line: 205, column: 115, scope: !696, atomGroup: 23, atomRank: 2)
!797 = !DILocation(line: 205, column: 96, scope: !696)
!798 = !DILocation(line: 205, column: 104, scope: !696, atomGroup: 23, atomRank: 1)
!799 = distinct !DIAssignID()
!800 = !DILocation(line: 205, column: 144, scope: !696)
!801 = !DILocation(line: 205, column: 144, scope: !696, atomGroup: 24, atomRank: 2)
!802 = !DILocation(line: 205, column: 125, scope: !696)
!803 = !DILocation(line: 205, column: 133, scope: !696, atomGroup: 24, atomRank: 1)
!804 = distinct !DIAssignID()
!805 = !DILocation(line: 206, column: 9, scope: !703, atomGroup: 25, atomRank: 1)
!806 = !DILocation(line: 207, column: 21, scope: !701, atomGroup: 26, atomRank: 1)
!807 = !DILocation(line: 208, column: 17, scope: !700)
!808 = !DILocation(line: 208, column: 46, scope: !700)
!809 = !DILocation(line: 208, column: 17, scope: !700, atomGroup: 28, atomRank: 3)
!810 = !DILocation(line: 0, scope: !700)
!811 = !DILocation(line: 208, column: 59, scope: !700)
!812 = !DILocation(line: 208, column: 59, scope: !700, atomGroup: 29, atomRank: 3)
!813 = !DILocation(line: 210, column: 19, scope: !814, atomGroup: 30, atomRank: 1)
!814 = distinct !DILexicalBlock(scope: !700, file: !84, line: 210, column: 11)
!815 = !DILocation(line: 211, column: 33, scope: !814)
!816 = !DILocation(line: 211, column: 23, scope: !814)
!817 = !DILocation(line: 211, column: 46, scope: !814)
!818 = !DILocation(line: 211, column: 50, scope: !814)
!819 = !DILocation(line: 211, column: 58, scope: !814)
!820 = !DILocation(line: 211, column: 82, scope: !814)
!821 = !DILocation(line: 211, column: 86, scope: !814)
!822 = !DILocation(line: 211, column: 9, scope: !814)
!823 = !DILocation(line: 213, column: 7, scope: !702, atomGroup: 108, atomRank: 1)
!824 = !DILocation(line: 216, column: 7, scope: !702, atomGroup: 110, atomRank: 1)
!825 = !DILocation(line: 213, column: 25, scope: !706)
!826 = !DILocation(line: 213, column: 51, scope: !706)
!827 = !DILocation(line: 213, column: 71, scope: !706)
!828 = !DILocation(line: 213, column: 75, scope: !706, atomGroup: 37, atomRank: 2)
!829 = !DILocation(line: 213, column: 83, scope: !706)
!830 = !DILocation(line: 213, column: 92, scope: !706, atomGroup: 38, atomRank: 1)
!831 = !DILocation(line: 213, column: 123, scope: !706)
!832 = !DILocation(line: 213, column: 113, scope: !706)
!833 = !DILocation(line: 213, column: 133, scope: !706, atomGroup: 39, atomRank: 3)
!834 = !DILocation(line: 213, column: 113, scope: !706, atomGroup: 39, atomRank: 2)
!835 = !DILocation(line: 213, column: 96, scope: !706)
!836 = !DILocation(line: 213, column: 112, scope: !706, atomGroup: 39, atomRank: 1)
!837 = !DILocation(line: 214, column: 11, scope: !838)
!838 = distinct !DILexicalBlock(scope: !706, file: !84, line: 214, column: 11)
!839 = !DILocation(line: 214, column: 11, scope: !838, atomGroup: 40, atomRank: 2)
!840 = !DILocation(line: 214, column: 11, scope: !838, atomGroup: 40, atomRank: 1)
!841 = !DILocation(line: 214, column: 55, scope: !842, atomGroup: 41, atomRank: 2)
!842 = distinct !DILexicalBlock(scope: !838, file: !84, line: 214, column: 38)
!843 = !DILocation(line: 214, column: 39, scope: !842)
!844 = !DILocation(line: 214, column: 49, scope: !842, atomGroup: 41, atomRank: 1)
!845 = !DILocation(line: 214, column: 77, scope: !842, atomGroup: 42, atomRank: 2)
!846 = !DILocation(line: 214, column: 61, scope: !842)
!847 = !DILocation(line: 214, column: 71, scope: !842, atomGroup: 42, atomRank: 1)
!848 = !DILocation(line: 214, column: 103, scope: !849, atomGroup: 105, atomRank: 1)
!849 = distinct !DILexicalBlock(scope: !842, file: !84, line: 214, column: 83)
!850 = !DILocation(line: 214, column: 83, scope: !842, atomGroup: 106, atomRank: 1)
!851 = !DILocation(line: 214, column: 148, scope: !852, atomGroup: 46, atomRank: 2)
!852 = distinct !DILexicalBlock(scope: !849, file: !84, line: 214, column: 113)
!853 = !DILocation(line: 214, column: 131, scope: !852, atomGroup: 46, atomRank: 1)
!854 = !DILocation(line: 214, column: 190, scope: !852, atomGroup: 47, atomRank: 2)
!855 = !DILocation(line: 214, column: 173, scope: !852, atomGroup: 47, atomRank: 1)
!856 = !DILocation(line: 214, column: 103, scope: !849, atomGroup: 44, atomRank: 1)
!857 = !DILocation(line: 214, column: 83, scope: !842, atomGroup: 45, atomRank: 1)
!858 = distinct !{!858, !859, !860}
!859 = !DILocation(line: 214, column: 83, scope: !842)
!860 = !DILocation(line: 214, column: 198, scope: !842)
!861 = !DILocation(line: 214, column: 148, scope: !852, atomGroup: 131, atomRank: 2)
!862 = !DILocation(line: 214, column: 114, scope: !852)
!863 = !DILocation(line: 214, column: 131, scope: !852, atomGroup: 131, atomRank: 1)
!864 = !DILocation(line: 214, column: 190, scope: !852, atomGroup: 132, atomRank: 2)
!865 = !DILocation(line: 214, column: 158, scope: !852)
!866 = !DILocation(line: 214, column: 173, scope: !852, atomGroup: 132, atomRank: 1)
!867 = !DILocation(line: 214, column: 103, scope: !849, atomGroup: 134, atomRank: 1)
!868 = !DILocation(line: 214, column: 83, scope: !842, atomGroup: 135, atomRank: 1)
!869 = !DILocation(line: 214, column: 148, scope: !852, atomGroup: 136, atomRank: 2)
!870 = !DILocation(line: 214, column: 131, scope: !852, atomGroup: 136, atomRank: 1)
!871 = !DILocation(line: 214, column: 190, scope: !852, atomGroup: 137, atomRank: 2)
!872 = !DILocation(line: 214, column: 173, scope: !852, atomGroup: 137, atomRank: 1)
!873 = !DILocation(line: 214, column: 103, scope: !849, atomGroup: 139, atomRank: 1)
!874 = !DILocation(line: 214, column: 83, scope: !842, atomGroup: 140, atomRank: 1)
!875 = !DILocation(line: 214, column: 148, scope: !852, atomGroup: 141, atomRank: 2)
!876 = !DILocation(line: 214, column: 131, scope: !852, atomGroup: 141, atomRank: 1)
!877 = !DILocation(line: 214, column: 190, scope: !852, atomGroup: 142, atomRank: 2)
!878 = !DILocation(line: 214, column: 173, scope: !852, atomGroup: 142, atomRank: 1)
!879 = !DILocation(line: 214, column: 103, scope: !849, atomGroup: 144, atomRank: 1)
!880 = !DILocation(line: 214, column: 83, scope: !842, atomGroup: 145, atomRank: 1)
!881 = !DILocation(line: 214, column: 148, scope: !852, atomGroup: 146, atomRank: 2)
!882 = !DILocation(line: 214, column: 131, scope: !852, atomGroup: 146, atomRank: 1)
!883 = !DILocation(line: 214, column: 190, scope: !852, atomGroup: 147, atomRank: 2)
!884 = !DILocation(line: 214, column: 173, scope: !852, atomGroup: 147, atomRank: 1)
!885 = !DILocation(line: 214, column: 83, scope: !842, atomGroup: 150, atomRank: 1)
!886 = !DILocation(line: 215, column: 7, scope: !707)
!887 = !DILocation(line: 213, column: 21, scope: !707, atomGroup: 50, atomRank: 2)
!888 = !DILocation(line: 213, column: 16, scope: !707, atomGroup: 35, atomRank: 1)
!889 = !DILocation(line: 213, column: 7, scope: !702, atomGroup: 36, atomRank: 1)
!890 = distinct !{!890, !891, !892}
!891 = !DILocation(line: 213, column: 7, scope: !702)
!892 = !DILocation(line: 215, column: 7, scope: !702)
!893 = !DILocation(line: 216, column: 42, scope: !894)
!894 = distinct !DILexicalBlock(scope: !895, file: !84, line: 216, column: 24)
!895 = distinct !DILexicalBlock(scope: !702, file: !84, line: 216, column: 7)
!896 = !DILocation(line: 216, column: 65, scope: !894, atomGroup: 55, atomRank: 3)
!897 = !DILocation(line: 216, column: 42, scope: !894, atomGroup: 55, atomRank: 2)
!898 = !DILocation(line: 216, column: 25, scope: !894)
!899 = !DILocation(line: 216, column: 41, scope: !894, atomGroup: 55, atomRank: 1)
!900 = !DILocation(line: 216, column: 87, scope: !894)
!901 = !DILocation(line: 216, column: 110, scope: !894)
!902 = !DILocation(line: 216, column: 87, scope: !894, atomGroup: 56, atomRank: 3)
!903 = !DILocation(line: 216, column: 87, scope: !894, atomGroup: 56, atomRank: 2)
!904 = !DILocation(line: 216, column: 71, scope: !894)
!905 = !DILocation(line: 216, column: 86, scope: !894, atomGroup: 56, atomRank: 1)
!906 = !DILocation(line: 216, column: 133, scope: !894)
!907 = !DILocation(line: 216, column: 133, scope: !894, atomGroup: 57, atomRank: 3)
!908 = !DILocation(line: 216, column: 133, scope: !894, atomGroup: 57, atomRank: 2)
!909 = !DILocation(line: 216, column: 117, scope: !894)
!910 = !DILocation(line: 216, column: 132, scope: !894, atomGroup: 57, atomRank: 1)
!911 = !DILocation(line: 216, column: 196, scope: !894)
!912 = !DILocation(line: 216, column: 196, scope: !894, atomGroup: 58, atomRank: 3)
!913 = !DILocation(line: 216, column: 173, scope: !894, atomGroup: 58, atomRank: 2)
!914 = !DILocation(line: 216, column: 163, scope: !894)
!915 = !DILocation(line: 216, column: 172, scope: !894, atomGroup: 58, atomRank: 1)
!916 = !DILocation(line: 216, column: 21, scope: !895, atomGroup: 59, atomRank: 2)
!917 = !DILocation(line: 216, column: 16, scope: !895, atomGroup: 53, atomRank: 1)
!918 = !DILocation(line: 216, column: 7, scope: !702, atomGroup: 54, atomRank: 1)
!919 = distinct !{!919, !920, !921}
!920 = !DILocation(line: 216, column: 7, scope: !702)
!921 = !DILocation(line: 216, column: 201, scope: !702)
!922 = !DILocation(line: 217, column: 21, scope: !696)
!923 = !DILocation(line: 217, column: 7, scope: !696)
!924 = !DILocation(line: 217, column: 33, scope: !696)
!925 = !DILocation(line: 218, column: 5, scope: !683)
!926 = !DILocation(line: 220, column: 5, scope: !683)
!927 = !DILocation(line: 221, column: 23, scope: !683)
!928 = !DILocation(line: 221, column: 5, scope: !683)
!929 = !DILocation(line: 237, column: 9, scope: !930)
!930 = distinct !DILexicalBlock(scope: !683, file: !84, line: 237, column: 9)
!931 = !DILocation(line: 237, column: 19, scope: !930)
!932 = !DILocation(line: 237, column: 25, scope: !930)
!933 = !DILocation(line: 237, column: 25, scope: !930, atomGroup: 64, atomRank: 2)
!934 = !DILocation(line: 237, column: 25, scope: !930, atomGroup: 64, atomRank: 1)
!935 = !DILocation(line: 223, column: 37, scope: !936)
!936 = distinct !DILexicalBlock(scope: !683, file: !84, line: 223, column: 8)
!937 = !DILocation(line: 223, column: 47, scope: !936)
!938 = !DILocation(line: 223, column: 36, scope: !936)
!939 = !DILocation(line: 223, column: 16, scope: !936)
!940 = !DILocation(line: 228, column: 37, scope: !941)
!941 = distinct !DILexicalBlock(scope: !683, file: !84, line: 228, column: 8)
!942 = !DILocation(line: 228, column: 36, scope: !941)
!943 = !DILocation(line: 228, column: 16, scope: !941)
!944 = !DILocation(line: 233, column: 37, scope: !945)
!945 = distinct !DILexicalBlock(scope: !683, file: !84, line: 233, column: 8)
!946 = !DILocation(line: 233, column: 36, scope: !945)
!947 = !DILocation(line: 233, column: 16, scope: !945)
!948 = !DILocation(line: 237, column: 25, scope: !930, atomGroup: 104, atomRank: 2)
!949 = !DILocation(line: 237, column: 25, scope: !930, atomGroup: 104, atomRank: 1)
!950 = !DILocation(line: 239, column: 41, scope: !951)
!951 = distinct !DILexicalBlock(scope: !952, file: !84, line: 239, column: 12)
!952 = distinct !DILexicalBlock(scope: !930, file: !84, line: 237, column: 36)
!953 = !DILocation(line: 239, column: 40, scope: !951)
!954 = !DILocation(line: 239, column: 20, scope: !951)
!955 = !DILocation(line: 244, column: 13, scope: !956, atomGroup: 66, atomRank: 1)
!956 = distinct !DILexicalBlock(scope: !952, file: !84, line: 244, column: 13)
!957 = !DILocation(line: 245, column: 34, scope: !956)
!958 = !DILocation(line: 245, column: 33, scope: !956)
!959 = !DILocation(line: 245, column: 13, scope: !956)
!960 = !DILocation(line: 250, column: 13, scope: !961, atomGroup: 67, atomRank: 1)
!961 = distinct !DILexicalBlock(scope: !952, file: !84, line: 250, column: 13)
!962 = !DILocation(line: 252, column: 28, scope: !961)
!963 = !DILocation(line: 252, column: 38, scope: !961)
!964 = !DILocation(line: 252, column: 44, scope: !961)
!965 = !DILocation(line: 252, column: 44, scope: !961, atomGroup: 68, atomRank: 2)
!966 = !DILocation(line: 252, column: 27, scope: !961, atomGroup: 68, atomRank: 1)
!967 = !DILocation(line: 252, column: 66, scope: !961)
!968 = !DILocation(line: 252, column: 27, scope: !961)
!969 = !DILocation(line: 252, column: 9, scope: !961)
!970 = !DILocation(line: 254, column: 14, scope: !971)
!971 = distinct !DILexicalBlock(scope: !952, file: !84, line: 254, column: 13)
!972 = !DILocation(line: 254, column: 14, scope: !971, atomGroup: 69, atomRank: 2)
!973 = !DILocation(line: 254, column: 39, scope: !971, atomGroup: 69, atomRank: 1)
!974 = !DILocation(line: 261, column: 13, scope: !975, atomGroup: 71, atomRank: 1)
!975 = distinct !DILexicalBlock(scope: !976, file: !84, line: 261, column: 13)
!976 = distinct !DILexicalBlock(scope: !930, file: !84, line: 259, column: 12)
!977 = !DILocation(line: 263, column: 44, scope: !975)
!978 = !DILocation(line: 263, column: 44, scope: !975, atomGroup: 72, atomRank: 2)
!979 = !DILocation(line: 263, column: 27, scope: !975, atomGroup: 72, atomRank: 1)
!980 = !DILocation(line: 263, column: 66, scope: !975)
!981 = !DILocation(line: 263, column: 27, scope: !975)
!982 = !DILocation(line: 263, column: 9, scope: !975)
!983 = !DILocation(line: 265, column: 14, scope: !984)
!984 = distinct !DILexicalBlock(scope: !976, file: !84, line: 265, column: 13)
!985 = !DILocation(line: 265, column: 14, scope: !984, atomGroup: 73, atomRank: 2)
!986 = !DILocation(line: 265, column: 39, scope: !984, atomGroup: 73, atomRank: 1)
!987 = !DILocation(line: 266, column: 34, scope: !984)
!988 = !DILocation(line: 266, column: 33, scope: !984)
!989 = !DILocation(line: 266, column: 13, scope: !984)
!990 = !DILocation(line: 271, column: 12, scope: !991, atomGroup: 75, atomRank: 1)
!991 = distinct !DILexicalBlock(scope: !976, file: !84, line: 271, column: 12)
!992 = !DILocation(line: 271, column: 41, scope: !991)
!993 = !DILocation(line: 271, column: 40, scope: !991)
!994 = !DILocation(line: 271, column: 20, scope: !991)
!995 = !DILocation(line: 276, column: 13, scope: !996, atomGroup: 76, atomRank: 1)
!996 = distinct !DILexicalBlock(scope: !976, file: !84, line: 276, column: 13)
!997 = !DILocation(line: 0, scope: !930)
!998 = !DILocation(line: 282, column: 5, scope: !683)
!999 = !DILocation(line: 283, column: 1, scope: !683, atomGroup: 77, atomRank: 1)
!1000 = !DISubprogram(name: "Port_TagTourActive", scope: !1001, file: !1001, line: 13, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1001 = !DIFile(filename: "port/include/tag_tournament_port.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!1002 = !DISubprogram(name: "Port_SeriesKind", scope: !1003, file: !1003, line: 7, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1003 = !DIFile(filename: "port/include/tournament_series.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!1004 = !DISubprogram(name: "Port_BigTournamentHostEnabled", scope: !84, file: !84, line: 180, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1005 = !DISubprogram(name: "Port_BigTournamentVoiceState", scope: !84, file: !84, line: 181, type: !1006, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1006 = !DISubroutineType(types: !1007)
!1007 = !{null, !13}
!1008 = !DISubprogram(name: "Voice_GetStat", scope: !84, file: !84, line: 183, type: !1009, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1009 = !DISubroutineType(types: !1010)
!1010 = !{!11, !11}
!1011 = !DISubprogram(name: "Port_WorldSceneDialogue", scope: !84, file: !84, line: 14, type: !1012, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{!13, !449}
!1014 = !DISubprogram(name: "Port_BigTournamentUsesCaption", scope: !84, file: !84, line: 182, type: !266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1015 = !DISubprogram(name: "Port_WorldSceneEnabled", scope: !84, file: !84, line: 15, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1016 = !DISubprogram(name: "Port_TagTourCpuMatch", scope: !84, file: !84, line: 6, type: !1012, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1017 = !DISubprogram(name: "Port_TagTourHudState", scope: !1001, file: !1001, line: 29, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1018 = !DISubprogram(name: "Port_TourPair", scope: !84, file: !84, line: 209, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{null, !13, !13}
!1021 = !DISubprogram(name: "Port_TagTourTeam", scope: !1001, file: !1001, line: 23, type: !1022, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DISubroutineType(types: !1023)
!1023 = !{!13, !13, !1024}
!1024 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !708, size: 64)
!1025 = !DISubprogram(name: "Grand_View", scope: !475, file: !475, line: 22, type: !1026, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1026 = !DISubroutineType(types: !1027)
!1027 = !{null, !1028}
!1028 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !501, size: 64)
!1029 = !DISubprogram(name: "TourBg_Draw", scope: !7, file: !7, line: 297, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1030 = !DISubprogram(name: "Bracket_SetupDraw", scope: !7, file: !7, line: 279, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1031 = !DISubprogram(name: "Port_TournamentDraw", scope: !84, file: !84, line: 12, type: !1032, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1032 = !DISubroutineType(types: !1033)
!1033 = !{null, !449, !1034}
!1034 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1035, size: 64)
!1035 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !86)
!1036 = !DISubprogram(name: "MsgWin_Draw", scope: !114, file: !114, line: 118, type: !1037, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1037 = !DISubroutineType(types: !1038)
!1038 = !{null, !11, !11, !11}
!1039 = !DISubprogram(name: "GetWin_Draw", scope: !7, file: !7, line: 39, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1040 = distinct !DISubprogram(name: "Bracket_Update", scope: !84, file: !84, line: 286, type: !226, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1041, keyInstructions: true)
!1041 = !{!1042, !1043, !1048}
!1042 = !DILocalVariable(name: "i", scope: !1040, file: !84, line: 287, type: !11)
!1043 = !DILocalVariable(name: "step", scope: !1044, file: !84, line: 294, type: !13)
!1044 = distinct !DILexicalBlock(scope: !1045, file: !84, line: 293, column: 72)
!1045 = distinct !DILexicalBlock(scope: !1046, file: !84, line: 292, column: 12)
!1046 = distinct !DILexicalBlock(scope: !1047, file: !84, line: 289, column: 29)
!1047 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 289, column: 5)
!1048 = !DILocalVariable(name: "frames", scope: !1049, file: !84, line: 349, type: !11)
!1049 = distinct !DILexicalBlock(scope: !1050, file: !84, line: 348, column: 47)
!1050 = distinct !DILexicalBlock(scope: !1051, file: !84, line: 348, column: 17)
!1051 = distinct !DILexicalBlock(scope: !1052, file: !84, line: 344, column: 43)
!1052 = distinct !DILexicalBlock(scope: !1053, file: !84, line: 344, column: 13)
!1053 = distinct !DILexicalBlock(scope: !1054, file: !84, line: 343, column: 33)
!1054 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 343, column: 9)
!1055 = !DILocation(line: 0, scope: !1040)
!1056 = !DILocation(line: 290, column: 24, scope: !1046)
!1057 = !DILocation(line: 290, column: 34, scope: !1046)
!1058 = !DILocation(line: 290, column: 23, scope: !1046)
!1059 = !DILocation(line: 290, column: 9, scope: !1046)
!1060 = !DILocation(line: 292, column: 19, scope: !1045)
!1061 = !DILocation(line: 292, column: 19, scope: !1045, atomGroup: 121, atomRank: 2)
!1062 = !DILocation(line: 292, column: 44, scope: !1045, atomGroup: 121, atomRank: 1)
!1063 = !DILocation(line: 292, column: 47, scope: !1045)
!1064 = !DILocation(line: 292, column: 47, scope: !1045, atomGroup: 122, atomRank: 2)
!1065 = !DILocation(line: 292, column: 65, scope: !1045, atomGroup: 122, atomRank: 1)
!1066 = !DILocation(line: 293, column: 13, scope: !1045)
!1067 = !DILocation(line: 293, column: 32, scope: !1045)
!1068 = !DILocation(line: 293, column: 40, scope: !1045, atomGroup: 123, atomRank: 1)
!1069 = !DILocation(line: 0, scope: !1044)
!1070 = !DILocation(line: 294, column: 48, scope: !1071)
!1071 = distinct !DILexicalBlock(scope: !1044, file: !84, line: 294, column: 13)
!1072 = !DILocation(line: 294, column: 87, scope: !1071)
!1073 = !DILocation(line: 294, column: 73, scope: !1071)
!1074 = !DILocation(line: 294, column: 38, scope: !1071)
!1075 = !DILocation(line: 294, column: 57, scope: !1071)
!1076 = !DILocation(line: 294, column: 62, scope: !1071)
!1077 = !DILocation(line: 294, column: 36, scope: !1071)
!1078 = !DILocation(line: 294, column: 13, scope: !1044, atomGroup: 125, atomRank: 1)
!1079 = !DILocation(line: 294, column: 13, scope: !1044, atomGroup: 126, atomRank: 1)
!1080 = !DILocation(line: 294, column: 34, scope: !1071, atomGroup: 127, atomRank: 1)
!1081 = !DILocation(line: 298, column: 9, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 298, column: 9)
!1083 = !DILocation(line: 298, column: 19, scope: !1082)
!1084 = !DILocation(line: 298, column: 25, scope: !1082)
!1085 = !DILocation(line: 298, column: 25, scope: !1082, atomGroup: 16, atomRank: 2)
!1086 = !DILocation(line: 298, column: 25, scope: !1082, atomGroup: 16, atomRank: 1)
!1087 = !DILocation(line: 299, column: 13, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1089, file: !84, line: 299, column: 13)
!1089 = distinct !DILexicalBlock(scope: !1082, file: !84, line: 298, column: 36)
!1090 = !DILocation(line: 299, column: 33, scope: !1088, atomGroup: 17, atomRank: 2)
!1091 = !DILocation(line: 299, column: 33, scope: !1088, atomGroup: 17, atomRank: 1)
!1092 = !DILocation(line: 300, column: 55, scope: !1093)
!1093 = distinct !DILexicalBlock(scope: !1088, file: !84, line: 299, column: 39)
!1094 = !DILocation(line: 300, column: 67, scope: !1093)
!1095 = !DILocation(line: 300, column: 67, scope: !1093, atomGroup: 18, atomRank: 2)
!1096 = !DILocation(line: 300, column: 13, scope: !1093, atomGroup: 18, atomRank: 1)
!1097 = !DILocation(line: 0, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !1093, file: !84, line: 300, column: 73)
!1099 = !DILocation(line: 315, column: 13, scope: !1093)
!1100 = !DILocation(line: 315, column: 23, scope: !1093)
!1101 = !DILocation(line: 315, column: 29, scope: !1093)
!1102 = !DILocation(line: 315, column: 29, scope: !1093, atomGroup: 23, atomRank: 2)
!1103 = !DILocation(line: 315, column: 29, scope: !1093, atomGroup: 23, atomRank: 1)
!1104 = !DILocation(line: 316, column: 9, scope: !1093)
!1105 = !DILocation(line: 318, column: 9, scope: !1106)
!1106 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 318, column: 9)
!1107 = !DILocation(line: 318, column: 19, scope: !1106)
!1108 = !DILocation(line: 318, column: 25, scope: !1106)
!1109 = !DILocation(line: 318, column: 25, scope: !1106, atomGroup: 24, atomRank: 2)
!1110 = !DILocation(line: 318, column: 25, scope: !1106, atomGroup: 24, atomRank: 1)
!1111 = !DILocation(line: 319, column: 39, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1106, file: !84, line: 318, column: 34)
!1113 = !DILocation(line: 319, column: 29, scope: !1112)
!1114 = !DILocation(line: 319, column: 19, scope: !1112)
!1115 = !DILocation(line: 319, column: 26, scope: !1112)
!1116 = !DILocation(line: 319, column: 26, scope: !1112, atomGroup: 25, atomRank: 2)
!1117 = !DILocation(line: 319, column: 26, scope: !1112, atomGroup: 25, atomRank: 1)
!1118 = !DILocation(line: 320, column: 18, scope: !1119)
!1119 = distinct !DILexicalBlock(scope: !1112, file: !84, line: 320, column: 13)
!1120 = !DILocation(line: 320, column: 28, scope: !1119)
!1121 = !DILocation(line: 320, column: 13, scope: !1119)
!1122 = !DILocation(line: 320, column: 35, scope: !1119, atomGroup: 26, atomRank: 2)
!1123 = !DILocation(line: 320, column: 35, scope: !1119, atomGroup: 26, atomRank: 1)
!1124 = !DILocation(line: 321, column: 30, scope: !1125, atomGroup: 27, atomRank: 1)
!1125 = distinct !DILexicalBlock(scope: !1119, file: !84, line: 320, column: 45)
!1126 = !DILocation(line: 322, column: 13, scope: !1125)
!1127 = !DILocation(line: 322, column: 23, scope: !1125)
!1128 = !DILocation(line: 322, column: 29, scope: !1125)
!1129 = !DILocation(line: 322, column: 29, scope: !1125, atomGroup: 28, atomRank: 2)
!1130 = !DILocation(line: 322, column: 29, scope: !1125, atomGroup: 28, atomRank: 1)
!1131 = !DILocation(line: 323, column: 9, scope: !1125)
!1132 = !DILocation(line: 325, column: 8, scope: !1133)
!1133 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 325, column: 8)
!1134 = !DILocation(line: 325, column: 8, scope: !1133, atomGroup: 29, atomRank: 2)
!1135 = !DILocation(line: 325, column: 8, scope: !1133, atomGroup: 29, atomRank: 1)
!1136 = !DILocation(line: 326, column: 22, scope: !1137)
!1137 = distinct !DILexicalBlock(scope: !1138, file: !84, line: 326, column: 12)
!1138 = distinct !DILexicalBlock(scope: !1133, file: !84, line: 325, column: 22)
!1139 = !DILocation(line: 326, column: 12, scope: !1137, atomGroup: 30, atomRank: 2)
!1140 = !DILocation(line: 326, column: 30, scope: !1137, atomGroup: 30, atomRank: 1)
!1141 = !DILocation(line: 326, column: 44, scope: !1137)
!1142 = !DILocation(line: 326, column: 34, scope: !1137, atomGroup: 31, atomRank: 2)
!1143 = !DILocation(line: 326, column: 48, scope: !1137, atomGroup: 31, atomRank: 1)
!1144 = !DILocation(line: 326, column: 63, scope: !1137)
!1145 = !DILocation(line: 326, column: 68, scope: !1137)
!1146 = !DILocation(line: 326, column: 68, scope: !1137, atomGroup: 32, atomRank: 2)
!1147 = !DILocation(line: 326, column: 48, scope: !1137, atomGroup: 32, atomRank: 1)
!1148 = !DILocation(line: 326, column: 94, scope: !1137, atomGroup: 33, atomRank: 2)
!1149 = !DILocation(line: 326, column: 94, scope: !1137, atomGroup: 33, atomRank: 1)
!1150 = !DILocation(line: 326, column: 79, scope: !1137)
!1151 = !DILocation(line: 329, column: 19, scope: !1152)
!1152 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 329, column: 9)
!1153 = !DILocation(line: 329, column: 25, scope: !1152)
!1154 = !DILocation(line: 329, column: 25, scope: !1152, atomGroup: 35, atomRank: 2)
!1155 = !DILocation(line: 329, column: 25, scope: !1152, atomGroup: 35, atomRank: 1)
!1156 = !DILocation(line: 332, column: 27, scope: !1157)
!1157 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 332, column: 9)
!1158 = !DILocation(line: 332, column: 27, scope: !1157, atomGroup: 37, atomRank: 2)
!1159 = !DILocation(line: 332, column: 9, scope: !1157, atomGroup: 37, atomRank: 1)
!1160 = !DILocation(line: 333, column: 32, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1162, file: !84, line: 333, column: 13)
!1162 = distinct !DILexicalBlock(scope: !1157, file: !84, line: 332, column: 42)
!1163 = !DILocation(line: 333, column: 38, scope: !1161, atomGroup: 38, atomRank: 1)
!1164 = !DILocation(line: 335, column: 21, scope: !1165)
!1165 = distinct !DILexicalBlock(scope: !1166, file: !84, line: 335, column: 21)
!1166 = distinct !DILexicalBlock(scope: !1167, file: !84, line: 334, column: 47)
!1167 = distinct !DILexicalBlock(scope: !1168, file: !84, line: 334, column: 17)
!1168 = distinct !DILexicalBlock(scope: !1161, file: !84, line: 333, column: 43)
!1169 = !DILocation(line: 335, column: 32, scope: !1165)
!1170 = !DILocation(line: 335, column: 38, scope: !1165)
!1171 = !DILocation(line: 335, column: 38, scope: !1165, atomGroup: 40, atomRank: 2)
!1172 = !DILocation(line: 335, column: 38, scope: !1165, atomGroup: 40, atomRank: 1)
!1173 = !DILocation(line: 336, column: 38, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1165, file: !84, line: 335, column: 46)
!1175 = !DILocation(line: 336, column: 21, scope: !1174)
!1176 = !DILocation(line: 337, column: 17, scope: !1174)
!1177 = !DILocation(line: 338, column: 37, scope: !1178, atomGroup: 41, atomRank: 2)
!1178 = distinct !DILexicalBlock(scope: !1165, file: !84, line: 337, column: 24)
!1179 = !DILocation(line: 338, column: 37, scope: !1178, atomGroup: 41, atomRank: 1)
!1180 = !DILocation(line: 343, column: 9, scope: !1054)
!1181 = !DILocation(line: 343, column: 19, scope: !1054)
!1182 = !DILocation(line: 343, column: 25, scope: !1054)
!1183 = !DILocation(line: 343, column: 25, scope: !1054, atomGroup: 42, atomRank: 2)
!1184 = !DILocation(line: 343, column: 25, scope: !1054, atomGroup: 42, atomRank: 1)
!1185 = !DILocation(line: 344, column: 32, scope: !1052)
!1186 = !DILocation(line: 344, column: 38, scope: !1052)
!1187 = !DILocation(line: 344, column: 38, scope: !1052, atomGroup: 43, atomRank: 2)
!1188 = !DILocation(line: 344, column: 38, scope: !1052, atomGroup: 43, atomRank: 1)
!1189 = !DILocation(line: 345, column: 36, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1051, file: !84, line: 345, column: 17)
!1191 = !DILocation(line: 345, column: 39, scope: !1190)
!1192 = !DILocation(line: 345, column: 39, scope: !1190, atomGroup: 44, atomRank: 2)
!1193 = !DILocation(line: 345, column: 39, scope: !1190, atomGroup: 44, atomRank: 1)
!1194 = !DILocation(line: 346, column: 17, scope: !1195)
!1195 = distinct !DILexicalBlock(scope: !1190, file: !84, line: 345, column: 44)
!1196 = !DILocation(line: 348, column: 17, scope: !1050)
!1197 = !DILocation(line: 348, column: 36, scope: !1050)
!1198 = !DILocation(line: 347, column: 13, scope: !1195)
!1199 = !DILocation(line: 348, column: 42, scope: !1050)
!1200 = !DILocation(line: 348, column: 42, scope: !1050, atomGroup: 45, atomRank: 2)
!1201 = !DILocation(line: 348, column: 42, scope: !1050, atomGroup: 45, atomRank: 1)
!1202 = !DILocation(line: 351, column: 27, scope: !1049)
!1203 = !DILocation(line: 351, column: 33, scope: !1049)
!1204 = !DILocation(line: 351, column: 33, scope: !1049, atomGroup: 46, atomRank: 2)
!1205 = !DILocation(line: 351, column: 33, scope: !1049, atomGroup: 46, atomRank: 1)
!1206 = !DILocation(line: 352, column: 17, scope: !1049)
!1207 = !DILocation(line: 352, column: 27, scope: !1049)
!1208 = !DILocation(line: 352, column: 31, scope: !1049, atomGroup: 47, atomRank: 1)
!1209 = !DILocation(line: 353, column: 30, scope: !1049)
!1210 = !DILocation(line: 353, column: 29, scope: !1049)
!1211 = !DILocation(line: 353, column: 17, scope: !1049)
!1212 = !DILocation(line: 354, column: 29, scope: !1049)
!1213 = !DILocation(line: 354, column: 28, scope: !1049)
!1214 = !DILocation(line: 354, column: 17, scope: !1049)
!1215 = !DILocation(line: 355, column: 34, scope: !1049)
!1216 = !DILocation(line: 355, column: 33, scope: !1049)
!1217 = !DILocation(line: 355, column: 17, scope: !1049)
!1218 = !DILocation(line: 356, column: 17, scope: !1049)
!1219 = !DILocation(line: 357, column: 17, scope: !1049)
!1220 = !DILocation(line: 357, column: 27, scope: !1049)
!1221 = !DILocation(line: 357, column: 33, scope: !1049)
!1222 = !DILocation(line: 357, column: 33, scope: !1049, atomGroup: 48, atomRank: 2)
!1223 = !DILocation(line: 357, column: 33, scope: !1049, atomGroup: 48, atomRank: 1)
!1224 = !DILocation(line: 0, scope: !1049)
!1225 = !DILocation(line: 359, column: 55, scope: !1049)
!1226 = !DILocation(line: 359, column: 65, scope: !1049)
!1227 = !DILocation(line: 359, column: 50, scope: !1049)
!1228 = !DILocation(line: 359, column: 48, scope: !1049)
!1229 = !DILocation(line: 359, column: 73, scope: !1049, atomGroup: 50, atomRank: 2)
!1230 = !DILocation(line: 359, column: 27, scope: !1049)
!1231 = !DILocation(line: 359, column: 39, scope: !1049, atomGroup: 50, atomRank: 1)
!1232 = !DILocation(line: 363, column: 9, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1040, file: !84, line: 363, column: 9)
!1234 = !DILocation(line: 360, column: 13, scope: !1049)
!1235 = !DILocation(line: 363, column: 19, scope: !1233)
!1236 = !DILocation(line: 363, column: 25, scope: !1233)
!1237 = !DILocation(line: 363, column: 25, scope: !1233, atomGroup: 51, atomRank: 2)
!1238 = !DILocation(line: 363, column: 25, scope: !1233, atomGroup: 51, atomRank: 1)
!1239 = !DILocation(line: 364, column: 32, scope: !1240)
!1240 = distinct !DILexicalBlock(scope: !1241, file: !84, line: 364, column: 13)
!1241 = distinct !DILexicalBlock(scope: !1233, file: !84, line: 363, column: 33)
!1242 = !DILocation(line: 364, column: 38, scope: !1240)
!1243 = !DILocation(line: 364, column: 38, scope: !1240, atomGroup: 52, atomRank: 2)
!1244 = !DILocation(line: 364, column: 38, scope: !1240, atomGroup: 52, atomRank: 1)
!1245 = !DILocation(line: 365, column: 29, scope: !1246, atomGroup: 53, atomRank: 2)
!1246 = distinct !DILexicalBlock(scope: !1240, file: !84, line: 364, column: 43)
!1247 = !DILocation(line: 365, column: 29, scope: !1246, atomGroup: 53, atomRank: 1)
!1248 = !DILocation(line: 366, column: 13, scope: !1246)
!1249 = !DILocation(line: 366, column: 23, scope: !1246)
!1250 = !DILocation(line: 366, column: 29, scope: !1246)
!1251 = !DILocation(line: 366, column: 29, scope: !1246, atomGroup: 54, atomRank: 2)
!1252 = !DILocation(line: 366, column: 29, scope: !1246, atomGroup: 54, atomRank: 1)
!1253 = !DILocation(line: 367, column: 14, scope: !1246)
!1254 = !DILocation(line: 367, column: 24, scope: !1246)
!1255 = !DILocation(line: 367, column: 62, scope: !1246)
!1256 = !DILocation(line: 367, column: 32, scope: !1246)
!1257 = !DILocation(line: 367, column: 70, scope: !1246)
!1258 = !DILocation(line: 367, column: 84, scope: !1246)
!1259 = !DILocation(line: 367, column: 92, scope: !1246)
!1260 = !DILocation(line: 367, column: 31, scope: !1246)
!1261 = !DILocation(line: 367, column: 105, scope: !1246)
!1262 = !DILocation(line: 367, column: 105, scope: !1246, atomGroup: 55, atomRank: 3)
!1263 = !DILocation(line: 367, column: 105, scope: !1246, atomGroup: 55, atomRank: 1)
!1264 = !DILocation(line: 368, column: 14, scope: !1246)
!1265 = !DILocation(line: 368, column: 24, scope: !1246)
!1266 = !DILocation(line: 368, column: 62, scope: !1246)
!1267 = !DILocation(line: 368, column: 32, scope: !1246)
!1268 = !DILocation(line: 368, column: 70, scope: !1246)
!1269 = !DILocation(line: 368, column: 31, scope: !1246)
!1270 = !DILocation(line: 368, column: 85, scope: !1246)
!1271 = !DILocation(line: 368, column: 85, scope: !1246, atomGroup: 56, atomRank: 3)
!1272 = !DILocation(line: 368, column: 85, scope: !1246, atomGroup: 56, atomRank: 1)
!1273 = !DILocation(line: 369, column: 14, scope: !1246)
!1274 = !DILocation(line: 369, column: 24, scope: !1246)
!1275 = !DILocation(line: 369, column: 62, scope: !1246)
!1276 = !DILocation(line: 369, column: 32, scope: !1246)
!1277 = !DILocation(line: 369, column: 31, scope: !1246)
!1278 = !DILocation(line: 369, column: 85, scope: !1246)
!1279 = !DILocation(line: 369, column: 85, scope: !1246, atomGroup: 57, atomRank: 3)
!1280 = !DILocation(line: 369, column: 85, scope: !1246, atomGroup: 57, atomRank: 1)
!1281 = !DILocation(line: 370, column: 28, scope: !1246)
!1282 = !DILocation(line: 370, column: 27, scope: !1246)
!1283 = !DILocation(line: 370, column: 13, scope: !1246)
!1284 = !DILocation(line: 371, column: 102, scope: !1246)
!1285 = !DILocation(line: 371, column: 112, scope: !1246)
!1286 = !DILocation(line: 371, column: 132, scope: !1246)
!1287 = !DILocation(line: 371, column: 140, scope: !1246)
!1288 = !DILocation(line: 371, column: 140, scope: !1246, atomGroup: 58, atomRank: 3)
!1289 = !DILocation(line: 371, column: 101, scope: !1246, atomGroup: 58, atomRank: 2)
!1290 = !DILocation(line: 371, column: 70, scope: !1246)
!1291 = !DILocation(line: 371, column: 84, scope: !1246)
!1292 = !DILocation(line: 371, column: 31, scope: !1246)
!1293 = !DILocation(line: 371, column: 14, scope: !1246)
!1294 = !DILocation(line: 371, column: 95, scope: !1246)
!1295 = !DILocation(line: 371, column: 99, scope: !1246, atomGroup: 58, atomRank: 1)
!1296 = !DILocation(line: 372, column: 17, scope: !1297)
!1297 = distinct !DILexicalBlock(scope: !1246, file: !84, line: 372, column: 17)
!1298 = !DILocation(line: 372, column: 27, scope: !1297)
!1299 = !DILocation(line: 372, column: 33, scope: !1297)
!1300 = !DILocation(line: 372, column: 33, scope: !1297, atomGroup: 59, atomRank: 2)
!1301 = !DILocation(line: 372, column: 33, scope: !1297, atomGroup: 59, atomRank: 1)
!1302 = !DILocation(line: 373, column: 33, scope: !1303, atomGroup: 60, atomRank: 2)
!1303 = distinct !DILexicalBlock(scope: !1297, file: !84, line: 372, column: 43)
!1304 = !DILocation(line: 373, column: 33, scope: !1303, atomGroup: 60, atomRank: 1)
!1305 = !DILocation(line: 374, column: 17, scope: !1303)
!1306 = !DILocation(line: 374, column: 27, scope: !1303)
!1307 = !DILocation(line: 374, column: 33, scope: !1303)
!1308 = !DILocation(line: 374, column: 33, scope: !1303, atomGroup: 61, atomRank: 2)
!1309 = !DILocation(line: 374, column: 33, scope: !1303, atomGroup: 61, atomRank: 1)
!1310 = !DILocation(line: 375, column: 55, scope: !1311)
!1311 = distinct !DILexicalBlock(scope: !1303, file: !84, line: 375, column: 21)
!1312 = !DILocation(line: 375, column: 67, scope: !1311)
!1313 = !DILocation(line: 375, column: 73, scope: !1311, atomGroup: 62, atomRank: 2)
!1314 = !DILocation(line: 379, column: 21, scope: !1315)
!1315 = distinct !DILexicalBlock(scope: !1311, file: !84, line: 378, column: 24)
!1316 = !DILocation(line: 375, column: 78, scope: !1311, atomGroup: 62, atomRank: 1)
!1317 = !DILocation(line: 375, column: 93, scope: !1311)
!1318 = !DILocation(line: 375, column: 113, scope: !1311)
!1319 = !DILocation(line: 375, column: 83, scope: !1311)
!1320 = !DILocation(line: 375, column: 121, scope: !1311)
!1321 = !DILocation(line: 375, column: 127, scope: !1311)
!1322 = !DILocation(line: 375, column: 127, scope: !1311, atomGroup: 63, atomRank: 2)
!1323 = !DILocation(line: 375, column: 78, scope: !1311, atomGroup: 63, atomRank: 1)
!1324 = !DILocation(line: 376, column: 31, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1311, file: !84, line: 375, column: 136)
!1326 = !DILocation(line: 376, column: 37, scope: !1325)
!1327 = !DILocation(line: 376, column: 37, scope: !1325, atomGroup: 64, atomRank: 2)
!1328 = !DILocation(line: 376, column: 37, scope: !1325, atomGroup: 64, atomRank: 1)
!1329 = !DILocation(line: 377, column: 21, scope: !1325)
!1330 = !DILocation(line: 377, column: 31, scope: !1325)
!1331 = !DILocation(line: 377, column: 35, scope: !1325, atomGroup: 65, atomRank: 1)
!1332 = !DILocation(line: 378, column: 17, scope: !1325)
!1333 = !DILocation(line: 379, column: 31, scope: !1315)
!1334 = !DILocation(line: 379, column: 35, scope: !1315, atomGroup: 66, atomRank: 1)
!1335 = !DILocation(line: 382, column: 32, scope: !1336)
!1336 = distinct !DILexicalBlock(scope: !1337, file: !84, line: 382, column: 21)
!1337 = distinct !DILexicalBlock(scope: !1297, file: !84, line: 381, column: 20)
!1338 = !DILocation(line: 382, column: 52, scope: !1336)
!1339 = !DILocation(line: 382, column: 22, scope: !1336)
!1340 = !DILocation(line: 382, column: 60, scope: !1336)
!1341 = !DILocation(line: 382, column: 21, scope: !1336)
!1342 = !DILocation(line: 382, column: 66, scope: !1336)
!1343 = !DILocation(line: 382, column: 66, scope: !1336, atomGroup: 67, atomRank: 2)
!1344 = !DILocation(line: 382, column: 66, scope: !1336, atomGroup: 67, atomRank: 1)
!1345 = !DILocation(line: 383, column: 36, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !1347, file: !84, line: 383, column: 25)
!1347 = distinct !DILexicalBlock(scope: !1336, file: !84, line: 382, column: 74)
!1348 = !DILocation(line: 383, column: 82, scope: !1346)
!1349 = !DILocation(line: 383, column: 96, scope: !1346)
!1350 = !DILocation(line: 383, column: 43, scope: !1346)
!1351 = !DILocation(line: 383, column: 26, scope: !1346)
!1352 = !DILocation(line: 383, column: 107, scope: !1346)
!1353 = !DILocation(line: 383, column: 113, scope: !1346)
!1354 = !DILocation(line: 383, column: 113, scope: !1346, atomGroup: 68, atomRank: 2)
!1355 = !DILocation(line: 383, column: 113, scope: !1346, atomGroup: 68, atomRank: 1)
!1356 = !DILocation(line: 384, column: 41, scope: !1357, atomGroup: 69, atomRank: 2)
!1357 = distinct !DILexicalBlock(scope: !1346, file: !84, line: 383, column: 118)
!1358 = !DILocation(line: 384, column: 41, scope: !1357, atomGroup: 69, atomRank: 1)
!1359 = !DILocation(line: 385, column: 63, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !1357, file: !84, line: 385, column: 29)
!1361 = !DILocation(line: 385, column: 75, scope: !1360)
!1362 = !DILocation(line: 385, column: 81, scope: !1360, atomGroup: 70, atomRank: 2)
!1363 = !DILocation(line: 385, column: 86, scope: !1360, atomGroup: 70, atomRank: 1)
!1364 = !DILocation(line: 385, column: 90, scope: !1360)
!1365 = !DILocation(line: 385, column: 90, scope: !1360, atomGroup: 71, atomRank: 2)
!1366 = !DILocation(line: 385, column: 111, scope: !1360, atomGroup: 71, atomRank: 1)
!1367 = !DILocation(line: 385, column: 114, scope: !1360)
!1368 = !DILocation(line: 385, column: 135, scope: !1360, atomGroup: 72, atomRank: 2)
!1369 = !DILocation(line: 385, column: 86, scope: !1360, atomGroup: 72, atomRank: 1)
!1370 = !DILocation(line: 0, scope: !1360)
!1371 = !DILocation(line: 390, column: 25, scope: !1357)
!1372 = !DILocation(line: 390, column: 35, scope: !1357)
!1373 = !DILocation(line: 390, column: 41, scope: !1357)
!1374 = !DILocation(line: 390, column: 41, scope: !1357, atomGroup: 75, atomRank: 2)
!1375 = !DILocation(line: 390, column: 41, scope: !1357, atomGroup: 75, atomRank: 1)
!1376 = !DILocation(line: 391, column: 25, scope: !1357, atomGroup: 76, atomRank: 1)
!1377 = !DILocation(line: 393, column: 73, scope: !1378)
!1378 = distinct !DILexicalBlock(scope: !1336, file: !84, line: 393, column: 28)
!1379 = !DILocation(line: 393, column: 73, scope: !1378, atomGroup: 77, atomRank: 2)
!1380 = !DILocation(line: 393, column: 73, scope: !1378, atomGroup: 77, atomRank: 1)
!1381 = !DILocation(line: 395, column: 73, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1378, file: !84, line: 395, column: 28)
!1383 = !DILocation(line: 395, column: 73, scope: !1382, atomGroup: 79, atomRank: 2)
!1384 = !DILocation(line: 395, column: 73, scope: !1382, atomGroup: 79, atomRank: 1)
!1385 = !DILocation(line: 0, scope: !1378)
!1386 = !DILocation(line: 398, column: 35, scope: !1337)
!1387 = !DILocation(line: 398, column: 17, scope: !1337)
!1388 = !DILocation(line: 402, column: 1, scope: !1040, atomGroup: 81, atomRank: 1)
!1389 = !DISubprogram(name: "Flash_Advance", scope: !114, file: !114, line: 101, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1390 = !DISubprogram(name: "StreamSe_GetStat", scope: !7, file: !7, line: 35, type: !1009, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = !DISubprogram(name: "Bracket_StartWin", scope: !7, file: !7, line: 264, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1392 = !DISubprogram(name: "Snd_PlaySe", scope: !114, file: !114, line: 130, type: !1393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1393 = !DISubroutineType(types: !1394)
!1394 = !{!11, !100, !11}
!1395 = !DISubprogram(name: "Flash_Reset", scope: !7, file: !7, line: 46, type: !1396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{null, !681, !11}
!1398 = !DISubprogram(name: "Flash_Play", scope: !114, file: !114, line: 103, type: !1396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1399 = !DISubprogram(name: "Flash_GotoLabel", scope: !114, file: !114, line: 104, type: !1400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1400 = !DISubroutineType(types: !1401)
!1401 = !{null, !681, !1402, !11}
!1402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 64)
!1403 = !DISubprogram(name: "MsgWin_Close", scope: !114, file: !114, line: 120, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1404 = !DISubprogram(name: "Flash_SetFlag", scope: !7, file: !7, line: 48, type: !1405, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1405 = !DISubroutineType(types: !1406)
!1406 = !{null, !681, !100, !24}
!1407 = !DISubprogram(name: "Port_TagTourConfig", scope: !1001, file: !1001, line: 14, type: !266, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1408 = !DISubprogram(name: "Bracket_NextMatch", scope: !7, file: !7, line: 261, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1409 = distinct !DISubprogram(name: "Bracket_Input", scope: !84, file: !84, line: 409, type: !1410, scopeLine: 409, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1412, keyInstructions: true)
!1410 = !DISubroutineType(types: !1411)
!1411 = !{null, !466}
!1412 = !{!1413}
!1413 = !DILocalVariable(name: "result", arg: 1, scope: !1409, file: !84, line: 409, type: !466)
!1414 = !DILocation(line: 0, scope: !1409)
!1415 = !DILocation(line: 411, column: 8, scope: !1416)
!1416 = distinct !DILexicalBlock(scope: !1409, file: !84, line: 411, column: 8)
!1417 = !DILocation(line: 411, column: 8, scope: !1416, atomGroup: 1, atomRank: 2)
!1418 = !DILocation(line: 411, column: 8, scope: !1416, atomGroup: 1, atomRank: 1)
!1419 = !DILocation(line: 412, column: 13, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1421, file: !84, line: 412, column: 12)
!1421 = distinct !DILexicalBlock(scope: !1416, file: !84, line: 411, column: 22)
!1422 = !DILocation(line: 412, column: 23, scope: !1420)
!1423 = !DILocation(line: 412, column: 13, scope: !1420, atomGroup: 2, atomRank: 2)
!1424 = !DILocation(line: 412, column: 27, scope: !1420, atomGroup: 2, atomRank: 1)
!1425 = !DILocation(line: 412, column: 41, scope: !1420)
!1426 = !DILocation(line: 412, column: 46, scope: !1420)
!1427 = !DILocation(line: 412, column: 46, scope: !1420, atomGroup: 3, atomRank: 2)
!1428 = !DILocation(line: 412, column: 27, scope: !1420, atomGroup: 3, atomRank: 1)
!1429 = !DILocation(line: 413, column: 24, scope: !1430)
!1430 = distinct !DILexicalBlock(scope: !1431, file: !84, line: 413, column: 16)
!1431 = distinct !DILexicalBlock(scope: !1420, file: !84, line: 412, column: 50)
!1432 = !DILocation(line: 413, column: 35, scope: !1430)
!1433 = !DILocation(line: 413, column: 35, scope: !1430, atomGroup: 4, atomRank: 2)
!1434 = !DILocation(line: 413, column: 35, scope: !1430, atomGroup: 4, atomRank: 1)
!1435 = !DILocation(line: 36, column: 21, scope: !225, inlinedAt: !1436, atomGroup: 1, atomRank: 2)
!1436 = distinct !DILocation(line: 413, column: 43, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1430, file: !84, line: 413, column: 42)
!1438 = !DILocation(line: 36, column: 21, scope: !225, inlinedAt: !1436, atomGroup: 1, atomRank: 1)
!1439 = !DILocation(line: 37, column: 5, scope: !225, inlinedAt: !1436)
!1440 = !DILocation(line: 37, column: 15, scope: !225, inlinedAt: !1436)
!1441 = !DILocation(line: 37, column: 21, scope: !225, inlinedAt: !1436)
!1442 = !DILocation(line: 37, column: 21, scope: !225, inlinedAt: !1436, atomGroup: 2, atomRank: 2)
!1443 = !DILocation(line: 37, column: 21, scope: !225, inlinedAt: !1436, atomGroup: 2, atomRank: 1)
!1444 = !DILocation(line: 38, column: 5, scope: !225, inlinedAt: !1436)
!1445 = !DILocation(line: 38, column: 15, scope: !225, inlinedAt: !1436)
!1446 = !DILocation(line: 38, column: 21, scope: !225, inlinedAt: !1436, atomGroup: 3, atomRank: 1)
!1447 = !DILocation(line: 39, column: 5, scope: !225, inlinedAt: !1436)
!1448 = !DILocation(line: 39, column: 15, scope: !225, inlinedAt: !1436)
!1449 = !DILocation(line: 39, column: 22, scope: !225, inlinedAt: !1436, atomGroup: 4, atomRank: 1)
!1450 = !DILocation(line: 413, column: 64, scope: !1437, atomGroup: 5, atomRank: 1)
!1451 = !DILocation(line: 414, column: 35, scope: !1452)
!1452 = distinct !DILexicalBlock(scope: !1431, file: !84, line: 414, column: 16)
!1453 = !DILocation(line: 414, column: 35, scope: !1452, atomGroup: 6, atomRank: 2)
!1454 = !DILocation(line: 414, column: 35, scope: !1452, atomGroup: 6, atomRank: 1)
!1455 = !DILocation(line: 415, column: 32, scope: !1456, atomGroup: 7, atomRank: 2)
!1456 = distinct !DILexicalBlock(scope: !1452, file: !84, line: 414, column: 42)
!1457 = !DILocation(line: 415, column: 32, scope: !1456, atomGroup: 7, atomRank: 1)
!1458 = !DILocation(line: 415, column: 37, scope: !1456)
!1459 = !DILocation(line: 415, column: 47, scope: !1456)
!1460 = !DILocation(line: 415, column: 50, scope: !1456, atomGroup: 8, atomRank: 1)
!1461 = !DILocation(line: 415, column: 53, scope: !1456)
!1462 = !DILocation(line: 416, column: 13, scope: !1456)
!1463 = !DILocation(line: 422, column: 8, scope: !1464)
!1464 = distinct !DILexicalBlock(scope: !1409, file: !84, line: 422, column: 8)
!1465 = !DILocation(line: 422, column: 8, scope: !1464, atomGroup: 10, atomRank: 2)
!1466 = !DILocation(line: 422, column: 28, scope: !1464, atomGroup: 10, atomRank: 1)
!1467 = !DILocation(line: 422, column: 39, scope: !1464)
!1468 = !DILocation(line: 422, column: 46, scope: !1464)
!1469 = !DILocation(line: 422, column: 46, scope: !1464, atomGroup: 11, atomRank: 2)
!1470 = !DILocation(line: 422, column: 28, scope: !1464, atomGroup: 11, atomRank: 1)
!1471 = !DILocation(line: 422, column: 81, scope: !1464, atomGroup: 12, atomRank: 1)
!1472 = !DILocation(line: 422, column: 59, scope: !1464)
!1473 = !DILocation(line: 424, column: 9, scope: !1474)
!1474 = distinct !DILexicalBlock(scope: !1409, file: !84, line: 424, column: 9)
!1475 = !DILocation(line: 424, column: 19, scope: !1474)
!1476 = !DILocation(line: 424, column: 25, scope: !1474)
!1477 = !DILocation(line: 424, column: 25, scope: !1474, atomGroup: 13, atomRank: 2)
!1478 = !DILocation(line: 424, column: 25, scope: !1474, atomGroup: 13, atomRank: 1)
!1479 = !DILocation(line: 426, column: 12, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1481, file: !84, line: 426, column: 12)
!1481 = distinct !DILexicalBlock(scope: !1474, file: !84, line: 424, column: 30)
!1482 = !DILocation(line: 426, column: 12, scope: !1480, atomGroup: 14, atomRank: 2)
!1483 = !DILocation(line: 426, column: 32, scope: !1480, atomGroup: 14, atomRank: 1)
!1484 = !DILocation(line: 426, column: 43, scope: !1480)
!1485 = !DILocation(line: 426, column: 54, scope: !1480)
!1486 = !DILocation(line: 426, column: 54, scope: !1480, atomGroup: 15, atomRank: 2)
!1487 = !DILocation(line: 426, column: 32, scope: !1480, atomGroup: 15, atomRank: 1)
!1488 = !DILocation(line: 427, column: 13, scope: !1489)
!1489 = distinct !DILexicalBlock(scope: !1480, file: !84, line: 426, column: 62)
!1490 = !DILocation(line: 427, column: 23, scope: !1489)
!1491 = !DILocation(line: 427, column: 28, scope: !1489)
!1492 = !DILocation(line: 427, column: 28, scope: !1489, atomGroup: 16, atomRank: 2)
!1493 = !DILocation(line: 427, column: 28, scope: !1489, atomGroup: 16, atomRank: 1)
!1494 = !DILocation(line: 427, column: 37, scope: !1489)
!1495 = !DILocation(line: 427, column: 47, scope: !1489)
!1496 = !DILocation(line: 427, column: 52, scope: !1489)
!1497 = !DILocation(line: 427, column: 52, scope: !1489, atomGroup: 17, atomRank: 2)
!1498 = !DILocation(line: 427, column: 52, scope: !1489, atomGroup: 17, atomRank: 1)
!1499 = !DILocation(line: 427, column: 57, scope: !1489)
!1500 = !DILocation(line: 427, column: 67, scope: !1489)
!1501 = !DILocation(line: 427, column: 73, scope: !1489, atomGroup: 18, atomRank: 1)
!1502 = !DILocation(line: 427, column: 76, scope: !1489)
!1503 = !DILocation(line: 427, column: 86, scope: !1489)
!1504 = !DILocation(line: 427, column: 91, scope: !1489, atomGroup: 19, atomRank: 1)
!1505 = !DILocation(line: 427, column: 96, scope: !1489, atomGroup: 20, atomRank: 1)
!1506 = !DILocation(line: 429, column: 12, scope: !1507)
!1507 = distinct !DILexicalBlock(scope: !1481, file: !84, line: 429, column: 12)
!1508 = !DILocation(line: 429, column: 12, scope: !1507, atomGroup: 21, atomRank: 2)
!1509 = !DILocation(line: 429, column: 32, scope: !1507, atomGroup: 21, atomRank: 1)
!1510 = !DILocation(line: 429, column: 55, scope: !1507)
!1511 = !DILocation(line: 429, column: 34, scope: !1507)
!1512 = !DILocation(line: 429, column: 34, scope: !1507, atomGroup: 22, atomRank: 2)
!1513 = !DILocation(line: 429, column: 64, scope: !1507, atomGroup: 22, atomRank: 1)
!1514 = !DILocation(line: 429, column: 75, scope: !1507)
!1515 = !DILocation(line: 429, column: 86, scope: !1507)
!1516 = !DILocation(line: 429, column: 86, scope: !1507, atomGroup: 23, atomRank: 2)
!1517 = !DILocation(line: 429, column: 64, scope: !1507, atomGroup: 23, atomRank: 1)
!1518 = !DILocation(line: 430, column: 13, scope: !1519)
!1519 = distinct !DILexicalBlock(scope: !1507, file: !84, line: 429, column: 94)
!1520 = !DILocation(line: 430, column: 23, scope: !1519)
!1521 = !DILocation(line: 430, column: 28, scope: !1519)
!1522 = !DILocation(line: 430, column: 28, scope: !1519, atomGroup: 24, atomRank: 2)
!1523 = !DILocation(line: 430, column: 28, scope: !1519, atomGroup: 24, atomRank: 1)
!1524 = !DILocation(line: 430, column: 50, scope: !1519)
!1525 = !DILocation(line: 430, column: 33, scope: !1519)
!1526 = !DILocation(line: 430, column: 60, scope: !1519)
!1527 = !DILocation(line: 430, column: 76, scope: !1519, atomGroup: 25, atomRank: 1)
!1528 = !DILocation(line: 433, column: 21, scope: !1529)
!1529 = distinct !DILexicalBlock(scope: !1481, file: !84, line: 433, column: 13)
!1530 = !DILocation(line: 433, column: 30, scope: !1529)
!1531 = !DILocation(line: 433, column: 30, scope: !1529, atomGroup: 26, atomRank: 2)
!1532 = !DILocation(line: 433, column: 30, scope: !1529, atomGroup: 26, atomRank: 1)
!1533 = !DILocation(line: 434, column: 17, scope: !1534)
!1534 = distinct !DILexicalBlock(scope: !1535, file: !84, line: 434, column: 17)
!1535 = distinct !DILexicalBlock(scope: !1529, file: !84, line: 433, column: 35)
!1536 = !DILocation(line: 434, column: 27, scope: !1534)
!1537 = !DILocation(line: 434, column: 34, scope: !1534, atomGroup: 27, atomRank: 2)
!1538 = !DILocation(line: 434, column: 34, scope: !1534, atomGroup: 27, atomRank: 1)
!1539 = !DILocation(line: 435, column: 34, scope: !1540, atomGroup: 28, atomRank: 2)
!1540 = distinct !DILexicalBlock(scope: !1534, file: !84, line: 434, column: 44)
!1541 = !DILocation(line: 435, column: 34, scope: !1540, atomGroup: 28, atomRank: 1)
!1542 = !DILocation(line: 436, column: 21, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1540, file: !84, line: 436, column: 21)
!1544 = !DILocation(line: 436, column: 31, scope: !1543)
!1545 = !DILocation(line: 436, column: 38, scope: !1543, atomGroup: 29, atomRank: 2)
!1546 = !DILocation(line: 436, column: 38, scope: !1543, atomGroup: 29, atomRank: 1)
!1547 = !DILocation(line: 437, column: 38, scope: !1548, atomGroup: 30, atomRank: 1)
!1548 = distinct !DILexicalBlock(scope: !1543, file: !84, line: 436, column: 48)
!1549 = !DILocation(line: 438, column: 17, scope: !1548)
!1550 = !DILocation(line: 440, column: 37, scope: !1551)
!1551 = distinct !DILexicalBlock(scope: !1529, file: !84, line: 440, column: 20)
!1552 = !DILocation(line: 440, column: 37, scope: !1551, atomGroup: 31, atomRank: 2)
!1553 = !DILocation(line: 440, column: 37, scope: !1551, atomGroup: 31, atomRank: 1)
!1554 = !DILocation(line: 441, column: 17, scope: !1555)
!1555 = distinct !DILexicalBlock(scope: !1556, file: !84, line: 441, column: 17)
!1556 = distinct !DILexicalBlock(scope: !1551, file: !84, line: 440, column: 42)
!1557 = !DILocation(line: 441, column: 27, scope: !1555)
!1558 = !DILocation(line: 441, column: 34, scope: !1555, atomGroup: 32, atomRank: 2)
!1559 = !DILocation(line: 441, column: 34, scope: !1555, atomGroup: 32, atomRank: 1)
!1560 = !DILocation(line: 442, column: 34, scope: !1561, atomGroup: 33, atomRank: 2)
!1561 = distinct !DILexicalBlock(scope: !1555, file: !84, line: 441, column: 54)
!1562 = !DILocation(line: 442, column: 34, scope: !1561, atomGroup: 33, atomRank: 1)
!1563 = !DILocation(line: 443, column: 21, scope: !1564)
!1564 = distinct !DILexicalBlock(scope: !1561, file: !84, line: 443, column: 21)
!1565 = !DILocation(line: 443, column: 31, scope: !1564)
!1566 = !DILocation(line: 443, column: 38, scope: !1564, atomGroup: 34, atomRank: 2)
!1567 = !DILocation(line: 443, column: 38, scope: !1564, atomGroup: 34, atomRank: 1)
!1568 = !DILocation(line: 444, column: 38, scope: !1569, atomGroup: 35, atomRank: 1)
!1569 = distinct !DILexicalBlock(scope: !1564, file: !84, line: 443, column: 58)
!1570 = !DILocation(line: 445, column: 17, scope: !1569)
!1571 = !DILocation(line: 447, column: 29, scope: !1572)
!1572 = distinct !DILexicalBlock(scope: !1551, file: !84, line: 447, column: 20)
!1573 = !DILocation(line: 447, column: 41, scope: !1572)
!1574 = !DILocation(line: 447, column: 41, scope: !1572, atomGroup: 36, atomRank: 2)
!1575 = !DILocation(line: 449, column: 20, scope: !1572, atomGroup: 36, atomRank: 1)
!1576 = !DILocation(line: 449, column: 23, scope: !1572)
!1577 = !DILocation(line: 449, column: 23, scope: !1572, atomGroup: 37, atomRank: 2)
!1578 = !DILocation(line: 449, column: 43, scope: !1572, atomGroup: 37, atomRank: 1)
!1579 = !DILocation(line: 453, column: 35, scope: !1580, atomGroup: 39, atomRank: 1)
!1580 = distinct !DILexicalBlock(scope: !1572, file: !84, line: 451, column: 11)
!1581 = !DILocation(line: 455, column: 29, scope: !1580)
!1582 = !DILocation(line: 455, column: 13, scope: !1580)
!1583 = !DILocation(line: 456, column: 13, scope: !1580)
!1584 = !DILocation(line: 456, column: 23, scope: !1580)
!1585 = !DILocation(line: 456, column: 29, scope: !1580)
!1586 = !DILocation(line: 456, column: 29, scope: !1580, atomGroup: 40, atomRank: 2)
!1587 = !DILocation(line: 456, column: 29, scope: !1580, atomGroup: 40, atomRank: 1)
!1588 = !DILocation(line: 457, column: 13, scope: !1580)
!1589 = !DILocation(line: 458, column: 9, scope: !1580)
!1590 = !DILocation(line: 460, column: 1, scope: !1409, atomGroup: 41, atomRank: 1)
!1591 = !DISubprogram(name: "Port_TagTourSkip", scope: !84, file: !84, line: 7, type: !661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1592 = !DISubprogram(name: "Bracket_StartVs", scope: !7, file: !7, line: 263, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1593 = distinct !DISubprogram(name: "Bracket_Run", scope: !84, file: !84, line: 466, type: !1594, scopeLine: 466, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1596, keyInstructions: true)
!1594 = !DISubroutineType(types: !1595)
!1595 = !{!11}
!1596 = !{!1597}
!1597 = !DILocalVariable(name: "result", scope: !1593, file: !84, line: 467, type: !11)
!1598 = !DILocation(line: 0, scope: !1593)
!1599 = !DILocation(line: 469, column: 5, scope: !1593)
!1600 = !DILocation(line: 471, column: 27, scope: !1593, atomGroup: 2, atomRank: 1)
!1601 = !DILocation(line: 471, column: 30, scope: !1593)
!1602 = !DILocation(line: 473, column: 5, scope: !1593)
!1603 = !DILocation(line: 473, column: 15, scope: !1593)
!1604 = !DILocation(line: 473, column: 22, scope: !1593, atomGroup: 3, atomRank: 1)
!1605 = !DILocation(line: 474, column: 5, scope: !1593)
!1606 = !DILocation(line: 475, column: 5, scope: !1593)
!1607 = !DILocation(line: 476, column: 9, scope: !1608)
!1608 = distinct !DILexicalBlock(scope: !1593, file: !84, line: 475, column: 15)
!1609 = !DILocation(line: 477, column: 30, scope: !1608)
!1610 = !DILocation(line: 477, column: 9, scope: !1608)
!1611 = !DILocation(line: 478, column: 9, scope: !1608)
!1612 = !DILocation(line: 479, column: 9, scope: !1608)
!1613 = !DILocation(line: 480, column: 9, scope: !1608)
!1614 = !DILocation(line: 481, column: 15, scope: !1615)
!1615 = distinct !DILexicalBlock(scope: !1608, file: !84, line: 481, column: 13)
!1616 = !DILocation(line: 481, column: 26, scope: !1615)
!1617 = !DILocation(line: 481, column: 32, scope: !1615)
!1618 = !DILocation(line: 481, column: 32, scope: !1615, atomGroup: 4, atomRank: 2)
!1619 = !DILocation(line: 481, column: 13, scope: !1615, atomGroup: 4, atomRank: 1)
!1620 = !DILocation(line: 482, column: 31, scope: !1621)
!1621 = distinct !DILexicalBlock(scope: !1615, file: !84, line: 481, column: 42)
!1622 = !DILocation(line: 482, column: 13, scope: !1621)
!1623 = !DILocation(line: 483, column: 13, scope: !1621)
!1624 = !DILocation(line: 484, column: 9, scope: !1621)
!1625 = !DILocation(line: 485, column: 9, scope: !1608)
!1626 = !DILocation(line: 486, column: 29, scope: !1608, atomGroup: 5, atomRank: 2)
!1627 = !DILocation(line: 486, column: 9, scope: !1608)
!1628 = !DILocation(line: 486, column: 19, scope: !1608)
!1629 = !DILocation(line: 486, column: 27, scope: !1608, atomGroup: 5, atomRank: 1)
!1630 = !DILocation(line: 487, column: 9, scope: !1608)
!1631 = !DILocation(line: 488, column: 9, scope: !1608)
!1632 = !DILocation(line: 489, column: 9, scope: !1608)
!1633 = !DILocation(line: 490, column: 9, scope: !1608)
!1634 = !DILocation(line: 491, column: 13, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1608, file: !84, line: 491, column: 13)
!1636 = !DILocation(line: 491, column: 24, scope: !1635)
!1637 = !DILocation(line: 491, column: 30, scope: !1635)
!1638 = !DILocation(line: 491, column: 30, scope: !1635, atomGroup: 6, atomRank: 2)
!1639 = !DILocation(line: 491, column: 30, scope: !1635, atomGroup: 6, atomRank: 1)
!1640 = !DILocation(line: 494, column: 13, scope: !1641)
!1641 = distinct !DILexicalBlock(scope: !1608, file: !84, line: 494, column: 13)
!1642 = !DILocation(line: 494, column: 13, scope: !1641, atomGroup: 8, atomRank: 2)
!1643 = !DILocation(line: 494, column: 13, scope: !1641, atomGroup: 8, atomRank: 1)
!1644 = !DILocation(line: 495, column: 19, scope: !1645)
!1645 = distinct !DILexicalBlock(scope: !1646, file: !84, line: 495, column: 17)
!1646 = distinct !DILexicalBlock(scope: !1641, file: !84, line: 494, column: 35)
!1647 = !DILocation(line: 495, column: 30, scope: !1645)
!1648 = !DILocation(line: 495, column: 36, scope: !1645)
!1649 = !DILocation(line: 495, column: 36, scope: !1645, atomGroup: 9, atomRank: 2)
!1650 = !DILocation(line: 0, scope: !1645)
!1651 = !DILocation(line: 495, column: 17, scope: !1645, atomGroup: 9, atomRank: 1)
!1652 = !DILocation(line: 496, column: 39, scope: !1653, atomGroup: 10, atomRank: 1)
!1653 = distinct !DILexicalBlock(scope: !1654, file: !84, line: 496, column: 21)
!1654 = distinct !DILexicalBlock(scope: !1645, file: !84, line: 495, column: 45)
!1655 = !DILocation(line: 497, column: 39, scope: !1656, atomGroup: 11, atomRank: 1)
!1656 = distinct !DILexicalBlock(scope: !1653, file: !84, line: 496, column: 45)
!1657 = !DILocation(line: 499, column: 17, scope: !1656)
!1658 = !DILocation(line: 500, column: 42, scope: !1659, atomGroup: 13, atomRank: 1)
!1659 = distinct !DILexicalBlock(scope: !1645, file: !84, line: 500, column: 24)
!1660 = !DILocation(line: 501, column: 35, scope: !1661, atomGroup: 14, atomRank: 1)
!1661 = distinct !DILexicalBlock(scope: !1659, file: !84, line: 500, column: 48)
!1662 = !DILocation(line: 502, column: 20, scope: !1663)
!1663 = distinct !DILexicalBlock(scope: !1661, file: !84, line: 502, column: 20)
!1664 = !DILocation(line: 502, column: 20, scope: !1663, atomGroup: 15, atomRank: 2)
!1665 = !DILocation(line: 502, column: 34, scope: !1663, atomGroup: 15, atomRank: 1)
!1666 = !DILocation(line: 502, column: 37, scope: !1663)
!1667 = !DILocation(line: 502, column: 37, scope: !1663, atomGroup: 16, atomRank: 2)
!1668 = !DILocation(line: 502, column: 34, scope: !1663, atomGroup: 16, atomRank: 1)
!1669 = !DILocation(line: 503, column: 21, scope: !1670)
!1670 = distinct !DILexicalBlock(scope: !1663, file: !84, line: 502, column: 56)
!1671 = !DILocation(line: 503, column: 31, scope: !1670)
!1672 = !DILocation(line: 503, column: 36, scope: !1670)
!1673 = !DILocation(line: 503, column: 36, scope: !1670, atomGroup: 17, atomRank: 2)
!1674 = !DILocation(line: 503, column: 36, scope: !1670, atomGroup: 17, atomRank: 1)
!1675 = !DILocation(line: 504, column: 17, scope: !1670)
!1676 = !DILocation(line: 507, column: 13, scope: !1677)
!1677 = distinct !DILexicalBlock(scope: !1608, file: !84, line: 507, column: 13)
!1678 = !DILocation(line: 507, column: 13, scope: !1677, atomGroup: 20, atomRank: 2)
!1679 = !DILocation(line: 507, column: 13, scope: !1677, atomGroup: 20, atomRank: 1)
!1680 = !DILocation(line: 508, column: 13, scope: !1681)
!1681 = distinct !DILexicalBlock(scope: !1677, file: !84, line: 507, column: 38)
!1682 = !DILocation(line: 509, column: 13, scope: !1681)
!1683 = !DILocation(line: 510, column: 13, scope: !1681, atomGroup: 21, atomRank: 1)
!1684 = !DILocation(line: 512, column: 13, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1608, file: !84, line: 512, column: 13)
!1686 = !DILocation(line: 512, column: 13, scope: !1685, atomGroup: 22, atomRank: 2)
!1687 = !DILocation(line: 0, scope: !1608)
!1688 = !DILocation(line: 512, column: 13, scope: !1685, atomGroup: 22, atomRank: 1)
!1689 = !DILocation(line: 513, column: 27, scope: !1690)
!1690 = distinct !DILexicalBlock(scope: !1691, file: !84, line: 513, column: 17)
!1691 = distinct !DILexicalBlock(scope: !1685, file: !84, line: 512, column: 36)
!1692 = !DILocation(line: 513, column: 37, scope: !1690, atomGroup: 23, atomRank: 2)
!1693 = !DILocation(line: 513, column: 37, scope: !1690, atomGroup: 23, atomRank: 1)
!1694 = !DILocation(line: 518, column: 23, scope: !1695)
!1695 = distinct !DILexicalBlock(scope: !1608, file: !84, line: 518, column: 13)
!1696 = !DILocation(line: 518, column: 29, scope: !1695)
!1697 = !DILocation(line: 518, column: 29, scope: !1695, atomGroup: 26, atomRank: 2)
!1698 = !DILocation(line: 518, column: 29, scope: !1695, atomGroup: 26, atomRank: 1)
!1699 = !DILocation(line: 519, column: 29, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1701, file: !84, line: 519, column: 17)
!1701 = distinct !DILexicalBlock(scope: !1695, file: !84, line: 518, column: 34)
!1702 = !DILocation(line: 519, column: 17, scope: !1700)
!1703 = !DILocation(line: 519, column: 17, scope: !1700, atomGroup: 27, atomRank: 2)
!1704 = !DILocation(line: 519, column: 17, scope: !1700, atomGroup: 27, atomRank: 1)
!1705 = !DILocation(line: 519, column: 35, scope: !1700, atomGroup: 28, atomRank: 2)
!1706 = !DILocation(line: 519, column: 35, scope: !1700, atomGroup: 28, atomRank: 1)
!1707 = !DILocation(line: 520, column: 17, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1700, file: !84, line: 519, column: 42)
!1709 = !DILocation(line: 521, column: 13, scope: !1708)
!1710 = !DILocation(line: 522, column: 30, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1695, file: !84, line: 522, column: 20)
!1712 = !DILocation(line: 522, column: 38, scope: !1711, atomGroup: 29, atomRank: 2)
!1713 = !DILocation(line: 522, column: 38, scope: !1711, atomGroup: 29, atomRank: 1)
!1714 = !DILocation(line: 523, column: 13, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1711, file: !84, line: 522, column: 44)
!1716 = !DILocation(line: 524, column: 9, scope: !1715)
!1717 = !DILocation(line: 526, column: 19, scope: !1718)
!1718 = distinct !DILexicalBlock(scope: !1593, file: !84, line: 526, column: 9)
!1719 = !DILocation(line: 526, column: 26, scope: !1718, atomGroup: 30, atomRank: 2)
!1720 = !DILocation(line: 0, scope: !1718)
!1721 = !DILocation(line: 526, column: 26, scope: !1718, atomGroup: 30, atomRank: 1)
!1722 = !DILocation(line: 527, column: 20, scope: !1723)
!1723 = distinct !DILexicalBlock(scope: !1718, file: !84, line: 526, column: 32)
!1724 = !DILocation(line: 527, column: 26, scope: !1723)
!1725 = !DILocation(line: 527, column: 26, scope: !1723, atomGroup: 31, atomRank: 2)
!1726 = !DILocation(line: 527, column: 26, scope: !1723, atomGroup: 31, atomRank: 1)
!1727 = !DILocation(line: 528, column: 63, scope: !1723)
!1728 = !DILocation(line: 528, column: 73, scope: !1723)
!1729 = !DILocation(line: 528, column: 73, scope: !1723, atomGroup: 32, atomRank: 2)
!1730 = !DILocation(line: 528, column: 43, scope: !1723)
!1731 = !DILocation(line: 528, column: 55, scope: !1723)
!1732 = !DILocation(line: 528, column: 61, scope: !1723, atomGroup: 32, atomRank: 1)
!1733 = !DILocation(line: 529, column: 63, scope: !1723)
!1734 = !DILocation(line: 529, column: 73, scope: !1723)
!1735 = !DILocation(line: 529, column: 73, scope: !1723, atomGroup: 33, atomRank: 2)
!1736 = !DILocation(line: 529, column: 43, scope: !1723)
!1737 = !DILocation(line: 529, column: 55, scope: !1723)
!1738 = !DILocation(line: 529, column: 61, scope: !1723, atomGroup: 33, atomRank: 1)
!1739 = !DILocation(line: 530, column: 43, scope: !1723)
!1740 = !DILocation(line: 530, column: 55, scope: !1723)
!1741 = !DILocation(line: 530, column: 62, scope: !1723)
!1742 = !DILocation(line: 530, column: 72, scope: !1723)
!1743 = !DILocation(line: 530, column: 72, scope: !1723, atomGroup: 34, atomRank: 1)
!1744 = !DILocation(line: 531, column: 43, scope: !1723)
!1745 = !DILocation(line: 531, column: 55, scope: !1723)
!1746 = !DILocation(line: 531, column: 75, scope: !1723)
!1747 = !DILocation(line: 531, column: 75, scope: !1723, atomGroup: 35, atomRank: 1)
!1748 = !DILocation(line: 532, column: 29, scope: !1723)
!1749 = !DILocation(line: 532, column: 9, scope: !1723)
!1750 = !DILocation(line: 533, column: 5, scope: !1723)
!1751 = !DILocation(line: 534, column: 55, scope: !1752)
!1752 = distinct !DILexicalBlock(scope: !1718, file: !84, line: 533, column: 12)
!1753 = !DILocation(line: 534, column: 61, scope: !1752, atomGroup: 36, atomRank: 1)
!1754 = !DILocation(line: 535, column: 43, scope: !1752)
!1755 = !DILocation(line: 535, column: 55, scope: !1752)
!1756 = !DILocation(line: 535, column: 61, scope: !1752, atomGroup: 37, atomRank: 1)
!1757 = !DILocation(line: 536, column: 51, scope: !1752)
!1758 = !DILocation(line: 536, column: 63, scope: !1752)
!1759 = !DILocation(line: 536, column: 16, scope: !1752)
!1760 = !DILocation(line: 536, column: 9, scope: !1752)
!1761 = !DILocation(line: 537, column: 51, scope: !1752)
!1762 = !DILocation(line: 537, column: 63, scope: !1752)
!1763 = !DILocation(line: 537, column: 16, scope: !1752)
!1764 = !DILocation(line: 537, column: 9, scope: !1752)
!1765 = !DILocation(line: 538, column: 9, scope: !1752)
!1766 = !DILocation(line: 538, column: 20, scope: !1752)
!1767 = !DILocation(line: 538, column: 26, scope: !1752)
!1768 = !DILocation(line: 538, column: 26, scope: !1752, atomGroup: 38, atomRank: 2)
!1769 = !DILocation(line: 538, column: 26, scope: !1752, atomGroup: 38, atomRank: 1)
!1770 = !DILocation(line: 539, column: 9, scope: !1752)
!1771 = !DILocation(line: 539, column: 20, scope: !1752)
!1772 = !DILocation(line: 539, column: 26, scope: !1752)
!1773 = !DILocation(line: 539, column: 26, scope: !1752, atomGroup: 39, atomRank: 2)
!1774 = !DILocation(line: 539, column: 26, scope: !1752, atomGroup: 39, atomRank: 1)
!1775 = !DILocation(line: 541, column: 14, scope: !1593)
!1776 = !DILocation(line: 541, column: 24, scope: !1593)
!1777 = !DILocation(line: 541, column: 24, scope: !1593, atomGroup: 40, atomRank: 2)
!1778 = !DILocation(line: 542, column: 5, scope: !1593)
!1779 = !DILocation(line: 543, column: 5, scope: !1593)
!1780 = !DILocation(line: 544, column: 5, scope: !1593, atomGroup: 42, atomRank: 1)
!1781 = !DISubprogram(name: "PortInput_KeyboardContext", scope: !84, file: !84, line: 407, type: !1782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1782 = !DISubroutineType(types: !1783)
!1783 = !{null, !101}
!1784 = !DISubprogram(name: "ColorFade_StartIn", scope: !114, file: !114, line: 139, type: !1785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1785 = !DISubroutineType(types: !1786)
!1786 = !{null, !11, !11, !11, !11}
!1787 = !DISubprogram(name: "Gfx_BeginFrame", scope: !114, file: !114, line: 133, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1788 = !DISubprogram(name: "Bracket_UpdateImages", scope: !7, file: !7, line: 265, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1789 = !DISubprogram(name: "Pad_Update", scope: !1790, file: !1790, line: 145, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1790 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!1791 = !DISubprogram(name: "Snd_Update", scope: !114, file: !114, line: 131, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1792 = !DISubprogram(name: "ColorFade_Update", scope: !114, file: !114, line: 141, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1793 = !DISubprogram(name: "Bracket_UpdateSeq", scope: !7, file: !7, line: 278, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1794 = !DISubprogram(name: "McFlow_Update", scope: !114, file: !114, line: 153, type: !1594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1795 = !DISubprogram(name: "ColorFade_Draw", scope: !114, file: !114, line: 142, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1796 = !DISubprogram(name: "Gfx_EndFrame", scope: !114, file: !114, line: 134, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1797 = !DISubprogram(name: "Dma_Flush", scope: !114, file: !114, line: 135, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1798 = !DISubprogram(name: "File_Stub264D90", scope: !114, file: !114, line: 137, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1799 = !DISubprogram(name: "ColorFade_IsInDone", scope: !114, file: !114, line: 143, type: !1594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1800 = !DISubprogram(name: "Grand_Eliminated", scope: !475, file: !475, line: 21, type: !476, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1801 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !114, file: !114, line: 145, type: !1594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1802 = !DISubprogram(name: "Voice_FadeOutStep", scope: !114, file: !114, line: 128, type: !458, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1803 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !114, file: !114, line: 129, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1804 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !114, file: !114, line: 144, type: !1594, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1805 = !DISubprogram(name: "ColorFade_StartOut", scope: !114, file: !114, line: 140, type: !1785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1806 = !DISubprogram(name: "Bracket_SetupBattle", scope: !7, file: !7, line: 267, type: !454, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1807 = !DISubprogram(name: "Dma_ResetBuffers", scope: !114, file: !114, line: 136, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
