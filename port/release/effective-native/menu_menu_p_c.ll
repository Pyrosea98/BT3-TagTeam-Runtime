; ModuleID = '/tmp/bt3/src/menu/menu_p_c.c'
source_filename = "/tmp/bt3/src/menu/menu_p_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.Mission100View = type { i32, i32, i32, i32, i32, i32, i32, i32, [5 x i32], [5 x i32], [5 x i32], [5 x i32], i32, i32, [3 x i32], [1800 x i8], [5 x [160 x i8]], [192 x i8], [192 x i8] }

@gUbMenu = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@gUbMenuPlate3Open = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_18go\00", align 1, !dbg !87
@.str.1 = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !94
@.str.2 = private unnamed_addr constant [18 x i8] c"mc_guide_18go_eye\00", align 1, !dbg !96
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !101
@.str.4 = private unnamed_addr constant [20 x i8] c"mc_guide_18go_mouth\00", align 1, !dbg !103
@.str.5 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !106
@.str.6 = private unnamed_addr constant [14 x i8] c"mc_icon_play1\00", align 1, !dbg !108
@.str.7 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !110
@.str.8 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !115
@.str.9 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !117
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.10 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !122
@.str.11 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !125
@sUbMenuLeaveScript = internal unnamed_addr constant [3 x i32] [i32 81, i32 101, i32 121], align 4, !dbg !135
@.str.12 = private unnamed_addr constant [15 x i8] c"fl_menu_cancel\00", align 1, !dbg !130
@sUbMenuIdleScript = internal unnamed_addr constant [3 x i32] [i32 21, i32 41, i32 61], align 4, !dbg !139

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @UbMenu_CursorUp() local_unnamed_addr #0 !dbg !196 {
  %1 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !199
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 136, !dbg !201
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 152, !dbg !202
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !202
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !199
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !203
  %7 = add nsw i32 %6, -1, !dbg !204
  store i32 %7, ptr addrspace(271) %5, align 4, !dbg !205
  %8 = icmp slt i32 %6, 1, !dbg !206
  br i1 %8, label %9, label %15, !dbg !207

9:                                                ; preds = %0
  %10 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !208
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 136, !dbg !210
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 152, !dbg !211
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !211
  %14 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %13, !dbg !208
  store i32 3, ptr addrspace(271) %14, align 4, !dbg !212
  br label %15, !dbg !213

15:                                               ; preds = %9, %0
  ret void, !dbg !214
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @UbMenu_CursorDown() local_unnamed_addr #0 !dbg !215 {
  %1 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !216
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 136, !dbg !218
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 152, !dbg !219
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !219
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !216
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !220
  %7 = add nsw i32 %6, 1, !dbg !221
  store i32 %7, ptr addrspace(271) %5, align 4, !dbg !222
  %8 = icmp sgt i32 %6, 2, !dbg !223
  br i1 %8, label %9, label %15, !dbg !224

9:                                                ; preds = %0
  %10 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !225
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 136, !dbg !227
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 152, !dbg !228
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !228
  %14 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %13, !dbg !225
  store i32 0, ptr addrspace(271) %14, align 4, !dbg !229
  br label %15, !dbg !230

15:                                               ; preds = %9, %0
  ret void, !dbg !231
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !232 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !239
    #dbg_assign(i1 poison, !237, !DIExpression(), !239, ptr %2, !DIExpression(), !240)
    #dbg_value(i32 %0, !236, !DIExpression(), !240)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !241
    #dbg_assign(ptr addrspace(271) null, !237, !DIExpression(), !242, ptr %2, !DIExpression(), !240)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 200, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !243
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !244
  store ptr addrspace(271) %4, ptr @gUbMenu, align 4, !dbg !245
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 200) #6, !dbg !246
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !247
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !248
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !248
  %9 = and i32 %8, -4, !dbg !249
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !250
  %11 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !251
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !252
  %12 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !253
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !254
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !253
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #6, !dbg !255
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !256
  %17 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !257
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !258
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !259
  %19 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !260
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !261
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !261
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8, !dbg !262
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !262
  %24 = and i32 %23, -4, !dbg !263
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !264
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !265, !DIAssignID !266
    #dbg_assign(ptr addrspace(271) %25, !237, !DIExpression(), !266, ptr %2, !DIExpression(), !240)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !267
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #6, !dbg !268
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !269
  %28 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !270
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 60, !dbg !271
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !272
  %30 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !273
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !274
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !274
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !275
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !275
  %35 = and i32 %34, -4, !dbg !276
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !277
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !278, !DIAssignID !279
    #dbg_assign(ptr addrspace(271) %36, !237, !DIExpression(), !279, ptr %2, !DIExpression(), !240)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !280
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #6, !dbg !281
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !282
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !283
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !283
  %41 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !284
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 96, !dbg !284
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !285
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !286
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !287
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !287
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !288
  %47 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !289
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 100, !dbg !289
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !290
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !291
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !292
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !292
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 192, !dbg !293
  %53 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !294
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 104, !dbg !294
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !295
  %55 = load ptr addrspace(271), ptr %2, align 4, !dbg !296
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !297
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !297
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 320, !dbg !298
  %59 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !299
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 108, !dbg !299
  store ptr addrspace(271) %58, ptr addrspace(271) %60, align 4, !dbg !300
  %61 = load ptr addrspace(271), ptr %2, align 4, !dbg !301
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !302
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !302
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 384, !dbg !303
  %65 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !304
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 112, !dbg !304
  store ptr addrspace(271) %64, ptr addrspace(271) %66, align 4, !dbg !305
  %67 = load ptr addrspace(271), ptr %2, align 4, !dbg !306
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !307
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !307
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 512, !dbg !308
  %71 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !309
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 116, !dbg !309
  store ptr addrspace(271) %70, ptr addrspace(271) %72, align 4, !dbg !310
  %73 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !311
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !312
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !312
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 12, !dbg !313
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !313
  %78 = and i32 %77, -4, !dbg !314
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 %78, !dbg !315
  store ptr addrspace(271) %79, ptr %2, align 4, !dbg !316, !DIAssignID !317
    #dbg_assign(ptr addrspace(271) %79, !237, !DIExpression(), !317, ptr %2, !DIExpression(), !240)
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !318
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %80, ptr noundef %80) #6, !dbg !319
  %81 = load ptr addrspace(271), ptr %2, align 4, !dbg !320
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !321
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !321
  %84 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !322
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 64, !dbg !323
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !324
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !325
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !326
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !326
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 64, !dbg !327
  %90 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !328
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 68, !dbg !328
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !329
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !330
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !331
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !331
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 128, !dbg !332
  %96 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !333
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 88, !dbg !333
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !334
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !335
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !336
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !336
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 192, !dbg !337
  %102 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !338
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 72, !dbg !338
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !339
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !340
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !341
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !341
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 256, !dbg !342
  %108 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !343
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 84, !dbg !343
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !344
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !345
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !346
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !346
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 320, !dbg !347
  %114 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !348
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 80, !dbg !348
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !349
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !350
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !351
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !351
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 384, !dbg !352
  %120 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !353
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 76, !dbg !353
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !354
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !355
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !356
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !356
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 448, !dbg !357
  %126 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !358
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 92, !dbg !358
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !359
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !360
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !361
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !361
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 512, !dbg !362
  %132 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !363
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 120, !dbg !363
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !364
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !365
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !366
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !366
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 576, !dbg !367
  %138 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !368
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 124, !dbg !368
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !369
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !370
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !371
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !371
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 640, !dbg !372
  %144 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !373
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 128, !dbg !373
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !374
  %146 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !375
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !376
  %148 = addrspacecast ptr addrspace(271) %147 to ptr, !dbg !377
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !378
  %150 = load ptr addrspace(271), ptr addrspace(271) %149, align 4, !dbg !378
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 4, !dbg !379
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !379
  %153 = and i32 %152, -4, !dbg !380
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 %153, !dbg !381
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !382
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 64, !dbg !383
  %157 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !384
  call void @Flash_Create(ptr noundef %148, ptr noundef %155, ptr noundef %157) #6, !dbg !385
  %158 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !386
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !387
  %160 = addrspacecast ptr addrspace(271) %159 to ptr, !dbg !388
  call void @Flash_Play(ptr noundef %160, i32 noundef 1) #6, !dbg !389
    #dbg_value(i32 0, !238, !DIExpression(), !240)
    #dbg_value(i32 0, !238, !DIExpression(), !240)
  %161 = call i32 @Rand_Libc() #6, !dbg !390
  %162 = srem i32 %161, 32, !dbg !393
  %163 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !394
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 176, !dbg !395
  store i32 %162, ptr addrspace(271) %164, align 4, !dbg !396
    #dbg_value(i32 1, !238, !DIExpression(), !240)
  %165 = call i32 @Rand_Libc() #6, !dbg !390
  %166 = srem i32 %165, 32, !dbg !397
  %167 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !394
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 180, !dbg !394
  store i32 %166, ptr addrspace(271) %168, align 4, !dbg !398
    #dbg_value(i32 2, !238, !DIExpression(), !240)
  %169 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !399
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 4, !dbg !400
  %171 = load ptr addrspace(271), ptr addrspace(271) %170, align 4, !dbg !400
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 32, !dbg !401
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !401
  %174 = and i32 %173, -4, !dbg !402
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 %174, !dbg !403
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 8, !dbg !404
  store ptr addrspace(271) %175, ptr addrspace(271) %176, align 4, !dbg !405
  %177 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !406
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 4, !dbg !407
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !407
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 36, !dbg !408
  %181 = load i32, ptr addrspace(271) %180, align 4, !dbg !408
  %182 = and i32 %181, -4, !dbg !409
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 %182, !dbg !410
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 12, !dbg !411
  store ptr addrspace(271) %183, ptr addrspace(271) %184, align 4, !dbg !412
  %185 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !413
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 4, !dbg !414
  %187 = load ptr addrspace(271), ptr addrspace(271) %186, align 4, !dbg !414
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 16, !dbg !415
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !415
  %190 = and i32 %189, -4, !dbg !416
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 %190, !dbg !417
  store ptr addrspace(271) %191, ptr %2, align 4, !dbg !418, !DIAssignID !419
    #dbg_assign(ptr addrspace(271) %191, !237, !DIExpression(), !419, ptr %2, !DIExpression(), !240)
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !420
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %192, ptr noundef %192) #6, !dbg !421
  %193 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !422
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 4, !dbg !423
  %195 = load ptr addrspace(271), ptr addrspace(271) %194, align 4, !dbg !423
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 28, !dbg !424
  %197 = load i32, ptr addrspace(271) %196, align 4, !dbg !424
  %198 = and i32 %197, -4, !dbg !425
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 %198, !dbg !426
  %200 = addrspacecast ptr addrspace(271) %199 to ptr, !dbg !427
  %201 = load ptr addrspace(271), ptr %2, align 4, !dbg !428
  %202 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !428
  call void @IconWin_Init(ptr noundef %200, ptr noundef %202) #6, !dbg !429
  call void @IconWin_Open() #6, !dbg !430
  %203 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !431
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !432
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !432
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 24, !dbg !433
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !433
  %208 = and i32 %207, -4, !dbg !434
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 %208, !dbg !435
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !436
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 8, !dbg !437
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !437
  %213 = addrspacecast ptr addrspace(271) %212 to ptr, !dbg !438
  call void @MsgWin_Init(ptr noundef %210, ptr noundef %213, i32 noundef 0, i32 noundef 0) #6, !dbg !439
  call void @MsgWin_Open() #6, !dbg !440
  %214 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !441
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 168, !dbg !442
  store i32 -1, ptr addrspace(271) %215, align 4, !dbg !443
  %216 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !444
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 520, !dbg !445
  %218 = load i32, ptr addrspace(271) %217, align 4, !dbg !445
  %219 = and i32 %218, 1, !dbg !446
  store i32 %219, ptr @gUbMenuPlate3Open, align 4, !dbg !447
  %220 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !448
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1592, !dbg !449
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !450
  %223 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !451
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 136, !dbg !452
  store i32 %222, ptr addrspace(271) %224, align 4, !dbg !453
  %225 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !454
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 164, !dbg !455
  store i32 0, ptr addrspace(271) %226, align 4, !dbg !456
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !457
  ret void, !dbg !458
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !459 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !463 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !466 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !480 dso_local i32 @Rand_Libc() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !483 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !486 dso_local void @IconWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !487 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !490 dso_local void @MsgWin_Open() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_Term() local_unnamed_addr #1 !dbg !491 {
  tail call void @MsgWin_Term() #6, !dbg !494
  tail call void @IconWin_Term() #6, !dbg !495
    #dbg_value(i32 0, !493, !DIExpression(), !496)
    #dbg_value(i32 poison, !493, !DIExpression(), !496)
  %1 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !497
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !500
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !501
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !502
    #dbg_value(i32 poison, !493, !DIExpression(), !496)
  %4 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !503
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !505
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !505
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !506
  br i1 %7, label %13, label %8, !dbg !507

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !508
  tail call void @Heap_Free(ptr noundef %9) #6, !dbg !510
  %10 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !511
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !512
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !513
  %12 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !514
  br label %13, !dbg !516

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !514
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !517
  br i1 %15, label %18, label %16, !dbg !518

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !519
  tail call void @Heap_Free(ptr noundef %17) #6, !dbg !521
  store ptr addrspace(271) null, ptr @gUbMenu, align 4, !dbg !522
  br label %18, !dbg !523

18:                                               ; preds = %16, %13
  ret void, !dbg !524
}

; Function Attrs: noimplicitfloat
declare !dbg !525 dso_local void @MsgWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !526 dso_local void @IconWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !527 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !530 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_Draw() local_unnamed_addr #1 !dbg !533 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !557
    #dbg_assign(i1 poison, !535, !DIExpression(), !557, ptr %1, !DIExpression(), !558)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !559
    #dbg_assign(i1 poison, !541, !DIExpression(), !559, ptr %2, !DIExpression(), !558)
  %3 = alloca [64 x i8], align 16, !DIAssignID !560
    #dbg_assign(i1 poison, !550, !DIExpression(), !560, ptr %3, !DIExpression(), !558)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !561
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !562
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !563
  %4 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !564
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 60, !dbg !565
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !565
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !564
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #6, !dbg !566
  %8 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !567
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 16, !dbg !568
    #dbg_value(ptr addrspace(271) %9, !554, !DIExpression(), !558)
    #dbg_value(i32 0, !556, !DIExpression(), !558)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr
    #dbg_value(i32 0, !556, !DIExpression(), !558)
    #dbg_value(i32 0, !556, !DIExpression(), !558)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.1, ptr noundef nonnull @.str.3, ptr noundef nonnull %1) #6, !dbg !569
  %11 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !572
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 176, !dbg !573
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !574
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #6, !dbg !575
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.1, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #6, !dbg !576
  %14 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !577
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 172, !dbg !579
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !579
  %17 = icmp eq i32 %16, 0, !dbg !580
  br i1 %17, label %18, label %21, !dbg !581

18:                                               ; preds = %0
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 184, !dbg !582
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !584
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %20, i32 noundef 0) #6, !dbg !585
  br label %22, !dbg !586

21:                                               ; preds = %0
  call void @FlashAnim_ShowNext2(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0) #6, !dbg !587
  br label %22

22:                                               ; preds = %18, %21
    #dbg_value(i32 1, !556, !DIExpression(), !558)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #6, !dbg !569
  %23 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !572
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 180, !dbg !572
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !574
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %25, i32 noundef 0) #6, !dbg !575
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #6, !dbg !576
  %26 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !577
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 172, !dbg !579
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !579
  %29 = icmp eq i32 %28, 1, !dbg !589
  br i1 %29, label %31, label %30, !dbg !590

30:                                               ; preds = %22
  call void @FlashAnim_ShowNext2(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0) #6, !dbg !587
  br label %34

31:                                               ; preds = %22
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 188, !dbg !591
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !584
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %33, i32 noundef 0) #6, !dbg !585
  br label %34, !dbg !586

34:                                               ; preds = %31, %30
    #dbg_value(i32 2, !556, !DIExpression(), !558)
  %35 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !592
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 196, !dbg !593
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !593
  %38 = shl i32 %37, 6, !dbg !594
  store i32 %38, ptr %2, align 4, !dbg !595, !DIAssignID !596
    #dbg_assign(i32 %38, !541, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !596, ptr %2, !DIExpression(), !558)
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !597
  store i32 0, ptr %39, align 4, !dbg !598, !DIAssignID !599
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !599, ptr %39, !DIExpression(), !558)
  %40 = add nsw i32 %38, 64, !dbg !600
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !601
  store i32 %40, ptr %41, align 4, !dbg !602, !DIAssignID !603
    #dbg_assign(i32 %40, !541, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !603, ptr %41, !DIExpression(), !558)
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !604
  store i32 64, ptr %42, align 4, !dbg !605, !DIAssignID !606
    #dbg_assign(i32 64, !541, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !606, ptr %42, !DIExpression(), !558)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #6, !dbg !607
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !608
  %43 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !609
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 196, !dbg !610
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !611
  %46 = xor i32 %45, 1, !dbg !612
  store i32 %46, ptr addrspace(271) %44, align 4, !dbg !613
    #dbg_value(i32 0, !556, !DIExpression(), !558)
    #dbg_value(i32 0, !556, !DIExpression(), !558)
  store i32 0, ptr %2, align 4, !dbg !614, !DIAssignID !617
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !617, ptr %2, !DIExpression(), !558)
  store i32 0, ptr %39, align 4, !dbg !618, !DIAssignID !619
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !619, ptr %39, !DIExpression(), !558)
  store i32 512, ptr %41, align 4, !dbg !620, !DIAssignID !621
    #dbg_assign(i32 512, !541, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !621, ptr %41, !DIExpression(), !558)
  store i32 32, ptr %42, align 4, !dbg !622, !DIAssignID !623
    #dbg_assign(i32 32, !541, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !623, ptr %42, !DIExpression(), !558)
  %47 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef 1) #6, !dbg !624
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !625
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !626
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #6, !dbg !627
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !628
    #dbg_value(i32 1, !556, !DIExpression(), !558)
  store i32 0, ptr %2, align 4, !dbg !629, !DIAssignID !617
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !617, ptr %2, !DIExpression(), !558)
  store i32 32, ptr %39, align 4, !dbg !630, !DIAssignID !619
    #dbg_assign(i32 32, !541, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !619, ptr %39, !DIExpression(), !558)
  store i32 512, ptr %41, align 4, !dbg !631, !DIAssignID !621
    #dbg_assign(i32 512, !541, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !621, ptr %41, !DIExpression(), !558)
  store i32 64, ptr %42, align 4, !dbg !632, !DIAssignID !623
    #dbg_assign(i32 64, !541, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !623, ptr %42, !DIExpression(), !558)
  %48 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef 2) #6, !dbg !624
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !625
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !626
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #6, !dbg !627
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !628
    #dbg_value(i32 2, !556, !DIExpression(), !558)
  store i32 0, ptr %2, align 4, !dbg !633, !DIAssignID !617
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !617, ptr %2, !DIExpression(), !558)
  store i32 64, ptr %39, align 4, !dbg !634, !DIAssignID !619
    #dbg_assign(i32 64, !541, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !619, ptr %39, !DIExpression(), !558)
  store i32 512, ptr %41, align 4, !dbg !635, !DIAssignID !621
    #dbg_assign(i32 512, !541, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !621, ptr %41, !DIExpression(), !558)
  store i32 96, ptr %42, align 4, !dbg !636, !DIAssignID !623
    #dbg_assign(i32 96, !541, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !623, ptr %42, !DIExpression(), !558)
  %49 = load i32, ptr @gUbMenuPlate3Open, align 4
  %50 = icmp eq i32 %49, 0
  br i1 %50, label %51, label %52, !dbg !637

51:                                               ; preds = %34
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639, ptr %2, !DIExpression(), !558)
  store i32 128, ptr %39, align 4, !dbg !640, !DIAssignID !642
    #dbg_assign(i32 128, !541, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !642, ptr %39, !DIExpression(), !558)
    #dbg_assign(i32 512, !541, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !643, ptr %41, !DIExpression(), !558)
  store i32 160, ptr %42, align 4, !dbg !644, !DIAssignID !645
    #dbg_assign(i32 160, !541, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !645, ptr %42, !DIExpression(), !558)
  br label %52, !dbg !646

52:                                               ; preds = %51, %34
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef 3) #6, !dbg !624
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !625
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !626
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #6, !dbg !627
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !628
    #dbg_value(i32 3, !556, !DIExpression(), !558)
  store i32 0, ptr %2, align 4, !dbg !647, !DIAssignID !617
    #dbg_assign(i32 0, !541, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !617, ptr %2, !DIExpression(), !558)
  store i32 96, ptr %39, align 4, !dbg !648, !DIAssignID !619
    #dbg_assign(i32 96, !541, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !619, ptr %39, !DIExpression(), !558)
  store i32 512, ptr %41, align 4, !dbg !649, !DIAssignID !621
    #dbg_assign(i32 512, !541, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !621, ptr %41, !DIExpression(), !558)
  store i32 128, ptr %42, align 4, !dbg !650, !DIAssignID !623
    #dbg_assign(i32 128, !541, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !623, ptr %42, !DIExpression(), !558)
  %54 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef 4) #6, !dbg !624
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #6, !dbg !625
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !626
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #6, !dbg !627
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #6, !dbg !628
    #dbg_value(i32 4, !556, !DIExpression(), !558)
    #dbg_value(i32 poison, !556, !DIExpression(), !558)
  %55 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !651
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !654
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !655
  call void @Flash_Draw(ptr noundef %57) #6, !dbg !656
  call void @IconWin_Draw() #6, !dbg !657
  %58 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !658
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 168, !dbg !659
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !659
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %60) #6, !dbg !660
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !661
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !661
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !661
  ret void, !dbg !662
}

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !671 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !682 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !688 dso_local void @IconWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !689 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_Update() local_unnamed_addr #1 !dbg !692 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !695
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !697
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !697
  %4 = and i32 %3, 256, !dbg !698
  %5 = icmp eq i32 %4, 0, !dbg !699
  br i1 %5, label %6, label %58, !dbg !700

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !701
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 140, !dbg !703
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !703
  %10 = icmp sgt i32 %9, 0, !dbg !704
  br i1 %10, label %11, label %14, !dbg !705

