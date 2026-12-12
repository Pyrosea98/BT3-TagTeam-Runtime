; ModuleID = '/tmp/bt3/src/menu/menu_o_b.c'
source_filename = "/tmp/bt3/src/menu/menu_o_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.Mission100View = type { i32, i32, i32, i32, i32, i32, i32, i32, [5 x i32], [5 x i32], [5 x i32], [5 x i32], i32, i32, [3 x i32], [1800 x i8], [5 x [160 x i8]], [192 x i8], [192 x i8] }

@gDiscFusion = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !81
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !88
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !93
@.str.3 = private unnamed_addr constant [18 x i8] c"mc_disk_plate%02d\00", align 1, !dbg !98
@.str.4 = private unnamed_addr constant [13 x i8] c"mc_disk_text\00", align 1, !dbg !100
@.str.5 = private unnamed_addr constant [14 x i8] c"mc_icon_play1\00", align 1, !dbg !105
@.str.6 = private unnamed_addr constant [9 x i8] c"fl_start\00", align 1, !dbg !107
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.7 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !112
@.str.8 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !117
@.str.9 = private unnamed_addr constant [14 x i8] c"fl_window_out\00", align 1, !dbg !119
@switch.table.DiscFusion_Identify = private unnamed_addr constant [5 x i32] [i32 99, i32 -1, i32 0, i32 1, i32 2], align 4

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @DiscFusion_UpdateHave() local_unnamed_addr #0 !dbg !197 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !200
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 1668, !dbg !201
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !202
  %4 = or i32 %3, 3, !dbg !203
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !204
  %5 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !205
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1668, !dbg !207
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !207
  %8 = and i32 %7, 1, !dbg !208
  %9 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !209
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 604, !dbg !209
  store i32 %8, ptr addrspace(271) %10, align 4, !dbg !209
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !210
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1668, !dbg !212
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !212
  %14 = lshr i32 %13, 1, !dbg !213
  %15 = and i32 %14, 1, !dbg !213
  %16 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !214
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 608, !dbg !214
  store i32 %15, ptr addrspace(271) %17, align 4, !dbg !214
  ret void, !dbg !215
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 100) i32 @DiscFusion_Identify() local_unnamed_addr #1 !dbg !216 {
  %1 = tail call i32 @Disc_Identify() #5, !dbg !221
  %2 = add i32 %1, 2, !dbg !222
  %3 = icmp ult i32 %2, 5, !dbg !222
  br i1 %3, label %4, label %8, !dbg !222

4:                                                ; preds = %0
  %5 = zext nneg i32 %2 to i64, !dbg !222
  %6 = getelementptr inbounds nuw i32, ptr @switch.table.DiscFusion_Identify, i64 %5, !dbg !222
  %7 = load i32, ptr %6, align 4, !dbg !222
  br label %8, !dbg !222

8:                                                ; preds = %0, %4
  %9 = phi i32 [ %7, %4 ], [ -1, %0 ], !dbg !223
    #dbg_value(i32 %9, !220, !DIExpression(), !225)
  ret i32 %9, !dbg !226
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !227 dso_local i32 @Disc_Identify() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_Init(i32 noundef %0) local_unnamed_addr #1 !dbg !228 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !235
    #dbg_assign(i1 poison, !233, !DIExpression(), !235, ptr %2, !DIExpression(), !236)
    #dbg_value(i32 %0, !232, !DIExpression(), !236)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !237
    #dbg_assign(ptr addrspace(271) null, !233, !DIExpression(), !238, ptr %2, !DIExpression(), !236)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 644, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !239
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !240
  store ptr addrspace(271) %4, ptr @gDiscFusion, align 4, !dbg !241
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 644) #5, !dbg !242
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !243
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !244
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !244
  %9 = and i32 %8, -4, !dbg !245
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !246
  %11 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !247
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !248
  %12 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !249
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !250
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !249
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !251
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !252
  %17 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !253
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !254
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !255
  %19 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !256
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !257
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !257
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 32, !dbg !258
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !258
  %24 = and i32 %23, -4, !dbg !259
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !260
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !261, !DIAssignID !262
    #dbg_assign(ptr addrspace(271) %25, !233, !DIExpression(), !262, ptr %2, !DIExpression(), !236)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !263
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #5, !dbg !264
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !265
  %28 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !266
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 108, !dbg !267
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !268
  %30 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !269
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !270
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !270
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 36, !dbg !271
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !271
  %35 = and i32 %34, -4, !dbg !272
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !273
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !274, !DIAssignID !275
    #dbg_assign(ptr addrspace(271) %36, !233, !DIExpression(), !275, ptr %2, !DIExpression(), !236)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !276
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #5, !dbg !277
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !278
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !279
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !279
  %41 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !280
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 160, !dbg !280
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !281
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !282
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !283
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !283
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !284
  %47 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !285
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 164, !dbg !285
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !286
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !287
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !288
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !288
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 192, !dbg !289
  %53 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !290
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 168, !dbg !290
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !291
  %55 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !292
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !293
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !293
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 12, !dbg !294
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !294
  %60 = and i32 %59, -4, !dbg !295
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 %60, !dbg !296
  store ptr addrspace(271) %61, ptr %2, align 4, !dbg !297, !DIAssignID !298
    #dbg_assign(ptr addrspace(271) %61, !233, !DIExpression(), !298, ptr %2, !DIExpression(), !236)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !299
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %62, ptr noundef %62) #5, !dbg !300
  %63 = load ptr addrspace(271), ptr %2, align 4, !dbg !301
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !302
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !302
  %66 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !303
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 112, !dbg !304
  store ptr addrspace(271) %65, ptr addrspace(271) %67, align 4, !dbg !305
  %68 = load ptr addrspace(271), ptr %2, align 4, !dbg !306
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !307
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !307
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 64, !dbg !308
  %72 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !309
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 116, !dbg !309
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !310
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !311
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !312
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !312
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 384, !dbg !313
  %78 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !314
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 156, !dbg !314
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !315
  %80 = load ptr addrspace(271), ptr %2, align 4, !dbg !316
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !317
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !317
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 448, !dbg !318
  %84 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !319
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 124, !dbg !319
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !320
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !321
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !322
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !322
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 512, !dbg !323
  %90 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !324
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 120, !dbg !324
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !325
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !326
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !327
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !327
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 576, !dbg !328
  %96 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !329
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 140, !dbg !329
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !330
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !331
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !332
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !332
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 640, !dbg !333
  %102 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !334
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 152, !dbg !334
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !335
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !336
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !337
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !337
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 704, !dbg !338
  %108 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !339
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 148, !dbg !339
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !340
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !341
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !342
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !342
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 832, !dbg !343
  %114 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !344
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 128, !dbg !344
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !345
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !346
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !347
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !347
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 896, !dbg !348
  %120 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !349
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 132, !dbg !349
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !350
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !351
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !352
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !352
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 960, !dbg !353
  %126 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !354
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 136, !dbg !354
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !355
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !356
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !357
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !357
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1024, !dbg !358
  %132 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !359
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 172, !dbg !359
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !360
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !361
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !362
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !362
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1088, !dbg !363
  %138 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !364
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 176, !dbg !364
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !365
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !366
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !367
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !367
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 1152, !dbg !368
  %144 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !369
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 180, !dbg !369
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !370
  %146 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !371
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 144, !dbg !371
  store ptr addrspace(271) null, ptr addrspace(271) %147, align 4, !dbg !372
  %148 = load ptr addrspace(271), ptr %2, align 4, !dbg !373
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 16, !dbg !374
  %150 = load ptr addrspace(271), ptr addrspace(271) %149, align 4, !dbg !374
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 128, !dbg !375
  %152 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !376
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 196, !dbg !376
  store ptr addrspace(271) %151, ptr addrspace(271) %153, align 4, !dbg !377
  %154 = load ptr addrspace(271), ptr %2, align 4, !dbg !378
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 16, !dbg !379
  %156 = load ptr addrspace(271), ptr addrspace(271) %155, align 4, !dbg !379
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 192, !dbg !380
  %158 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !381
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 188, !dbg !381
  store ptr addrspace(271) %157, ptr addrspace(271) %159, align 4, !dbg !382
  %160 = load ptr addrspace(271), ptr %2, align 4, !dbg !383
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 16, !dbg !384
  %162 = load ptr addrspace(271), ptr addrspace(271) %161, align 4, !dbg !384
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 256, !dbg !385
  %164 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !386
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 192, !dbg !386
  store ptr addrspace(271) %163, ptr addrspace(271) %165, align 4, !dbg !387
  %166 = load ptr addrspace(271), ptr %2, align 4, !dbg !388
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 16, !dbg !389
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 4, !dbg !389
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 320, !dbg !390
  %170 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !391
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 184, !dbg !392
  store ptr addrspace(271) %169, ptr addrspace(271) %171, align 4, !dbg !393
  %172 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !394
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 20, !dbg !395
  %174 = addrspacecast ptr addrspace(271) %173 to ptr, !dbg !396
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 4, !dbg !397
  %176 = load ptr addrspace(271), ptr addrspace(271) %175, align 4, !dbg !397
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 4, !dbg !398
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !398
  %179 = and i32 %178, -4, !dbg !399
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 %179, !dbg !400
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !401
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 112, !dbg !402
  %183 = addrspacecast ptr addrspace(271) %182 to ptr, !dbg !403
  call void @Flash_Create(ptr noundef %174, ptr noundef %181, ptr noundef %183) #5, !dbg !404
  %184 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !405
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 20, !dbg !406
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !407
  call void @Flash_Play(ptr noundef %186, i32 noundef 1) #5, !dbg !408
  %187 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !409
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 64, !dbg !409
  %189 = addrspacecast ptr addrspace(271) %188 to ptr, !dbg !410
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 4, !dbg !411
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !411
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 8, !dbg !412
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !412
  %194 = and i32 %193, -4, !dbg !413
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 %194, !dbg !414
  %196 = addrspacecast ptr addrspace(271) %195 to ptr, !dbg !415
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 184, !dbg !416
  %198 = addrspacecast ptr addrspace(271) %197 to ptr, !dbg !417
  call void @Flash_Create(ptr noundef %189, ptr noundef %196, ptr noundef %198) #5, !dbg !418
  %199 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !419
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 64, !dbg !419
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !420
  call void @Flash_Play(ptr noundef %201, i32 noundef 1) #5, !dbg !421
    #dbg_value(i32 0, !234, !DIExpression(), !236)
    #dbg_value(i32 0, !234, !DIExpression(), !236)
  %202 = call i32 @Rand_Libc() #5, !dbg !422
  %203 = srem i32 %202, 32, !dbg !425
  %204 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !426
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 528, !dbg !427
  store i32 %203, ptr addrspace(271) %205, align 4, !dbg !428
    #dbg_value(i32 1, !234, !DIExpression(), !236)
  %206 = call i32 @Rand_Libc() #5, !dbg !422
  %207 = srem i32 %206, 32, !dbg !429
  %208 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !426
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 532, !dbg !426
  store i32 %207, ptr addrspace(271) %209, align 4, !dbg !430
    #dbg_value(i32 2, !234, !DIExpression(), !236)
  %210 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !431
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 4, !dbg !432
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !432
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 40, !dbg !433
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !433
  %215 = and i32 %214, -4, !dbg !434
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 %215, !dbg !435
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 8, !dbg !436
  store ptr addrspace(271) %216, ptr addrspace(271) %217, align 4, !dbg !437
  %218 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !438
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 4, !dbg !439
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !439
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 44, !dbg !440
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !440
  %223 = and i32 %222, -4, !dbg !441
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 %223, !dbg !442
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 12, !dbg !443
  store ptr addrspace(271) %224, ptr addrspace(271) %225, align 4, !dbg !444
  %226 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !445
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 4, !dbg !446
  %228 = load ptr addrspace(271), ptr addrspace(271) %227, align 4, !dbg !446
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 16, !dbg !447
  %230 = load i32, ptr addrspace(271) %229, align 4, !dbg !447
  %231 = and i32 %230, -4, !dbg !448
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 %231, !dbg !449
  store ptr addrspace(271) %232, ptr %2, align 4, !dbg !450, !DIAssignID !451
    #dbg_assign(ptr addrspace(271) %232, !233, !DIExpression(), !451, ptr %2, !DIExpression(), !236)
  %233 = addrspacecast ptr addrspace(271) %232 to ptr, !dbg !452
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %233, ptr noundef %233) #5, !dbg !453
  %234 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !454
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 4, !dbg !455
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !455
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 24, !dbg !456
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !456
  %239 = and i32 %238, -4, !dbg !457
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 %239, !dbg !458
  %241 = addrspacecast ptr addrspace(271) %240 to ptr, !dbg !459
  %242 = load ptr addrspace(271), ptr %2, align 4, !dbg !460
  %243 = addrspacecast ptr addrspace(271) %242 to ptr, !dbg !460
  call void @IconWin_Init(ptr noundef %241, ptr noundef %243) #5, !dbg !461
  call void @IconWin_Open() #5, !dbg !462
  %244 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !463
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 4, !dbg !464
  %246 = load ptr addrspace(271), ptr addrspace(271) %245, align 4, !dbg !464
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 28, !dbg !465
  %248 = load i32, ptr addrspace(271) %247, align 4, !dbg !465
  %249 = and i32 %248, -4, !dbg !466
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 %249, !dbg !467
  %251 = addrspacecast ptr addrspace(271) %250 to ptr, !dbg !468
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 8, !dbg !469
  %253 = load ptr addrspace(271), ptr addrspace(271) %252, align 4, !dbg !469
  %254 = addrspacecast ptr addrspace(271) %253 to ptr, !dbg !470
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 544, !dbg !471
  %256 = ptrtoint ptr addrspace(271) %255 to i32, !dbg !472
  call void @MsgWin_Init(ptr noundef %251, ptr noundef %254, i32 noundef 0, i32 noundef %256) #5, !dbg !473
  call void @MsgWin_Open() #5, !dbg !474
  %257 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !475
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 4, !dbg !476
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !476
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 48, !dbg !477
  %261 = load i32, ptr addrspace(271) %260, align 4, !dbg !477
  %262 = and i32 %261, -4, !dbg !478
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 %262, !dbg !479
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 16, !dbg !480
  store ptr addrspace(271) %263, ptr addrspace(271) %264, align 4, !dbg !481
  %265 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !482
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 4, !dbg !483
  %267 = load ptr addrspace(271), ptr addrspace(271) %266, align 4, !dbg !483
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 20, !dbg !484
  %269 = load i32, ptr addrspace(271) %268, align 4, !dbg !484
  %270 = and i32 %269, -4, !dbg !485
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 %270, !dbg !486
  %272 = addrspacecast ptr addrspace(271) %271 to ptr, !dbg !487
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 16, !dbg !488
  %274 = load ptr addrspace(271), ptr addrspace(271) %273, align 4, !dbg !488
  %275 = addrspacecast ptr addrspace(271) %274 to ptr, !dbg !489
  call void @Dialog_Init(ptr noundef %272, ptr noundef %275, i32 noundef 0) #5, !dbg !490
    #dbg_value(i32 0, !234, !DIExpression(), !236)
    #dbg_value(i32 0, !234, !DIExpression(), !236)
  %276 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !491
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 200, !dbg !494
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !495
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 16, !dbg !496
  %280 = load ptr addrspace(271), ptr addrspace(271) %279, align 4, !dbg !496
  %281 = addrspacecast ptr addrspace(271) %280 to ptr, !dbg !497
  call void @TextBox_Init(ptr noundef %278, ptr noundef %281, i32 noundef 0) #5, !dbg !498
  %282 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !499
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 200, !dbg !500
  %284 = addrspacecast ptr addrspace(271) %283 to ptr, !dbg !501
  call void @TextBox_SetUnk50(ptr noundef %284, i32 noundef 0) #5, !dbg !502
    #dbg_value(i32 1, !234, !DIExpression(), !236)
  %285 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !491
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 340, !dbg !491
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !495
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 16, !dbg !496
  %289 = load ptr addrspace(271), ptr addrspace(271) %288, align 4, !dbg !496
  %290 = addrspacecast ptr addrspace(271) %289 to ptr, !dbg !497
  call void @TextBox_Init(ptr noundef %287, ptr noundef %290, i32 noundef 0) #5, !dbg !498
  %291 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !499
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 340, !dbg !499
  %293 = addrspacecast ptr addrspace(271) %292 to ptr, !dbg !501
  call void @TextBox_SetUnk50(ptr noundef %293, i32 noundef 0) #5, !dbg !502
    #dbg_value(i32 2, !234, !DIExpression(), !236)
  %294 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !503
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 1668, !dbg !505
  %296 = load i32, ptr addrspace(271) %295, align 4, !dbg !506
  %297 = or i32 %296, 3, !dbg !507
  store i32 %297, ptr addrspace(271) %295, align 4, !dbg !508
  %298 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !509
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 1668, !dbg !510
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !510
  %301 = and i32 %300, 1, !dbg !511
  %302 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !512
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 604, !dbg !512
  store i32 %301, ptr addrspace(271) %303, align 4, !dbg !512
  %304 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !513
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 1668, !dbg !514
  %306 = load i32, ptr addrspace(271) %305, align 4, !dbg !514
  %307 = lshr i32 %306, 1, !dbg !515
  %308 = and i32 %307, 1, !dbg !515
  %309 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !516
  %310 = getelementptr inbounds nuw i8, ptr addrspace(271) %309, i32 608, !dbg !516
  store i32 %308, ptr addrspace(271) %310, align 4, !dbg !516
  %311 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !517
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 520, !dbg !518
  store i32 -1, ptr addrspace(271) %312, align 4, !dbg !519
  %313 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !520
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 616, !dbg !521
  store i32 0, ptr addrspace(271) %314, align 4, !dbg !522
  %315 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !523
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 512, !dbg !524
  store i32 0, ptr addrspace(271) %316, align 4, !dbg !525
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !526
  ret void, !dbg !527
}

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !532 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !535 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !539 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !542 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !549 dso_local i32 @Rand_Libc() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !553 dso_local void @IconWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !554 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !557 dso_local void @MsgWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !558 dso_local void @Dialog_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !561 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !565 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_Term() local_unnamed_addr #1 !dbg !568 {
  tail call void @MsgWin_Term() #5, !dbg !571
  tail call void @IconWin_Term() #5, !dbg !572
  tail call void @Dialog_Term() #5, !dbg !573
    #dbg_value(i32 0, !570, !DIExpression(), !574)
    #dbg_value(i32 0, !570, !DIExpression(), !574)
  %1 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !575
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !578
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !579
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !580
    #dbg_value(i32 1, !570, !DIExpression(), !574)
  %4 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !575
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !575
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !579
  tail call void @Flash_Destroy(ptr noundef %6) #5, !dbg !580
    #dbg_value(i32 2, !570, !DIExpression(), !574)
  %7 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !581
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !583
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !583
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !584
  br i1 %10, label %16, label %11, !dbg !585

11:                                               ; preds = %0
  %12 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !586
  tail call void @Heap_Free(ptr noundef %12) #5, !dbg !588
  %13 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !589
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !590
  store ptr addrspace(271) null, ptr addrspace(271) %14, align 4, !dbg !591
  %15 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !592
  br label %16, !dbg !594

16:                                               ; preds = %11, %0
  %17 = phi ptr addrspace(271) [ %15, %11 ], [ %7, %0 ], !dbg !592
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !595
  br i1 %18, label %21, label %19, !dbg !596

19:                                               ; preds = %16
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !597
  tail call void @Heap_Free(ptr noundef %20) #5, !dbg !599
  store ptr addrspace(271) null, ptr @gDiscFusion, align 4, !dbg !600
  br label %21, !dbg !601

21:                                               ; preds = %19, %16
  ret void, !dbg !602
}

; Function Attrs: noimplicitfloat
declare !dbg !603 dso_local void @MsgWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !604 dso_local void @IconWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !605 dso_local void @Dialog_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !606 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !609 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_Draw() local_unnamed_addr #1 !dbg !612 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !638
    #dbg_assign(i1 poison, !614, !DIExpression(), !638, ptr %1, !DIExpression(), !639)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !640
    #dbg_assign(i1 poison, !620, !DIExpression(), !640, ptr %2, !DIExpression(), !639)
  %3 = alloca [64 x i8], align 16, !DIAssignID !641
    #dbg_assign(i1 poison, !629, !DIExpression(), !641, ptr %3, !DIExpression(), !639)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !642
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !643
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !644
  %4 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !645
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 108, !dbg !646
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !646
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !645
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !647
  %8 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !648
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !649
    #dbg_value(ptr addrspace(271) %9, !633, !DIExpression(), !639)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !650
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #5, !dbg !651
  %11 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !652
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 528, !dbg !653
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !654
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #5, !dbg !655
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #5, !dbg !656
  %14 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !657
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 536, !dbg !658
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !659
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #5, !dbg !660
    #dbg_value(i32 0, !635, !DIExpression(), !639)
    #dbg_value(i32 0, !635, !DIExpression(), !639)
  %17 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 0) #5, !dbg !661
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !664
  %18 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !665
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 604, !dbg !667
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !665
  %21 = icmp eq i32 %20, 0, !dbg !668
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 200, !dbg !669
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !669
  %24 = select i1 %21, i32 346, i32 348
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %24, ptr noundef %23) #5, !dbg !669
    #dbg_value(i32 1, !635, !DIExpression(), !639)
  %25 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 1) #5, !dbg !661
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !664
  %26 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !665
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 608, !dbg !665
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !665
  %29 = icmp eq i32 %28, 0, !dbg !670
  %30 = select i1 %29, i32 347, i32 349, !dbg !671
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 340, !dbg !669
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !669
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %30, ptr noundef %32) #5, !dbg !669
    #dbg_value(i32 2, !635, !DIExpression(), !639)
    #dbg_value(i32 0, !636, !DIExpression(), !639)
    #dbg_value(i32 0, !637, !DIExpression(), !639)
  %33 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !672
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 484, !dbg !673
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 500, !dbg !674
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !674
  %37 = getelementptr inbounds i32, ptr addrspace(271) %34, i32 %36, !dbg !672
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !675
  switch i32 %38, label %51 [
    i32 0, label %39
    i32 1, label %43
  ], !dbg !676

39:                                               ; preds = %0
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 604, !dbg !677
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !680
  %42 = icmp eq i32 %41, 0, !dbg !681
  br i1 %42, label %47, label %51, !dbg !682

43:                                               ; preds = %0
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 608, !dbg !683
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !683
  %46 = icmp eq i32 %45, 0, !dbg !685
  br i1 %46, label %47, label %51, !dbg !686

47:                                               ; preds = %43, %39
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 628, !dbg !687
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !687
  %50 = shl nsw i32 %49, 6, !dbg !687
  br label %51, !dbg !688

51:                                               ; preds = %47, %43, %39, %0
  %52 = phi i32 [ 0, %0 ], [ 0, %39 ], [ 0, %43 ], [ %50, %47 ], !dbg !639
  %53 = phi i32 [ 0, %0 ], [ 64, %39 ], [ 128, %43 ], [ 0, %47 ], !dbg !639
    #dbg_value(i32 %53, !637, !DIExpression(), !639)
    #dbg_value(i32 %52, !636, !DIExpression(), !639)
  store i32 %52, ptr %2, align 4, !dbg !688, !DIAssignID !689
    #dbg_assign(i32 %52, !620, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !689, ptr %2, !DIExpression(), !639)
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !690
  store i32 %53, ptr %54, align 4, !dbg !691, !DIAssignID !692
    #dbg_assign(i32 %53, !620, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !692, ptr %54, !DIExpression(), !639)
  %55 = add nsw i32 %52, 64, !dbg !693
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !694
  store i32 %55, ptr %56, align 4, !dbg !695, !DIAssignID !696
    #dbg_assign(i32 %55, !620, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !696, ptr %56, !DIExpression(), !639)
  %57 = add nuw nsw i32 %53, 64, !dbg !697
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !698
  store i32 %57, ptr %58, align 4, !dbg !699, !DIAssignID !700
    #dbg_assign(i32 %57, !620, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !700, ptr %58, !DIExpression(), !639)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #5, !dbg !701
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !702
  %59 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !703
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 628, !dbg !704
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !705
  %62 = xor i32 %61, 1, !dbg !706
  store i32 %62, ptr addrspace(271) %60, align 4, !dbg !707
  %63 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !708
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 20, !dbg !709
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !710
  call void @Flash_Draw(ptr noundef %65) #5, !dbg !711
  call void @IconWin_Draw() #5, !dbg !712
  %66 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !713
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 520, !dbg !714
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !714
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %68) #5, !dbg !715
  call void @Dialog_Draw(i32 noundef 1) #5, !dbg !716
  %69 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !717
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !717
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !718
  call void @Flash_Draw(ptr noundef %71) #5, !dbg !719
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !720
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !720
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !720
  ret void, !dbg !721
}

; Function Attrs: noimplicitfloat
declare !dbg !722 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !725 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !730 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !733 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !734 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !746 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !747 dso_local void @IconWin_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !748 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !751 dso_local void @Dialog_Draw(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_Update() local_unnamed_addr #1 !dbg !752 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !755
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !757
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !757
  %4 = and i32 %3, 256, !dbg !758
  %5 = icmp eq i32 %4, 0, !dbg !759
  br i1 %5, label %6, label %49, !dbg !760

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !761
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 488, !dbg !763
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !763
  %10 = icmp sgt i32 %9, 0, !dbg !764
  br i1 %10, label %11, label %14, !dbg !765

11:                                               ; preds = %6
  %12 = add nsw i32 %9, -1, !dbg !766
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !768
  %13 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !769
  br label %14, !dbg !771

14:                                               ; preds = %11, %6
  %15 = phi ptr addrspace(271) [ %13, %11 ], [ %7, %6 ], !dbg !769
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 480, !dbg !772
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !772
  %18 = and i32 %17, 8, !dbg !773
  %19 = icmp eq i32 %18, 0, !dbg !774
  br i1 %19, label %42, label %20, !dbg !775

20:                                               ; preds = %14
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 516, !dbg !776
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !776
  %23 = icmp eq i32 %22, 0, !dbg !779
  br i1 %23, label %24, label %42, !dbg !780

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 520, !dbg !781
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !781
  %27 = and i32 %26, -2, !dbg !782
  %28 = icmp eq i32 %27, 64, !dbg !782
  br i1 %28, label %29, label %42, !dbg !782

29:                                               ; preds = %24
  %30 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !783
  %31 = icmp eq i32 %30, 5, !dbg !786
  %32 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !787
  br i1 %31, label %33, label %42, !dbg !790

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 484, !dbg !791
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 500, !dbg !793
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !793
  %37 = getelementptr inbounds i32, ptr addrspace(271) %34, i32 %36, !dbg !794
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !794
  %39 = add nsw i32 %38, 3, !dbg !795
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 504, !dbg !796
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !797
  %41 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !787
  br label %42, !dbg !798

42:                                               ; preds = %24, %20, %33, %29, %14
  %43 = phi ptr addrspace(271) [ %15, %24 ], [ %15, %20 ], [ %41, %33 ], [ %32, %29 ], [ %15, %14 ], !dbg !787
    #dbg_value(i32 0, !754, !DIExpression(), !799)
    #dbg_value(i32 0, !754, !DIExpression(), !799)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 20, !dbg !800
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !801
  tail call void @Flash_Advance(ptr noundef %45) #5, !dbg !802
    #dbg_value(i32 1, !754, !DIExpression(), !799)
  %46 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !787
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 64, !dbg !787
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !801
  tail call void @Flash_Advance(ptr noundef %48) #5, !dbg !802
    #dbg_value(i32 2, !754, !DIExpression(), !799)
  br label %49, !dbg !803

49:                                               ; preds = %42, %0
  ret void, !dbg !803
}