11:                                               ; preds = %6
  %12 = add nsw i32 %9, -1, !dbg !706
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !708
  %13 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !709
  br label %14, !dbg !711

14:                                               ; preds = %11, %6
  %15 = phi ptr addrspace(271) [ %13, %11 ], [ %7, %6 ], !dbg !709
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 132, !dbg !712
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !712
  %18 = and i32 %17, 8, !dbg !713
  %19 = icmp eq i32 %18, 0, !dbg !714
  br i1 %19, label %54, label %20, !dbg !715

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 168, !dbg !716
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !716
  %23 = icmp ult i32 %22, 2, !dbg !717
  br i1 %23, label %24, label %54, !dbg !718

24:                                               ; preds = %20
  %25 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !719
  %26 = icmp eq i32 %25, 5, !dbg !722
  %27 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !723
  br i1 %26, label %28, label %54, !dbg !726

28:                                               ; preds = %24
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 136, !dbg !727
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 152, !dbg !729
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !729
  %32 = getelementptr inbounds i32, ptr addrspace(271) %29, i32 %31, !dbg !730
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !730
  %34 = add nsw i32 %33, 2, !dbg !731
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 168, !dbg !732
  store i32 %34, ptr addrspace(271) %35, align 4, !dbg !733
  %36 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !734
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 136, !dbg !736
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 152, !dbg !737
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !737
  %40 = getelementptr inbounds i32, ptr addrspace(271) %37, i32 %39, !dbg !734
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !734
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 172, !dbg !738
  %43 = add i32 %41, -1, !dbg !739
  %44 = and i32 %43, -3, !dbg !739
  %45 = icmp ne i32 %44, 0, !dbg !739
  %46 = zext i1 %45 to i32, !dbg !739
  store i32 %46, ptr addrspace(271) %42, align 4, !dbg !740
  %47 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !741
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 12, !dbg !742
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !742
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !741
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 168, !dbg !743
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !743
  tail call void @Voice_PlayWithSubtitle(ptr noundef %50, i32 noundef 34661, i32 noundef %52) #6, !dbg !744
  %53 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !723
  br label %54, !dbg !745

54:                                               ; preds = %14, %20, %28, %24
  %55 = phi ptr addrspace(271) [ %15, %14 ], [ %15, %20 ], [ %53, %28 ], [ %27, %24 ], !dbg !723
    #dbg_value(i32 0, !694, !DIExpression(), !746)
    #dbg_value(i32 poison, !694, !DIExpression(), !746)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !747
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !748
  tail call void @Flash_Advance(ptr noundef %57) #6, !dbg !749
    #dbg_value(i32 poison, !694, !DIExpression(), !746)
  br label %58, !dbg !750

58:                                               ; preds = %54, %0
  ret void, !dbg !750
}

; Function Attrs: noimplicitfloat
declare !dbg !751 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !754 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !757 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_UpdateVoice() local_unnamed_addr #1 !dbg !758 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !759
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !761
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !761
  %4 = and i32 %3, 256, !dbg !762
  %5 = icmp eq i32 %4, 0, !dbg !763
  br i1 %5, label %6, label %209, !dbg !764

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !765
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 164, !dbg !767
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !767
  %10 = icmp eq i32 %9, 0, !dbg !768
  br i1 %10, label %11, label %37, !dbg !769

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 156, !dbg !770
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !770
  %14 = icmp eq i32 %13, 0, !dbg !773
  br i1 %14, label %209, label %15, !dbg !774

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 168, !dbg !775
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !775
  %18 = icmp eq i32 %17, -1, !dbg !777
  br i1 %18, label %39, label %19, !dbg !778

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !779
  %21 = icmp eq i32 %20, 5, !dbg !780
  %22 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !781
  br i1 %21, label %39, label %23, !dbg !782

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 156, !dbg !783
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !783
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 160, !dbg !784
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !784
  %28 = icmp eq i32 %25, %27, !dbg !785
  br i1 %28, label %29, label %39, !dbg !786

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !787
  %31 = and i32 %30, 512, !dbg !790
  %32 = icmp eq i32 %31, 0, !dbg !791
  br i1 %32, label %209, label %33, !dbg !792

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !793
  %35 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !795
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 164, !dbg !796
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !797
  br label %209, !dbg !798

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !799
  %38 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !781
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !781
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 156, !dbg !801
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !802
  switch i32 %42, label %204 [
    i32 1, label %43
    i32 11, label %55
    i32 21, label %67
    i32 22, label %81
    i32 41, label %93
    i32 42, label %107
    i32 43, label %121
    i32 44, label %135
    i32 61, label %147
    i32 81, label %159
    i32 101, label %173
    i32 121, label %187
    i32 82, label %201
    i32 102, label %201
    i32 122, label %201
  ], !dbg !803

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !804
  store i32 0, ptr addrspace(271) %44, align 4, !dbg !806
  %45 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !807
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 172, !dbg !808
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !809
  %47 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !810
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 156, !dbg !811
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !812
  %49 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !813
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !814
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !814
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !813
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 168, !dbg !815
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !815
  tail call void @Voice_PlayWithSubtitle(ptr noundef %52, i32 noundef 34661, i32 noundef %54) #6, !dbg !816
  br label %204, !dbg !817

55:                                               ; preds = %39
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !818
  store i32 1, ptr addrspace(271) %56, align 4, !dbg !819
  %57 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !820
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 172, !dbg !821
  store i32 1, ptr addrspace(271) %58, align 4, !dbg !822
  %59 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !823
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 156, !dbg !824
  store i32 0, ptr addrspace(271) %60, align 4, !dbg !825
  %61 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !826
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 12, !dbg !827
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !827
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !826
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 168, !dbg !828
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !828
  tail call void @Voice_PlayWithSubtitle(ptr noundef %64, i32 noundef 34661, i32 noundef %66) #6, !dbg !829
  br label %204, !dbg !830

67:                                               ; preds = %39
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !831
  store i32 7, ptr addrspace(271) %68, align 4, !dbg !832
  %69 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !833
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 172, !dbg !834
  store i32 0, ptr addrspace(271) %70, align 4, !dbg !835
  %71 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !836
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 12, !dbg !837
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !837
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !836
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 168, !dbg !838
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !838
  tail call void @Voice_PlayWithSubtitle(ptr noundef %74, i32 noundef 34661, i32 noundef %76) #6, !dbg !839
  %77 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !840
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 156, !dbg !841
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !842
  %80 = add nsw i32 %79, 1, !dbg !843
  store i32 %80, ptr addrspace(271) %78, align 4, !dbg !844
  br label %204, !dbg !845

81:                                               ; preds = %39
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !846
  store i32 8, ptr addrspace(271) %82, align 4, !dbg !847
  %83 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !848
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 172, !dbg !849
  store i32 1, ptr addrspace(271) %84, align 4, !dbg !850
  %85 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !851
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 12, !dbg !852
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !852
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !851
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 168, !dbg !853
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !853
  tail call void @Voice_PlayWithSubtitle(ptr noundef %88, i32 noundef 34661, i32 noundef %90) #6, !dbg !854
  %91 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !855
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 156, !dbg !856
  store i32 0, ptr addrspace(271) %92, align 4, !dbg !857
  br label %204, !dbg !858

93:                                               ; preds = %39
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !859
  store i32 9, ptr addrspace(271) %94, align 4, !dbg !860
  %95 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !861
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 172, !dbg !862
  store i32 1, ptr addrspace(271) %96, align 4, !dbg !863
  %97 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !864
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 12, !dbg !865
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !865
  %100 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !864
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 168, !dbg !866
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !866
  tail call void @Voice_PlayWithSubtitle(ptr noundef %100, i32 noundef 34661, i32 noundef %102) #6, !dbg !867
  %103 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !868
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 156, !dbg !869
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !870
  %106 = add nsw i32 %105, 1, !dbg !871
  store i32 %106, ptr addrspace(271) %104, align 4, !dbg !872
  br label %204, !dbg !873

107:                                              ; preds = %39
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !874
  store i32 10, ptr addrspace(271) %108, align 4, !dbg !875
  %109 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !876
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 172, !dbg !877
  store i32 0, ptr addrspace(271) %110, align 4, !dbg !878
  %111 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !879
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 12, !dbg !880
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !880
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !879
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 168, !dbg !881
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !881
  tail call void @Voice_PlayWithSubtitle(ptr noundef %114, i32 noundef 34661, i32 noundef %116) #6, !dbg !882
  %117 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !883
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 156, !dbg !884
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !885
  %120 = add nsw i32 %119, 1, !dbg !886
  store i32 %120, ptr addrspace(271) %118, align 4, !dbg !887
  br label %204, !dbg !888

121:                                              ; preds = %39
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !889
  store i32 11, ptr addrspace(271) %122, align 4, !dbg !890
  %123 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !891
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 172, !dbg !892
  store i32 0, ptr addrspace(271) %124, align 4, !dbg !893
  %125 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !894
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 12, !dbg !895
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !895
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !894
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 168, !dbg !896
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !896
  tail call void @Voice_PlayWithSubtitle(ptr noundef %128, i32 noundef 34661, i32 noundef %130) #6, !dbg !897
  %131 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !898
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 156, !dbg !899
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !900
  %134 = add nsw i32 %133, 1, !dbg !901
  store i32 %134, ptr addrspace(271) %132, align 4, !dbg !902
  br label %204, !dbg !903

135:                                              ; preds = %39
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !904
  store i32 12, ptr addrspace(271) %136, align 4, !dbg !905
  %137 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !906
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 172, !dbg !907
  store i32 1, ptr addrspace(271) %138, align 4, !dbg !908
  %139 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !909
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 12, !dbg !910
  %141 = load ptr addrspace(271), ptr addrspace(271) %140, align 4, !dbg !910
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !909
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 168, !dbg !911
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !911
  tail call void @Voice_PlayWithSubtitle(ptr noundef %142, i32 noundef 34661, i32 noundef %144) #6, !dbg !912
  %145 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !913
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 156, !dbg !914
  store i32 0, ptr addrspace(271) %146, align 4, !dbg !915
  br label %204, !dbg !916

147:                                              ; preds = %39
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !917
  store i32 13, ptr addrspace(271) %148, align 4, !dbg !918
  %149 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !919
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 172, !dbg !920
  store i32 1, ptr addrspace(271) %150, align 4, !dbg !921
  %151 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !922
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 12, !dbg !923
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !923
  %154 = addrspacecast ptr addrspace(271) %153 to ptr, !dbg !922
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 168, !dbg !924
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !924
  tail call void @Voice_PlayWithSubtitle(ptr noundef %154, i32 noundef 34661, i32 noundef %156) #6, !dbg !925
  %157 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !926
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 156, !dbg !927
  store i32 0, ptr addrspace(271) %158, align 4, !dbg !928
  br label %204, !dbg !929

159:                                              ; preds = %39
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !930
  store i32 14, ptr addrspace(271) %160, align 4, !dbg !931
  %161 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !932
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 172, !dbg !933
  store i32 0, ptr addrspace(271) %162, align 4, !dbg !934
  %163 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !935
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 12, !dbg !936
  %165 = load ptr addrspace(271), ptr addrspace(271) %164, align 4, !dbg !936
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !935
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 168, !dbg !937
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !937
  tail call void @Voice_PlayWithSubtitle(ptr noundef %166, i32 noundef 34661, i32 noundef %168) #6, !dbg !938
  %169 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !939
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 156, !dbg !940
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !941
  %172 = add nsw i32 %171, 1, !dbg !942
  store i32 %172, ptr addrspace(271) %170, align 4, !dbg !943
  br label %204, !dbg !944

173:                                              ; preds = %39
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !945
  store i32 15, ptr addrspace(271) %174, align 4, !dbg !946
  %175 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !947
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 172, !dbg !948
  store i32 1, ptr addrspace(271) %176, align 4, !dbg !949
  %177 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !950
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 12, !dbg !951
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !951
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !950
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 168, !dbg !952
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !952
  tail call void @Voice_PlayWithSubtitle(ptr noundef %180, i32 noundef 34661, i32 noundef %182) #6, !dbg !953
  %183 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !954
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 156, !dbg !955
  %185 = load i32, ptr addrspace(271) %184, align 4, !dbg !956
  %186 = add nsw i32 %185, 1, !dbg !957
  store i32 %186, ptr addrspace(271) %184, align 4, !dbg !958
  br label %204, !dbg !959

187:                                              ; preds = %39
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !960
  store i32 16, ptr addrspace(271) %188, align 4, !dbg !961
  %189 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !962
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 172, !dbg !963
  store i32 1, ptr addrspace(271) %190, align 4, !dbg !964
  %191 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !965
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 12, !dbg !966
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !966
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !965
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 168, !dbg !967
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !967
  tail call void @Voice_PlayWithSubtitle(ptr noundef %194, i32 noundef 34661, i32 noundef %196) #6, !dbg !968
  %197 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !969
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 156, !dbg !970
  %199 = load i32, ptr addrspace(271) %198, align 4, !dbg !971
  %200 = add nsw i32 %199, 1, !dbg !972
  store i32 %200, ptr addrspace(271) %198, align 4, !dbg !973
  br label %204, !dbg !974

201:                                              ; preds = %39, %39, %39
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !975
  %202 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !976
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 156, !dbg !977
  store i32 0, ptr addrspace(271) %203, align 4, !dbg !978
  br label %204, !dbg !979

204:                                              ; preds = %39, %201, %187, %173, %159, %147, %135, %121, %107, %93, %81, %67, %55, %43
  %205 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !980
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 156, !dbg !981
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !982
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 160, !dbg !983
  store i32 %207, ptr addrspace(271) %208, align 4, !dbg !984
  br label %209, !dbg !985

209:                                              ; preds = %29, %33, %11, %0, %204
  ret void, !dbg !986
}

; Function Attrs: noimplicitfloat
declare dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !987 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #1 !dbg !990 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !999
    #dbg_assign(i1 poison, !1000, !DIExpression(), !999, ptr %2, !DIExpression(), !1010)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1016
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1017
    #dbg_assign(i1 poison, !1000, !DIExpression(), !1017, ptr %4, !DIExpression(), !1018)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1020
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1021
    #dbg_assign(i1 poison, !1000, !DIExpression(), !1021, ptr %6, !DIExpression(), !1022)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1025
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1026
    #dbg_assign(i1 poison, !1000, !DIExpression(), !1026, ptr %8, !DIExpression(), !1027)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1029
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1030
    #dbg_assign(i1 poison, !1000, !DIExpression(), !1030, ptr %10, !DIExpression(), !1031)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1035
    #dbg_value(ptr %0, !994, !DIExpression(), !1036)
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1037
  %13 = and i32 %12, 8, !dbg !1038
    #dbg_value(i32 %13, !995, !DIExpression(), !1036)
  %14 = and i32 %12, 4, !dbg !1039
    #dbg_value(i32 %14, !996, !DIExpression(), !1036)
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1040
  %16 = and i32 %15, 512, !dbg !1041
    #dbg_value(i32 %16, !997, !DIExpression(), !1036)
  %17 = and i32 %15, 1024, !dbg !1042
    #dbg_value(i32 %17, !998, !DIExpression(), !1036)
  %18 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1043
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 24, !dbg !1045
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1045
  %21 = and i32 %20, 2, !dbg !1046
  %22 = icmp eq i32 %21, 0, !dbg !1047
  br i1 %22, label %248, label %23, !dbg !1048

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 132, !dbg !1049
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1049
  %26 = and i32 %25, 4, !dbg !1050
  %27 = icmp eq i32 %26, 0, !dbg !1051
  br i1 %27, label %28, label %45, !dbg !1052