; Function Attrs: noimplicitfloat
declare !dbg !804 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !807 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_UpdateDisc() local_unnamed_addr #1 !dbg !808 {
  %1 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !827
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 516, !dbg !829
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !829
  %4 = icmp eq i32 %3, 0, !dbg !830
  br i1 %4, label %232, label %5, !dbg !831

5:                                                ; preds = %0
  %6 = tail call i32 @Disc_GetDriveState() #5, !dbg !832
    #dbg_value(i32 %6, !810, !DIExpression(), !833)
  %7 = icmp eq i32 %6, 0, !dbg !834
    #dbg_value(i1 %7, !814, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !833)
  %8 = icmp eq i32 %6, 1, !dbg !835
    #dbg_value(i1 %8, !812, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !833)
  %9 = icmp eq i32 %6, 4, !dbg !836
    #dbg_value(i1 %9, !811, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !833)
  %10 = icmp eq i32 %6, 7, !dbg !837
    #dbg_value(i1 %10, !813, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !833)
  %11 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !838
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 516, !dbg !839
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !840
  switch i32 %13, label %232 [
    i32 1, label %14
    i32 2, label %17
    i32 3, label %31
    i32 4, label %35
    i32 5, label %46
    i32 6, label %90
    i32 7, label %121
    i32 8, label %129
    i32 9, label %131
    i32 10, label %139
    i32 11, label %181
    i32 12, label %196
    i32 13, label %200
    i32 14, label %208
  ], !dbg !841

14:                                               ; preds = %5
  tail call void @Dialog_SetChoices(i32 noundef 1) #5, !dbg !842
  tail call void @Dialog_SetCursor(i32 noundef 1) #5, !dbg !843
  tail call void @Dialog_Start(i32 noundef 0) #5, !dbg !844
  %15 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !845
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 516, !dbg !846
  store i32 2, ptr addrspace(271) %16, align 4, !dbg !847
  tail call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !848
  tail call void @Bgm_FadeOutStep() #5, !dbg !849
  br label %232, !dbg !850

17:                                               ; preds = %5
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 612, !dbg !851
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !851
  %20 = add nsw i32 %19, 20, !dbg !852
  tail call void @Dialog_SetMsg(i32 noundef %20) #5, !dbg !853
  %21 = tail call i32 @Dialog_Input(i32 noundef 0) #5, !dbg !854
    #dbg_value(i32 %21, !815, !DIExpression(), !833)
  %22 = icmp slt i32 %21, 0, !dbg !855
  br i1 %22, label %23, label %26, !dbg !857

23:                                               ; preds = %17
  %24 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !858
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 516, !dbg !860
  store i32 14, ptr addrspace(271) %25, align 4, !dbg !861
  tail call void @Dialog_Start(i32 noundef 1) #5, !dbg !862
  br label %232, !dbg !863

26:                                               ; preds = %17
  %27 = icmp eq i32 %21, 0, !dbg !864
  br i1 %27, label %232, label %28, !dbg !866

28:                                               ; preds = %26
  tail call void @Dialog_SetChoices(i32 noundef 0) #5, !dbg !867
  %29 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !869
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 516, !dbg !870
  store i32 3, ptr addrspace(271) %30, align 4, !dbg !871
  br label %232, !dbg !872

31:                                               ; preds = %5
  tail call void @Dialog_SetMsg(i32 noundef 22) #5, !dbg !873
  br i1 %8, label %32, label %232, !dbg !874

32:                                               ; preds = %31
  %33 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !876
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 516, !dbg !878
  store i32 4, ptr addrspace(271) %34, align 4, !dbg !879
  br label %232, !dbg !880

35:                                               ; preds = %5
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 612, !dbg !881
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !881
  %38 = add nsw i32 %37, 23, !dbg !882
  tail call void @Dialog_SetMsg(i32 noundef %38) #5, !dbg !883
  br i1 %7, label %39, label %232, !dbg !884

39:                                               ; preds = %35
  %40 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !886
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 516, !dbg !888
  store i32 5, ptr addrspace(271) %41, align 4, !dbg !889
  tail call void @Dialog_SetMsg(i32 noundef 25) #5, !dbg !890
  %42 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !891
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 620, !dbg !892
  store i32 0, ptr addrspace(271) %43, align 4, !dbg !893
  %44 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !894
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 636, !dbg !895
  store i32 240, ptr addrspace(271) %45, align 4, !dbg !896
  br label %232, !dbg !897

46:                                               ; preds = %5
  br i1 %9, label %47, label %76, !dbg !898

47:                                               ; preds = %46
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 632, !dbg !899
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !899
  %50 = icmp eq i32 %49, 0, !dbg !900
  br i1 %50, label %51, label %74, !dbg !901

51:                                               ; preds = %47
  %52 = tail call i32 @DiscFusion_Identify() #7, !dbg !902
    #dbg_value(i32 %52, !816, !DIExpression(), !903)
  %53 = icmp eq i32 %52, 99, !dbg !904
  br i1 %53, label %232, label %54, !dbg !906

54:                                               ; preds = %51
  %55 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !907
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 612, !dbg !909
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !909
  %58 = icmp eq i32 %57, %52, !dbg !910
  br i1 %58, label %59, label %61, !dbg !911

59:                                               ; preds = %54
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 516, !dbg !912
  store i32 6, ptr addrspace(271) %60, align 4, !dbg !914
  tail call void @Dialog_Start(i32 noundef 1) #5, !dbg !915
  br label %232, !dbg !916

61:                                               ; preds = %54
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 620, !dbg !917
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !917
  %64 = icmp eq i32 %63, 64, !dbg !919
  br i1 %64, label %65, label %70, !dbg !920

65:                                               ; preds = %61
  tail call void @Dialog_SetChoices(i32 noundef 1) #5, !dbg !921
  tail call void @Dialog_SetCursor(i32 noundef 1) #5, !dbg !923
  %66 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !924
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 516, !dbg !925
  store i32 11, ptr addrspace(271) %67, align 4, !dbg !926
  %68 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !927
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 640, !dbg !928
  store i32 0, ptr addrspace(271) %69, align 4, !dbg !929
  br label %232, !dbg !930

70:                                               ; preds = %61
  %71 = add nsw i32 %63, 1, !dbg !931
  store i32 %71, ptr addrspace(271) %62, align 4, !dbg !932
  %72 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !933
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 632, !dbg !934
  store i32 3, ptr addrspace(271) %73, align 4, !dbg !935
  br label %232

74:                                               ; preds = %47
  %75 = add nsw i32 %49, -1, !dbg !936
  store i32 %75, ptr addrspace(271) %48, align 4, !dbg !938
  br label %232

76:                                               ; preds = %46
  br i1 %8, label %77, label %78, !dbg !939

77:                                               ; preds = %76
  store i32 4, ptr addrspace(271) %12, align 4, !dbg !941
  br label %232, !dbg !943

78:                                               ; preds = %76
  br i1 %10, label %79, label %232, !dbg !944

79:                                               ; preds = %78
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 636, !dbg !946
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !946
  %82 = icmp eq i32 %81, 0, !dbg !949
  br i1 %82, label %83, label %88, !dbg !950

83:                                               ; preds = %79
  tail call void @Dialog_SetChoices(i32 noundef 1) #5, !dbg !951
  tail call void @Dialog_SetCursor(i32 noundef 1) #5, !dbg !953
  %84 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !954
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 516, !dbg !955
  store i32 11, ptr addrspace(271) %85, align 4, !dbg !956
  %86 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !957
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 640, !dbg !958
  store i32 1, ptr addrspace(271) %87, align 4, !dbg !959
  br label %232, !dbg !960

88:                                               ; preds = %79
  %89 = add nsw i32 %81, -1, !dbg !961
  store i32 %89, ptr addrspace(271) %80, align 4, !dbg !963
  br label %232

90:                                               ; preds = %5
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 612, !dbg !964
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !964
  %93 = icmp eq i32 %92, 0, !dbg !966
  %94 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !967
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 1668, !dbg !967
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !967
  %97 = select i1 %93, i32 1, i32 2
  %98 = or i32 %96, %97, !dbg !967
  store i32 %98, ptr addrspace(271) %95, align 4, !dbg !967
  %99 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !968
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 1668, !dbg !970
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !971
  %102 = or i32 %101, 3, !dbg !972
  store i32 %102, ptr addrspace(271) %100, align 4, !dbg !973
  %103 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !974
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 1668, !dbg !975
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !975
  %106 = and i32 %105, 1, !dbg !976
  %107 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !977
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 604, !dbg !977
  store i32 %106, ptr addrspace(271) %108, align 4, !dbg !977
  %109 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !978
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 1668, !dbg !979
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !979
  %112 = lshr i32 %111, 1, !dbg !980
  %113 = and i32 %112, 1, !dbg !980
  %114 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !981
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 608, !dbg !981
  store i32 %113, ptr addrspace(271) %115, align 4, !dbg !981
  %116 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !982
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 64, !dbg !982
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !983
  tail call void @Flash_GotoLabel(ptr noundef %118, ptr noundef nonnull @.str.6, i32 noundef 1) #5, !dbg !984
  %119 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !985
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 516, !dbg !986
  store i32 7, ptr addrspace(271) %120, align 4, !dbg !987
  br label %232, !dbg !988

121:                                              ; preds = %5
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 72, !dbg !989
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !989
  %124 = and i32 %123, 2, !dbg !991
  %125 = icmp eq i32 %124, 0, !dbg !992
  br i1 %125, label %232, label %126, !dbg !993

126:                                              ; preds = %121
  tail call void @Dialog_Start(i32 noundef 0) #5, !dbg !994
  tail call void @Dialog_SetMsg(i32 noundef 27) #5, !dbg !996
  %127 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !997
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 516, !dbg !998
  store i32 8, ptr addrspace(271) %128, align 4, !dbg !999
  br label %232, !dbg !1000

129:                                              ; preds = %5
  br i1 %8, label %130, label %232, !dbg !1001

130:                                              ; preds = %129
  store i32 9, ptr addrspace(271) %12, align 4, !dbg !1003
  br label %232, !dbg !1005

131:                                              ; preds = %5
  tail call void @Dialog_SetMsg(i32 noundef 28) #5, !dbg !1006
  br i1 %7, label %132, label %232, !dbg !1007

132:                                              ; preds = %131
  %133 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1009
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 516, !dbg !1011
  store i32 10, ptr addrspace(271) %134, align 4, !dbg !1012
  %135 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1013
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 620, !dbg !1014
  store i32 0, ptr addrspace(271) %136, align 4, !dbg !1015
  %137 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1016
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 636, !dbg !1017
  store i32 240, ptr addrspace(271) %138, align 4, !dbg !1018
  br label %232, !dbg !1019

139:                                              ; preds = %5
  tail call void @Dialog_SetMsg(i32 noundef 25) #5, !dbg !1020
  br i1 %9, label %140, label %165, !dbg !1021

140:                                              ; preds = %139
  %141 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1022
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 632, !dbg !1023
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !1023
  %144 = icmp eq i32 %143, 0, !dbg !1024
  br i1 %144, label %145, label %163, !dbg !1025

145:                                              ; preds = %140
  %146 = tail call i32 @DiscFusion_Identify() #7, !dbg !1026
    #dbg_value(i32 %146, !822, !DIExpression(), !1027)
  switch i32 %146, label %150 [
    i32 99, label %232
    i32 2, label %147
  ], !dbg !1028

147:                                              ; preds = %145
  %148 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1030
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 516, !dbg !1033
  store i32 14, ptr addrspace(271) %149, align 4, !dbg !1034
  tail call void @Dialog_Start(i32 noundef 1) #5, !dbg !1035
  br label %232, !dbg !1036

150:                                              ; preds = %145
  %151 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1037
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 620, !dbg !1039
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1039
  %154 = icmp eq i32 %153, 64, !dbg !1040
  br i1 %154, label %155, label %159, !dbg !1041

155:                                              ; preds = %150
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 516, !dbg !1042
  store i32 13, ptr addrspace(271) %156, align 4, !dbg !1044
  %157 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1045
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 640, !dbg !1046
  store i32 0, ptr addrspace(271) %158, align 4, !dbg !1047
  br label %232, !dbg !1048

159:                                              ; preds = %150
  %160 = add nsw i32 %153, 1, !dbg !1049
  store i32 %160, ptr addrspace(271) %152, align 4, !dbg !1050
  %161 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1051
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 632, !dbg !1052
  store i32 3, ptr addrspace(271) %162, align 4, !dbg !1053
  br label %232

163:                                              ; preds = %140
  %164 = add nsw i32 %143, -1, !dbg !1054
  store i32 %164, ptr addrspace(271) %142, align 4, !dbg !1056
  br label %232

165:                                              ; preds = %139
  br i1 %8, label %166, label %169, !dbg !1057

166:                                              ; preds = %165
  %167 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1059
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 516, !dbg !1061
  store i32 9, ptr addrspace(271) %168, align 4, !dbg !1062
  br label %232, !dbg !1063

169:                                              ; preds = %165
  br i1 %10, label %170, label %232, !dbg !1064

170:                                              ; preds = %169
  %171 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1066
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 636, !dbg !1069
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !1069
  %174 = icmp eq i32 %173, 0, !dbg !1070
  br i1 %174, label %175, label %179, !dbg !1071

175:                                              ; preds = %170
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 516, !dbg !1072
  store i32 13, ptr addrspace(271) %176, align 4, !dbg !1074
  %177 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1075
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 640, !dbg !1076
  store i32 1, ptr addrspace(271) %178, align 4, !dbg !1077
  br label %232, !dbg !1078

179:                                              ; preds = %170
  %180 = add nsw i32 %173, -1, !dbg !1079
  store i32 %180, ptr addrspace(271) %172, align 4, !dbg !1081
  br label %232

181:                                              ; preds = %5
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 640, !dbg !1082
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !1082
  %184 = icmp eq i32 %183, 0, !dbg !1084
  %185 = select i1 %184, i32 26, i32 30
  tail call void @Dialog_SetMsg(i32 noundef %185) #5, !dbg !1085
  %186 = tail call i32 @Dialog_Input(i32 noundef 0) #5, !dbg !1086
    #dbg_value(i32 %186, !815, !DIExpression(), !833)
  %187 = icmp slt i32 %186, 0, !dbg !1087
  br i1 %187, label %188, label %191, !dbg !1089

188:                                              ; preds = %181
  %189 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1090
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 516, !dbg !1092
  store i32 3, ptr addrspace(271) %190, align 4, !dbg !1093
  tail call void @Dialog_SetChoices(i32 noundef 0) #5, !dbg !1094
  br label %232, !dbg !1095

191:                                              ; preds = %181
  %192 = icmp eq i32 %186, 0, !dbg !1096
  br i1 %192, label %232, label %193, !dbg !1098

193:                                              ; preds = %191
  tail call void @Dialog_SetChoices(i32 noundef 0) #5, !dbg !1099
  %194 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1101
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 516, !dbg !1102
  store i32 12, ptr addrspace(271) %195, align 4, !dbg !1103
  br label %232, !dbg !1104

196:                                              ; preds = %5
  tail call void @Dialog_SetMsg(i32 noundef 22) #5, !dbg !1105
  br i1 %8, label %197, label %232, !dbg !1106

197:                                              ; preds = %196
  %198 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1108
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 516, !dbg !1110
  store i32 9, ptr addrspace(271) %199, align 4, !dbg !1111
  br label %232, !dbg !1112

200:                                              ; preds = %5
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 640, !dbg !1113
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1113
  %203 = icmp eq i32 %202, 0, !dbg !1115
  %204 = select i1 %203, i32 29, i32 31
  tail call void @Dialog_SetMsg(i32 noundef %204) #5, !dbg !1116
  br i1 %8, label %205, label %232, !dbg !1117

205:                                              ; preds = %200
  %206 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1119
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 516, !dbg !1121
  store i32 9, ptr addrspace(271) %207, align 4, !dbg !1122
  br label %232, !dbg !1123

208:                                              ; preds = %5
  %209 = tail call i32 @Dialog_IsClosed() #5, !dbg !1124
  %210 = icmp eq i32 %209, 0, !dbg !1126
  br i1 %210, label %232, label %211, !dbg !1127

211:                                              ; preds = %208
  tail call void @Adx_StopAll() #5, !dbg !1128
  tail call void @Bgm_Play(i32 noundef 68379) #5, !dbg !1130
  %212 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1131
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 516, !dbg !1132
  store i32 0, ptr addrspace(271) %213, align 4, !dbg !1133
  %214 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1134
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 612, !dbg !1136
  %216 = load i32, ptr addrspace(271) %215, align 4, !dbg !1136
  %217 = icmp eq i32 %216, 0, !dbg !1137
  %218 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1138
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 1668, !dbg !1138
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1138
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 504, !dbg !1138
  br i1 %217, label %222, label %227, !dbg !1139

222:                                              ; preds = %211
  %223 = and i32 %220, 1, !dbg !1140
  %224 = icmp eq i32 %223, 0, !dbg !1143
  br i1 %224, label %226, label %225, !dbg !1144

225:                                              ; preds = %222
  store i32 6, ptr addrspace(271) %221, align 4, !dbg !1145
  br label %232, !dbg !1147

226:                                              ; preds = %222
  store i32 7, ptr addrspace(271) %221, align 4, !dbg !1148
  br label %232

227:                                              ; preds = %211
  %228 = and i32 %220, 2, !dbg !1150
  %229 = icmp eq i32 %228, 0, !dbg !1153
  br i1 %229, label %231, label %230, !dbg !1154

230:                                              ; preds = %227
  store i32 6, ptr addrspace(271) %221, align 4, !dbg !1155
  br label %232, !dbg !1157

231:                                              ; preds = %227
  store i32 7, ptr addrspace(271) %221, align 4, !dbg !1158
  br label %232

232:                                              ; preds = %159, %163, %145, %155, %147, %70, %74, %51, %65, %59, %14, %90, %5, %26, %28, %23, %32, %31, %39, %35, %78, %88, %83, %77, %126, %121, %130, %129, %132, %131, %169, %179, %175, %166, %191, %193, %188, %197, %196, %205, %200, %226, %225, %231, %230, %208, %0
  ret void, !dbg !1160
}

; Function Attrs: noimplicitfloat
declare !dbg !1161 dso_local i32 @Disc_GetDriveState() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1162 dso_local void @Dialog_SetChoices(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1163 dso_local void @Dialog_SetCursor(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1164 dso_local void @Dialog_Start(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1165 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1166 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1167 dso_local void @Dialog_SetMsg(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1168 dso_local i32 @Dialog_Input(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1169 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1172 dso_local i32 @Dialog_IsClosed() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1173 dso_local void @Adx_StopAll() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1174 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_UpdateTalk() local_unnamed_addr #1 !dbg !1175 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1176
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1178
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1178
  %4 = and i32 %3, 256, !dbg !1179
  %5 = icmp eq i32 %4, 0, !dbg !1180
  br i1 %5, label %6, label %91, !dbg !1181

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1182
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 512, !dbg !1184
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1184
  %10 = icmp eq i32 %9, 0, !dbg !1185
  br i1 %10, label %11, label %37, !dbg !1186

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 504, !dbg !1187
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1187
  %14 = icmp eq i32 %13, 0, !dbg !1190
  br i1 %14, label %91, label %15, !dbg !1191

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 520, !dbg !1192
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1192
  %18 = icmp eq i32 %17, -1, !dbg !1194
  br i1 %18, label %39, label %19, !dbg !1195

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1196
  %21 = icmp eq i32 %20, 5, !dbg !1197
  %22 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1198
  br i1 %21, label %39, label %23, !dbg !1199

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 504, !dbg !1200
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1200
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 508, !dbg !1201
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1201
  %28 = icmp eq i32 %25, %27, !dbg !1202
  br i1 %28, label %29, label %39, !dbg !1203

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1204
  %31 = and i32 %30, 512, !dbg !1207
  %32 = icmp eq i32 %31, 0, !dbg !1208
  br i1 %32, label %91, label %33, !dbg !1209

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1210
  %35 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1212
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 512, !dbg !1213
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1214
  br label %91, !dbg !1215

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1216
  %38 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1198
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1198
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 504, !dbg !1218
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1219
  switch i32 %42, label %67 [
    i32 1, label %43
    i32 2, label %45
    i32 3, label %47
    i32 4, label %54
    i32 5, label %61
    i32 6, label %63
    i32 7, label %65
  ], !dbg !1220

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1221
  store i32 64, ptr addrspace(271) %44, align 4, !dbg !1223
  br label %67, !dbg !1224

45:                                               ; preds = %39
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1225
  store i32 65, ptr addrspace(271) %46, align 4, !dbg !1226
  br label %67, !dbg !1227

47:                                               ; preds = %39
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 604, !dbg !1228
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1230
  %50 = icmp eq i32 %49, 0, !dbg !1231
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1232
  br i1 %50, label %53, label %52, !dbg !1233

52:                                               ; preds = %47
  store i32 82, ptr addrspace(271) %51, align 4, !dbg !1234
  br label %67, !dbg !1236

53:                                               ; preds = %47
  store i32 66, ptr addrspace(271) %51, align 4, !dbg !1237
  br label %67

54:                                               ; preds = %39
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 608, !dbg !1239
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1239
  %57 = icmp eq i32 %56, 0, !dbg !1241
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1242
  br i1 %57, label %60, label %59, !dbg !1243

59:                                               ; preds = %54
  store i32 83, ptr addrspace(271) %58, align 4, !dbg !1244
  br label %67, !dbg !1246

60:                                               ; preds = %54
  store i32 67, ptr addrspace(271) %58, align 4, !dbg !1247
  br label %67

61:                                               ; preds = %39
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1249
  store i32 70, ptr addrspace(271) %62, align 4, !dbg !1250
  br label %67, !dbg !1251

63:                                               ; preds = %39
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1252
  store i32 71, ptr addrspace(271) %64, align 4, !dbg !1253
  br label %67, !dbg !1254

65:                                               ; preds = %39
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 520, !dbg !1255
  store i32 72, ptr addrspace(271) %66, align 4, !dbg !1256
  br label %67, !dbg !1257

67:                                               ; preds = %59, %60, %52, %53, %39, %65, %63, %61, %45, %43
  %68 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1258
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 504, !dbg !1260
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1260
  %71 = icmp eq i32 %70, 6, !dbg !1261
  br i1 %71, label %72, label %79, !dbg !1262

72:                                               ; preds = %67
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 484, !dbg !1263
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 500, !dbg !1265
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1265
  %76 = getelementptr inbounds i32, ptr addrspace(271) %73, i32 %75, !dbg !1266
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1266
  %78 = add nsw i32 %77, 3, !dbg !1267
  br label %79, !dbg !1268

79:                                               ; preds = %67, %72
  %80 = phi i32 [ %78, %72 ], [ 0, %67 ], !dbg !1269
  store i32 %80, ptr addrspace(271) %69, align 4, !dbg !1269
  %81 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1270
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 12, !dbg !1271
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !1271
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1270
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 520, !dbg !1272
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1272
  tail call void @Voice_PlayWithSubtitle(ptr noundef %84, i32 noundef 34661, i32 noundef %86) #5, !dbg !1273
  %87 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1274
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 504, !dbg !1275
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !1276
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 508, !dbg !1277
  store i32 %89, ptr addrspace(271) %90, align 4, !dbg !1278
  br label %91, !dbg !1279

91:                                               ; preds = %29, %33, %11, %0, %79
  ret void, !dbg !1280
}

; Function Attrs: noimplicitfloat
declare !dbg !1281 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1284 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #1 !dbg !1287 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1296
    #dbg_assign(i1 poison, !1297, !DIExpression(), !1296, ptr %2, !DIExpression(), !1307)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1313
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1314
    #dbg_assign(i1 poison, !1297, !DIExpression(), !1314, ptr %4, !DIExpression(), !1315)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1317
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1318
    #dbg_assign(i1 poison, !1297, !DIExpression(), !1318, ptr %6, !DIExpression(), !1319)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1322
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1323
    #dbg_assign(i1 poison, !1297, !DIExpression(), !1323, ptr %8, !DIExpression(), !1324)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1326
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1327
    #dbg_assign(i1 poison, !1297, !DIExpression(), !1327, ptr %10, !DIExpression(), !1328)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1332
    #dbg_value(ptr %0, !1291, !DIExpression(), !1333)
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1334
  %13 = and i32 %12, 8, !dbg !1335
    #dbg_value(i32 %13, !1292, !DIExpression(), !1333)
  %14 = and i32 %12, 4, !dbg !1336
    #dbg_value(i32 %14, !1293, !DIExpression(), !1333)
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1337
  %16 = and i32 %15, 512, !dbg !1338
    #dbg_value(i32 %16, !1294, !DIExpression(), !1333)
  %17 = and i32 %15, 1024, !dbg !1339
    #dbg_value(i32 %17, !1295, !DIExpression(), !1333)
  %18 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1340
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 28, !dbg !1342
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1342
  %21 = and i32 %20, 2, !dbg !1343
  %22 = icmp eq i32 %21, 0, !dbg !1344
  br i1 %22, label %184, label %23, !dbg !1345

23:                                               ; preds = %1
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 480, !dbg !1346
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1346
  %26 = and i32 %25, 4, !dbg !1347
  %27 = icmp eq i32 %26, 0, !dbg !1348
  br i1 %27, label %28, label %51, !dbg !1349

28:                                               ; preds = %23
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 604, !dbg !1350
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1352
  %31 = icmp eq i32 %30, 0, !dbg !1353
  br i1 %31, label %36, label %32, !dbg !1354

32:                                               ; preds = %28
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 608, !dbg !1355
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1355
  %35 = icmp eq i32 %34, 0, !dbg !1356
  br i1 %35, label %36, label %37, !dbg !1357

36:                                               ; preds = %32, %28
  br label %37

37:                                               ; preds = %32, %36
  %38 = phi i32 [ 1, %36 ], [ 2, %32 ]
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 504, !dbg !1358
  store i32 %38, ptr addrspace(271) %39, align 4, !dbg !1358
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1332, ptr %11, !DIExpression(), !1328)
    #dbg_value(i32 0, !1302, !DIExpression(), !1328)
    #dbg_value(i32 0, !1303, !DIExpression(), !1328)
    #dbg_value(ptr @.str.7, !1304, !DIExpression(), !1328)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !1359
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !1360
  %40 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1361
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 20, !dbg !1362
    #dbg_value(ptr addrspace(271) %41, !1306, !DIExpression(), !1328)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 484, !dbg !1363
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1364
  %44 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.3, i32 noundef %43) #5, !dbg !1365
  %45 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1366
  call void @Flash_FindLabel(ptr noundef %45, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #5, !dbg !1367
  call void @Flash_ClipGotoLabel(ptr noundef %45, ptr noundef nonnull %10, ptr noundef nonnull @.str.7) #5, !dbg !1368
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !1369
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !1369
  %46 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1370
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 480, !dbg !1371
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1372
  %49 = or i32 %48, 4, !dbg !1373
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !1374
  %50 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1375
  br label %51, !dbg !1376

51:                                               ; preds = %37, %23
  %52 = phi ptr addrspace(271) [ %50, %37 ], [ %18, %23 ], !dbg !1375
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 500, !dbg !1377
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1378
  %55 = icmp eq i32 %54, 0, !dbg !1379
  br i1 %55, label %56, label %184, !dbg !1379

56:                                               ; preds = %51
  %57 = icmp eq i32 %13, 0, !dbg !1380
  br i1 %57, label %96, label %58, !dbg !1381

58:                                               ; preds = %56
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1326, ptr %9, !DIExpression(), !1324)
    #dbg_value(i32 0, !1302, !DIExpression(), !1324)
    #dbg_value(i32 0, !1303, !DIExpression(), !1324)
    #dbg_value(ptr @.str.8, !1304, !DIExpression(), !1324)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !1382
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !1383
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 20, !dbg !1384
    #dbg_value(ptr addrspace(271) %59, !1306, !DIExpression(), !1324)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 484, !dbg !1385
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1386
  %62 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.3, i32 noundef %61) #5, !dbg !1387
  %63 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1388
  call void @Flash_FindLabel(ptr noundef %63, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #5, !dbg !1389
  call void @Flash_ClipGotoLabel(ptr noundef %63, ptr noundef nonnull %8, ptr noundef nonnull @.str.8) #5, !dbg !1390
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !1391
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !1391
  %64 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1392
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 484, !dbg !1394
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 500, !dbg !1395
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1395
  %68 = getelementptr inbounds i32, ptr addrspace(271) %65, i32 %67, !dbg !1392
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1396
  %70 = add nsw i32 %69, -1, !dbg !1397
  store i32 %70, ptr addrspace(271) %68, align 4, !dbg !1398
  %71 = icmp slt i32 %69, 1, !dbg !1399
  br i1 %71, label %72, label %78, !dbg !1400

72:                                               ; preds = %58
  %73 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1401
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 484, !dbg !1403
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 500, !dbg !1404
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1404
  %77 = getelementptr inbounds i32, ptr addrspace(271) %74, i32 %76, !dbg !1401
  store i32 1, ptr addrspace(271) %77, align 4, !dbg !1405
  br label %78, !dbg !1406

78:                                               ; preds = %72, %58
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1322, ptr %7, !DIExpression(), !1319)
    #dbg_value(i32 0, !1302, !DIExpression(), !1319)
    #dbg_value(i32 0, !1303, !DIExpression(), !1319)
    #dbg_value(ptr @.str.7, !1304, !DIExpression(), !1319)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1407
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1408
  %79 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1409
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 20, !dbg !1410
    #dbg_value(ptr addrspace(271) %80, !1306, !DIExpression(), !1319)
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 484, !dbg !1411
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1412
  %83 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.3, i32 noundef %82) #5, !dbg !1413
  %84 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !1414
  call void @Flash_FindLabel(ptr noundef %84, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #5, !dbg !1415
  call void @Flash_ClipGotoLabel(ptr noundef %84, ptr noundef nonnull %6, ptr noundef nonnull @.str.7) #5, !dbg !1416
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1417
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1417
  %85 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1418
  %86 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1419
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 624, !dbg !1420
  store i32 0, ptr addrspace(271) %87, align 4, !dbg !1421
  %88 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1422
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 484, !dbg !1423
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 500, !dbg !1424
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1424
  %92 = getelementptr inbounds i32, ptr addrspace(271) %89, i32 %91, !dbg !1422
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1422
  %94 = add nsw i32 %93, 3, !dbg !1425
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 504, !dbg !1426
  store i32 %94, ptr addrspace(271) %95, align 4, !dbg !1427
  br label %184, !dbg !1428

96:                                               ; preds = %56
  %97 = icmp eq i32 %14, 0, !dbg !1429
  br i1 %97, label %136, label %98, !dbg !1430

98:                                               ; preds = %96
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1317, ptr %5, !DIExpression(), !1315)
    #dbg_value(i32 0, !1302, !DIExpression(), !1315)
    #dbg_value(i32 0, !1303, !DIExpression(), !1315)
    #dbg_value(ptr @.str.8, !1304, !DIExpression(), !1315)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1431
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1432
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 20, !dbg !1433
    #dbg_value(ptr addrspace(271) %99, !1306, !DIExpression(), !1315)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 484, !dbg !1434
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1435
  %102 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %101) #5, !dbg !1436
  %103 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !1437
  call void @Flash_FindLabel(ptr noundef %103, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1438
  call void @Flash_ClipGotoLabel(ptr noundef %103, ptr noundef nonnull %4, ptr noundef nonnull @.str.8) #5, !dbg !1439
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1440
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1440
  %104 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1441
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 484, !dbg !1443
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 500, !dbg !1444
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !1444
  %108 = getelementptr inbounds i32, ptr addrspace(271) %105, i32 %107, !dbg !1441
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1445
  %110 = add nsw i32 %109, 1, !dbg !1446
  store i32 %110, ptr addrspace(271) %108, align 4, !dbg !1447
  %111 = icmp sgt i32 %109, 0, !dbg !1448
  br i1 %111, label %112, label %118, !dbg !1449

112:                                              ; preds = %98
  %113 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1450
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 484, !dbg !1452
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 500, !dbg !1453
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1453
  %117 = getelementptr inbounds i32, ptr addrspace(271) %114, i32 %116, !dbg !1450
  store i32 0, ptr addrspace(271) %117, align 4, !dbg !1454
  br label %118, !dbg !1455

118:                                              ; preds = %112, %98
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1313, ptr %3, !DIExpression(), !1307)
    #dbg_value(i32 0, !1302, !DIExpression(), !1307)
    #dbg_value(i32 0, !1303, !DIExpression(), !1307)
    #dbg_value(ptr @.str.7, !1304, !DIExpression(), !1307)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1456
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1457
  %119 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1458
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 20, !dbg !1459
    #dbg_value(ptr addrspace(271) %120, !1306, !DIExpression(), !1307)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 484, !dbg !1460
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1461
  %123 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %122) #5, !dbg !1462
  %124 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1463
  call void @Flash_FindLabel(ptr noundef %124, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !1464
  call void @Flash_ClipGotoLabel(ptr noundef %124, ptr noundef nonnull %2, ptr noundef nonnull @.str.7) #5, !dbg !1465
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1466
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1466
  %125 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1467
  %126 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1468
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 624, !dbg !1469
  store i32 0, ptr addrspace(271) %127, align 4, !dbg !1470
  %128 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1471
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 484, !dbg !1472
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 500, !dbg !1473
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1473
  %132 = getelementptr inbounds i32, ptr addrspace(271) %129, i32 %131, !dbg !1471
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1471
  %134 = add nsw i32 %133, 3, !dbg !1474
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 504, !dbg !1475
  store i32 %134, ptr addrspace(271) %135, align 4, !dbg !1476
  br label %184, !dbg !1477

136:                                              ; preds = %96
  %137 = icmp eq i32 %16, 0, !dbg !1478
  br i1 %137, label %163, label %138, !dbg !1480

138:                                              ; preds = %136
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 604, !dbg !1481
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 484, !dbg !1484
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1485
  %142 = getelementptr inbounds i32, ptr addrspace(271) %139, i32 %141, !dbg !1486
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !1486
  %144 = icmp eq i32 %143, 0, !dbg !1487
  br i1 %144, label %155, label %145, !dbg !1488

145:                                              ; preds = %138
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 480, !dbg !1489
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1491
  %148 = or i32 %147, 1, !dbg !1492
  store i32 %148, ptr addrspace(271) %146, align 4, !dbg !1493
  %149 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1494
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 480, !dbg !1495
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1496
  %152 = or i32 %151, 2, !dbg !1497
  store i32 %152, ptr addrspace(271) %150, align 4, !dbg !1498
  %153 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1499
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 488, !dbg !1500
  store i32 15, ptr addrspace(271) %154, align 4, !dbg !1501
  br label %159, !dbg !1502

155:                                              ; preds = %138
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 612, !dbg !1503
  store i32 %141, ptr addrspace(271) %156, align 4, !dbg !1505
  %157 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1506
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 516, !dbg !1507
  store i32 1, ptr addrspace(271) %158, align 4, !dbg !1508
  call void @Voice_StopWithLip() #5, !dbg !1509
  br label %159

159:                                              ; preds = %155, %145
  %160 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1510
  %161 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1511
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 624, !dbg !1512
  store i32 0, ptr addrspace(271) %162, align 4, !dbg !1513
  br label %184, !dbg !1514

163:                                              ; preds = %136
  %164 = icmp eq i32 %17, 0, !dbg !1515
  br i1 %164, label %172, label %165, !dbg !1517

165:                                              ; preds = %163
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1518
  store i32 0, ptr %0, align 4, !dbg !1520
  %166 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1521
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 20, !dbg !1522
  %168 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !1523
  call void @Flash_GotoLabel(ptr noundef %168, ptr noundef nonnull @.str.9, i32 noundef 1) #5, !dbg !1524
  %169 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1525
  %170 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1526
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 624, !dbg !1527
  store i32 0, ptr addrspace(271) %171, align 4, !dbg !1528
  br label %184, !dbg !1529

172:                                              ; preds = %163
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 624, !dbg !1530
  %174 = load i32, ptr addrspace(271) %173, align 4, !dbg !1532
  %175 = add nsw i32 %174, 1, !dbg !1533
  store i32 %175, ptr addrspace(271) %173, align 4, !dbg !1534
  %176 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1535
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 624, !dbg !1537
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !1537
  %179 = icmp eq i32 %178, 1800, !dbg !1538
  br i1 %179, label %180, label %184, !dbg !1539

180:                                              ; preds = %172
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 504, !dbg !1540
  store i32 5, ptr addrspace(271) %181, align 4, !dbg !1542
  %182 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1543
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 624, !dbg !1544
  store i32 0, ptr addrspace(271) %183, align 4, !dbg !1545
  br label %184, !dbg !1546

184:                                              ; preds = %51, %118, %165, %180, %172, %159, %78, %1
  ret void, !dbg !1547
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @DiscFusion_PlateGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !1298 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1548
    #dbg_assign(i1 poison, !1297, !DIExpression(), !1548, ptr %4, !DIExpression(), !1549)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1550
    #dbg_assign(i1 poison, !1305, !DIExpression(), !1550, ptr %5, !DIExpression(), !1549)
    #dbg_value(i32 %0, !1302, !DIExpression(), !1549)
    #dbg_value(i32 %1, !1303, !DIExpression(), !1549)
    #dbg_value(ptr %2, !1304, !DIExpression(), !1549)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1551
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1552
  %6 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1553
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1554
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1555
    #dbg_value(ptr addrspace(271) %8, !1306, !DIExpression(), !1549)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 484, !dbg !1556
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %1, !dbg !1557
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1557
  %12 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %11) #5, !dbg !1558
  %13 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1559
  call void @Flash_FindLabel(ptr noundef %13, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1560
  call void @Flash_ClipGotoLabel(ptr noundef %13, ptr noundef nonnull %4, ptr noundef %2) #5, !dbg !1561
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1562
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1562
  ret void, !dbg !1563
}

; Function Attrs: noimplicitfloat
declare !dbg !1564 dso_local void @Voice_StopWithLip() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1565 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1568 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @DiscFusion_Run(i32 noundef %0) local_unnamed_addr #1 !dbg !1571 {
  %2 = alloca i32, align 4, !DIAssignID !1613
    #dbg_assign(i1 poison, !1574, !DIExpression(), !1613, ptr %2, !DIExpression(), !1614)
  %3 = alloca %struct.Mission100View, align 4, !DIAssignID !1615
    #dbg_assign(i1 poison, !1575, !DIExpression(), !1615, ptr %3, !DIExpression(), !1616)
    #dbg_value(i32 %0, !1573, !DIExpression(), !1614)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1617
  store i32 1, ptr %2, align 4, !dbg !1618, !DIAssignID !1619
    #dbg_assign(i32 1, !1574, !DIExpression(), !1619, ptr %2, !DIExpression(), !1614)
  tail call void @DiscFusion_Init(i32 noundef %0) #7, !dbg !1620
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1621
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 112
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 1932
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 2092
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 2092
  br label %11, !dbg !1622

11:                                               ; preds = %118, %1
  call void @Gfx_BeginFrame() #5, !dbg !1623
  call void @Pad_Update() #5, !dbg !1624
  call void @Snd_Update() #5, !dbg !1625
  call void @ColorFade_Update() #5, !dbg !1626
  call void @DiscFusion_Update() #7, !dbg !1627
  call void @DiscFusion_UpdateDisc() #7, !dbg !1628
  call void @DiscFusion_UpdateTalk() #7, !dbg !1629
  call void @DiscFusion_Draw() #7, !dbg !1630
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1631
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(3116) %3, i8 0, i64 3116, i1 false), !dbg !1632, !DIAssignID !1633
    #dbg_assign(i8 0, !1575, !DIExpression(), !1633, ptr %3, !DIExpression(), !1616)
  store i32 4, ptr %4, align 4, !dbg !1634, !DIAssignID !1635
    #dbg_assign(i32 4, !1575, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1635, ptr %4, !DIExpression(), !1616)
  %12 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1636
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 516, !dbg !1637
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1637
  %15 = icmp eq i32 %14, 0, !dbg !1638
  %16 = zext i1 %15 to i32, !dbg !1639
  store i32 %16, ptr %5, align 4, !dbg !1640, !DIAssignID !1641
    #dbg_assign(i32 %16, !1575, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1641, ptr %5, !DIExpression(), !1616)
  store i32 2, ptr %6, align 4, !dbg !1642, !DIAssignID !1643
    #dbg_assign(i32 2, !1575, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1643, ptr %6, !DIExpression(), !1616)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 484, !dbg !1644
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1645
  store i32 %18, ptr %7, align 4, !dbg !1646, !DIAssignID !1647
    #dbg_assign(i32 %18, !1575, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1647, ptr %7, !DIExpression(), !1616)
    #dbg_value(i64 0, !1612, !DIExpression(), !1616)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1648
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !1648
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1650
    #dbg_value(ptr %8, !1651, !DIExpression(), !1662)
    #dbg_value(i32 160, !1657, !DIExpression(), !1662)
    #dbg_value(ptr %21, !1658, !DIExpression(), !1662)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !1659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1662)
    #dbg_value(ptr %21, !1660, !DIExpression(), !1662)
  %22 = icmp eq ptr %21, null, !dbg !1664
  br i1 %22, label %71, label %23, !dbg !1666

23:                                               ; preds = %11
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 604, !dbg !1667
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1668
  %26 = icmp eq i32 %25, 0, !dbg !1668
    #dbg_value(i32 poison, !1659, !DIExpression(), !1662)
  %27 = select i1 %26, i32 347, i32 349, !dbg !1669
  %28 = getelementptr inbounds nuw i8, ptr %21, i64 4, !dbg !1670
  %29 = load i32, ptr %28, align 4, !dbg !1670
  %30 = lshr i32 %29, 2, !dbg !1671
  %31 = icmp samesign ult i32 %27, %30, !dbg !1672
  br i1 %31, label %32, label %48, !dbg !1673

32:                                               ; preds = %23
  %33 = zext nneg i32 %27 to i64, !dbg !1674
  %34 = getelementptr inbounds nuw i32, ptr %21, i64 %33, !dbg !1674
  %35 = load i32, ptr %34, align 4, !dbg !1674
  %36 = and i32 %35, -4, !dbg !1675
  %37 = zext i32 %36 to i64, !dbg !1676
  %38 = getelementptr inbounds nuw i8, ptr %21, i64 %37, !dbg !1677
    #dbg_value(ptr %38, !1661, !DIExpression(), !1662)
  %39 = load i16, ptr %38, align 2, !dbg !1678
  %40 = icmp eq i16 %39, -257, !dbg !1680
  br i1 %40, label %41, label %48, !dbg !1681

41:                                               ; preds = %32
  %42 = call i32 @PortA11y_Utf8(ptr noundef nonnull %8, i32 noundef 160, ptr noundef nonnull %38) #5, !dbg !1682
  %43 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1650
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !1648
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1650
    #dbg_value(i64 1, !1612, !DIExpression(), !1616)
    #dbg_value(ptr %10, !1651, !DIExpression(), !1662)
    #dbg_value(i32 160, !1657, !DIExpression(), !1662)
    #dbg_value(ptr %46, !1658, !DIExpression(), !1662)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !1659, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_or, DW_OP_stack_value), !1662)
    #dbg_value(ptr %46, !1660, !DIExpression(), !1662)
  %47 = icmp eq ptr %46, null, !dbg !1683
  br i1 %47, label %71, label %48, !dbg !1684

48:                                               ; preds = %32, %23, %41
  %49 = phi ptr [ %10, %41 ], [ %9, %23 ], [ %9, %32 ]
  %50 = phi ptr addrspace(271) [ %43, %41 ], [ %12, %23 ], [ %12, %32 ]
  %51 = phi ptr [ %46, %41 ], [ %21, %23 ], [ %21, %32 ]
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 608, !dbg !1668
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1668
  %54 = icmp eq i32 %53, 0, !dbg !1668
    #dbg_value(i32 poison, !1659, !DIExpression(), !1662)
  %55 = select i1 %54, i32 348, i32 350, !dbg !1669
  %56 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !1670
  %57 = load i32, ptr %56, align 4, !dbg !1670
  %58 = lshr i32 %57, 2, !dbg !1671
  %59 = icmp samesign ult i32 %55, %58, !dbg !1685
  br i1 %59, label %60, label %71, !dbg !1686

60:                                               ; preds = %48
  %61 = zext nneg i32 %55 to i64, !dbg !1674
  %62 = getelementptr inbounds nuw i32, ptr %51, i64 %61, !dbg !1674
  %63 = load i32, ptr %62, align 4, !dbg !1674
  %64 = and i32 %63, -4, !dbg !1675
  %65 = zext i32 %64 to i64, !dbg !1676
  %66 = getelementptr inbounds nuw i8, ptr %51, i64 %65, !dbg !1687
    #dbg_value(ptr %66, !1661, !DIExpression(), !1662)
  %67 = load i16, ptr %66, align 2, !dbg !1678
  %68 = icmp eq i16 %67, -257, !dbg !1688
  br i1 %68, label %69, label %71, !dbg !1689

69:                                               ; preds = %60
  %70 = call i32 @PortA11y_Utf8(ptr noundef nonnull %49, i32 noundef 160, ptr noundef nonnull %66) #5, !dbg !1682
  br label %71, !dbg !1682

71:                                               ; preds = %11, %69, %60, %48, %41
    #dbg_value(i64 2, !1612, !DIExpression(), !1616)
  %72 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1690
  %73 = icmp eq i32 %72, 5, !dbg !1692
  br i1 %73, label %79, label %74, !dbg !1693

74:                                               ; preds = %71
  %75 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1694
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 520, !dbg !1695
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1695
  %78 = add nsw i32 %77, 1, !dbg !1696
  store i32 %78, ptr %3, align 4, !dbg !1697, !DIAssignID !1698
    #dbg_assign(i32 %78, !1575, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1698, ptr %3, !DIExpression(), !1616)
  br label %79, !dbg !1699

79:                                               ; preds = %74, %71
  call void @Port_Mission100Publish(ptr noundef nonnull %3) #5, !dbg !1700
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1701
  call void @ColorFade_Draw() #5, !dbg !1702
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !1703
  call void @Dma_Flush() #5, !dbg !1704
  call void @File_Stub264D90() #5, !dbg !1705
  %80 = call i32 @ColorFade_IsInDone() #5, !dbg !1706
  %81 = icmp eq i32 %80, 0, !dbg !1708
  br i1 %81, label %95, label %82, !dbg !1709

82:                                               ; preds = %79
  %83 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1710
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 480, !dbg !1713
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1713
  %86 = and i32 %85, 8, !dbg !1714
  %87 = icmp eq i32 %86, 0, !dbg !1715
  br i1 %87, label %88, label %95, !dbg !1716

88:                                               ; preds = %82
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 28, !dbg !1717
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1717
  %91 = and i32 %90, 2, !dbg !1718
  %92 = icmp eq i32 %91, 0, !dbg !1719
  br i1 %92, label %95, label %93, !dbg !1720

93:                                               ; preds = %88
  %94 = or disjoint i32 %85, 8, !dbg !1721
  store i32 %94, ptr addrspace(271) %84, align 4, !dbg !1723
  br label %95, !dbg !1724

95:                                               ; preds = %82, %88, %93, %79
  %96 = call i32 @ColorFade_IsFadingOut() #5, !dbg !1725
  %97 = icmp eq i32 %96, 0, !dbg !1727
  br i1 %97, label %99, label %98, !dbg !1728

98:                                               ; preds = %95
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !1729
  call void @Bgm_FadeOutStep() #5, !dbg !1731
  br label %118, !dbg !1732

99:                                               ; preds = %95
  %100 = call i32 @ColorFade_IsOutDone() #5, !dbg !1733
  %101 = icmp eq i32 %100, 0, !dbg !1735
  br i1 %101, label %102, label %128, !dbg !1736

102:                                              ; preds = %99
  %103 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1737
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 480, !dbg !1739
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1739
  %106 = and i32 %105, 2, !dbg !1740
  %107 = icmp eq i32 %106, 0, !dbg !1741
  br i1 %107, label %119, label %108, !dbg !1742

108:                                              ; preds = %102
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 488, !dbg !1743
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1743
  %111 = icmp eq i32 %110, 0, !dbg !1746
  br i1 %111, label %112, label %118, !dbg !1747

112:                                              ; preds = %108
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1748
  %113 = load ptr addrspace(271), ptr @gDiscFusion, align 4, !dbg !1750
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 484, !dbg !1751
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1752
  %116 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1753
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 1600, !dbg !1754
  store i32 %115, ptr addrspace(271) %117, align 4, !dbg !1755
  br label %118, !dbg !1756

118:                                              ; preds = %112, %108, %127, %123, %119, %98
  br label %11, !dbg !1623

119:                                              ; preds = %102
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 516, !dbg !1757
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1757
  %122 = icmp eq i32 %121, 0, !dbg !1759
  br i1 %122, label %123, label %118, !dbg !1760

123:                                              ; preds = %119
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 504, !dbg !1761
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1761
  %126 = icmp eq i32 %125, 0, !dbg !1762
  br i1 %126, label %127, label %118, !dbg !1763

127:                                              ; preds = %123
  call void @DiscFusion_Input(ptr noundef nonnull %2) #7, !dbg !1764
  br label %118, !dbg !1766

128:                                              ; preds = %99
  call void @Port_Mission100Publish(ptr noundef null) #5, !dbg !1767
  call void @DiscFusion_Term() #7, !dbg !1768
  call void @Dma_ResetBuffers() #5, !dbg !1769
  %129 = load i32, ptr %2, align 4, !dbg !1770
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1771
  ret i32 %129, !dbg !1772
}

; Function Attrs: noimplicitfloat
declare !dbg !1773 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1774 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1775 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1777 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1778 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #4