28:                                               ; preds = %23
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1035, ptr %11, !DIExpression(), !1031)
    #dbg_value(i32 0, !1005, !DIExpression(), !1031)
    #dbg_value(i32 0, !1006, !DIExpression(), !1031)
    #dbg_value(ptr @.str.10, !1007, !DIExpression(), !1031)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !1053
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !1054
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !1055
    #dbg_value(ptr addrspace(271) %29, !1009, !DIExpression(), !1031)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 136, !dbg !1056
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !1057
  %32 = add nsw i32 %31, 1, !dbg !1058
  %33 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.7, i32 noundef %32) #6, !dbg !1059
  %34 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1060
  call void @Flash_FindLabel(ptr noundef %34, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #6, !dbg !1061
  call void @Flash_ClipGotoLabel(ptr noundef %34, ptr noundef nonnull %10, ptr noundef nonnull @.str.10) #6, !dbg !1062
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !1063
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !1063
  %35 = call i32 @Rand_Range(i32 noundef 2) #6, !dbg !1064
  %36 = icmp eq i32 %35, 0, !dbg !1066
  %37 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1067
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 156, !dbg !1067
  %39 = select i1 %36, i32 11, i32 1
  store i32 %39, ptr addrspace(271) %38, align 4, !dbg !1067
  %40 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1068
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 132, !dbg !1069
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1070
  %43 = or i32 %42, 4, !dbg !1071
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !1072
  %44 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1073
  br label %45, !dbg !1074

45:                                               ; preds = %28, %23
  %46 = phi ptr addrspace(271) [ %44, %28 ], [ %18, %23 ], !dbg !1073
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 152, !dbg !1075
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1076
  %49 = icmp eq i32 %48, 0, !dbg !1077
  br i1 %49, label %50, label %248, !dbg !1077

50:                                               ; preds = %45
  %51 = icmp eq i32 %13, 0, !dbg !1078
  br i1 %51, label %122, label %52, !dbg !1079

52:                                               ; preds = %50
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1029, ptr %9, !DIExpression(), !1027)
    #dbg_value(i32 0, !1005, !DIExpression(), !1027)
    #dbg_value(i32 0, !1006, !DIExpression(), !1027)
    #dbg_value(ptr @.str.11, !1007, !DIExpression(), !1027)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !1080
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !1081
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !1082
    #dbg_value(ptr addrspace(271) %53, !1009, !DIExpression(), !1027)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 136, !dbg !1083
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1084
  %56 = add nsw i32 %55, 1, !dbg !1085
  %57 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.7, i32 noundef %56) #6, !dbg !1086
  %58 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1087
  call void @Flash_FindLabel(ptr noundef %58, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #6, !dbg !1088
  call void @Flash_ClipGotoLabel(ptr noundef %58, ptr noundef nonnull %8, ptr noundef nonnull @.str.11) #6, !dbg !1089
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !1090
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !1090
  %59 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1091
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 136, !dbg !1093
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 152, !dbg !1094
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1094
  %63 = getelementptr inbounds i32, ptr addrspace(271) %60, i32 %62, !dbg !1091
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1095
  %65 = add nsw i32 %64, -1, !dbg !1096
  store i32 %65, ptr addrspace(271) %63, align 4, !dbg !1097
  %66 = icmp slt i32 %64, 1, !dbg !1098
  br i1 %66, label %67, label %73, !dbg !1099

67:                                               ; preds = %52
  %68 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1100
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 136, !dbg !1101
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 152, !dbg !1102
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1102
  %72 = getelementptr inbounds i32, ptr addrspace(271) %69, i32 %71, !dbg !1100
  store i32 3, ptr addrspace(271) %72, align 4, !dbg !1103
  br label %73, !dbg !1104

73:                                               ; preds = %52, %67
  %74 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1105
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 136, !dbg !1107
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 152, !dbg !1108
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1108
  %78 = getelementptr inbounds i32, ptr addrspace(271) %75, i32 %77, !dbg !1105
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1105
  %80 = icmp eq i32 %79, 2, !dbg !1109
  %81 = load i32, ptr @gUbMenuPlate3Open, align 4
  %82 = icmp eq i32 %81, 0
  %83 = select i1 %80, i1 %82, i1 false, !dbg !1110
  br i1 %83, label %84, label %86, !dbg !1110

84:                                               ; preds = %73
  store i32 1, ptr addrspace(271) %78, align 4, !dbg !1111
  %85 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1114
  br label %86, !dbg !1115

86:                                               ; preds = %84, %73
  %87 = phi ptr addrspace(271) [ %85, %84 ], [ %74, %73 ], !dbg !1114
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1025, ptr %7, !DIExpression(), !1022)
    #dbg_value(i32 0, !1005, !DIExpression(), !1022)
    #dbg_value(i32 0, !1006, !DIExpression(), !1022)
    #dbg_value(ptr @.str.10, !1007, !DIExpression(), !1022)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1116
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !1117
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !1118
    #dbg_value(ptr addrspace(271) %88, !1009, !DIExpression(), !1022)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 136, !dbg !1119
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1120
  %91 = add nsw i32 %90, 1, !dbg !1121
  %92 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.7, i32 noundef %91) #6, !dbg !1122
  %93 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !1123
  call void @Flash_FindLabel(ptr noundef %93, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #6, !dbg !1124
  call void @Flash_ClipGotoLabel(ptr noundef %93, ptr noundef nonnull %6, ptr noundef nonnull @.str.10) #6, !dbg !1125
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !1126
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1126
  %94 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1127
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 136, !dbg !1128
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 152, !dbg !1129
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1129
  %98 = getelementptr inbounds i32, ptr addrspace(271) %95, i32 %97, !dbg !1127
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1127
  %100 = add nsw i32 %99, 2, !dbg !1130
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 168, !dbg !1131
  store i32 %100, ptr addrspace(271) %101, align 4, !dbg !1132
  %102 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1133
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 136, !dbg !1135
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 152, !dbg !1136
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1136
  %106 = getelementptr inbounds i32, ptr addrspace(271) %103, i32 %105, !dbg !1133
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1133
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 172, !dbg !1137
  %109 = add i32 %107, -1, !dbg !1138
  %110 = and i32 %109, -3, !dbg !1138
  %111 = icmp ne i32 %110, 0, !dbg !1138
  %112 = zext i1 %111 to i32, !dbg !1138
  store i32 %112, ptr addrspace(271) %108, align 4, !dbg !1139
  %113 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1140
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 12, !dbg !1141
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !1141
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !1140
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 168, !dbg !1142
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1142
  call void @Voice_PlayWithSubtitle(ptr noundef %116, i32 noundef 34661, i32 noundef %118) #6, !dbg !1143
  %119 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1144
  %120 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1145
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 192, !dbg !1146
  store i32 0, ptr addrspace(271) %121, align 4, !dbg !1147
  br label %248, !dbg !1148

122:                                              ; preds = %50
  %123 = icmp eq i32 %14, 0, !dbg !1149
  br i1 %123, label %194, label %124, !dbg !1150

124:                                              ; preds = %122
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1020, ptr %5, !DIExpression(), !1018)
    #dbg_value(i32 0, !1005, !DIExpression(), !1018)
    #dbg_value(i32 0, !1006, !DIExpression(), !1018)
    #dbg_value(ptr @.str.11, !1007, !DIExpression(), !1018)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1151
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1152
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 16, !dbg !1153
    #dbg_value(ptr addrspace(271) %125, !1009, !DIExpression(), !1018)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 136, !dbg !1154
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !1155
  %128 = add nsw i32 %127, 1, !dbg !1156
  %129 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.7, i32 noundef %128) #6, !dbg !1157
  %130 = addrspacecast ptr addrspace(271) %125 to ptr, !dbg !1158
  call void @Flash_FindLabel(ptr noundef %130, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #6, !dbg !1159
  call void @Flash_ClipGotoLabel(ptr noundef %130, ptr noundef nonnull %4, ptr noundef nonnull @.str.11) #6, !dbg !1160
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1161
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1161
  %131 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1162
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 136, !dbg !1164
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 152, !dbg !1165
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !1165
  %135 = getelementptr inbounds i32, ptr addrspace(271) %132, i32 %134, !dbg !1162
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1166
  %137 = add nsw i32 %136, 1, !dbg !1167
  store i32 %137, ptr addrspace(271) %135, align 4, !dbg !1168
  %138 = icmp sgt i32 %136, 2, !dbg !1169
  br i1 %138, label %139, label %145, !dbg !1170

139:                                              ; preds = %124
  %140 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1171
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 136, !dbg !1172
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 152, !dbg !1173
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !1173
  %144 = getelementptr inbounds i32, ptr addrspace(271) %141, i32 %143, !dbg !1171
  store i32 0, ptr addrspace(271) %144, align 4, !dbg !1174
  br label %145, !dbg !1175

145:                                              ; preds = %124, %139
  %146 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1176
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 136, !dbg !1178
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 152, !dbg !1179
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1179
  %150 = getelementptr inbounds i32, ptr addrspace(271) %147, i32 %149, !dbg !1176
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1176
  %152 = icmp eq i32 %151, 2, !dbg !1180
  %153 = load i32, ptr @gUbMenuPlate3Open, align 4
  %154 = icmp eq i32 %153, 0
  %155 = select i1 %152, i1 %154, i1 false, !dbg !1181
  br i1 %155, label %156, label %158, !dbg !1181

156:                                              ; preds = %145
  store i32 3, ptr addrspace(271) %150, align 4, !dbg !1182
  %157 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1185
  br label %158, !dbg !1186

158:                                              ; preds = %156, %145
  %159 = phi ptr addrspace(271) [ %157, %156 ], [ %146, %145 ], !dbg !1185
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1016, ptr %3, !DIExpression(), !1010)
    #dbg_value(i32 0, !1005, !DIExpression(), !1010)
    #dbg_value(i32 0, !1006, !DIExpression(), !1010)
    #dbg_value(ptr @.str.10, !1007, !DIExpression(), !1010)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1187
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1188
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !1189
    #dbg_value(ptr addrspace(271) %160, !1009, !DIExpression(), !1010)
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 136, !dbg !1190
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !1191
  %163 = add nsw i32 %162, 1, !dbg !1192
  %164 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.7, i32 noundef %163) #6, !dbg !1193
  %165 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !1194
  call void @Flash_FindLabel(ptr noundef %165, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !1195
  call void @Flash_ClipGotoLabel(ptr noundef %165, ptr noundef nonnull %2, ptr noundef nonnull @.str.10) #6, !dbg !1196
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1197
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1197
  %166 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1198
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 136, !dbg !1199
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 152, !dbg !1200
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1200
  %170 = getelementptr inbounds i32, ptr addrspace(271) %167, i32 %169, !dbg !1198
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1198
  %172 = add nsw i32 %171, 2, !dbg !1201
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 168, !dbg !1202
  store i32 %172, ptr addrspace(271) %173, align 4, !dbg !1203
  %174 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1204
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 136, !dbg !1206
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 152, !dbg !1207
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1207
  %178 = getelementptr inbounds i32, ptr addrspace(271) %175, i32 %177, !dbg !1204
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !1204
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 172, !dbg !1208
  %181 = add i32 %179, -1, !dbg !1209
  %182 = and i32 %181, -3, !dbg !1209
  %183 = icmp ne i32 %182, 0, !dbg !1209
  %184 = zext i1 %183 to i32, !dbg !1209
  store i32 %184, ptr addrspace(271) %180, align 4, !dbg !1210
  %185 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1211
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 12, !dbg !1212
  %187 = load ptr addrspace(271), ptr addrspace(271) %186, align 4, !dbg !1212
  %188 = addrspacecast ptr addrspace(271) %187 to ptr, !dbg !1211
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 168, !dbg !1213
  %190 = load i32, ptr addrspace(271) %189, align 4, !dbg !1213
  call void @Voice_PlayWithSubtitle(ptr noundef %188, i32 noundef 34661, i32 noundef %190) #6, !dbg !1214
  %191 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1215
  %192 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1216
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 192, !dbg !1217
  store i32 0, ptr addrspace(271) %193, align 4, !dbg !1218
  br label %248, !dbg !1219

194:                                              ; preds = %122
  %195 = icmp eq i32 %16, 0, !dbg !1220
  br i1 %195, label %216, label %196, !dbg !1222

196:                                              ; preds = %194
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 132, !dbg !1223
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1225
  %199 = or i32 %198, 1, !dbg !1226
  store i32 %199, ptr addrspace(271) %197, align 4, !dbg !1227
  %200 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1228
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 132, !dbg !1229
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1230
  %203 = or i32 %202, 2, !dbg !1231
  store i32 %203, ptr addrspace(271) %201, align 4, !dbg !1232
  %204 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1233
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 140, !dbg !1234
  store i32 15, ptr addrspace(271) %205, align 4, !dbg !1235
  %206 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1236
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 136, !dbg !1237
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 152, !dbg !1238
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !1238
  %210 = getelementptr inbounds i32, ptr addrspace(271) %207, i32 %209, !dbg !1236
  %211 = load i32, ptr addrspace(271) %210, align 4, !dbg !1236
  %212 = add nsw i32 %211, 1, !dbg !1239
  store i32 %212, ptr %0, align 4, !dbg !1240
  %213 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1241
  %214 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1242
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 192, !dbg !1243
  store i32 0, ptr addrspace(271) %215, align 4, !dbg !1244
  call void @Voice_StopWithLip() #6, !dbg !1245
  br label %248, !dbg !1246

216:                                              ; preds = %194
  %217 = icmp eq i32 %17, 0, !dbg !1247
  br i1 %217, label %231, label %218, !dbg !1249

218:                                              ; preds = %216
  store i32 0, ptr %0, align 4, !dbg !1250
  %219 = call i32 @Rand_Range(i32 noundef 3) #6, !dbg !1252
  %220 = zext i32 %219 to i64, !dbg !1253
  %221 = getelementptr inbounds nuw i32, ptr @sUbMenuLeaveScript, i64 %220, !dbg !1253
  %222 = load i32, ptr %221, align 4, !dbg !1254
  %223 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1255
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 156, !dbg !1256
  store i32 %222, ptr addrspace(271) %224, align 4, !dbg !1257
  %225 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1258
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 16, !dbg !1259
  %227 = addrspacecast ptr addrspace(271) %226 to ptr, !dbg !1260
  call void @Flash_GotoLabel(ptr noundef %227, ptr noundef nonnull @.str.12, i32 noundef 1) #6, !dbg !1261
  %228 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !1262
  %229 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1263
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 192, !dbg !1264
  store i32 0, ptr addrspace(271) %230, align 4, !dbg !1265
  br label %248, !dbg !1266

231:                                              ; preds = %216
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 192, !dbg !1267
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !1269
  %234 = add nsw i32 %233, 1, !dbg !1270
  store i32 %234, ptr addrspace(271) %232, align 4, !dbg !1271
  %235 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1272
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 192, !dbg !1274
  %237 = load i32, ptr addrspace(271) %236, align 4, !dbg !1274
  %238 = icmp eq i32 %237, 1800, !dbg !1275
  br i1 %238, label %239, label %248, !dbg !1276

239:                                              ; preds = %231
  %240 = call i32 @Rand_Range(i32 noundef 3) #6, !dbg !1277
  %241 = zext i32 %240 to i64, !dbg !1279
  %242 = getelementptr inbounds nuw i32, ptr @sUbMenuIdleScript, i64 %241, !dbg !1279
  %243 = load i32, ptr %242, align 4, !dbg !1280
  %244 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1281
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 156, !dbg !1282
  store i32 %243, ptr addrspace(271) %245, align 4, !dbg !1283
  %246 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1284
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 192, !dbg !1285
  store i32 0, ptr addrspace(271) %247, align 4, !dbg !1286
  br label %248, !dbg !1287

248:                                              ; preds = %45, %158, %218, %239, %231, %196, %86, %1
  ret void, !dbg !1288
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbMenu_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !1001 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1289
    #dbg_assign(i1 poison, !1000, !DIExpression(), !1289, ptr %4, !DIExpression(), !1290)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1291
    #dbg_assign(i1 poison, !1008, !DIExpression(), !1291, ptr %5, !DIExpression(), !1290)
    #dbg_value(i32 %0, !1005, !DIExpression(), !1290)
    #dbg_value(i32 %1, !1006, !DIExpression(), !1290)
    #dbg_value(ptr %2, !1007, !DIExpression(), !1290)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1292
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1293
  %6 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1294
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !1295
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1296
    #dbg_value(ptr addrspace(271) %8, !1009, !DIExpression(), !1290)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 136, !dbg !1297
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %1, !dbg !1298
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1298
  %12 = add nsw i32 %11, 1, !dbg !1299
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.7, i32 noundef %12) #6, !dbg !1300
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1301
  call void @Flash_FindLabel(ptr noundef %14, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #6, !dbg !1302
  call void @Flash_ClipGotoLabel(ptr noundef %14, ptr noundef nonnull %4, ptr noundef %2) #6, !dbg !1303
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1304
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1304
  ret void, !dbg !1305
}

; Function Attrs: noimplicitfloat
declare !dbg !1306 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1309 dso_local void @Voice_StopWithLip() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1310 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1313 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @UbMenu_Run(i32 noundef %0) local_unnamed_addr #1 !dbg !1316 {
  %2 = alloca i32, align 4, !DIAssignID !1359
    #dbg_assign(i1 poison, !1319, !DIExpression(), !1359, ptr %2, !DIExpression(), !1360)
  %3 = alloca %struct.Mission100View, align 4, !DIAssignID !1361
    #dbg_assign(i1 poison, !1320, !DIExpression(), !1361, ptr %3, !DIExpression(), !1362)
    #dbg_value(i32 %0, !1318, !DIExpression(), !1360)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1363
  store i32 1, ptr %2, align 4, !dbg !1364, !DIAssignID !1365
    #dbg_assign(i32 1, !1319, !DIExpression(), !1365, ptr %2, !DIExpression(), !1360)
  tail call void @UbMenu_Init(i32 noundef %0) #7, !dbg !1366
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1367
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 112
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 12
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 4
  br label %10, !dbg !1368

10:                                               ; preds = %65, %1
  call void @Gfx_BeginFrame() #6, !dbg !1369
  call void @Pad_Update() #6, !dbg !1370
  call void @Snd_Update() #6, !dbg !1371
  call void @ColorFade_Update() #6, !dbg !1372
  call void @UbMenu_Update() #7, !dbg !1373
  call void @UbMenu_UpdateVoice() #7, !dbg !1374
  call void @UbMenu_Draw() #7, !dbg !1375
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1376
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(3116) %3, i8 0, i64 3116, i1 false), !dbg !1377, !DIAssignID !1378
    #dbg_assign(i8 0, !1320, !DIExpression(), !1378, ptr %3, !DIExpression(), !1362)
  store i32 1, ptr %4, align 4, !dbg !1379, !DIAssignID !1380
    #dbg_assign(i32 1, !1320, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1380, ptr %4, !DIExpression(), !1362)
  store i32 1, ptr %5, align 4, !dbg !1381, !DIAssignID !1382
    #dbg_assign(i32 1, !1320, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1382, ptr %5, !DIExpression(), !1362)
  store i32 4, ptr %6, align 4, !dbg !1383, !DIAssignID !1384
    #dbg_assign(i32 4, !1320, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1384, ptr %6, !DIExpression(), !1362)
  %11 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1385
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 136, !dbg !1386
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1387
  store i32 %13, ptr %7, align 4, !dbg !1388, !DIAssignID !1389
    #dbg_assign(i32 %13, !1320, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1389, ptr %7, !DIExpression(), !1362)
  %14 = load i32, ptr @gUbMenuPlate3Open, align 4, !dbg !1390
  %15 = icmp eq i32 %14, 0, !dbg !1391
  %16 = zext i1 %15 to i32, !dbg !1392
  store i32 %16, ptr %8, align 4, !dbg !1393, !DIAssignID !1394
    #dbg_assign(i32 %16, !1320, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1394, ptr %8, !DIExpression(), !1362)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 172, !dbg !1395
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1396
  store i32 %18, ptr %9, align 4, !dbg !1397, !DIAssignID !1398
    #dbg_assign(i32 %18, !1320, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1398, ptr %9, !DIExpression(), !1362)
  %19 = call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !1399
  %20 = icmp eq i32 %19, 5, !dbg !1401
  br i1 %20, label %26, label %21, !dbg !1402

21:                                               ; preds = %10
  %22 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1403
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 168, !dbg !1404
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1404
  %25 = add nsw i32 %24, 1, !dbg !1405
  store i32 %25, ptr %3, align 4, !dbg !1406, !DIAssignID !1407
    #dbg_assign(i32 %25, !1320, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1407, ptr %3, !DIExpression(), !1362)
  br label %26, !dbg !1408

26:                                               ; preds = %21, %10
  call void @Port_Mission100Publish(ptr noundef nonnull %3) #6, !dbg !1409
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1410
  call void @ColorFade_Draw() #6, !dbg !1411
  call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !1412
  call void @Dma_Flush() #6, !dbg !1413
  call void @File_Stub264D90() #6, !dbg !1414
  %27 = call i32 @ColorFade_IsInDone() #6, !dbg !1415
  %28 = icmp eq i32 %27, 0, !dbg !1417
  br i1 %28, label %42, label %29, !dbg !1418

29:                                               ; preds = %26
  %30 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1419
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 132, !dbg !1422
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1422
  %33 = and i32 %32, 8, !dbg !1423
  %34 = icmp eq i32 %33, 0, !dbg !1424
  br i1 %34, label %35, label %42, !dbg !1425

35:                                               ; preds = %29
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !1426
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1426
  %38 = and i32 %37, 2, !dbg !1427
  %39 = icmp eq i32 %38, 0, !dbg !1428
  br i1 %39, label %42, label %40, !dbg !1429

40:                                               ; preds = %35
  %41 = or disjoint i32 %32, 8, !dbg !1430
  store i32 %41, ptr addrspace(271) %31, align 4, !dbg !1432
  br label %42, !dbg !1433

42:                                               ; preds = %29, %35, %40, %26
  %43 = call i32 @ColorFade_IsFadingOut() #6, !dbg !1434
  %44 = icmp eq i32 %43, 0, !dbg !1436
  br i1 %44, label %46, label %45, !dbg !1437

45:                                               ; preds = %42
  call void @Voice_FadeOutStep(i32 noundef 0) #6, !dbg !1438
  call void @Bgm_FadeOutStep() #6, !dbg !1440
  br label %65, !dbg !1441

46:                                               ; preds = %42
  %47 = call i32 @ColorFade_IsOutDone() #6, !dbg !1442
  %48 = icmp eq i32 %47, 0, !dbg !1444
  br i1 %48, label %49, label %71, !dbg !1445

49:                                               ; preds = %46
  %50 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1446
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 132, !dbg !1448
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1448
  %53 = and i32 %52, 2, !dbg !1449
  %54 = icmp eq i32 %53, 0, !dbg !1450
  br i1 %54, label %66, label %55, !dbg !1451

55:                                               ; preds = %49
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 140, !dbg !1452
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1452
  %58 = icmp eq i32 %57, 0, !dbg !1455
  br i1 %58, label %59, label %65, !dbg !1456

59:                                               ; preds = %55
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1457
  %60 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1459
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 136, !dbg !1460
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1461
  %63 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1462
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1592, !dbg !1463
  store i32 %62, ptr addrspace(271) %64, align 4, !dbg !1464
  br label %65, !dbg !1465

65:                                               ; preds = %59, %55, %70, %66, %45
  br label %10, !dbg !1369

66:                                               ; preds = %49
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 156, !dbg !1466
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1466
  %69 = icmp eq i32 %68, 0, !dbg !1468
  br i1 %69, label %70, label %65, !dbg !1469

70:                                               ; preds = %66
  call void @UbMenu_Input(ptr noundef nonnull %2) #7, !dbg !1470
  br label %65, !dbg !1472

71:                                               ; preds = %46
  call void @Port_Mission100Publish(ptr noundef null) #6, !dbg !1473
  call void @MsgWin_Term() #6, !dbg !1474
  call void @IconWin_Term() #6, !dbg !1476
    #dbg_value(i32 0, !493, !DIExpression(), !1477)
    #dbg_value(i32 poison, !493, !DIExpression(), !1477)
  %72 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1478
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 16, !dbg !1479
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !1480
  call void @Flash_Destroy(ptr noundef %74) #6, !dbg !1481
    #dbg_value(i32 poison, !493, !DIExpression(), !1477)
  %75 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1482
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !1483
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !1483
  %78 = icmp eq ptr addrspace(271) %77, null, !dbg !1484
  br i1 %78, label %84, label %79, !dbg !1485

79:                                               ; preds = %71
  %80 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1486
  call void @Heap_Free(ptr noundef %80) #6, !dbg !1487
  %81 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1488
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !1489
  store ptr addrspace(271) null, ptr addrspace(271) %82, align 4, !dbg !1490
  %83 = load ptr addrspace(271), ptr @gUbMenu, align 4, !dbg !1491
  br label %84, !dbg !1492

84:                                               ; preds = %79, %71
  %85 = phi ptr addrspace(271) [ %83, %79 ], [ %75, %71 ], !dbg !1491
  %86 = icmp eq ptr addrspace(271) %85, null, !dbg !1493
  br i1 %86, label %89, label %87, !dbg !1494

87:                                               ; preds = %84
  %88 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !1495
  call void @Heap_Free(ptr noundef %88) #6, !dbg !1496
  store ptr addrspace(271) null, ptr @gUbMenu, align 4, !dbg !1497
  br label %89, !dbg !1498

89:                                               ; preds = %84, %87
  call void @Dma_ResetBuffers() #6, !dbg !1499
  %90 = load i32, ptr %2, align 4, !dbg !1500
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1501
  ret i32 %90, !dbg !1502
}

; Function Attrs: noimplicitfloat
declare !dbg !1503 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1504 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1507 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1508 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1509 dso_local void @Port_Mission100Publish(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1514 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1515 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1516 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1517 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1518 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1519 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1520 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1521 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1522 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1523 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!188, !189, !190, !191, !192, !193, !194}
!llvm.ident = !{!195}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gUbMenu", scope: !2, file: !89, line: 10, type: !141, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !86, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_p_c.c", directory: "/tmp/bt3")
!4 = !{!5, !9, !12, !24, !66, !6, !83}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !14, line: 50, baseType: !15)
!14 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !14, line: 47, size: 160, elements: !16)
!16 = !{!17, !23}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !15, file: !14, line: 48, baseType: !18, size: 128)
!18 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !21)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !7, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !15, file: !14, line: 49, baseType: !9, size: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "PSave", file: !26, line: 104, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_p.h", directory: "/tmp/bt3")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PSave", file: !26, line: 97, size: 98656, elements: !28)
!28 = !{!29, !33, !34, !38, !61, !65}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !27, file: !26, line: 98, baseType: !30, size: 4160)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 4160, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 520)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "ubFlags", scope: !27, file: !26, line: 99, baseType: !19, size: 32, offset: 4160)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !27, file: !26, line: 100, baseType: !35, size: 928, offset: 4192)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 928, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 116)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "ub", scope: !27, file: !26, line: 101, baseType: !39, size: 9696, offset: 5120)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "PSaveUb", file: !26, line: 95, baseType: !40)
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PSaveUb", file: !26, line: 92, size: 9696, elements: !41)
!41 = !{!42, !46}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !40, file: !26, line: 93, baseType: !43, size: 96)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 96, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 12)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "mission", scope: !40, file: !26, line: 94, baseType: !47, size: 9600, offset: 96)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 9600, elements: !59)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "PSaveMission", file: !26, line: 84, baseType: !49)
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PSaveMission", file: !26, line: 78, size: 96, elements: !50)
!50 = !{!51, !52, !53, !57, !58}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !49, file: !26, line: 79, baseType: !10, size: 8)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !49, file: !26, line: 80, baseType: !10, size: 8, offset: 8)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !49, file: !26, line: 81, baseType: !54, size: 24, offset: 16)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 24, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 3)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk5", scope: !49, file: !26, line: 82, baseType: !54, size: 24, offset: 40)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "best", scope: !49, file: !26, line: 83, baseType: !19, size: 32, offset: 64)
!59 = !{!60}
!60 = !DISubrange(count: 100)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "unk73C", scope: !27, file: !26, line: 102, baseType: !62, size: 83808, offset: 14816)
!62 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 83808, elements: !63)
!63 = !{!64}
!64 = !DISubrange(count: 10476)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !27, file: !26, line: 103, baseType: !19, size: 32, offset: 98624)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "PProgress", file: !26, line: 127, baseType: !68)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PProgress", file: !26, line: 119, size: 12832, elements: !69)
!69 = !{!70, !74, !75, !76, !80, !81, !82}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !68, file: !26, line: 120, baseType: !71, size: 160)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 160, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 20)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !68, file: !26, line: 121, baseType: !19, size: 32, offset: 160)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !68, file: !26, line: 122, baseType: !19, size: 32, offset: 192)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !68, file: !26, line: 123, baseType: !77, size: 12512, offset: 224)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 12512, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 1564)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "ubCursor", scope: !68, file: !26, line: 124, baseType: !19, size: 32, offset: 12736)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "misRank", scope: !68, file: !26, line: 125, baseType: !19, size: 32, offset: 12768)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "misRow", scope: !68, file: !26, line: 126, baseType: !19, size: 32, offset: 12800)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!84 = !DISubroutineType(types: !85)
!85 = !{!19, !6, !19}
!86 = !{!0, !87, !94, !96, !101, !103, !106, !108, !110, !115, !117, !122, !125, !130, !135, !139}
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !89, line: 144, type: !90, isLocal: true, isDefinition: true)
!89 = !DIFile(filename: "src/menu/menu_p_c.c", directory: "/tmp/bt3")
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 112, elements: !92)
!91 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!92 = !{!93}
!93 = !DISubrange(count: 14)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !89, line: 144, type: !90, isLocal: true, isDefinition: true)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !89, line: 144, type: !98, isLocal: true, isDefinition: true)
!98 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 144, elements: !99)
!99 = !{!100}
!100 = !DISubrange(count: 18)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !89, line: 144, type: !98, isLocal: true, isDefinition: true)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !89, line: 146, type: !105, isLocal: true, isDefinition: true)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 160, elements: !72)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !89, line: 146, type: !105, isLocal: true, isDefinition: true)
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(scope: null, file: !89, line: 157, type: !90, isLocal: true, isDefinition: true)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !89, line: 166, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 136, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 17)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !89, line: 167, type: !112, isLocal: true, isDefinition: true)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !89, line: 169, type: !119, isLocal: true, isDefinition: true)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 128, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 16)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !89, line: 315, type: !124, isLocal: true, isDefinition: true)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 96, elements: !44)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !89, line: 326, type: !127, isLocal: true, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 104, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 13)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !89, line: 356, type: !132, isLocal: true, isDefinition: true)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 120, elements: !133)
!133 = !{!134}
!134 = !DISubrange(count: 15)
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(name: "sUbMenuLeaveScript", scope: !2, file: !89, line: 21, type: !137, isLocal: true, isDefinition: true)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 96, elements: !55)
!138 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !19)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(name: "sUbMenuIdleScript", scope: !2, file: !89, line: 20, type: !137, isLocal: true, isDefinition: true)
!141 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 32)
!142 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbMenu", file: !26, line: 327, baseType: !143)
!143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbMenu", file: !26, line: 305, size: 1600, elements: !144)
!144 = !{!145, !146, !147, !149, !150, !167, !168, !170, !171, !173, !174, !178, !179, !180, !181, !182, !183, !184, !185, !186, !187}
!145 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !143, file: !26, line: 306, baseType: !5, size: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !143, file: !26, line: 307, baseType: !5, size: 32, offset: 32)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !143, file: !26, line: 308, baseType: !148, size: 32, offset: 64)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !143, file: !26, line: 309, baseType: !148, size: 32, offset: 96)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !143, file: !26, line: 310, baseType: !151, size: 352, offset: 128)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 352, elements: !165)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !14, line: 27, baseType: !153)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !14, line: 20, size: 352, elements: !154)
!154 = !{!155, !156, !158, !159, !160, !161}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !153, file: !14, line: 21, baseType: !9, size: 32)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !153, file: !14, line: 22, baseType: !157, size: 32, offset: 32)
!157 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !148, size: 32)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !153, file: !14, line: 23, baseType: !6, size: 32, offset: 64)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !153, file: !14, line: 24, baseType: !6, size: 32, offset: 96)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !153, file: !14, line: 25, baseType: !6, size: 32, offset: 128)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !153, file: !14, line: 26, baseType: !162, size: 192, offset: 160)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 6)
!165 = !{!166}
!166 = !DISubrange(count: 1)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !143, file: !26, line: 311, baseType: !148, size: 32, offset: 480)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !143, file: !26, line: 312, baseType: !169, size: 544, offset: 512)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 544, elements: !113)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !143, file: !26, line: 313, baseType: !19, size: 32, offset: 1056)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !143, file: !26, line: 314, baseType: !172, size: 32, offset: 1088)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 32, elements: !165)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !143, file: !26, line: 315, baseType: !19, size: 32, offset: 1120)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !143, file: !26, line: 316, baseType: !175, size: 64, offset: 1152)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 2)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !143, file: !26, line: 317, baseType: !19, size: 32, offset: 1216)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !143, file: !26, line: 318, baseType: !19, size: 32, offset: 1248)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "scriptLast", scope: !143, file: !26, line: 319, baseType: !19, size: 32, offset: 1280)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !143, file: !26, line: 320, baseType: !19, size: 32, offset: 1312)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !143, file: !26, line: 321, baseType: !19, size: 32, offset: 1344)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "talker", scope: !143, file: !26, line: 322, baseType: !19, size: 32, offset: 1376)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !143, file: !26, line: 323, baseType: !175, size: 64, offset: 1408)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !143, file: !26, line: 324, baseType: !175, size: 64, offset: 1472)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !143, file: !26, line: 325, baseType: !19, size: 32, offset: 1536)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "iconFrame", scope: !143, file: !26, line: 326, baseType: !19, size: 32, offset: 1568)
!188 = !{i32 7, !"Dwarf Version", i32 4}
!189 = !{i32 2, !"Debug Info Version", i32 3}
!190 = !{i32 1, !"wchar_size", i32 2}
!191 = !{i32 8, !"PIC Level", i32 2}
!192 = !{i32 7, !"uwtable", i32 2}
!193 = !{i32 1, !"MaxTLSAlign", i32 65536}
!194 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!195 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!196 = distinct !DISubprogram(name: "UbMenu_CursorUp", scope: !89, file: !89, line: 53, type: !197, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!197 = !DISubroutineType(types: !198)
!198 = !{null}
!199 = !DILocation(line: 54, column: 11, scope: !200)
!200 = distinct !DILexicalBlock(scope: !196, file: !89, line: 54, column: 9)
!201 = !DILocation(line: 54, column: 20, scope: !200)
!202 = !DILocation(line: 54, column: 33, scope: !200)
!203 = !DILocation(line: 54, column: 9, scope: !200)
!204 = !DILocation(line: 54, column: 9, scope: !200, atomGroup: 1, atomRank: 2)
!205 = !DILocation(line: 54, column: 9, scope: !200, atomGroup: 1, atomRank: 1)
!206 = !DILocation(line: 54, column: 40, scope: !200, atomGroup: 2, atomRank: 2)
!207 = !DILocation(line: 54, column: 40, scope: !200, atomGroup: 2, atomRank: 1)
!208 = !DILocation(line: 55, column: 9, scope: !209)
!209 = distinct !DILexicalBlock(scope: !200, file: !89, line: 54, column: 45)
!210 = !DILocation(line: 55, column: 18, scope: !209)
!211 = !DILocation(line: 55, column: 31, scope: !209)
!212 = !DILocation(line: 55, column: 38, scope: !209, atomGroup: 3, atomRank: 1)
!213 = !DILocation(line: 56, column: 5, scope: !209)
!214 = !DILocation(line: 57, column: 1, scope: !196, atomGroup: 4, atomRank: 1)
!215 = distinct !DISubprogram(name: "UbMenu_CursorDown", scope: !89, file: !89, line: 60, type: !197, scopeLine: 60, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!216 = !DILocation(line: 61, column: 11, scope: !217)
!217 = distinct !DILexicalBlock(scope: !215, file: !89, line: 61, column: 9)
!218 = !DILocation(line: 61, column: 20, scope: !217)
!219 = !DILocation(line: 61, column: 33, scope: !217)
!220 = !DILocation(line: 61, column: 9, scope: !217)
!221 = !DILocation(line: 61, column: 9, scope: !217, atomGroup: 1, atomRank: 2)
!222 = !DILocation(line: 61, column: 9, scope: !217, atomGroup: 1, atomRank: 1)
!223 = !DILocation(line: 61, column: 40, scope: !217, atomGroup: 2, atomRank: 2)
!224 = !DILocation(line: 61, column: 40, scope: !217, atomGroup: 2, atomRank: 1)
!225 = !DILocation(line: 62, column: 9, scope: !226)
!226 = distinct !DILexicalBlock(scope: !217, file: !89, line: 61, column: 46)
!227 = !DILocation(line: 62, column: 18, scope: !226)
!228 = !DILocation(line: 62, column: 31, scope: !226)
!229 = !DILocation(line: 62, column: 38, scope: !226, atomGroup: 3, atomRank: 1)
!230 = !DILocation(line: 63, column: 5, scope: !226)
!231 = !DILocation(line: 64, column: 1, scope: !215, atomGroup: 4, atomRank: 1)
!232 = distinct !DISubprogram(name: "UbMenu_Init", scope: !89, file: !89, line: 67, type: !233, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !235, keyInstructions: true)
!233 = !DISubroutineType(types: !234)
!234 = !{null, !19}
!235 = !{!236, !237, !238}
!236 = !DILocalVariable(name: "section", arg: 1, scope: !232, file: !89, line: 67, type: !19)
!237 = !DILocalVariable(name: "res", scope: !232, file: !89, line: 68, type: !12)
!238 = !DILocalVariable(name: "i", scope: !232, file: !89, line: 69, type: !19)
!239 = distinct !DIAssignID()
!240 = !DILocation(line: 0, scope: !232)
!241 = !DILocation(line: 68, column: 5, scope: !232)
!242 = distinct !DIAssignID()
!243 = !DILocation(line: 71, column: 15, scope: !232, atomGroup: 2, atomRank: 3)
!244 = !DILocation(line: 71, column: 15, scope: !232, atomGroup: 2, atomRank: 2)
!245 = !DILocation(line: 71, column: 13, scope: !232, atomGroup: 2, atomRank: 1)
!246 = !DILocation(line: 72, column: 5, scope: !232)
!247 = !DILocation(line: 73, column: 68, scope: !232)
!248 = !DILocation(line: 73, column: 83, scope: !232)
!249 = !DILocation(line: 73, column: 135, scope: !232)
!250 = !DILocation(line: 73, column: 79, scope: !232, atomGroup: 3, atomRank: 2)
!251 = !DILocation(line: 73, column: 5, scope: !232)
!252 = !DILocation(line: 73, column: 19, scope: !232, atomGroup: 3, atomRank: 1)
!253 = !DILocation(line: 74, column: 34, scope: !232)
!254 = !DILocation(line: 74, column: 43, scope: !232)
!255 = !DILocation(line: 74, column: 20, scope: !232, atomGroup: 4, atomRank: 3)
!256 = !DILocation(line: 74, column: 20, scope: !232, atomGroup: 4, atomRank: 2)
!257 = !DILocation(line: 74, column: 5, scope: !232)
!258 = !DILocation(line: 74, column: 14, scope: !232)
!259 = !DILocation(line: 74, column: 18, scope: !232, atomGroup: 4, atomRank: 1)
!260 = !DILocation(line: 75, column: 62, scope: !232)
!261 = !DILocation(line: 75, column: 71, scope: !232)
!262 = !DILocation(line: 75, column: 80, scope: !232)
!263 = !DILocation(line: 75, column: 129, scope: !232)
!264 = !DILocation(line: 75, column: 76, scope: !232, atomGroup: 5, atomRank: 2)
!265 = !DILocation(line: 75, column: 9, scope: !232, atomGroup: 5, atomRank: 1)
!266 = distinct !DIAssignID()
!267 = !DILocation(line: 75, column: 163, scope: !232)
!268 = !DILocation(line: 75, column: 137, scope: !232)
!269 = !DILocation(line: 76, column: 19, scope: !232, atomGroup: 6, atomRank: 2)
!270 = !DILocation(line: 76, column: 5, scope: !232)
!271 = !DILocation(line: 76, column: 14, scope: !232)
!272 = !DILocation(line: 76, column: 17, scope: !232, atomGroup: 6, atomRank: 1)
!273 = !DILocation(line: 77, column: 62, scope: !232)
!274 = !DILocation(line: 77, column: 71, scope: !232)
!275 = !DILocation(line: 77, column: 80, scope: !232)
!276 = !DILocation(line: 77, column: 129, scope: !232)
!277 = !DILocation(line: 77, column: 76, scope: !232, atomGroup: 7, atomRank: 2)
!278 = !DILocation(line: 77, column: 9, scope: !232, atomGroup: 7, atomRank: 1)
!279 = distinct !DIAssignID()
!280 = !DILocation(line: 77, column: 163, scope: !232)
!281 = !DILocation(line: 77, column: 137, scope: !232)
!282 = !DILocation(line: 78, column: 25, scope: !232)
!283 = !DILocation(line: 78, column: 31, scope: !232)
!284 = !DILocation(line: 78, column: 5, scope: !232)
!285 = !DILocation(line: 78, column: 21, scope: !232, atomGroup: 8, atomRank: 1)
!286 = !DILocation(line: 79, column: 25, scope: !232)
!287 = !DILocation(line: 79, column: 31, scope: !232)
!288 = !DILocation(line: 79, column: 35, scope: !232, atomGroup: 9, atomRank: 2)
!289 = !DILocation(line: 79, column: 5, scope: !232)
!290 = !DILocation(line: 79, column: 21, scope: !232, atomGroup: 9, atomRank: 1)
!291 = !DILocation(line: 80, column: 26, scope: !232)
!292 = !DILocation(line: 80, column: 32, scope: !232)
!293 = !DILocation(line: 80, column: 36, scope: !232, atomGroup: 10, atomRank: 2)
!294 = !DILocation(line: 80, column: 5, scope: !232)
!295 = !DILocation(line: 80, column: 22, scope: !232, atomGroup: 10, atomRank: 1)
!296 = !DILocation(line: 81, column: 26, scope: !232)
!297 = !DILocation(line: 81, column: 32, scope: !232)
!298 = !DILocation(line: 81, column: 36, scope: !232, atomGroup: 11, atomRank: 2)
!299 = !DILocation(line: 81, column: 5, scope: !232)
!300 = !DILocation(line: 81, column: 22, scope: !232, atomGroup: 11, atomRank: 1)
!301 = !DILocation(line: 82, column: 26, scope: !232)
!302 = !DILocation(line: 82, column: 32, scope: !232)
!303 = !DILocation(line: 82, column: 36, scope: !232, atomGroup: 12, atomRank: 2)
!304 = !DILocation(line: 82, column: 5, scope: !232)
!305 = !DILocation(line: 82, column: 22, scope: !232, atomGroup: 12, atomRank: 1)
!306 = !DILocation(line: 83, column: 26, scope: !232)
!307 = !DILocation(line: 83, column: 32, scope: !232)
!308 = !DILocation(line: 83, column: 36, scope: !232, atomGroup: 13, atomRank: 2)
!309 = !DILocation(line: 83, column: 5, scope: !232)
!310 = !DILocation(line: 83, column: 22, scope: !232, atomGroup: 13, atomRank: 1)
!311 = !DILocation(line: 84, column: 62, scope: !232)
!312 = !DILocation(line: 84, column: 71, scope: !232)
!313 = !DILocation(line: 84, column: 80, scope: !232)
!314 = !DILocation(line: 84, column: 129, scope: !232)
!315 = !DILocation(line: 84, column: 76, scope: !232, atomGroup: 14, atomRank: 2)
!316 = !DILocation(line: 84, column: 9, scope: !232, atomGroup: 14, atomRank: 1)
!317 = distinct !DIAssignID()
!318 = !DILocation(line: 84, column: 163, scope: !232)
!319 = !DILocation(line: 84, column: 137, scope: !232)
!320 = !DILocation(line: 85, column: 25, scope: !232)
!321 = !DILocation(line: 85, column: 31, scope: !232)
!322 = !DILocation(line: 85, column: 5, scope: !232)
!323 = !DILocation(line: 85, column: 14, scope: !232)
!324 = !DILocation(line: 85, column: 21, scope: !232, atomGroup: 15, atomRank: 1)
!325 = !DILocation(line: 86, column: 25, scope: !232)
!326 = !DILocation(line: 86, column: 31, scope: !232)
!327 = !DILocation(line: 86, column: 35, scope: !232, atomGroup: 16, atomRank: 2)
!328 = !DILocation(line: 86, column: 5, scope: !232)
!329 = !DILocation(line: 86, column: 21, scope: !232, atomGroup: 16, atomRank: 1)
!330 = !DILocation(line: 87, column: 25, scope: !232)
!331 = !DILocation(line: 87, column: 31, scope: !232)
!332 = !DILocation(line: 87, column: 35, scope: !232, atomGroup: 17, atomRank: 2)
!333 = !DILocation(line: 87, column: 5, scope: !232)
!334 = !DILocation(line: 87, column: 21, scope: !232, atomGroup: 17, atomRank: 1)
!335 = !DILocation(line: 88, column: 25, scope: !232)
!336 = !DILocation(line: 88, column: 31, scope: !232)
!337 = !DILocation(line: 88, column: 35, scope: !232, atomGroup: 18, atomRank: 2)
!338 = !DILocation(line: 88, column: 5, scope: !232)
!339 = !DILocation(line: 88, column: 21, scope: !232, atomGroup: 18, atomRank: 1)
!340 = !DILocation(line: 89, column: 25, scope: !232)
!341 = !DILocation(line: 89, column: 31, scope: !232)
!342 = !DILocation(line: 89, column: 35, scope: !232, atomGroup: 19, atomRank: 2)
!343 = !DILocation(line: 89, column: 5, scope: !232)
!344 = !DILocation(line: 89, column: 21, scope: !232, atomGroup: 19, atomRank: 1)
!345 = !DILocation(line: 90, column: 25, scope: !232)
!346 = !DILocation(line: 90, column: 31, scope: !232)
!347 = !DILocation(line: 90, column: 35, scope: !232, atomGroup: 20, atomRank: 2)
!348 = !DILocation(line: 90, column: 5, scope: !232)
!349 = !DILocation(line: 90, column: 21, scope: !232, atomGroup: 20, atomRank: 1)
!350 = !DILocation(line: 91, column: 25, scope: !232)
!351 = !DILocation(line: 91, column: 31, scope: !232)
!352 = !DILocation(line: 91, column: 35, scope: !232, atomGroup: 21, atomRank: 2)
!353 = !DILocation(line: 91, column: 5, scope: !232)
!354 = !DILocation(line: 91, column: 21, scope: !232, atomGroup: 21, atomRank: 1)
!355 = !DILocation(line: 92, column: 25, scope: !232)
!356 = !DILocation(line: 92, column: 31, scope: !232)
!357 = !DILocation(line: 92, column: 35, scope: !232, atomGroup: 22, atomRank: 2)
!358 = !DILocation(line: 92, column: 5, scope: !232)
!359 = !DILocation(line: 92, column: 21, scope: !232, atomGroup: 22, atomRank: 1)
!360 = !DILocation(line: 93, column: 26, scope: !232)
!361 = !DILocation(line: 93, column: 32, scope: !232)
!362 = !DILocation(line: 93, column: 36, scope: !232, atomGroup: 23, atomRank: 2)
!363 = !DILocation(line: 93, column: 5, scope: !232)
!364 = !DILocation(line: 93, column: 22, scope: !232, atomGroup: 23, atomRank: 1)
!365 = !DILocation(line: 94, column: 26, scope: !232)
!366 = !DILocation(line: 94, column: 32, scope: !232)
!367 = !DILocation(line: 94, column: 36, scope: !232, atomGroup: 24, atomRank: 2)
!368 = !DILocation(line: 94, column: 5, scope: !232)
!369 = !DILocation(line: 94, column: 22, scope: !232, atomGroup: 24, atomRank: 1)
!370 = !DILocation(line: 95, column: 26, scope: !232)
!371 = !DILocation(line: 95, column: 32, scope: !232)
!372 = !DILocation(line: 95, column: 36, scope: !232, atomGroup: 25, atomRank: 2)
!373 = !DILocation(line: 95, column: 5, scope: !232)
!374 = !DILocation(line: 95, column: 22, scope: !232, atomGroup: 25, atomRank: 1)
!375 = !DILocation(line: 96, column: 19, scope: !232)
!376 = !DILocation(line: 96, column: 28, scope: !232)
!377 = !DILocation(line: 96, column: 18, scope: !232)
!378 = !DILocation(line: 96, column: 71, scope: !232)
!379 = !DILocation(line: 96, column: 80, scope: !232)
!380 = !DILocation(line: 96, column: 129, scope: !232)
!381 = !DILocation(line: 96, column: 76, scope: !232)
!382 = !DILocation(line: 96, column: 38, scope: !232)
!383 = !DILocation(line: 96, column: 146, scope: !232)
!384 = !DILocation(line: 96, column: 137, scope: !232)
!385 = !DILocation(line: 96, column: 5, scope: !232)
!386 = !DILocation(line: 97, column: 17, scope: !232)
!387 = !DILocation(line: 97, column: 26, scope: !232)
!388 = !DILocation(line: 97, column: 16, scope: !232)
!389 = !DILocation(line: 97, column: 5, scope: !232)
!390 = !DILocation(line: 99, column: 29, scope: !391)
!391 = distinct !DILexicalBlock(scope: !392, file: !89, line: 98, column: 29)
!392 = distinct !DILexicalBlock(scope: !232, file: !89, line: 98, column: 5)
!393 = !DILocation(line: 99, column: 41, scope: !391, atomGroup: 29, atomRank: 2)
!394 = !DILocation(line: 99, column: 9, scope: !391)
!395 = !DILocation(line: 99, column: 18, scope: !391)
!396 = !DILocation(line: 99, column: 27, scope: !391, atomGroup: 29, atomRank: 1)
!397 = !DILocation(line: 99, column: 41, scope: !391, atomGroup: 68, atomRank: 2)
!398 = !DILocation(line: 99, column: 27, scope: !391, atomGroup: 68, atomRank: 1)
!399 = !DILocation(line: 101, column: 45, scope: !232)
!400 = !DILocation(line: 101, column: 54, scope: !232)
!401 = !DILocation(line: 101, column: 63, scope: !232)
!402 = !DILocation(line: 101, column: 112, scope: !232)
!403 = !DILocation(line: 101, column: 59, scope: !232, atomGroup: 32, atomRank: 2)
!404 = !DILocation(line: 101, column: 14, scope: !232)
!405 = !DILocation(line: 101, column: 19, scope: !232, atomGroup: 32, atomRank: 1)
!406 = !DILocation(line: 102, column: 50, scope: !232)
!407 = !DILocation(line: 102, column: 59, scope: !232)
!408 = !DILocation(line: 102, column: 68, scope: !232)
!409 = !DILocation(line: 102, column: 117, scope: !232)
!410 = !DILocation(line: 102, column: 64, scope: !232, atomGroup: 33, atomRank: 2)
!411 = !DILocation(line: 102, column: 14, scope: !232)
!412 = !DILocation(line: 102, column: 24, scope: !232, atomGroup: 33, atomRank: 1)
!413 = !DILocation(line: 103, column: 62, scope: !232)
!414 = !DILocation(line: 103, column: 71, scope: !232)
!415 = !DILocation(line: 103, column: 80, scope: !232)
!416 = !DILocation(line: 103, column: 129, scope: !232)
!417 = !DILocation(line: 103, column: 76, scope: !232, atomGroup: 34, atomRank: 2)
!418 = !DILocation(line: 103, column: 9, scope: !232, atomGroup: 34, atomRank: 1)
!419 = distinct !DIAssignID()
!420 = !DILocation(line: 103, column: 163, scope: !232)
!421 = !DILocation(line: 103, column: 137, scope: !232)
!422 = !DILocation(line: 104, column: 42, scope: !232)
!423 = !DILocation(line: 104, column: 51, scope: !232)
!424 = !DILocation(line: 104, column: 60, scope: !232)
!425 = !DILocation(line: 104, column: 109, scope: !232)
!426 = !DILocation(line: 104, column: 56, scope: !232)
!427 = !DILocation(line: 104, column: 18, scope: !232)
!428 = !DILocation(line: 104, column: 117, scope: !232)
!429 = !DILocation(line: 104, column: 5, scope: !232)
!430 = !DILocation(line: 105, column: 5, scope: !232)
!431 = !DILocation(line: 106, column: 41, scope: !232)
!432 = !DILocation(line: 106, column: 50, scope: !232)
!433 = !DILocation(line: 106, column: 59, scope: !232)
!434 = !DILocation(line: 106, column: 108, scope: !232)
!435 = !DILocation(line: 106, column: 55, scope: !232)
!436 = !DILocation(line: 106, column: 17, scope: !232)
!437 = !DILocation(line: 106, column: 125, scope: !232)
!438 = !DILocation(line: 106, column: 116, scope: !232)
!439 = !DILocation(line: 106, column: 5, scope: !232)
!440 = !DILocation(line: 107, column: 5, scope: !232)
!441 = !DILocation(line: 108, column: 5, scope: !232)
!442 = !DILocation(line: 108, column: 14, scope: !232)
!443 = !DILocation(line: 108, column: 24, scope: !232, atomGroup: 35, atomRank: 1)
!444 = !DILocation(line: 109, column: 51, scope: !232)
!445 = !DILocation(line: 109, column: 63, scope: !232)
!446 = !DILocation(line: 109, column: 71, scope: !232, atomGroup: 36, atomRank: 2)
!447 = !DILocation(line: 109, column: 23, scope: !232, atomGroup: 36, atomRank: 1)
!448 = !DILocation(line: 110, column: 53, scope: !232)
!449 = !DILocation(line: 110, column: 65, scope: !232)
!450 = !DILocation(line: 110, column: 65, scope: !232, atomGroup: 37, atomRank: 2)
!451 = !DILocation(line: 110, column: 5, scope: !232)
!452 = !DILocation(line: 110, column: 14, scope: !232)
!453 = !DILocation(line: 110, column: 21, scope: !232, atomGroup: 37, atomRank: 1)
!454 = !DILocation(line: 111, column: 5, scope: !232)
!455 = !DILocation(line: 111, column: 14, scope: !232)
!456 = !DILocation(line: 111, column: 24, scope: !232, atomGroup: 38, atomRank: 1)
!457 = !DILocation(line: 112, column: 1, scope: !232)
!458 = !DILocation(line: 112, column: 1, scope: !232, atomGroup: 39, atomRank: 1)
!459 = !DISubprogram(name: "Heap_Alloc", scope: !14, file: !14, line: 90, type: !460, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!460 = !DISubroutineType(types: !461)
!461 = !{!462, !19, !6, !19, !19}
!462 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!463 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 88, type: !464, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!464 = !DISubroutineType(types: !465)
!465 = !{!462, !462, !19, !6}
!466 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 92, type: !467, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!467 = !DISubroutineType(types: !468)
!468 = !{!462, !462, !462, !469}
!469 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!470 = !DISubprogram(name: "Res_RelocateOffsets", scope: !14, file: !14, line: 94, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !462, !462, !462}
!473 = !DISubprogram(name: "Flash_Create", scope: !14, file: !14, line: 99, type: !474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !476, !462, !462}
!476 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!477 = !DISubprogram(name: "Flash_Play", scope: !14, file: !14, line: 103, type: !478, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = !DISubroutineType(types: !479)
!479 = !{null, !476, !19}
!480 = !DISubprogram(name: "Rand_Libc", scope: !26, file: !26, line: 36, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!481 = !DISubroutineType(types: !482)
!482 = !{!19}
!483 = !DISubprogram(name: "IconWin_Init", scope: !14, file: !14, line: 121, type: !484, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!484 = !DISubroutineType(types: !485)
!485 = !{null, !462, !462}
!486 = !DISubprogram(name: "IconWin_Open", scope: !14, file: !14, line: 122, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!487 = !DISubprogram(name: "MsgWin_Init", scope: !14, file: !14, line: 116, type: !488, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!488 = !DISubroutineType(types: !489)
!489 = !{null, !462, !462, !19, !19}
!490 = !DISubprogram(name: "MsgWin_Open", scope: !14, file: !14, line: 119, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = distinct !DISubprogram(name: "UbMenu_Term", scope: !89, file: !89, line: 115, type: !197, scopeLine: 115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !492, keyInstructions: true)
!492 = !{!493}
!493 = !DILocalVariable(name: "i", scope: !491, file: !89, line: 116, type: !19)
!494 = !DILocation(line: 118, column: 5, scope: !491)
!495 = !DILocation(line: 119, column: 5, scope: !491)
!496 = !DILocation(line: 0, scope: !491)
!497 = !DILocation(line: 121, column: 24, scope: !498)
!498 = distinct !DILexicalBlock(scope: !499, file: !89, line: 120, column: 29)
!499 = distinct !DILexicalBlock(scope: !491, file: !89, line: 120, column: 5)
!500 = !DILocation(line: 121, column: 33, scope: !498)
!501 = !DILocation(line: 121, column: 23, scope: !498)
!502 = !DILocation(line: 121, column: 9, scope: !498)
!503 = !DILocation(line: 123, column: 9, scope: !504)
!504 = distinct !DILexicalBlock(scope: !491, file: !89, line: 123, column: 9)
!505 = !DILocation(line: 123, column: 18, scope: !504)
!506 = !DILocation(line: 123, column: 22, scope: !504, atomGroup: 6, atomRank: 2)
!507 = !DILocation(line: 123, column: 22, scope: !504, atomGroup: 6, atomRank: 1)
!508 = !DILocation(line: 124, column: 19, scope: !509)
!509 = distinct !DILexicalBlock(scope: !504, file: !89, line: 123, column: 28)
!510 = !DILocation(line: 124, column: 9, scope: !509)
!511 = !DILocation(line: 125, column: 9, scope: !509)
!512 = !DILocation(line: 125, column: 18, scope: !509)
!513 = !DILocation(line: 125, column: 22, scope: !509, atomGroup: 7, atomRank: 1)
!514 = !DILocation(line: 127, column: 9, scope: !515)
!515 = distinct !DILexicalBlock(scope: !491, file: !89, line: 127, column: 9)
!516 = !DILocation(line: 126, column: 5, scope: !509)
!517 = !DILocation(line: 127, column: 17, scope: !515, atomGroup: 8, atomRank: 2)
!518 = !DILocation(line: 127, column: 17, scope: !515, atomGroup: 8, atomRank: 1)
!519 = !DILocation(line: 128, column: 19, scope: !520)
!520 = distinct !DILexicalBlock(scope: !515, file: !89, line: 127, column: 23)
!521 = !DILocation(line: 128, column: 9, scope: !520)
!522 = !DILocation(line: 129, column: 17, scope: !520, atomGroup: 9, atomRank: 1)
!523 = !DILocation(line: 130, column: 5, scope: !520)
!524 = !DILocation(line: 131, column: 1, scope: !491, atomGroup: 10, atomRank: 1)
!525 = !DISubprogram(name: "MsgWin_Term", scope: !14, file: !14, line: 117, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!526 = !DISubprogram(name: "IconWin_Term", scope: !14, file: !14, line: 125, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!527 = !DISubprogram(name: "Flash_Destroy", scope: !14, file: !14, line: 100, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!528 = !DISubroutineType(types: !529)
!529 = !{null, !476}
!530 = !DISubprogram(name: "Heap_Free", scope: !14, file: !14, line: 91, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!531 = !DISubroutineType(types: !532)
!532 = !{null, !462}
!533 = distinct !DISubprogram(name: "UbMenu_Draw", scope: !89, file: !89, line: 134, type: !197, scopeLine: 134, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !534, keyInstructions: true)
!534 = !{!535, !541, !550, !554, !556}
!535 = !DILocalVariable(name: "ref", scope: !533, file: !89, line: 135, type: !536)
!536 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !14, line: 35, baseType: !537)
!537 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !14, line: 32, size: 64, elements: !538)
!538 = !{!539, !540}
!539 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !537, file: !14, line: 33, baseType: !19, size: 32)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !537, file: !14, line: 34, baseType: !19, size: 32, offset: 32)
!541 = !DILocalVariable(name: "uv", scope: !533, file: !89, line: 136, type: !542)
!542 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !14, line: 44, baseType: !543)
!543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !14, line: 38, size: 160, elements: !544)
!544 = !{!545, !546, !547, !548, !549}
!545 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !543, file: !14, line: 39, baseType: !19, size: 32)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !543, file: !14, line: 40, baseType: !19, size: 32, offset: 32)
!547 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !543, file: !14, line: 41, baseType: !19, size: 32, offset: 64)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !543, file: !14, line: 42, baseType: !19, size: 32, offset: 96)
!549 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !543, file: !14, line: 43, baseType: !19, size: 32, offset: 128)
!550 = !DILocalVariable(name: "name", scope: !533, file: !89, line: 137, type: !551)
!551 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 512, elements: !552)
!552 = !{!553}
!553 = !DISubrange(count: 64)
!554 = !DILocalVariable(name: "flash", scope: !533, file: !89, line: 138, type: !555)
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 32)
!556 = !DILocalVariable(name: "i", scope: !533, file: !89, line: 139, type: !19)
!557 = distinct !DIAssignID()
!558 = !DILocation(line: 0, scope: !533)
!559 = distinct !DIAssignID()
!560 = distinct !DIAssignID()
!561 = !DILocation(line: 135, column: 5, scope: !533)
!562 = !DILocation(line: 136, column: 5, scope: !533)
!563 = !DILocation(line: 137, column: 5, scope: !533)
!564 = !DILocation(line: 141, column: 24, scope: !533)
!565 = !DILocation(line: 141, column: 33, scope: !533)
!566 = !DILocation(line: 141, column: 5, scope: !533)
!567 = !DILocation(line: 142, column: 14, scope: !533)
!568 = !DILocation(line: 142, column: 23, scope: !533)
!569 = !DILocation(line: 144, column: 9, scope: !570)
!570 = distinct !DILexicalBlock(scope: !571, file: !89, line: 143, column: 29)
!571 = distinct !DILexicalBlock(scope: !533, file: !89, line: 143, column: 5)
!572 = !DILocation(line: 145, column: 39, scope: !570)
!573 = !DILocation(line: 145, column: 48, scope: !570)
!574 = !DILocation(line: 145, column: 38, scope: !570)
!575 = !DILocation(line: 145, column: 9, scope: !570)
!576 = !DILocation(line: 146, column: 9, scope: !570)
!577 = !DILocation(line: 147, column: 13, scope: !578)
!578 = distinct !DILexicalBlock(scope: !570, file: !89, line: 147, column: 13)
!579 = !DILocation(line: 147, column: 22, scope: !578)
!580 = !DILocation(line: 147, column: 29, scope: !578, atomGroup: 5, atomRank: 2)
!581 = !DILocation(line: 147, column: 29, scope: !578, atomGroup: 5, atomRank: 1)
!582 = !DILocation(line: 148, column: 51, scope: !583)
!583 = distinct !DILexicalBlock(scope: !578, file: !89, line: 147, column: 35)
!584 = !DILocation(line: 148, column: 41, scope: !583)
!585 = !DILocation(line: 148, column: 13, scope: !583)
!586 = !DILocation(line: 149, column: 9, scope: !583)
!587 = !DILocation(line: 150, column: 13, scope: !588)
!588 = distinct !DILexicalBlock(scope: !578, file: !89, line: 149, column: 16)
!589 = !DILocation(line: 147, column: 29, scope: !578, atomGroup: 78, atomRank: 2)
!590 = !DILocation(line: 147, column: 29, scope: !578, atomGroup: 78, atomRank: 1)
!591 = !DILocation(line: 148, column: 42, scope: !583)
!592 = !DILocation(line: 153, column: 13, scope: !533)
!593 = !DILocation(line: 153, column: 22, scope: !533)
!594 = !DILocation(line: 153, column: 32, scope: !533, atomGroup: 8, atomRank: 2)
!595 = !DILocation(line: 153, column: 11, scope: !533, atomGroup: 8, atomRank: 1)
!596 = distinct !DIAssignID()
!597 = !DILocation(line: 154, column: 8, scope: !533)
!598 = !DILocation(line: 154, column: 11, scope: !533, atomGroup: 9, atomRank: 1)
!599 = distinct !DIAssignID()
!600 = !DILocation(line: 155, column: 19, scope: !533, atomGroup: 10, atomRank: 2)
!601 = !DILocation(line: 155, column: 8, scope: !533)
!602 = !DILocation(line: 155, column: 11, scope: !533, atomGroup: 10, atomRank: 1)
!603 = distinct !DIAssignID()
!604 = !DILocation(line: 156, column: 8, scope: !533)
!605 = !DILocation(line: 156, column: 11, scope: !533, atomGroup: 11, atomRank: 1)
!606 = distinct !DIAssignID()
!607 = !DILocation(line: 157, column: 5, scope: !533)
!608 = !DILocation(line: 158, column: 5, scope: !533)
!609 = !DILocation(line: 159, column: 5, scope: !533)
!610 = !DILocation(line: 159, column: 14, scope: !533)
!611 = !DILocation(line: 159, column: 24, scope: !533)
!612 = !DILocation(line: 159, column: 24, scope: !533, atomGroup: 12, atomRank: 2)
!613 = !DILocation(line: 159, column: 24, scope: !533, atomGroup: 12, atomRank: 1)
!614 = !DILocation(line: 161, column: 15, scope: !615, atomGroup: 16, atomRank: 1)
!615 = distinct !DILexicalBlock(scope: !616, file: !89, line: 160, column: 29)
!616 = distinct !DILexicalBlock(scope: !533, file: !89, line: 160, column: 5)
!617 = distinct !DIAssignID()
!618 = !DILocation(line: 161, column: 26, scope: !615, atomGroup: 17, atomRank: 1)
!619 = distinct !DIAssignID()
!620 = !DILocation(line: 161, column: 44, scope: !615, atomGroup: 18, atomRank: 1)
!621 = distinct !DIAssignID()
!622 = !DILocation(line: 161, column: 59, scope: !615, atomGroup: 19, atomRank: 1)
!623 = distinct !DIAssignID()
!624 = !DILocation(line: 166, column: 9, scope: !615)
!625 = !DILocation(line: 167, column: 9, scope: !615)
!626 = !DILocation(line: 168, column: 9, scope: !615)
!627 = !DILocation(line: 169, column: 9, scope: !615)
!628 = !DILocation(line: 170, column: 9, scope: !615)
!629 = !DILocation(line: 161, column: 15, scope: !615, atomGroup: 83, atomRank: 1)
!630 = !DILocation(line: 161, column: 26, scope: !615, atomGroup: 84, atomRank: 1)
!631 = !DILocation(line: 161, column: 44, scope: !615, atomGroup: 85, atomRank: 1)
!632 = !DILocation(line: 161, column: 59, scope: !615, atomGroup: 86, atomRank: 1)
!633 = !DILocation(line: 161, column: 15, scope: !615, atomGroup: 92, atomRank: 1)
!634 = !DILocation(line: 161, column: 26, scope: !615, atomGroup: 93, atomRank: 1)
!635 = !DILocation(line: 161, column: 44, scope: !615, atomGroup: 94, atomRank: 1)
!636 = !DILocation(line: 161, column: 59, scope: !615, atomGroup: 95, atomRank: 1)
!637 = !DILocation(line: 162, column: 20, scope: !638, atomGroup: 96, atomRank: 1)
!638 = distinct !DILexicalBlock(scope: !615, file: !89, line: 162, column: 13)
!639 = distinct !DIAssignID()
!640 = !DILocation(line: 164, column: 30, scope: !641, atomGroup: 97, atomRank: 1)
!641 = distinct !DILexicalBlock(scope: !638, file: !89, line: 162, column: 47)
!642 = distinct !DIAssignID()
!643 = distinct !DIAssignID()
!644 = !DILocation(line: 164, column: 63, scope: !641, atomGroup: 98, atomRank: 1)
!645 = distinct !DIAssignID()
!646 = !DILocation(line: 165, column: 9, scope: !641)
!647 = !DILocation(line: 161, column: 15, scope: !615, atomGroup: 101, atomRank: 1)
!648 = !DILocation(line: 161, column: 26, scope: !615, atomGroup: 102, atomRank: 1)
!649 = !DILocation(line: 161, column: 44, scope: !615, atomGroup: 103, atomRank: 1)
!650 = !DILocation(line: 161, column: 59, scope: !615, atomGroup: 104, atomRank: 1)
!651 = !DILocation(line: 173, column: 21, scope: !652)
!652 = distinct !DILexicalBlock(scope: !653, file: !89, line: 172, column: 29)
!653 = distinct !DILexicalBlock(scope: !533, file: !89, line: 172, column: 5)
!654 = !DILocation(line: 173, column: 30, scope: !652)
!655 = !DILocation(line: 173, column: 20, scope: !652)
!656 = !DILocation(line: 173, column: 9, scope: !652)
!657 = !DILocation(line: 175, column: 5, scope: !533)
!658 = !DILocation(line: 176, column: 23, scope: !533)
!659 = !DILocation(line: 176, column: 32, scope: !533)
!660 = !DILocation(line: 176, column: 5, scope: !533)
!661 = !DILocation(line: 177, column: 1, scope: !533)
!662 = !DILocation(line: 177, column: 1, scope: !533, atomGroup: 33, atomRank: 1)
!663 = !DISubprogram(name: "Sprite_DrawPicture", scope: !14, file: !14, line: 93, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{null, !462, !19, !19, !19}
!666 = !DISubprogram(name: "Flash_FindLabel", scope: !14, file: !14, line: 105, type: !667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubroutineType(types: !668)
!668 = !{null, !476, !669, !669, !670}
!669 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !91, size: 64)
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !536, size: 64)
!671 = !DISubprogram(name: "FlashAnim_Blink", scope: !14, file: !14, line: 110, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!672 = !DISubroutineType(types: !673)
!673 = !{null, !476, !670, !469, !19}
!674 = !DISubprogram(name: "FlashAnim_Talk", scope: !14, file: !14, line: 111, type: !672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !14, file: !14, line: 112, type: !676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !476, !670, !19}
!678 = !DISubprogram(name: "Flash_ClipSetUv", scope: !14, file: !14, line: 108, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !476, !670, !681}
!681 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !542, size: 64)
!682 = !DISubprogram(name: "sprintf", scope: !14, file: !14, line: 87, type: !683, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!683 = !DISubroutineType(types: !684)
!684 = !{!19, !669, !685, null}
!685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !686, size: 64)
!686 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !91)
!687 = !DISubprogram(name: "Flash_Draw", scope: !14, file: !14, line: 102, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubprogram(name: "IconWin_Draw", scope: !14, file: !14, line: 124, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!689 = !DISubprogram(name: "MsgWin_Draw", scope: !14, file: !14, line: 118, type: !690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!690 = !DISubroutineType(types: !691)
!691 = !{null, !19, !19, !19}
!692 = distinct !DISubprogram(name: "UbMenu_Update", scope: !89, file: !89, line: 180, type: !197, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !693, keyInstructions: true)
!693 = !{!694}
!694 = !DILocalVariable(name: "i", scope: !692, file: !89, line: 181, type: !19)
!695 = !DILocation(line: 183, column: 9, scope: !696)
!696 = distinct !DILexicalBlock(scope: !692, file: !89, line: 183, column: 9)
!697 = !DILocation(line: 183, column: 20, scope: !696)
!698 = !DILocation(line: 183, column: 26, scope: !696)
!699 = !DILocation(line: 183, column: 26, scope: !696, atomGroup: 1, atomRank: 2)
!700 = !DILocation(line: 183, column: 26, scope: !696, atomGroup: 1, atomRank: 1)
!701 = !DILocation(line: 186, column: 9, scope: !702)
!702 = distinct !DILexicalBlock(scope: !692, file: !89, line: 186, column: 9)
!703 = !DILocation(line: 186, column: 18, scope: !702)
!704 = !DILocation(line: 186, column: 24, scope: !702, atomGroup: 3, atomRank: 2)
!705 = !DILocation(line: 186, column: 24, scope: !702, atomGroup: 3, atomRank: 1)
!706 = !DILocation(line: 187, column: 23, scope: !707, atomGroup: 4, atomRank: 2)
!707 = distinct !DILexicalBlock(scope: !702, file: !89, line: 186, column: 29)
!708 = !DILocation(line: 187, column: 23, scope: !707, atomGroup: 4, atomRank: 1)
!709 = !DILocation(line: 189, column: 10, scope: !710)
!710 = distinct !DILexicalBlock(scope: !692, file: !89, line: 189, column: 9)
!711 = !DILocation(line: 188, column: 5, scope: !707)
!712 = !DILocation(line: 189, column: 19, scope: !710)
!713 = !DILocation(line: 189, column: 25, scope: !710)
!714 = !DILocation(line: 189, column: 25, scope: !710, atomGroup: 5, atomRank: 2)
!715 = !DILocation(line: 189, column: 30, scope: !710, atomGroup: 5, atomRank: 1)
!716 = !DILocation(line: 189, column: 47, scope: !710)
!717 = !DILocation(line: 189, column: 57, scope: !710, atomGroup: 6, atomRank: 2)
!718 = !DILocation(line: 189, column: 30, scope: !710, atomGroup: 6, atomRank: 1)
!719 = !DILocation(line: 190, column: 13, scope: !720)
!720 = distinct !DILexicalBlock(scope: !721, file: !89, line: 190, column: 13)
!721 = distinct !DILexicalBlock(scope: !710, file: !89, line: 189, column: 62)
!722 = !DILocation(line: 190, column: 30, scope: !720, atomGroup: 7, atomRank: 2)
!723 = !DILocation(line: 195, column: 24, scope: !724)
!724 = distinct !DILexicalBlock(scope: !725, file: !89, line: 194, column: 29)
!725 = distinct !DILexicalBlock(scope: !692, file: !89, line: 194, column: 5)
!726 = !DILocation(line: 190, column: 30, scope: !720, atomGroup: 7, atomRank: 1)
!727 = !DILocation(line: 191, column: 43, scope: !728)
!728 = distinct !DILexicalBlock(scope: !720, file: !89, line: 190, column: 36)
!729 = !DILocation(line: 191, column: 56, scope: !728)
!730 = !DILocation(line: 191, column: 34, scope: !728)
!731 = !DILocation(line: 191, column: 63, scope: !728, atomGroup: 8, atomRank: 2)
!732 = !DILocation(line: 191, column: 22, scope: !728)
!733 = !DILocation(line: 191, column: 32, scope: !728, atomGroup: 8, atomRank: 1)
!734 = !DILocation(line: 191, column: 72, scope: !735)
!735 = distinct !DILexicalBlock(scope: !728, file: !89, line: 191, column: 72)
!736 = !DILocation(line: 191, column: 81, scope: !735)
!737 = !DILocation(line: 191, column: 94, scope: !735)
!738 = !DILocation(line: 191, scope: !735)
!739 = !DILocation(line: 191, column: 106, scope: !735, atomGroup: 9, atomRank: 1)
!740 = !DILocation(line: 191, scope: !735, atomGroup: 11, atomRank: 1)
!741 = !DILocation(line: 191, column: 222, scope: !728)
!742 = !DILocation(line: 191, column: 231, scope: !728)
!743 = !DILocation(line: 191, column: 259, scope: !728)
!744 = !DILocation(line: 191, column: 199, scope: !728)
!745 = !DILocation(line: 192, column: 9, scope: !728)
!746 = !DILocation(line: 0, scope: !692)
!747 = !DILocation(line: 195, column: 33, scope: !724)
!748 = !DILocation(line: 195, column: 23, scope: !724)
!749 = !DILocation(line: 195, column: 9, scope: !724)
!750 = !DILocation(line: 197, column: 1, scope: !692, atomGroup: 18, atomRank: 1)
!751 = !DISubprogram(name: "Voice_GetStat", scope: !14, file: !14, line: 126, type: !752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!752 = !DISubroutineType(types: !753)
!753 = !{!19, !19}
!754 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !14, file: !14, line: 127, type: !755, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!755 = !DISubroutineType(types: !756)
!756 = !{null, !462, !19, !19}
!757 = !DISubprogram(name: "Flash_Advance", scope: !14, file: !14, line: 101, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!758 = distinct !DISubprogram(name: "UbMenu_UpdateVoice", scope: !89, file: !89, line: 214, type: !197, scopeLine: 214, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!759 = !DILocation(line: 215, column: 9, scope: !760)
!760 = distinct !DILexicalBlock(scope: !758, file: !89, line: 215, column: 9)
!761 = !DILocation(line: 215, column: 20, scope: !760)
!762 = !DILocation(line: 215, column: 26, scope: !760)
!763 = !DILocation(line: 215, column: 26, scope: !760, atomGroup: 1, atomRank: 2)
!764 = !DILocation(line: 215, column: 26, scope: !760, atomGroup: 1, atomRank: 1)
!765 = !DILocation(line: 218, column: 9, scope: !766)
!766 = distinct !DILexicalBlock(scope: !758, file: !89, line: 218, column: 9)
!767 = !DILocation(line: 218, column: 18, scope: !766)
!768 = !DILocation(line: 218, column: 28, scope: !766, atomGroup: 3, atomRank: 2)
!769 = !DILocation(line: 218, column: 28, scope: !766, atomGroup: 3, atomRank: 1)
!770 = !DILocation(line: 219, column: 22, scope: !771)
!771 = distinct !DILexicalBlock(scope: !772, file: !89, line: 219, column: 13)
!772 = distinct !DILexicalBlock(scope: !766, file: !89, line: 218, column: 34)
!773 = !DILocation(line: 219, column: 29, scope: !771, atomGroup: 4, atomRank: 2)
!774 = !DILocation(line: 219, column: 29, scope: !771, atomGroup: 4, atomRank: 1)
!775 = !DILocation(line: 222, column: 22, scope: !776)
!776 = distinct !DILexicalBlock(scope: !772, file: !89, line: 222, column: 13)
!777 = !DILocation(line: 222, column: 32, scope: !776, atomGroup: 6, atomRank: 2)
!778 = !DILocation(line: 222, column: 38, scope: !776, atomGroup: 6, atomRank: 1)
!779 = !DILocation(line: 222, column: 41, scope: !776)
!780 = !DILocation(line: 222, column: 58, scope: !776, atomGroup: 7, atomRank: 2)
!781 = !DILocation(line: 233, column: 13, scope: !758)
!782 = !DILocation(line: 222, column: 63, scope: !776, atomGroup: 7, atomRank: 1)
!783 = !DILocation(line: 223, column: 22, scope: !776)
!784 = !DILocation(line: 223, column: 41, scope: !776)
!785 = !DILocation(line: 223, column: 29, scope: !776, atomGroup: 8, atomRank: 2)
!786 = !DILocation(line: 222, column: 63, scope: !776, atomGroup: 8, atomRank: 1)
!787 = !DILocation(line: 224, column: 25, scope: !788)
!788 = distinct !DILexicalBlock(scope: !789, file: !89, line: 224, column: 17)
!789 = distinct !DILexicalBlock(scope: !776, file: !89, line: 223, column: 53)
!790 = !DILocation(line: 224, column: 37, scope: !788)
!791 = !DILocation(line: 224, column: 37, scope: !788, atomGroup: 9, atomRank: 2)
!792 = !DILocation(line: 224, column: 37, scope: !788, atomGroup: 9, atomRank: 1)
!793 = !DILocation(line: 225, column: 17, scope: !794)
!794 = distinct !DILexicalBlock(scope: !788, file: !89, line: 224, column: 51)
!795 = !DILocation(line: 226, column: 17, scope: !794)
!796 = !DILocation(line: 226, column: 26, scope: !794)
!797 = !DILocation(line: 226, column: 36, scope: !794, atomGroup: 10, atomRank: 1)
!798 = !DILocation(line: 227, column: 13, scope: !794)
!799 = !DILocation(line: 231, column: 28, scope: !800, atomGroup: 12, atomRank: 1)
!800 = distinct !DILexicalBlock(scope: !766, file: !89, line: 230, column: 12)
!801 = !DILocation(line: 233, column: 22, scope: !758)
!802 = !DILocation(line: 233, column: 22, scope: !758, atomGroup: 13, atomRank: 2)
!803 = !DILocation(line: 233, column: 5, scope: !758, atomGroup: 13, atomRank: 1)
!804 = !DILocation(line: 235, column: 18, scope: !805)
!805 = distinct !DILexicalBlock(scope: !758, file: !89, line: 233, column: 30)
!806 = !DILocation(line: 235, column: 28, scope: !805, atomGroup: 14, atomRank: 1)
!807 = !DILocation(line: 235, column: 35, scope: !805)
!808 = !DILocation(line: 235, column: 44, scope: !805)
!809 = !DILocation(line: 235, column: 51, scope: !805, atomGroup: 15, atomRank: 1)
!810 = !DILocation(line: 236, column: 9, scope: !805)
!811 = !DILocation(line: 236, column: 18, scope: !805)
!812 = !DILocation(line: 236, column: 25, scope: !805, atomGroup: 16, atomRank: 1)
!813 = !DILocation(line: 237, column: 32, scope: !805)
!814 = !DILocation(line: 237, column: 41, scope: !805)
!815 = !DILocation(line: 237, column: 69, scope: !805)
!816 = !DILocation(line: 237, column: 9, scope: !805)
!817 = !DILocation(line: 238, column: 9, scope: !805, atomGroup: 17, atomRank: 1)
!818 = !DILocation(line: 240, column: 18, scope: !805)
!819 = !DILocation(line: 240, column: 28, scope: !805, atomGroup: 18, atomRank: 1)
!820 = !DILocation(line: 240, column: 35, scope: !805)
!821 = !DILocation(line: 240, column: 44, scope: !805)
!822 = !DILocation(line: 240, column: 51, scope: !805, atomGroup: 19, atomRank: 1)
!823 = !DILocation(line: 241, column: 9, scope: !805)
!824 = !DILocation(line: 241, column: 18, scope: !805)
!825 = !DILocation(line: 241, column: 25, scope: !805, atomGroup: 20, atomRank: 1)
!826 = !DILocation(line: 242, column: 32, scope: !805)
!827 = !DILocation(line: 242, column: 41, scope: !805)
!828 = !DILocation(line: 242, column: 69, scope: !805)
!829 = !DILocation(line: 242, column: 9, scope: !805)
!830 = !DILocation(line: 243, column: 9, scope: !805, atomGroup: 21, atomRank: 1)
!831 = !DILocation(line: 245, column: 18, scope: !805)
!832 = !DILocation(line: 245, column: 28, scope: !805, atomGroup: 22, atomRank: 1)
!833 = !DILocation(line: 245, column: 35, scope: !805)
!834 = !DILocation(line: 245, column: 44, scope: !805)
!835 = !DILocation(line: 245, column: 51, scope: !805, atomGroup: 23, atomRank: 1)
!836 = !DILocation(line: 246, column: 32, scope: !805)
!837 = !DILocation(line: 246, column: 41, scope: !805)
!838 = !DILocation(line: 246, column: 69, scope: !805)
!839 = !DILocation(line: 246, column: 9, scope: !805)
!840 = !DILocation(line: 247, column: 9, scope: !805)
!841 = !DILocation(line: 247, column: 18, scope: !805)
!842 = !DILocation(line: 247, column: 24, scope: !805)
!843 = !DILocation(line: 247, column: 24, scope: !805, atomGroup: 24, atomRank: 2)
!844 = !DILocation(line: 247, column: 24, scope: !805, atomGroup: 24, atomRank: 1)
!845 = !DILocation(line: 248, column: 9, scope: !805, atomGroup: 25, atomRank: 1)
!846 = !DILocation(line: 250, column: 18, scope: !805)
!847 = !DILocation(line: 250, column: 28, scope: !805, atomGroup: 26, atomRank: 1)
!848 = !DILocation(line: 250, column: 35, scope: !805)
!849 = !DILocation(line: 250, column: 44, scope: !805)
!850 = !DILocation(line: 250, column: 51, scope: !805, atomGroup: 27, atomRank: 1)
!851 = !DILocation(line: 251, column: 32, scope: !805)
!852 = !DILocation(line: 251, column: 41, scope: !805)
!853 = !DILocation(line: 251, column: 69, scope: !805)
!854 = !DILocation(line: 251, column: 9, scope: !805)
!855 = !DILocation(line: 252, column: 9, scope: !805)
!856 = !DILocation(line: 252, column: 18, scope: !805)
!857 = !DILocation(line: 252, column: 25, scope: !805, atomGroup: 28, atomRank: 1)
!858 = !DILocation(line: 253, column: 9, scope: !805, atomGroup: 29, atomRank: 1)
!859 = !DILocation(line: 255, column: 18, scope: !805)
!860 = !DILocation(line: 255, column: 28, scope: !805, atomGroup: 30, atomRank: 1)
!861 = !DILocation(line: 255, column: 35, scope: !805)
!862 = !DILocation(line: 255, column: 44, scope: !805)
!863 = !DILocation(line: 255, column: 51, scope: !805, atomGroup: 31, atomRank: 1)
!864 = !DILocation(line: 256, column: 32, scope: !805)
!865 = !DILocation(line: 256, column: 41, scope: !805)
!866 = !DILocation(line: 256, column: 69, scope: !805)
!867 = !DILocation(line: 256, column: 9, scope: !805)
!868 = !DILocation(line: 257, column: 9, scope: !805)
!869 = !DILocation(line: 257, column: 18, scope: !805)
!870 = !DILocation(line: 257, column: 24, scope: !805)
!871 = !DILocation(line: 257, column: 24, scope: !805, atomGroup: 32, atomRank: 2)
!872 = !DILocation(line: 257, column: 24, scope: !805, atomGroup: 32, atomRank: 1)
!873 = !DILocation(line: 258, column: 9, scope: !805, atomGroup: 33, atomRank: 1)
!874 = !DILocation(line: 260, column: 18, scope: !805)
!875 = !DILocation(line: 260, column: 28, scope: !805, atomGroup: 34, atomRank: 1)
!876 = !DILocation(line: 260, column: 36, scope: !805)
!877 = !DILocation(line: 260, column: 45, scope: !805)
!878 = !DILocation(line: 260, column: 52, scope: !805, atomGroup: 35, atomRank: 1)
!879 = !DILocation(line: 261, column: 32, scope: !805)
!880 = !DILocation(line: 261, column: 41, scope: !805)
!881 = !DILocation(line: 261, column: 69, scope: !805)
!882 = !DILocation(line: 261, column: 9, scope: !805)
!883 = !DILocation(line: 262, column: 9, scope: !805)
!884 = !DILocation(line: 262, column: 18, scope: !805)
!885 = !DILocation(line: 262, column: 24, scope: !805)
!886 = !DILocation(line: 262, column: 24, scope: !805, atomGroup: 36, atomRank: 2)
!887 = !DILocation(line: 262, column: 24, scope: !805, atomGroup: 36, atomRank: 1)
!888 = !DILocation(line: 263, column: 9, scope: !805, atomGroup: 37, atomRank: 1)
!889 = !DILocation(line: 265, column: 18, scope: !805)
!890 = !DILocation(line: 265, column: 28, scope: !805, atomGroup: 38, atomRank: 1)
!891 = !DILocation(line: 265, column: 36, scope: !805)
!892 = !DILocation(line: 265, column: 45, scope: !805)
!893 = !DILocation(line: 265, column: 52, scope: !805, atomGroup: 39, atomRank: 1)
!894 = !DILocation(line: 266, column: 32, scope: !805)
!895 = !DILocation(line: 266, column: 41, scope: !805)
!896 = !DILocation(line: 266, column: 69, scope: !805)
!897 = !DILocation(line: 266, column: 9, scope: !805)
!898 = !DILocation(line: 267, column: 9, scope: !805)
!899 = !DILocation(line: 267, column: 18, scope: !805)
!900 = !DILocation(line: 267, column: 24, scope: !805)
!901 = !DILocation(line: 267, column: 24, scope: !805, atomGroup: 40, atomRank: 2)
!902 = !DILocation(line: 267, column: 24, scope: !805, atomGroup: 40, atomRank: 1)
!903 = !DILocation(line: 268, column: 9, scope: !805, atomGroup: 41, atomRank: 1)
!904 = !DILocation(line: 270, column: 18, scope: !805)
!905 = !DILocation(line: 270, column: 28, scope: !805, atomGroup: 42, atomRank: 1)
!906 = !DILocation(line: 270, column: 36, scope: !805)
!907 = !DILocation(line: 270, column: 45, scope: !805)
!908 = !DILocation(line: 270, column: 52, scope: !805, atomGroup: 43, atomRank: 1)
!909 = !DILocation(line: 271, column: 32, scope: !805)
!910 = !DILocation(line: 271, column: 41, scope: !805)
!911 = !DILocation(line: 271, column: 69, scope: !805)
!912 = !DILocation(line: 271, column: 9, scope: !805)
!913 = !DILocation(line: 272, column: 9, scope: !805)
!914 = !DILocation(line: 272, column: 18, scope: !805)
!915 = !DILocation(line: 272, column: 25, scope: !805, atomGroup: 44, atomRank: 1)
!916 = !DILocation(line: 273, column: 9, scope: !805, atomGroup: 45, atomRank: 1)
!917 = !DILocation(line: 275, column: 18, scope: !805)
!918 = !DILocation(line: 275, column: 28, scope: !805, atomGroup: 46, atomRank: 1)
!919 = !DILocation(line: 275, column: 36, scope: !805)
!920 = !DILocation(line: 275, column: 45, scope: !805)
!921 = !DILocation(line: 275, column: 52, scope: !805, atomGroup: 47, atomRank: 1)
!922 = !DILocation(line: 276, column: 32, scope: !805)
!923 = !DILocation(line: 276, column: 41, scope: !805)
!924 = !DILocation(line: 276, column: 69, scope: !805)
!925 = !DILocation(line: 276, column: 9, scope: !805)
!926 = !DILocation(line: 277, column: 9, scope: !805)
!927 = !DILocation(line: 277, column: 18, scope: !805)
!928 = !DILocation(line: 277, column: 25, scope: !805, atomGroup: 48, atomRank: 1)
!929 = !DILocation(line: 278, column: 9, scope: !805, atomGroup: 49, atomRank: 1)
!930 = !DILocation(line: 280, column: 18, scope: !805)
!931 = !DILocation(line: 280, column: 28, scope: !805, atomGroup: 50, atomRank: 1)
!932 = !DILocation(line: 280, column: 36, scope: !805)
!933 = !DILocation(line: 280, column: 45, scope: !805)
!934 = !DILocation(line: 280, column: 52, scope: !805, atomGroup: 51, atomRank: 1)
!935 = !DILocation(line: 281, column: 32, scope: !805)
!936 = !DILocation(line: 281, column: 41, scope: !805)
!937 = !DILocation(line: 281, column: 69, scope: !805)
!938 = !DILocation(line: 281, column: 9, scope: !805)
!939 = !DILocation(line: 282, column: 9, scope: !805)
!940 = !DILocation(line: 282, column: 18, scope: !805)
!941 = !DILocation(line: 282, column: 24, scope: !805)
!942 = !DILocation(line: 282, column: 24, scope: !805, atomGroup: 52, atomRank: 2)
!943 = !DILocation(line: 282, column: 24, scope: !805, atomGroup: 52, atomRank: 1)
!944 = !DILocation(line: 283, column: 9, scope: !805, atomGroup: 53, atomRank: 1)
!945 = !DILocation(line: 285, column: 18, scope: !805)
!946 = !DILocation(line: 285, column: 28, scope: !805, atomGroup: 54, atomRank: 1)
!947 = !DILocation(line: 285, column: 36, scope: !805)
!948 = !DILocation(line: 285, column: 45, scope: !805)
!949 = !DILocation(line: 285, column: 52, scope: !805, atomGroup: 55, atomRank: 1)
!950 = !DILocation(line: 286, column: 32, scope: !805)
!951 = !DILocation(line: 286, column: 41, scope: !805)
!952 = !DILocation(line: 286, column: 69, scope: !805)
!953 = !DILocation(line: 286, column: 9, scope: !805)
!954 = !DILocation(line: 287, column: 9, scope: !805)
!955 = !DILocation(line: 287, column: 18, scope: !805)
!956 = !DILocation(line: 287, column: 24, scope: !805)
!957 = !DILocation(line: 287, column: 24, scope: !805, atomGroup: 56, atomRank: 2)
!958 = !DILocation(line: 287, column: 24, scope: !805, atomGroup: 56, atomRank: 1)
!959 = !DILocation(line: 288, column: 9, scope: !805, atomGroup: 57, atomRank: 1)
!960 = !DILocation(line: 290, column: 18, scope: !805)
!961 = !DILocation(line: 290, column: 28, scope: !805, atomGroup: 58, atomRank: 1)
!962 = !DILocation(line: 290, column: 36, scope: !805)
!963 = !DILocation(line: 290, column: 45, scope: !805)
!964 = !DILocation(line: 290, column: 52, scope: !805, atomGroup: 59, atomRank: 1)
!965 = !DILocation(line: 291, column: 32, scope: !805)
!966 = !DILocation(line: 291, column: 41, scope: !805)
!967 = !DILocation(line: 291, column: 69, scope: !805)
!968 = !DILocation(line: 291, column: 9, scope: !805)
!969 = !DILocation(line: 292, column: 9, scope: !805)
!970 = !DILocation(line: 292, column: 18, scope: !805)
!971 = !DILocation(line: 292, column: 24, scope: !805)
!972 = !DILocation(line: 292, column: 24, scope: !805, atomGroup: 60, atomRank: 2)
!973 = !DILocation(line: 292, column: 24, scope: !805, atomGroup: 60, atomRank: 1)
!974 = !DILocation(line: 293, column: 9, scope: !805, atomGroup: 61, atomRank: 1)
!975 = !DILocation(line: 297, column: 9, scope: !805)
!976 = !DILocation(line: 298, column: 9, scope: !805)
!977 = !DILocation(line: 298, column: 18, scope: !805)
!978 = !DILocation(line: 298, column: 25, scope: !805, atomGroup: 62, atomRank: 1)
!979 = !DILocation(line: 299, column: 9, scope: !805, atomGroup: 63, atomRank: 1)
!980 = !DILocation(line: 301, column: 27, scope: !758)
!981 = !DILocation(line: 301, column: 36, scope: !758)
!982 = !DILocation(line: 301, column: 36, scope: !758, atomGroup: 64, atomRank: 2)
!983 = !DILocation(line: 301, column: 14, scope: !758)
!984 = !DILocation(line: 301, column: 25, scope: !758, atomGroup: 64, atomRank: 1)
!985 = !DILocation(line: 302, column: 1, scope: !758)
!986 = !DILocation(line: 302, column: 1, scope: !758, atomGroup: 65, atomRank: 1)
!987 = !DISubprogram(name: "ColorFade_StartOut", scope: !14, file: !14, line: 140, type: !988, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!988 = !DISubroutineType(types: !989)
!989 = !{null, !19, !19, !19, !19}
!990 = distinct !DISubprogram(name: "UbMenu_Input", scope: !89, file: !89, line: 305, type: !991, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !993, keyInstructions: true)
!991 = !DISubroutineType(types: !992)
!992 = !{null, !469}
!993 = !{!994, !995, !996, !997, !998}
!994 = !DILocalVariable(name: "result", arg: 1, scope: !990, file: !89, line: 305, type: !469)
!995 = !DILocalVariable(name: "up", scope: !990, file: !89, line: 306, type: !19)
!996 = !DILocalVariable(name: "down", scope: !990, file: !89, line: 307, type: !19)
!997 = !DILocalVariable(name: "confirm", scope: !990, file: !89, line: 308, type: !19)
!998 = !DILocalVariable(name: "cancel", scope: !990, file: !89, line: 309, type: !19)
!999 = distinct !DIAssignID()
!1000 = !DILocalVariable(name: "ref", scope: !1001, file: !89, line: 372, type: !536)
!1001 = distinct !DISubprogram(name: "UbMenu_ClipGoto", scope: !89, file: !89, line: 371, type: !1002, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1004, keyInstructions: true)
!1002 = !DISubroutineType(types: !1003)
!1003 = !{null, !19, !19, !669}
!1004 = !{!1005, !1006, !1007, !1000, !1008, !1009}
!1005 = !DILocalVariable(name: "movie", arg: 1, scope: !1001, file: !89, line: 371, type: !19)
!1006 = !DILocalVariable(name: "level", arg: 2, scope: !1001, file: !89, line: 371, type: !19)
!1007 = !DILocalVariable(name: "label", arg: 3, scope: !1001, file: !89, line: 371, type: !669)
!1008 = !DILocalVariable(name: "name", scope: !1001, file: !89, line: 373, type: !551)
!1009 = !DILocalVariable(name: "flash", scope: !1001, file: !89, line: 374, type: !555)
!1010 = !DILocation(line: 0, scope: !1001, inlinedAt: !1011)
!1011 = distinct !DILocation(line: 341, column: 13, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1013, file: !89, line: 335, column: 26)
!1013 = distinct !DILexicalBlock(scope: !1014, file: !89, line: 335, column: 20)
!1014 = distinct !DILexicalBlock(scope: !1015, file: !89, line: 325, column: 13)
!1015 = distinct !DILexicalBlock(scope: !990, file: !89, line: 323, column: 29)
!1016 = distinct !DIAssignID()
!1017 = distinct !DIAssignID()
!1018 = !DILocation(line: 0, scope: !1001, inlinedAt: !1019)
!1019 = distinct !DILocation(line: 336, column: 13, scope: !1012)
!1020 = distinct !DIAssignID()
!1021 = distinct !DIAssignID()
!1022 = !DILocation(line: 0, scope: !1001, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 331, column: 13, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1014, file: !89, line: 325, column: 17)
!1025 = distinct !DIAssignID()
!1026 = distinct !DIAssignID()
!1027 = !DILocation(line: 0, scope: !1001, inlinedAt: !1028)
!1028 = distinct !DILocation(line: 326, column: 13, scope: !1024)
!1029 = distinct !DIAssignID()
!1030 = distinct !DIAssignID()
!1031 = !DILocation(line: 0, scope: !1001, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 315, column: 9, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1034, file: !89, line: 314, column: 32)
!1034 = distinct !DILexicalBlock(scope: !990, file: !89, line: 314, column: 9)
!1035 = distinct !DIAssignID()
!1036 = !DILocation(line: 0, scope: !990)
!1037 = !DILocation(line: 306, column: 22, scope: !990)
!1038 = !DILocation(line: 306, column: 33, scope: !990, atomGroup: 1, atomRank: 2)
!1039 = !DILocation(line: 307, column: 35, scope: !990, atomGroup: 2, atomRank: 2)
!1040 = !DILocation(line: 308, column: 27, scope: !990)
!1041 = !DILocation(line: 308, column: 39, scope: !990, atomGroup: 3, atomRank: 2)
!1042 = !DILocation(line: 309, column: 38, scope: !990, atomGroup: 4, atomRank: 2)
!1043 = !DILocation(line: 311, column: 11, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !990, file: !89, line: 311, column: 9)
!1045 = !DILocation(line: 311, column: 29, scope: !1044)
!1046 = !DILocation(line: 311, column: 35, scope: !1044)
!1047 = !DILocation(line: 311, column: 35, scope: !1044, atomGroup: 5, atomRank: 2)
!1048 = !DILocation(line: 311, column: 9, scope: !1044, atomGroup: 5, atomRank: 1)
!1049 = !DILocation(line: 314, column: 20, scope: !1034)
!1050 = !DILocation(line: 314, column: 26, scope: !1034)
!1051 = !DILocation(line: 314, column: 26, scope: !1034, atomGroup: 7, atomRank: 2)
!1052 = !DILocation(line: 314, column: 9, scope: !1034, atomGroup: 7, atomRank: 1)
!1053 = !DILocation(line: 372, column: 5, scope: !1001, inlinedAt: !1032)
!1054 = !DILocation(line: 373, column: 5, scope: !1001, inlinedAt: !1032)
!1055 = !DILocation(line: 374, column: 47, scope: !1001, inlinedAt: !1032)
!1056 = !DILocation(line: 376, column: 48, scope: !1001, inlinedAt: !1032)
!1057 = !DILocation(line: 376, column: 39, scope: !1001, inlinedAt: !1032)
!1058 = !DILocation(line: 376, column: 59, scope: !1001, inlinedAt: !1032)
!1059 = !DILocation(line: 376, column: 5, scope: !1001, inlinedAt: !1032)
!1060 = !DILocation(line: 377, column: 21, scope: !1001, inlinedAt: !1032)
!1061 = !DILocation(line: 377, column: 5, scope: !1001, inlinedAt: !1032)
!1062 = !DILocation(line: 378, column: 5, scope: !1001, inlinedAt: !1032)
!1063 = !DILocation(line: 379, column: 1, scope: !1001, inlinedAt: !1032)
!1064 = !DILocation(line: 316, column: 13, scope: !1065)
!1065 = distinct !DILexicalBlock(scope: !1033, file: !89, line: 316, column: 13)
!1066 = !DILocation(line: 316, column: 27, scope: !1065, atomGroup: 8, atomRank: 2)
!1067 = !DILocation(line: 0, scope: !1065)
!1068 = !DILocation(line: 321, column: 9, scope: !1033)
!1069 = !DILocation(line: 321, column: 18, scope: !1033)
!1070 = !DILocation(line: 321, column: 24, scope: !1033)
!1071 = !DILocation(line: 321, column: 24, scope: !1033, atomGroup: 11, atomRank: 2)
!1072 = !DILocation(line: 321, column: 24, scope: !1033, atomGroup: 11, atomRank: 1)
!1073 = !DILocation(line: 323, column: 13, scope: !990)
!1074 = !DILocation(line: 322, column: 5, scope: !1033)
!1075 = !DILocation(line: 323, column: 22, scope: !990)
!1076 = !DILocation(line: 323, column: 22, scope: !990, atomGroup: 12, atomRank: 2)
!1077 = !DILocation(line: 323, column: 5, scope: !990, atomGroup: 12, atomRank: 1)
!1078 = !DILocation(line: 325, column: 13, scope: !1014, atomGroup: 13, atomRank: 2)
!1079 = !DILocation(line: 325, column: 13, scope: !1014, atomGroup: 13, atomRank: 1)
!1080 = !DILocation(line: 372, column: 5, scope: !1001, inlinedAt: !1028)
!1081 = !DILocation(line: 373, column: 5, scope: !1001, inlinedAt: !1028)
!1082 = !DILocation(line: 374, column: 47, scope: !1001, inlinedAt: !1028)
!1083 = !DILocation(line: 376, column: 48, scope: !1001, inlinedAt: !1028)
!1084 = !DILocation(line: 376, column: 39, scope: !1001, inlinedAt: !1028)
!1085 = !DILocation(line: 376, column: 59, scope: !1001, inlinedAt: !1028)
!1086 = !DILocation(line: 376, column: 5, scope: !1001, inlinedAt: !1028)
!1087 = !DILocation(line: 377, column: 21, scope: !1001, inlinedAt: !1028)
!1088 = !DILocation(line: 377, column: 5, scope: !1001, inlinedAt: !1028)
!1089 = !DILocation(line: 378, column: 5, scope: !1001, inlinedAt: !1028)
!1090 = !DILocation(line: 379, column: 1, scope: !1001, inlinedAt: !1028)
!1091 = !DILocation(line: 54, column: 11, scope: !200, inlinedAt: !1092)
!1092 = distinct !DILocation(line: 327, column: 13, scope: !1024)
!1093 = !DILocation(line: 54, column: 20, scope: !200, inlinedAt: !1092)
!1094 = !DILocation(line: 54, column: 33, scope: !200, inlinedAt: !1092)
!1095 = !DILocation(line: 54, column: 9, scope: !200, inlinedAt: !1092)
!1096 = !DILocation(line: 54, column: 9, scope: !200, inlinedAt: !1092, atomGroup: 1, atomRank: 2)
!1097 = !DILocation(line: 54, column: 9, scope: !200, inlinedAt: !1092, atomGroup: 1, atomRank: 1)
!1098 = !DILocation(line: 54, column: 40, scope: !200, inlinedAt: !1092, atomGroup: 2, atomRank: 2)
!1099 = !DILocation(line: 54, column: 40, scope: !200, inlinedAt: !1092, atomGroup: 2, atomRank: 1)
!1100 = !DILocation(line: 55, column: 9, scope: !209, inlinedAt: !1092)
!1101 = !DILocation(line: 55, column: 18, scope: !209, inlinedAt: !1092)
!1102 = !DILocation(line: 55, column: 31, scope: !209, inlinedAt: !1092)
!1103 = !DILocation(line: 55, column: 38, scope: !209, inlinedAt: !1092, atomGroup: 3, atomRank: 1)
!1104 = !DILocation(line: 56, column: 5, scope: !209, inlinedAt: !1092)
!1105 = !DILocation(line: 328, column: 17, scope: !1106)
!1106 = distinct !DILexicalBlock(scope: !1024, file: !89, line: 328, column: 17)
!1107 = !DILocation(line: 328, column: 26, scope: !1106)
!1108 = !DILocation(line: 328, column: 39, scope: !1106)
!1109 = !DILocation(line: 328, column: 46, scope: !1106, atomGroup: 14, atomRank: 2)
!1110 = !DILocation(line: 328, column: 51, scope: !1106, atomGroup: 14, atomRank: 1)
!1111 = !DILocation(line: 54, column: 9, scope: !200, inlinedAt: !1112, atomGroup: 1, atomRank: 1)
!1112 = distinct !DILocation(line: 329, column: 17, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1106, file: !89, line: 328, column: 78)
!1114 = !DILocation(line: 374, column: 38, scope: !1001, inlinedAt: !1023)
!1115 = !DILocation(line: 330, column: 13, scope: !1113)
!1116 = !DILocation(line: 372, column: 5, scope: !1001, inlinedAt: !1023)
!1117 = !DILocation(line: 373, column: 5, scope: !1001, inlinedAt: !1023)
!1118 = !DILocation(line: 374, column: 47, scope: !1001, inlinedAt: !1023)
!1119 = !DILocation(line: 376, column: 48, scope: !1001, inlinedAt: !1023)
!1120 = !DILocation(line: 376, column: 39, scope: !1001, inlinedAt: !1023)
!1121 = !DILocation(line: 376, column: 59, scope: !1001, inlinedAt: !1023)
!1122 = !DILocation(line: 376, column: 5, scope: !1001, inlinedAt: !1023)
!1123 = !DILocation(line: 377, column: 21, scope: !1001, inlinedAt: !1023)
!1124 = !DILocation(line: 377, column: 5, scope: !1001, inlinedAt: !1023)
!1125 = !DILocation(line: 378, column: 5, scope: !1001, inlinedAt: !1023)
!1126 = !DILocation(line: 379, column: 1, scope: !1001, inlinedAt: !1023)
!1127 = !DILocation(line: 332, column: 34, scope: !1024)
!1128 = !DILocation(line: 332, column: 43, scope: !1024)
!1129 = !DILocation(line: 332, column: 56, scope: !1024)
!1130 = !DILocation(line: 332, column: 63, scope: !1024, atomGroup: 16, atomRank: 2)
!1131 = !DILocation(line: 332, column: 22, scope: !1024)
!1132 = !DILocation(line: 332, column: 32, scope: !1024, atomGroup: 16, atomRank: 1)
!1133 = !DILocation(line: 332, column: 72, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1024, file: !89, line: 332, column: 72)
!1135 = !DILocation(line: 332, column: 81, scope: !1134)
!1136 = !DILocation(line: 332, column: 94, scope: !1134)
!1137 = !DILocation(line: 332, scope: !1134)
!1138 = !DILocation(line: 332, column: 106, scope: !1134, atomGroup: 17, atomRank: 1)
!1139 = !DILocation(line: 332, scope: !1134, atomGroup: 19, atomRank: 1)
!1140 = !DILocation(line: 332, column: 222, scope: !1024)
!1141 = !DILocation(line: 332, column: 231, scope: !1024)
!1142 = !DILocation(line: 332, column: 259, scope: !1024)
!1143 = !DILocation(line: 332, column: 199, scope: !1024)
!1144 = !DILocation(line: 333, column: 13, scope: !1024)
!1145 = !DILocation(line: 334, column: 13, scope: !1024)
!1146 = !DILocation(line: 334, column: 22, scope: !1024)
!1147 = !DILocation(line: 334, column: 27, scope: !1024, atomGroup: 21, atomRank: 1)
!1148 = !DILocation(line: 335, column: 9, scope: !1024)
!1149 = !DILocation(line: 335, column: 20, scope: !1013, atomGroup: 22, atomRank: 2)
!1150 = !DILocation(line: 335, column: 20, scope: !1013, atomGroup: 22, atomRank: 1)
!1151 = !DILocation(line: 372, column: 5, scope: !1001, inlinedAt: !1019)
!1152 = !DILocation(line: 373, column: 5, scope: !1001, inlinedAt: !1019)
!1153 = !DILocation(line: 374, column: 47, scope: !1001, inlinedAt: !1019)
!1154 = !DILocation(line: 376, column: 48, scope: !1001, inlinedAt: !1019)
!1155 = !DILocation(line: 376, column: 39, scope: !1001, inlinedAt: !1019)
!1156 = !DILocation(line: 376, column: 59, scope: !1001, inlinedAt: !1019)
!1157 = !DILocation(line: 376, column: 5, scope: !1001, inlinedAt: !1019)
!1158 = !DILocation(line: 377, column: 21, scope: !1001, inlinedAt: !1019)
!1159 = !DILocation(line: 377, column: 5, scope: !1001, inlinedAt: !1019)
!1160 = !DILocation(line: 378, column: 5, scope: !1001, inlinedAt: !1019)
!1161 = !DILocation(line: 379, column: 1, scope: !1001, inlinedAt: !1019)
!1162 = !DILocation(line: 61, column: 11, scope: !217, inlinedAt: !1163)
!1163 = distinct !DILocation(line: 337, column: 13, scope: !1012)
!1164 = !DILocation(line: 61, column: 20, scope: !217, inlinedAt: !1163)
!1165 = !DILocation(line: 61, column: 33, scope: !217, inlinedAt: !1163)
!1166 = !DILocation(line: 61, column: 9, scope: !217, inlinedAt: !1163)
!1167 = !DILocation(line: 61, column: 9, scope: !217, inlinedAt: !1163, atomGroup: 1, atomRank: 2)
!1168 = !DILocation(line: 61, column: 9, scope: !217, inlinedAt: !1163, atomGroup: 1, atomRank: 1)
!1169 = !DILocation(line: 61, column: 40, scope: !217, inlinedAt: !1163, atomGroup: 2, atomRank: 2)
!1170 = !DILocation(line: 61, column: 40, scope: !217, inlinedAt: !1163, atomGroup: 2, atomRank: 1)
!1171 = !DILocation(line: 62, column: 9, scope: !226, inlinedAt: !1163)
!1172 = !DILocation(line: 62, column: 18, scope: !226, inlinedAt: !1163)
!1173 = !DILocation(line: 62, column: 31, scope: !226, inlinedAt: !1163)
!1174 = !DILocation(line: 62, column: 38, scope: !226, inlinedAt: !1163, atomGroup: 3, atomRank: 1)
!1175 = !DILocation(line: 63, column: 5, scope: !226, inlinedAt: !1163)
!1176 = !DILocation(line: 338, column: 17, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !1012, file: !89, line: 338, column: 17)
!1178 = !DILocation(line: 338, column: 26, scope: !1177)
!1179 = !DILocation(line: 338, column: 39, scope: !1177)
!1180 = !DILocation(line: 338, column: 46, scope: !1177, atomGroup: 23, atomRank: 2)
!1181 = !DILocation(line: 338, column: 51, scope: !1177, atomGroup: 23, atomRank: 1)
!1182 = !DILocation(line: 61, column: 9, scope: !217, inlinedAt: !1183, atomGroup: 1, atomRank: 1)
!1183 = distinct !DILocation(line: 339, column: 17, scope: !1184)
!1184 = distinct !DILexicalBlock(scope: !1177, file: !89, line: 338, column: 78)
!1185 = !DILocation(line: 374, column: 38, scope: !1001, inlinedAt: !1011)
!1186 = !DILocation(line: 340, column: 13, scope: !1184)
!1187 = !DILocation(line: 372, column: 5, scope: !1001, inlinedAt: !1011)
!1188 = !DILocation(line: 373, column: 5, scope: !1001, inlinedAt: !1011)
!1189 = !DILocation(line: 374, column: 47, scope: !1001, inlinedAt: !1011)
!1190 = !DILocation(line: 376, column: 48, scope: !1001, inlinedAt: !1011)
!1191 = !DILocation(line: 376, column: 39, scope: !1001, inlinedAt: !1011)
!1192 = !DILocation(line: 376, column: 59, scope: !1001, inlinedAt: !1011)
!1193 = !DILocation(line: 376, column: 5, scope: !1001, inlinedAt: !1011)
!1194 = !DILocation(line: 377, column: 21, scope: !1001, inlinedAt: !1011)
!1195 = !DILocation(line: 377, column: 5, scope: !1001, inlinedAt: !1011)
!1196 = !DILocation(line: 378, column: 5, scope: !1001, inlinedAt: !1011)
!1197 = !DILocation(line: 379, column: 1, scope: !1001, inlinedAt: !1011)
!1198 = !DILocation(line: 342, column: 34, scope: !1012)
!1199 = !DILocation(line: 342, column: 43, scope: !1012)
!1200 = !DILocation(line: 342, column: 56, scope: !1012)
!1201 = !DILocation(line: 342, column: 63, scope: !1012, atomGroup: 25, atomRank: 2)
!1202 = !DILocation(line: 342, column: 22, scope: !1012)
!1203 = !DILocation(line: 342, column: 32, scope: !1012, atomGroup: 25, atomRank: 1)
!1204 = !DILocation(line: 342, column: 72, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1012, file: !89, line: 342, column: 72)
!1206 = !DILocation(line: 342, column: 81, scope: !1205)
!1207 = !DILocation(line: 342, column: 94, scope: !1205)
!1208 = !DILocation(line: 342, scope: !1205)
!1209 = !DILocation(line: 342, column: 106, scope: !1205, atomGroup: 26, atomRank: 1)
!1210 = !DILocation(line: 342, scope: !1205, atomGroup: 28, atomRank: 1)
!1211 = !DILocation(line: 342, column: 222, scope: !1012)
!1212 = !DILocation(line: 342, column: 231, scope: !1012)
!1213 = !DILocation(line: 342, column: 259, scope: !1012)
!1214 = !DILocation(line: 342, column: 199, scope: !1012)
!1215 = !DILocation(line: 343, column: 13, scope: !1012)
!1216 = !DILocation(line: 344, column: 13, scope: !1012)
!1217 = !DILocation(line: 344, column: 22, scope: !1012)
!1218 = !DILocation(line: 344, column: 27, scope: !1012, atomGroup: 30, atomRank: 1)
!1219 = !DILocation(line: 345, column: 9, scope: !1012)
!1220 = !DILocation(line: 345, column: 20, scope: !1221, atomGroup: 31, atomRank: 2)
!1221 = distinct !DILexicalBlock(scope: !1013, file: !89, line: 345, column: 20)
!1222 = !DILocation(line: 345, column: 20, scope: !1221, atomGroup: 31, atomRank: 1)
!1223 = !DILocation(line: 346, column: 22, scope: !1224)
!1224 = distinct !DILexicalBlock(scope: !1221, file: !89, line: 345, column: 29)
!1225 = !DILocation(line: 346, column: 28, scope: !1224)
!1226 = !DILocation(line: 346, column: 28, scope: !1224, atomGroup: 32, atomRank: 2)
!1227 = !DILocation(line: 346, column: 28, scope: !1224, atomGroup: 32, atomRank: 1)
!1228 = !DILocation(line: 347, column: 13, scope: !1224)
!1229 = !DILocation(line: 347, column: 22, scope: !1224)
!1230 = !DILocation(line: 347, column: 28, scope: !1224)
!1231 = !DILocation(line: 347, column: 28, scope: !1224, atomGroup: 33, atomRank: 2)
!1232 = !DILocation(line: 347, column: 28, scope: !1224, atomGroup: 33, atomRank: 1)
!1233 = !DILocation(line: 348, column: 13, scope: !1224)
!1234 = !DILocation(line: 348, column: 22, scope: !1224)
!1235 = !DILocation(line: 348, column: 28, scope: !1224, atomGroup: 34, atomRank: 1)
!1236 = !DILocation(line: 349, column: 23, scope: !1224)
!1237 = !DILocation(line: 349, column: 32, scope: !1224)
!1238 = !DILocation(line: 349, column: 45, scope: !1224)
!1239 = !DILocation(line: 349, column: 52, scope: !1224, atomGroup: 35, atomRank: 2)
!1240 = !DILocation(line: 349, column: 21, scope: !1224, atomGroup: 35, atomRank: 1)
!1241 = !DILocation(line: 350, column: 13, scope: !1224)
!1242 = !DILocation(line: 351, column: 13, scope: !1224)
!1243 = !DILocation(line: 351, column: 22, scope: !1224)
!1244 = !DILocation(line: 351, column: 27, scope: !1224, atomGroup: 36, atomRank: 1)
!1245 = !DILocation(line: 352, column: 13, scope: !1224)
!1246 = !DILocation(line: 353, column: 9, scope: !1224)
!1247 = !DILocation(line: 353, column: 20, scope: !1248, atomGroup: 37, atomRank: 2)
!1248 = distinct !DILexicalBlock(scope: !1221, file: !89, line: 353, column: 20)
!1249 = !DILocation(line: 353, column: 20, scope: !1248, atomGroup: 37, atomRank: 1)
!1250 = !DILocation(line: 354, column: 21, scope: !1251, atomGroup: 38, atomRank: 1)
!1251 = distinct !DILexicalBlock(scope: !1248, file: !89, line: 353, column: 28)
!1252 = !DILocation(line: 355, column: 50, scope: !1251)
!1253 = !DILocation(line: 355, column: 31, scope: !1251)
!1254 = !DILocation(line: 355, column: 31, scope: !1251, atomGroup: 39, atomRank: 2)
!1255 = !DILocation(line: 355, column: 13, scope: !1251)
!1256 = !DILocation(line: 355, column: 22, scope: !1251)
!1257 = !DILocation(line: 355, column: 29, scope: !1251, atomGroup: 39, atomRank: 1)
!1258 = !DILocation(line: 356, column: 30, scope: !1251)
!1259 = !DILocation(line: 356, column: 39, scope: !1251)
!1260 = !DILocation(line: 356, column: 29, scope: !1251)
!1261 = !DILocation(line: 356, column: 13, scope: !1251)
!1262 = !DILocation(line: 357, column: 13, scope: !1251)
!1263 = !DILocation(line: 358, column: 13, scope: !1251)
!1264 = !DILocation(line: 358, column: 22, scope: !1251)
!1265 = !DILocation(line: 358, column: 27, scope: !1251, atomGroup: 40, atomRank: 1)
!1266 = !DILocation(line: 359, column: 9, scope: !1251)
!1267 = !DILocation(line: 360, column: 22, scope: !1268)
!1268 = distinct !DILexicalBlock(scope: !1248, file: !89, line: 359, column: 16)
!1269 = !DILocation(line: 360, column: 26, scope: !1268)
!1270 = !DILocation(line: 360, column: 26, scope: !1268, atomGroup: 41, atomRank: 2)
!1271 = !DILocation(line: 360, column: 26, scope: !1268, atomGroup: 41, atomRank: 1)
!1272 = !DILocation(line: 361, column: 17, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1268, file: !89, line: 361, column: 17)
!1274 = !DILocation(line: 361, column: 26, scope: !1273)
!1275 = !DILocation(line: 361, column: 31, scope: !1273, atomGroup: 42, atomRank: 2)
!1276 = !DILocation(line: 361, column: 31, scope: !1273, atomGroup: 42, atomRank: 1)
!1277 = !DILocation(line: 362, column: 53, scope: !1278)
!1278 = distinct !DILexicalBlock(scope: !1273, file: !89, line: 361, column: 41)
!1279 = !DILocation(line: 362, column: 35, scope: !1278)
!1280 = !DILocation(line: 362, column: 35, scope: !1278, atomGroup: 43, atomRank: 2)
!1281 = !DILocation(line: 362, column: 17, scope: !1278)
!1282 = !DILocation(line: 362, column: 26, scope: !1278)
!1283 = !DILocation(line: 362, column: 33, scope: !1278, atomGroup: 43, atomRank: 1)
!1284 = !DILocation(line: 363, column: 17, scope: !1278)
!1285 = !DILocation(line: 363, column: 26, scope: !1278)
!1286 = !DILocation(line: 363, column: 31, scope: !1278, atomGroup: 44, atomRank: 1)
!1287 = !DILocation(line: 364, column: 13, scope: !1278)
!1288 = !DILocation(line: 368, column: 1, scope: !990, atomGroup: 46, atomRank: 1)
!1289 = distinct !DIAssignID()
!1290 = !DILocation(line: 0, scope: !1001)
!1291 = distinct !DIAssignID()
!1292 = !DILocation(line: 372, column: 5, scope: !1001)
!1293 = !DILocation(line: 373, column: 5, scope: !1001)
!1294 = !DILocation(line: 374, column: 38, scope: !1001)
!1295 = !DILocation(line: 374, column: 47, scope: !1001)
!1296 = !DILocation(line: 374, column: 38, scope: !1001, atomGroup: 1, atomRank: 2)
!1297 = !DILocation(line: 376, column: 48, scope: !1001)
!1298 = !DILocation(line: 376, column: 39, scope: !1001)
!1299 = !DILocation(line: 376, column: 59, scope: !1001)
!1300 = !DILocation(line: 376, column: 5, scope: !1001)
!1301 = !DILocation(line: 377, column: 21, scope: !1001)
!1302 = !DILocation(line: 377, column: 5, scope: !1001)
!1303 = !DILocation(line: 378, column: 5, scope: !1001)
!1304 = !DILocation(line: 379, column: 1, scope: !1001)
!1305 = !DILocation(line: 379, column: 1, scope: !1001, atomGroup: 2, atomRank: 1)
!1306 = !DISubprogram(name: "Rand_Range", scope: !14, file: !14, line: 98, type: !1307, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1307 = !DISubroutineType(types: !1308)
!1308 = !{!6, !6}
!1309 = !DISubprogram(name: "Voice_StopWithLip", scope: !26, file: !26, line: 35, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1310 = !DISubprogram(name: "Flash_GotoLabel", scope: !14, file: !14, line: 104, type: !1311, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1311 = !DISubroutineType(types: !1312)
!1312 = !{null, !476, !669, !19}
!1313 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !14, file: !14, line: 106, type: !1314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1314 = !DISubroutineType(types: !1315)
!1315 = !{null, !476, !670, !669}
!1316 = distinct !DISubprogram(name: "UbMenu_Run", scope: !89, file: !89, line: 385, type: !752, scopeLine: 385, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1317, keyInstructions: true)
!1317 = !{!1318, !1319, !1320}
!1318 = !DILocalVariable(name: "section", arg: 1, scope: !1316, file: !89, line: 385, type: !19)
!1319 = !DILocalVariable(name: "result", scope: !1316, file: !89, line: 386, type: !19)
!1320 = !DILocalVariable(name: "v", scope: !1321, file: !89, line: 400, type: !1323)
!1321 = distinct !DILexicalBlock(scope: !1322, file: !89, line: 399, column: 9)
!1322 = distinct !DILexicalBlock(scope: !1316, file: !89, line: 390, column: 15)
!1323 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mission100View", file: !1324, line: 8, baseType: !1325)
!1324 = !DIFile(filename: "port/include/mission100_view.h", directory: "/tmp/bt3")
!1325 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1324, line: 3, size: 24928, elements: !1326)
!1326 = !{!1327, !1328, !1329, !1330, !1331, !1332, !1333, !1334, !1335, !1339, !1340, !1341, !1342, !1343, !1344, !1346, !1350, !1354, !1358}
!1327 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1325, file: !1324, line: 4, baseType: !20, size: 32)
!1328 = !DIDerivedType(tag: DW_TAG_member, name: "speaker", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 32)
!1329 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 64)
!1330 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 96)
!1331 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 128)
!1332 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 160)
!1333 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 192)
!1334 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 224)
!1335 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !1325, file: !1324, line: 5, baseType: !1336, size: 160, offset: 256)
!1336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 160, elements: !1337)
!1337 = !{!1338}
!1338 = !DISubrange(count: 5)
!1339 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1325, file: !1324, line: 5, baseType: !1336, size: 160, offset: 416)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "opponents", scope: !1325, file: !1324, line: 5, baseType: !1336, size: 160, offset: 576)
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !1325, file: !1324, line: 5, baseType: !1336, size: 160, offset: 736)
!1342 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1325, file: !1324, line: 5, baseType: !20, size: 32, offset: 896)
!1343 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !1325, file: !1324, line: 6, baseType: !20, size: 32, offset: 928)
!1344 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1325, file: !1324, line: 6, baseType: !1345, size: 96, offset: 960)
!1345 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 96, elements: !55)
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "help", scope: !1325, file: !1324, line: 7, baseType: !1347, size: 14400, offset: 1056)
!1347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 14400, elements: !1348)
!1348 = !{!1349}
!1349 = !DISubrange(count: 1800)
!1350 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !1325, file: !1324, line: 7, baseType: !1351, size: 6400, offset: 15456)
!1351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 6400, elements: !1352)
!1352 = !{!1338, !1353}
!1353 = !DISubrange(count: 160)
!1354 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !1325, file: !1324, line: 7, baseType: !1355, size: 1536, offset: 21856)
!1355 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 1536, elements: !1356)
!1356 = !{!1357}
!1357 = !DISubrange(count: 192)
!1358 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1325, file: !1324, line: 7, baseType: !1355, size: 1536, offset: 23392)
!1359 = distinct !DIAssignID()
!1360 = !DILocation(line: 0, scope: !1316)
!1361 = distinct !DIAssignID()
!1362 = !DILocation(line: 0, scope: !1321)
!1363 = !DILocation(line: 386, column: 5, scope: !1316)
!1364 = !DILocation(line: 386, column: 9, scope: !1316, atomGroup: 1, atomRank: 1)
!1365 = distinct !DIAssignID()
!1366 = !DILocation(line: 388, column: 5, scope: !1316)
!1367 = !DILocation(line: 389, column: 5, scope: !1316)
!1368 = !DILocation(line: 390, column: 5, scope: !1316)
!1369 = !DILocation(line: 391, column: 9, scope: !1322)
!1370 = !DILocation(line: 392, column: 9, scope: !1322)
!1371 = !DILocation(line: 393, column: 9, scope: !1322)
!1372 = !DILocation(line: 394, column: 9, scope: !1322)
!1373 = !DILocation(line: 395, column: 9, scope: !1322)
!1374 = !DILocation(line: 396, column: 9, scope: !1322)
!1375 = !DILocation(line: 397, column: 9, scope: !1322)
!1376 = !DILocation(line: 400, column: 13, scope: !1321)
!1377 = !DILocation(line: 400, column: 28, scope: !1321, atomGroup: 2, atomRank: 1)
!1378 = distinct !DIAssignID()
!1379 = !DILocation(line: 401, column: 21, scope: !1321, atomGroup: 3, atomRank: 1)
!1380 = distinct !DIAssignID()
!1381 = !DILocation(line: 401, column: 31, scope: !1321, atomGroup: 4, atomRank: 1)
!1382 = distinct !DIAssignID()
!1383 = !DILocation(line: 401, column: 41, scope: !1321, atomGroup: 5, atomRank: 1)
!1384 = distinct !DIAssignID()
!1385 = !DILocation(line: 401, column: 50, scope: !1321)
!1386 = !DILocation(line: 401, column: 59, scope: !1321)
!1387 = !DILocation(line: 401, column: 50, scope: !1321, atomGroup: 6, atomRank: 2)
!1388 = !DILocation(line: 401, column: 49, scope: !1321, atomGroup: 6, atomRank: 1)
!1389 = distinct !DIAssignID()
!1390 = !DILocation(line: 402, column: 23, scope: !1321)
!1391 = !DILocation(line: 402, column: 22, scope: !1321)
!1392 = !DILocation(line: 402, column: 22, scope: !1321, atomGroup: 7, atomRank: 2)
!1393 = !DILocation(line: 402, column: 21, scope: !1321, atomGroup: 7, atomRank: 1)
!1394 = distinct !DIAssignID()
!1395 = !DILocation(line: 403, column: 32, scope: !1321)
!1396 = !DILocation(line: 403, column: 32, scope: !1321, atomGroup: 8, atomRank: 2)
!1397 = !DILocation(line: 403, column: 22, scope: !1321, atomGroup: 8, atomRank: 1)
!1398 = distinct !DIAssignID()
!1399 = !DILocation(line: 404, column: 16, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1321, file: !89, line: 404, column: 16)
!1401 = !DILocation(line: 404, column: 32, scope: !1400, atomGroup: 9, atomRank: 2)
!1402 = !DILocation(line: 404, column: 32, scope: !1400, atomGroup: 9, atomRank: 1)
!1403 = !DILocation(line: 404, column: 47, scope: !1400)
!1404 = !DILocation(line: 404, column: 56, scope: !1400)
!1405 = !DILocation(line: 404, column: 46, scope: !1400, atomGroup: 10, atomRank: 2)
!1406 = !DILocation(line: 404, column: 44, scope: !1400, atomGroup: 10, atomRank: 1)
!1407 = distinct !DIAssignID()
!1408 = !DILocation(line: 404, column: 36, scope: !1400)
!1409 = !DILocation(line: 405, column: 13, scope: !1321)
!1410 = !DILocation(line: 406, column: 9, scope: !1322)
!1411 = !DILocation(line: 408, column: 9, scope: !1322)
!1412 = !DILocation(line: 409, column: 9, scope: !1322)
!1413 = !DILocation(line: 410, column: 9, scope: !1322)
!1414 = !DILocation(line: 411, column: 9, scope: !1322)
!1415 = !DILocation(line: 412, column: 13, scope: !1416)
!1416 = distinct !DILexicalBlock(scope: !1322, file: !89, line: 412, column: 13)
!1417 = !DILocation(line: 412, column: 13, scope: !1416, atomGroup: 11, atomRank: 2)
!1418 = !DILocation(line: 412, column: 13, scope: !1416, atomGroup: 11, atomRank: 1)
!1419 = !DILocation(line: 413, column: 19, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1421, file: !89, line: 413, column: 17)
!1421 = distinct !DILexicalBlock(scope: !1416, file: !89, line: 412, column: 35)
!1422 = !DILocation(line: 413, column: 28, scope: !1420)
!1423 = !DILocation(line: 413, column: 34, scope: !1420)
!1424 = !DILocation(line: 413, column: 34, scope: !1420, atomGroup: 12, atomRank: 2)
!1425 = !DILocation(line: 413, column: 39, scope: !1420, atomGroup: 12, atomRank: 1)
!1426 = !DILocation(line: 413, column: 61, scope: !1420)
!1427 = !DILocation(line: 413, column: 67, scope: !1420)
!1428 = !DILocation(line: 413, column: 67, scope: !1420, atomGroup: 13, atomRank: 2)
!1429 = !DILocation(line: 413, column: 39, scope: !1420, atomGroup: 13, atomRank: 1)
!1430 = !DILocation(line: 414, column: 32, scope: !1431, atomGroup: 14, atomRank: 2)
!1431 = distinct !DILexicalBlock(scope: !1420, file: !89, line: 413, column: 73)
!1432 = !DILocation(line: 414, column: 32, scope: !1431, atomGroup: 14, atomRank: 1)
!1433 = !DILocation(line: 415, column: 13, scope: !1431)
!1434 = !DILocation(line: 417, column: 13, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1322, file: !89, line: 417, column: 13)
!1436 = !DILocation(line: 417, column: 13, scope: !1435, atomGroup: 15, atomRank: 2)
!1437 = !DILocation(line: 417, column: 13, scope: !1435, atomGroup: 15, atomRank: 1)
!1438 = !DILocation(line: 418, column: 13, scope: !1439)
!1439 = distinct !DILexicalBlock(scope: !1435, file: !89, line: 417, column: 38)
!1440 = !DILocation(line: 419, column: 13, scope: !1439)
!1441 = !DILocation(line: 420, column: 13, scope: !1439, atomGroup: 16, atomRank: 1)
!1442 = !DILocation(line: 422, column: 13, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1322, file: !89, line: 422, column: 13)
!1444 = !DILocation(line: 422, column: 13, scope: !1443, atomGroup: 17, atomRank: 2)
!1445 = !DILocation(line: 422, column: 13, scope: !1443, atomGroup: 17, atomRank: 1)
!1446 = !DILocation(line: 425, column: 13, scope: !1447)
!1447 = distinct !DILexicalBlock(scope: !1322, file: !89, line: 425, column: 13)
!1448 = !DILocation(line: 425, column: 22, scope: !1447)
!1449 = !DILocation(line: 425, column: 28, scope: !1447)
!1450 = !DILocation(line: 425, column: 28, scope: !1447, atomGroup: 19, atomRank: 2)
!1451 = !DILocation(line: 425, column: 28, scope: !1447, atomGroup: 19, atomRank: 1)
!1452 = !DILocation(line: 426, column: 26, scope: !1453)
!1453 = distinct !DILexicalBlock(scope: !1454, file: !89, line: 426, column: 17)
!1454 = distinct !DILexicalBlock(scope: !1447, file: !89, line: 425, column: 33)
!1455 = !DILocation(line: 426, column: 32, scope: !1453, atomGroup: 20, atomRank: 2)
!1456 = !DILocation(line: 426, column: 32, scope: !1453, atomGroup: 20, atomRank: 1)
!1457 = !DILocation(line: 427, column: 17, scope: !1458)
!1458 = distinct !DILexicalBlock(scope: !1453, file: !89, line: 426, column: 38)
!1459 = !DILocation(line: 428, column: 70, scope: !1458)
!1460 = !DILocation(line: 428, column: 79, scope: !1458)
!1461 = !DILocation(line: 428, column: 70, scope: !1458, atomGroup: 21, atomRank: 2)
!1462 = !DILocation(line: 428, column: 47, scope: !1458)
!1463 = !DILocation(line: 428, column: 59, scope: !1458)
!1464 = !DILocation(line: 428, column: 68, scope: !1458, atomGroup: 21, atomRank: 1)
!1465 = !DILocation(line: 429, column: 13, scope: !1458)
!1466 = !DILocation(line: 430, column: 29, scope: !1467)
!1467 = distinct !DILexicalBlock(scope: !1447, file: !89, line: 430, column: 20)
!1468 = !DILocation(line: 430, column: 36, scope: !1467, atomGroup: 22, atomRank: 2)
!1469 = !DILocation(line: 430, column: 36, scope: !1467, atomGroup: 22, atomRank: 1)
!1470 = !DILocation(line: 431, column: 13, scope: !1471)
!1471 = distinct !DILexicalBlock(scope: !1467, file: !89, line: 430, column: 42)
!1472 = !DILocation(line: 432, column: 9, scope: !1471)
!1473 = !DILocation(line: 435, column: 5, scope: !1316)
!1474 = !DILocation(line: 118, column: 5, scope: !491, inlinedAt: !1475)
!1475 = distinct !DILocation(line: 437, column: 5, scope: !1316)
!1476 = !DILocation(line: 119, column: 5, scope: !491, inlinedAt: !1475)
!1477 = !DILocation(line: 0, scope: !491, inlinedAt: !1475)
!1478 = !DILocation(line: 121, column: 24, scope: !498, inlinedAt: !1475)
!1479 = !DILocation(line: 121, column: 33, scope: !498, inlinedAt: !1475)
!1480 = !DILocation(line: 121, column: 23, scope: !498, inlinedAt: !1475)
!1481 = !DILocation(line: 121, column: 9, scope: !498, inlinedAt: !1475)
!1482 = !DILocation(line: 123, column: 9, scope: !504, inlinedAt: !1475)
!1483 = !DILocation(line: 123, column: 18, scope: !504, inlinedAt: !1475)
!1484 = !DILocation(line: 123, column: 22, scope: !504, inlinedAt: !1475, atomGroup: 6, atomRank: 2)
!1485 = !DILocation(line: 123, column: 22, scope: !504, inlinedAt: !1475, atomGroup: 6, atomRank: 1)
!1486 = !DILocation(line: 124, column: 19, scope: !509, inlinedAt: !1475)
!1487 = !DILocation(line: 124, column: 9, scope: !509, inlinedAt: !1475)
!1488 = !DILocation(line: 125, column: 9, scope: !509, inlinedAt: !1475)
!1489 = !DILocation(line: 125, column: 18, scope: !509, inlinedAt: !1475)
!1490 = !DILocation(line: 125, column: 22, scope: !509, inlinedAt: !1475, atomGroup: 7, atomRank: 1)
!1491 = !DILocation(line: 127, column: 9, scope: !515, inlinedAt: !1475)
!1492 = !DILocation(line: 126, column: 5, scope: !509, inlinedAt: !1475)
!1493 = !DILocation(line: 127, column: 17, scope: !515, inlinedAt: !1475, atomGroup: 8, atomRank: 2)
!1494 = !DILocation(line: 127, column: 17, scope: !515, inlinedAt: !1475, atomGroup: 8, atomRank: 1)
!1495 = !DILocation(line: 128, column: 19, scope: !520, inlinedAt: !1475)
!1496 = !DILocation(line: 128, column: 9, scope: !520, inlinedAt: !1475)
!1497 = !DILocation(line: 129, column: 17, scope: !520, inlinedAt: !1475, atomGroup: 9, atomRank: 1)
!1498 = !DILocation(line: 130, column: 5, scope: !520, inlinedAt: !1475)
!1499 = !DILocation(line: 438, column: 5, scope: !1316)
!1500 = !DILocation(line: 439, column: 12, scope: !1316, atomGroup: 24, atomRank: 2)
!1501 = !DILocation(line: 440, column: 1, scope: !1316)
!1502 = !DILocation(line: 439, column: 5, scope: !1316, atomGroup: 24, atomRank: 1)
!1503 = !DISubprogram(name: "ColorFade_StartIn", scope: !14, file: !14, line: 139, type: !988, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1504 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 133, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1505 = !DISubprogram(name: "Pad_Update", scope: !1506, file: !1506, line: 145, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!1507 = !DISubprogram(name: "Snd_Update", scope: !14, file: !14, line: 131, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1508 = !DISubprogram(name: "ColorFade_Update", scope: !14, file: !14, line: 141, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1509 = !DISubprogram(name: "Port_Mission100Publish", scope: !1324, file: !1324, line: 12, type: !1510, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1510 = !DISubroutineType(types: !1511)
!1511 = !{null, !1512}
!1512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1513, size: 64)
!1513 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1323)
!1514 = !DISubprogram(name: "ColorFade_Draw", scope: !14, file: !14, line: 142, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1515 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 134, type: !233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1516 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 135, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1517 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 137, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1518 = !DISubprogram(name: "ColorFade_IsInDone", scope: !14, file: !14, line: 143, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1519 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !14, file: !14, line: 145, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1520 = !DISubprogram(name: "Voice_FadeOutStep", scope: !14, file: !14, line: 128, type: !233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1521 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !14, file: !14, line: 129, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1522 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !14, file: !14, line: 144, type: !481, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1523 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 136, type: !197, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