; Function Attrs: noimplicitfloat
declare !dbg !1779 dso_local void @Port_Mission100Publish(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1784 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1785 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1786 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1787 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1788 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1789 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1790 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1791 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1792 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!189, !190, !191, !192, !193, !194, !195}
!llvm.ident = !{!196}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gDiscFusion", scope: !2, file: !83, line: 15, type: !121, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !80, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_o_b.c", directory: "/tmp/bt3")
!4 = !{!5, !62, !65, !66, !11, !76, !64, !77, !79}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoProgress", file: !7, line: 95, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_o.h", directory: "/tmp/bt3")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoProgress", file: !7, line: 75, size: 13408, elements: !9)
!9 = !{!10, !14, !15, !19, !20, !21, !27, !46, !50, !51, !52, !53, !54, !58, !59, !60, !61}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 76, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 77, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 78, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 96, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 3)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 79, baseType: !11, size: 32, offset: 160)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 80, baseType: !11, size: 32, offset: 192)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !8, file: !7, line: 81, baseType: !22, size: 8480, offset: 224)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 8480, elements: !25)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !24)
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !{!26}
!26 = !DISubrange(count: 1060)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !8, file: !7, line: 82, baseType: !28, size: 1920, offset: 8704)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 1920, elements: !44)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "UoMember", file: !7, line: 73, baseType: !30)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UoMember", file: !7, line: 68, size: 384, elements: !31)
!31 = !{!32, !36, !37, !38}
!32 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !30, file: !7, line: 69, baseType: !33, size: 192)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 6)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !30, file: !7, line: 70, baseType: !11, size: 32, offset: 192)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !30, file: !7, line: 71, baseType: !11, size: 32, offset: 224)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !30, file: !7, line: 72, baseType: !39, size: 128, offset: 256)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !42)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !41)
!41 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!42 = !{!43}
!43 = !DISubrange(count: 8)
!44 = !{!45}
!45 = !DISubrange(count: 5)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk530", scope: !8, file: !7, line: 83, baseType: !47, size: 2144, offset: 10624)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 2144, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 268)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "missionPage", scope: !8, file: !7, line: 84, baseType: !11, size: 32, offset: 12768)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !8, file: !7, line: 85, baseType: !11, size: 32, offset: 12800)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !8, file: !7, line: 87, baseType: !11, size: 32, offset: 12832)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !8, file: !7, line: 88, baseType: !11, size: 32, offset: 12864)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unk64C", scope: !8, file: !7, line: 89, baseType: !55, size: 320, offset: 12896)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 320, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 40)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk674", scope: !8, file: !7, line: 90, baseType: !11, size: 32, offset: 13216)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "unk678", scope: !8, file: !7, line: 91, baseType: !16, size: 96, offset: 13248)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "discFlags", scope: !8, file: !7, line: 92, baseType: !11, size: 32, offset: 13344)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "course", scope: !8, file: !7, line: 94, baseType: !11, size: 32, offset: 13376)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !64)
!64 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !68, line: 50, baseType: !69)
!68 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !68, line: 47, size: 160, elements: !70)
!70 = !{!71, !75}
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !69, file: !68, line: 48, baseType: !72, size: 128)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 4)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !69, file: !68, line: 49, baseType: !65, size: 32, offset: 128)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 64)
!78 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !40)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!80 = !{!0, !81, !88, !93, !98, !100, !105, !107, !112, !117, !119}
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !83, line: 157, type: !84, isLocal: true, isDefinition: true)
!83 = !DIFile(filename: "src/menu/menu_o_b.c", directory: "/tmp/bt3")
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 112, elements: !86)
!85 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!86 = !{!87}
!87 = !DISubrange(count: 14)
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(scope: null, file: !83, line: 157, type: !90, isLocal: true, isDefinition: true)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 144, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 18)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !83, line: 159, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 160, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 20)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !83, line: 162, type: !90, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !83, line: 163, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 104, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 13)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !83, line: 196, type: !84, isLocal: true, isDefinition: true)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !83, line: 326, type: !109, isLocal: true, isDefinition: true)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 72, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 9)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(scope: null, file: !83, line: 522, type: !114, isLocal: true, isDefinition: true)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 96, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 12)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !83, line: 528, type: !102, isLocal: true, isDefinition: true)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !83, line: 560, type: !84, isLocal: true, isDefinition: true)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "DiscFusion", file: !7, line: 294, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "DiscFusion", file: !7, line: 260, size: 5152, elements: !124)
!124 = !{!125, !126, !127, !129, !130, !131, !145, !146, !148, !150, !159, !160, !164, !165, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !180, !181, !182, !183, !184, !185, !186, !187, !188}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !123, file: !7, line: 261, baseType: !62, size: 32)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !123, file: !7, line: 262, baseType: !62, size: 32, offset: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !123, file: !7, line: 263, baseType: !128, size: 32, offset: 64)
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !123, file: !7, line: 264, baseType: !128, size: 32, offset: 96)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !123, file: !7, line: 265, baseType: !128, size: 32, offset: 128)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !123, file: !7, line: 266, baseType: !132, size: 704, offset: 160)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 704, elements: !143)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !68, line: 27, baseType: !134)
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !68, line: 20, size: 352, elements: !135)
!135 = !{!136, !137, !139, !140, !141, !142}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !134, file: !68, line: 21, baseType: !65, size: 32)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !134, file: !68, line: 22, baseType: !138, size: 32, offset: 32)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !128, size: 32)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !134, file: !68, line: 23, baseType: !63, size: 32, offset: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !134, file: !68, line: 24, baseType: !63, size: 32, offset: 96)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !134, file: !68, line: 25, baseType: !63, size: 32, offset: 128)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !134, file: !68, line: 26, baseType: !33, size: 192, offset: 160)
!143 = !{!144}
!144 = !DISubrange(count: 2)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !123, file: !7, line: 267, baseType: !128, size: 32, offset: 864)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "texA", scope: !123, file: !7, line: 268, baseType: !147, size: 576, offset: 896)
!147 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 576, elements: !91)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "texB", scope: !123, file: !7, line: 269, baseType: !149, size: 128, offset: 1472)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !65, size: 128, elements: !73)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !123, file: !7, line: 270, baseType: !151, size: 2240, offset: 1600)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !152, size: 2240, elements: !143)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !68, line: 270, baseType: !153)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !68, line: 268, size: 1120, elements: !154)
!154 = !{!155}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !153, file: !68, line: 269, baseType: !156, size: 1120)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 1120, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 140)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !123, file: !7, line: 271, baseType: !11, size: 32, offset: 3840)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !123, file: !7, line: 272, baseType: !161, size: 32, offset: 3872)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 32, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 1)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !123, file: !7, line: 273, baseType: !11, size: 32, offset: 3904)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unk1EC", scope: !123, file: !7, line: 274, baseType: !166, size: 64, offset: 3936)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !143)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !123, file: !7, line: 275, baseType: !11, size: 32, offset: 4000)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "talkStep", scope: !123, file: !7, line: 276, baseType: !11, size: 32, offset: 4032)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "talkPrev", scope: !123, file: !7, line: 277, baseType: !11, size: 32, offset: 4064)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "skip", scope: !123, file: !7, line: 278, baseType: !11, size: 32, offset: 4096)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "dlgStep", scope: !123, file: !7, line: 279, baseType: !11, size: 32, offset: 4128)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !123, file: !7, line: 280, baseType: !11, size: 32, offset: 4160)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !123, file: !7, line: 281, baseType: !11, size: 32, offset: 4192)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !123, file: !7, line: 282, baseType: !166, size: 64, offset: 4224)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !123, file: !7, line: 283, baseType: !166, size: 64, offset: 4288)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "unk220", scope: !123, file: !7, line: 284, baseType: !177, size: 480, offset: 4352)
!177 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 480, elements: !178)
!178 = !{!179}
!179 = !DISubrange(count: 60)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "have", scope: !123, file: !7, line: 285, baseType: !166, size: 64, offset: 4832)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "chosen", scope: !123, file: !7, line: 286, baseType: !11, size: 32, offset: 4896)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "unk268", scope: !123, file: !7, line: 287, baseType: !11, size: 32, offset: 4928)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "tries", scope: !123, file: !7, line: 288, baseType: !11, size: 32, offset: 4960)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !123, file: !7, line: 289, baseType: !11, size: 32, offset: 4992)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "toggle", scope: !123, file: !7, line: 290, baseType: !11, size: 32, offset: 5024)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !123, file: !7, line: 291, baseType: !11, size: 32, offset: 5056)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "timeout", scope: !123, file: !7, line: 292, baseType: !11, size: 32, offset: 5088)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "error", scope: !123, file: !7, line: 293, baseType: !11, size: 32, offset: 5120)
!189 = !{i32 7, !"Dwarf Version", i32 4}
!190 = !{i32 2, !"Debug Info Version", i32 3}
!191 = !{i32 1, !"wchar_size", i32 2}
!192 = !{i32 8, !"PIC Level", i32 2}
!193 = !{i32 7, !"uwtable", i32 2}
!194 = !{i32 1, !"MaxTLSAlign", i32 65536}
!195 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!196 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!197 = distinct !DISubprogram(name: "DiscFusion_UpdateHave", scope: !83, file: !83, line: 18, type: !198, scopeLine: 18, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!198 = !DISubroutineType(types: !199)
!199 = !{null}
!200 = !DILocation(line: 22, column: 36, scope: !197)
!201 = !DILocation(line: 22, column: 48, scope: !197)
!202 = !DILocation(line: 22, column: 58, scope: !197)
!203 = !DILocation(line: 22, column: 58, scope: !197, atomGroup: 1, atomRank: 2)
!204 = !DILocation(line: 22, column: 58, scope: !197, atomGroup: 1, atomRank: 1)
!205 = !DILocation(line: 24, column: 40, scope: !206)
!206 = distinct !DILexicalBlock(scope: !197, file: !83, line: 24, column: 9)
!207 = !DILocation(line: 24, column: 52, scope: !206)
!208 = !DILocation(line: 24, column: 62, scope: !206)
!209 = !DILocation(line: 0, scope: !206)
!210 = !DILocation(line: 29, column: 40, scope: !211)
!211 = distinct !DILexicalBlock(scope: !197, file: !83, line: 29, column: 9)
!212 = !DILocation(line: 29, column: 52, scope: !211)
!213 = !DILocation(line: 29, column: 62, scope: !211, atomGroup: 5, atomRank: 1)
!214 = !DILocation(line: 0, scope: !211)
!215 = !DILocation(line: 34, column: 1, scope: !197, atomGroup: 8, atomRank: 1)
!216 = distinct !DISubprogram(name: "DiscFusion_Identify", scope: !83, file: !83, line: 37, type: !217, scopeLine: 37, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !219, keyInstructions: true)
!217 = !DISubroutineType(types: !218)
!218 = !{!11}
!219 = !{!220}
!220 = !DILocalVariable(name: "result", scope: !216, file: !83, line: 38, type: !11)
!221 = !DILocation(line: 40, column: 13, scope: !216, atomGroup: 1, atomRank: 2)
!222 = !DILocation(line: 40, column: 5, scope: !216, atomGroup: 1, atomRank: 1)
!223 = !DILocation(line: 0, scope: !224)
!224 = distinct !DILexicalBlock(scope: !216, file: !83, line: 40, column: 30)
!225 = !DILocation(line: 0, scope: !216)
!226 = !DILocation(line: 57, column: 5, scope: !216, atomGroup: 13, atomRank: 1)
!227 = !DISubprogram(name: "Disc_Identify", scope: !7, file: !7, line: 44, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!228 = distinct !DISubprogram(name: "DiscFusion_Init", scope: !83, file: !83, line: 65, type: !229, scopeLine: 65, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !231, keyInstructions: true)
!229 = !DISubroutineType(types: !230)
!230 = !{null, !11}
!231 = !{!232, !233, !234}
!232 = !DILocalVariable(name: "section", arg: 1, scope: !228, file: !83, line: 65, type: !11)
!233 = !DILocalVariable(name: "res", scope: !228, file: !83, line: 66, type: !66)
!234 = !DILocalVariable(name: "i", scope: !228, file: !83, line: 67, type: !11)
!235 = distinct !DIAssignID()
!236 = !DILocation(line: 0, scope: !228)
!237 = !DILocation(line: 66, column: 5, scope: !228)
!238 = distinct !DIAssignID()
!239 = !DILocation(line: 69, column: 19, scope: !228, atomGroup: 2, atomRank: 3)
!240 = !DILocation(line: 69, column: 19, scope: !228, atomGroup: 2, atomRank: 2)
!241 = !DILocation(line: 69, column: 17, scope: !228, atomGroup: 2, atomRank: 1)
!242 = !DILocation(line: 70, column: 5, scope: !228)
!243 = !DILocation(line: 71, column: 72, scope: !228)
!244 = !DILocation(line: 71, column: 87, scope: !228)
!245 = !DILocation(line: 71, column: 139, scope: !228)
!246 = !DILocation(line: 71, column: 83, scope: !228, atomGroup: 3, atomRank: 2)
!247 = !DILocation(line: 71, column: 5, scope: !228)
!248 = !DILocation(line: 71, column: 23, scope: !228, atomGroup: 3, atomRank: 1)
!249 = !DILocation(line: 72, column: 38, scope: !228)
!250 = !DILocation(line: 72, column: 51, scope: !228)
!251 = !DILocation(line: 72, column: 24, scope: !228, atomGroup: 4, atomRank: 3)
!252 = !DILocation(line: 72, column: 24, scope: !228, atomGroup: 4, atomRank: 2)
!253 = !DILocation(line: 72, column: 5, scope: !228)
!254 = !DILocation(line: 72, column: 18, scope: !228)
!255 = !DILocation(line: 72, column: 22, scope: !228, atomGroup: 4, atomRank: 1)
!256 = !DILocation(line: 73, column: 62, scope: !228)
!257 = !DILocation(line: 73, column: 75, scope: !228)
!258 = !DILocation(line: 73, column: 84, scope: !228)
!259 = !DILocation(line: 73, column: 137, scope: !228)
!260 = !DILocation(line: 73, column: 80, scope: !228, atomGroup: 5, atomRank: 2)
!261 = !DILocation(line: 73, column: 9, scope: !228, atomGroup: 5, atomRank: 1)
!262 = distinct !DIAssignID()
!263 = !DILocation(line: 73, column: 171, scope: !228)
!264 = !DILocation(line: 73, column: 145, scope: !228)
!265 = !DILocation(line: 74, column: 23, scope: !228, atomGroup: 6, atomRank: 2)
!266 = !DILocation(line: 74, column: 5, scope: !228)
!267 = !DILocation(line: 74, column: 18, scope: !228)
!268 = !DILocation(line: 74, column: 21, scope: !228, atomGroup: 6, atomRank: 1)
!269 = !DILocation(line: 75, column: 62, scope: !228)
!270 = !DILocation(line: 75, column: 75, scope: !228)
!271 = !DILocation(line: 75, column: 84, scope: !228)
!272 = !DILocation(line: 75, column: 137, scope: !228)
!273 = !DILocation(line: 75, column: 80, scope: !228, atomGroup: 7, atomRank: 2)
!274 = !DILocation(line: 75, column: 9, scope: !228, atomGroup: 7, atomRank: 1)
!275 = distinct !DIAssignID()
!276 = !DILocation(line: 75, column: 171, scope: !228)
!277 = !DILocation(line: 75, column: 145, scope: !228)
!278 = !DILocation(line: 76, column: 31, scope: !228)
!279 = !DILocation(line: 76, column: 37, scope: !228)
!280 = !DILocation(line: 76, column: 5, scope: !228)
!281 = !DILocation(line: 76, column: 27, scope: !228, atomGroup: 8, atomRank: 1)
!282 = !DILocation(line: 77, column: 31, scope: !228)
!283 = !DILocation(line: 77, column: 37, scope: !228)
!284 = !DILocation(line: 77, column: 41, scope: !228, atomGroup: 9, atomRank: 2)
!285 = !DILocation(line: 77, column: 5, scope: !228)
!286 = !DILocation(line: 77, column: 27, scope: !228, atomGroup: 9, atomRank: 1)
!287 = !DILocation(line: 78, column: 31, scope: !228)
!288 = !DILocation(line: 78, column: 37, scope: !228)
!289 = !DILocation(line: 78, column: 41, scope: !228, atomGroup: 10, atomRank: 2)
!290 = !DILocation(line: 78, column: 5, scope: !228)
!291 = !DILocation(line: 78, column: 27, scope: !228, atomGroup: 10, atomRank: 1)
!292 = !DILocation(line: 79, column: 62, scope: !228)
!293 = !DILocation(line: 79, column: 75, scope: !228)
!294 = !DILocation(line: 79, column: 84, scope: !228)
!295 = !DILocation(line: 79, column: 137, scope: !228)
!296 = !DILocation(line: 79, column: 80, scope: !228, atomGroup: 11, atomRank: 2)
!297 = !DILocation(line: 79, column: 9, scope: !228, atomGroup: 11, atomRank: 1)
!298 = distinct !DIAssignID()
!299 = !DILocation(line: 79, column: 171, scope: !228)
!300 = !DILocation(line: 79, column: 145, scope: !228)
!301 = !DILocation(line: 80, column: 30, scope: !228)
!302 = !DILocation(line: 80, column: 36, scope: !228)
!303 = !DILocation(line: 80, column: 5, scope: !228)
!304 = !DILocation(line: 80, column: 18, scope: !228)
!305 = !DILocation(line: 80, column: 26, scope: !228, atomGroup: 12, atomRank: 1)
!306 = !DILocation(line: 81, column: 30, scope: !228)
!307 = !DILocation(line: 81, column: 36, scope: !228)
!308 = !DILocation(line: 81, column: 40, scope: !228, atomGroup: 13, atomRank: 2)
!309 = !DILocation(line: 81, column: 5, scope: !228)
!310 = !DILocation(line: 81, column: 26, scope: !228, atomGroup: 13, atomRank: 1)
!311 = !DILocation(line: 82, column: 31, scope: !228)
!312 = !DILocation(line: 82, column: 37, scope: !228)
!313 = !DILocation(line: 82, column: 41, scope: !228, atomGroup: 14, atomRank: 2)
!314 = !DILocation(line: 82, column: 5, scope: !228)
!315 = !DILocation(line: 82, column: 27, scope: !228, atomGroup: 14, atomRank: 1)
!316 = !DILocation(line: 83, column: 30, scope: !228)
!317 = !DILocation(line: 83, column: 36, scope: !228)
!318 = !DILocation(line: 83, column: 40, scope: !228, atomGroup: 15, atomRank: 2)
!319 = !DILocation(line: 83, column: 5, scope: !228)
!320 = !DILocation(line: 83, column: 26, scope: !228, atomGroup: 15, atomRank: 1)
!321 = !DILocation(line: 84, column: 30, scope: !228)
!322 = !DILocation(line: 84, column: 36, scope: !228)
!323 = !DILocation(line: 84, column: 40, scope: !228, atomGroup: 16, atomRank: 2)
!324 = !DILocation(line: 84, column: 5, scope: !228)
!325 = !DILocation(line: 84, column: 26, scope: !228, atomGroup: 16, atomRank: 1)
!326 = !DILocation(line: 85, column: 30, scope: !228)
!327 = !DILocation(line: 85, column: 36, scope: !228)
!328 = !DILocation(line: 85, column: 40, scope: !228, atomGroup: 17, atomRank: 2)
!329 = !DILocation(line: 85, column: 5, scope: !228)
!330 = !DILocation(line: 85, column: 26, scope: !228, atomGroup: 17, atomRank: 1)
!331 = !DILocation(line: 86, column: 31, scope: !228)
!332 = !DILocation(line: 86, column: 37, scope: !228)
!333 = !DILocation(line: 86, column: 41, scope: !228, atomGroup: 18, atomRank: 2)
!334 = !DILocation(line: 86, column: 5, scope: !228)
!335 = !DILocation(line: 86, column: 27, scope: !228, atomGroup: 18, atomRank: 1)
!336 = !DILocation(line: 87, column: 30, scope: !228)
!337 = !DILocation(line: 87, column: 36, scope: !228)
!338 = !DILocation(line: 87, column: 40, scope: !228, atomGroup: 19, atomRank: 2)
!339 = !DILocation(line: 87, column: 5, scope: !228)
!340 = !DILocation(line: 87, column: 26, scope: !228, atomGroup: 19, atomRank: 1)
!341 = !DILocation(line: 88, column: 30, scope: !228)
!342 = !DILocation(line: 88, column: 36, scope: !228)
!343 = !DILocation(line: 88, column: 40, scope: !228, atomGroup: 20, atomRank: 2)
!344 = !DILocation(line: 88, column: 5, scope: !228)
!345 = !DILocation(line: 88, column: 26, scope: !228, atomGroup: 20, atomRank: 1)
!346 = !DILocation(line: 89, column: 30, scope: !228)
!347 = !DILocation(line: 89, column: 36, scope: !228)
!348 = !DILocation(line: 89, column: 40, scope: !228, atomGroup: 21, atomRank: 2)
!349 = !DILocation(line: 89, column: 5, scope: !228)
!350 = !DILocation(line: 89, column: 26, scope: !228, atomGroup: 21, atomRank: 1)
!351 = !DILocation(line: 90, column: 30, scope: !228)
!352 = !DILocation(line: 90, column: 36, scope: !228)
!353 = !DILocation(line: 90, column: 40, scope: !228, atomGroup: 22, atomRank: 2)
!354 = !DILocation(line: 90, column: 5, scope: !228)
!355 = !DILocation(line: 90, column: 26, scope: !228, atomGroup: 22, atomRank: 1)
!356 = !DILocation(line: 91, column: 31, scope: !228)
!357 = !DILocation(line: 91, column: 37, scope: !228)
!358 = !DILocation(line: 91, column: 41, scope: !228, atomGroup: 23, atomRank: 2)
!359 = !DILocation(line: 91, column: 5, scope: !228)
!360 = !DILocation(line: 91, column: 27, scope: !228, atomGroup: 23, atomRank: 1)
!361 = !DILocation(line: 92, column: 31, scope: !228)
!362 = !DILocation(line: 92, column: 37, scope: !228)
!363 = !DILocation(line: 92, column: 41, scope: !228, atomGroup: 24, atomRank: 2)
!364 = !DILocation(line: 92, column: 5, scope: !228)
!365 = !DILocation(line: 92, column: 27, scope: !228, atomGroup: 24, atomRank: 1)
!366 = !DILocation(line: 93, column: 31, scope: !228)
!367 = !DILocation(line: 93, column: 37, scope: !228)
!368 = !DILocation(line: 93, column: 41, scope: !228, atomGroup: 25, atomRank: 2)
!369 = !DILocation(line: 93, column: 5, scope: !228)
!370 = !DILocation(line: 93, column: 27, scope: !228, atomGroup: 25, atomRank: 1)
!371 = !DILocation(line: 94, column: 5, scope: !228)
!372 = !DILocation(line: 94, column: 26, scope: !228, atomGroup: 26, atomRank: 1)
!373 = !DILocation(line: 95, column: 30, scope: !228)
!374 = !DILocation(line: 95, column: 36, scope: !228)
!375 = !DILocation(line: 95, column: 40, scope: !228, atomGroup: 27, atomRank: 2)
!376 = !DILocation(line: 95, column: 5, scope: !228)
!377 = !DILocation(line: 95, column: 26, scope: !228, atomGroup: 27, atomRank: 1)
!378 = !DILocation(line: 96, column: 30, scope: !228)
!379 = !DILocation(line: 96, column: 36, scope: !228)
!380 = !DILocation(line: 96, column: 40, scope: !228, atomGroup: 28, atomRank: 2)
!381 = !DILocation(line: 96, column: 5, scope: !228)
!382 = !DILocation(line: 96, column: 26, scope: !228, atomGroup: 28, atomRank: 1)
!383 = !DILocation(line: 97, column: 30, scope: !228)
!384 = !DILocation(line: 97, column: 36, scope: !228)
!385 = !DILocation(line: 97, column: 40, scope: !228, atomGroup: 29, atomRank: 2)
!386 = !DILocation(line: 97, column: 5, scope: !228)
!387 = !DILocation(line: 97, column: 26, scope: !228, atomGroup: 29, atomRank: 1)
!388 = !DILocation(line: 98, column: 30, scope: !228)
!389 = !DILocation(line: 98, column: 36, scope: !228)
!390 = !DILocation(line: 98, column: 40, scope: !228, atomGroup: 30, atomRank: 2)
!391 = !DILocation(line: 98, column: 5, scope: !228)
!392 = !DILocation(line: 98, column: 18, scope: !228)
!393 = !DILocation(line: 98, column: 26, scope: !228, atomGroup: 30, atomRank: 1)
!394 = !DILocation(line: 99, column: 19, scope: !228)
!395 = !DILocation(line: 99, column: 32, scope: !228)
!396 = !DILocation(line: 99, column: 18, scope: !228)
!397 = !DILocation(line: 99, column: 79, scope: !228)
!398 = !DILocation(line: 99, column: 88, scope: !228)
!399 = !DILocation(line: 99, column: 141, scope: !228)
!400 = !DILocation(line: 99, column: 84, scope: !228)
!401 = !DILocation(line: 99, column: 42, scope: !228)
!402 = !DILocation(line: 99, column: 162, scope: !228)
!403 = !DILocation(line: 99, column: 149, scope: !228)
!404 = !DILocation(line: 99, column: 5, scope: !228)
!405 = !DILocation(line: 100, column: 17, scope: !228)
!406 = !DILocation(line: 100, column: 30, scope: !228)
!407 = !DILocation(line: 100, column: 16, scope: !228)
!408 = !DILocation(line: 100, column: 5, scope: !228)
!409 = !DILocation(line: 101, column: 19, scope: !228)
!410 = !DILocation(line: 101, column: 18, scope: !228)
!411 = !DILocation(line: 101, column: 79, scope: !228)
!412 = !DILocation(line: 101, column: 88, scope: !228)
!413 = !DILocation(line: 101, column: 141, scope: !228)
!414 = !DILocation(line: 101, column: 84, scope: !228)
!415 = !DILocation(line: 101, column: 42, scope: !228)
!416 = !DILocation(line: 101, column: 162, scope: !228)
!417 = !DILocation(line: 101, column: 149, scope: !228)
!418 = !DILocation(line: 101, column: 5, scope: !228)
!419 = !DILocation(line: 102, column: 17, scope: !228)
!420 = !DILocation(line: 102, column: 16, scope: !228)
!421 = !DILocation(line: 102, column: 5, scope: !228)
!422 = !DILocation(line: 104, column: 33, scope: !423)
!423 = distinct !DILexicalBlock(scope: !424, file: !83, line: 103, column: 29)
!424 = distinct !DILexicalBlock(scope: !228, file: !83, line: 103, column: 5)
!425 = !DILocation(line: 104, column: 45, scope: !423, atomGroup: 34, atomRank: 2)
!426 = !DILocation(line: 104, column: 9, scope: !423)
!427 = !DILocation(line: 104, column: 22, scope: !423)
!428 = !DILocation(line: 104, column: 31, scope: !423, atomGroup: 34, atomRank: 1)
!429 = !DILocation(line: 104, column: 45, scope: !423, atomGroup: 116, atomRank: 2)
!430 = !DILocation(line: 104, column: 31, scope: !423, atomGroup: 116, atomRank: 1)
!431 = !DILocation(line: 106, column: 52, scope: !228)
!432 = !DILocation(line: 106, column: 65, scope: !228)
!433 = !DILocation(line: 106, column: 74, scope: !228)
!434 = !DILocation(line: 106, column: 128, scope: !228)
!435 = !DILocation(line: 106, column: 70, scope: !228, atomGroup: 37, atomRank: 2)
!436 = !DILocation(line: 106, column: 18, scope: !228)
!437 = !DILocation(line: 106, column: 26, scope: !228, atomGroup: 37, atomRank: 1)
!438 = !DILocation(line: 107, column: 54, scope: !228)
!439 = !DILocation(line: 107, column: 67, scope: !228)
!440 = !DILocation(line: 107, column: 76, scope: !228)
!441 = !DILocation(line: 107, column: 130, scope: !228)
!442 = !DILocation(line: 107, column: 72, scope: !228, atomGroup: 38, atomRank: 2)
!443 = !DILocation(line: 107, column: 18, scope: !228)
!444 = !DILocation(line: 107, column: 28, scope: !228, atomGroup: 38, atomRank: 1)
!445 = !DILocation(line: 108, column: 62, scope: !228)
!446 = !DILocation(line: 108, column: 75, scope: !228)
!447 = !DILocation(line: 108, column: 84, scope: !228)
!448 = !DILocation(line: 108, column: 137, scope: !228)
!449 = !DILocation(line: 108, column: 80, scope: !228, atomGroup: 39, atomRank: 2)
!450 = !DILocation(line: 108, column: 9, scope: !228, atomGroup: 39, atomRank: 1)
!451 = distinct !DIAssignID()
!452 = !DILocation(line: 108, column: 171, scope: !228)
!453 = !DILocation(line: 108, column: 145, scope: !228)
!454 = !DILocation(line: 109, column: 42, scope: !228)
!455 = !DILocation(line: 109, column: 55, scope: !228)
!456 = !DILocation(line: 109, column: 64, scope: !228)
!457 = !DILocation(line: 109, column: 117, scope: !228)
!458 = !DILocation(line: 109, column: 60, scope: !228)
!459 = !DILocation(line: 109, column: 18, scope: !228)
!460 = !DILocation(line: 109, column: 125, scope: !228)
!461 = !DILocation(line: 109, column: 5, scope: !228)
!462 = !DILocation(line: 110, column: 5, scope: !228)
!463 = !DILocation(line: 111, column: 41, scope: !228)
!464 = !DILocation(line: 111, column: 54, scope: !228)
!465 = !DILocation(line: 111, column: 63, scope: !228)
!466 = !DILocation(line: 111, column: 116, scope: !228)
!467 = !DILocation(line: 111, column: 59, scope: !228)
!468 = !DILocation(line: 111, column: 17, scope: !228)
!469 = !DILocation(line: 111, column: 137, scope: !228)
!470 = !DILocation(line: 111, column: 124, scope: !228)
!471 = !DILocation(line: 111, column: 167, scope: !228)
!472 = !DILocation(line: 111, column: 149, scope: !228)
!473 = !DILocation(line: 111, column: 5, scope: !228)
!474 = !DILocation(line: 112, column: 5, scope: !228)
!475 = !DILocation(line: 113, column: 49, scope: !228)
!476 = !DILocation(line: 113, column: 62, scope: !228)
!477 = !DILocation(line: 113, column: 71, scope: !228)
!478 = !DILocation(line: 113, column: 125, scope: !228)
!479 = !DILocation(line: 113, column: 67, scope: !228, atomGroup: 40, atomRank: 2)
!480 = !DILocation(line: 113, column: 18, scope: !228)
!481 = !DILocation(line: 113, column: 23, scope: !228, atomGroup: 40, atomRank: 1)
!482 = !DILocation(line: 114, column: 41, scope: !228)
!483 = !DILocation(line: 114, column: 54, scope: !228)
!484 = !DILocation(line: 114, column: 63, scope: !228)
!485 = !DILocation(line: 114, column: 116, scope: !228)
!486 = !DILocation(line: 114, column: 59, scope: !228)
!487 = !DILocation(line: 114, column: 17, scope: !228)
!488 = !DILocation(line: 114, column: 137, scope: !228)
!489 = !DILocation(line: 114, column: 124, scope: !228)
!490 = !DILocation(line: 114, column: 5, scope: !228)
!491 = !DILocation(line: 116, column: 23, scope: !492)
!492 = distinct !DILexicalBlock(scope: !493, file: !83, line: 115, column: 29)
!493 = distinct !DILexicalBlock(scope: !228, file: !83, line: 115, column: 5)
!494 = !DILocation(line: 116, column: 36, scope: !492)
!495 = !DILocation(line: 116, column: 22, scope: !492)
!496 = !DILocation(line: 116, column: 57, scope: !492)
!497 = !DILocation(line: 116, column: 44, scope: !492)
!498 = !DILocation(line: 116, column: 9, scope: !492)
!499 = !DILocation(line: 117, column: 27, scope: !492)
!500 = !DILocation(line: 117, column: 40, scope: !492)
!501 = !DILocation(line: 117, column: 26, scope: !492)
!502 = !DILocation(line: 117, column: 9, scope: !492)
!503 = !DILocation(line: 22, column: 36, scope: !197, inlinedAt: !504)
!504 = distinct !DILocation(line: 119, column: 5, scope: !228)
!505 = !DILocation(line: 22, column: 48, scope: !197, inlinedAt: !504)
!506 = !DILocation(line: 22, column: 58, scope: !197, inlinedAt: !504)
!507 = !DILocation(line: 22, column: 58, scope: !197, inlinedAt: !504, atomGroup: 1, atomRank: 2)
!508 = !DILocation(line: 22, column: 58, scope: !197, inlinedAt: !504, atomGroup: 1, atomRank: 1)
!509 = !DILocation(line: 24, column: 40, scope: !206, inlinedAt: !504)
!510 = !DILocation(line: 24, column: 52, scope: !206, inlinedAt: !504)
!511 = !DILocation(line: 24, column: 62, scope: !206, inlinedAt: !504)
!512 = !DILocation(line: 0, scope: !206, inlinedAt: !504)
!513 = !DILocation(line: 29, column: 40, scope: !211, inlinedAt: !504)
!514 = !DILocation(line: 29, column: 52, scope: !211, inlinedAt: !504)
!515 = !DILocation(line: 29, column: 62, scope: !211, inlinedAt: !504, atomGroup: 5, atomRank: 1)
!516 = !DILocation(line: 0, scope: !211, inlinedAt: !504)
!517 = !DILocation(line: 120, column: 5, scope: !228)
!518 = !DILocation(line: 120, column: 18, scope: !228)
!519 = !DILocation(line: 120, column: 28, scope: !228, atomGroup: 46, atomRank: 1)
!520 = !DILocation(line: 121, column: 5, scope: !228)
!521 = !DILocation(line: 121, column: 18, scope: !228)
!522 = !DILocation(line: 121, column: 25, scope: !228, atomGroup: 47, atomRank: 1)
!523 = !DILocation(line: 122, column: 5, scope: !228)
!524 = !DILocation(line: 122, column: 18, scope: !228)
!525 = !DILocation(line: 122, column: 23, scope: !228, atomGroup: 48, atomRank: 1)
!526 = !DILocation(line: 123, column: 1, scope: !228)
!527 = !DILocation(line: 123, column: 1, scope: !228, atomGroup: 49, atomRank: 1)
!528 = !DISubprogram(name: "Heap_Alloc", scope: !68, file: !68, line: 90, type: !529, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubroutineType(types: !530)
!530 = !{!531, !11, !63, !11, !11}
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!532 = !DISubprogram(name: "memset", scope: !68, file: !68, line: 88, type: !533, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!533 = !DISubroutineType(types: !534)
!534 = !{!531, !531, !11, !63}
!535 = !DISubprogram(name: "Sprite_Unpack", scope: !68, file: !68, line: 92, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!536 = !DISubroutineType(types: !537)
!537 = !{!531, !531, !531, !538}
!538 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!539 = !DISubprogram(name: "Res_RelocateOffsets", scope: !68, file: !68, line: 94, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!540 = !DISubroutineType(types: !541)
!541 = !{null, !531, !531, !531}
!542 = !DISubprogram(name: "Flash_Create", scope: !68, file: !68, line: 99, type: !543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!543 = !DISubroutineType(types: !544)
!544 = !{null, !545, !531, !531}
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!546 = !DISubprogram(name: "Flash_Play", scope: !68, file: !68, line: 103, type: !547, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!547 = !DISubroutineType(types: !548)
!548 = !{null, !545, !11}
!549 = !DISubprogram(name: "Rand_Libc", scope: !7, file: !7, line: 25, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!550 = !DISubprogram(name: "IconWin_Init", scope: !68, file: !68, line: 121, type: !551, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DISubroutineType(types: !552)
!552 = !{null, !531, !531}
!553 = !DISubprogram(name: "IconWin_Open", scope: !68, file: !68, line: 122, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!554 = !DISubprogram(name: "MsgWin_Init", scope: !68, file: !68, line: 116, type: !555, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!555 = !DISubroutineType(types: !556)
!556 = !{null, !531, !531, !11, !11}
!557 = !DISubprogram(name: "MsgWin_Open", scope: !68, file: !68, line: 119, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!558 = !DISubprogram(name: "Dialog_Init", scope: !68, file: !68, line: 148, type: !559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!559 = !DISubroutineType(types: !560)
!560 = !{null, !531, !531, !11}
!561 = !DISubprogram(name: "TextBox_Init", scope: !7, file: !7, line: 26, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!562 = !DISubroutineType(types: !563)
!563 = !{null, !564, !531, !63}
!564 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!565 = !DISubprogram(name: "TextBox_SetUnk50", scope: !7, file: !7, line: 27, type: !566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!566 = !DISubroutineType(types: !567)
!567 = !{null, !564, !11}
!568 = distinct !DISubprogram(name: "DiscFusion_Term", scope: !83, file: !83, line: 126, type: !198, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !569, keyInstructions: true)
!569 = !{!570}
!570 = !DILocalVariable(name: "i", scope: !568, file: !83, line: 127, type: !11)
!571 = !DILocation(line: 129, column: 5, scope: !568)
!572 = !DILocation(line: 130, column: 5, scope: !568)
!573 = !DILocation(line: 131, column: 5, scope: !568)
!574 = !DILocation(line: 0, scope: !568)
!575 = !DILocation(line: 133, column: 24, scope: !576)
!576 = distinct !DILexicalBlock(scope: !577, file: !83, line: 132, column: 29)
!577 = distinct !DILexicalBlock(scope: !568, file: !83, line: 132, column: 5)
!578 = !DILocation(line: 133, column: 37, scope: !576)
!579 = !DILocation(line: 133, column: 23, scope: !576)
!580 = !DILocation(line: 133, column: 9, scope: !576)
!581 = !DILocation(line: 135, column: 9, scope: !582)
!582 = distinct !DILexicalBlock(scope: !568, file: !83, line: 135, column: 9)
!583 = !DILocation(line: 135, column: 22, scope: !582)
!584 = !DILocation(line: 135, column: 26, scope: !582, atomGroup: 6, atomRank: 2)
!585 = !DILocation(line: 135, column: 26, scope: !582, atomGroup: 6, atomRank: 1)
!586 = !DILocation(line: 136, column: 19, scope: !587)
!587 = distinct !DILexicalBlock(scope: !582, file: !83, line: 135, column: 32)
!588 = !DILocation(line: 136, column: 9, scope: !587)
!589 = !DILocation(line: 137, column: 9, scope: !587)
!590 = !DILocation(line: 137, column: 22, scope: !587)
!591 = !DILocation(line: 137, column: 26, scope: !587, atomGroup: 7, atomRank: 1)
!592 = !DILocation(line: 139, column: 9, scope: !593)
!593 = distinct !DILexicalBlock(scope: !568, file: !83, line: 139, column: 9)
!594 = !DILocation(line: 138, column: 5, scope: !587)
!595 = !DILocation(line: 139, column: 21, scope: !593, atomGroup: 8, atomRank: 2)
!596 = !DILocation(line: 139, column: 21, scope: !593, atomGroup: 8, atomRank: 1)
!597 = !DILocation(line: 140, column: 19, scope: !598)
!598 = distinct !DILexicalBlock(scope: !593, file: !83, line: 139, column: 27)
!599 = !DILocation(line: 140, column: 9, scope: !598)
!600 = !DILocation(line: 141, column: 21, scope: !598, atomGroup: 9, atomRank: 1)
!601 = !DILocation(line: 142, column: 5, scope: !598)
!602 = !DILocation(line: 143, column: 1, scope: !568, atomGroup: 10, atomRank: 1)
!603 = !DISubprogram(name: "MsgWin_Term", scope: !68, file: !68, line: 117, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!604 = !DISubprogram(name: "IconWin_Term", scope: !68, file: !68, line: 125, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!605 = !DISubprogram(name: "Dialog_Term", scope: !68, file: !68, line: 149, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!606 = !DISubprogram(name: "Flash_Destroy", scope: !68, file: !68, line: 100, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!607 = !DISubroutineType(types: !608)
!608 = !{null, !545}
!609 = !DISubprogram(name: "Heap_Free", scope: !68, file: !68, line: 91, type: !610, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!610 = !DISubroutineType(types: !611)
!611 = !{null, !531}
!612 = distinct !DISubprogram(name: "DiscFusion_Draw", scope: !83, file: !83, line: 146, type: !198, scopeLine: 146, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !613, keyInstructions: true)
!613 = !{!614, !620, !629, !633, !635, !636, !637}
!614 = !DILocalVariable(name: "ref", scope: !612, file: !83, line: 147, type: !615)
!615 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !68, line: 35, baseType: !616)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !68, line: 32, size: 64, elements: !617)
!617 = !{!618, !619}
!618 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !616, file: !68, line: 33, baseType: !11, size: 32)
!619 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !616, file: !68, line: 34, baseType: !11, size: 32, offset: 32)
!620 = !DILocalVariable(name: "uv", scope: !612, file: !83, line: 148, type: !621)
!621 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !68, line: 44, baseType: !622)
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !68, line: 38, size: 160, elements: !623)
!623 = !{!624, !625, !626, !627, !628}
!624 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !622, file: !68, line: 39, baseType: !11, size: 32)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !622, file: !68, line: 40, baseType: !11, size: 32, offset: 32)
!626 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !622, file: !68, line: 41, baseType: !11, size: 32, offset: 64)
!627 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !622, file: !68, line: 42, baseType: !11, size: 32, offset: 96)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !622, file: !68, line: 43, baseType: !11, size: 32, offset: 128)
!629 = !DILocalVariable(name: "name", scope: !612, file: !83, line: 149, type: !630)
!630 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 512, elements: !631)
!631 = !{!632}
!632 = !DISubrange(count: 64)
!633 = !DILocalVariable(name: "flash", scope: !612, file: !83, line: 150, type: !634)
!634 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 32)
!635 = !DILocalVariable(name: "i", scope: !612, file: !83, line: 151, type: !11)
!636 = !DILocalVariable(name: "x", scope: !612, file: !83, line: 152, type: !11)
!637 = !DILocalVariable(name: "y", scope: !612, file: !83, line: 153, type: !11)
!638 = distinct !DIAssignID()
!639 = !DILocation(line: 0, scope: !612)
!640 = distinct !DIAssignID()
!641 = distinct !DIAssignID()
!642 = !DILocation(line: 147, column: 5, scope: !612)
!643 = !DILocation(line: 148, column: 5, scope: !612)
!644 = !DILocation(line: 149, column: 5, scope: !612)
!645 = !DILocation(line: 155, column: 24, scope: !612)
!646 = !DILocation(line: 155, column: 37, scope: !612)
!647 = !DILocation(line: 155, column: 5, scope: !612)
!648 = !DILocation(line: 156, column: 14, scope: !612)
!649 = !DILocation(line: 156, column: 27, scope: !612)
!650 = !DILocation(line: 157, column: 21, scope: !612)
!651 = !DILocation(line: 157, column: 5, scope: !612)
!652 = !DILocation(line: 158, column: 35, scope: !612)
!653 = !DILocation(line: 158, column: 48, scope: !612)
!654 = !DILocation(line: 158, column: 34, scope: !612)
!655 = !DILocation(line: 158, column: 5, scope: !612)
!656 = !DILocation(line: 159, column: 5, scope: !612)
!657 = !DILocation(line: 160, column: 34, scope: !612)
!658 = !DILocation(line: 160, column: 47, scope: !612)
!659 = !DILocation(line: 160, column: 33, scope: !612)
!660 = !DILocation(line: 160, column: 5, scope: !612)
!661 = !DILocation(line: 162, column: 9, scope: !662)
!662 = distinct !DILexicalBlock(scope: !663, file: !83, line: 161, column: 29)
!663 = distinct !DILexicalBlock(scope: !612, file: !83, line: 161, column: 5)
!664 = !DILocation(line: 163, column: 9, scope: !662)
!665 = !DILocation(line: 164, column: 13, scope: !666)
!666 = distinct !DILexicalBlock(scope: !662, file: !83, line: 164, column: 13)
!667 = !DILocation(line: 164, column: 26, scope: !666)
!668 = !DILocation(line: 164, column: 13, scope: !666, atomGroup: 5, atomRank: 2)
!669 = !DILocation(line: 0, scope: !666)
!670 = !DILocation(line: 164, column: 13, scope: !666, atomGroup: 130, atomRank: 2)
!671 = !DILocation(line: 164, column: 13, scope: !666, atomGroup: 130, atomRank: 1)
!672 = !DILocation(line: 172, column: 13, scope: !612)
!673 = !DILocation(line: 172, column: 26, scope: !612)
!674 = !DILocation(line: 172, column: 46, scope: !612)
!675 = !DILocation(line: 172, column: 13, scope: !612, atomGroup: 10, atomRank: 2)
!676 = !DILocation(line: 172, column: 5, scope: !612, atomGroup: 10, atomRank: 1)
!677 = !DILocation(line: 174, column: 26, scope: !678)
!678 = distinct !DILexicalBlock(scope: !679, file: !83, line: 174, column: 13)
!679 = distinct !DILexicalBlock(scope: !612, file: !83, line: 172, column: 54)
!680 = !DILocation(line: 174, column: 13, scope: !678)
!681 = !DILocation(line: 174, column: 13, scope: !678, atomGroup: 11, atomRank: 2)
!682 = !DILocation(line: 174, column: 13, scope: !678, atomGroup: 11, atomRank: 1)
!683 = !DILocation(line: 183, column: 13, scope: !684)
!684 = distinct !DILexicalBlock(scope: !679, file: !83, line: 183, column: 13)
!685 = !DILocation(line: 183, column: 13, scope: !684, atomGroup: 17, atomRank: 2)
!686 = !DILocation(line: 183, column: 13, scope: !684, atomGroup: 17, atomRank: 1)
!687 = !DILocation(line: 0, scope: !679)
!688 = !DILocation(line: 192, column: 11, scope: !612, atomGroup: 23, atomRank: 1)
!689 = distinct !DIAssignID()
!690 = !DILocation(line: 193, column: 8, scope: !612)
!691 = !DILocation(line: 193, column: 11, scope: !612, atomGroup: 24, atomRank: 1)
!692 = distinct !DIAssignID()
!693 = !DILocation(line: 194, column: 15, scope: !612, atomGroup: 25, atomRank: 2)
!694 = !DILocation(line: 194, column: 8, scope: !612)
!695 = !DILocation(line: 194, column: 11, scope: !612, atomGroup: 25, atomRank: 1)
!696 = distinct !DIAssignID()
!697 = !DILocation(line: 195, column: 15, scope: !612, atomGroup: 26, atomRank: 2)
!698 = !DILocation(line: 195, column: 8, scope: !612)
!699 = !DILocation(line: 195, column: 11, scope: !612, atomGroup: 26, atomRank: 1)
!700 = distinct !DIAssignID()
!701 = !DILocation(line: 196, column: 5, scope: !612)
!702 = !DILocation(line: 197, column: 5, scope: !612)
!703 = !DILocation(line: 198, column: 5, scope: !612)
!704 = !DILocation(line: 198, column: 18, scope: !612)
!705 = !DILocation(line: 198, column: 25, scope: !612)
!706 = !DILocation(line: 198, column: 25, scope: !612, atomGroup: 27, atomRank: 2)
!707 = !DILocation(line: 198, column: 25, scope: !612, atomGroup: 27, atomRank: 1)
!708 = !DILocation(line: 199, column: 17, scope: !612)
!709 = !DILocation(line: 199, column: 30, scope: !612)
!710 = !DILocation(line: 199, column: 16, scope: !612)
!711 = !DILocation(line: 199, column: 5, scope: !612)
!712 = !DILocation(line: 200, column: 5, scope: !612)
!713 = !DILocation(line: 201, column: 23, scope: !612)
!714 = !DILocation(line: 201, column: 36, scope: !612)
!715 = !DILocation(line: 201, column: 5, scope: !612)
!716 = !DILocation(line: 202, column: 5, scope: !612)
!717 = !DILocation(line: 203, column: 17, scope: !612)
!718 = !DILocation(line: 203, column: 16, scope: !612)
!719 = !DILocation(line: 203, column: 5, scope: !612)
!720 = !DILocation(line: 204, column: 1, scope: !612)
!721 = !DILocation(line: 204, column: 1, scope: !612, atomGroup: 28, atomRank: 1)
!722 = !DISubprogram(name: "Sprite_DrawPicture", scope: !68, file: !68, line: 93, type: !723, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!723 = !DISubroutineType(types: !724)
!724 = !{null, !531, !11, !11, !11}
!725 = !DISubprogram(name: "Flash_FindLabel", scope: !68, file: !68, line: 105, type: !726, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!726 = !DISubroutineType(types: !727)
!727 = !{null, !545, !728, !728, !729}
!728 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!729 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !615, size: 64)
!730 = !DISubprogram(name: "FlashAnim_Blink", scope: !68, file: !68, line: 110, type: !731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!731 = !DISubroutineType(types: !732)
!732 = !{null, !545, !729, !538, !11}
!733 = !DISubprogram(name: "FlashAnim_Talk", scope: !68, file: !68, line: 111, type: !731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!734 = !DISubprogram(name: "sprintf", scope: !68, file: !68, line: 87, type: !735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!735 = !DISubroutineType(types: !736)
!736 = !{!11, !728, !737, null}
!737 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !738, size: 64)
!738 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !85)
!739 = !DISubprogram(name: "TextBox_AttachLine", scope: !7, file: !7, line: 30, type: !740, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubroutineType(types: !741)
!741 = !{null, !545, !729, !11, !11, !11, !564}
!742 = !DISubprogram(name: "Flash_ClipSetUv", scope: !68, file: !68, line: 108, type: !743, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = !DISubroutineType(types: !744)
!744 = !{null, !545, !729, !745}
!745 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !621, size: 64)
!746 = !DISubprogram(name: "Flash_Draw", scope: !68, file: !68, line: 102, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!747 = !DISubprogram(name: "IconWin_Draw", scope: !68, file: !68, line: 124, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!748 = !DISubprogram(name: "MsgWin_Draw", scope: !68, file: !68, line: 118, type: !749, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = !DISubroutineType(types: !750)
!750 = !{null, !11, !11, !11}
!751 = !DISubprogram(name: "Dialog_Draw", scope: !7, file: !7, line: 36, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!752 = distinct !DISubprogram(name: "DiscFusion_Update", scope: !83, file: !83, line: 207, type: !198, scopeLine: 207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !753, keyInstructions: true)
!753 = !{!754}
!754 = !DILocalVariable(name: "i", scope: !752, file: !83, line: 208, type: !11)
!755 = !DILocation(line: 210, column: 40, scope: !756)
!756 = distinct !DILexicalBlock(scope: !752, file: !83, line: 210, column: 9)
!757 = !DILocation(line: 210, column: 52, scope: !756)
!758 = !DILocation(line: 210, column: 58, scope: !756)
!759 = !DILocation(line: 210, column: 58, scope: !756, atomGroup: 1, atomRank: 2)
!760 = !DILocation(line: 210, column: 58, scope: !756, atomGroup: 1, atomRank: 1)
!761 = !DILocation(line: 213, column: 9, scope: !762)
!762 = distinct !DILexicalBlock(scope: !752, file: !83, line: 213, column: 9)
!763 = !DILocation(line: 213, column: 22, scope: !762)
!764 = !DILocation(line: 213, column: 28, scope: !762, atomGroup: 3, atomRank: 2)
!765 = !DILocation(line: 213, column: 28, scope: !762, atomGroup: 3, atomRank: 1)
!766 = !DILocation(line: 214, column: 27, scope: !767, atomGroup: 4, atomRank: 2)
!767 = distinct !DILexicalBlock(scope: !762, file: !83, line: 213, column: 33)
!768 = !DILocation(line: 214, column: 27, scope: !767, atomGroup: 4, atomRank: 1)
!769 = !DILocation(line: 216, column: 9, scope: !770)
!770 = distinct !DILexicalBlock(scope: !752, file: !83, line: 216, column: 9)
!771 = !DILocation(line: 215, column: 5, scope: !767)
!772 = !DILocation(line: 216, column: 22, scope: !770)
!773 = !DILocation(line: 216, column: 28, scope: !770)
!774 = !DILocation(line: 216, column: 28, scope: !770, atomGroup: 5, atomRank: 2)
!775 = !DILocation(line: 216, column: 28, scope: !770, atomGroup: 5, atomRank: 1)
!776 = !DILocation(line: 217, column: 26, scope: !777)
!777 = distinct !DILexicalBlock(scope: !778, file: !83, line: 217, column: 13)
!778 = distinct !DILexicalBlock(scope: !770, file: !83, line: 216, column: 33)
!779 = !DILocation(line: 217, column: 34, scope: !777, atomGroup: 6, atomRank: 2)
!780 = !DILocation(line: 217, column: 39, scope: !777, atomGroup: 6, atomRank: 1)
!781 = !DILocation(line: 217, column: 56, scope: !777)
!782 = !DILocation(line: 217, column: 74, scope: !777, atomGroup: 7, atomRank: 1)
!783 = !DILocation(line: 218, column: 17, scope: !784)
!784 = distinct !DILexicalBlock(scope: !785, file: !83, line: 218, column: 17)
!785 = distinct !DILexicalBlock(scope: !777, file: !83, line: 217, column: 110)
!786 = !DILocation(line: 218, column: 34, scope: !784, atomGroup: 9, atomRank: 2)
!787 = !DILocation(line: 224, column: 24, scope: !788)
!788 = distinct !DILexicalBlock(scope: !789, file: !83, line: 223, column: 29)
!789 = distinct !DILexicalBlock(scope: !752, file: !83, line: 223, column: 5)
!790 = !DILocation(line: 218, column: 34, scope: !784, atomGroup: 9, atomRank: 1)
!791 = !DILocation(line: 219, column: 54, scope: !792)
!792 = distinct !DILexicalBlock(scope: !784, file: !83, line: 218, column: 40)
!793 = !DILocation(line: 219, column: 74, scope: !792)
!794 = !DILocation(line: 219, column: 41, scope: !792)
!795 = !DILocation(line: 219, column: 81, scope: !792, atomGroup: 10, atomRank: 2)
!796 = !DILocation(line: 219, column: 30, scope: !792)
!797 = !DILocation(line: 219, column: 39, scope: !792, atomGroup: 10, atomRank: 1)
!798 = !DILocation(line: 220, column: 13, scope: !792)
!799 = !DILocation(line: 0, scope: !752)
!800 = !DILocation(line: 224, column: 37, scope: !788)
!801 = !DILocation(line: 224, column: 23, scope: !788)
!802 = !DILocation(line: 224, column: 9, scope: !788)
!803 = !DILocation(line: 226, column: 1, scope: !752, atomGroup: 16, atomRank: 1)
!804 = !DISubprogram(name: "Voice_GetStat", scope: !68, file: !68, line: 126, type: !805, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!805 = !DISubroutineType(types: !806)
!806 = !{!11, !11}
!807 = !DISubprogram(name: "Flash_Advance", scope: !68, file: !68, line: 101, type: !607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!808 = distinct !DISubprogram(name: "DiscFusion_UpdateDisc", scope: !83, file: !83, line: 229, type: !198, scopeLine: 229, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !809, keyInstructions: true)
!809 = !{!810, !811, !812, !813, !814, !815, !816, !822}
!810 = !DILocalVariable(name: "state", scope: !808, file: !83, line: 230, type: !11)
!811 = !DILocalVariable(name: "paused", scope: !808, file: !83, line: 231, type: !11)
!812 = !DILocalVariable(name: "open", scope: !808, file: !83, line: 232, type: !11)
!813 = !DILocalVariable(name: "noType", scope: !808, file: !83, line: 233, type: !11)
!814 = !DILocalVariable(name: "stopped", scope: !808, file: !83, line: 234, type: !11)
!815 = !DILocalVariable(name: "answer", scope: !808, file: !83, line: 235, type: !11)
!816 = !DILocalVariable(name: "r", scope: !817, file: !83, line: 283, type: !11)
!817 = distinct !DILexicalBlock(scope: !818, file: !83, line: 282, column: 41)
!818 = distinct !DILexicalBlock(scope: !819, file: !83, line: 282, column: 17)
!819 = distinct !DILexicalBlock(scope: !820, file: !83, line: 281, column: 21)
!820 = distinct !DILexicalBlock(scope: !821, file: !83, line: 281, column: 13)
!821 = distinct !DILexicalBlock(scope: !808, file: !83, line: 245, column: 35)
!822 = !DILocalVariable(name: "r", scope: !823, file: !83, line: 353, type: !11)
!823 = distinct !DILexicalBlock(scope: !824, file: !83, line: 352, column: 41)
!824 = distinct !DILexicalBlock(scope: !825, file: !83, line: 352, column: 17)
!825 = distinct !DILexicalBlock(scope: !826, file: !83, line: 351, column: 21)
!826 = distinct !DILexicalBlock(scope: !821, file: !83, line: 351, column: 13)
!827 = !DILocation(line: 237, column: 9, scope: !828)
!828 = distinct !DILexicalBlock(scope: !808, file: !83, line: 237, column: 9)
!829 = !DILocation(line: 237, column: 22, scope: !828)
!830 = !DILocation(line: 237, column: 30, scope: !828, atomGroup: 1, atomRank: 2)
!831 = !DILocation(line: 237, column: 30, scope: !828, atomGroup: 1, atomRank: 1)
!832 = !DILocation(line: 240, column: 13, scope: !808, atomGroup: 3, atomRank: 2)
!833 = !DILocation(line: 0, scope: !808)
!834 = !DILocation(line: 241, column: 21, scope: !808, atomGroup: 4, atomRank: 3)
!835 = !DILocation(line: 242, column: 18, scope: !808, atomGroup: 5, atomRank: 3)
!836 = !DILocation(line: 243, column: 20, scope: !808, atomGroup: 6, atomRank: 3)
!837 = !DILocation(line: 244, column: 20, scope: !808, atomGroup: 7, atomRank: 3)
!838 = !DILocation(line: 245, column: 13, scope: !808)
!839 = !DILocation(line: 245, column: 26, scope: !808)
!840 = !DILocation(line: 245, column: 26, scope: !808, atomGroup: 8, atomRank: 2)
!841 = !DILocation(line: 245, column: 5, scope: !808, atomGroup: 8, atomRank: 1)
!842 = !DILocation(line: 247, column: 9, scope: !821)
!843 = !DILocation(line: 248, column: 9, scope: !821)
!844 = !DILocation(line: 249, column: 9, scope: !821)
!845 = !DILocation(line: 250, column: 9, scope: !821)
!846 = !DILocation(line: 250, column: 22, scope: !821)
!847 = !DILocation(line: 250, column: 30, scope: !821, atomGroup: 9, atomRank: 1)
!848 = !DILocation(line: 251, column: 9, scope: !821)
!849 = !DILocation(line: 252, column: 9, scope: !821)
!850 = !DILocation(line: 253, column: 9, scope: !821, atomGroup: 10, atomRank: 1)
!851 = !DILocation(line: 255, column: 36, scope: !821)
!852 = !DILocation(line: 255, column: 43, scope: !821)
!853 = !DILocation(line: 255, column: 9, scope: !821)
!854 = !DILocation(line: 256, column: 18, scope: !821, atomGroup: 11, atomRank: 2)
!855 = !DILocation(line: 257, column: 20, scope: !856, atomGroup: 12, atomRank: 2)
!856 = distinct !DILexicalBlock(scope: !821, file: !83, line: 257, column: 13)
!857 = !DILocation(line: 257, column: 20, scope: !856, atomGroup: 12, atomRank: 1)
!858 = !DILocation(line: 258, column: 13, scope: !859)
!859 = distinct !DILexicalBlock(scope: !856, file: !83, line: 257, column: 25)
!860 = !DILocation(line: 258, column: 26, scope: !859)
!861 = !DILocation(line: 258, column: 34, scope: !859, atomGroup: 13, atomRank: 1)
!862 = !DILocation(line: 259, column: 13, scope: !859)
!863 = !DILocation(line: 260, column: 9, scope: !859)
!864 = !DILocation(line: 260, column: 27, scope: !865, atomGroup: 14, atomRank: 2)
!865 = distinct !DILexicalBlock(scope: !856, file: !83, line: 260, column: 20)
!866 = !DILocation(line: 260, column: 27, scope: !865, atomGroup: 14, atomRank: 1)
!867 = !DILocation(line: 261, column: 13, scope: !868)
!868 = distinct !DILexicalBlock(scope: !865, file: !83, line: 260, column: 32)
!869 = !DILocation(line: 262, column: 13, scope: !868)
!870 = !DILocation(line: 262, column: 26, scope: !868)
!871 = !DILocation(line: 262, column: 34, scope: !868, atomGroup: 15, atomRank: 1)
!872 = !DILocation(line: 263, column: 9, scope: !868)
!873 = !DILocation(line: 266, column: 9, scope: !821)
!874 = !DILocation(line: 267, column: 13, scope: !875, atomGroup: 17, atomRank: 1)
!875 = distinct !DILexicalBlock(scope: !821, file: !83, line: 267, column: 13)
!876 = !DILocation(line: 268, column: 13, scope: !877)
!877 = distinct !DILexicalBlock(scope: !875, file: !83, line: 267, column: 19)
!878 = !DILocation(line: 268, column: 26, scope: !877)
!879 = !DILocation(line: 268, column: 34, scope: !877, atomGroup: 18, atomRank: 1)
!880 = !DILocation(line: 269, column: 9, scope: !877)
!881 = !DILocation(line: 272, column: 36, scope: !821)
!882 = !DILocation(line: 272, column: 43, scope: !821)
!883 = !DILocation(line: 272, column: 9, scope: !821)
!884 = !DILocation(line: 273, column: 13, scope: !885, atomGroup: 20, atomRank: 1)
!885 = distinct !DILexicalBlock(scope: !821, file: !83, line: 273, column: 13)
!886 = !DILocation(line: 274, column: 13, scope: !887)
!887 = distinct !DILexicalBlock(scope: !885, file: !83, line: 273, column: 22)
!888 = !DILocation(line: 274, column: 26, scope: !887)
!889 = !DILocation(line: 274, column: 34, scope: !887, atomGroup: 21, atomRank: 1)
!890 = !DILocation(line: 275, column: 13, scope: !887)
!891 = !DILocation(line: 276, column: 13, scope: !887)
!892 = !DILocation(line: 276, column: 26, scope: !887)
!893 = !DILocation(line: 276, column: 32, scope: !887, atomGroup: 22, atomRank: 1)
!894 = !DILocation(line: 277, column: 13, scope: !887)
!895 = !DILocation(line: 277, column: 26, scope: !887)
!896 = !DILocation(line: 277, column: 34, scope: !887, atomGroup: 23, atomRank: 1)
!897 = !DILocation(line: 278, column: 9, scope: !887)
!898 = !DILocation(line: 281, column: 13, scope: !820, atomGroup: 25, atomRank: 1)
!899 = !DILocation(line: 282, column: 30, scope: !818)
!900 = !DILocation(line: 282, column: 35, scope: !818, atomGroup: 26, atomRank: 2)
!901 = !DILocation(line: 282, column: 35, scope: !818, atomGroup: 26, atomRank: 1)
!902 = !DILocation(line: 283, column: 25, scope: !817, atomGroup: 27, atomRank: 2)
!903 = !DILocation(line: 0, scope: !817)
!904 = !DILocation(line: 285, column: 23, scope: !905, atomGroup: 28, atomRank: 2)
!905 = distinct !DILexicalBlock(scope: !817, file: !83, line: 285, column: 21)
!906 = !DILocation(line: 285, column: 23, scope: !905, atomGroup: 28, atomRank: 1)
!907 = !DILocation(line: 288, column: 21, scope: !908)
!908 = distinct !DILexicalBlock(scope: !817, file: !83, line: 288, column: 21)
!909 = !DILocation(line: 288, column: 34, scope: !908)
!910 = !DILocation(line: 288, column: 41, scope: !908, atomGroup: 30, atomRank: 2)
!911 = !DILocation(line: 288, column: 41, scope: !908, atomGroup: 30, atomRank: 1)
!912 = !DILocation(line: 289, column: 34, scope: !913)
!913 = distinct !DILexicalBlock(scope: !908, file: !83, line: 288, column: 47)
!914 = !DILocation(line: 289, column: 42, scope: !913, atomGroup: 31, atomRank: 1)
!915 = !DILocation(line: 290, column: 21, scope: !913)
!916 = !DILocation(line: 291, column: 21, scope: !913, atomGroup: 32, atomRank: 1)
!917 = !DILocation(line: 293, column: 34, scope: !918)
!918 = distinct !DILexicalBlock(scope: !817, file: !83, line: 293, column: 21)
!919 = !DILocation(line: 293, column: 40, scope: !918, atomGroup: 33, atomRank: 2)
!920 = !DILocation(line: 293, column: 40, scope: !918, atomGroup: 33, atomRank: 1)
!921 = !DILocation(line: 294, column: 21, scope: !922)
!922 = distinct !DILexicalBlock(scope: !918, file: !83, line: 293, column: 49)
!923 = !DILocation(line: 295, column: 21, scope: !922)
!924 = !DILocation(line: 296, column: 21, scope: !922)
!925 = !DILocation(line: 296, column: 34, scope: !922)
!926 = !DILocation(line: 296, column: 42, scope: !922, atomGroup: 34, atomRank: 1)
!927 = !DILocation(line: 297, column: 21, scope: !922)
!928 = !DILocation(line: 297, column: 34, scope: !922)
!929 = !DILocation(line: 297, column: 40, scope: !922, atomGroup: 35, atomRank: 1)
!930 = !DILocation(line: 298, column: 21, scope: !922, atomGroup: 36, atomRank: 1)
!931 = !DILocation(line: 300, column: 35, scope: !817, atomGroup: 37, atomRank: 2)
!932 = !DILocation(line: 300, column: 35, scope: !817, atomGroup: 37, atomRank: 1)
!933 = !DILocation(line: 301, column: 17, scope: !817)
!934 = !DILocation(line: 301, column: 30, scope: !817)
!935 = !DILocation(line: 301, column: 35, scope: !817, atomGroup: 38, atomRank: 1)
!936 = !DILocation(line: 303, column: 34, scope: !937, atomGroup: 39, atomRank: 2)
!937 = distinct !DILexicalBlock(scope: !818, file: !83, line: 302, column: 20)
!938 = !DILocation(line: 303, column: 34, scope: !937, atomGroup: 39, atomRank: 1)
!939 = !DILocation(line: 306, column: 13, scope: !940, atomGroup: 40, atomRank: 1)
!940 = distinct !DILexicalBlock(scope: !821, file: !83, line: 306, column: 13)
!941 = !DILocation(line: 307, column: 34, scope: !942, atomGroup: 41, atomRank: 1)
!942 = distinct !DILexicalBlock(scope: !940, file: !83, line: 306, column: 19)
!943 = !DILocation(line: 308, column: 9, scope: !942)
!944 = !DILocation(line: 308, column: 20, scope: !945, atomGroup: 42, atomRank: 1)
!945 = distinct !DILexicalBlock(scope: !940, file: !83, line: 308, column: 20)
!946 = !DILocation(line: 309, column: 30, scope: !947)
!947 = distinct !DILexicalBlock(scope: !948, file: !83, line: 309, column: 17)
!948 = distinct !DILexicalBlock(scope: !945, file: !83, line: 308, column: 28)
!949 = !DILocation(line: 309, column: 38, scope: !947, atomGroup: 43, atomRank: 2)
!950 = !DILocation(line: 309, column: 38, scope: !947, atomGroup: 43, atomRank: 1)
!951 = !DILocation(line: 310, column: 17, scope: !952)
!952 = distinct !DILexicalBlock(scope: !947, file: !83, line: 309, column: 44)
!953 = !DILocation(line: 311, column: 17, scope: !952)
!954 = !DILocation(line: 312, column: 17, scope: !952)
!955 = !DILocation(line: 312, column: 30, scope: !952)
!956 = !DILocation(line: 312, column: 38, scope: !952, atomGroup: 44, atomRank: 1)
!957 = !DILocation(line: 313, column: 17, scope: !952)
!958 = !DILocation(line: 313, column: 30, scope: !952)
!959 = !DILocation(line: 313, column: 36, scope: !952, atomGroup: 45, atomRank: 1)
!960 = !DILocation(line: 314, column: 13, scope: !952)
!961 = !DILocation(line: 315, column: 37, scope: !962, atomGroup: 46, atomRank: 2)
!962 = distinct !DILexicalBlock(scope: !947, file: !83, line: 314, column: 20)
!963 = !DILocation(line: 315, column: 37, scope: !962, atomGroup: 46, atomRank: 1)
!964 = !DILocation(line: 320, column: 26, scope: !965)
!965 = distinct !DILexicalBlock(scope: !821, file: !83, line: 320, column: 13)
!966 = !DILocation(line: 320, column: 33, scope: !965, atomGroup: 48, atomRank: 2)
!967 = !DILocation(line: 0, scope: !965)
!968 = !DILocation(line: 22, column: 36, scope: !197, inlinedAt: !969)
!969 = distinct !DILocation(line: 325, column: 9, scope: !821)
!970 = !DILocation(line: 22, column: 48, scope: !197, inlinedAt: !969)
!971 = !DILocation(line: 22, column: 58, scope: !197, inlinedAt: !969)
!972 = !DILocation(line: 22, column: 58, scope: !197, inlinedAt: !969, atomGroup: 1, atomRank: 2)
!973 = !DILocation(line: 22, column: 58, scope: !197, inlinedAt: !969, atomGroup: 1, atomRank: 1)
!974 = !DILocation(line: 24, column: 40, scope: !206, inlinedAt: !969)
!975 = !DILocation(line: 24, column: 52, scope: !206, inlinedAt: !969)
!976 = !DILocation(line: 24, column: 62, scope: !206, inlinedAt: !969)
!977 = !DILocation(line: 0, scope: !206, inlinedAt: !969)
!978 = !DILocation(line: 29, column: 40, scope: !211, inlinedAt: !969)
!979 = !DILocation(line: 29, column: 52, scope: !211, inlinedAt: !969)
!980 = !DILocation(line: 29, column: 62, scope: !211, inlinedAt: !969, atomGroup: 5, atomRank: 1)
!981 = !DILocation(line: 0, scope: !211, inlinedAt: !969)
!982 = !DILocation(line: 326, column: 26, scope: !821)
!983 = !DILocation(line: 326, column: 25, scope: !821)
!984 = !DILocation(line: 326, column: 9, scope: !821)
!985 = !DILocation(line: 327, column: 9, scope: !821)
!986 = !DILocation(line: 327, column: 22, scope: !821)
!987 = !DILocation(line: 327, column: 30, scope: !821, atomGroup: 51, atomRank: 1)
!988 = !DILocation(line: 328, column: 9, scope: !821, atomGroup: 52, atomRank: 1)
!989 = !DILocation(line: 330, column: 35, scope: !990)
!990 = distinct !DILexicalBlock(scope: !821, file: !83, line: 330, column: 13)
!991 = !DILocation(line: 330, column: 41, scope: !990)
!992 = !DILocation(line: 330, column: 41, scope: !990, atomGroup: 53, atomRank: 2)
!993 = !DILocation(line: 330, column: 41, scope: !990, atomGroup: 53, atomRank: 1)
!994 = !DILocation(line: 331, column: 13, scope: !995)
!995 = distinct !DILexicalBlock(scope: !990, file: !83, line: 330, column: 46)
!996 = !DILocation(line: 332, column: 13, scope: !995)
!997 = !DILocation(line: 333, column: 13, scope: !995)
!998 = !DILocation(line: 333, column: 26, scope: !995)
!999 = !DILocation(line: 333, column: 34, scope: !995, atomGroup: 54, atomRank: 1)
!1000 = !DILocation(line: 334, column: 9, scope: !995)
!1001 = !DILocation(line: 337, column: 13, scope: !1002, atomGroup: 56, atomRank: 1)
!1002 = distinct !DILexicalBlock(scope: !821, file: !83, line: 337, column: 13)
!1003 = !DILocation(line: 338, column: 34, scope: !1004, atomGroup: 57, atomRank: 1)
!1004 = distinct !DILexicalBlock(scope: !1002, file: !83, line: 337, column: 19)
!1005 = !DILocation(line: 339, column: 9, scope: !1004)
!1006 = !DILocation(line: 342, column: 9, scope: !821)
!1007 = !DILocation(line: 343, column: 13, scope: !1008, atomGroup: 59, atomRank: 1)
!1008 = distinct !DILexicalBlock(scope: !821, file: !83, line: 343, column: 13)
!1009 = !DILocation(line: 344, column: 13, scope: !1010)
!1010 = distinct !DILexicalBlock(scope: !1008, file: !83, line: 343, column: 22)
!1011 = !DILocation(line: 344, column: 26, scope: !1010)
!1012 = !DILocation(line: 344, column: 34, scope: !1010, atomGroup: 60, atomRank: 1)
!1013 = !DILocation(line: 345, column: 13, scope: !1010)
!1014 = !DILocation(line: 345, column: 26, scope: !1010)
!1015 = !DILocation(line: 345, column: 32, scope: !1010, atomGroup: 61, atomRank: 1)
!1016 = !DILocation(line: 346, column: 13, scope: !1010)
!1017 = !DILocation(line: 346, column: 26, scope: !1010)
!1018 = !DILocation(line: 346, column: 34, scope: !1010, atomGroup: 62, atomRank: 1)
!1019 = !DILocation(line: 347, column: 9, scope: !1010)
!1020 = !DILocation(line: 350, column: 9, scope: !821)
!1021 = !DILocation(line: 351, column: 13, scope: !826, atomGroup: 64, atomRank: 1)
!1022 = !DILocation(line: 352, column: 17, scope: !824)
!1023 = !DILocation(line: 352, column: 30, scope: !824)
!1024 = !DILocation(line: 352, column: 35, scope: !824, atomGroup: 65, atomRank: 2)
!1025 = !DILocation(line: 352, column: 35, scope: !824, atomGroup: 65, atomRank: 1)
!1026 = !DILocation(line: 353, column: 25, scope: !823, atomGroup: 66, atomRank: 2)
!1027 = !DILocation(line: 0, scope: !823)
!1028 = !DILocation(line: 355, column: 23, scope: !1029, atomGroup: 67, atomRank: 1)
!1029 = distinct !DILexicalBlock(scope: !823, file: !83, line: 355, column: 21)
!1030 = !DILocation(line: 359, column: 21, scope: !1031)
!1031 = distinct !DILexicalBlock(scope: !1032, file: !83, line: 358, column: 29)
!1032 = distinct !DILexicalBlock(scope: !823, file: !83, line: 358, column: 21)
!1033 = !DILocation(line: 359, column: 34, scope: !1031)
!1034 = !DILocation(line: 359, column: 42, scope: !1031, atomGroup: 70, atomRank: 1)
!1035 = !DILocation(line: 360, column: 21, scope: !1031)
!1036 = !DILocation(line: 361, column: 21, scope: !1031, atomGroup: 71, atomRank: 1)
!1037 = !DILocation(line: 363, column: 21, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !823, file: !83, line: 363, column: 21)
!1039 = !DILocation(line: 363, column: 34, scope: !1038)
!1040 = !DILocation(line: 363, column: 40, scope: !1038, atomGroup: 72, atomRank: 2)
!1041 = !DILocation(line: 363, column: 40, scope: !1038, atomGroup: 72, atomRank: 1)
!1042 = !DILocation(line: 364, column: 34, scope: !1043)
!1043 = distinct !DILexicalBlock(scope: !1038, file: !83, line: 363, column: 49)
!1044 = !DILocation(line: 364, column: 42, scope: !1043, atomGroup: 73, atomRank: 1)
!1045 = !DILocation(line: 365, column: 21, scope: !1043)
!1046 = !DILocation(line: 365, column: 34, scope: !1043)
!1047 = !DILocation(line: 365, column: 40, scope: !1043, atomGroup: 74, atomRank: 1)
!1048 = !DILocation(line: 366, column: 21, scope: !1043, atomGroup: 75, atomRank: 1)
!1049 = !DILocation(line: 368, column: 35, scope: !823, atomGroup: 76, atomRank: 2)
!1050 = !DILocation(line: 368, column: 35, scope: !823, atomGroup: 76, atomRank: 1)
!1051 = !DILocation(line: 369, column: 17, scope: !823)
!1052 = !DILocation(line: 369, column: 30, scope: !823)
!1053 = !DILocation(line: 369, column: 35, scope: !823, atomGroup: 77, atomRank: 1)
!1054 = !DILocation(line: 371, column: 34, scope: !1055, atomGroup: 78, atomRank: 2)
!1055 = distinct !DILexicalBlock(scope: !824, file: !83, line: 370, column: 20)
!1056 = !DILocation(line: 371, column: 34, scope: !1055, atomGroup: 78, atomRank: 1)
!1057 = !DILocation(line: 374, column: 13, scope: !1058, atomGroup: 79, atomRank: 1)
!1058 = distinct !DILexicalBlock(scope: !821, file: !83, line: 374, column: 13)
!1059 = !DILocation(line: 375, column: 13, scope: !1060)
!1060 = distinct !DILexicalBlock(scope: !1058, file: !83, line: 374, column: 19)
!1061 = !DILocation(line: 375, column: 26, scope: !1060)
!1062 = !DILocation(line: 375, column: 34, scope: !1060, atomGroup: 80, atomRank: 1)
!1063 = !DILocation(line: 376, column: 9, scope: !1060)
!1064 = !DILocation(line: 376, column: 20, scope: !1065, atomGroup: 81, atomRank: 1)
!1065 = distinct !DILexicalBlock(scope: !1058, file: !83, line: 376, column: 20)
!1066 = !DILocation(line: 377, column: 17, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1068, file: !83, line: 377, column: 17)
!1068 = distinct !DILexicalBlock(scope: !1065, file: !83, line: 376, column: 28)
!1069 = !DILocation(line: 377, column: 30, scope: !1067)
!1070 = !DILocation(line: 377, column: 38, scope: !1067, atomGroup: 82, atomRank: 2)
!1071 = !DILocation(line: 377, column: 38, scope: !1067, atomGroup: 82, atomRank: 1)
!1072 = !DILocation(line: 378, column: 30, scope: !1073)
!1073 = distinct !DILexicalBlock(scope: !1067, file: !83, line: 377, column: 44)
!1074 = !DILocation(line: 378, column: 38, scope: !1073, atomGroup: 83, atomRank: 1)
!1075 = !DILocation(line: 379, column: 17, scope: !1073)
!1076 = !DILocation(line: 379, column: 30, scope: !1073)
!1077 = !DILocation(line: 379, column: 36, scope: !1073, atomGroup: 84, atomRank: 1)
!1078 = !DILocation(line: 380, column: 13, scope: !1073)
!1079 = !DILocation(line: 381, column: 37, scope: !1080, atomGroup: 85, atomRank: 2)
!1080 = distinct !DILexicalBlock(scope: !1067, file: !83, line: 380, column: 20)
!1081 = !DILocation(line: 381, column: 37, scope: !1080, atomGroup: 85, atomRank: 1)
!1082 = !DILocation(line: 386, column: 26, scope: !1083)
!1083 = distinct !DILexicalBlock(scope: !821, file: !83, line: 386, column: 13)
!1084 = !DILocation(line: 386, column: 13, scope: !1083, atomGroup: 87, atomRank: 2)
!1085 = !DILocation(line: 0, scope: !1083)
!1086 = !DILocation(line: 391, column: 18, scope: !821, atomGroup: 88, atomRank: 2)
!1087 = !DILocation(line: 392, column: 20, scope: !1088, atomGroup: 89, atomRank: 2)
!1088 = distinct !DILexicalBlock(scope: !821, file: !83, line: 392, column: 13)
!1089 = !DILocation(line: 392, column: 20, scope: !1088, atomGroup: 89, atomRank: 1)
!1090 = !DILocation(line: 393, column: 13, scope: !1091)
!1091 = distinct !DILexicalBlock(scope: !1088, file: !83, line: 392, column: 25)
!1092 = !DILocation(line: 393, column: 26, scope: !1091)
!1093 = !DILocation(line: 393, column: 34, scope: !1091, atomGroup: 90, atomRank: 1)
!1094 = !DILocation(line: 394, column: 13, scope: !1091)
!1095 = !DILocation(line: 395, column: 9, scope: !1091)
!1096 = !DILocation(line: 395, column: 27, scope: !1097, atomGroup: 91, atomRank: 2)
!1097 = distinct !DILexicalBlock(scope: !1088, file: !83, line: 395, column: 20)
!1098 = !DILocation(line: 395, column: 27, scope: !1097, atomGroup: 91, atomRank: 1)
!1099 = !DILocation(line: 396, column: 13, scope: !1100)
!1100 = distinct !DILexicalBlock(scope: !1097, file: !83, line: 395, column: 32)
!1101 = !DILocation(line: 397, column: 13, scope: !1100)
!1102 = !DILocation(line: 397, column: 26, scope: !1100)
!1103 = !DILocation(line: 397, column: 34, scope: !1100, atomGroup: 92, atomRank: 1)
!1104 = !DILocation(line: 398, column: 9, scope: !1100)
!1105 = !DILocation(line: 401, column: 9, scope: !821)
!1106 = !DILocation(line: 402, column: 13, scope: !1107, atomGroup: 94, atomRank: 1)
!1107 = distinct !DILexicalBlock(scope: !821, file: !83, line: 402, column: 13)
!1108 = !DILocation(line: 403, column: 13, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1107, file: !83, line: 402, column: 19)
!1110 = !DILocation(line: 403, column: 26, scope: !1109)
!1111 = !DILocation(line: 403, column: 34, scope: !1109, atomGroup: 95, atomRank: 1)
!1112 = !DILocation(line: 404, column: 9, scope: !1109)
!1113 = !DILocation(line: 407, column: 26, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !821, file: !83, line: 407, column: 13)
!1115 = !DILocation(line: 407, column: 13, scope: !1114, atomGroup: 97, atomRank: 2)
!1116 = !DILocation(line: 0, scope: !1114)
!1117 = !DILocation(line: 412, column: 13, scope: !1118, atomGroup: 98, atomRank: 1)
!1118 = distinct !DILexicalBlock(scope: !821, file: !83, line: 412, column: 13)
!1119 = !DILocation(line: 413, column: 13, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1118, file: !83, line: 412, column: 19)
!1121 = !DILocation(line: 413, column: 26, scope: !1120)
!1122 = !DILocation(line: 413, column: 34, scope: !1120, atomGroup: 99, atomRank: 1)
!1123 = !DILocation(line: 414, column: 9, scope: !1120)
!1124 = !DILocation(line: 417, column: 13, scope: !1125)
!1125 = distinct !DILexicalBlock(scope: !821, file: !83, line: 417, column: 13)
!1126 = !DILocation(line: 417, column: 13, scope: !1125, atomGroup: 101, atomRank: 2)
!1127 = !DILocation(line: 417, column: 13, scope: !1125, atomGroup: 101, atomRank: 1)
!1128 = !DILocation(line: 418, column: 13, scope: !1129)
!1129 = distinct !DILexicalBlock(scope: !1125, file: !83, line: 417, column: 32)
!1130 = !DILocation(line: 419, column: 13, scope: !1129)
!1131 = !DILocation(line: 420, column: 13, scope: !1129)
!1132 = !DILocation(line: 420, column: 26, scope: !1129)
!1133 = !DILocation(line: 420, column: 34, scope: !1129, atomGroup: 102, atomRank: 1)
!1134 = !DILocation(line: 421, column: 17, scope: !1135)
!1135 = distinct !DILexicalBlock(scope: !1129, file: !83, line: 421, column: 17)
!1136 = !DILocation(line: 421, column: 30, scope: !1135)
!1137 = !DILocation(line: 421, column: 37, scope: !1135, atomGroup: 103, atomRank: 2)
!1138 = !DILocation(line: 0, scope: !1135)
!1139 = !DILocation(line: 421, column: 37, scope: !1135, atomGroup: 103, atomRank: 1)
!1140 = !DILocation(line: 422, column: 74, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1142, file: !83, line: 422, column: 21)
!1142 = distinct !DILexicalBlock(scope: !1135, file: !83, line: 421, column: 43)
!1143 = !DILocation(line: 422, column: 74, scope: !1141, atomGroup: 104, atomRank: 2)
!1144 = !DILocation(line: 422, column: 74, scope: !1141, atomGroup: 104, atomRank: 1)
!1145 = !DILocation(line: 423, column: 43, scope: !1146, atomGroup: 105, atomRank: 1)
!1146 = distinct !DILexicalBlock(scope: !1141, file: !83, line: 422, column: 79)
!1147 = !DILocation(line: 424, column: 17, scope: !1146)
!1148 = !DILocation(line: 425, column: 43, scope: !1149, atomGroup: 106, atomRank: 1)
!1149 = distinct !DILexicalBlock(scope: !1141, file: !83, line: 424, column: 24)
!1150 = !DILocation(line: 428, column: 74, scope: !1151)
!1151 = distinct !DILexicalBlock(scope: !1152, file: !83, line: 428, column: 21)
!1152 = distinct !DILexicalBlock(scope: !1135, file: !83, line: 427, column: 20)
!1153 = !DILocation(line: 428, column: 74, scope: !1151, atomGroup: 107, atomRank: 2)
!1154 = !DILocation(line: 428, column: 74, scope: !1151, atomGroup: 107, atomRank: 1)
!1155 = !DILocation(line: 429, column: 43, scope: !1156, atomGroup: 108, atomRank: 1)
!1156 = distinct !DILexicalBlock(scope: !1151, file: !83, line: 428, column: 79)
!1157 = !DILocation(line: 430, column: 17, scope: !1156)
!1158 = !DILocation(line: 431, column: 43, scope: !1159, atomGroup: 109, atomRank: 1)
!1159 = distinct !DILexicalBlock(scope: !1151, file: !83, line: 430, column: 24)
!1160 = !DILocation(line: 437, column: 1, scope: !808, atomGroup: 111, atomRank: 1)
!1161 = !DISubprogram(name: "Disc_GetDriveState", scope: !7, file: !7, line: 45, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1162 = !DISubprogram(name: "Dialog_SetChoices", scope: !7, file: !7, line: 39, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1163 = !DISubprogram(name: "Dialog_SetCursor", scope: !7, file: !7, line: 41, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1164 = !DISubprogram(name: "Dialog_Start", scope: !7, file: !7, line: 37, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1165 = !DISubprogram(name: "Voice_FadeOutStep", scope: !68, file: !68, line: 128, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1166 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !68, file: !68, line: 129, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1167 = !DISubprogram(name: "Dialog_SetMsg", scope: !7, file: !7, line: 40, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1168 = !DISubprogram(name: "Dialog_Input", scope: !7, file: !7, line: 38, type: !805, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1169 = !DISubprogram(name: "Flash_GotoLabel", scope: !68, file: !68, line: 104, type: !1170, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1170 = !DISubroutineType(types: !1171)
!1171 = !{null, !545, !728, !11}
!1172 = !DISubprogram(name: "Dialog_IsClosed", scope: !7, file: !7, line: 42, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1173 = !DISubprogram(name: "Adx_StopAll", scope: !68, file: !68, line: 164, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1174 = !DISubprogram(name: "Bgm_Play", scope: !68, file: !68, line: 163, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1175 = distinct !DISubprogram(name: "DiscFusion_UpdateTalk", scope: !83, file: !83, line: 440, type: !198, scopeLine: 440, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1176 = !DILocation(line: 441, column: 40, scope: !1177)
!1177 = distinct !DILexicalBlock(scope: !1175, file: !83, line: 441, column: 9)
!1178 = !DILocation(line: 441, column: 52, scope: !1177)
!1179 = !DILocation(line: 441, column: 58, scope: !1177)
!1180 = !DILocation(line: 441, column: 58, scope: !1177, atomGroup: 1, atomRank: 2)
!1181 = !DILocation(line: 441, column: 58, scope: !1177, atomGroup: 1, atomRank: 1)
!1182 = !DILocation(line: 444, column: 9, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1175, file: !83, line: 444, column: 9)
!1184 = !DILocation(line: 444, column: 22, scope: !1183)
!1185 = !DILocation(line: 444, column: 27, scope: !1183, atomGroup: 3, atomRank: 2)
!1186 = !DILocation(line: 444, column: 27, scope: !1183, atomGroup: 3, atomRank: 1)
!1187 = !DILocation(line: 445, column: 26, scope: !1188)
!1188 = distinct !DILexicalBlock(scope: !1189, file: !83, line: 445, column: 13)
!1189 = distinct !DILexicalBlock(scope: !1183, file: !83, line: 444, column: 33)
!1190 = !DILocation(line: 445, column: 35, scope: !1188, atomGroup: 4, atomRank: 2)
!1191 = !DILocation(line: 445, column: 35, scope: !1188, atomGroup: 4, atomRank: 1)
!1192 = !DILocation(line: 448, column: 26, scope: !1193)
!1193 = distinct !DILexicalBlock(scope: !1189, file: !83, line: 448, column: 13)
!1194 = !DILocation(line: 448, column: 36, scope: !1193, atomGroup: 6, atomRank: 2)
!1195 = !DILocation(line: 448, column: 42, scope: !1193, atomGroup: 6, atomRank: 1)
!1196 = !DILocation(line: 448, column: 45, scope: !1193)
!1197 = !DILocation(line: 448, column: 62, scope: !1193, atomGroup: 7, atomRank: 2)
!1198 = !DILocation(line: 459, column: 13, scope: !1175)
!1199 = !DILocation(line: 448, column: 67, scope: !1193, atomGroup: 7, atomRank: 1)
!1200 = !DILocation(line: 449, column: 26, scope: !1193)
!1201 = !DILocation(line: 449, column: 51, scope: !1193)
!1202 = !DILocation(line: 449, column: 35, scope: !1193, atomGroup: 8, atomRank: 2)
!1203 = !DILocation(line: 448, column: 67, scope: !1193, atomGroup: 8, atomRank: 1)
!1204 = !DILocation(line: 450, column: 25, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1206, file: !83, line: 450, column: 17)
!1206 = distinct !DILexicalBlock(scope: !1193, file: !83, line: 449, column: 61)
!1207 = !DILocation(line: 450, column: 37, scope: !1205)
!1208 = !DILocation(line: 450, column: 37, scope: !1205, atomGroup: 9, atomRank: 2)
!1209 = !DILocation(line: 450, column: 37, scope: !1205, atomGroup: 9, atomRank: 1)
!1210 = !DILocation(line: 451, column: 17, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !1205, file: !83, line: 450, column: 46)
!1212 = !DILocation(line: 452, column: 17, scope: !1211)
!1213 = !DILocation(line: 452, column: 30, scope: !1211)
!1214 = !DILocation(line: 452, column: 35, scope: !1211, atomGroup: 10, atomRank: 1)
!1215 = !DILocation(line: 453, column: 13, scope: !1211)
!1216 = !DILocation(line: 457, column: 27, scope: !1217, atomGroup: 12, atomRank: 1)
!1217 = distinct !DILexicalBlock(scope: !1183, file: !83, line: 456, column: 12)
!1218 = !DILocation(line: 459, column: 26, scope: !1175)
!1219 = !DILocation(line: 459, column: 26, scope: !1175, atomGroup: 13, atomRank: 2)
!1220 = !DILocation(line: 459, column: 5, scope: !1175, atomGroup: 13, atomRank: 1)
!1221 = !DILocation(line: 461, column: 22, scope: !1222)
!1222 = distinct !DILexicalBlock(scope: !1175, file: !83, line: 459, column: 36)
!1223 = !DILocation(line: 461, column: 32, scope: !1222, atomGroup: 14, atomRank: 1)
!1224 = !DILocation(line: 462, column: 9, scope: !1222, atomGroup: 15, atomRank: 1)
!1225 = !DILocation(line: 464, column: 22, scope: !1222)
!1226 = !DILocation(line: 464, column: 32, scope: !1222, atomGroup: 16, atomRank: 1)
!1227 = !DILocation(line: 465, column: 9, scope: !1222, atomGroup: 17, atomRank: 1)
!1228 = !DILocation(line: 467, column: 26, scope: !1229)
!1229 = distinct !DILexicalBlock(scope: !1222, file: !83, line: 467, column: 13)
!1230 = !DILocation(line: 467, column: 13, scope: !1229)
!1231 = !DILocation(line: 467, column: 13, scope: !1229, atomGroup: 18, atomRank: 2)
!1232 = !DILocation(line: 0, scope: !1229)
!1233 = !DILocation(line: 467, column: 13, scope: !1229, atomGroup: 18, atomRank: 1)
!1234 = !DILocation(line: 468, column: 36, scope: !1235, atomGroup: 19, atomRank: 1)
!1235 = distinct !DILexicalBlock(scope: !1229, file: !83, line: 467, column: 35)
!1236 = !DILocation(line: 469, column: 9, scope: !1235)
!1237 = !DILocation(line: 470, column: 36, scope: !1238, atomGroup: 20, atomRank: 1)
!1238 = distinct !DILexicalBlock(scope: !1229, file: !83, line: 469, column: 16)
!1239 = !DILocation(line: 474, column: 13, scope: !1240)
!1240 = distinct !DILexicalBlock(scope: !1222, file: !83, line: 474, column: 13)
!1241 = !DILocation(line: 474, column: 13, scope: !1240, atomGroup: 22, atomRank: 2)
!1242 = !DILocation(line: 0, scope: !1240)
!1243 = !DILocation(line: 474, column: 13, scope: !1240, atomGroup: 22, atomRank: 1)
!1244 = !DILocation(line: 475, column: 36, scope: !1245, atomGroup: 23, atomRank: 1)
!1245 = distinct !DILexicalBlock(scope: !1240, file: !83, line: 474, column: 35)
!1246 = !DILocation(line: 476, column: 9, scope: !1245)
!1247 = !DILocation(line: 477, column: 36, scope: !1248, atomGroup: 24, atomRank: 1)
!1248 = distinct !DILexicalBlock(scope: !1240, file: !83, line: 476, column: 16)
!1249 = !DILocation(line: 481, column: 22, scope: !1222)
!1250 = !DILocation(line: 481, column: 32, scope: !1222, atomGroup: 26, atomRank: 1)
!1251 = !DILocation(line: 482, column: 9, scope: !1222, atomGroup: 27, atomRank: 1)
!1252 = !DILocation(line: 484, column: 22, scope: !1222)
!1253 = !DILocation(line: 484, column: 32, scope: !1222, atomGroup: 28, atomRank: 1)
!1254 = !DILocation(line: 485, column: 9, scope: !1222, atomGroup: 29, atomRank: 1)
!1255 = !DILocation(line: 487, column: 22, scope: !1222)
!1256 = !DILocation(line: 487, column: 32, scope: !1222, atomGroup: 30, atomRank: 1)
!1257 = !DILocation(line: 488, column: 9, scope: !1222, atomGroup: 31, atomRank: 1)
!1258 = !DILocation(line: 490, column: 9, scope: !1259)
!1259 = distinct !DILexicalBlock(scope: !1175, file: !83, line: 490, column: 9)
!1260 = !DILocation(line: 490, column: 22, scope: !1259)
!1261 = !DILocation(line: 490, column: 31, scope: !1259, atomGroup: 32, atomRank: 2)
!1262 = !DILocation(line: 490, column: 31, scope: !1259, atomGroup: 32, atomRank: 1)
!1263 = !DILocation(line: 491, column: 46, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1259, file: !83, line: 490, column: 37)
!1265 = !DILocation(line: 491, column: 66, scope: !1264)
!1266 = !DILocation(line: 491, column: 33, scope: !1264)
!1267 = !DILocation(line: 491, column: 73, scope: !1264, atomGroup: 33, atomRank: 2)
!1268 = !DILocation(line: 492, column: 5, scope: !1264)
!1269 = !DILocation(line: 0, scope: !1259)
!1270 = !DILocation(line: 495, column: 28, scope: !1175)
!1271 = !DILocation(line: 495, column: 41, scope: !1175)
!1272 = !DILocation(line: 495, column: 73, scope: !1175)
!1273 = !DILocation(line: 495, column: 5, scope: !1175)
!1274 = !DILocation(line: 496, column: 29, scope: !1175)
!1275 = !DILocation(line: 496, column: 42, scope: !1175)
!1276 = !DILocation(line: 496, column: 42, scope: !1175, atomGroup: 35, atomRank: 2)
!1277 = !DILocation(line: 496, column: 18, scope: !1175)
!1278 = !DILocation(line: 496, column: 27, scope: !1175, atomGroup: 35, atomRank: 1)
!1279 = !DILocation(line: 497, column: 1, scope: !1175)
!1280 = !DILocation(line: 497, column: 1, scope: !1175, atomGroup: 36, atomRank: 1)
!1281 = !DISubprogram(name: "Snd_PlaySe", scope: !68, file: !68, line: 130, type: !1282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1282 = !DISubroutineType(types: !1283)
!1283 = !{!11, !63, !11}
!1284 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !68, file: !68, line: 127, type: !1285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1285 = !DISubroutineType(types: !1286)
!1286 = !{null, !531, !11, !11}
!1287 = distinct !DISubprogram(name: "DiscFusion_Input", scope: !83, file: !83, line: 507, type: !1288, scopeLine: 507, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1290, keyInstructions: true)
!1288 = !DISubroutineType(types: !1289)
!1289 = !{null, !538}
!1290 = !{!1291, !1292, !1293, !1294, !1295}
!1291 = !DILocalVariable(name: "result", arg: 1, scope: !1287, file: !83, line: 507, type: !538)
!1292 = !DILocalVariable(name: "up", scope: !1287, file: !83, line: 508, type: !11)
!1293 = !DILocalVariable(name: "down", scope: !1287, file: !83, line: 509, type: !11)
!1294 = !DILocalVariable(name: "ok", scope: !1287, file: !83, line: 510, type: !11)
!1295 = !DILocalVariable(name: "cancel", scope: !1287, file: !83, line: 511, type: !11)
!1296 = distinct !DIAssignID()
!1297 = !DILocalVariable(name: "ref", scope: !1298, file: !83, line: 576, type: !615)
!1298 = distinct !DISubprogram(name: "DiscFusion_PlateGoto", scope: !83, file: !83, line: 575, type: !1299, scopeLine: 575, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1301, keyInstructions: true)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{null, !11, !11, !728}
!1301 = !{!1302, !1303, !1304, !1297, !1305, !1306}
!1302 = !DILocalVariable(name: "movie", arg: 1, scope: !1298, file: !83, line: 575, type: !11)
!1303 = !DILocalVariable(name: "level", arg: 2, scope: !1298, file: !83, line: 575, type: !11)
!1304 = !DILocalVariable(name: "label", arg: 3, scope: !1298, file: !83, line: 575, type: !728)
!1305 = !DILocalVariable(name: "name", scope: !1298, file: !83, line: 577, type: !630)
!1306 = !DILocalVariable(name: "flash", scope: !1298, file: !83, line: 578, type: !634)
!1307 = !DILocation(line: 0, scope: !1298, inlinedAt: !1308)
!1308 = distinct !DILocation(line: 541, column: 13, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !1310, file: !83, line: 536, column: 26)
!1310 = distinct !DILexicalBlock(scope: !1311, file: !83, line: 536, column: 20)
!1311 = distinct !DILexicalBlock(scope: !1312, file: !83, line: 527, column: 13)
!1312 = distinct !DILexicalBlock(scope: !1287, file: !83, line: 525, column: 33)
!1313 = distinct !DIAssignID()
!1314 = distinct !DIAssignID()
!1315 = !DILocation(line: 0, scope: !1298, inlinedAt: !1316)
!1316 = distinct !DILocation(line: 537, column: 13, scope: !1309)
!1317 = distinct !DIAssignID()
!1318 = distinct !DIAssignID()
!1319 = !DILocation(line: 0, scope: !1298, inlinedAt: !1320)
!1320 = distinct !DILocation(line: 532, column: 13, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1311, file: !83, line: 527, column: 17)
!1322 = distinct !DIAssignID()
!1323 = distinct !DIAssignID()
!1324 = !DILocation(line: 0, scope: !1298, inlinedAt: !1325)
!1325 = distinct !DILocation(line: 528, column: 13, scope: !1321)
!1326 = distinct !DIAssignID()
!1327 = distinct !DIAssignID()
!1328 = !DILocation(line: 0, scope: !1298, inlinedAt: !1329)
!1329 = distinct !DILocation(line: 522, column: 9, scope: !1330)
!1330 = distinct !DILexicalBlock(scope: !1331, file: !83, line: 516, column: 36)
!1331 = distinct !DILexicalBlock(scope: !1287, file: !83, line: 516, column: 9)
!1332 = distinct !DIAssignID()
!1333 = !DILocation(line: 0, scope: !1287)
!1334 = !DILocation(line: 508, column: 22, scope: !1287)
!1335 = !DILocation(line: 508, column: 33, scope: !1287, atomGroup: 1, atomRank: 2)
!1336 = !DILocation(line: 509, column: 35, scope: !1287, atomGroup: 2, atomRank: 2)
!1337 = !DILocation(line: 510, column: 22, scope: !1287)
!1338 = !DILocation(line: 510, column: 34, scope: !1287, atomGroup: 3, atomRank: 2)
!1339 = !DILocation(line: 511, column: 38, scope: !1287, atomGroup: 4, atomRank: 2)
!1340 = !DILocation(line: 513, column: 11, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1287, file: !83, line: 513, column: 9)
!1342 = !DILocation(line: 513, column: 33, scope: !1341)
!1343 = !DILocation(line: 513, column: 39, scope: !1341)
!1344 = !DILocation(line: 513, column: 39, scope: !1341, atomGroup: 5, atomRank: 2)
!1345 = !DILocation(line: 513, column: 9, scope: !1341, atomGroup: 5, atomRank: 1)
!1346 = !DILocation(line: 516, column: 24, scope: !1331)
!1347 = !DILocation(line: 516, column: 30, scope: !1331)
!1348 = !DILocation(line: 516, column: 30, scope: !1331, atomGroup: 7, atomRank: 2)
!1349 = !DILocation(line: 516, column: 9, scope: !1331, atomGroup: 7, atomRank: 1)
!1350 = !DILocation(line: 517, column: 26, scope: !1351)
!1351 = distinct !DILexicalBlock(scope: !1330, file: !83, line: 517, column: 13)
!1352 = !DILocation(line: 517, column: 13, scope: !1351)
!1353 = !DILocation(line: 517, column: 13, scope: !1351, atomGroup: 8, atomRank: 2)
!1354 = !DILocation(line: 517, column: 34, scope: !1351, atomGroup: 8, atomRank: 1)
!1355 = !DILocation(line: 517, column: 37, scope: !1351)
!1356 = !DILocation(line: 517, column: 37, scope: !1351, atomGroup: 9, atomRank: 2)
!1357 = !DILocation(line: 517, column: 34, scope: !1351, atomGroup: 9, atomRank: 1)
!1358 = !DILocation(line: 0, scope: !1351)
!1359 = !DILocation(line: 576, column: 5, scope: !1298, inlinedAt: !1329)
!1360 = !DILocation(line: 577, column: 5, scope: !1298, inlinedAt: !1329)
!1361 = !DILocation(line: 578, column: 38, scope: !1298, inlinedAt: !1329)
!1362 = !DILocation(line: 578, column: 51, scope: !1298, inlinedAt: !1329)
!1363 = !DILocation(line: 580, column: 53, scope: !1298, inlinedAt: !1329)
!1364 = !DILocation(line: 580, column: 40, scope: !1298, inlinedAt: !1329)
!1365 = !DILocation(line: 580, column: 5, scope: !1298, inlinedAt: !1329)
!1366 = !DILocation(line: 581, column: 21, scope: !1298, inlinedAt: !1329)
!1367 = !DILocation(line: 581, column: 5, scope: !1298, inlinedAt: !1329)
!1368 = !DILocation(line: 582, column: 5, scope: !1298, inlinedAt: !1329)
!1369 = !DILocation(line: 583, column: 1, scope: !1298, inlinedAt: !1329)
!1370 = !DILocation(line: 523, column: 9, scope: !1330)
!1371 = !DILocation(line: 523, column: 22, scope: !1330)
!1372 = !DILocation(line: 523, column: 28, scope: !1330)
!1373 = !DILocation(line: 523, column: 28, scope: !1330, atomGroup: 12, atomRank: 2)
!1374 = !DILocation(line: 523, column: 28, scope: !1330, atomGroup: 12, atomRank: 1)
!1375 = !DILocation(line: 525, column: 13, scope: !1287)
!1376 = !DILocation(line: 524, column: 5, scope: !1330)
!1377 = !DILocation(line: 525, column: 26, scope: !1287)
!1378 = !DILocation(line: 525, column: 26, scope: !1287, atomGroup: 13, atomRank: 2)
!1379 = !DILocation(line: 525, column: 5, scope: !1287, atomGroup: 13, atomRank: 1)
!1380 = !DILocation(line: 527, column: 13, scope: !1311, atomGroup: 14, atomRank: 2)
!1381 = !DILocation(line: 527, column: 13, scope: !1311, atomGroup: 14, atomRank: 1)
!1382 = !DILocation(line: 576, column: 5, scope: !1298, inlinedAt: !1325)
!1383 = !DILocation(line: 577, column: 5, scope: !1298, inlinedAt: !1325)
!1384 = !DILocation(line: 578, column: 51, scope: !1298, inlinedAt: !1325)
!1385 = !DILocation(line: 580, column: 53, scope: !1298, inlinedAt: !1325)
!1386 = !DILocation(line: 580, column: 40, scope: !1298, inlinedAt: !1325)
!1387 = !DILocation(line: 580, column: 5, scope: !1298, inlinedAt: !1325)
!1388 = !DILocation(line: 581, column: 21, scope: !1298, inlinedAt: !1325)
!1389 = !DILocation(line: 581, column: 5, scope: !1298, inlinedAt: !1325)
!1390 = !DILocation(line: 582, column: 5, scope: !1298, inlinedAt: !1325)
!1391 = !DILocation(line: 583, column: 1, scope: !1298, inlinedAt: !1325)
!1392 = !DILocation(line: 529, column: 19, scope: !1393)
!1393 = distinct !DILexicalBlock(scope: !1321, file: !83, line: 529, column: 17)
!1394 = !DILocation(line: 529, column: 32, scope: !1393)
!1395 = !DILocation(line: 529, column: 52, scope: !1393)
!1396 = !DILocation(line: 529, column: 17, scope: !1393)
!1397 = !DILocation(line: 529, column: 17, scope: !1393, atomGroup: 15, atomRank: 2)
!1398 = !DILocation(line: 529, column: 17, scope: !1393, atomGroup: 15, atomRank: 1)
!1399 = !DILocation(line: 529, column: 59, scope: !1393, atomGroup: 16, atomRank: 2)
!1400 = !DILocation(line: 529, column: 59, scope: !1393, atomGroup: 16, atomRank: 1)
!1401 = !DILocation(line: 530, column: 17, scope: !1402)
!1402 = distinct !DILexicalBlock(scope: !1393, file: !83, line: 529, column: 64)
!1403 = !DILocation(line: 530, column: 30, scope: !1402)
!1404 = !DILocation(line: 530, column: 50, scope: !1402)
!1405 = !DILocation(line: 530, column: 57, scope: !1402, atomGroup: 17, atomRank: 1)
!1406 = !DILocation(line: 531, column: 13, scope: !1402)
!1407 = !DILocation(line: 576, column: 5, scope: !1298, inlinedAt: !1320)
!1408 = !DILocation(line: 577, column: 5, scope: !1298, inlinedAt: !1320)
!1409 = !DILocation(line: 578, column: 38, scope: !1298, inlinedAt: !1320)
!1410 = !DILocation(line: 578, column: 51, scope: !1298, inlinedAt: !1320)
!1411 = !DILocation(line: 580, column: 53, scope: !1298, inlinedAt: !1320)
!1412 = !DILocation(line: 580, column: 40, scope: !1298, inlinedAt: !1320)
!1413 = !DILocation(line: 580, column: 5, scope: !1298, inlinedAt: !1320)
!1414 = !DILocation(line: 581, column: 21, scope: !1298, inlinedAt: !1320)
!1415 = !DILocation(line: 581, column: 5, scope: !1298, inlinedAt: !1320)
!1416 = !DILocation(line: 582, column: 5, scope: !1298, inlinedAt: !1320)
!1417 = !DILocation(line: 583, column: 1, scope: !1298, inlinedAt: !1320)
!1418 = !DILocation(line: 533, column: 13, scope: !1321)
!1419 = !DILocation(line: 534, column: 13, scope: !1321)
!1420 = !DILocation(line: 534, column: 26, scope: !1321)
!1421 = !DILocation(line: 534, column: 31, scope: !1321, atomGroup: 18, atomRank: 1)
!1422 = !DILocation(line: 535, column: 37, scope: !1321)
!1423 = !DILocation(line: 535, column: 50, scope: !1321)
!1424 = !DILocation(line: 535, column: 70, scope: !1321)
!1425 = !DILocation(line: 535, column: 77, scope: !1321, atomGroup: 19, atomRank: 2)
!1426 = !DILocation(line: 535, column: 26, scope: !1321)
!1427 = !DILocation(line: 535, column: 35, scope: !1321, atomGroup: 19, atomRank: 1)
!1428 = !DILocation(line: 536, column: 9, scope: !1321)
!1429 = !DILocation(line: 536, column: 20, scope: !1310, atomGroup: 20, atomRank: 2)
!1430 = !DILocation(line: 536, column: 20, scope: !1310, atomGroup: 20, atomRank: 1)
!1431 = !DILocation(line: 576, column: 5, scope: !1298, inlinedAt: !1316)
!1432 = !DILocation(line: 577, column: 5, scope: !1298, inlinedAt: !1316)
!1433 = !DILocation(line: 578, column: 51, scope: !1298, inlinedAt: !1316)
!1434 = !DILocation(line: 580, column: 53, scope: !1298, inlinedAt: !1316)
!1435 = !DILocation(line: 580, column: 40, scope: !1298, inlinedAt: !1316)
!1436 = !DILocation(line: 580, column: 5, scope: !1298, inlinedAt: !1316)
!1437 = !DILocation(line: 581, column: 21, scope: !1298, inlinedAt: !1316)
!1438 = !DILocation(line: 581, column: 5, scope: !1298, inlinedAt: !1316)
!1439 = !DILocation(line: 582, column: 5, scope: !1298, inlinedAt: !1316)
!1440 = !DILocation(line: 583, column: 1, scope: !1298, inlinedAt: !1316)
!1441 = !DILocation(line: 538, column: 19, scope: !1442)
!1442 = distinct !DILexicalBlock(scope: !1309, file: !83, line: 538, column: 17)
!1443 = !DILocation(line: 538, column: 32, scope: !1442)
!1444 = !DILocation(line: 538, column: 52, scope: !1442)
!1445 = !DILocation(line: 538, column: 17, scope: !1442)
!1446 = !DILocation(line: 538, column: 17, scope: !1442, atomGroup: 21, atomRank: 2)
!1447 = !DILocation(line: 538, column: 17, scope: !1442, atomGroup: 21, atomRank: 1)
!1448 = !DILocation(line: 538, column: 59, scope: !1442, atomGroup: 22, atomRank: 2)
!1449 = !DILocation(line: 538, column: 59, scope: !1442, atomGroup: 22, atomRank: 1)
!1450 = !DILocation(line: 539, column: 17, scope: !1451)
!1451 = distinct !DILexicalBlock(scope: !1442, file: !83, line: 538, column: 65)
!1452 = !DILocation(line: 539, column: 30, scope: !1451)
!1453 = !DILocation(line: 539, column: 50, scope: !1451)
!1454 = !DILocation(line: 539, column: 57, scope: !1451, atomGroup: 23, atomRank: 1)
!1455 = !DILocation(line: 540, column: 13, scope: !1451)
!1456 = !DILocation(line: 576, column: 5, scope: !1298, inlinedAt: !1308)
!1457 = !DILocation(line: 577, column: 5, scope: !1298, inlinedAt: !1308)
!1458 = !DILocation(line: 578, column: 38, scope: !1298, inlinedAt: !1308)
!1459 = !DILocation(line: 578, column: 51, scope: !1298, inlinedAt: !1308)
!1460 = !DILocation(line: 580, column: 53, scope: !1298, inlinedAt: !1308)
!1461 = !DILocation(line: 580, column: 40, scope: !1298, inlinedAt: !1308)
!1462 = !DILocation(line: 580, column: 5, scope: !1298, inlinedAt: !1308)
!1463 = !DILocation(line: 581, column: 21, scope: !1298, inlinedAt: !1308)
!1464 = !DILocation(line: 581, column: 5, scope: !1298, inlinedAt: !1308)
!1465 = !DILocation(line: 582, column: 5, scope: !1298, inlinedAt: !1308)
!1466 = !DILocation(line: 583, column: 1, scope: !1298, inlinedAt: !1308)
!1467 = !DILocation(line: 542, column: 13, scope: !1309)
!1468 = !DILocation(line: 543, column: 13, scope: !1309)
!1469 = !DILocation(line: 543, column: 26, scope: !1309)
!1470 = !DILocation(line: 543, column: 31, scope: !1309, atomGroup: 24, atomRank: 1)
!1471 = !DILocation(line: 544, column: 37, scope: !1309)
!1472 = !DILocation(line: 544, column: 50, scope: !1309)
!1473 = !DILocation(line: 544, column: 70, scope: !1309)
!1474 = !DILocation(line: 544, column: 77, scope: !1309, atomGroup: 25, atomRank: 2)
!1475 = !DILocation(line: 544, column: 26, scope: !1309)
!1476 = !DILocation(line: 544, column: 35, scope: !1309, atomGroup: 25, atomRank: 1)
!1477 = !DILocation(line: 545, column: 9, scope: !1309)
!1478 = !DILocation(line: 545, column: 20, scope: !1479, atomGroup: 26, atomRank: 2)
!1479 = distinct !DILexicalBlock(scope: !1310, file: !83, line: 545, column: 20)
!1480 = !DILocation(line: 545, column: 20, scope: !1479, atomGroup: 26, atomRank: 1)
!1481 = !DILocation(line: 546, column: 30, scope: !1482)
!1482 = distinct !DILexicalBlock(scope: !1483, file: !83, line: 546, column: 17)
!1483 = distinct !DILexicalBlock(scope: !1479, file: !83, line: 545, column: 24)
!1484 = !DILocation(line: 546, column: 48, scope: !1482)
!1485 = !DILocation(line: 546, column: 35, scope: !1482)
!1486 = !DILocation(line: 546, column: 17, scope: !1482)
!1487 = !DILocation(line: 546, column: 17, scope: !1482, atomGroup: 27, atomRank: 2)
!1488 = !DILocation(line: 546, column: 17, scope: !1482, atomGroup: 27, atomRank: 1)
!1489 = !DILocation(line: 547, column: 30, scope: !1490)
!1490 = distinct !DILexicalBlock(scope: !1482, file: !83, line: 546, column: 60)
!1491 = !DILocation(line: 547, column: 36, scope: !1490)
!1492 = !DILocation(line: 547, column: 36, scope: !1490, atomGroup: 28, atomRank: 2)
!1493 = !DILocation(line: 547, column: 36, scope: !1490, atomGroup: 28, atomRank: 1)
!1494 = !DILocation(line: 548, column: 17, scope: !1490)
!1495 = !DILocation(line: 548, column: 30, scope: !1490)
!1496 = !DILocation(line: 548, column: 36, scope: !1490)
!1497 = !DILocation(line: 548, column: 36, scope: !1490, atomGroup: 29, atomRank: 2)
!1498 = !DILocation(line: 548, column: 36, scope: !1490, atomGroup: 29, atomRank: 1)
!1499 = !DILocation(line: 549, column: 17, scope: !1490)
!1500 = !DILocation(line: 549, column: 30, scope: !1490)
!1501 = !DILocation(line: 549, column: 36, scope: !1490, atomGroup: 30, atomRank: 1)
!1502 = !DILocation(line: 550, column: 13, scope: !1490)
!1503 = !DILocation(line: 551, column: 30, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1482, file: !83, line: 550, column: 20)
!1505 = !DILocation(line: 551, column: 37, scope: !1504, atomGroup: 31, atomRank: 1)
!1506 = !DILocation(line: 552, column: 17, scope: !1504)
!1507 = !DILocation(line: 552, column: 30, scope: !1504)
!1508 = !DILocation(line: 552, column: 38, scope: !1504, atomGroup: 32, atomRank: 1)
!1509 = !DILocation(line: 553, column: 17, scope: !1504)
!1510 = !DILocation(line: 555, column: 13, scope: !1483)
!1511 = !DILocation(line: 556, column: 13, scope: !1483)
!1512 = !DILocation(line: 556, column: 26, scope: !1483)
!1513 = !DILocation(line: 556, column: 31, scope: !1483, atomGroup: 33, atomRank: 1)
!1514 = !DILocation(line: 557, column: 9, scope: !1483)
!1515 = !DILocation(line: 557, column: 20, scope: !1516, atomGroup: 34, atomRank: 2)
!1516 = distinct !DILexicalBlock(scope: !1479, file: !83, line: 557, column: 20)
!1517 = !DILocation(line: 557, column: 20, scope: !1516, atomGroup: 34, atomRank: 1)
!1518 = !DILocation(line: 558, column: 13, scope: !1519)
!1519 = distinct !DILexicalBlock(scope: !1516, file: !83, line: 557, column: 28)
!1520 = !DILocation(line: 559, column: 21, scope: !1519, atomGroup: 35, atomRank: 1)
!1521 = !DILocation(line: 560, column: 30, scope: !1519)
!1522 = !DILocation(line: 560, column: 43, scope: !1519)
!1523 = !DILocation(line: 560, column: 29, scope: !1519)
!1524 = !DILocation(line: 560, column: 13, scope: !1519)
!1525 = !DILocation(line: 561, column: 13, scope: !1519)
!1526 = !DILocation(line: 562, column: 13, scope: !1519)
!1527 = !DILocation(line: 562, column: 26, scope: !1519)
!1528 = !DILocation(line: 562, column: 31, scope: !1519, atomGroup: 36, atomRank: 1)
!1529 = !DILocation(line: 563, column: 9, scope: !1519)
!1530 = !DILocation(line: 564, column: 26, scope: !1531)
!1531 = distinct !DILexicalBlock(scope: !1516, file: !83, line: 563, column: 16)
!1532 = !DILocation(line: 564, column: 30, scope: !1531)
!1533 = !DILocation(line: 564, column: 30, scope: !1531, atomGroup: 37, atomRank: 2)
!1534 = !DILocation(line: 564, column: 30, scope: !1531, atomGroup: 37, atomRank: 1)
!1535 = !DILocation(line: 565, column: 17, scope: !1536)
!1536 = distinct !DILexicalBlock(scope: !1531, file: !83, line: 565, column: 17)
!1537 = !DILocation(line: 565, column: 30, scope: !1536)
!1538 = !DILocation(line: 565, column: 35, scope: !1536, atomGroup: 38, atomRank: 2)
!1539 = !DILocation(line: 565, column: 35, scope: !1536, atomGroup: 38, atomRank: 1)
!1540 = !DILocation(line: 566, column: 30, scope: !1541)
!1541 = distinct !DILexicalBlock(scope: !1536, file: !83, line: 565, column: 45)
!1542 = !DILocation(line: 566, column: 39, scope: !1541, atomGroup: 39, atomRank: 1)
!1543 = !DILocation(line: 567, column: 17, scope: !1541)
!1544 = !DILocation(line: 567, column: 30, scope: !1541)
!1545 = !DILocation(line: 567, column: 35, scope: !1541, atomGroup: 40, atomRank: 1)
!1546 = !DILocation(line: 568, column: 13, scope: !1541)
!1547 = !DILocation(line: 572, column: 1, scope: !1287, atomGroup: 42, atomRank: 1)
!1548 = distinct !DIAssignID()
!1549 = !DILocation(line: 0, scope: !1298)
!1550 = distinct !DIAssignID()
!1551 = !DILocation(line: 576, column: 5, scope: !1298)
!1552 = !DILocation(line: 577, column: 5, scope: !1298)
!1553 = !DILocation(line: 578, column: 38, scope: !1298)
!1554 = !DILocation(line: 578, column: 51, scope: !1298)
!1555 = !DILocation(line: 578, column: 38, scope: !1298, atomGroup: 1, atomRank: 2)
!1556 = !DILocation(line: 580, column: 53, scope: !1298)
!1557 = !DILocation(line: 580, column: 40, scope: !1298)
!1558 = !DILocation(line: 580, column: 5, scope: !1298)
!1559 = !DILocation(line: 581, column: 21, scope: !1298)
!1560 = !DILocation(line: 581, column: 5, scope: !1298)
!1561 = !DILocation(line: 582, column: 5, scope: !1298)
!1562 = !DILocation(line: 583, column: 1, scope: !1298)
!1563 = !DILocation(line: 583, column: 1, scope: !1298, atomGroup: 2, atomRank: 1)
!1564 = !DISubprogram(name: "Voice_StopWithLip", scope: !7, file: !7, line: 43, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1565 = !DISubprogram(name: "ColorFade_StartOut", scope: !68, file: !68, line: 140, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1566 = !DISubroutineType(types: !1567)
!1567 = !{null, !11, !11, !11, !11}
!1568 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !68, file: !68, line: 106, type: !1569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1569 = !DISubroutineType(types: !1570)
!1570 = !{null, !545, !729, !728}
!1571 = distinct !DISubprogram(name: "DiscFusion_Run", scope: !83, file: !83, line: 589, type: !805, scopeLine: 589, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1572, keyInstructions: true)
!1572 = !{!1573, !1574, !1575, !1612}
!1573 = !DILocalVariable(name: "section", arg: 1, scope: !1571, file: !83, line: 589, type: !11)
!1574 = !DILocalVariable(name: "result", scope: !1571, file: !83, line: 590, type: !11)
!1575 = !DILocalVariable(name: "v", scope: !1576, file: !83, line: 605, type: !1578)
!1576 = distinct !DILexicalBlock(scope: !1577, file: !83, line: 604, column: 9)
!1577 = distinct !DILexicalBlock(scope: !1571, file: !83, line: 594, column: 15)
!1578 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mission100View", file: !1579, line: 8, baseType: !1580)
!1579 = !DIFile(filename: "port/include/mission100_view.h", directory: "/tmp/bt3")
!1580 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1579, line: 3, size: 24928, elements: !1581)
!1581 = !{!1582, !1583, !1584, !1585, !1586, !1587, !1588, !1589, !1590, !1592, !1593, !1594, !1595, !1596, !1597, !1599, !1603, !1607, !1611}
!1582 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1580, file: !1579, line: 4, baseType: !13, size: 32)
!1583 = !DIDerivedType(tag: DW_TAG_member, name: "speaker", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 32)
!1584 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 64)
!1585 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 96)
!1586 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 128)
!1587 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 160)
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 192)
!1589 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 224)
!1590 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !1580, file: !1579, line: 5, baseType: !1591, size: 160, offset: 256)
!1591 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 160, elements: !44)
!1592 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1580, file: !1579, line: 5, baseType: !1591, size: 160, offset: 416)
!1593 = !DIDerivedType(tag: DW_TAG_member, name: "opponents", scope: !1580, file: !1579, line: 5, baseType: !1591, size: 160, offset: 576)
!1594 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !1580, file: !1579, line: 5, baseType: !1591, size: 160, offset: 736)
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1580, file: !1579, line: 5, baseType: !13, size: 32, offset: 896)
!1596 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !1580, file: !1579, line: 6, baseType: !13, size: 32, offset: 928)
!1597 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1580, file: !1579, line: 6, baseType: !1598, size: 96, offset: 960)
!1598 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 96, elements: !17)
!1599 = !DIDerivedType(tag: DW_TAG_member, name: "help", scope: !1580, file: !1579, line: 7, baseType: !1600, size: 14400, offset: 1056)
!1600 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 14400, elements: !1601)
!1601 = !{!1602}
!1602 = !DISubrange(count: 1800)
!1603 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !1580, file: !1579, line: 7, baseType: !1604, size: 6400, offset: 15456)
!1604 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 6400, elements: !1605)
!1605 = !{!45, !1606}
!1606 = !DISubrange(count: 160)
!1607 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !1580, file: !1579, line: 7, baseType: !1608, size: 1536, offset: 21856)
!1608 = !DICompositeType(tag: DW_TAG_array_type, baseType: !85, size: 1536, elements: !1609)
!1609 = !{!1610}
!1610 = !DISubrange(count: 192)
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1580, file: !1579, line: 7, baseType: !1608, size: 1536, offset: 23392)
!1612 = !DILocalVariable(name: "i", scope: !1576, file: !83, line: 607, type: !13)
!1613 = distinct !DIAssignID()
!1614 = !DILocation(line: 0, scope: !1571)
!1615 = distinct !DIAssignID()
!1616 = !DILocation(line: 0, scope: !1576)
!1617 = !DILocation(line: 590, column: 5, scope: !1571)
!1618 = !DILocation(line: 590, column: 9, scope: !1571, atomGroup: 1, atomRank: 1)
!1619 = distinct !DIAssignID()
!1620 = !DILocation(line: 592, column: 5, scope: !1571)
!1621 = !DILocation(line: 593, column: 5, scope: !1571)
!1622 = !DILocation(line: 594, column: 5, scope: !1571)
!1623 = !DILocation(line: 595, column: 9, scope: !1577)
!1624 = !DILocation(line: 596, column: 9, scope: !1577)
!1625 = !DILocation(line: 597, column: 9, scope: !1577)
!1626 = !DILocation(line: 598, column: 9, scope: !1577)
!1627 = !DILocation(line: 599, column: 9, scope: !1577)
!1628 = !DILocation(line: 600, column: 9, scope: !1577)
!1629 = !DILocation(line: 601, column: 9, scope: !1577)
!1630 = !DILocation(line: 602, column: 9, scope: !1577)
!1631 = !DILocation(line: 605, column: 13, scope: !1576)
!1632 = !DILocation(line: 605, column: 28, scope: !1576, atomGroup: 2, atomRank: 1)
!1633 = distinct !DIAssignID()
!1634 = !DILocation(line: 606, column: 21, scope: !1576, atomGroup: 3, atomRank: 1)
!1635 = distinct !DIAssignID()
!1636 = !DILocation(line: 606, column: 33, scope: !1576)
!1637 = !DILocation(line: 606, column: 46, scope: !1576)
!1638 = !DILocation(line: 606, column: 32, scope: !1576)
!1639 = !DILocation(line: 606, column: 32, scope: !1576, atomGroup: 4, atomRank: 2)
!1640 = !DILocation(line: 606, column: 31, scope: !1576, atomGroup: 4, atomRank: 1)
!1641 = distinct !DIAssignID()
!1642 = !DILocation(line: 606, column: 61, scope: !1576, atomGroup: 5, atomRank: 1)
!1643 = distinct !DIAssignID()
!1644 = !DILocation(line: 606, column: 83, scope: !1576)
!1645 = !DILocation(line: 606, column: 70, scope: !1576, atomGroup: 6, atomRank: 2)
!1646 = !DILocation(line: 606, column: 69, scope: !1576, atomGroup: 6, atomRank: 1)
!1647 = distinct !DIAssignID()
!1648 = !DILocation(line: 607, column: 91, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1576, file: !83, line: 607, column: 13)
!1650 = !DILocation(line: 607, column: 78, scope: !1649)
!1651 = !DILocalVariable(name: "out", arg: 1, scope: !1652, file: !1653, line: 3, type: !728)
!1652 = distinct !DISubprogram(name: "mission100_line", scope: !1653, file: !1653, line: 3, type: !1654, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1656, keyInstructions: true)
!1653 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!1654 = !DISubroutineType(types: !1655)
!1655 = !{null, !728, !13, !531, !13}
!1656 = !{!1651, !1657, !1658, !1659, !1660, !1661}
!1657 = !DILocalVariable(name: "capacity", arg: 2, scope: !1652, file: !1653, line: 3, type: !13)
!1658 = !DILocalVariable(name: "table", arg: 3, scope: !1652, file: !1653, line: 3, type: !531)
!1659 = !DILocalVariable(name: "line", arg: 4, scope: !1652, file: !1653, line: 3, type: !13)
!1660 = !DILocalVariable(name: "entries", scope: !1652, file: !1653, line: 4, type: !76)
!1661 = !DILocalVariable(name: "source", scope: !1652, file: !1653, line: 6, type: !77)
!1662 = !DILocation(line: 0, scope: !1652, inlinedAt: !1663)
!1663 = distinct !DILocation(line: 607, column: 33, scope: !1649)
!1664 = !DILocation(line: 5, column: 9, scope: !1665, inlinedAt: !1663, atomGroup: 2, atomRank: 2)
!1665 = distinct !DILexicalBlock(scope: !1652, file: !1653, line: 5, column: 8)
!1666 = !DILocation(line: 5, column: 14, scope: !1665, inlinedAt: !1663, atomGroup: 2, atomRank: 1)
!1667 = !DILocation(line: 607, column: 110, scope: !1649)
!1668 = !DILocation(line: 607, column: 97, scope: !1649)
!1669 = !DILocation(line: 5, column: 39, scope: !1665, inlinedAt: !1663)
!1670 = !DILocation(line: 5, column: 44, scope: !1665, inlinedAt: !1663)
!1671 = !DILocation(line: 5, column: 54, scope: !1665, inlinedAt: !1663)
!1672 = !DILocation(line: 5, column: 42, scope: !1665, inlinedAt: !1663, atomGroup: 4, atomRank: 2)
!1673 = !DILocation(line: 5, column: 22, scope: !1665, inlinedAt: !1663, atomGroup: 4, atomRank: 1)
!1674 = !DILocation(line: 6, column: 56, scope: !1652, inlinedAt: !1663)
!1675 = !DILocation(line: 6, column: 89, scope: !1652, inlinedAt: !1663)
!1676 = !DILocation(line: 6, column: 52, scope: !1652, inlinedAt: !1663)
!1677 = !DILocation(line: 6, column: 52, scope: !1652, inlinedAt: !1663, atomGroup: 6, atomRank: 2)
!1678 = !DILocation(line: 7, column: 8, scope: !1679, inlinedAt: !1663)
!1679 = distinct !DILexicalBlock(scope: !1652, file: !1653, line: 7, column: 8)
!1680 = !DILocation(line: 7, column: 15, scope: !1679, inlinedAt: !1663, atomGroup: 7, atomRank: 2)
!1681 = !DILocation(line: 7, column: 15, scope: !1679, inlinedAt: !1663, atomGroup: 7, atomRank: 1)
!1682 = !DILocation(line: 7, column: 24, scope: !1679, inlinedAt: !1663)
!1683 = !DILocation(line: 5, column: 9, scope: !1665, inlinedAt: !1663, atomGroup: 141, atomRank: 2)
!1684 = !DILocation(line: 5, column: 14, scope: !1665, inlinedAt: !1663, atomGroup: 141, atomRank: 1)
!1685 = !DILocation(line: 5, column: 42, scope: !1665, inlinedAt: !1663, atomGroup: 142, atomRank: 2)
!1686 = !DILocation(line: 5, column: 22, scope: !1665, inlinedAt: !1663, atomGroup: 142, atomRank: 1)
!1687 = !DILocation(line: 6, column: 52, scope: !1652, inlinedAt: !1663, atomGroup: 143, atomRank: 2)
!1688 = !DILocation(line: 7, column: 15, scope: !1679, inlinedAt: !1663, atomGroup: 144, atomRank: 2)
!1689 = !DILocation(line: 7, column: 15, scope: !1679, inlinedAt: !1663, atomGroup: 144, atomRank: 1)
!1690 = !DILocation(line: 608, column: 16, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1576, file: !83, line: 608, column: 16)
!1692 = !DILocation(line: 608, column: 32, scope: !1691, atomGroup: 12, atomRank: 2)
!1693 = !DILocation(line: 608, column: 32, scope: !1691, atomGroup: 12, atomRank: 1)
!1694 = !DILocation(line: 609, column: 28, scope: !1691)
!1695 = !DILocation(line: 609, column: 41, scope: !1691)
!1696 = !DILocation(line: 609, column: 27, scope: !1691, atomGroup: 13, atomRank: 2)
!1697 = !DILocation(line: 609, column: 25, scope: !1691, atomGroup: 13, atomRank: 1)
!1698 = distinct !DIAssignID()
!1699 = !DILocation(line: 609, column: 17, scope: !1691)
!1700 = !DILocation(line: 610, column: 13, scope: !1576)
!1701 = !DILocation(line: 611, column: 9, scope: !1577)
!1702 = !DILocation(line: 613, column: 9, scope: !1577)
!1703 = !DILocation(line: 614, column: 9, scope: !1577)
!1704 = !DILocation(line: 615, column: 9, scope: !1577)
!1705 = !DILocation(line: 616, column: 9, scope: !1577)
!1706 = !DILocation(line: 617, column: 13, scope: !1707)
!1707 = distinct !DILexicalBlock(scope: !1577, file: !83, line: 617, column: 13)
!1708 = !DILocation(line: 617, column: 13, scope: !1707, atomGroup: 14, atomRank: 2)
!1709 = !DILocation(line: 617, column: 13, scope: !1707, atomGroup: 14, atomRank: 1)
!1710 = !DILocation(line: 618, column: 19, scope: !1711)
!1711 = distinct !DILexicalBlock(scope: !1712, file: !83, line: 618, column: 17)
!1712 = distinct !DILexicalBlock(scope: !1707, file: !83, line: 617, column: 35)
!1713 = !DILocation(line: 618, column: 32, scope: !1711)
!1714 = !DILocation(line: 618, column: 38, scope: !1711)
!1715 = !DILocation(line: 618, column: 38, scope: !1711, atomGroup: 15, atomRank: 2)
!1716 = !DILocation(line: 618, column: 43, scope: !1711, atomGroup: 15, atomRank: 1)
!1717 = !DILocation(line: 618, column: 69, scope: !1711)
!1718 = !DILocation(line: 618, column: 75, scope: !1711)
!1719 = !DILocation(line: 618, column: 75, scope: !1711, atomGroup: 16, atomRank: 2)
!1720 = !DILocation(line: 618, column: 43, scope: !1711, atomGroup: 16, atomRank: 1)
!1721 = !DILocation(line: 619, column: 36, scope: !1722, atomGroup: 17, atomRank: 2)
!1722 = distinct !DILexicalBlock(scope: !1711, file: !83, line: 618, column: 81)
!1723 = !DILocation(line: 619, column: 36, scope: !1722, atomGroup: 17, atomRank: 1)
!1724 = !DILocation(line: 620, column: 13, scope: !1722)
!1725 = !DILocation(line: 622, column: 13, scope: !1726)
!1726 = distinct !DILexicalBlock(scope: !1577, file: !83, line: 622, column: 13)
!1727 = !DILocation(line: 622, column: 13, scope: !1726, atomGroup: 18, atomRank: 2)
!1728 = !DILocation(line: 622, column: 13, scope: !1726, atomGroup: 18, atomRank: 1)
!1729 = !DILocation(line: 623, column: 13, scope: !1730)
!1730 = distinct !DILexicalBlock(scope: !1726, file: !83, line: 622, column: 38)
!1731 = !DILocation(line: 624, column: 13, scope: !1730)
!1732 = !DILocation(line: 625, column: 13, scope: !1730, atomGroup: 19, atomRank: 1)
!1733 = !DILocation(line: 627, column: 13, scope: !1734)
!1734 = distinct !DILexicalBlock(scope: !1577, file: !83, line: 627, column: 13)
!1735 = !DILocation(line: 627, column: 13, scope: !1734, atomGroup: 20, atomRank: 2)
!1736 = !DILocation(line: 627, column: 13, scope: !1734, atomGroup: 20, atomRank: 1)
!1737 = !DILocation(line: 630, column: 13, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1577, file: !83, line: 630, column: 13)
!1739 = !DILocation(line: 630, column: 26, scope: !1738)
!1740 = !DILocation(line: 630, column: 32, scope: !1738)
!1741 = !DILocation(line: 630, column: 32, scope: !1738, atomGroup: 22, atomRank: 2)
!1742 = !DILocation(line: 630, column: 32, scope: !1738, atomGroup: 22, atomRank: 1)
!1743 = !DILocation(line: 631, column: 30, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1745, file: !83, line: 631, column: 17)
!1745 = distinct !DILexicalBlock(scope: !1738, file: !83, line: 630, column: 37)
!1746 = !DILocation(line: 631, column: 36, scope: !1744, atomGroup: 23, atomRank: 2)
!1747 = !DILocation(line: 631, column: 36, scope: !1744, atomGroup: 23, atomRank: 1)
!1748 = !DILocation(line: 632, column: 17, scope: !1749)
!1749 = distinct !DILexicalBlock(scope: !1744, file: !83, line: 631, column: 42)
!1750 = !DILocation(line: 633, column: 69, scope: !1749)
!1751 = !DILocation(line: 633, column: 82, scope: !1749)
!1752 = !DILocation(line: 633, column: 69, scope: !1749, atomGroup: 24, atomRank: 2)
!1753 = !DILocation(line: 633, column: 48, scope: !1749)
!1754 = !DILocation(line: 633, column: 60, scope: !1749)
!1755 = !DILocation(line: 633, column: 67, scope: !1749, atomGroup: 24, atomRank: 1)
!1756 = !DILocation(line: 634, column: 13, scope: !1749)
!1757 = !DILocation(line: 635, column: 33, scope: !1758)
!1758 = distinct !DILexicalBlock(scope: !1738, file: !83, line: 635, column: 20)
!1759 = !DILocation(line: 635, column: 41, scope: !1758, atomGroup: 25, atomRank: 2)
!1760 = !DILocation(line: 635, column: 46, scope: !1758, atomGroup: 25, atomRank: 1)
!1761 = !DILocation(line: 635, column: 62, scope: !1758)
!1762 = !DILocation(line: 635, column: 71, scope: !1758, atomGroup: 26, atomRank: 2)
!1763 = !DILocation(line: 635, column: 46, scope: !1758, atomGroup: 26, atomRank: 1)
!1764 = !DILocation(line: 636, column: 13, scope: !1765)
!1765 = distinct !DILexicalBlock(scope: !1758, file: !83, line: 635, column: 77)
!1766 = !DILocation(line: 637, column: 9, scope: !1765)
!1767 = !DILocation(line: 640, column: 5, scope: !1571)
!1768 = !DILocation(line: 642, column: 5, scope: !1571)
!1769 = !DILocation(line: 643, column: 5, scope: !1571)
!1770 = !DILocation(line: 644, column: 12, scope: !1571, atomGroup: 28, atomRank: 2)
!1771 = !DILocation(line: 645, column: 1, scope: !1571)
!1772 = !DILocation(line: 644, column: 5, scope: !1571, atomGroup: 28, atomRank: 1)
!1773 = !DISubprogram(name: "ColorFade_StartIn", scope: !68, file: !68, line: 139, type: !1566, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1774 = !DISubprogram(name: "Gfx_BeginFrame", scope: !68, file: !68, line: 133, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1775 = !DISubprogram(name: "Pad_Update", scope: !1776, file: !1776, line: 145, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1776 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!1777 = !DISubprogram(name: "Snd_Update", scope: !68, file: !68, line: 131, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1778 = !DISubprogram(name: "ColorFade_Update", scope: !68, file: !68, line: 141, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1779 = !DISubprogram(name: "Port_Mission100Publish", scope: !1579, file: !1579, line: 12, type: !1780, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1780 = !DISubroutineType(types: !1781)
!1781 = !{null, !1782}
!1782 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1783, size: 64)
!1783 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1578)
!1784 = !DISubprogram(name: "ColorFade_Draw", scope: !68, file: !68, line: 142, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1785 = !DISubprogram(name: "Gfx_EndFrame", scope: !68, file: !68, line: 134, type: !229, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1786 = !DISubprogram(name: "Dma_Flush", scope: !68, file: !68, line: 135, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1787 = !DISubprogram(name: "File_Stub264D90", scope: !68, file: !68, line: 137, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1788 = !DISubprogram(name: "ColorFade_IsInDone", scope: !68, file: !68, line: 143, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1789 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !68, file: !68, line: 145, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1790 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !68, file: !68, line: 144, type: !217, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1791 = !DISubprogram(name: "Dma_ResetBuffers", scope: !68, file: !68, line: 136, type: !198, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1792 = !DISubprogram(name: "PortA11y_Utf8", scope: !1653, file: !1653, line: 2, type: !1793, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1793 = !DISubroutineType(types: !1794)
!1794 = !{!13, !728, !13, !77}
