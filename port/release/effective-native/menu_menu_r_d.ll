; ModuleID = '/tmp/bt3/src/menu/menu_r_d.c'
source_filename = "/tmp/bt3/src/menu/menu_r_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.SimRankRec = type { i32, i32, i8, [3 x i8] }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.SimDragonView = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, [512 x i8], [3 x [96 x i8]], i32, i32, i32, i32, i32, i32, i32, %struct.anon }
%struct.anon = type { i32, i32, i32, i32, i32, i32, i32, [3 x i32], [3 x i32], [3 x i32], i32, i32, i32, [3 x [112 x i8]], [112 x i8] }
%struct.Mission100View = type { i32, i32, i32, i32, i32, i32, i32, i32, [5 x i32], [5 x i32], [5 x i32], [5 x i32], i32, i32, [3 x i32], [1800 x i8], [5 x [160 x i8]], [192 x i8], [192 x i8] }

@gSimTop = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSimTopFaceTex = dso_local local_unnamed_addr global [5 x i32] [i32 20, i32 22, i32 23, i32 24, i32 25], align 16, !dbg !110
@gSimTopUnused = dso_local local_unnamed_addr constant [1 x i32] [i32 26], align 4, !dbg !116
@gSimTopPlateVoice = dso_local local_unnamed_addr constant [3 x i32] [i32 1, i32 2, i32 3], align 4, !dbg !122
@gSimTopIdleVoice = dso_local local_unnamed_addr constant [2 x i32] [i32 4, i32 5], align 4, !dbg !125
@.str = private unnamed_addr constant [13 x i8] c"mc_icon_star\00", align 1, !dbg !130
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [14 x i8] c"mc_guide_18go\00", align 1, !dbg !136
@.str.2 = private unnamed_addr constant [18 x i8] c"mc_guide_18go_eye\00", align 1, !dbg !141
@.str.3 = private unnamed_addr constant [20 x i8] c"mc_guide_18go_mouth\00", align 1, !dbg !146
@.str.4 = private unnamed_addr constant [14 x i8] c"mc_icon_play1\00", align 1, !dbg !151
@.str.5 = private unnamed_addr constant [17 x i8] c"mc_sim_plate%02d\00", align 1, !dbg !153
@.str.6 = private unnamed_addr constant [18 x i8] c"mc_friend_text_on\00", align 1, !dbg !158
@.str.7 = private unnamed_addr constant [19 x i8] c"mc_friend_text_off\00", align 1, !dbg !160
@.str.8 = private unnamed_addr constant [20 x i8] c"mc_menu_yajirusi_up\00", align 1, !dbg !165
@.str.9 = private unnamed_addr constant [22 x i8] c"mc_menu_yajirusi_down\00", align 1, !dbg !167
@.str.10 = private unnamed_addr constant [21 x i8] c"mc_senreki_plate%02d\00", align 1, !dbg !172
@.str.11 = private unnamed_addr constant [14 x i8] c"mc_jyuni_suji\00", align 1, !dbg !177
@.str.12 = private unnamed_addr constant [17 x i8] c"mc_jyuni_suji_ef\00", align 1, !dbg !179
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.13 = private unnamed_addr constant [15 x i8] c"mc_pt_suji%02d\00", align 1, !dbg !181
@.str.14 = private unnamed_addr constant [15 x i8] c"mc_setumeikari\00", align 1, !dbg !186
@.str.15 = private unnamed_addr constant [18 x i8] c"mc_episode_next_2\00", align 1, !dbg !188
@.str.16 = private unnamed_addr constant [16 x i8] c"mc_episode_next\00", align 1, !dbg !190
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.17 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !195
@.str.18 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !200
@.str.19 = private unnamed_addr constant [20 x i8] c"fl_senreki_plate_in\00", align 1, !dbg !202
@.str.20 = private unnamed_addr constant [22 x i8] c"fl_asobikata_plate_in\00", align 1, !dbg !204
@.str.21 = private unnamed_addr constant [20 x i8] c"fl_sim_plate_cansel\00", align 1, !dbg !206
@.str.22 = private unnamed_addr constant [22 x i8] c"fl_senreki_plate_down\00", align 1, !dbg !208
@.str.23 = private unnamed_addr constant [20 x i8] c"fl_senreki_plate_up\00", align 1, !dbg !210
@.str.24 = private unnamed_addr constant [24 x i8] c"fl_senreki_plate_cansel\00", align 1, !dbg !212
@.str.25 = private unnamed_addr constant [26 x i8] c"fl_asobikata_plate_cansel\00", align 1, !dbg !217

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_ShowStar(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !284 {
  %3 = alloca %struct.MFlashRef, align 4, !DIAssignID !299
    #dbg_assign(i1 poison, !291, !DIExpression(), !299, ptr %3, !DIExpression(), !300)
    #dbg_value(ptr %0, !289, !DIExpression(), !300)
    #dbg_value(i32 %1, !290, !DIExpression(), !300)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !301
  %4 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !302
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 160, !dbg !303
    #dbg_value(ptr addrspace(271) %5, !297, !DIExpression(), !300)
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !304
  call void @Flash_FindLabel(ptr noundef %6, ptr noundef %0, ptr noundef nonnull @.str, ptr noundef nonnull %3) #6, !dbg !305
  %7 = icmp ne i32 %1, 0, !dbg !306
  %8 = zext i1 %7 to i32
  call void @Flash_ClipSetFlags(ptr noundef %6, ptr noundef nonnull %3, i32 noundef 2, i32 noundef %8) #6, !dbg !308
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !309
  ret void, !dbg !310
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !311 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !316 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !319 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !326
    #dbg_assign(i1 poison, !324, !DIExpression(), !326, ptr %2, !DIExpression(), !327)
    #dbg_value(i32 %0, !323, !DIExpression(), !327)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !328
    #dbg_assign(ptr addrspace(271) null, !324, !DIExpression(), !329, ptr %2, !DIExpression(), !327)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 456, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !330
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !331
  store ptr addrspace(271) %4, ptr @gSimTop, align 4, !dbg !332
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 456) #6, !dbg !333
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !334
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !335
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !335
  %9 = and i32 %8, -4, !dbg !336
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !337
  %11 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !338
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !339
  %12 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !340
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !341
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !340
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #6, !dbg !342
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !343
  %17 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !344
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !345
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !346
  %19 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !347
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !348
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !348
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 16, !dbg !349
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !349
  %24 = and i32 %23, -4, !dbg !350
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !351
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !352, !DIAssignID !353
    #dbg_assign(ptr addrspace(271) %25, !324, !DIExpression(), !353, ptr %2, !DIExpression(), !327)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !354
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #6, !dbg !355
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !356
  %28 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !357
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 204, !dbg !358
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !359
  %30 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !360
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !361
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !361
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !362
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !362
  %35 = and i32 %34, -4, !dbg !363
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !364
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !365, !DIAssignID !366
    #dbg_assign(ptr addrspace(271) %36, !324, !DIExpression(), !366, ptr %2, !DIExpression(), !327)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !367
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #6, !dbg !368
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !369
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !370
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !370
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 320, !dbg !371
  %42 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !372
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 336, !dbg !372
  store ptr addrspace(271) %41, ptr addrspace(271) %43, align 4, !dbg !373
  %44 = load ptr addrspace(271), ptr %2, align 4, !dbg !374
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !375
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !375
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 384, !dbg !376
  %48 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !377
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 340, !dbg !377
  store ptr addrspace(271) %47, ptr addrspace(271) %49, align 4, !dbg !378
  %50 = load ptr addrspace(271), ptr %2, align 4, !dbg !379
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !380
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !380
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 512, !dbg !381
  %54 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !382
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 344, !dbg !382
  store ptr addrspace(271) %53, ptr addrspace(271) %55, align 4, !dbg !383
  %56 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !384
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !385
  %58 = load ptr addrspace(271), ptr addrspace(271) %57, align 4, !dbg !385
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !386
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !386
  %61 = and i32 %60, -4, !dbg !387
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 %61, !dbg !388
  store ptr addrspace(271) %62, ptr %2, align 4, !dbg !389, !DIAssignID !390
    #dbg_assign(ptr addrspace(271) %62, !324, !DIExpression(), !390, ptr %2, !DIExpression(), !327)
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !391
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %63, ptr noundef %63) #6, !dbg !392
  %64 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !393
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 288, !dbg !393
  store ptr addrspace(271) null, ptr addrspace(271) %65, align 4, !dbg !394
  %66 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !395
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 296, !dbg !395
  store ptr addrspace(271) null, ptr addrspace(271) %67, align 4, !dbg !396
  %68 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !397
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 300, !dbg !397
  store ptr addrspace(271) null, ptr addrspace(271) %69, align 4, !dbg !398
  %70 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !399
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 304, !dbg !399
  store ptr addrspace(271) null, ptr addrspace(271) %71, align 4, !dbg !400
  %72 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !401
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 308, !dbg !401
  store ptr addrspace(271) null, ptr addrspace(271) %73, align 4, !dbg !402
  %74 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !403
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 312, !dbg !403
  store ptr addrspace(271) null, ptr addrspace(271) %75, align 4, !dbg !404
  %76 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !405
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 332, !dbg !405
  store ptr addrspace(271) null, ptr addrspace(271) %77, align 4, !dbg !406
  %78 = load ptr addrspace(271), ptr %2, align 4, !dbg !407
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 16, !dbg !408
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !408
  %81 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !409
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 208, !dbg !410
  store ptr addrspace(271) %80, ptr addrspace(271) %82, align 4, !dbg !411
  %83 = load ptr addrspace(271), ptr %2, align 4, !dbg !412
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 16, !dbg !413
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !413
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 64, !dbg !414
  %87 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !415
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 212, !dbg !415
  store ptr addrspace(271) %86, ptr addrspace(271) %88, align 4, !dbg !416
  %89 = load ptr addrspace(271), ptr %2, align 4, !dbg !417
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16, !dbg !418
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !418
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 128, !dbg !419
  %93 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !420
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 252, !dbg !420
  store ptr addrspace(271) %92, ptr addrspace(271) %94, align 4, !dbg !421
  %95 = load ptr addrspace(271), ptr %2, align 4, !dbg !422
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 16, !dbg !423
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !423
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 192, !dbg !424
  %99 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !425
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 280, !dbg !425
  store ptr addrspace(271) %98, ptr addrspace(271) %100, align 4, !dbg !426
  %101 = load ptr addrspace(271), ptr %2, align 4, !dbg !427
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 16, !dbg !428
  %103 = load ptr addrspace(271), ptr addrspace(271) %102, align 4, !dbg !428
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 256, !dbg !429
  %105 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !430
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 272, !dbg !430
  store ptr addrspace(271) %104, ptr addrspace(271) %106, align 4, !dbg !431
  %107 = load ptr addrspace(271), ptr %2, align 4, !dbg !432
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 16, !dbg !433
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !433
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 320, !dbg !434
  %111 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !435
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 268, !dbg !435
  store ptr addrspace(271) %110, ptr addrspace(271) %112, align 4, !dbg !436
  %113 = load ptr addrspace(271), ptr %2, align 4, !dbg !437
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 16, !dbg !438
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !438
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 384, !dbg !439
  %117 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !440
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 320, !dbg !440
  store ptr addrspace(271) %116, ptr addrspace(271) %118, align 4, !dbg !441
  %119 = load ptr addrspace(271), ptr %2, align 4, !dbg !442
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 16, !dbg !443
  %121 = load ptr addrspace(271), ptr addrspace(271) %120, align 4, !dbg !443
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 448, !dbg !444
  %123 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !445
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 316, !dbg !445
  store ptr addrspace(271) %122, ptr addrspace(271) %124, align 4, !dbg !446
  %125 = load ptr addrspace(271), ptr %2, align 4, !dbg !447
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 16, !dbg !448
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !448
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 512, !dbg !449
  %129 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !450
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 328, !dbg !450
  store ptr addrspace(271) %128, ptr addrspace(271) %130, align 4, !dbg !451
  %131 = load ptr addrspace(271), ptr %2, align 4, !dbg !452
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 16, !dbg !453
  %133 = load ptr addrspace(271), ptr addrspace(271) %132, align 4, !dbg !453
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 576, !dbg !454
  %135 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !455
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 284, !dbg !455
  store ptr addrspace(271) %134, ptr addrspace(271) %136, align 4, !dbg !456
  %137 = load ptr addrspace(271), ptr %2, align 4, !dbg !457
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 16, !dbg !458
  %139 = load ptr addrspace(271), ptr addrspace(271) %138, align 4, !dbg !458
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 640, !dbg !459
  %141 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !460
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 292, !dbg !460
  store ptr addrspace(271) %140, ptr addrspace(271) %142, align 4, !dbg !461
  %143 = load ptr addrspace(271), ptr %2, align 4, !dbg !462
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !463
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !463
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 704, !dbg !464
  %147 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !465
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 260, !dbg !465
  store ptr addrspace(271) %146, ptr addrspace(271) %148, align 4, !dbg !466
  %149 = load ptr addrspace(271), ptr %2, align 4, !dbg !467
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 16, !dbg !468
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 4, !dbg !468
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 768, !dbg !469
  %153 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !470
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 264, !dbg !470
  store ptr addrspace(271) %152, ptr addrspace(271) %154, align 4, !dbg !471
  %155 = load ptr addrspace(271), ptr %2, align 4, !dbg !472
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 16, !dbg !473
  %157 = load ptr addrspace(271), ptr addrspace(271) %156, align 4, !dbg !473
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 832, !dbg !474
  %159 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !475
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 220, !dbg !475
  store ptr addrspace(271) %158, ptr addrspace(271) %160, align 4, !dbg !476
  %161 = load ptr addrspace(271), ptr %2, align 4, !dbg !477
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 16, !dbg !478
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 4, !dbg !478
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 896, !dbg !479
  %165 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !480
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 216, !dbg !480
  store ptr addrspace(271) %164, ptr addrspace(271) %166, align 4, !dbg !481
  %167 = load ptr addrspace(271), ptr %2, align 4, !dbg !482
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 16, !dbg !483
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !483
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 960, !dbg !484
  %171 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !485
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 236, !dbg !485
  store ptr addrspace(271) %170, ptr addrspace(271) %172, align 4, !dbg !486
  %173 = load ptr addrspace(271), ptr %2, align 4, !dbg !487
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 16, !dbg !488
  %175 = load ptr addrspace(271), ptr addrspace(271) %174, align 4, !dbg !488
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 1024, !dbg !489
  %177 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !490
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 248, !dbg !490
  store ptr addrspace(271) %176, ptr addrspace(271) %178, align 4, !dbg !491
  %179 = load ptr addrspace(271), ptr %2, align 4, !dbg !492
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 16, !dbg !493
  %181 = load ptr addrspace(271), ptr addrspace(271) %180, align 4, !dbg !493
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 1088, !dbg !494
  %183 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !495
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 244, !dbg !495
  store ptr addrspace(271) %182, ptr addrspace(271) %184, align 4, !dbg !496
  %185 = load ptr addrspace(271), ptr %2, align 4, !dbg !497
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 16, !dbg !498
  %187 = load ptr addrspace(271), ptr addrspace(271) %186, align 4, !dbg !498
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 1152, !dbg !499
  %189 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !500
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 240, !dbg !500
  store ptr addrspace(271) %188, ptr addrspace(271) %190, align 4, !dbg !501
  %191 = load ptr addrspace(271), ptr %2, align 4, !dbg !502
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 16, !dbg !503
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !503
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 1216, !dbg !504
  %195 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !505
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 256, !dbg !505
  store ptr addrspace(271) %194, ptr addrspace(271) %196, align 4, !dbg !506
  %197 = load ptr addrspace(271), ptr %2, align 4, !dbg !507
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 16, !dbg !508
  %199 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !508
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 1280, !dbg !509
  %201 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !510
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 276, !dbg !510
  store ptr addrspace(271) %200, ptr addrspace(271) %202, align 4, !dbg !511
  %203 = load ptr addrspace(271), ptr %2, align 4, !dbg !512
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 16, !dbg !513
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !513
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 1344, !dbg !514
  %207 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !515
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 224, !dbg !515
  store ptr addrspace(271) %206, ptr addrspace(271) %208, align 4, !dbg !516
  %209 = load ptr addrspace(271), ptr %2, align 4, !dbg !517
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 16, !dbg !518
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !518
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 1408, !dbg !519
  %213 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !520
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 228, !dbg !520
  store ptr addrspace(271) %212, ptr addrspace(271) %214, align 4, !dbg !521
  %215 = load ptr addrspace(271), ptr %2, align 4, !dbg !522
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 16, !dbg !523
  %217 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !523
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 1472, !dbg !524
  %219 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !525
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 232, !dbg !525
  store ptr addrspace(271) %218, ptr addrspace(271) %220, align 4, !dbg !526
  %221 = load ptr addrspace(271), ptr %2, align 4, !dbg !527
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 16, !dbg !528
  %223 = load ptr addrspace(271), ptr addrspace(271) %222, align 4, !dbg !528
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 1536, !dbg !529
  %225 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !530
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 324, !dbg !530
  store ptr addrspace(271) %224, ptr addrspace(271) %226, align 4, !dbg !531
  %227 = load ptr addrspace(271), ptr %2, align 4, !dbg !532
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 16, !dbg !533
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !533
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 1600, !dbg !534
  %231 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !535
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 348, !dbg !535
  store ptr addrspace(271) %230, ptr addrspace(271) %232, align 4, !dbg !536
  %233 = load ptr addrspace(271), ptr %2, align 4, !dbg !537
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 16, !dbg !538
  %235 = load ptr addrspace(271), ptr addrspace(271) %234, align 4, !dbg !538
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 1664, !dbg !539
  %237 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !540
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 352, !dbg !540
  store ptr addrspace(271) %236, ptr addrspace(271) %238, align 4, !dbg !541
  %239 = load ptr addrspace(271), ptr %2, align 4, !dbg !542
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 16, !dbg !543
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !543
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 1728, !dbg !544
  %243 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !545
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 356, !dbg !545
  store ptr addrspace(271) %242, ptr addrspace(271) %244, align 4, !dbg !546
  %245 = load ptr addrspace(271), ptr %2, align 4, !dbg !547
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 16, !dbg !548
  %247 = load ptr addrspace(271), ptr addrspace(271) %246, align 4, !dbg !548
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 1792, !dbg !549
  %249 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !550
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 360, !dbg !550
  store ptr addrspace(271) %248, ptr addrspace(271) %250, align 4, !dbg !551
  %251 = load ptr addrspace(271), ptr %2, align 4, !dbg !552
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 16, !dbg !553
  %253 = load ptr addrspace(271), ptr addrspace(271) %252, align 4, !dbg !553
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 1856, !dbg !554
  %255 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !555
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 364, !dbg !555
  store ptr addrspace(271) %254, ptr addrspace(271) %256, align 4, !dbg !556
  %257 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !557
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 4, !dbg !558
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !558
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 28, !dbg !559
  %261 = load i32, ptr addrspace(271) %260, align 4, !dbg !559
  %262 = and i32 %261, -4, !dbg !560
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 %262, !dbg !561
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 8, !dbg !562
  store ptr addrspace(271) %263, ptr addrspace(271) %264, align 4, !dbg !563
    #dbg_value(i32 0, !325, !DIExpression(), !327)
  br label %265, !dbg !564

265:                                              ; preds = %1, %265
  %266 = phi i32 [ 0, %1 ], [ %270, %265 ]
    #dbg_value(i32 %266, !325, !DIExpression(), !327)
  %267 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !565
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 8, !dbg !568
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !568
  %270 = add nuw nsw i32 %266, 1, !dbg !569
  %271 = getelementptr inbounds nuw i32, ptr addrspace(271) %269, i32 %270, !dbg !570
  %272 = load i32, ptr addrspace(271) %271, align 4, !dbg !570
  %273 = and i32 %272, -4, !dbg !571
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 %273, !dbg !572
  store ptr addrspace(271) %274, ptr %2, align 4, !dbg !573, !DIAssignID !574
    #dbg_assign(ptr addrspace(271) %274, !324, !DIExpression(), !574, ptr %2, !DIExpression(), !327)
  %275 = addrspacecast ptr addrspace(271) %274 to ptr, !dbg !575
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %275, ptr noundef %275) #6, !dbg !576
    #dbg_value(i32 %270, !325, !DIExpression(), !327)
  %276 = icmp eq i32 %270, 165, !dbg !577
  br i1 %276, label %277, label %265, !dbg !578, !llvm.loop !579

277:                                              ; preds = %265
  %278 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !582
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 160, !dbg !583
  %280 = addrspacecast ptr addrspace(271) %279 to ptr, !dbg !584
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 4, !dbg !585
  %282 = load ptr addrspace(271), ptr addrspace(271) %281, align 4, !dbg !585
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !586
  %284 = load i32, ptr addrspace(271) %283, align 4, !dbg !586
  %285 = and i32 %284, -4, !dbg !587
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 %285, !dbg !588
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !589
  %288 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 208, !dbg !590
  %289 = addrspacecast ptr addrspace(271) %288 to ptr, !dbg !591
  call void @Flash_Create(ptr noundef %280, ptr noundef %287, ptr noundef %289) #6, !dbg !592
  %290 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !593
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 160, !dbg !594
  %292 = addrspacecast ptr addrspace(271) %291 to ptr, !dbg !595
  call void @Flash_Play(ptr noundef %292, i32 noundef 1) #6, !dbg !596
  %293 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !597
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 4, !dbg !598
  %295 = load ptr addrspace(271), ptr addrspace(271) %294, align 4, !dbg !598
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 12, !dbg !599
  %297 = load i32, ptr addrspace(271) %296, align 4, !dbg !599
  %298 = and i32 %297, -4, !dbg !600
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 %298, !dbg !601
  store ptr addrspace(271) %299, ptr %2, align 4, !dbg !602, !DIAssignID !603
    #dbg_assign(ptr addrspace(271) %299, !324, !DIExpression(), !603, ptr %2, !DIExpression(), !327)
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !604
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %300, ptr noundef %300) #6, !dbg !605
  %301 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !606
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 4, !dbg !607
  %303 = load ptr addrspace(271), ptr addrspace(271) %302, align 4, !dbg !607
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 24, !dbg !608
  %305 = load i32, ptr addrspace(271) %304, align 4, !dbg !608
  %306 = and i32 %305, -4, !dbg !609
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 %306, !dbg !610
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !611
  %309 = load ptr addrspace(271), ptr %2, align 4, !dbg !612
  %310 = addrspacecast ptr addrspace(271) %309 to ptr, !dbg !612
  call void @IconWin_Init(ptr noundef %308, ptr noundef %310) #6, !dbg !613
  call void @IconWin_Open() #6, !dbg !614
  %311 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !615
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 4, !dbg !616
  %313 = load ptr addrspace(271), ptr addrspace(271) %312, align 4, !dbg !616
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 32, !dbg !617
  %315 = load i32, ptr addrspace(271) %314, align 4, !dbg !617
  %316 = and i32 %315, -4, !dbg !618
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 %316, !dbg !619
  %318 = getelementptr inbounds nuw i8, ptr addrspace(271) %311, i32 12, !dbg !620
  store ptr addrspace(271) %317, ptr addrspace(271) %318, align 4, !dbg !621
  %319 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !622
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 4, !dbg !623
  %321 = load ptr addrspace(271), ptr addrspace(271) %320, align 4, !dbg !623
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 36, !dbg !624
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !624
  %324 = and i32 %323, -4, !dbg !625
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 %324, !dbg !626
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 16, !dbg !627
  store ptr addrspace(271) %325, ptr addrspace(271) %326, align 4, !dbg !628
  %327 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !629
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 20, !dbg !630
  %329 = addrspacecast ptr addrspace(271) %328 to ptr, !dbg !631
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %327, i32 12, !dbg !632
  %331 = load ptr addrspace(271), ptr addrspace(271) %330, align 4, !dbg !632
  %332 = addrspacecast ptr addrspace(271) %331 to ptr, !dbg !633
  call void @TextBox_Init(ptr noundef %329, ptr noundef %332, i32 noundef 0) #6, !dbg !634
  %333 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !635
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 20, !dbg !636
  %335 = addrspacecast ptr addrspace(271) %334 to ptr, !dbg !637
  call void @TextBox_SetUnk50(ptr noundef %335, i32 noundef 0) #6, !dbg !638
  %336 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !639
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 20, !dbg !640
  %338 = addrspacecast ptr addrspace(271) %337 to ptr, !dbg !641
  call void @TextBox_SetSpacing(ptr noundef %338, i32 noundef 0, i32 noundef 4) #6, !dbg !642
  %339 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !643
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 416, !dbg !644
  store i32 -1, ptr addrspace(271) %340, align 4, !dbg !645
  %341 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !646
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 440, !dbg !647
  store i32 0, ptr addrspace(271) %342, align 4, !dbg !648
  %343 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !649
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 444, !dbg !650
  store i32 0, ptr addrspace(271) %344, align 4, !dbg !651
  %345 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !652
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 412, !dbg !653
  store i32 0, ptr addrspace(271) %346, align 4, !dbg !654
  %347 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !655
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 1652, !dbg !656
  store i32 0, ptr addrspace(271) %348, align 4, !dbg !657
  %349 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !658
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 1612, !dbg !659
  store i32 0, ptr addrspace(271) %350, align 4, !dbg !660
  %351 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !661
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 1616, !dbg !662
  store i32 0, ptr addrspace(271) %352, align 4, !dbg !663
  %353 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !664
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 1620, !dbg !665
  store i32 0, ptr addrspace(271) %354, align 4, !dbg !666
  %355 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !667
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 1624, !dbg !668
  store i32 100, ptr addrspace(271) %356, align 4, !dbg !669
  %357 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !670
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 1628, !dbg !671
  store i32 0, ptr addrspace(271) %358, align 4, !dbg !672
    #dbg_value(i32 0, !325, !DIExpression(), !327)
    #dbg_value(i32 0, !325, !DIExpression(), !327)
  %359 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !673
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 1636, !dbg !676
  store i32 -1, ptr addrspace(271) %360, align 4, !dbg !677
    #dbg_value(i32 1, !325, !DIExpression(), !327)
  %361 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !673
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 1640, !dbg !678
  store i32 -1, ptr addrspace(271) %362, align 4, !dbg !679
    #dbg_value(i32 2, !325, !DIExpression(), !327)
  %363 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !673
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 1644, !dbg !678
  store i32 -1, ptr addrspace(271) %364, align 4, !dbg !680
    #dbg_value(i32 3, !325, !DIExpression(), !327)
  %365 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !681
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 1648, !dbg !682
  store i32 0, ptr addrspace(271) %366, align 4, !dbg !683
  %367 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !684
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 1660, !dbg !685
  store i32 0, ptr addrspace(271) %368, align 4, !dbg !686
  %369 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !687
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 1664, !dbg !688
  store i32 0, ptr addrspace(271) %370, align 4, !dbg !689
  %371 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !690
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 1604, !dbg !691
  store i32 1, ptr addrspace(271) %372, align 4, !dbg !692
  %373 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !693
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 1608, !dbg !694
  store i32 0, ptr addrspace(271) %374, align 4, !dbg !695
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !696
  ret void, !dbg !697
}

; Function Attrs: noimplicitfloat
declare !dbg !698 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !709 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !712 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !715 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !724 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !728 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !731 dso_local void @TextBox_SetSpacing(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_Term() local_unnamed_addr #0 !dbg !734 {
  tail call void @IconWin_Term() #6, !dbg !737
    #dbg_value(i32 0, !736, !DIExpression(), !738)
    #dbg_value(i32 poison, !736, !DIExpression(), !738)
  %1 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !739
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 160, !dbg !742
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !743
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !744
    #dbg_value(i32 poison, !736, !DIExpression(), !738)
  %4 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !745
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !747
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !747
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !748
  br i1 %7, label %13, label %8, !dbg !749

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !750
  tail call void @Heap_Free(ptr noundef %9) #6, !dbg !752
  %10 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !753
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !754
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !755
  %12 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !756
  br label %13, !dbg !758

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !756
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !759
  br i1 %15, label %18, label %16, !dbg !760

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !761
  tail call void @Heap_Free(ptr noundef %17) #6, !dbg !763
  store ptr addrspace(271) null, ptr @gSimTop, align 4, !dbg !764
  br label %18, !dbg !765

18:                                               ; preds = %16, %13
  ret void, !dbg !766
}

; Function Attrs: noimplicitfloat
declare !dbg !767 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !768 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !771 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_Draw() local_unnamed_addr #0 !dbg !774 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !798
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !799
    #dbg_assign(i1 poison, !776, !DIExpression(), !799, ptr %2, !DIExpression(), !800)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !801
    #dbg_assign(i1 poison, !777, !DIExpression(), !801, ptr %3, !DIExpression(), !800)
  %4 = alloca [64 x i8], align 16, !DIAssignID !802
    #dbg_assign(i1 poison, !786, !DIExpression(), !802, ptr %4, !DIExpression(), !800)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !803
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !804
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !805
  %5 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !806
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 204, !dbg !807
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !807
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !806
  tail call void @Sprite_DrawPicture(ptr noundef %8, i32 noundef 0, i32 noundef 0, i32 noundef 128) #6, !dbg !808
  %9 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !809
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 160, !dbg !810
    #dbg_value(ptr addrspace(271) %10, !790, !DIExpression(), !800)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !811
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull @.str.1, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #6, !dbg !812
  %12 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !813
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 420, !dbg !814
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !815
  call void @FlashAnim_Blink(ptr noundef %11, ptr noundef nonnull %2, ptr noundef %14, i32 noundef 0) #6, !dbg !816
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull @.str.1, ptr noundef nonnull @.str.3, ptr noundef nonnull %2) #6, !dbg !817
  %15 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !818
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 424, !dbg !819
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !820
  call void @FlashAnim_Talk(ptr noundef %11, ptr noundef nonnull %2, ptr noundef %17, i32 noundef 0) #6, !dbg !821
  %18 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !822
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 452, !dbg !823
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !823
  %21 = shl i32 %20, 6, !dbg !824
    #dbg_value(i32 %21, !792, !DIExpression(), !800)
  store i32 %21, ptr %3, align 4, !dbg !825, !DIAssignID !826
    #dbg_assign(i32 %21, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !826, ptr %3, !DIExpression(), !800)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !827
  store i32 0, ptr %22, align 4, !dbg !828, !DIAssignID !829
    #dbg_assign(i32 0, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !829, ptr %22, !DIExpression(), !800)
  %23 = add nsw i32 %21, 64, !dbg !830
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !831
  store i32 %23, ptr %24, align 4, !dbg !832, !DIAssignID !833
    #dbg_assign(i32 %23, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !833, ptr %24, !DIExpression(), !800)
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !834
  store i32 64, ptr %25, align 4, !dbg !835, !DIAssignID !836
    #dbg_assign(i32 64, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !836, ptr %25, !DIExpression(), !800)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.4, ptr noundef nonnull %2) #6, !dbg !837
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !838
  %26 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !839
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 452, !dbg !840
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !841
  %29 = xor i32 %28, 1, !dbg !842
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !843
    #dbg_value(i32 1, !791, !DIExpression(), !800)
    #dbg_value(i32 1, !791, !DIExpression(), !800)
  store i32 0, ptr %3, align 4, !dbg !844, !DIAssignID !847
    #dbg_assign(i32 0, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !847, ptr %3, !DIExpression(), !800)
  store i32 32, ptr %22, align 4, !dbg !848, !DIAssignID !849
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !849, ptr %22, !DIExpression(), !800)
  store i32 512, ptr %24, align 4, !dbg !850, !DIAssignID !851
    #dbg_assign(i32 512, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !851, ptr %24, !DIExpression(), !800)
  store i32 64, ptr %25, align 4, !dbg !852, !DIAssignID !853
    #dbg_assign(i32 64, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !853, ptr %25, !DIExpression(), !800)
  %30 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.5, i32 noundef 2) #6, !dbg !854
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %2) #6, !dbg !855
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !856
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.7, ptr noundef nonnull %2) #6, !dbg !857
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !858
    #dbg_value(i32 2, !791, !DIExpression(), !800)
  store i32 0, ptr %3, align 4, !dbg !859, !DIAssignID !847
    #dbg_assign(i32 0, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !847, ptr %3, !DIExpression(), !800)
  store i32 64, ptr %22, align 4, !dbg !860, !DIAssignID !849
    #dbg_assign(i32 64, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !849, ptr %22, !DIExpression(), !800)
  store i32 512, ptr %24, align 4, !dbg !861, !DIAssignID !851
    #dbg_assign(i32 512, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !851, ptr %24, !DIExpression(), !800)
  store i32 96, ptr %25, align 4, !dbg !862, !DIAssignID !853
    #dbg_assign(i32 96, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !853, ptr %25, !DIExpression(), !800)
  %31 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.5, i32 noundef 3) #6, !dbg !854
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.6, ptr noundef nonnull %2) #6, !dbg !855
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !856
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.7, ptr noundef nonnull %2) #6, !dbg !857
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !858
    #dbg_value(i32 3, !791, !DIExpression(), !800)
  store i32 0, ptr %3, align 4, !dbg !863, !DIAssignID !864
    #dbg_assign(i32 0, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !864, ptr %3, !DIExpression(), !800)
  store i32 32, ptr %22, align 4, !dbg !865, !DIAssignID !866
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !866, ptr %22, !DIExpression(), !800)
  store i32 32, ptr %24, align 4, !dbg !867, !DIAssignID !868
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !868, ptr %24, !DIExpression(), !800)
  store i32 64, ptr %25, align 4, !dbg !869, !DIAssignID !870
    #dbg_assign(i32 64, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !870, ptr %25, !DIExpression(), !800)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %2) #6, !dbg !871
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !872
  %32 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !873
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 440, !dbg !875
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !875
  %35 = icmp ne i32 %34, 0, !dbg !876
  %36 = zext i1 %35 to i32
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %36) #6, !dbg !877
  store i32 32, ptr %3, align 4, !dbg !878, !DIAssignID !879
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !879, ptr %3, !DIExpression(), !800)
  store i32 32, ptr %22, align 4, !dbg !880, !DIAssignID !881
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !881, ptr %22, !DIExpression(), !800)
  store i32 64, ptr %24, align 4, !dbg !882, !DIAssignID !883
    #dbg_assign(i32 64, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !883, ptr %24, !DIExpression(), !800)
  store i32 64, ptr %25, align 4, !dbg !884, !DIAssignID !885
    #dbg_assign(i32 64, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !885, ptr %25, !DIExpression(), !800)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.9, ptr noundef nonnull %2) #6, !dbg !886
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !887
  %37 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !888
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 440, !dbg !890
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !890
  %40 = icmp ne i32 %39, 5, !dbg !891
  %41 = zext i1 %40 to i32, !dbg !892
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %41) #6, !dbg !893
    #dbg_value(i32 0, !791, !DIExpression(), !800)
  br label %42, !dbg !894

42:                                               ; preds = %0, %129
  %43 = phi i64 [ 0, %0 ], [ %143, %129 ]
    #dbg_value(i64 %43, !791, !DIExpression(), !800)
  %44 = trunc nuw nsw i64 %43 to i32, !dbg !895
  %45 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.10, i32 noundef %44) #6, !dbg !895
  %46 = icmp eq i64 %43, 5, !dbg !898
  %47 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !900
  br i1 %46, label %52, label %48, !dbg !901

48:                                               ; preds = %42
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 440, !dbg !902
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !902
  %51 = add nsw i32 %50, %44, !dbg !904
    #dbg_value(i32 %51, !793, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !800)
  br label %55, !dbg !905

52:                                               ; preds = %42
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 444, !dbg !906
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !906
    #dbg_value(i32 %54, !793, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !800)
  br label %55

55:                                               ; preds = %52, %48
  %56 = phi i32 [ %51, %48 ], [ %54, %52 ]
  %57 = add nsw i32 %56, 1, !dbg !900
    #dbg_value(i32 %57, !793, !DIExpression(), !800)
  %58 = srem i32 %57, 4, !dbg !908
  %59 = shl nsw i32 %58, 6, !dbg !909
  store i32 %59, ptr %3, align 4, !dbg !910, !DIAssignID !911
    #dbg_assign(i32 %59, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !911, ptr %3, !DIExpression(), !800)
  %60 = sdiv i32 %57, 4, !dbg !912
  %61 = shl i32 %60, 6, !dbg !913
  store i32 %61, ptr %22, align 4, !dbg !914, !DIAssignID !915
    #dbg_assign(i32 %61, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !915, ptr %22, !DIExpression(), !800)
  %62 = add nsw i32 %59, 64, !dbg !916
  store i32 %62, ptr %24, align 4, !dbg !917, !DIAssignID !918
    #dbg_assign(i32 %62, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !918, ptr %24, !DIExpression(), !800)
  %63 = add nsw i32 %61, 64, !dbg !919
  store i32 %63, ptr %25, align 4, !dbg !920, !DIAssignID !921
    #dbg_assign(i32 %63, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !921, ptr %25, !DIExpression(), !800)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.11, ptr noundef nonnull %2) #6, !dbg !922
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !923
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.12, ptr noundef nonnull %2) #6, !dbg !924
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %2, ptr noundef nonnull %3) #6, !dbg !925
  %64 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !926
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 528, !dbg !926
  %66 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !926
  br i1 %46, label %101, label %67, !dbg !928

67:                                               ; preds = %55
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 440, !dbg !929
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !929
  %70 = getelementptr %struct.SimRankRec, ptr addrspace(271) %65, i32 %69, !dbg !931
  %71 = getelementptr %struct.SimRankRec, ptr addrspace(271) %70, i32 %44, !dbg !931
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !932
    #dbg_value(i32 %72, !796, !DIExpression(), !800)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !933
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !933
  %75 = getelementptr i32, ptr addrspace(271) %74, i32 %72, !dbg !934
  %76 = getelementptr i8, ptr addrspace(271) %75, i32 4, !dbg !934
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !934
  %78 = and i32 %77, -4, !dbg !935
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 %78, !dbg !936
    #dbg_value(ptr addrspace(271) %79, !797, !DIExpression(), !800)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !937
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !938
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 208, !dbg !939
  %83 = getelementptr inbounds nuw i32, ptr @gSimTopFaceTex, i64 %43, !dbg !940
  %84 = load i32, ptr %83, align 4, !dbg !940
  %85 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %82, i32 %84, !dbg !941
  store ptr addrspace(271) %81, ptr addrspace(271) %85, align 4, !dbg !942
  %86 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !943
  %87 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !946
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 440, !dbg !947
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !947
  %90 = getelementptr %struct.SimRankRec, ptr addrspace(271) %86, i32 %89, !dbg !948
  %91 = getelementptr %struct.SimRankRec, ptr addrspace(271) %90, i32 %44, !dbg !948
    #dbg_value(i32 poison, !794, !DIExpression(), !800)
  %92 = getelementptr i8, ptr addrspace(271) %91, i32 532, !dbg !949
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !949
    #dbg_value(i32 %93, !794, !DIExpression(), !800)
  %94 = mul nsw i32 %93, 100, !dbg !950
  call void @Num_DrawChild(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.13, i32 noundef 0, i32 noundef 9, i32 noundef %94, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #6, !dbg !951
  %95 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !952
  %96 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !955
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 440, !dbg !956
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !956
  %99 = getelementptr %struct.SimRankRec, ptr addrspace(271) %95, i32 %98, !dbg !957
  %100 = getelementptr %struct.SimRankRec, ptr addrspace(271) %99, i32 %44, !dbg !957
    #dbg_value(i8 poison, !795, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !800)
  br label %129, !dbg !958

101:                                              ; preds = %55
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 444, !dbg !959
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !959
  %104 = getelementptr inbounds %struct.SimRankRec, ptr addrspace(271) %65, i32 %103, !dbg !961
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !962
    #dbg_value(i32 %105, !796, !DIExpression(), !800)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !963
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !963
  %108 = getelementptr i32, ptr addrspace(271) %107, i32 %105, !dbg !964
  %109 = getelementptr i8, ptr addrspace(271) %108, i32 4, !dbg !964
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !964
  %111 = and i32 %110, -4, !dbg !965
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 %111, !dbg !966
    #dbg_value(ptr addrspace(271) %112, !797, !DIExpression(), !800)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 16, !dbg !967
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !968
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 312, !dbg !969
  store ptr addrspace(271) %114, ptr addrspace(271) %115, align 4, !dbg !970
  %116 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !971
  %117 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !973
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 444, !dbg !974
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !974
  %120 = getelementptr %struct.SimRankRec, ptr addrspace(271) %116, i32 %119, !dbg !975
    #dbg_value(i32 poison, !794, !DIExpression(), !800)
  %121 = getelementptr i8, ptr addrspace(271) %120, i32 532, !dbg !949
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !949
    #dbg_value(i32 %122, !794, !DIExpression(), !800)
  %123 = mul nsw i32 %122, 100, !dbg !950
  call void @Num_DrawChild(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str.13, i32 noundef 0, i32 noundef 9, i32 noundef %123, i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 0) #6, !dbg !951
  %124 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !976
  %125 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !978
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 444, !dbg !979
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !979
  %128 = getelementptr %struct.SimRankRec, ptr addrspace(271) %124, i32 %127, !dbg !980
    #dbg_value(i8 poison, !795, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !800)
  br label %129

129:                                              ; preds = %101, %67
  %130 = phi ptr addrspace(271) [ %96, %67 ], [ %125, %101 ], !dbg !981
  %131 = phi ptr addrspace(271) [ %100, %67 ], [ %128, %101 ]
  %132 = getelementptr i8, ptr addrspace(271) %131, i32 536, !dbg !983
  %133 = load i8, ptr addrspace(271) %132, align 4, !dbg !983
    #dbg_value(i8 %133, !795, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !800)
    #dbg_assign(i1 poison, !291, !DIExpression(), !798, ptr %1, !DIExpression(), !984)
    #dbg_value(ptr %4, !289, !DIExpression(), !984)
    #dbg_value(i8 %133, !290, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !984)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #5, !dbg !985
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 160, !dbg !986
    #dbg_value(ptr addrspace(271) %134, !297, !DIExpression(), !984)
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !987
  call void @Flash_FindLabel(ptr noundef %135, ptr noundef nonnull %4, ptr noundef nonnull @.str, ptr noundef nonnull %1) #6, !dbg !988
  %136 = icmp ne i8 %133, 0, !dbg !989
  %137 = zext i1 %136 to i32
  call void @Flash_ClipSetFlags(ptr noundef %135, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %137) #6, !dbg !990
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #5, !dbg !991
  store i32 0, ptr %3, align 4, !dbg !992, !DIAssignID !993
    #dbg_assign(i32 0, !777, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !993, ptr %3, !DIExpression(), !800)
  store i32 0, ptr %22, align 4, !dbg !994, !DIAssignID !995
    #dbg_assign(i32 0, !777, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !995, ptr %22, !DIExpression(), !800)
  store i32 32, ptr %24, align 4, !dbg !996, !DIAssignID !997
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !997, ptr %24, !DIExpression(), !800)
  store i32 32, ptr %25, align 4, !dbg !998, !DIAssignID !999
    #dbg_assign(i32 32, !777, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !999, ptr %25, !DIExpression(), !800)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %4, ptr noundef nonnull @.str, ptr noundef nonnull %2) #6, !dbg !1000
  %138 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1001
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 432, !dbg !1002
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !1003
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 436, !dbg !1004
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !1005
  call void @FlashAnim_Sheet(ptr noundef %11, ptr noundef nonnull %2, ptr noundef %140, ptr noundef %142, ptr noundef nonnull %3, i32 noundef 2, i32 noundef 2, i32 noundef 128) #6, !dbg !1006
  %143 = add nuw nsw i64 %43, 1, !dbg !1007
    #dbg_value(i64 %143, !791, !DIExpression(), !800)
  %144 = icmp eq i64 %143, 6, !dbg !1008
  br i1 %144, label %145, label %42, !dbg !1009, !llvm.loop !1010

145:                                              ; preds = %129
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.14, ptr noundef nonnull %2) #6, !dbg !1013
  %146 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1014
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 448, !dbg !1015
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1015
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 20, !dbg !1016
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !1017
  call void @TextBox_AttachLine(ptr noundef %11, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, i32 noundef %148, ptr noundef %150) #6, !dbg !1018
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.15, ptr noundef nonnull %2) #6, !dbg !1019
  %151 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1020
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 448, !dbg !1022
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1022
  %154 = icmp slt i32 %153, 10, !dbg !1023
  %155 = zext i1 %154 to i32
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %2, i32 noundef 2, i32 noundef %155) #6, !dbg !1024
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.16, ptr noundef nonnull %2) #6, !dbg !1025
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %2, i32 noundef 2, i32 noundef 0) #6, !dbg !1026
    #dbg_value(i32 0, !791, !DIExpression(), !800)
    #dbg_value(i32 poison, !791, !DIExpression(), !800)
  %156 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1027
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 160, !dbg !1030
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !1031
  call void @Flash_Draw(ptr noundef %158) #6, !dbg !1032
    #dbg_value(i32 poison, !791, !DIExpression(), !800)
  call void @IconWin_Draw() #6, !dbg !1033
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1034
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1034
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1034
  ret void, !dbg !1035
}

; Function Attrs: noimplicitfloat
declare !dbg !1036 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1039 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1042 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1043 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1047 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local void @Num_DrawChild(ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1055 dso_local void @FlashAnim_Sheet(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1058 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1061 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1062 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_Update() local_unnamed_addr #0 !dbg !1063 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1066
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1068
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1068
  %4 = and i32 %3, 256, !dbg !1069
  %5 = icmp eq i32 %4, 0, !dbg !1070
  br i1 %5, label %6, label %18, !dbg !1071

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1072
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 396, !dbg !1074
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1074
  %10 = icmp sgt i32 %9, 0, !dbg !1075
  br i1 %10, label %11, label %14, !dbg !1076

11:                                               ; preds = %6
  %12 = add nsw i32 %9, -1, !dbg !1077
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !1079
  %13 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1080
  br label %14, !dbg !1083

14:                                               ; preds = %6, %11
  %15 = phi ptr addrspace(271) [ %7, %6 ], [ %13, %11 ], !dbg !1080
    #dbg_value(i32 0, !1065, !DIExpression(), !1084)
    #dbg_value(i32 poison, !1065, !DIExpression(), !1084)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 160, !dbg !1085
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1086
  tail call void @Flash_Advance(ptr noundef %17) #6, !dbg !1087
    #dbg_value(i32 poison, !1065, !DIExpression(), !1084)
  br label %18, !dbg !1088

18:                                               ; preds = %14, %0
  ret void, !dbg !1088
}

; Function Attrs: noimplicitfloat
declare !dbg !1089 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_UpdateVoice() local_unnamed_addr #0 !dbg !1090 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1091
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1093
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1093
  %4 = and i32 %3, 256, !dbg !1094
  %5 = icmp eq i32 %4, 0, !dbg !1095
  br i1 %5, label %6, label %61, !dbg !1096

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1097
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 412, !dbg !1099
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1099
  %10 = icmp eq i32 %9, 0, !dbg !1100
  br i1 %10, label %11, label %37, !dbg !1101

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 404, !dbg !1102
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1102
  %14 = icmp eq i32 %13, 0, !dbg !1105
  br i1 %14, label %61, label %15, !dbg !1106

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 416, !dbg !1107
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1107
  %18 = icmp eq i32 %17, -1, !dbg !1109
  br i1 %18, label %39, label %19, !dbg !1110

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !1111
  %21 = icmp eq i32 %20, 5, !dbg !1112
  %22 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1113
  br i1 %21, label %39, label %23, !dbg !1114

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 404, !dbg !1115
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1115
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 408, !dbg !1116
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1116
  %28 = icmp eq i32 %25, %27, !dbg !1117
  br i1 %28, label %29, label %39, !dbg !1118

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1119
  %31 = and i32 %30, 512, !dbg !1122
  %32 = icmp eq i32 %31, 0, !dbg !1123
  br i1 %32, label %61, label %33, !dbg !1124

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1125
  %35 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1127
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 412, !dbg !1128
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1129
  br label %61, !dbg !1130

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1131
  %38 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1113
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1113
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 404, !dbg !1133
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1134
  %43 = add i32 %42, -1, !dbg !1135
  %44 = icmp ult i32 %43, 5, !dbg !1135
  br i1 %44, label %45, label %48, !dbg !1135

45:                                               ; preds = %39
  %46 = or disjoint i32 %42, 16, !dbg !1135
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 416, !dbg !1136
  store i32 %46, ptr addrspace(271) %47, align 4, !dbg !1136
  br label %48, !dbg !1138

48:                                               ; preds = %39, %45
  %49 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1138
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 404, !dbg !1139
  store i32 0, ptr addrspace(271) %50, align 4, !dbg !1140
  %51 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1141
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !1142
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1142
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1141
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 416, !dbg !1143
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1143
  tail call void @Voice_PlayWithSubtitle(ptr noundef %54, i32 noundef 34661, i32 noundef %56) #6, !dbg !1144
  %57 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1145
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 404, !dbg !1146
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1147
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 408, !dbg !1148
  store i32 %59, ptr addrspace(271) %60, align 4, !dbg !1149
  br label %61, !dbg !1150

61:                                               ; preds = %29, %33, %11, %0, %48
  ret void, !dbg !1151
}

; Function Attrs: noimplicitfloat
declare !dbg !1152 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1155 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1158 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1161 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1171
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1171, ptr %2, !DIExpression(), !1182)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1188
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1189
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1189, ptr %4, !DIExpression(), !1190)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1192
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1193
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1193, ptr %6, !DIExpression(), !1194)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1197
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1198
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1198, ptr %8, !DIExpression(), !1199)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1201
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1202
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1202, ptr %10, !DIExpression(), !1203)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1207
    #dbg_value(ptr %0, !1165, !DIExpression(), !1208)
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1209
  %13 = and i32 %12, 8, !dbg !1210
    #dbg_value(i32 %13, !1166, !DIExpression(), !1208)
  %14 = and i32 %12, 4, !dbg !1211
    #dbg_value(i32 %14, !1167, !DIExpression(), !1208)
  %15 = and i32 %12, 2, !dbg !1212
    #dbg_value(i32 %15, !1168, !DIExpression(), !1208)
  %16 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1213
  %17 = and i32 %16, 512, !dbg !1214
    #dbg_value(i32 %17, !1169, !DIExpression(), !1208)
  %18 = and i32 %16, 1024, !dbg !1215
    #dbg_value(i32 %18, !1170, !DIExpression(), !1208)
  %19 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1216
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 168, !dbg !1218
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1218
  %22 = and i32 %21, 2, !dbg !1219
  %23 = icmp eq i32 %22, 0, !dbg !1220
  br i1 %23, label %298, label %24, !dbg !1221

24:                                               ; preds = %1
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 368, !dbg !1222
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1222
  %27 = and i32 %26, 4, !dbg !1223
  %28 = icmp eq i32 %27, 0, !dbg !1224
  br i1 %28, label %29, label %43, !dbg !1225

29:                                               ; preds = %24
    #dbg_assign(i1 poison, !1180, !DIExpression(), !1207, ptr %11, !DIExpression(), !1203)
    #dbg_value(i32 0, !1177, !DIExpression(), !1203)
    #dbg_value(i32 0, !1178, !DIExpression(), !1203)
    #dbg_value(ptr @.str.17, !1179, !DIExpression(), !1203)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !1226
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !1227
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 160, !dbg !1228
    #dbg_value(ptr addrspace(271) %30, !1181, !DIExpression(), !1203)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 372, !dbg !1229
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1230
  %33 = add nsw i32 %32, 1, !dbg !1231
  %34 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.5, i32 noundef %33) #6, !dbg !1232
  %35 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !1233
  call void @Flash_FindLabel(ptr noundef %35, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #6, !dbg !1234
  call void @Flash_ClipGotoLabel(ptr noundef %35, ptr noundef nonnull %10, ptr noundef nonnull @.str.17) #6, !dbg !1235
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !1236
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !1236
  %36 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1237
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 404, !dbg !1238
  store i32 1, ptr addrspace(271) %37, align 4, !dbg !1239
  %38 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1240
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 368, !dbg !1241
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1242
  %41 = or i32 %40, 4, !dbg !1243
  store i32 %41, ptr addrspace(271) %39, align 4, !dbg !1244
  %42 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1245
  br label %43, !dbg !1246

43:                                               ; preds = %29, %24
  %44 = phi ptr addrspace(271) [ %42, %29 ], [ %19, %24 ], !dbg !1245
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 400, !dbg !1247
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1248
  switch i32 %46, label %298 [
    i32 0, label %47
    i32 1, label %186
    i32 2, label %275
  ], !dbg !1249

47:                                               ; preds = %43
  %48 = icmp eq i32 %13, 0, !dbg !1250
  br i1 %48, label %91, label %49, !dbg !1251

49:                                               ; preds = %47
    #dbg_assign(i1 poison, !1180, !DIExpression(), !1201, ptr %9, !DIExpression(), !1199)
    #dbg_value(i32 0, !1177, !DIExpression(), !1199)
    #dbg_value(i32 0, !1178, !DIExpression(), !1199)
    #dbg_value(ptr @.str.18, !1179, !DIExpression(), !1199)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !1252
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !1253
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !1254
    #dbg_value(ptr addrspace(271) %50, !1181, !DIExpression(), !1199)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 372, !dbg !1255
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1256
  %53 = add nsw i32 %52, 1, !dbg !1257
  %54 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.5, i32 noundef %53) #6, !dbg !1258
  %55 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !1259
  call void @Flash_FindLabel(ptr noundef %55, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #6, !dbg !1260
  call void @Flash_ClipGotoLabel(ptr noundef %55, ptr noundef nonnull %8, ptr noundef nonnull @.str.18) #6, !dbg !1261
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !1262
  %56 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1263
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 372, !dbg !1265
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 400, !dbg !1266
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1266
  %60 = getelementptr inbounds i32, ptr addrspace(271) %57, i32 %59, !dbg !1263
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1267
  %62 = add nsw i32 %61, -1, !dbg !1268
  store i32 %62, ptr addrspace(271) %60, align 4, !dbg !1269
  %63 = icmp slt i32 %61, 1, !dbg !1270
  br i1 %63, label %64, label %70, !dbg !1271

64:                                               ; preds = %49
  %65 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1272
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 372, !dbg !1274
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 400, !dbg !1275
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !1275
  %69 = getelementptr inbounds i32, ptr addrspace(271) %66, i32 %68, !dbg !1272
  store i32 2, ptr addrspace(271) %69, align 4, !dbg !1276
  br label %70, !dbg !1277

70:                                               ; preds = %64, %49
    #dbg_assign(i1 poison, !1180, !DIExpression(), !1197, ptr %7, !DIExpression(), !1194)
    #dbg_value(i32 0, !1177, !DIExpression(), !1194)
    #dbg_value(i32 0, !1178, !DIExpression(), !1194)
    #dbg_value(ptr @.str.17, !1179, !DIExpression(), !1194)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1278
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !1279
  %71 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1280
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 160, !dbg !1281
    #dbg_value(ptr addrspace(271) %72, !1181, !DIExpression(), !1194)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 372, !dbg !1282
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !1283
  %75 = add nsw i32 %74, 1, !dbg !1284
  %76 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.5, i32 noundef %75) #6, !dbg !1285
  %77 = addrspacecast ptr addrspace(271) %72 to ptr, !dbg !1286
  call void @Flash_FindLabel(ptr noundef %77, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #6, !dbg !1287
  call void @Flash_ClipGotoLabel(ptr noundef %77, ptr noundef nonnull %6, ptr noundef nonnull @.str.17) #6, !dbg !1288
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !1289
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1289
  %78 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1290
  %79 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1291
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 372, !dbg !1292
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 400, !dbg !1293
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1293
  %83 = getelementptr inbounds i32, ptr addrspace(271) %80, i32 %82, !dbg !1291
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1291
  %85 = sext i32 %84 to i64, !dbg !1294
  %86 = getelementptr inbounds i32, ptr @gSimTopPlateVoice, i64 %85, !dbg !1294
  %87 = load i32, ptr %86, align 4, !dbg !1295
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 404, !dbg !1296
  store i32 %87, ptr addrspace(271) %88, align 4, !dbg !1297
  %89 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1298
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 428, !dbg !1299
  store i32 0, ptr addrspace(271) %90, align 4, !dbg !1300
  br label %298, !dbg !1301

91:                                               ; preds = %47
  %92 = icmp eq i32 %14, 0, !dbg !1302
  br i1 %92, label %135, label %93, !dbg !1303

93:                                               ; preds = %91
    #dbg_assign(i1 poison, !1180, !DIExpression(), !1192, ptr %5, !DIExpression(), !1190)
    #dbg_value(i32 0, !1177, !DIExpression(), !1190)
    #dbg_value(i32 0, !1178, !DIExpression(), !1190)
    #dbg_value(ptr @.str.18, !1179, !DIExpression(), !1190)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1304
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1305
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !1306
    #dbg_value(ptr addrspace(271) %94, !1181, !DIExpression(), !1190)
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 372, !dbg !1307
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1308
  %97 = add nsw i32 %96, 1, !dbg !1309
  %98 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.5, i32 noundef %97) #6, !dbg !1310
  %99 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1311
  call void @Flash_FindLabel(ptr noundef %99, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #6, !dbg !1312
  call void @Flash_ClipGotoLabel(ptr noundef %99, ptr noundef nonnull %4, ptr noundef nonnull @.str.18) #6, !dbg !1313
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1314
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1314
  %100 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1315
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 372, !dbg !1317
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 400, !dbg !1318
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !1318
  %104 = getelementptr inbounds i32, ptr addrspace(271) %101, i32 %103, !dbg !1315
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1319
  %106 = add nsw i32 %105, 1, !dbg !1320
  store i32 %106, ptr addrspace(271) %104, align 4, !dbg !1321
  %107 = icmp sgt i32 %105, 1, !dbg !1322
  br i1 %107, label %108, label %114, !dbg !1323

108:                                              ; preds = %93
  %109 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1324
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 372, !dbg !1326
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 400, !dbg !1327
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1327
  %113 = getelementptr inbounds i32, ptr addrspace(271) %110, i32 %112, !dbg !1324
  store i32 0, ptr addrspace(271) %113, align 4, !dbg !1328
  br label %114, !dbg !1329

114:                                              ; preds = %108, %93
    #dbg_assign(i1 poison, !1180, !DIExpression(), !1188, ptr %3, !DIExpression(), !1182)
    #dbg_value(i32 0, !1177, !DIExpression(), !1182)
    #dbg_value(i32 0, !1178, !DIExpression(), !1182)
    #dbg_value(ptr @.str.17, !1179, !DIExpression(), !1182)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1330
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1331
  %115 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1332
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 160, !dbg !1333
    #dbg_value(ptr addrspace(271) %116, !1181, !DIExpression(), !1182)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 372, !dbg !1334
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1335
  %119 = add nsw i32 %118, 1, !dbg !1336
  %120 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.5, i32 noundef %119) #6, !dbg !1337
  %121 = addrspacecast ptr addrspace(271) %116 to ptr, !dbg !1338
  call void @Flash_FindLabel(ptr noundef %121, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #6, !dbg !1339
  call void @Flash_ClipGotoLabel(ptr noundef %121, ptr noundef nonnull %2, ptr noundef nonnull @.str.17) #6, !dbg !1340
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1341
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1341
  %122 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1342
  %123 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1343
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 372, !dbg !1344
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 400, !dbg !1345
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !1345
  %127 = getelementptr inbounds i32, ptr addrspace(271) %124, i32 %126, !dbg !1343
  %128 = load i32, ptr addrspace(271) %127, align 4, !dbg !1343
  %129 = sext i32 %128 to i64, !dbg !1346
  %130 = getelementptr inbounds i32, ptr @gSimTopPlateVoice, i64 %129, !dbg !1346
  %131 = load i32, ptr %130, align 4, !dbg !1347
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 404, !dbg !1348
  store i32 %131, ptr addrspace(271) %132, align 4, !dbg !1349
  %133 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1350
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 428, !dbg !1351
  store i32 0, ptr addrspace(271) %134, align 4, !dbg !1352
  br label %298, !dbg !1353

135:                                              ; preds = %91
  %136 = icmp eq i32 %17, 0, !dbg !1354
  br i1 %136, label %164, label %137, !dbg !1356

137:                                              ; preds = %135
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 372, !dbg !1357
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1359
  switch i32 %139, label %160 [
    i32 0, label %140
    i32 1, label %150
    i32 2, label %154
  ], !dbg !1360

140:                                              ; preds = %137
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 368, !dbg !1361
  %142 = load i32, ptr addrspace(271) %141, align 4, !dbg !1363
  %143 = or i32 %142, 1, !dbg !1364
  store i32 %143, ptr addrspace(271) %141, align 4, !dbg !1365
  %144 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1366
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 368, !dbg !1367
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !1368
  %147 = or i32 %146, 2, !dbg !1369
  store i32 %147, ptr addrspace(271) %145, align 4, !dbg !1370
  %148 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1371
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 396, !dbg !1372
  store i32 15, ptr addrspace(271) %149, align 4, !dbg !1373
  br label %160, !dbg !1374

150:                                              ; preds = %137
  store i32 1, ptr addrspace(271) %45, align 4, !dbg !1375
  %151 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1376
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 160, !dbg !1377
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !1378
  call void @Flash_GotoLabel(ptr noundef %153, ptr noundef nonnull @.str.19, i32 noundef 1) #6, !dbg !1379
  br label %160, !dbg !1380

154:                                              ; preds = %137
  store i32 2, ptr addrspace(271) %45, align 4, !dbg !1381
  %155 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1382
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 448, !dbg !1383
  store i32 0, ptr addrspace(271) %156, align 4, !dbg !1384
  %157 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1385
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 160, !dbg !1386
  %159 = addrspacecast ptr addrspace(271) %158 to ptr, !dbg !1387
  call void @Flash_GotoLabel(ptr noundef %159, ptr noundef nonnull @.str.20, i32 noundef 1) #6, !dbg !1388
  br label %160, !dbg !1389

160:                                              ; preds = %137, %154, %150, %140
  call void @Voice_StopWithLip() #6, !dbg !1390
  %161 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1391
  %162 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1392
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 428, !dbg !1393
  store i32 0, ptr addrspace(271) %163, align 4, !dbg !1394
  br label %298, !dbg !1395

164:                                              ; preds = %135
  %165 = icmp eq i32 %18, 0, !dbg !1396
  br i1 %165, label %171, label %166, !dbg !1398

166:                                              ; preds = %164
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1399
  store i32 0, ptr %0, align 4, !dbg !1401
  %167 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1402
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 160, !dbg !1403
  %169 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !1404
  call void @Flash_GotoLabel(ptr noundef %169, ptr noundef nonnull @.str.21, i32 noundef 1) #6, !dbg !1405
  %170 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !1406
  br label %298, !dbg !1407

171:                                              ; preds = %164
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 428, !dbg !1408
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !1410
  %174 = add nsw i32 %173, 1, !dbg !1411
  store i32 %174, ptr addrspace(271) %172, align 4, !dbg !1412
  %175 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1413
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 428, !dbg !1415
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1415
  %178 = icmp eq i32 %177, 3600, !dbg !1416
  br i1 %178, label %179, label %298, !dbg !1417

179:                                              ; preds = %171
  store i32 0, ptr addrspace(271) %176, align 4, !dbg !1418
  %180 = call i32 @Rand_Range(i32 noundef 2) #6, !dbg !1420
  %181 = zext i32 %180 to i64, !dbg !1421
  %182 = getelementptr inbounds nuw i32, ptr @gSimTopIdleVoice, i64 %181, !dbg !1421
  %183 = load i32, ptr %182, align 4, !dbg !1422
  %184 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1423
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 404, !dbg !1424
  store i32 %183, ptr addrspace(271) %185, align 4, !dbg !1425
  br label %298, !dbg !1426

186:                                              ; preds = %43
  %187 = icmp eq i32 %13, 0, !dbg !1427
  br i1 %187, label %205, label %188, !dbg !1429

188:                                              ; preds = %186
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 440, !dbg !1430
  %190 = load i32, ptr addrspace(271) %189, align 4, !dbg !1430
  %191 = icmp eq i32 %190, 0, !dbg !1431
  br i1 %191, label %205, label %192, !dbg !1432

192:                                              ; preds = %188
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !1433
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !1435
  call void @Flash_GotoLabel(ptr noundef %194, ptr noundef nonnull @.str.22, i32 noundef 1) #6, !dbg !1436
  %195 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1437
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 440, !dbg !1438
  %197 = load i32, ptr addrspace(271) %196, align 4, !dbg !1439
  %198 = add nsw i32 %197, -1, !dbg !1440
  store i32 %198, ptr addrspace(271) %196, align 4, !dbg !1441
  %199 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1442
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 440, !dbg !1443
  %201 = load i32, ptr addrspace(271) %200, align 4, !dbg !1443
  %202 = add nsw i32 %201, 5, !dbg !1444
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 444, !dbg !1445
  store i32 %202, ptr addrspace(271) %203, align 4, !dbg !1446
  %204 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1447
  br label %298, !dbg !1448

205:                                              ; preds = %188, %186
  %206 = icmp eq i32 %14, 0, !dbg !1449
  br i1 %206, label %268, label %207, !dbg !1451

207:                                              ; preds = %205
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 440, !dbg !1452
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !1452
  %210 = add nsw i32 %209, 5, !dbg !1453
    #dbg_value(i32 0, !1454, !DIExpression(), !1459)
  %211 = load ptr addrspace(271), ptr @gSaveData, align 4
    #dbg_value(i32 0, !1454, !DIExpression(), !1459)
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 532, !dbg !1461
  %213 = load i32, ptr addrspace(271) %212, align 4, !dbg !1461
  %214 = icmp sgt i32 %213, 0, !dbg !1462
  br i1 %214, label %215, label %252, !dbg !1463

215:                                              ; preds = %207
    #dbg_value(i32 1, !1454, !DIExpression(), !1459)
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 544, !dbg !1461
  %217 = load i32, ptr addrspace(271) %216, align 4, !dbg !1461
  %218 = icmp sgt i32 %217, 0, !dbg !1462
  br i1 %218, label %219, label %252, !dbg !1464

219:                                              ; preds = %215
    #dbg_value(i32 2, !1454, !DIExpression(), !1459)
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 556, !dbg !1461
  %221 = load i32, ptr addrspace(271) %220, align 4, !dbg !1461
  %222 = icmp sgt i32 %221, 0, !dbg !1462
  br i1 %222, label %223, label %252, !dbg !1465

223:                                              ; preds = %219
    #dbg_value(i32 3, !1454, !DIExpression(), !1459)
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 568, !dbg !1461
  %225 = load i32, ptr addrspace(271) %224, align 4, !dbg !1461
  %226 = icmp sgt i32 %225, 0, !dbg !1462
  br i1 %226, label %227, label %252, !dbg !1466

227:                                              ; preds = %223
    #dbg_value(i32 4, !1454, !DIExpression(), !1459)
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 580, !dbg !1461
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !1461
  %230 = icmp sgt i32 %229, 0, !dbg !1462
  br i1 %230, label %231, label %252, !dbg !1467

231:                                              ; preds = %227
    #dbg_value(i32 5, !1454, !DIExpression(), !1459)
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 592, !dbg !1461
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !1461
  %234 = icmp sgt i32 %233, 0, !dbg !1462
  br i1 %234, label %235, label %252, !dbg !1468

235:                                              ; preds = %231
    #dbg_value(i32 6, !1454, !DIExpression(), !1459)
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 604, !dbg !1461
  %237 = load i32, ptr addrspace(271) %236, align 4, !dbg !1461
  %238 = icmp sgt i32 %237, 0, !dbg !1462
  br i1 %238, label %239, label %252, !dbg !1469

239:                                              ; preds = %235
    #dbg_value(i32 7, !1454, !DIExpression(), !1459)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 616, !dbg !1461
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !1461
  %242 = icmp sgt i32 %241, 0, !dbg !1462
  br i1 %242, label %243, label %252, !dbg !1470

243:                                              ; preds = %239
    #dbg_value(i32 8, !1454, !DIExpression(), !1459)
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 628, !dbg !1461
  %245 = load i32, ptr addrspace(271) %244, align 4, !dbg !1461
  %246 = icmp sgt i32 %245, 0, !dbg !1462
  br i1 %246, label %247, label %252, !dbg !1471

247:                                              ; preds = %243
    #dbg_value(i32 9, !1454, !DIExpression(), !1459)
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 640, !dbg !1461
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !1461
  %250 = icmp sgt i32 %249, 0, !dbg !1462
  %251 = select i1 %250, i32 10, i32 9, !dbg !1472
  br label %252, !dbg !1472

252:                                              ; preds = %207, %215, %219, %223, %227, %231, %235, %239, %243, %247
  %253 = phi i32 [ 5, %231 ], [ 0, %207 ], [ 1, %215 ], [ %251, %247 ], [ 2, %219 ], [ 7, %239 ], [ 3, %223 ], [ 8, %243 ], [ 4, %227 ], [ 6, %235 ], !dbg !1459
  %254 = icmp slt i32 %210, %253, !dbg !1473
  br i1 %254, label %255, label %268, !dbg !1474

255:                                              ; preds = %252
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 160, !dbg !1475
  %257 = addrspacecast ptr addrspace(271) %256 to ptr, !dbg !1477
  call void @Flash_GotoLabel(ptr noundef %257, ptr noundef nonnull @.str.23, i32 noundef 1) #6, !dbg !1478
  %258 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1479
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 440, !dbg !1480
  %260 = load i32, ptr addrspace(271) %259, align 4, !dbg !1481
  %261 = add nsw i32 %260, 1, !dbg !1482
  store i32 %261, ptr addrspace(271) %259, align 4, !dbg !1483
  %262 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1484
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 440, !dbg !1485
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !1485
  %265 = add nsw i32 %264, -1, !dbg !1486
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 444, !dbg !1487
  store i32 %265, ptr addrspace(271) %266, align 4, !dbg !1488
  %267 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1489
  br label %298, !dbg !1490

268:                                              ; preds = %252, %205
  %269 = icmp eq i32 %18, 0, !dbg !1491
  br i1 %269, label %298, label %270, !dbg !1493

270:                                              ; preds = %268
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !1494
  %271 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1496
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %271, i32 160, !dbg !1497
  %273 = addrspacecast ptr addrspace(271) %272 to ptr, !dbg !1498
  call void @Flash_GotoLabel(ptr noundef %273, ptr noundef nonnull @.str.24, i32 noundef 1) #6, !dbg !1499
  %274 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !1500
  br label %298, !dbg !1501

275:                                              ; preds = %43
  %276 = icmp ne i32 %17, 0, !dbg !1502
  %277 = icmp ne i32 %15, 0
  %278 = select i1 %276, i1 true, i1 %277, !dbg !1504
  br i1 %278, label %279, label %291, !dbg !1504

279:                                              ; preds = %275
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 448, !dbg !1505
  %281 = load i32, ptr addrspace(271) %280, align 4, !dbg !1505
  %282 = icmp slt i32 %281, 10, !dbg !1508
  br i1 %282, label %283, label %285, !dbg !1509

283:                                              ; preds = %279
  %284 = add nsw i32 %281, 1, !dbg !1510
  store i32 %284, ptr addrspace(271) %280, align 4, !dbg !1512
  br label %289, !dbg !1513

285:                                              ; preds = %279
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !1514
  %286 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1516
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 160, !dbg !1517
  %288 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !1518
  call void @Flash_GotoLabel(ptr noundef %288, ptr noundef nonnull @.str.25, i32 noundef 1) #6, !dbg !1519
  br label %289

289:                                              ; preds = %285, %283
  %290 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1520
  br label %298, !dbg !1521

291:                                              ; preds = %275
  %292 = icmp eq i32 %18, 0, !dbg !1522
  br i1 %292, label %298, label %293, !dbg !1524

293:                                              ; preds = %291
  store i32 0, ptr addrspace(271) %45, align 4, !dbg !1525
  %294 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1527
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 160, !dbg !1528
  %296 = addrspacecast ptr addrspace(271) %295 to ptr, !dbg !1529
  call void @Flash_GotoLabel(ptr noundef %296, ptr noundef nonnull @.str.25, i32 noundef 1) #6, !dbg !1530
  %297 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !1531
  br label %298, !dbg !1532

298:                                              ; preds = %43, %114, %166, %179, %171, %160, %70, %255, %270, %268, %192, %291, %293, %289, %1
  ret void, !dbg !1533
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimTop_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1173 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1534
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1534, ptr %4, !DIExpression(), !1535)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1536
    #dbg_assign(i1 poison, !1180, !DIExpression(), !1536, ptr %5, !DIExpression(), !1535)
    #dbg_value(i32 %0, !1177, !DIExpression(), !1535)
    #dbg_value(i32 %1, !1178, !DIExpression(), !1535)
    #dbg_value(ptr %2, !1179, !DIExpression(), !1535)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1537
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1538
  %6 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1539
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 160, !dbg !1540
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1541
    #dbg_value(ptr addrspace(271) %8, !1181, !DIExpression(), !1535)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 372, !dbg !1542
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %1, !dbg !1543
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1543
  %12 = add nsw i32 %11, 1, !dbg !1544
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.5, i32 noundef %12) #6, !dbg !1545
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1546
  call void @Flash_FindLabel(ptr noundef %14, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #6, !dbg !1547
  call void @Flash_ClipGotoLabel(ptr noundef %14, ptr noundef nonnull %4, ptr noundef %2) #6, !dbg !1548
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1549
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1549
  ret void, !dbg !1550
}

; Function Attrs: noimplicitfloat
declare !dbg !1551 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1554 dso_local void @Voice_StopWithLip() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1555 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1558 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1561 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @SimTop_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1564 {
  %2 = alloca i32, align 4, !DIAssignID !1686
    #dbg_assign(i1 poison, !1567, !DIExpression(), !1686, ptr %2, !DIExpression(), !1687)
  %3 = alloca %struct.SimDragonView, align 4, !DIAssignID !1688
    #dbg_assign(i1 poison, !1573, !DIExpression(), !1688, ptr %3, !DIExpression(), !1689)
  %4 = alloca %struct.Mission100View, align 4, !DIAssignID !1690
    #dbg_assign(i1 poison, !1643, !DIExpression(), !1690, ptr %4, !DIExpression(), !1691)
    #dbg_value(i32 %0, !1566, !DIExpression(), !1687)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1692
  store i32 1, ptr %2, align 4, !dbg !1693, !DIAssignID !1694
    #dbg_assign(i32 1, !1567, !DIExpression(), !1694, ptr %2, !DIExpression(), !1687)
  tail call void @SimTop_Init(i32 noundef %0) #7, !dbg !1695
  %5 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1696
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 648, !dbg !1697
  %7 = load i8, ptr addrspace(271) %6, align 4, !dbg !1697
  %8 = zext i8 %7 to i32, !dbg !1698
  tail call void @Port_DragonHub(i32 noundef %8) #6, !dbg !1699
  %9 = tail call i32 @Port_DragonHasSave() #6, !dbg !1700
  %10 = icmp eq i32 %9, 0, !dbg !1700
  %11 = zext i1 %10 to i32, !dbg !1701
    #dbg_value(i32 %11, !1568, !DIExpression(), !1687)
    #dbg_value(i32 0, !1569, !DIExpression(), !1687)
    #dbg_value(i32 0, !1570, !DIExpression(), !1687)
    #dbg_value(i32 0, !1571, !DIExpression(), !1687)
    #dbg_value(i32 1, !1572, !DIExpression(), !1687)
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1702
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %13 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %15 = getelementptr inbounds nuw i8, ptr %4, i64 112
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 132
  %20 = getelementptr inbounds nuw i8, ptr %4, i64 72
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 52
  %22 = getelementptr inbounds nuw i8, ptr %4, i64 32
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %24 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %25 = getelementptr inbounds nuw i8, ptr %3, i64 8
    #dbg_value(i32 %11, !1568, !DIExpression(), !1687)
    #dbg_value(i32 0, !1569, !DIExpression(), !1687)
    #dbg_value(i32 0, !1570, !DIExpression(), !1687)
    #dbg_value(i32 0, !1571, !DIExpression(), !1687)
    #dbg_value(i32 1, !1572, !DIExpression(), !1687)
  br label %26, !dbg !1703

26:                                               ; preds = %108, %1
  %27 = phi i32 [ %11, %1 ], [ %112, %108 ]
  %28 = phi i32 [ 0, %1 ], [ %111, %108 ]
  %29 = phi i32 [ 0, %1 ], [ %110, %108 ]
  %30 = phi i32 [ 1, %1 ], [ %109, %108 ]
  call void @Gfx_BeginFrame() #6, !dbg !1704
  call void @Pad_Update() #6, !dbg !1705
  call void @Snd_Update() #6, !dbg !1706
  call void @ColorFade_Update() #6, !dbg !1707
    #dbg_value(i32 %27, !1568, !DIExpression(), !1687)
    #dbg_value(i32 %28, !1569, !DIExpression(), !1687)
    #dbg_value(i32 %29, !1570, !DIExpression(), !1687)
    #dbg_value(i32 %30, !1572, !DIExpression(), !1687)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1708
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(1428) %25, i8 0, i64 1428, i1 false), !dbg !1709, !DIAssignID !1710
    #dbg_assign(i8 0, !1573, !DIExpression(), !1710, ptr %3, !DIExpression(), !1689)
    #dbg_assign(i8 0, !1573, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1711, ptr poison, !DIExpression(), !1689)
  store i32 7, ptr %3, align 4, !dbg !1712, !DIAssignID !1713
    #dbg_assign(i32 7, !1573, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1713, ptr %3, !DIExpression(), !1689)
  store i32 %28, ptr %23, align 4, !dbg !1714, !DIAssignID !1715
    #dbg_assign(i32 %28, !1573, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1715, ptr %23, !DIExpression(), !1689)
  %31 = icmp eq i32 %28, 2, !dbg !1716
  %32 = select i1 %31, i32 %29, i32 %27, !dbg !1717
  store i32 %32, ptr %24, align 4, !dbg !1718, !DIAssignID !1719
    #dbg_assign(i32 %32, !1573, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1719, ptr %24, !DIExpression(), !1689)
  call void @Port_SimDragonPublish(ptr noundef nonnull %3) #6, !dbg !1720
  call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !1721
  call void @Dma_Flush() #6, !dbg !1722
  call void @File_Stub264D90() #6, !dbg !1723
  %33 = icmp eq i32 %30, 0, !dbg !1724
  %34 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1689
  br i1 %33, label %38, label %35, !dbg !1726

35:                                               ; preds = %26
  %36 = lshr i32 %34, 9, !dbg !1727
  %37 = and i32 %36, 1, !dbg !1727
    #dbg_value(i32 %37, !1572, !DIExpression(), !1687)
  br label %108, !dbg !1730, !llvm.loop !1731

38:                                               ; preds = %26
    #dbg_value(i32 %34, !1640, !DIExpression(), !1689)
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1734
    #dbg_value(i32 %39, !1641, !DIExpression(), !1689)
  %40 = and i32 %39, 8, !dbg !1735
  %41 = icmp eq i32 %40, 0, !dbg !1736
  %42 = lshr i32 %39, 2, !dbg !1737
  %43 = and i32 %42, 1, !dbg !1737
  %44 = select i1 %41, i32 %43, i32 -1, !dbg !1737
    #dbg_value(i32 %44, !1642, !DIExpression(), !1689)
  %45 = freeze i32 %44, !dbg !1738
  %46 = icmp eq i32 %28, 0, !dbg !1742
  %47 = icmp ne i32 %45, 0
  %48 = and i1 %46, %47, !dbg !1743
  br i1 %48, label %49, label %62, !dbg !1743

49:                                               ; preds = %38
  %50 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !1744
  %51 = add i32 %27, 5, !dbg !1745
  %52 = add i32 %51, %45, !dbg !1746
  %53 = urem i32 %52, 5, !dbg !1747
    #dbg_value(i32 %53, !1568, !DIExpression(), !1687)
  %54 = icmp eq i32 %53, 0, !dbg !1748
  br i1 %54, label %55, label %71, !dbg !1749

55:                                               ; preds = %49
  %56 = call i32 @Port_DragonHasSave() #6, !dbg !1750
  %57 = icmp eq i32 %56, 0, !dbg !1751
  br i1 %57, label %58, label %71, !dbg !1752

58:                                               ; preds = %55
  %59 = add nsw i32 %45, 5, !dbg !1738
  %60 = icmp ugt i32 %45, -6, !dbg !1753
  %61 = select i1 %60, i32 %59, i32 %45, !dbg !1753
    #dbg_value(i32 %61, !1568, !DIExpression(), !1687)
  br label %71, !dbg !1754

62:                                               ; preds = %38
    #dbg_value(i32 %27, !1568, !DIExpression(), !1687)
  %63 = and i1 %31, %47, !dbg !1755
  br i1 %63, label %64, label %71, !dbg !1755

64:                                               ; preds = %62
  %65 = add nsw i32 %45, %29, !dbg !1757
    #dbg_value(i32 %65, !1570, !DIExpression(), !1687)
  %66 = call i32 @llvm.smax.i32(i32 %65, i32 0), !dbg !1759
    #dbg_value(i32 %66, !1570, !DIExpression(), !1687)
  %67 = call i32 @Port_DragonLastRow() #6, !dbg !1761
  %68 = icmp sgt i32 %66, %67, !dbg !1763
  br i1 %68, label %69, label %71, !dbg !1764

69:                                               ; preds = %64
  %70 = call i32 @Port_DragonLastRow() #6, !dbg !1765
    #dbg_value(i32 %70, !1570, !DIExpression(), !1687)
  br label %71, !dbg !1766

71:                                               ; preds = %58, %55, %49, %64, %69, %62
  %72 = phi i32 [ %27, %69 ], [ %27, %64 ], [ %27, %62 ], [ %53, %49 ], [ %61, %58 ], [ 0, %55 ]
  %73 = phi i32 [ %70, %69 ], [ %66, %64 ], [ %29, %62 ], [ %29, %49 ], [ %29, %58 ], [ %29, %55 ], !dbg !1687
    #dbg_value(i32 %73, !1570, !DIExpression(), !1687)
  %74 = freeze i32 %72, !dbg !1767
  %75 = and i32 %34, 1024, !dbg !1768
  %76 = icmp eq i32 %75, 0, !dbg !1770
  br i1 %76, label %79, label %77, !dbg !1771

77:                                               ; preds = %71
  %78 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #6, !dbg !1772
  br i1 %46, label %106, label %108, !dbg !1774

79:                                               ; preds = %71
  %80 = and i32 %34, 512, !dbg !1776
  %81 = icmp eq i32 %80, 0, !dbg !1778
  %82 = add i32 %28, -1
  %83 = icmp ult i32 %82, 2
  %84 = select i1 %81, i1 true, i1 %83, !dbg !1779
  br i1 %84, label %108, label %85, !dbg !1779

85:                                               ; preds = %79
  %86 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !1780
  %87 = icmp sgt i32 %74, 2
  %88 = and i1 %46, %87, !dbg !1781
  br i1 %88, label %89, label %91, !dbg !1781

89:                                               ; preds = %85
  %90 = add nsw i32 %74, -2, !dbg !1783
    #dbg_value(i32 %90, !1569, !DIExpression(), !1687)
    #dbg_value(i32 0, !1570, !DIExpression(), !1687)
  br label %108, !dbg !1785, !llvm.loop !1731

91:                                               ; preds = %85
  %92 = icmp eq i32 %74, 2
  %93 = and i1 %46, %92, !dbg !1786
  br i1 %93, label %94, label %95, !dbg !1786

94:                                               ; preds = %91
    #dbg_value(i32 1, !1571, !DIExpression(), !1687)
  call void @Port_DragonMode(i32 noundef 0) #6, !dbg !1788
  call void @Port_SimDragonPublish(ptr noundef null) #6, !dbg !1790
    #dbg_value(i32 %112, !1568, !DIExpression(), !1687)
    #dbg_value(i32 %111, !1569, !DIExpression(), !1687)
    #dbg_value(i32 %110, !1570, !DIExpression(), !1687)
    #dbg_value(i32 poison, !1571, !DIExpression(), !1687)
    #dbg_value(i32 %109, !1572, !DIExpression(), !1687)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1791
  br label %113, !dbg !1792

95:                                               ; preds = %91
  %96 = icmp eq i32 %74, 1
  %97 = and i1 %46, %96, !dbg !1793
  br i1 %97, label %98, label %101, !dbg !1793

98:                                               ; preds = %95
  %99 = call i32 @Port_DragonHasSave() #6, !dbg !1795
  %100 = icmp eq i32 %99, 0, !dbg !1796
  br i1 %100, label %104, label %108, !dbg !1797

101:                                              ; preds = %95
  %102 = icmp eq i32 %74, 0, !dbg !1767
  %103 = select i1 %102, i32 2, i32 1, !dbg !1798
  br label %104, !dbg !1798

104:                                              ; preds = %98, %101
  %105 = phi i32 [ %103, %101 ], [ 1, %98 ], !dbg !1798
  call void @Port_DragonMode(i32 noundef %105) #6, !dbg !1799
    #dbg_assign(i32 %105, !1567, !DIExpression(), !1800, ptr %2, !DIExpression(), !1687)
  br label %106, !dbg !1801

106:                                              ; preds = %77, %104
  %107 = phi i32 [ %105, %104 ], [ 0, %77 ], !dbg !1689
  store i32 %107, ptr %2, align 4, !dbg !1689, !DIAssignID !1800
    #dbg_value(i32 poison, !1568, !DIExpression(), !1687)
    #dbg_value(i32 poison, !1569, !DIExpression(), !1687)
    #dbg_value(i32 poison, !1570, !DIExpression(), !1687)
    #dbg_value(i32 poison, !1571, !DIExpression(), !1687)
    #dbg_value(i32 poison, !1572, !DIExpression(), !1687)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1791
  br label %284

108:                                              ; preds = %89, %77, %79, %98, %35
  %109 = phi i32 [ %37, %35 ], [ 0, %98 ], [ 0, %89 ], [ 0, %79 ], [ 0, %77 ], !dbg !1802
  %110 = phi i32 [ %29, %35 ], [ %73, %98 ], [ 0, %89 ], [ %73, %79 ], [ %73, %77 ], !dbg !1687
  %111 = phi i32 [ %28, %35 ], [ 3, %98 ], [ %90, %89 ], [ %28, %79 ], [ 0, %77 ], !dbg !1687
  %112 = phi i32 [ %27, %35 ], [ 1, %98 ], [ %74, %89 ], [ %74, %79 ], [ %74, %77 ], !dbg !1687
    #dbg_value(i32 %112, !1568, !DIExpression(), !1687)
    #dbg_value(i32 %111, !1569, !DIExpression(), !1687)
    #dbg_value(i32 %110, !1570, !DIExpression(), !1687)
    #dbg_value(i32 poison, !1571, !DIExpression(), !1687)
    #dbg_value(i32 %109, !1572, !DIExpression(), !1687)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1791
  br label %26, !dbg !1792

113:                                              ; preds = %278, %94
  call void @Gfx_BeginFrame() #6, !dbg !1704
  call void @Pad_Update() #6, !dbg !1705
  call void @Snd_Update() #6, !dbg !1706
  call void @ColorFade_Update() #6, !dbg !1707
  %114 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1803
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 20, !dbg !1805
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1805
  %117 = and i32 %116, 256, !dbg !1806
  %118 = icmp eq i32 %117, 0, !dbg !1807
  br i1 %118, label %119, label %131, !dbg !1808

119:                                              ; preds = %113
  %120 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1809
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 396, !dbg !1810
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1810
  %123 = icmp sgt i32 %122, 0, !dbg !1811
  br i1 %123, label %124, label %127, !dbg !1812

124:                                              ; preds = %119
  %125 = add nsw i32 %122, -1, !dbg !1813
  store i32 %125, ptr addrspace(271) %121, align 4, !dbg !1814
  %126 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1815
  br label %127, !dbg !1816

127:                                              ; preds = %124, %119
  %128 = phi ptr addrspace(271) [ %120, %119 ], [ %126, %124 ], !dbg !1815
    #dbg_value(i32 poison, !1065, !DIExpression(), !1817)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 160, !dbg !1818
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !1819
  call void @Flash_Advance(ptr noundef %130) #6, !dbg !1820
  br label %131, !dbg !1821

131:                                              ; preds = %113, %127
  call void @SimTop_UpdateVoice() #7, !dbg !1822
  call void @SimTop_Draw() #7, !dbg !1823
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1824
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(3116) %4, i8 0, i64 3116, i1 false), !dbg !1825, !DIAssignID !1826
    #dbg_assign(i8 0, !1643, !DIExpression(), !1826, ptr %4, !DIExpression(), !1691)
  store i32 1, ptr %12, align 4, !dbg !1827, !DIAssignID !1828
    #dbg_assign(i32 1, !1643, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1828, ptr %12, !DIExpression(), !1691)
  %132 = call i32 @Voice_GetStat(i32 noundef 0) #6, !dbg !1829
  %133 = icmp eq i32 %132, 5, !dbg !1831
  %134 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1832
  br i1 %133, label %139, label %135, !dbg !1833

135:                                              ; preds = %131
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 416, !dbg !1834
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1834
  %138 = add nsw i32 %137, 1, !dbg !1835
  store i32 %138, ptr %4, align 4, !dbg !1836, !DIAssignID !1837
    #dbg_assign(i32 %138, !1643, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1837, ptr %4, !DIExpression(), !1691)
  br label %139, !dbg !1838

139:                                              ; preds = %135, %131
  store i32 2, ptr %13, align 4, !dbg !1839, !DIAssignID !1840
    #dbg_assign(i32 2, !1643, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1840, ptr %13, !DIExpression(), !1691)
  store i32 1, ptr %14, align 4, !dbg !1841, !DIAssignID !1842
    #dbg_assign(i32 1, !1643, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1842, ptr %14, !DIExpression(), !1691)
  store i32 3, ptr %15, align 4, !dbg !1843, !DIAssignID !1844
    #dbg_assign(i32 3, !1643, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1844, ptr %15, !DIExpression(), !1691)
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 372, !dbg !1845
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1846
  store i32 %141, ptr %16, align 4, !dbg !1847, !DIAssignID !1848
    #dbg_assign(i32 %141, !1643, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1848, ptr %16, !DIExpression(), !1691)
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 400, !dbg !1849
  %143 = load i32, ptr addrspace(271) %142, align 4, !dbg !1850
  store i32 %143, ptr %17, align 4, !dbg !1851, !DIAssignID !1852
    #dbg_assign(i32 %143, !1643, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1852, ptr %17, !DIExpression(), !1691)
  switch i32 %143, label %244 [
    i32 1, label %144
    i32 2, label %218
  ], !dbg !1853

144:                                              ; preds = %139
    #dbg_value(i32 0, !1454, !DIExpression(), !1854)
  %145 = load ptr addrspace(271), ptr @gSaveData, align 4
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 532, !dbg !1856
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1856
  %148 = icmp sgt i32 %147, 0, !dbg !1857
  br i1 %148, label %149, label %186, !dbg !1858

149:                                              ; preds = %144
    #dbg_value(i32 1, !1454, !DIExpression(), !1854)
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 544, !dbg !1856
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1856
  %152 = icmp sgt i32 %151, 0, !dbg !1857
  br i1 %152, label %153, label %186, !dbg !1859

153:                                              ; preds = %149
    #dbg_value(i32 2, !1454, !DIExpression(), !1854)
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 556, !dbg !1856
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1856
  %156 = icmp sgt i32 %155, 0, !dbg !1857
  br i1 %156, label %157, label %186, !dbg !1860

157:                                              ; preds = %153
    #dbg_value(i32 3, !1454, !DIExpression(), !1854)
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 568, !dbg !1856
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1856
  %160 = icmp sgt i32 %159, 0, !dbg !1857
  br i1 %160, label %161, label %186, !dbg !1861

161:                                              ; preds = %157
    #dbg_value(i32 4, !1454, !DIExpression(), !1854)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 580, !dbg !1856
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !1856
  %164 = icmp sgt i32 %163, 0, !dbg !1857
  br i1 %164, label %165, label %186, !dbg !1862

165:                                              ; preds = %161
    #dbg_value(i32 5, !1454, !DIExpression(), !1854)
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 592, !dbg !1856
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1856
  %168 = icmp sgt i32 %167, 0, !dbg !1857
  br i1 %168, label %169, label %186, !dbg !1863

169:                                              ; preds = %165
    #dbg_value(i32 6, !1454, !DIExpression(), !1854)
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 604, !dbg !1856
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1856
  %172 = icmp sgt i32 %171, 0, !dbg !1857
  br i1 %172, label %173, label %186, !dbg !1864

173:                                              ; preds = %169
    #dbg_value(i32 7, !1454, !DIExpression(), !1854)
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 616, !dbg !1856
  %175 = load i32, ptr addrspace(271) %174, align 4, !dbg !1856
  %176 = icmp sgt i32 %175, 0, !dbg !1857
  br i1 %176, label %177, label %186, !dbg !1865

177:                                              ; preds = %173
    #dbg_value(i32 8, !1454, !DIExpression(), !1854)
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 628, !dbg !1856
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !1856
  %180 = icmp sgt i32 %179, 0, !dbg !1857
  br i1 %180, label %181, label %186, !dbg !1866

181:                                              ; preds = %177
    #dbg_value(i32 9, !1454, !DIExpression(), !1854)
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 640, !dbg !1856
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !1856
  %184 = icmp sgt i32 %183, 0, !dbg !1857
  %185 = select i1 %184, i32 10, i32 9, !dbg !1867
  br label %186, !dbg !1867

186:                                              ; preds = %144, %149, %153, %157, %161, %165, %169, %173, %177, %181
  %187 = phi i32 [ 5, %165 ], [ 0, %144 ], [ 1, %149 ], [ %185, %181 ], [ 2, %153 ], [ 7, %173 ], [ 3, %157 ], [ 8, %177 ], [ 4, %161 ], [ 6, %169 ], !dbg !1854
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 440, !dbg !1868
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !1868
  %190 = sub nsw i32 %187, %189, !dbg !1869
    #dbg_value(i32 %190, !1678, !DIExpression(), !1870)
  %191 = call i32 @llvm.smin.i32(i32 %190, i32 5), !dbg !1871
  store i32 %191, ptr %15, align 4, !dbg !1872, !DIAssignID !1873
    #dbg_assign(i32 %191, !1643, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1873, ptr %15, !DIExpression(), !1691)
  %192 = load i32, ptr addrspace(271) %188, align 4, !dbg !1874
  store i32 %192, ptr %18, align 4, !dbg !1875, !DIAssignID !1876
    #dbg_assign(i32 %192, !1643, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1876, ptr %18, !DIExpression(), !1691)
  %193 = icmp sgt i32 %190, 5, !dbg !1877
  %194 = select i1 %193, i32 2, i32 1, !dbg !1878
  store i32 %194, ptr %14, align 4, !dbg !1879, !DIAssignID !1880
    #dbg_assign(i32 %194, !1643, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1880, ptr %14, !DIExpression(), !1691)
    #dbg_value(i32 0, !1681, !DIExpression(), !1870)
  %195 = icmp sgt i32 %190, 0, !dbg !1881
  br i1 %195, label %196, label %244, !dbg !1882

196:                                              ; preds = %186
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 528
  br label %198, !dbg !1882

198:                                              ; preds = %196, %198
  %199 = phi i64 [ 0, %196 ], [ %214, %198 ]
    #dbg_value(i64 %199, !1681, !DIExpression(), !1870)
  %200 = load i32, ptr addrspace(271) %188, align 4, !dbg !1883
  %201 = getelementptr %struct.SimRankRec, ptr addrspace(271) %197, i32 %200, !dbg !1884
  %202 = trunc nuw nsw i64 %199 to i32, !dbg !1884
  %203 = getelementptr %struct.SimRankRec, ptr addrspace(271) %201, i32 %202, !dbg !1884
    #dbg_value(ptr addrspace(271) %203, !1682, !DIExpression(), !1885)
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !1886
  %205 = getelementptr inbounds nuw i32, ptr %20, i64 %199, !dbg !1887
  store i32 %204, ptr %205, align 4, !dbg !1888
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !1889
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !1889
  %208 = mul nsw i32 %207, 100, !dbg !1890
  %209 = getelementptr inbounds nuw i32, ptr %21, i64 %199, !dbg !1891
  store i32 %208, ptr %209, align 4, !dbg !1892
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 8, !dbg !1893
  %211 = load i8, ptr addrspace(271) %210, align 4, !dbg !1894
  %212 = zext i8 %211 to i32, !dbg !1895
  %213 = getelementptr inbounds nuw i32, ptr %22, i64 %199, !dbg !1896
  store i32 %212, ptr %213, align 4, !dbg !1897
  %214 = add nuw nsw i64 %199, 1, !dbg !1898
    #dbg_value(i64 %214, !1681, !DIExpression(), !1870)
  %215 = load i32, ptr %15, align 4, !dbg !1899
  %216 = sext i32 %215 to i64, !dbg !1900
  %217 = icmp slt i64 %214, %216, !dbg !1900
  br i1 %217, label %198, label %244, !dbg !1901, !llvm.loop !1902

218:                                              ; preds = %139
  store i32 0, ptr %15, align 4, !dbg !1905, !DIAssignID !1908
    #dbg_assign(i32 0, !1643, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1908, ptr %15, !DIExpression(), !1691)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 448, !dbg !1909
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1910
  store i32 %220, ptr %18, align 4, !dbg !1911, !DIAssignID !1912
    #dbg_assign(i32 %220, !1643, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1912, ptr %18, !DIExpression(), !1691)
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 12, !dbg !1913
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !1913
  %223 = addrspacecast ptr addrspace(271) %222 to ptr, !dbg !1914
    #dbg_value(ptr %19, !1915, !DIExpression(), !1926)
    #dbg_value(i32 1800, !1921, !DIExpression(), !1926)
    #dbg_value(ptr %223, !1922, !DIExpression(), !1926)
    #dbg_value(i32 %220, !1923, !DIExpression(), !1926)
    #dbg_value(ptr %223, !1924, !DIExpression(), !1926)
  %224 = icmp eq ptr %223, null, !dbg !1928
  %225 = icmp slt i32 %220, 0
  %226 = or i1 %224, %225, !dbg !1930
  br i1 %226, label %244, label %227, !dbg !1930

227:                                              ; preds = %218
  %228 = add nuw nsw i32 %220, 1, !dbg !1931
  %229 = getelementptr inbounds nuw i8, ptr %223, i64 4, !dbg !1932
  %230 = load i32, ptr %229, align 4, !dbg !1932
  %231 = lshr i32 %230, 2, !dbg !1933
  %232 = icmp samesign ult i32 %228, %231, !dbg !1934
  br i1 %232, label %233, label %244, !dbg !1935

233:                                              ; preds = %227
  %234 = zext nneg i32 %228 to i64, !dbg !1936
  %235 = getelementptr inbounds nuw i32, ptr %223, i64 %234, !dbg !1936
  %236 = load i32, ptr %235, align 4, !dbg !1936
  %237 = and i32 %236, -4, !dbg !1937
  %238 = zext i32 %237 to i64, !dbg !1938
  %239 = getelementptr inbounds nuw i8, ptr %223, i64 %238, !dbg !1939
    #dbg_value(ptr %239, !1925, !DIExpression(), !1926)
  %240 = load i16, ptr %239, align 2, !dbg !1940
  %241 = icmp eq i16 %240, -257, !dbg !1942
  br i1 %241, label %242, label %244, !dbg !1943

242:                                              ; preds = %233
  %243 = call i32 @PortA11y_Utf8(ptr noundef nonnull %19, i32 noundef 1800, ptr noundef nonnull %239) #6, !dbg !1944
  br label %244, !dbg !1944

244:                                              ; preds = %198, %186, %242, %233, %227, %218, %139
  call void @Port_Mission100Publish(ptr noundef nonnull %4) #6, !dbg !1945
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1946
  call void @ColorFade_Draw() #6, !dbg !1947
  call void @Gfx_EndFrame(i32 noundef 1) #6, !dbg !1948
  call void @Dma_Flush() #6, !dbg !1949
  call void @File_Stub264D90() #6, !dbg !1950
  %245 = call i32 @ColorFade_IsInDone() #6, !dbg !1951
  %246 = icmp eq i32 %245, 0, !dbg !1953
  br i1 %246, label %260, label %247, !dbg !1954

247:                                              ; preds = %244
  %248 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1955
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 368, !dbg !1958
  %250 = load i32, ptr addrspace(271) %249, align 4, !dbg !1958
  %251 = and i32 %250, 8, !dbg !1959
  %252 = icmp eq i32 %251, 0, !dbg !1960
  br i1 %252, label %253, label %260, !dbg !1961

253:                                              ; preds = %247
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 168, !dbg !1962
  %255 = load i32, ptr addrspace(271) %254, align 4, !dbg !1962
  %256 = and i32 %255, 2, !dbg !1963
  %257 = icmp eq i32 %256, 0, !dbg !1964
  br i1 %257, label %260, label %258, !dbg !1965

258:                                              ; preds = %253
  %259 = or disjoint i32 %250, 8, !dbg !1966
  store i32 %259, ptr addrspace(271) %249, align 4, !dbg !1968
  br label %260, !dbg !1969

260:                                              ; preds = %247, %253, %258, %244
  %261 = call i32 @ColorFade_IsFadingOut() #6, !dbg !1970
  %262 = icmp eq i32 %261, 0, !dbg !1972
  br i1 %262, label %264, label %263, !dbg !1973

263:                                              ; preds = %260
  call void @Bgm_FadeOutStep() #6, !dbg !1974
  call void @Voice_FadeOutStep(i32 noundef 0) #6, !dbg !1976
  br label %278, !dbg !1977

264:                                              ; preds = %260
  %265 = call i32 @ColorFade_IsOutDone() #6, !dbg !1978
  %266 = icmp eq i32 %265, 0, !dbg !1980
  br i1 %266, label %267, label %284, !dbg !1981

267:                                              ; preds = %264
  %268 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !1982
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 368, !dbg !1984
  %270 = load i32, ptr addrspace(271) %269, align 4, !dbg !1984
  %271 = and i32 %270, 2, !dbg !1985
  %272 = icmp eq i32 %271, 0, !dbg !1986
  br i1 %272, label %279, label %273, !dbg !1987

273:                                              ; preds = %267
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 396, !dbg !1988
  %275 = load i32, ptr addrspace(271) %274, align 4, !dbg !1988
  %276 = icmp eq i32 %275, 0, !dbg !1991
  br i1 %276, label %277, label %278, !dbg !1992

277:                                              ; preds = %273
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #6, !dbg !1993
  br label %278, !dbg !1995

278:                                              ; preds = %277, %273, %283, %279, %263
  br label %113, !dbg !1704

279:                                              ; preds = %267
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 404, !dbg !1996
  %281 = load i32, ptr addrspace(271) %280, align 4, !dbg !1996
  %282 = icmp eq i32 %281, 0, !dbg !1998
  br i1 %282, label %283, label %278, !dbg !1999

283:                                              ; preds = %279
  call void @SimTop_Input(ptr noundef nonnull %2) #7, !dbg !2000
  br label %278, !dbg !2002

284:                                              ; preds = %264, %106
  call void @Port_SimDragonPublish(ptr noundef null) #6, !dbg !2003
  call void @Port_Mission100Publish(ptr noundef null) #6, !dbg !2004
  call void @IconWin_Term() #6, !dbg !2005
    #dbg_value(i32 poison, !736, !DIExpression(), !2007)
  %285 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !2008
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 160, !dbg !2009
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !2010
  call void @Flash_Destroy(ptr noundef %287) #6, !dbg !2011
  %288 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !2012
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 4, !dbg !2013
  %290 = load ptr addrspace(271), ptr addrspace(271) %289, align 4, !dbg !2013
  %291 = icmp eq ptr addrspace(271) %290, null, !dbg !2014
  br i1 %291, label %297, label %292, !dbg !2015

292:                                              ; preds = %284
  %293 = addrspacecast ptr addrspace(271) %290 to ptr, !dbg !2016
  call void @Heap_Free(ptr noundef %293) #6, !dbg !2017
  %294 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !2018
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 4, !dbg !2019
  store ptr addrspace(271) null, ptr addrspace(271) %295, align 4, !dbg !2020
  %296 = load ptr addrspace(271), ptr @gSimTop, align 4, !dbg !2021
  br label %297, !dbg !2022

297:                                              ; preds = %292, %284
  %298 = phi ptr addrspace(271) [ %296, %292 ], [ %288, %284 ], !dbg !2021
  %299 = icmp eq ptr addrspace(271) %298, null, !dbg !2023
  br i1 %299, label %302, label %300, !dbg !2024

300:                                              ; preds = %297
  %301 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !2025
  call void @Heap_Free(ptr noundef %301) #6, !dbg !2026
  store ptr addrspace(271) null, ptr @gSimTop, align 4, !dbg !2027
  br label %302, !dbg !2028

302:                                              ; preds = %297, %300
  call void @Dma_ResetBuffers() #6, !dbg !2029
  %303 = load i32, ptr %2, align 4, !dbg !2030
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !2031
  ret i32 %303, !dbg !2032
}

; Function Attrs: noimplicitfloat
declare !dbg !2033 dso_local void @Port_DragonHub(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2036 dso_local i32 @Port_DragonHasSave() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2037 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2038 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2039 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2041 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2042 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !2043 dso_local void @Port_SimDragonPublish(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2048 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2049 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2050 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2051 dso_local i32 @Port_DragonLastRow() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2052 dso_local void @Port_DragonMode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2053 dso_local void @Port_Mission100Publish(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2058 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2059 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2062 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2063 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2064 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2065 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2066 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2067 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!276, !277, !278, !279, !280, !281, !282}
!llvm.ident = !{!283}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gSimTop", scope: !2, file: !112, line: 19, type: !222, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !19, globals: !109, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_r_d.c", directory: "/tmp/bt3")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "SimDragonScreen", file: !6, line: 4, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "port/include/sim_dragon_view.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14, !15, !16, !17, !18}
!9 = !DIEnumerator(name: "SIM_DRAGON_HIDDEN", value: 0)
!10 = !DIEnumerator(name: "SIM_DRAGON_BOARD", value: 1)
!11 = !DIEnumerator(name: "SIM_DRAGON_TRAINING", value: 2)
!12 = !DIEnumerator(name: "SIM_DRAGON_EVENT", value: 3)
!13 = !DIEnumerator(name: "SIM_DRAGON_MENU", value: 4)
!14 = !DIEnumerator(name: "SIM_DRAGON_ITEMS", value: 5)
!15 = !DIEnumerator(name: "SIM_DRAGON_CONFIRM", value: 6)
!16 = !DIEnumerator(name: "SIM_DRAGON_HUB", value: 7)
!17 = !DIEnumerator(name: "SIM_DRAGON_RESULT", value: 8)
!18 = !DIEnumerator(name: "SIM_DRAGON_ROUND", value: 9)
!19 = !{!20, !23, !26, !38, !77, !103, !7, !104, !108}
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !22, line: 18, baseType: !7)
!22 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !22, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !28, line: 50, baseType: !29)
!28 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !28, line: 47, size: 160, elements: !30)
!30 = !{!31, !37}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !29, file: !28, line: 48, baseType: !32, size: 128)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 128, elements: !35)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !22, line: 17, baseType: !34)
!34 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!35 = !{!36}
!36 = !DISubrange(count: 4)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !29, file: !28, line: 49, baseType: !23, size: 32, offset: 128)
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!39 = !DIDerivedType(tag: DW_TAG_typedef, name: "SimProgress", file: !40, line: 103, baseType: !41)
!40 = !DIFile(filename: "include/menu/menu_r.h", directory: "/tmp/bt3")
!41 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SimProgress", file: !40, line: 91, size: 13344, elements: !42)
!42 = !{!43, !44, !45, !50, !51, !52, !56, !57, !61, !62, !63}
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !41, file: !40, line: 92, baseType: !33, size: 32)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !41, file: !40, line: 93, baseType: !33, size: 32, offset: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !41, file: !40, line: 94, baseType: !46, size: 96, offset: 64)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !47, size: 96, elements: !48)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!48 = !{!49}
!49 = !DISubrange(count: 3)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !41, file: !40, line: 95, baseType: !33, size: 32, offset: 160)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !41, file: !40, line: 96, baseType: !33, size: 32, offset: 192)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !41, file: !40, line: 97, baseType: !53, size: 8704, offset: 224)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 8704, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 1088)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !41, file: !40, line: 98, baseType: !33, size: 32, offset: 8928)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unk460", scope: !41, file: !40, line: 99, baseType: !58, size: 3872, offset: 8960)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 3872, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 484)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !41, file: !40, line: 100, baseType: !33, size: 32, offset: 12832)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !41, file: !40, line: 101, baseType: !33, size: 32, offset: 12864)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "run", scope: !41, file: !40, line: 102, baseType: !64, size: 448, offset: 12896)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "SimRun", file: !40, line: 88, baseType: !65)
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SimRun", file: !40, line: 77, size: 448, elements: !66)
!66 = !{!67, !68, !69, !70, !72, !73, !74, !75, !76}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !65, file: !40, line: 78, baseType: !33, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "stat", scope: !65, file: !40, line: 79, baseType: !32, size: 128, offset: 32)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !65, file: !40, line: 80, baseType: !33, size: 32, offset: 160)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !65, file: !40, line: 81, baseType: !71, size: 96, offset: 192)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 96, elements: !48)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "itemHead", scope: !65, file: !40, line: 82, baseType: !33, size: 32, offset: 288)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "turn", scope: !65, file: !40, line: 83, baseType: !33, size: 32, offset: 320)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !65, file: !40, line: 85, baseType: !33, size: 32, offset: 352)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !65, file: !40, line: 86, baseType: !33, size: 32, offset: 384)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "off", scope: !65, file: !40, line: 87, baseType: !33, size: 32, offset: 416)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !78, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "SimSave", file: !40, line: 121, baseType: !79)
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SimSave", file: !40, line: 115, size: 98656, elements: !80)
!80 = !{!81, !85, !97, !98, !102}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !79, file: !40, line: 116, baseType: !82, size: 4224)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 4224, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 528)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !79, file: !40, line: 117, baseType: !86, size: 960, offset: 4224)
!86 = !DICompositeType(tag: DW_TAG_array_type, baseType: !87, size: 960, elements: !95)
!87 = !DIDerivedType(tag: DW_TAG_typedef, name: "SimRankRec", file: !40, line: 113, baseType: !88)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SimRankRec", file: !40, line: 108, size: 96, elements: !89)
!89 = !{!90, !91, !92, !93}
!90 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !88, file: !40, line: 109, baseType: !33, size: 32)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !88, file: !40, line: 110, baseType: !33, size: 32, offset: 32)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !88, file: !40, line: 111, baseType: !24, size: 8, offset: 64)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk9", scope: !88, file: !40, line: 112, baseType: !94, size: 24, offset: 72)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 24, elements: !48)
!95 = !{!96}
!96 = !DISubrange(count: 10)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "simCleared", scope: !79, file: !40, line: 118, baseType: !24, size: 8, offset: 5184)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk289", scope: !79, file: !40, line: 119, baseType: !99, size: 93432, offset: 5192)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 93432, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 11679)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !79, file: !40, line: 120, baseType: !33, size: 32, offset: 98624)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !105, size: 64)
!105 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !106)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !22, line: 16, baseType: !107)
!107 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!109 = !{!0, !110, !116, !122, !125, !130, !136, !141, !146, !151, !153, !158, !160, !165, !167, !172, !177, !179, !181, !186, !188, !190, !195, !200, !202, !204, !206, !208, !210, !212, !217}
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(name: "gSimTopFaceTex", scope: !2, file: !112, line: 22, type: !113, isLocal: false, isDefinition: true)
!112 = !DIFile(filename: "src/menu/menu_r_d.c", directory: "/tmp/bt3")
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 160, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 5)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(name: "gSimTopUnused", scope: !2, file: !112, line: 25, type: !118, isLocal: false, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 32, elements: !120)
!119 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !33)
!120 = !{!121}
!121 = !DISubrange(count: 1)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(name: "gSimTopPlateVoice", scope: !2, file: !112, line: 27, type: !124, isLocal: false, isDefinition: true)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 96, elements: !48)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(name: "gSimTopIdleVoice", scope: !2, file: !112, line: 29, type: !127, isLocal: false, isDefinition: true)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !119, size: 64, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 2)
!130 = !DIGlobalVariableExpression(var: !131, expr: !DIExpression())
!131 = distinct !DIGlobalVariable(scope: null, file: !112, line: 36, type: !132, isLocal: true, isDefinition: true)
!132 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 104, elements: !134)
!133 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!134 = !{!135}
!135 = !DISubrange(count: 13)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !112, line: 182, type: !138, isLocal: true, isDefinition: true)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 112, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 14)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !112, line: 182, type: !143, isLocal: true, isDefinition: true)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 144, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 18)
!146 = !DIGlobalVariableExpression(var: !147, expr: !DIExpression())
!147 = distinct !DIGlobalVariable(scope: null, file: !112, line: 184, type: !148, isLocal: true, isDefinition: true)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 160, elements: !149)
!149 = !{!150}
!150 = !DISubrange(count: 20)
!151 = !DIGlobalVariableExpression(var: !152, expr: !DIExpression())
!152 = distinct !DIGlobalVariable(scope: null, file: !112, line: 192, type: !138, isLocal: true, isDefinition: true)
!153 = !DIGlobalVariableExpression(var: !154, expr: !DIExpression())
!154 = distinct !DIGlobalVariable(scope: null, file: !112, line: 201, type: !155, isLocal: true, isDefinition: true)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 136, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 17)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(scope: null, file: !112, line: 202, type: !143, isLocal: true, isDefinition: true)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(scope: null, file: !112, line: 204, type: !162, isLocal: true, isDefinition: true)
!162 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 152, elements: !163)
!163 = !{!164}
!164 = !DISubrange(count: 19)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(scope: null, file: !112, line: 212, type: !148, isLocal: true, isDefinition: true)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(scope: null, file: !112, line: 224, type: !169, isLocal: true, isDefinition: true)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 176, elements: !170)
!170 = !{!171}
!171 = !DISubrange(count: 22)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !112, line: 233, type: !174, isLocal: true, isDefinition: true)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 168, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 21)
!177 = !DIGlobalVariableExpression(var: !178, expr: !DIExpression())
!178 = distinct !DIGlobalVariable(scope: null, file: !112, line: 243, type: !138, isLocal: true, isDefinition: true)
!179 = !DIGlobalVariableExpression(var: !180, expr: !DIExpression())
!180 = distinct !DIGlobalVariable(scope: null, file: !112, line: 245, type: !155, isLocal: true, isDefinition: true)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !112, line: 262, type: !183, isLocal: true, isDefinition: true)
!183 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 120, elements: !184)
!184 = !{!185}
!185 = !DISubrange(count: 15)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !112, line: 278, type: !183, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !112, line: 280, type: !143, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !112, line: 286, type: !192, isLocal: true, isDefinition: true)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 128, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 16)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(scope: null, file: !112, line: 379, type: !197, isLocal: true, isDefinition: true)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 96, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 12)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(scope: null, file: !112, line: 386, type: !132, isLocal: true, isDefinition: true)
!202 = !DIGlobalVariableExpression(var: !203, expr: !DIExpression())
!203 = distinct !DIGlobalVariable(scope: null, file: !112, line: 412, type: !148, isLocal: true, isDefinition: true)
!204 = !DIGlobalVariableExpression(var: !205, expr: !DIExpression())
!205 = distinct !DIGlobalVariable(scope: null, file: !112, line: 417, type: !169, isLocal: true, isDefinition: true)
!206 = !DIGlobalVariableExpression(var: !207, expr: !DIExpression())
!207 = distinct !DIGlobalVariable(scope: null, file: !112, line: 426, type: !148, isLocal: true, isDefinition: true)
!208 = !DIGlobalVariableExpression(var: !209, expr: !DIExpression())
!209 = distinct !DIGlobalVariable(scope: null, file: !112, line: 438, type: !169, isLocal: true, isDefinition: true)
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression())
!211 = distinct !DIGlobalVariable(scope: null, file: !112, line: 443, type: !148, isLocal: true, isDefinition: true)
!212 = !DIGlobalVariableExpression(var: !213, expr: !DIExpression())
!213 = distinct !DIGlobalVariable(scope: null, file: !112, line: 449, type: !214, isLocal: true, isDefinition: true)
!214 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 192, elements: !215)
!215 = !{!216}
!216 = !DISubrange(count: 24)
!217 = !DIGlobalVariableExpression(var: !218, expr: !DIExpression())
!218 = distinct !DIGlobalVariable(scope: null, file: !112, line: 459, type: !219, isLocal: true, isDefinition: true)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 208, elements: !220)
!220 = !{!221}
!221 = !DISubrange(count: 26)
!222 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "SimTop", file: !40, line: 279, baseType: !224)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SimTop", file: !40, line: 252, size: 3648, elements: !225)
!225 = !{!226, !227, !228, !229, !230, !231, !239, !254, !255, !259, !260, !261, !262, !263, !264, !265, !266, !267, !268, !269, !270, !271, !272, !273, !274, !275}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !224, file: !40, line: 253, baseType: !20, size: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !224, file: !40, line: 254, baseType: !20, size: 32, offset: 32)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "faces", scope: !224, file: !40, line: 255, baseType: !20, size: 32, offset: 64)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !224, file: !40, line: 256, baseType: !47, size: 32, offset: 96)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !224, file: !40, line: 257, baseType: !47, size: 32, offset: 128)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !224, file: !40, line: 258, baseType: !232, size: 1120, offset: 160)
!232 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !28, line: 270, baseType: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !28, line: 268, size: 1120, elements: !234)
!234 = !{!235}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !233, file: !28, line: 269, baseType: !236, size: 1120)
!236 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 1120, elements: !237)
!237 = !{!238}
!238 = !DISubrange(count: 140)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !224, file: !40, line: 259, baseType: !240, size: 352, offset: 1280)
!240 = !DICompositeType(tag: DW_TAG_array_type, baseType: !241, size: 352, elements: !120)
!241 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !28, line: 27, baseType: !242)
!242 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !28, line: 20, size: 352, elements: !243)
!243 = !{!244, !245, !247, !248, !249, !250}
!244 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !242, file: !28, line: 21, baseType: !23, size: 32)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !242, file: !28, line: 22, baseType: !246, size: 32, offset: 32)
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !242, file: !28, line: 23, baseType: !21, size: 32, offset: 64)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !242, file: !28, line: 24, baseType: !21, size: 32, offset: 96)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !242, file: !28, line: 25, baseType: !21, size: 32, offset: 128)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !242, file: !28, line: 26, baseType: !251, size: 192, offset: 160)
!251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 192, elements: !252)
!252 = !{!253}
!253 = !DISubrange(count: 6)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !224, file: !40, line: 260, baseType: !47, size: 32, offset: 1632)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !224, file: !40, line: 261, baseType: !256, size: 1280, offset: 1664)
!256 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 1280, elements: !257)
!257 = !{!258}
!258 = !DISubrange(count: 40)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !224, file: !40, line: 262, baseType: !33, size: 32, offset: 2944)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !224, file: !40, line: 263, baseType: !251, size: 192, offset: 2976)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !224, file: !40, line: 264, baseType: !33, size: 32, offset: 3168)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !224, file: !40, line: 265, baseType: !33, size: 32, offset: 3200)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "voiceReq", scope: !224, file: !40, line: 266, baseType: !33, size: 32, offset: 3232)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLast", scope: !224, file: !40, line: 267, baseType: !33, size: 32, offset: 3264)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !224, file: !40, line: 268, baseType: !33, size: 32, offset: 3296)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !224, file: !40, line: 269, baseType: !33, size: 32, offset: 3328)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !224, file: !40, line: 270, baseType: !33, size: 32, offset: 3360)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "mouth", scope: !224, file: !40, line: 271, baseType: !33, size: 32, offset: 3392)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !224, file: !40, line: 272, baseType: !33, size: 32, offset: 3424)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "starTimer", scope: !224, file: !40, line: 273, baseType: !33, size: 32, offset: 3456)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "starFrame", scope: !224, file: !40, line: 274, baseType: !33, size: 32, offset: 3488)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !224, file: !40, line: 275, baseType: !33, size: 32, offset: 3520)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !224, file: !40, line: 276, baseType: !33, size: 32, offset: 3552)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !224, file: !40, line: 277, baseType: !33, size: 32, offset: 3584)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "iconFrame", scope: !224, file: !40, line: 278, baseType: !33, size: 32, offset: 3616)
!276 = !{i32 7, !"Dwarf Version", i32 4}
!277 = !{i32 2, !"Debug Info Version", i32 3}
!278 = !{i32 1, !"wchar_size", i32 2}
!279 = !{i32 8, !"PIC Level", i32 2}
!280 = !{i32 7, !"uwtable", i32 2}
!281 = !{i32 1, !"MaxTLSAlign", i32 65536}
!282 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!283 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!284 = distinct !DISubprogram(name: "SimTop_ShowStar", scope: !112, file: !112, line: 32, type: !285, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !288, keyInstructions: true)
!285 = !DISubroutineType(types: !286)
!286 = !{null, !287, !33}
!287 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !133, size: 64)
!288 = !{!289, !290, !291, !297}
!289 = !DILocalVariable(name: "parent", arg: 1, scope: !284, file: !112, line: 32, type: !287)
!290 = !DILocalVariable(name: "on", arg: 2, scope: !284, file: !112, line: 32, type: !33)
!291 = !DILocalVariable(name: "ref", scope: !284, file: !112, line: 33, type: !292)
!292 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !28, line: 35, baseType: !293)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !28, line: 32, size: 64, elements: !294)
!294 = !{!295, !296}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !293, file: !28, line: 33, baseType: !33, size: 32)
!296 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !293, file: !28, line: 34, baseType: !33, size: 32, offset: 32)
!297 = !DILocalVariable(name: "flash", scope: !284, file: !112, line: 34, type: !298)
!298 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !241, size: 32)
!299 = distinct !DIAssignID()
!300 = !DILocation(line: 0, scope: !284)
!301 = !DILocation(line: 33, column: 5, scope: !284)
!302 = !DILocation(line: 34, column: 38, scope: !284)
!303 = !DILocation(line: 34, column: 47, scope: !284)
!304 = !DILocation(line: 36, column: 21, scope: !284)
!305 = !DILocation(line: 36, column: 5, scope: !284)
!306 = !DILocation(line: 37, column: 9, scope: !307, atomGroup: 2, atomRank: 2)
!307 = distinct !DILexicalBlock(scope: !284, file: !112, line: 37, column: 9)
!308 = !DILocation(line: 0, scope: !307)
!309 = !DILocation(line: 42, column: 1, scope: !284)
!310 = !DILocation(line: 42, column: 1, scope: !284, atomGroup: 3, atomRank: 1)
!311 = !DISubprogram(name: "Flash_FindLabel", scope: !28, file: !28, line: 105, type: !312, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!312 = !DISubroutineType(types: !313)
!313 = !{null, !314, !287, !287, !315}
!314 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !241, size: 64)
!315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !292, size: 64)
!316 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !28, file: !28, line: 107, type: !317, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!317 = !DISubroutineType(types: !318)
!318 = !{null, !314, !315, !33, !33}
!319 = distinct !DISubprogram(name: "SimTop_Init", scope: !112, file: !112, line: 48, type: !320, scopeLine: 48, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !322, keyInstructions: true)
!320 = !DISubroutineType(types: !321)
!321 = !{null, !33}
!322 = !{!323, !324, !325}
!323 = !DILocalVariable(name: "section", arg: 1, scope: !319, file: !112, line: 48, type: !33)
!324 = !DILocalVariable(name: "res", scope: !319, file: !112, line: 49, type: !26)
!325 = !DILocalVariable(name: "i", scope: !319, file: !112, line: 50, type: !33)
!326 = distinct !DIAssignID()
!327 = !DILocation(line: 0, scope: !319)
!328 = !DILocation(line: 49, column: 5, scope: !319)
!329 = distinct !DIAssignID()
!330 = !DILocation(line: 52, column: 15, scope: !319, atomGroup: 2, atomRank: 3)
!331 = !DILocation(line: 52, column: 15, scope: !319, atomGroup: 2, atomRank: 2)
!332 = !DILocation(line: 52, column: 13, scope: !319, atomGroup: 2, atomRank: 1)
!333 = !DILocation(line: 53, column: 5, scope: !319)
!334 = !DILocation(line: 54, column: 68, scope: !319)
!335 = !DILocation(line: 54, column: 83, scope: !319)
!336 = !DILocation(line: 54, column: 135, scope: !319)
!337 = !DILocation(line: 54, column: 79, scope: !319, atomGroup: 3, atomRank: 2)
!338 = !DILocation(line: 54, column: 5, scope: !319)
!339 = !DILocation(line: 54, column: 19, scope: !319, atomGroup: 3, atomRank: 1)
!340 = !DILocation(line: 55, column: 34, scope: !319)
!341 = !DILocation(line: 55, column: 43, scope: !319)
!342 = !DILocation(line: 55, column: 20, scope: !319, atomGroup: 4, atomRank: 3)
!343 = !DILocation(line: 55, column: 20, scope: !319, atomGroup: 4, atomRank: 2)
!344 = !DILocation(line: 55, column: 5, scope: !319)
!345 = !DILocation(line: 55, column: 14, scope: !319)
!346 = !DILocation(line: 55, column: 18, scope: !319, atomGroup: 4, atomRank: 1)
!347 = !DILocation(line: 57, column: 62, scope: !319)
!348 = !DILocation(line: 57, column: 71, scope: !319)
!349 = !DILocation(line: 57, column: 80, scope: !319)
!350 = !DILocation(line: 57, column: 129, scope: !319)
!351 = !DILocation(line: 57, column: 76, scope: !319, atomGroup: 5, atomRank: 2)
!352 = !DILocation(line: 57, column: 9, scope: !319, atomGroup: 5, atomRank: 1)
!353 = distinct !DIAssignID()
!354 = !DILocation(line: 58, column: 31, scope: !319)
!355 = !DILocation(line: 58, column: 5, scope: !319)
!356 = !DILocation(line: 59, column: 19, scope: !319, atomGroup: 6, atomRank: 2)
!357 = !DILocation(line: 59, column: 5, scope: !319)
!358 = !DILocation(line: 59, column: 14, scope: !319)
!359 = !DILocation(line: 59, column: 17, scope: !319, atomGroup: 6, atomRank: 1)
!360 = !DILocation(line: 61, column: 62, scope: !319)
!361 = !DILocation(line: 61, column: 71, scope: !319)
!362 = !DILocation(line: 61, column: 80, scope: !319)
!363 = !DILocation(line: 61, column: 129, scope: !319)
!364 = !DILocation(line: 61, column: 76, scope: !319, atomGroup: 7, atomRank: 2)
!365 = !DILocation(line: 61, column: 9, scope: !319, atomGroup: 7, atomRank: 1)
!366 = distinct !DIAssignID()
!367 = !DILocation(line: 62, column: 31, scope: !319)
!368 = !DILocation(line: 62, column: 5, scope: !319)
!369 = !DILocation(line: 63, column: 26, scope: !319)
!370 = !DILocation(line: 63, column: 32, scope: !319)
!371 = !DILocation(line: 63, column: 36, scope: !319, atomGroup: 8, atomRank: 2)
!372 = !DILocation(line: 63, column: 5, scope: !319)
!373 = !DILocation(line: 63, column: 22, scope: !319, atomGroup: 8, atomRank: 1)
!374 = !DILocation(line: 64, column: 26, scope: !319)
!375 = !DILocation(line: 64, column: 32, scope: !319)
!376 = !DILocation(line: 64, column: 36, scope: !319, atomGroup: 9, atomRank: 2)
!377 = !DILocation(line: 64, column: 5, scope: !319)
!378 = !DILocation(line: 64, column: 22, scope: !319, atomGroup: 9, atomRank: 1)
!379 = !DILocation(line: 65, column: 26, scope: !319)
!380 = !DILocation(line: 65, column: 32, scope: !319)
!381 = !DILocation(line: 65, column: 36, scope: !319, atomGroup: 10, atomRank: 2)
!382 = !DILocation(line: 65, column: 5, scope: !319)
!383 = !DILocation(line: 65, column: 22, scope: !319, atomGroup: 10, atomRank: 1)
!384 = !DILocation(line: 67, column: 62, scope: !319)
!385 = !DILocation(line: 67, column: 71, scope: !319)
!386 = !DILocation(line: 67, column: 80, scope: !319)
!387 = !DILocation(line: 67, column: 129, scope: !319)
!388 = !DILocation(line: 67, column: 76, scope: !319, atomGroup: 11, atomRank: 2)
!389 = !DILocation(line: 67, column: 9, scope: !319, atomGroup: 11, atomRank: 1)
!390 = distinct !DIAssignID()
!391 = !DILocation(line: 68, column: 31, scope: !319)
!392 = !DILocation(line: 68, column: 5, scope: !319)
!393 = !DILocation(line: 69, column: 5, scope: !319)
!394 = !DILocation(line: 69, column: 22, scope: !319, atomGroup: 12, atomRank: 1)
!395 = !DILocation(line: 70, column: 5, scope: !319)
!396 = !DILocation(line: 70, column: 22, scope: !319, atomGroup: 13, atomRank: 1)
!397 = !DILocation(line: 71, column: 5, scope: !319)
!398 = !DILocation(line: 71, column: 22, scope: !319, atomGroup: 14, atomRank: 1)
!399 = !DILocation(line: 72, column: 5, scope: !319)
!400 = !DILocation(line: 72, column: 22, scope: !319, atomGroup: 15, atomRank: 1)
!401 = !DILocation(line: 73, column: 5, scope: !319)
!402 = !DILocation(line: 73, column: 22, scope: !319, atomGroup: 16, atomRank: 1)
!403 = !DILocation(line: 74, column: 5, scope: !319)
!404 = !DILocation(line: 74, column: 22, scope: !319, atomGroup: 17, atomRank: 1)
!405 = !DILocation(line: 75, column: 5, scope: !319)
!406 = !DILocation(line: 75, column: 22, scope: !319, atomGroup: 18, atomRank: 1)
!407 = !DILocation(line: 76, column: 25, scope: !319)
!408 = !DILocation(line: 76, column: 31, scope: !319)
!409 = !DILocation(line: 76, column: 5, scope: !319)
!410 = !DILocation(line: 76, column: 14, scope: !319)
!411 = !DILocation(line: 76, column: 21, scope: !319, atomGroup: 19, atomRank: 1)
!412 = !DILocation(line: 77, column: 25, scope: !319)
!413 = !DILocation(line: 77, column: 31, scope: !319)
!414 = !DILocation(line: 77, column: 35, scope: !319, atomGroup: 20, atomRank: 2)
!415 = !DILocation(line: 77, column: 5, scope: !319)
!416 = !DILocation(line: 77, column: 21, scope: !319, atomGroup: 20, atomRank: 1)
!417 = !DILocation(line: 78, column: 26, scope: !319)
!418 = !DILocation(line: 78, column: 32, scope: !319)
!419 = !DILocation(line: 78, column: 36, scope: !319, atomGroup: 21, atomRank: 2)
!420 = !DILocation(line: 78, column: 5, scope: !319)
!421 = !DILocation(line: 78, column: 22, scope: !319, atomGroup: 21, atomRank: 1)
!422 = !DILocation(line: 79, column: 26, scope: !319)
!423 = !DILocation(line: 79, column: 32, scope: !319)
!424 = !DILocation(line: 79, column: 36, scope: !319, atomGroup: 22, atomRank: 2)
!425 = !DILocation(line: 79, column: 5, scope: !319)
!426 = !DILocation(line: 79, column: 22, scope: !319, atomGroup: 22, atomRank: 1)
!427 = !DILocation(line: 80, column: 26, scope: !319)
!428 = !DILocation(line: 80, column: 32, scope: !319)
!429 = !DILocation(line: 80, column: 36, scope: !319, atomGroup: 23, atomRank: 2)
!430 = !DILocation(line: 80, column: 5, scope: !319)
!431 = !DILocation(line: 80, column: 22, scope: !319, atomGroup: 23, atomRank: 1)
!432 = !DILocation(line: 81, column: 26, scope: !319)
!433 = !DILocation(line: 81, column: 32, scope: !319)
!434 = !DILocation(line: 81, column: 36, scope: !319, atomGroup: 24, atomRank: 2)
!435 = !DILocation(line: 81, column: 5, scope: !319)
!436 = !DILocation(line: 81, column: 22, scope: !319, atomGroup: 24, atomRank: 1)
!437 = !DILocation(line: 82, column: 26, scope: !319)
!438 = !DILocation(line: 82, column: 32, scope: !319)
!439 = !DILocation(line: 82, column: 36, scope: !319, atomGroup: 25, atomRank: 2)
!440 = !DILocation(line: 82, column: 5, scope: !319)
!441 = !DILocation(line: 82, column: 22, scope: !319, atomGroup: 25, atomRank: 1)
!442 = !DILocation(line: 83, column: 26, scope: !319)
!443 = !DILocation(line: 83, column: 32, scope: !319)
!444 = !DILocation(line: 83, column: 36, scope: !319, atomGroup: 26, atomRank: 2)
!445 = !DILocation(line: 83, column: 5, scope: !319)
!446 = !DILocation(line: 83, column: 22, scope: !319, atomGroup: 26, atomRank: 1)
!447 = !DILocation(line: 84, column: 26, scope: !319)
!448 = !DILocation(line: 84, column: 32, scope: !319)
!449 = !DILocation(line: 84, column: 36, scope: !319, atomGroup: 27, atomRank: 2)
!450 = !DILocation(line: 84, column: 5, scope: !319)
!451 = !DILocation(line: 84, column: 22, scope: !319, atomGroup: 27, atomRank: 1)
!452 = !DILocation(line: 85, column: 26, scope: !319)
!453 = !DILocation(line: 85, column: 32, scope: !319)
!454 = !DILocation(line: 85, column: 36, scope: !319, atomGroup: 28, atomRank: 2)
!455 = !DILocation(line: 85, column: 5, scope: !319)
!456 = !DILocation(line: 85, column: 22, scope: !319, atomGroup: 28, atomRank: 1)
!457 = !DILocation(line: 86, column: 26, scope: !319)
!458 = !DILocation(line: 86, column: 32, scope: !319)
!459 = !DILocation(line: 86, column: 36, scope: !319, atomGroup: 29, atomRank: 2)
!460 = !DILocation(line: 86, column: 5, scope: !319)
!461 = !DILocation(line: 86, column: 22, scope: !319, atomGroup: 29, atomRank: 1)
!462 = !DILocation(line: 87, column: 26, scope: !319)
!463 = !DILocation(line: 87, column: 32, scope: !319)
!464 = !DILocation(line: 87, column: 36, scope: !319, atomGroup: 30, atomRank: 2)
!465 = !DILocation(line: 87, column: 5, scope: !319)
!466 = !DILocation(line: 87, column: 22, scope: !319, atomGroup: 30, atomRank: 1)
!467 = !DILocation(line: 88, column: 26, scope: !319)
!468 = !DILocation(line: 88, column: 32, scope: !319)
!469 = !DILocation(line: 88, column: 36, scope: !319, atomGroup: 31, atomRank: 2)
!470 = !DILocation(line: 88, column: 5, scope: !319)
!471 = !DILocation(line: 88, column: 22, scope: !319, atomGroup: 31, atomRank: 1)
!472 = !DILocation(line: 89, column: 25, scope: !319)
!473 = !DILocation(line: 89, column: 31, scope: !319)
!474 = !DILocation(line: 89, column: 35, scope: !319, atomGroup: 32, atomRank: 2)
!475 = !DILocation(line: 89, column: 5, scope: !319)
!476 = !DILocation(line: 89, column: 21, scope: !319, atomGroup: 32, atomRank: 1)
!477 = !DILocation(line: 90, column: 25, scope: !319)
!478 = !DILocation(line: 90, column: 31, scope: !319)
!479 = !DILocation(line: 90, column: 35, scope: !319, atomGroup: 33, atomRank: 2)
!480 = !DILocation(line: 90, column: 5, scope: !319)
!481 = !DILocation(line: 90, column: 21, scope: !319, atomGroup: 33, atomRank: 1)
!482 = !DILocation(line: 91, column: 25, scope: !319)
!483 = !DILocation(line: 91, column: 31, scope: !319)
!484 = !DILocation(line: 91, column: 35, scope: !319, atomGroup: 34, atomRank: 2)
!485 = !DILocation(line: 91, column: 5, scope: !319)
!486 = !DILocation(line: 91, column: 21, scope: !319, atomGroup: 34, atomRank: 1)
!487 = !DILocation(line: 92, column: 26, scope: !319)
!488 = !DILocation(line: 92, column: 32, scope: !319)
!489 = !DILocation(line: 92, column: 36, scope: !319, atomGroup: 35, atomRank: 2)
!490 = !DILocation(line: 92, column: 5, scope: !319)
!491 = !DILocation(line: 92, column: 22, scope: !319, atomGroup: 35, atomRank: 1)
!492 = !DILocation(line: 93, column: 25, scope: !319)
!493 = !DILocation(line: 93, column: 31, scope: !319)
!494 = !DILocation(line: 93, column: 35, scope: !319, atomGroup: 36, atomRank: 2)
!495 = !DILocation(line: 93, column: 5, scope: !319)
!496 = !DILocation(line: 93, column: 21, scope: !319, atomGroup: 36, atomRank: 1)
!497 = !DILocation(line: 94, column: 25, scope: !319)
!498 = !DILocation(line: 94, column: 31, scope: !319)
!499 = !DILocation(line: 94, column: 35, scope: !319, atomGroup: 37, atomRank: 2)
!500 = !DILocation(line: 94, column: 5, scope: !319)
!501 = !DILocation(line: 94, column: 21, scope: !319, atomGroup: 37, atomRank: 1)
!502 = !DILocation(line: 95, column: 26, scope: !319)
!503 = !DILocation(line: 95, column: 32, scope: !319)
!504 = !DILocation(line: 95, column: 36, scope: !319, atomGroup: 38, atomRank: 2)
!505 = !DILocation(line: 95, column: 5, scope: !319)
!506 = !DILocation(line: 95, column: 22, scope: !319, atomGroup: 38, atomRank: 1)
!507 = !DILocation(line: 96, column: 26, scope: !319)
!508 = !DILocation(line: 96, column: 32, scope: !319)
!509 = !DILocation(line: 96, column: 36, scope: !319, atomGroup: 39, atomRank: 2)
!510 = !DILocation(line: 96, column: 5, scope: !319)
!511 = !DILocation(line: 96, column: 22, scope: !319, atomGroup: 39, atomRank: 1)
!512 = !DILocation(line: 97, column: 25, scope: !319)
!513 = !DILocation(line: 97, column: 31, scope: !319)
!514 = !DILocation(line: 97, column: 35, scope: !319, atomGroup: 40, atomRank: 2)
!515 = !DILocation(line: 97, column: 5, scope: !319)
!516 = !DILocation(line: 97, column: 21, scope: !319, atomGroup: 40, atomRank: 1)
!517 = !DILocation(line: 98, column: 25, scope: !319)
!518 = !DILocation(line: 98, column: 31, scope: !319)
!519 = !DILocation(line: 98, column: 35, scope: !319, atomGroup: 41, atomRank: 2)
!520 = !DILocation(line: 98, column: 5, scope: !319)
!521 = !DILocation(line: 98, column: 21, scope: !319, atomGroup: 41, atomRank: 1)
!522 = !DILocation(line: 99, column: 25, scope: !319)
!523 = !DILocation(line: 99, column: 31, scope: !319)
!524 = !DILocation(line: 99, column: 35, scope: !319, atomGroup: 42, atomRank: 2)
!525 = !DILocation(line: 99, column: 5, scope: !319)
!526 = !DILocation(line: 99, column: 21, scope: !319, atomGroup: 42, atomRank: 1)
!527 = !DILocation(line: 100, column: 26, scope: !319)
!528 = !DILocation(line: 100, column: 32, scope: !319)
!529 = !DILocation(line: 100, column: 36, scope: !319, atomGroup: 43, atomRank: 2)
!530 = !DILocation(line: 100, column: 5, scope: !319)
!531 = !DILocation(line: 100, column: 22, scope: !319, atomGroup: 43, atomRank: 1)
!532 = !DILocation(line: 101, column: 26, scope: !319)
!533 = !DILocation(line: 101, column: 32, scope: !319)
!534 = !DILocation(line: 101, column: 36, scope: !319, atomGroup: 44, atomRank: 2)
!535 = !DILocation(line: 101, column: 5, scope: !319)
!536 = !DILocation(line: 101, column: 22, scope: !319, atomGroup: 44, atomRank: 1)
!537 = !DILocation(line: 102, column: 26, scope: !319)
!538 = !DILocation(line: 102, column: 32, scope: !319)
!539 = !DILocation(line: 102, column: 36, scope: !319, atomGroup: 45, atomRank: 2)
!540 = !DILocation(line: 102, column: 5, scope: !319)
!541 = !DILocation(line: 102, column: 22, scope: !319, atomGroup: 45, atomRank: 1)
!542 = !DILocation(line: 103, column: 26, scope: !319)
!543 = !DILocation(line: 103, column: 32, scope: !319)
!544 = !DILocation(line: 103, column: 36, scope: !319, atomGroup: 46, atomRank: 2)
!545 = !DILocation(line: 103, column: 5, scope: !319)
!546 = !DILocation(line: 103, column: 22, scope: !319, atomGroup: 46, atomRank: 1)
!547 = !DILocation(line: 104, column: 26, scope: !319)
!548 = !DILocation(line: 104, column: 32, scope: !319)
!549 = !DILocation(line: 104, column: 36, scope: !319, atomGroup: 47, atomRank: 2)
!550 = !DILocation(line: 104, column: 5, scope: !319)
!551 = !DILocation(line: 104, column: 22, scope: !319, atomGroup: 47, atomRank: 1)
!552 = !DILocation(line: 105, column: 26, scope: !319)
!553 = !DILocation(line: 105, column: 32, scope: !319)
!554 = !DILocation(line: 105, column: 36, scope: !319, atomGroup: 48, atomRank: 2)
!555 = !DILocation(line: 105, column: 5, scope: !319)
!556 = !DILocation(line: 105, column: 22, scope: !319, atomGroup: 48, atomRank: 1)
!557 = !DILocation(line: 107, column: 69, scope: !319)
!558 = !DILocation(line: 107, column: 78, scope: !319)
!559 = !DILocation(line: 107, column: 87, scope: !319)
!560 = !DILocation(line: 107, column: 136, scope: !319)
!561 = !DILocation(line: 107, column: 83, scope: !319, atomGroup: 49, atomRank: 2)
!562 = !DILocation(line: 107, column: 14, scope: !319)
!563 = !DILocation(line: 107, column: 20, scope: !319, atomGroup: 49, atomRank: 1)
!564 = !DILocation(line: 108, column: 5, scope: !319, atomGroup: 102, atomRank: 1)
!565 = !DILocation(line: 109, column: 66, scope: !566)
!566 = distinct !DILexicalBlock(scope: !567, file: !112, line: 108, column: 31)
!567 = distinct !DILexicalBlock(scope: !319, file: !112, line: 108, column: 5)
!568 = !DILocation(line: 109, column: 75, scope: !566)
!569 = !DILocation(line: 109, column: 130, scope: !566)
!570 = !DILocation(line: 109, column: 86, scope: !566)
!571 = !DILocation(line: 109, column: 141, scope: !566)
!572 = !DILocation(line: 109, column: 82, scope: !566, atomGroup: 53, atomRank: 2)
!573 = !DILocation(line: 109, column: 13, scope: !566, atomGroup: 53, atomRank: 1)
!574 = distinct !DIAssignID()
!575 = !DILocation(line: 110, column: 35, scope: !566)
!576 = !DILocation(line: 110, column: 9, scope: !566)
!577 = !DILocation(line: 108, column: 19, scope: !567, atomGroup: 51, atomRank: 1)
!578 = !DILocation(line: 108, column: 5, scope: !319, atomGroup: 52, atomRank: 1)
!579 = distinct !{!579, !580, !581}
!580 = !DILocation(line: 108, column: 5, scope: !319)
!581 = !DILocation(line: 111, column: 5, scope: !319)
!582 = !DILocation(line: 113, column: 19, scope: !319)
!583 = !DILocation(line: 113, column: 28, scope: !319)
!584 = !DILocation(line: 113, column: 18, scope: !319)
!585 = !DILocation(line: 113, column: 71, scope: !319)
!586 = !DILocation(line: 113, column: 80, scope: !319)
!587 = !DILocation(line: 113, column: 129, scope: !319)
!588 = !DILocation(line: 113, column: 76, scope: !319)
!589 = !DILocation(line: 113, column: 38, scope: !319)
!590 = !DILocation(line: 113, column: 146, scope: !319)
!591 = !DILocation(line: 113, column: 137, scope: !319)
!592 = !DILocation(line: 113, column: 5, scope: !319)
!593 = !DILocation(line: 114, column: 17, scope: !319)
!594 = !DILocation(line: 114, column: 26, scope: !319)
!595 = !DILocation(line: 114, column: 16, scope: !319)
!596 = !DILocation(line: 114, column: 5, scope: !319)
!597 = !DILocation(line: 116, column: 62, scope: !319)
!598 = !DILocation(line: 116, column: 71, scope: !319)
!599 = !DILocation(line: 116, column: 80, scope: !319)
!600 = !DILocation(line: 116, column: 129, scope: !319)
!601 = !DILocation(line: 116, column: 76, scope: !319, atomGroup: 56, atomRank: 2)
!602 = !DILocation(line: 116, column: 9, scope: !319, atomGroup: 56, atomRank: 1)
!603 = distinct !DIAssignID()
!604 = !DILocation(line: 117, column: 31, scope: !319)
!605 = !DILocation(line: 117, column: 5, scope: !319)
!606 = !DILocation(line: 118, column: 42, scope: !319)
!607 = !DILocation(line: 118, column: 51, scope: !319)
!608 = !DILocation(line: 118, column: 60, scope: !319)
!609 = !DILocation(line: 118, column: 109, scope: !319)
!610 = !DILocation(line: 118, column: 56, scope: !319)
!611 = !DILocation(line: 118, column: 18, scope: !319)
!612 = !DILocation(line: 118, column: 117, scope: !319)
!613 = !DILocation(line: 118, column: 5, scope: !319)
!614 = !DILocation(line: 119, column: 5, scope: !319)
!615 = !DILocation(line: 121, column: 45, scope: !319)
!616 = !DILocation(line: 121, column: 54, scope: !319)
!617 = !DILocation(line: 121, column: 63, scope: !319)
!618 = !DILocation(line: 121, column: 112, scope: !319)
!619 = !DILocation(line: 121, column: 59, scope: !319, atomGroup: 57, atomRank: 2)
!620 = !DILocation(line: 121, column: 14, scope: !319)
!621 = !DILocation(line: 121, column: 19, scope: !319, atomGroup: 57, atomRank: 1)
!622 = !DILocation(line: 122, column: 50, scope: !319)
!623 = !DILocation(line: 122, column: 59, scope: !319)
!624 = !DILocation(line: 122, column: 68, scope: !319)
!625 = !DILocation(line: 122, column: 117, scope: !319)
!626 = !DILocation(line: 122, column: 64, scope: !319, atomGroup: 58, atomRank: 2)
!627 = !DILocation(line: 122, column: 14, scope: !319)
!628 = !DILocation(line: 122, column: 24, scope: !319, atomGroup: 58, atomRank: 1)
!629 = !DILocation(line: 123, column: 19, scope: !319)
!630 = !DILocation(line: 123, column: 28, scope: !319)
!631 = !DILocation(line: 123, column: 18, scope: !319)
!632 = !DILocation(line: 123, column: 42, scope: !319)
!633 = !DILocation(line: 123, column: 33, scope: !319)
!634 = !DILocation(line: 123, column: 5, scope: !319)
!635 = !DILocation(line: 124, column: 23, scope: !319)
!636 = !DILocation(line: 124, column: 32, scope: !319)
!637 = !DILocation(line: 124, column: 22, scope: !319)
!638 = !DILocation(line: 124, column: 5, scope: !319)
!639 = !DILocation(line: 125, column: 25, scope: !319)
!640 = !DILocation(line: 125, column: 34, scope: !319)
!641 = !DILocation(line: 125, column: 24, scope: !319)
!642 = !DILocation(line: 125, column: 5, scope: !319)
!643 = !DILocation(line: 127, column: 5, scope: !319)
!644 = !DILocation(line: 127, column: 14, scope: !319)
!645 = !DILocation(line: 127, column: 24, scope: !319, atomGroup: 59, atomRank: 1)
!646 = !DILocation(line: 128, column: 5, scope: !319)
!647 = !DILocation(line: 128, column: 14, scope: !319)
!648 = !DILocation(line: 128, column: 18, scope: !319, atomGroup: 60, atomRank: 1)
!649 = !DILocation(line: 129, column: 5, scope: !319)
!650 = !DILocation(line: 129, column: 14, scope: !319)
!651 = !DILocation(line: 129, column: 21, scope: !319, atomGroup: 61, atomRank: 1)
!652 = !DILocation(line: 130, column: 5, scope: !319)
!653 = !DILocation(line: 130, column: 14, scope: !319)
!654 = !DILocation(line: 130, column: 24, scope: !319, atomGroup: 62, atomRank: 1)
!655 = !DILocation(line: 132, column: 37, scope: !319)
!656 = !DILocation(line: 132, column: 53, scope: !319)
!657 = !DILocation(line: 132, column: 58, scope: !319, atomGroup: 63, atomRank: 1)
!658 = !DILocation(line: 133, column: 37, scope: !319)
!659 = !DILocation(line: 133, column: 49, scope: !319)
!660 = !DILocation(line: 133, column: 59, scope: !319, atomGroup: 64, atomRank: 1)
!661 = !DILocation(line: 134, column: 37, scope: !319)
!662 = !DILocation(line: 134, column: 53, scope: !319)
!663 = !DILocation(line: 134, column: 61, scope: !319, atomGroup: 65, atomRank: 1)
!664 = !DILocation(line: 135, column: 37, scope: !319)
!665 = !DILocation(line: 135, column: 5, scope: !319)
!666 = !DILocation(line: 135, column: 61, scope: !319, atomGroup: 66, atomRank: 1)
!667 = !DILocation(line: 136, column: 37, scope: !319)
!668 = !DILocation(line: 136, column: 5, scope: !319)
!669 = !DILocation(line: 136, column: 61, scope: !319, atomGroup: 67, atomRank: 1)
!670 = !DILocation(line: 137, column: 37, scope: !319)
!671 = !DILocation(line: 137, column: 5, scope: !319)
!672 = !DILocation(line: 137, column: 61, scope: !319, atomGroup: 68, atomRank: 1)
!673 = !DILocation(line: 139, column: 41, scope: !674)
!674 = distinct !DILexicalBlock(scope: !675, file: !112, line: 138, column: 29)
!675 = distinct !DILexicalBlock(scope: !319, file: !112, line: 138, column: 5)
!676 = !DILocation(line: 139, column: 57, scope: !674)
!677 = !DILocation(line: 139, column: 65, scope: !674, atomGroup: 72, atomRank: 1)
!678 = !DILocation(line: 139, column: 9, scope: !674)
!679 = !DILocation(line: 139, column: 65, scope: !674, atomGroup: 105, atomRank: 1)
!680 = !DILocation(line: 139, column: 65, scope: !674, atomGroup: 109, atomRank: 1)
!681 = !DILocation(line: 141, column: 37, scope: !319)
!682 = !DILocation(line: 141, column: 53, scope: !319)
!683 = !DILocation(line: 141, column: 62, scope: !319, atomGroup: 75, atomRank: 1)
!684 = !DILocation(line: 142, column: 37, scope: !319)
!685 = !DILocation(line: 142, column: 53, scope: !319)
!686 = !DILocation(line: 142, column: 58, scope: !319, atomGroup: 76, atomRank: 1)
!687 = !DILocation(line: 143, column: 37, scope: !319)
!688 = !DILocation(line: 143, column: 53, scope: !319)
!689 = !DILocation(line: 143, column: 57, scope: !319, atomGroup: 77, atomRank: 1)
!690 = !DILocation(line: 144, column: 37, scope: !319)
!691 = !DILocation(line: 144, column: 49, scope: !319)
!692 = !DILocation(line: 144, column: 58, scope: !319, atomGroup: 78, atomRank: 1)
!693 = !DILocation(line: 145, column: 37, scope: !319)
!694 = !DILocation(line: 145, column: 49, scope: !319)
!695 = !DILocation(line: 145, column: 56, scope: !319, atomGroup: 79, atomRank: 1)
!696 = !DILocation(line: 146, column: 1, scope: !319)
!697 = !DILocation(line: 146, column: 1, scope: !319, atomGroup: 80, atomRank: 1)
!698 = !DISubprogram(name: "Heap_Alloc", scope: !28, file: !28, line: 90, type: !699, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!699 = !DISubroutineType(types: !700)
!700 = !{!701, !33, !21, !33, !33}
!701 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!702 = !DISubprogram(name: "memset", scope: !28, file: !28, line: 88, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{!701, !701, !33, !21}
!705 = !DISubprogram(name: "Sprite_Unpack", scope: !28, file: !28, line: 92, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!701, !701, !701, !708}
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!709 = !DISubprogram(name: "Res_RelocateOffsets", scope: !28, file: !28, line: 94, type: !710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!710 = !DISubroutineType(types: !711)
!711 = !{null, !701, !701, !701}
!712 = !DISubprogram(name: "Flash_Create", scope: !28, file: !28, line: 99, type: !713, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!713 = !DISubroutineType(types: !714)
!714 = !{null, !314, !701, !701}
!715 = !DISubprogram(name: "Flash_Play", scope: !28, file: !28, line: 103, type: !716, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!716 = !DISubroutineType(types: !717)
!717 = !{null, !314, !33}
!718 = !DISubprogram(name: "IconWin_Init", scope: !28, file: !28, line: 121, type: !719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubroutineType(types: !720)
!720 = !{null, !701, !701}
!721 = !DISubprogram(name: "IconWin_Open", scope: !28, file: !28, line: 122, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubroutineType(types: !723)
!723 = !{null}
!724 = !DISubprogram(name: "TextBox_Init", scope: !40, file: !40, line: 33, type: !725, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!725 = !DISubroutineType(types: !726)
!726 = !{null, !727, !701, !21}
!727 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !232, size: 64)
!728 = !DISubprogram(name: "TextBox_SetUnk50", scope: !40, file: !40, line: 34, type: !729, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!729 = !DISubroutineType(types: !730)
!730 = !{null, !727, !33}
!731 = !DISubprogram(name: "TextBox_SetSpacing", scope: !40, file: !40, line: 36, type: !732, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!732 = !DISubroutineType(types: !733)
!733 = !{null, !727, !33, !33}
!734 = distinct !DISubprogram(name: "SimTop_Term", scope: !112, file: !112, line: 149, type: !722, scopeLine: 149, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !735, keyInstructions: true)
!735 = !{!736}
!736 = !DILocalVariable(name: "i", scope: !734, file: !112, line: 150, type: !33)
!737 = !DILocation(line: 152, column: 5, scope: !734)
!738 = !DILocation(line: 0, scope: !734)
!739 = !DILocation(line: 154, column: 24, scope: !740)
!740 = distinct !DILexicalBlock(scope: !741, file: !112, line: 153, column: 29)
!741 = distinct !DILexicalBlock(scope: !734, file: !112, line: 153, column: 5)
!742 = !DILocation(line: 154, column: 33, scope: !740)
!743 = !DILocation(line: 154, column: 23, scope: !740)
!744 = !DILocation(line: 154, column: 9, scope: !740)
!745 = !DILocation(line: 156, column: 9, scope: !746)
!746 = distinct !DILexicalBlock(scope: !734, file: !112, line: 156, column: 9)
!747 = !DILocation(line: 156, column: 18, scope: !746)
!748 = !DILocation(line: 156, column: 22, scope: !746, atomGroup: 6, atomRank: 2)
!749 = !DILocation(line: 156, column: 22, scope: !746, atomGroup: 6, atomRank: 1)
!750 = !DILocation(line: 157, column: 19, scope: !751)
!751 = distinct !DILexicalBlock(scope: !746, file: !112, line: 156, column: 28)
!752 = !DILocation(line: 157, column: 9, scope: !751)
!753 = !DILocation(line: 158, column: 9, scope: !751)
!754 = !DILocation(line: 158, column: 18, scope: !751)
!755 = !DILocation(line: 158, column: 22, scope: !751, atomGroup: 7, atomRank: 1)
!756 = !DILocation(line: 160, column: 9, scope: !757)
!757 = distinct !DILexicalBlock(scope: !734, file: !112, line: 160, column: 9)
!758 = !DILocation(line: 159, column: 5, scope: !751)
!759 = !DILocation(line: 160, column: 17, scope: !757, atomGroup: 8, atomRank: 2)
!760 = !DILocation(line: 160, column: 17, scope: !757, atomGroup: 8, atomRank: 1)
!761 = !DILocation(line: 161, column: 19, scope: !762)
!762 = distinct !DILexicalBlock(scope: !757, file: !112, line: 160, column: 23)
!763 = !DILocation(line: 161, column: 9, scope: !762)
!764 = !DILocation(line: 162, column: 17, scope: !762, atomGroup: 9, atomRank: 1)
!765 = !DILocation(line: 163, column: 5, scope: !762)
!766 = !DILocation(line: 164, column: 1, scope: !734, atomGroup: 10, atomRank: 1)
!767 = !DISubprogram(name: "IconWin_Term", scope: !28, file: !28, line: 125, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = !DISubprogram(name: "Flash_Destroy", scope: !28, file: !28, line: 100, type: !769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!769 = !DISubroutineType(types: !770)
!770 = !{null, !314}
!771 = !DISubprogram(name: "Heap_Free", scope: !28, file: !28, line: 91, type: !772, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!772 = !DISubroutineType(types: !773)
!773 = !{null, !701}
!774 = distinct !DISubprogram(name: "SimTop_Draw", scope: !112, file: !112, line: 167, type: !722, scopeLine: 167, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !775, keyInstructions: true)
!775 = !{!776, !777, !786, !790, !791, !792, !793, !794, !795, !796, !797}
!776 = !DILocalVariable(name: "ref", scope: !774, file: !112, line: 168, type: !292)
!777 = !DILocalVariable(name: "uv", scope: !774, file: !112, line: 169, type: !778)
!778 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !28, line: 44, baseType: !779)
!779 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !28, line: 38, size: 160, elements: !780)
!780 = !{!781, !782, !783, !784, !785}
!781 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !779, file: !28, line: 39, baseType: !33, size: 32)
!782 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !779, file: !28, line: 40, baseType: !33, size: 32, offset: 32)
!783 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !779, file: !28, line: 41, baseType: !33, size: 32, offset: 64)
!784 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !779, file: !28, line: 42, baseType: !33, size: 32, offset: 96)
!785 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !779, file: !28, line: 43, baseType: !33, size: 32, offset: 128)
!786 = !DILocalVariable(name: "name", scope: !774, file: !112, line: 170, type: !787)
!787 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 512, elements: !788)
!788 = !{!789}
!789 = !DISubrange(count: 64)
!790 = !DILocalVariable(name: "flash", scope: !774, file: !112, line: 171, type: !298)
!791 = !DILocalVariable(name: "i", scope: !774, file: !112, line: 172, type: !33)
!792 = !DILocalVariable(name: "x", scope: !774, file: !112, line: 173, type: !33)
!793 = !DILocalVariable(name: "n", scope: !774, file: !112, line: 174, type: !33)
!794 = !DILocalVariable(name: "score", scope: !774, file: !112, line: 175, type: !33)
!795 = !DILocalVariable(name: "star", scope: !774, file: !112, line: 176, type: !33)
!796 = !DILocalVariable(name: "chara", scope: !774, file: !112, line: 177, type: !33)
!797 = !DILocalVariable(name: "face", scope: !774, file: !112, line: 178, type: !26)
!798 = distinct !DIAssignID()
!799 = distinct !DIAssignID()
!800 = !DILocation(line: 0, scope: !774)
!801 = distinct !DIAssignID()
!802 = distinct !DIAssignID()
!803 = !DILocation(line: 168, column: 5, scope: !774)
!804 = !DILocation(line: 169, column: 5, scope: !774)
!805 = !DILocation(line: 170, column: 5, scope: !774)
!806 = !DILocation(line: 180, column: 24, scope: !774)
!807 = !DILocation(line: 180, column: 33, scope: !774)
!808 = !DILocation(line: 180, column: 5, scope: !774)
!809 = !DILocation(line: 181, column: 14, scope: !774)
!810 = !DILocation(line: 181, column: 23, scope: !774)
!811 = !DILocation(line: 182, column: 21, scope: !774)
!812 = !DILocation(line: 182, column: 5, scope: !774)
!813 = !DILocation(line: 183, column: 35, scope: !774)
!814 = !DILocation(line: 183, column: 44, scope: !774)
!815 = !DILocation(line: 183, column: 34, scope: !774)
!816 = !DILocation(line: 183, column: 5, scope: !774)
!817 = !DILocation(line: 184, column: 5, scope: !774)
!818 = !DILocation(line: 185, column: 34, scope: !774)
!819 = !DILocation(line: 185, column: 43, scope: !774)
!820 = !DILocation(line: 185, column: 33, scope: !774)
!821 = !DILocation(line: 185, column: 5, scope: !774)
!822 = !DILocation(line: 187, column: 9, scope: !774)
!823 = !DILocation(line: 187, column: 18, scope: !774)
!824 = !DILocation(line: 187, column: 28, scope: !774, atomGroup: 2, atomRank: 2)
!825 = !DILocation(line: 188, column: 11, scope: !774, atomGroup: 3, atomRank: 1)
!826 = distinct !DIAssignID()
!827 = !DILocation(line: 189, column: 8, scope: !774)
!828 = !DILocation(line: 189, column: 11, scope: !774, atomGroup: 4, atomRank: 1)
!829 = distinct !DIAssignID()
!830 = !DILocation(line: 190, column: 15, scope: !774, atomGroup: 5, atomRank: 2)
!831 = !DILocation(line: 190, column: 8, scope: !774)
!832 = !DILocation(line: 190, column: 11, scope: !774, atomGroup: 5, atomRank: 1)
!833 = distinct !DIAssignID()
!834 = !DILocation(line: 191, column: 8, scope: !774)
!835 = !DILocation(line: 191, column: 11, scope: !774, atomGroup: 6, atomRank: 1)
!836 = distinct !DIAssignID()
!837 = !DILocation(line: 192, column: 5, scope: !774)
!838 = !DILocation(line: 193, column: 5, scope: !774)
!839 = !DILocation(line: 194, column: 5, scope: !774)
!840 = !DILocation(line: 194, column: 14, scope: !774)
!841 = !DILocation(line: 194, column: 24, scope: !774)
!842 = !DILocation(line: 194, column: 24, scope: !774, atomGroup: 7, atomRank: 2)
!843 = !DILocation(line: 194, column: 24, scope: !774, atomGroup: 7, atomRank: 1)
!844 = !DILocation(line: 197, column: 15, scope: !845, atomGroup: 11, atomRank: 1)
!845 = distinct !DILexicalBlock(scope: !846, file: !112, line: 196, column: 29)
!846 = distinct !DILexicalBlock(scope: !774, file: !112, line: 196, column: 5)
!847 = distinct !DIAssignID()
!848 = !DILocation(line: 198, column: 15, scope: !845, atomGroup: 12, atomRank: 1)
!849 = distinct !DIAssignID()
!850 = !DILocation(line: 199, column: 15, scope: !845, atomGroup: 13, atomRank: 1)
!851 = distinct !DIAssignID()
!852 = !DILocation(line: 200, column: 15, scope: !845, atomGroup: 14, atomRank: 1)
!853 = distinct !DIAssignID()
!854 = !DILocation(line: 201, column: 9, scope: !845)
!855 = !DILocation(line: 202, column: 9, scope: !845)
!856 = !DILocation(line: 203, column: 9, scope: !845)
!857 = !DILocation(line: 204, column: 9, scope: !845)
!858 = !DILocation(line: 205, column: 9, scope: !845)
!859 = !DILocation(line: 197, column: 15, scope: !845, atomGroup: 119, atomRank: 1)
!860 = !DILocation(line: 198, column: 15, scope: !845, atomGroup: 120, atomRank: 1)
!861 = !DILocation(line: 199, column: 15, scope: !845, atomGroup: 121, atomRank: 1)
!862 = !DILocation(line: 200, column: 15, scope: !845, atomGroup: 122, atomRank: 1)
!863 = !DILocation(line: 208, column: 11, scope: !774, atomGroup: 17, atomRank: 1)
!864 = distinct !DIAssignID()
!865 = !DILocation(line: 209, column: 11, scope: !774, atomGroup: 18, atomRank: 1)
!866 = distinct !DIAssignID()
!867 = !DILocation(line: 210, column: 11, scope: !774, atomGroup: 19, atomRank: 1)
!868 = distinct !DIAssignID()
!869 = !DILocation(line: 211, column: 11, scope: !774, atomGroup: 20, atomRank: 1)
!870 = distinct !DIAssignID()
!871 = !DILocation(line: 212, column: 5, scope: !774)
!872 = !DILocation(line: 213, column: 5, scope: !774)
!873 = !DILocation(line: 214, column: 9, scope: !874)
!874 = distinct !DILexicalBlock(scope: !774, file: !112, line: 214, column: 9)
!875 = !DILocation(line: 214, column: 18, scope: !874)
!876 = !DILocation(line: 214, column: 22, scope: !874, atomGroup: 21, atomRank: 2)
!877 = !DILocation(line: 0, scope: !874)
!878 = !DILocation(line: 220, column: 11, scope: !774, atomGroup: 22, atomRank: 1)
!879 = distinct !DIAssignID()
!880 = !DILocation(line: 221, column: 11, scope: !774, atomGroup: 23, atomRank: 1)
!881 = distinct !DIAssignID()
!882 = !DILocation(line: 222, column: 11, scope: !774, atomGroup: 24, atomRank: 1)
!883 = distinct !DIAssignID()
!884 = !DILocation(line: 223, column: 11, scope: !774, atomGroup: 25, atomRank: 1)
!885 = distinct !DIAssignID()
!886 = !DILocation(line: 224, column: 5, scope: !774)
!887 = !DILocation(line: 225, column: 5, scope: !774)
!888 = !DILocation(line: 226, column: 9, scope: !889)
!889 = distinct !DILexicalBlock(scope: !774, file: !112, line: 226, column: 9)
!890 = !DILocation(line: 226, column: 18, scope: !889)
!891 = !DILocation(line: 226, column: 22, scope: !889, atomGroup: 26, atomRank: 2)
!892 = !DILocation(line: 226, column: 22, scope: !889, atomGroup: 26, atomRank: 1)
!893 = !DILocation(line: 0, scope: !889)
!894 = !DILocation(line: 232, column: 5, scope: !774, atomGroup: 117, atomRank: 1)
!895 = !DILocation(line: 233, column: 9, scope: !896)
!896 = distinct !DILexicalBlock(scope: !897, file: !112, line: 232, column: 29)
!897 = distinct !DILexicalBlock(scope: !774, file: !112, line: 232, column: 5)
!898 = !DILocation(line: 234, column: 15, scope: !899, atomGroup: 30, atomRank: 2)
!899 = distinct !DILexicalBlock(scope: !896, file: !112, line: 234, column: 13)
!900 = !DILocation(line: 0, scope: !899)
!901 = !DILocation(line: 234, column: 15, scope: !899, atomGroup: 30, atomRank: 1)
!902 = !DILocation(line: 235, column: 26, scope: !903)
!903 = distinct !DILexicalBlock(scope: !899, file: !112, line: 234, column: 21)
!904 = !DILocation(line: 235, column: 30, scope: !903)
!905 = !DILocation(line: 236, column: 9, scope: !903)
!906 = !DILocation(line: 237, column: 26, scope: !907)
!907 = distinct !DILexicalBlock(scope: !899, file: !112, line: 236, column: 16)
!908 = !DILocation(line: 239, column: 20, scope: !896)
!909 = !DILocation(line: 239, column: 25, scope: !896, atomGroup: 33, atomRank: 2)
!910 = !DILocation(line: 239, column: 15, scope: !896, atomGroup: 33, atomRank: 1)
!911 = distinct !DIAssignID()
!912 = !DILocation(line: 240, column: 20, scope: !896)
!913 = !DILocation(line: 240, column: 25, scope: !896, atomGroup: 34, atomRank: 2)
!914 = !DILocation(line: 240, column: 15, scope: !896, atomGroup: 34, atomRank: 1)
!915 = distinct !DIAssignID()
!916 = !DILocation(line: 241, column: 32, scope: !896, atomGroup: 35, atomRank: 2)
!917 = !DILocation(line: 241, column: 15, scope: !896, atomGroup: 35, atomRank: 1)
!918 = distinct !DIAssignID()
!919 = !DILocation(line: 242, column: 32, scope: !896, atomGroup: 36, atomRank: 2)
!920 = !DILocation(line: 242, column: 15, scope: !896, atomGroup: 36, atomRank: 1)
!921 = distinct !DIAssignID()
!922 = !DILocation(line: 243, column: 9, scope: !896)
!923 = !DILocation(line: 244, column: 9, scope: !896)
!924 = !DILocation(line: 245, column: 9, scope: !896)
!925 = !DILocation(line: 246, column: 9, scope: !896)
!926 = !DILocation(line: 0, scope: !927)
!927 = distinct !DILexicalBlock(scope: !896, file: !112, line: 248, column: 13)
!928 = !DILocation(line: 248, column: 15, scope: !927, atomGroup: 37, atomRank: 1)
!929 = !DILocation(line: 249, column: 75, scope: !930)
!930 = distinct !DILexicalBlock(scope: !927, file: !112, line: 248, column: 21)
!931 = !DILocation(line: 249, column: 21, scope: !930)
!932 = !DILocation(line: 249, column: 84, scope: !930, atomGroup: 38, atomRank: 2)
!933 = !DILocation(line: 250, column: 80, scope: !930)
!934 = !DILocation(line: 250, column: 91, scope: !930)
!935 = !DILocation(line: 250, column: 150, scope: !930)
!936 = !DILocation(line: 250, column: 87, scope: !930, atomGroup: 39, atomRank: 2)
!937 = !DILocation(line: 251, column: 53, scope: !930)
!938 = !DILocation(line: 251, column: 53, scope: !930, atomGroup: 40, atomRank: 2)
!939 = !DILocation(line: 251, column: 22, scope: !930)
!940 = !DILocation(line: 251, column: 26, scope: !930)
!941 = !DILocation(line: 251, column: 13, scope: !930)
!942 = !DILocation(line: 251, column: 45, scope: !930, atomGroup: 40, atomRank: 1)
!943 = !DILocation(line: 258, column: 49, scope: !944)
!944 = distinct !DILexicalBlock(scope: !945, file: !112, line: 257, column: 21)
!945 = distinct !DILexicalBlock(scope: !896, file: !112, line: 257, column: 13)
!946 = !DILocation(line: 258, column: 66, scope: !944)
!947 = !DILocation(line: 258, column: 75, scope: !944)
!948 = !DILocation(line: 258, column: 21, scope: !944)
!949 = !DILocation(line: 0, scope: !945)
!950 = !DILocation(line: 262, column: 66, scope: !896)
!951 = !DILocation(line: 262, column: 9, scope: !896)
!952 = !DILocation(line: 264, column: 48, scope: !953)
!953 = distinct !DILexicalBlock(scope: !954, file: !112, line: 263, column: 21)
!954 = distinct !DILexicalBlock(scope: !896, file: !112, line: 263, column: 13)
!955 = !DILocation(line: 264, column: 65, scope: !953)
!956 = !DILocation(line: 264, column: 74, scope: !953)
!957 = !DILocation(line: 264, column: 20, scope: !953)
!958 = !DILocation(line: 265, column: 9, scope: !953)
!959 = !DILocation(line: 253, column: 75, scope: !960)
!960 = distinct !DILexicalBlock(scope: !927, file: !112, line: 252, column: 16)
!961 = !DILocation(line: 253, column: 21, scope: !960)
!962 = !DILocation(line: 253, column: 83, scope: !960, atomGroup: 41, atomRank: 2)
!963 = !DILocation(line: 254, column: 80, scope: !960)
!964 = !DILocation(line: 254, column: 91, scope: !960)
!965 = !DILocation(line: 254, column: 150, scope: !960)
!966 = !DILocation(line: 254, column: 87, scope: !960, atomGroup: 42, atomRank: 2)
!967 = !DILocation(line: 255, column: 38, scope: !960)
!968 = !DILocation(line: 255, column: 38, scope: !960, atomGroup: 43, atomRank: 2)
!969 = !DILocation(line: 255, column: 13, scope: !960)
!970 = !DILocation(line: 255, column: 30, scope: !960, atomGroup: 43, atomRank: 1)
!971 = !DILocation(line: 260, column: 49, scope: !972)
!972 = distinct !DILexicalBlock(scope: !945, file: !112, line: 259, column: 16)
!973 = !DILocation(line: 260, column: 66, scope: !972)
!974 = !DILocation(line: 260, column: 75, scope: !972)
!975 = !DILocation(line: 260, column: 21, scope: !972)
!976 = !DILocation(line: 266, column: 48, scope: !977)
!977 = distinct !DILexicalBlock(scope: !954, file: !112, line: 265, column: 16)
!978 = !DILocation(line: 266, column: 65, scope: !977)
!979 = !DILocation(line: 266, column: 74, scope: !977)
!980 = !DILocation(line: 266, column: 20, scope: !977)
!981 = !DILocation(line: 34, column: 38, scope: !284, inlinedAt: !982)
!982 = distinct !DILocation(line: 268, column: 9, scope: !896)
!983 = !DILocation(line: 0, scope: !954)
!984 = !DILocation(line: 0, scope: !284, inlinedAt: !982)
!985 = !DILocation(line: 33, column: 5, scope: !284, inlinedAt: !982)
!986 = !DILocation(line: 34, column: 47, scope: !284, inlinedAt: !982)
!987 = !DILocation(line: 36, column: 21, scope: !284, inlinedAt: !982)
!988 = !DILocation(line: 36, column: 5, scope: !284, inlinedAt: !982)
!989 = !DILocation(line: 37, column: 9, scope: !307, inlinedAt: !982, atomGroup: 2, atomRank: 2)
!990 = !DILocation(line: 0, scope: !307, inlinedAt: !982)
!991 = !DILocation(line: 42, column: 1, scope: !284, inlinedAt: !982)
!992 = !DILocation(line: 270, column: 15, scope: !896, atomGroup: 50, atomRank: 1)
!993 = distinct !DIAssignID()
!994 = !DILocation(line: 271, column: 15, scope: !896, atomGroup: 51, atomRank: 1)
!995 = distinct !DIAssignID()
!996 = !DILocation(line: 272, column: 15, scope: !896, atomGroup: 52, atomRank: 1)
!997 = distinct !DIAssignID()
!998 = !DILocation(line: 273, column: 15, scope: !896, atomGroup: 53, atomRank: 1)
!999 = distinct !DIAssignID()
!1000 = !DILocation(line: 274, column: 9, scope: !896)
!1001 = !DILocation(line: 275, column: 39, scope: !896)
!1002 = !DILocation(line: 275, column: 48, scope: !896)
!1003 = !DILocation(line: 275, column: 38, scope: !896)
!1004 = !DILocation(line: 275, column: 69, scope: !896)
!1005 = !DILocation(line: 275, column: 59, scope: !896)
!1006 = !DILocation(line: 275, column: 9, scope: !896)
!1007 = !DILocation(line: 232, column: 25, scope: !897, atomGroup: 54, atomRank: 2)
!1008 = !DILocation(line: 232, column: 19, scope: !897, atomGroup: 28, atomRank: 1)
!1009 = !DILocation(line: 232, column: 5, scope: !774, atomGroup: 29, atomRank: 1)
!1010 = distinct !{!1010, !1011, !1012}
!1011 = !DILocation(line: 232, column: 5, scope: !774)
!1012 = !DILocation(line: 276, column: 5, scope: !774)
!1013 = !DILocation(line: 278, column: 5, scope: !774)
!1014 = !DILocation(line: 279, column: 43, scope: !774)
!1015 = !DILocation(line: 279, column: 52, scope: !774)
!1016 = !DILocation(line: 279, column: 68, scope: !774)
!1017 = !DILocation(line: 279, column: 58, scope: !774)
!1018 = !DILocation(line: 279, column: 5, scope: !774)
!1019 = !DILocation(line: 280, column: 5, scope: !774)
!1020 = !DILocation(line: 281, column: 9, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !774, file: !112, line: 281, column: 9)
!1022 = !DILocation(line: 281, column: 18, scope: !1021)
!1023 = !DILocation(line: 281, column: 23, scope: !1021, atomGroup: 56, atomRank: 2)
!1024 = !DILocation(line: 0, scope: !1021)
!1025 = !DILocation(line: 286, column: 5, scope: !774)
!1026 = !DILocation(line: 287, column: 5, scope: !774)
!1027 = !DILocation(line: 290, column: 21, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !1029, file: !112, line: 289, column: 29)
!1029 = distinct !DILexicalBlock(scope: !774, file: !112, line: 289, column: 5)
!1030 = !DILocation(line: 290, column: 30, scope: !1028)
!1031 = !DILocation(line: 290, column: 20, scope: !1028)
!1032 = !DILocation(line: 290, column: 9, scope: !1028)
!1033 = !DILocation(line: 292, column: 5, scope: !774)
!1034 = !DILocation(line: 293, column: 1, scope: !774)
!1035 = !DILocation(line: 293, column: 1, scope: !774, atomGroup: 62, atomRank: 1)
!1036 = !DISubprogram(name: "Sprite_DrawPicture", scope: !28, file: !28, line: 93, type: !1037, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1037 = !DISubroutineType(types: !1038)
!1038 = !{null, !701, !33, !33, !33}
!1039 = !DISubprogram(name: "FlashAnim_Blink", scope: !28, file: !28, line: 110, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1040 = !DISubroutineType(types: !1041)
!1041 = !{null, !314, !315, !708, !33}
!1042 = !DISubprogram(name: "FlashAnim_Talk", scope: !28, file: !28, line: 111, type: !1040, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1043 = !DISubprogram(name: "Flash_ClipSetUv", scope: !28, file: !28, line: 108, type: !1044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1044 = !DISubroutineType(types: !1045)
!1045 = !{null, !314, !315, !1046}
!1046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !778, size: 64)
!1047 = !DISubprogram(name: "sprintf", scope: !28, file: !28, line: 87, type: !1048, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1048 = !DISubroutineType(types: !1049)
!1049 = !{!33, !287, !1050, null}
!1050 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1051, size: 64)
!1051 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !133)
!1052 = !DISubprogram(name: "Num_DrawChild", scope: !40, file: !40, line: 39, type: !1053, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = !DISubroutineType(types: !1054)
!1054 = !{null, !314, !287, !287, !33, !33, !33, !33, !33, !33, !33}
!1055 = !DISubprogram(name: "FlashAnim_Sheet", scope: !28, file: !28, line: 113, type: !1056, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1056 = !DISubroutineType(types: !1057)
!1057 = !{null, !314, !315, !708, !708, !1046, !33, !33, !33}
!1058 = !DISubprogram(name: "TextBox_AttachLine", scope: !40, file: !40, line: 37, type: !1059, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1059 = !DISubroutineType(types: !1060)
!1060 = !{null, !314, !315, !33, !33, !33, !727}
!1061 = !DISubprogram(name: "Flash_Draw", scope: !28, file: !28, line: 102, type: !769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1062 = !DISubprogram(name: "IconWin_Draw", scope: !28, file: !28, line: 124, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1063 = distinct !DISubprogram(name: "SimTop_Update", scope: !112, file: !112, line: 303, type: !722, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1064, keyInstructions: true)
!1064 = !{!1065}
!1065 = !DILocalVariable(name: "i", scope: !1063, file: !112, line: 304, type: !33)
!1066 = !DILocation(line: 306, column: 9, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1063, file: !112, line: 306, column: 9)
!1068 = !DILocation(line: 306, column: 20, scope: !1067)
!1069 = !DILocation(line: 306, column: 26, scope: !1067)
!1070 = !DILocation(line: 306, column: 26, scope: !1067, atomGroup: 1, atomRank: 2)
!1071 = !DILocation(line: 306, column: 26, scope: !1067, atomGroup: 1, atomRank: 1)
!1072 = !DILocation(line: 309, column: 9, scope: !1073)
!1073 = distinct !DILexicalBlock(scope: !1063, file: !112, line: 309, column: 9)
!1074 = !DILocation(line: 309, column: 18, scope: !1073)
!1075 = !DILocation(line: 309, column: 24, scope: !1073, atomGroup: 3, atomRank: 2)
!1076 = !DILocation(line: 309, column: 24, scope: !1073, atomGroup: 3, atomRank: 1)
!1077 = !DILocation(line: 310, column: 23, scope: !1078, atomGroup: 4, atomRank: 2)
!1078 = distinct !DILexicalBlock(scope: !1073, file: !112, line: 309, column: 29)
!1079 = !DILocation(line: 310, column: 23, scope: !1078, atomGroup: 4, atomRank: 1)
!1080 = !DILocation(line: 313, column: 24, scope: !1081)
!1081 = distinct !DILexicalBlock(scope: !1082, file: !112, line: 312, column: 29)
!1082 = distinct !DILexicalBlock(scope: !1063, file: !112, line: 312, column: 5)
!1083 = !DILocation(line: 311, column: 5, scope: !1078)
!1084 = !DILocation(line: 0, scope: !1063)
!1085 = !DILocation(line: 313, column: 33, scope: !1081)
!1086 = !DILocation(line: 313, column: 23, scope: !1081)
!1087 = !DILocation(line: 313, column: 9, scope: !1081)
!1088 = !DILocation(line: 315, column: 1, scope: !1063, atomGroup: 10, atomRank: 1)
!1089 = !DISubprogram(name: "Flash_Advance", scope: !28, file: !28, line: 101, type: !769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1090 = distinct !DISubprogram(name: "SimTop_UpdateVoice", scope: !112, file: !112, line: 318, type: !722, scopeLine: 318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1091 = !DILocation(line: 319, column: 9, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1090, file: !112, line: 319, column: 9)
!1093 = !DILocation(line: 319, column: 20, scope: !1092)
!1094 = !DILocation(line: 319, column: 26, scope: !1092)
!1095 = !DILocation(line: 319, column: 26, scope: !1092, atomGroup: 1, atomRank: 2)
!1096 = !DILocation(line: 319, column: 26, scope: !1092, atomGroup: 1, atomRank: 1)
!1097 = !DILocation(line: 322, column: 9, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !1090, file: !112, line: 322, column: 9)
!1099 = !DILocation(line: 322, column: 18, scope: !1098)
!1100 = !DILocation(line: 322, column: 28, scope: !1098, atomGroup: 3, atomRank: 2)
!1101 = !DILocation(line: 322, column: 28, scope: !1098, atomGroup: 3, atomRank: 1)
!1102 = !DILocation(line: 323, column: 22, scope: !1103)
!1103 = distinct !DILexicalBlock(scope: !1104, file: !112, line: 323, column: 13)
!1104 = distinct !DILexicalBlock(scope: !1098, file: !112, line: 322, column: 34)
!1105 = !DILocation(line: 323, column: 31, scope: !1103, atomGroup: 4, atomRank: 2)
!1106 = !DILocation(line: 323, column: 31, scope: !1103, atomGroup: 4, atomRank: 1)
!1107 = !DILocation(line: 326, column: 22, scope: !1108)
!1108 = distinct !DILexicalBlock(scope: !1104, file: !112, line: 326, column: 13)
!1109 = !DILocation(line: 326, column: 32, scope: !1108, atomGroup: 6, atomRank: 2)
!1110 = !DILocation(line: 326, column: 38, scope: !1108, atomGroup: 6, atomRank: 1)
!1111 = !DILocation(line: 326, column: 41, scope: !1108)
!1112 = !DILocation(line: 326, column: 58, scope: !1108, atomGroup: 7, atomRank: 2)
!1113 = !DILocation(line: 336, column: 13, scope: !1090)
!1114 = !DILocation(line: 326, column: 63, scope: !1108, atomGroup: 7, atomRank: 1)
!1115 = !DILocation(line: 326, column: 75, scope: !1108)
!1116 = !DILocation(line: 326, column: 96, scope: !1108)
!1117 = !DILocation(line: 326, column: 84, scope: !1108, atomGroup: 8, atomRank: 2)
!1118 = !DILocation(line: 326, column: 63, scope: !1108, atomGroup: 8, atomRank: 1)
!1119 = !DILocation(line: 327, column: 25, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1121, file: !112, line: 327, column: 17)
!1121 = distinct !DILexicalBlock(scope: !1108, file: !112, line: 326, column: 107)
!1122 = !DILocation(line: 327, column: 37, scope: !1120)
!1123 = !DILocation(line: 327, column: 37, scope: !1120, atomGroup: 9, atomRank: 2)
!1124 = !DILocation(line: 327, column: 37, scope: !1120, atomGroup: 9, atomRank: 1)
!1125 = !DILocation(line: 328, column: 17, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1120, file: !112, line: 327, column: 51)
!1127 = !DILocation(line: 329, column: 17, scope: !1126)
!1128 = !DILocation(line: 329, column: 26, scope: !1126)
!1129 = !DILocation(line: 329, column: 36, scope: !1126, atomGroup: 10, atomRank: 1)
!1130 = !DILocation(line: 330, column: 13, scope: !1126)
!1131 = !DILocation(line: 334, column: 28, scope: !1132, atomGroup: 12, atomRank: 1)
!1132 = distinct !DILexicalBlock(scope: !1098, file: !112, line: 333, column: 12)
!1133 = !DILocation(line: 336, column: 22, scope: !1090)
!1134 = !DILocation(line: 336, column: 22, scope: !1090, atomGroup: 13, atomRank: 2)
!1135 = !DILocation(line: 336, column: 5, scope: !1090, atomGroup: 13, atomRank: 1)
!1136 = !DILocation(line: 0, scope: !1137)
!1137 = distinct !DILexicalBlock(scope: !1090, file: !112, line: 336, column: 32)
!1138 = !DILocation(line: 353, column: 5, scope: !1090)
!1139 = !DILocation(line: 353, column: 14, scope: !1090)
!1140 = !DILocation(line: 353, column: 23, scope: !1090, atomGroup: 24, atomRank: 1)
!1141 = !DILocation(line: 354, column: 28, scope: !1090)
!1142 = !DILocation(line: 354, column: 37, scope: !1090)
!1143 = !DILocation(line: 354, column: 65, scope: !1090)
!1144 = !DILocation(line: 354, column: 5, scope: !1090)
!1145 = !DILocation(line: 355, column: 26, scope: !1090)
!1146 = !DILocation(line: 355, column: 35, scope: !1090)
!1147 = !DILocation(line: 355, column: 35, scope: !1090, atomGroup: 25, atomRank: 2)
!1148 = !DILocation(line: 355, column: 14, scope: !1090)
!1149 = !DILocation(line: 355, column: 24, scope: !1090, atomGroup: 25, atomRank: 1)
!1150 = !DILocation(line: 356, column: 1, scope: !1090)
!1151 = !DILocation(line: 356, column: 1, scope: !1090, atomGroup: 26, atomRank: 1)
!1152 = !DISubprogram(name: "Voice_GetStat", scope: !28, file: !28, line: 126, type: !1153, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1153 = !DISubroutineType(types: !1154)
!1154 = !{!33, !33}
!1155 = !DISubprogram(name: "Snd_PlaySe", scope: !40, file: !40, line: 8, type: !1156, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1156 = !DISubroutineType(types: !1157)
!1157 = !{!33, !21, !33}
!1158 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !28, file: !28, line: 127, type: !1159, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1159 = !DISubroutineType(types: !1160)
!1160 = !{null, !701, !33, !33}
!1161 = distinct !DISubprogram(name: "SimTop_Input", scope: !112, file: !112, line: 368, type: !1162, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1164, keyInstructions: true)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{null, !708}
!1164 = !{!1165, !1166, !1167, !1168, !1169, !1170}
!1165 = !DILocalVariable(name: "result", arg: 1, scope: !1161, file: !112, line: 368, type: !708)
!1166 = !DILocalVariable(name: "up", scope: !1161, file: !112, line: 369, type: !33)
!1167 = !DILocalVariable(name: "down", scope: !1161, file: !112, line: 370, type: !33)
!1168 = !DILocalVariable(name: "right", scope: !1161, file: !112, line: 371, type: !33)
!1169 = !DILocalVariable(name: "confirm", scope: !1161, file: !112, line: 372, type: !33)
!1170 = !DILocalVariable(name: "cancel", scope: !1161, file: !112, line: 373, type: !33)
!1171 = distinct !DIAssignID()
!1172 = !DILocalVariable(name: "ref", scope: !1173, file: !112, line: 473, type: !292)
!1173 = distinct !DISubprogram(name: "SimTop_ClipGoto", scope: !112, file: !112, line: 472, type: !1174, scopeLine: 472, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1176, keyInstructions: true)
!1174 = !DISubroutineType(types: !1175)
!1175 = !{null, !33, !33, !287}
!1176 = !{!1177, !1178, !1179, !1172, !1180, !1181}
!1177 = !DILocalVariable(name: "movie", arg: 1, scope: !1173, file: !112, line: 472, type: !33)
!1178 = !DILocalVariable(name: "level", arg: 2, scope: !1173, file: !112, line: 472, type: !33)
!1179 = !DILocalVariable(name: "label", arg: 3, scope: !1173, file: !112, line: 472, type: !287)
!1180 = !DILocalVariable(name: "name", scope: !1173, file: !112, line: 474, type: !787)
!1181 = !DILocalVariable(name: "flash", scope: !1173, file: !112, line: 475, type: !298)
!1182 = !DILocation(line: 0, scope: !1173, inlinedAt: !1183)
!1183 = distinct !DILocation(line: 399, column: 13, scope: !1184)
!1184 = distinct !DILexicalBlock(scope: !1185, file: !112, line: 394, column: 26)
!1185 = distinct !DILexicalBlock(scope: !1186, file: !112, line: 394, column: 20)
!1186 = distinct !DILexicalBlock(scope: !1187, file: !112, line: 385, column: 13)
!1187 = distinct !DILexicalBlock(scope: !1161, file: !112, line: 383, column: 29)
!1188 = distinct !DIAssignID()
!1189 = distinct !DIAssignID()
!1190 = !DILocation(line: 0, scope: !1173, inlinedAt: !1191)
!1191 = distinct !DILocation(line: 395, column: 13, scope: !1184)
!1192 = distinct !DIAssignID()
!1193 = distinct !DIAssignID()
!1194 = !DILocation(line: 0, scope: !1173, inlinedAt: !1195)
!1195 = distinct !DILocation(line: 390, column: 13, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !1186, file: !112, line: 385, column: 17)
!1197 = distinct !DIAssignID()
!1198 = distinct !DIAssignID()
!1199 = !DILocation(line: 0, scope: !1173, inlinedAt: !1200)
!1200 = distinct !DILocation(line: 386, column: 13, scope: !1196)
!1201 = distinct !DIAssignID()
!1202 = distinct !DIAssignID()
!1203 = !DILocation(line: 0, scope: !1173, inlinedAt: !1204)
!1204 = distinct !DILocation(line: 379, column: 9, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1206, file: !112, line: 378, column: 32)
!1206 = distinct !DILexicalBlock(scope: !1161, file: !112, line: 378, column: 9)
!1207 = distinct !DIAssignID()
!1208 = !DILocation(line: 0, scope: !1161)
!1209 = !DILocation(line: 369, column: 22, scope: !1161)
!1210 = !DILocation(line: 369, column: 33, scope: !1161, atomGroup: 1, atomRank: 2)
!1211 = !DILocation(line: 370, column: 35, scope: !1161, atomGroup: 2, atomRank: 2)
!1212 = !DILocation(line: 371, column: 36, scope: !1161, atomGroup: 3, atomRank: 2)
!1213 = !DILocation(line: 372, column: 27, scope: !1161)
!1214 = !DILocation(line: 372, column: 39, scope: !1161, atomGroup: 4, atomRank: 2)
!1215 = !DILocation(line: 373, column: 38, scope: !1161, atomGroup: 5, atomRank: 2)
!1216 = !DILocation(line: 375, column: 11, scope: !1217)
!1217 = distinct !DILexicalBlock(scope: !1161, file: !112, line: 375, column: 9)
!1218 = !DILocation(line: 375, column: 29, scope: !1217)
!1219 = !DILocation(line: 375, column: 35, scope: !1217)
!1220 = !DILocation(line: 375, column: 35, scope: !1217, atomGroup: 6, atomRank: 2)
!1221 = !DILocation(line: 375, column: 9, scope: !1217, atomGroup: 6, atomRank: 1)
!1222 = !DILocation(line: 378, column: 20, scope: !1206)
!1223 = !DILocation(line: 378, column: 26, scope: !1206)
!1224 = !DILocation(line: 378, column: 26, scope: !1206, atomGroup: 8, atomRank: 2)
!1225 = !DILocation(line: 378, column: 9, scope: !1206, atomGroup: 8, atomRank: 1)
!1226 = !DILocation(line: 473, column: 5, scope: !1173, inlinedAt: !1204)
!1227 = !DILocation(line: 474, column: 5, scope: !1173, inlinedAt: !1204)
!1228 = !DILocation(line: 475, column: 47, scope: !1173, inlinedAt: !1204)
!1229 = !DILocation(line: 477, column: 48, scope: !1173, inlinedAt: !1204)
!1230 = !DILocation(line: 477, column: 39, scope: !1173, inlinedAt: !1204)
!1231 = !DILocation(line: 477, column: 59, scope: !1173, inlinedAt: !1204)
!1232 = !DILocation(line: 477, column: 5, scope: !1173, inlinedAt: !1204)
!1233 = !DILocation(line: 478, column: 21, scope: !1173, inlinedAt: !1204)
!1234 = !DILocation(line: 478, column: 5, scope: !1173, inlinedAt: !1204)
!1235 = !DILocation(line: 479, column: 5, scope: !1173, inlinedAt: !1204)
!1236 = !DILocation(line: 480, column: 1, scope: !1173, inlinedAt: !1204)
!1237 = !DILocation(line: 380, column: 9, scope: !1205)
!1238 = !DILocation(line: 380, column: 18, scope: !1205)
!1239 = !DILocation(line: 380, column: 27, scope: !1205, atomGroup: 9, atomRank: 1)
!1240 = !DILocation(line: 381, column: 9, scope: !1205)
!1241 = !DILocation(line: 381, column: 18, scope: !1205)
!1242 = !DILocation(line: 381, column: 24, scope: !1205)
!1243 = !DILocation(line: 381, column: 24, scope: !1205, atomGroup: 10, atomRank: 2)
!1244 = !DILocation(line: 381, column: 24, scope: !1205, atomGroup: 10, atomRank: 1)
!1245 = !DILocation(line: 383, column: 13, scope: !1161)
!1246 = !DILocation(line: 382, column: 5, scope: !1205)
!1247 = !DILocation(line: 383, column: 22, scope: !1161)
!1248 = !DILocation(line: 383, column: 22, scope: !1161, atomGroup: 11, atomRank: 2)
!1249 = !DILocation(line: 383, column: 5, scope: !1161, atomGroup: 11, atomRank: 1)
!1250 = !DILocation(line: 385, column: 13, scope: !1186, atomGroup: 12, atomRank: 2)
!1251 = !DILocation(line: 385, column: 13, scope: !1186, atomGroup: 12, atomRank: 1)
!1252 = !DILocation(line: 473, column: 5, scope: !1173, inlinedAt: !1200)
!1253 = !DILocation(line: 474, column: 5, scope: !1173, inlinedAt: !1200)
!1254 = !DILocation(line: 475, column: 47, scope: !1173, inlinedAt: !1200)
!1255 = !DILocation(line: 477, column: 48, scope: !1173, inlinedAt: !1200)
!1256 = !DILocation(line: 477, column: 39, scope: !1173, inlinedAt: !1200)
!1257 = !DILocation(line: 477, column: 59, scope: !1173, inlinedAt: !1200)
!1258 = !DILocation(line: 477, column: 5, scope: !1173, inlinedAt: !1200)
!1259 = !DILocation(line: 478, column: 21, scope: !1173, inlinedAt: !1200)
!1260 = !DILocation(line: 478, column: 5, scope: !1173, inlinedAt: !1200)
!1261 = !DILocation(line: 479, column: 5, scope: !1173, inlinedAt: !1200)
!1262 = !DILocation(line: 480, column: 1, scope: !1173, inlinedAt: !1200)
!1263 = !DILocation(line: 387, column: 19, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1196, file: !112, line: 387, column: 17)
!1265 = !DILocation(line: 387, column: 28, scope: !1264)
!1266 = !DILocation(line: 387, column: 41, scope: !1264)
!1267 = !DILocation(line: 387, column: 17, scope: !1264)
!1268 = !DILocation(line: 387, column: 17, scope: !1264, atomGroup: 13, atomRank: 2)
!1269 = !DILocation(line: 387, column: 17, scope: !1264, atomGroup: 13, atomRank: 1)
!1270 = !DILocation(line: 387, column: 48, scope: !1264, atomGroup: 14, atomRank: 2)
!1271 = !DILocation(line: 387, column: 48, scope: !1264, atomGroup: 14, atomRank: 1)
!1272 = !DILocation(line: 388, column: 17, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1264, file: !112, line: 387, column: 53)
!1274 = !DILocation(line: 388, column: 26, scope: !1273)
!1275 = !DILocation(line: 388, column: 39, scope: !1273)
!1276 = !DILocation(line: 388, column: 46, scope: !1273, atomGroup: 15, atomRank: 1)
!1277 = !DILocation(line: 389, column: 13, scope: !1273)
!1278 = !DILocation(line: 473, column: 5, scope: !1173, inlinedAt: !1195)
!1279 = !DILocation(line: 474, column: 5, scope: !1173, inlinedAt: !1195)
!1280 = !DILocation(line: 475, column: 38, scope: !1173, inlinedAt: !1195)
!1281 = !DILocation(line: 475, column: 47, scope: !1173, inlinedAt: !1195)
!1282 = !DILocation(line: 477, column: 48, scope: !1173, inlinedAt: !1195)
!1283 = !DILocation(line: 477, column: 39, scope: !1173, inlinedAt: !1195)
!1284 = !DILocation(line: 477, column: 59, scope: !1173, inlinedAt: !1195)
!1285 = !DILocation(line: 477, column: 5, scope: !1173, inlinedAt: !1195)
!1286 = !DILocation(line: 478, column: 21, scope: !1173, inlinedAt: !1195)
!1287 = !DILocation(line: 478, column: 5, scope: !1173, inlinedAt: !1195)
!1288 = !DILocation(line: 479, column: 5, scope: !1173, inlinedAt: !1195)
!1289 = !DILocation(line: 480, column: 1, scope: !1173, inlinedAt: !1195)
!1290 = !DILocation(line: 391, column: 13, scope: !1196)
!1291 = !DILocation(line: 392, column: 51, scope: !1196)
!1292 = !DILocation(line: 392, column: 60, scope: !1196)
!1293 = !DILocation(line: 392, column: 73, scope: !1196)
!1294 = !DILocation(line: 392, column: 33, scope: !1196)
!1295 = !DILocation(line: 392, column: 33, scope: !1196, atomGroup: 16, atomRank: 2)
!1296 = !DILocation(line: 392, column: 22, scope: !1196)
!1297 = !DILocation(line: 392, column: 31, scope: !1196, atomGroup: 16, atomRank: 1)
!1298 = !DILocation(line: 393, column: 13, scope: !1196)
!1299 = !DILocation(line: 393, column: 22, scope: !1196)
!1300 = !DILocation(line: 393, column: 27, scope: !1196, atomGroup: 17, atomRank: 1)
!1301 = !DILocation(line: 394, column: 9, scope: !1196)
!1302 = !DILocation(line: 394, column: 20, scope: !1185, atomGroup: 18, atomRank: 2)
!1303 = !DILocation(line: 394, column: 20, scope: !1185, atomGroup: 18, atomRank: 1)
!1304 = !DILocation(line: 473, column: 5, scope: !1173, inlinedAt: !1191)
!1305 = !DILocation(line: 474, column: 5, scope: !1173, inlinedAt: !1191)
!1306 = !DILocation(line: 475, column: 47, scope: !1173, inlinedAt: !1191)
!1307 = !DILocation(line: 477, column: 48, scope: !1173, inlinedAt: !1191)
!1308 = !DILocation(line: 477, column: 39, scope: !1173, inlinedAt: !1191)
!1309 = !DILocation(line: 477, column: 59, scope: !1173, inlinedAt: !1191)
!1310 = !DILocation(line: 477, column: 5, scope: !1173, inlinedAt: !1191)
!1311 = !DILocation(line: 478, column: 21, scope: !1173, inlinedAt: !1191)
!1312 = !DILocation(line: 478, column: 5, scope: !1173, inlinedAt: !1191)
!1313 = !DILocation(line: 479, column: 5, scope: !1173, inlinedAt: !1191)
!1314 = !DILocation(line: 480, column: 1, scope: !1173, inlinedAt: !1191)
!1315 = !DILocation(line: 396, column: 19, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1184, file: !112, line: 396, column: 17)
!1317 = !DILocation(line: 396, column: 28, scope: !1316)
!1318 = !DILocation(line: 396, column: 41, scope: !1316)
!1319 = !DILocation(line: 396, column: 17, scope: !1316)
!1320 = !DILocation(line: 396, column: 17, scope: !1316, atomGroup: 19, atomRank: 2)
!1321 = !DILocation(line: 396, column: 17, scope: !1316, atomGroup: 19, atomRank: 1)
!1322 = !DILocation(line: 396, column: 48, scope: !1316, atomGroup: 20, atomRank: 2)
!1323 = !DILocation(line: 396, column: 48, scope: !1316, atomGroup: 20, atomRank: 1)
!1324 = !DILocation(line: 397, column: 17, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !1316, file: !112, line: 396, column: 54)
!1326 = !DILocation(line: 397, column: 26, scope: !1325)
!1327 = !DILocation(line: 397, column: 39, scope: !1325)
!1328 = !DILocation(line: 397, column: 46, scope: !1325, atomGroup: 21, atomRank: 1)
!1329 = !DILocation(line: 398, column: 13, scope: !1325)
!1330 = !DILocation(line: 473, column: 5, scope: !1173, inlinedAt: !1183)
!1331 = !DILocation(line: 474, column: 5, scope: !1173, inlinedAt: !1183)
!1332 = !DILocation(line: 475, column: 38, scope: !1173, inlinedAt: !1183)
!1333 = !DILocation(line: 475, column: 47, scope: !1173, inlinedAt: !1183)
!1334 = !DILocation(line: 477, column: 48, scope: !1173, inlinedAt: !1183)
!1335 = !DILocation(line: 477, column: 39, scope: !1173, inlinedAt: !1183)
!1336 = !DILocation(line: 477, column: 59, scope: !1173, inlinedAt: !1183)
!1337 = !DILocation(line: 477, column: 5, scope: !1173, inlinedAt: !1183)
!1338 = !DILocation(line: 478, column: 21, scope: !1173, inlinedAt: !1183)
!1339 = !DILocation(line: 478, column: 5, scope: !1173, inlinedAt: !1183)
!1340 = !DILocation(line: 479, column: 5, scope: !1173, inlinedAt: !1183)
!1341 = !DILocation(line: 480, column: 1, scope: !1173, inlinedAt: !1183)
!1342 = !DILocation(line: 400, column: 13, scope: !1184)
!1343 = !DILocation(line: 401, column: 51, scope: !1184)
!1344 = !DILocation(line: 401, column: 60, scope: !1184)
!1345 = !DILocation(line: 401, column: 73, scope: !1184)
!1346 = !DILocation(line: 401, column: 33, scope: !1184)
!1347 = !DILocation(line: 401, column: 33, scope: !1184, atomGroup: 22, atomRank: 2)
!1348 = !DILocation(line: 401, column: 22, scope: !1184)
!1349 = !DILocation(line: 401, column: 31, scope: !1184, atomGroup: 22, atomRank: 1)
!1350 = !DILocation(line: 402, column: 13, scope: !1184)
!1351 = !DILocation(line: 402, column: 22, scope: !1184)
!1352 = !DILocation(line: 402, column: 27, scope: !1184, atomGroup: 23, atomRank: 1)
!1353 = !DILocation(line: 403, column: 9, scope: !1184)
!1354 = !DILocation(line: 403, column: 20, scope: !1355, atomGroup: 24, atomRank: 2)
!1355 = distinct !DILexicalBlock(scope: !1185, file: !112, line: 403, column: 20)
!1356 = !DILocation(line: 403, column: 20, scope: !1355, atomGroup: 24, atomRank: 1)
!1357 = !DILocation(line: 404, column: 30, scope: !1358)
!1358 = distinct !DILexicalBlock(scope: !1355, file: !112, line: 403, column: 29)
!1359 = !DILocation(line: 404, column: 21, scope: !1358, atomGroup: 25, atomRank: 2)
!1360 = !DILocation(line: 404, column: 13, scope: !1358, atomGroup: 25, atomRank: 1)
!1361 = !DILocation(line: 406, column: 26, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1358, file: !112, line: 404, column: 38)
!1363 = !DILocation(line: 406, column: 32, scope: !1362)
!1364 = !DILocation(line: 406, column: 32, scope: !1362, atomGroup: 26, atomRank: 2)
!1365 = !DILocation(line: 406, column: 32, scope: !1362, atomGroup: 26, atomRank: 1)
!1366 = !DILocation(line: 407, column: 17, scope: !1362)
!1367 = !DILocation(line: 407, column: 26, scope: !1362)
!1368 = !DILocation(line: 407, column: 32, scope: !1362)
!1369 = !DILocation(line: 407, column: 32, scope: !1362, atomGroup: 27, atomRank: 2)
!1370 = !DILocation(line: 407, column: 32, scope: !1362, atomGroup: 27, atomRank: 1)
!1371 = !DILocation(line: 408, column: 17, scope: !1362)
!1372 = !DILocation(line: 408, column: 26, scope: !1362)
!1373 = !DILocation(line: 408, column: 32, scope: !1362, atomGroup: 28, atomRank: 1)
!1374 = !DILocation(line: 409, column: 17, scope: !1362, atomGroup: 29, atomRank: 1)
!1375 = !DILocation(line: 411, column: 32, scope: !1362, atomGroup: 30, atomRank: 1)
!1376 = !DILocation(line: 412, column: 34, scope: !1362)
!1377 = !DILocation(line: 412, column: 43, scope: !1362)
!1378 = !DILocation(line: 412, column: 33, scope: !1362)
!1379 = !DILocation(line: 412, column: 17, scope: !1362)
!1380 = !DILocation(line: 413, column: 17, scope: !1362, atomGroup: 31, atomRank: 1)
!1381 = !DILocation(line: 415, column: 32, scope: !1362, atomGroup: 32, atomRank: 1)
!1382 = !DILocation(line: 416, column: 17, scope: !1362)
!1383 = !DILocation(line: 416, column: 26, scope: !1362)
!1384 = !DILocation(line: 416, column: 31, scope: !1362, atomGroup: 33, atomRank: 1)
!1385 = !DILocation(line: 417, column: 34, scope: !1362)
!1386 = !DILocation(line: 417, column: 43, scope: !1362)
!1387 = !DILocation(line: 417, column: 33, scope: !1362)
!1388 = !DILocation(line: 417, column: 17, scope: !1362)
!1389 = !DILocation(line: 418, column: 17, scope: !1362, atomGroup: 34, atomRank: 1)
!1390 = !DILocation(line: 420, column: 13, scope: !1358)
!1391 = !DILocation(line: 421, column: 13, scope: !1358)
!1392 = !DILocation(line: 422, column: 13, scope: !1358)
!1393 = !DILocation(line: 422, column: 22, scope: !1358)
!1394 = !DILocation(line: 422, column: 27, scope: !1358, atomGroup: 35, atomRank: 1)
!1395 = !DILocation(line: 423, column: 9, scope: !1358)
!1396 = !DILocation(line: 423, column: 20, scope: !1397, atomGroup: 36, atomRank: 2)
!1397 = distinct !DILexicalBlock(scope: !1355, file: !112, line: 423, column: 20)
!1398 = !DILocation(line: 423, column: 20, scope: !1397, atomGroup: 36, atomRank: 1)
!1399 = !DILocation(line: 424, column: 13, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1397, file: !112, line: 423, column: 28)
!1401 = !DILocation(line: 425, column: 21, scope: !1400, atomGroup: 37, atomRank: 1)
!1402 = !DILocation(line: 426, column: 30, scope: !1400)
!1403 = !DILocation(line: 426, column: 39, scope: !1400)
!1404 = !DILocation(line: 426, column: 29, scope: !1400)
!1405 = !DILocation(line: 426, column: 13, scope: !1400)
!1406 = !DILocation(line: 427, column: 13, scope: !1400)
!1407 = !DILocation(line: 428, column: 9, scope: !1400)
!1408 = !DILocation(line: 429, column: 22, scope: !1409)
!1409 = distinct !DILexicalBlock(scope: !1397, file: !112, line: 428, column: 16)
!1410 = !DILocation(line: 429, column: 26, scope: !1409)
!1411 = !DILocation(line: 429, column: 26, scope: !1409, atomGroup: 38, atomRank: 2)
!1412 = !DILocation(line: 429, column: 26, scope: !1409, atomGroup: 38, atomRank: 1)
!1413 = !DILocation(line: 430, column: 17, scope: !1414)
!1414 = distinct !DILexicalBlock(scope: !1409, file: !112, line: 430, column: 17)
!1415 = !DILocation(line: 430, column: 26, scope: !1414)
!1416 = !DILocation(line: 430, column: 31, scope: !1414, atomGroup: 39, atomRank: 2)
!1417 = !DILocation(line: 430, column: 31, scope: !1414, atomGroup: 39, atomRank: 1)
!1418 = !DILocation(line: 431, column: 31, scope: !1419, atomGroup: 40, atomRank: 1)
!1419 = distinct !DILexicalBlock(scope: !1414, file: !112, line: 430, column: 41)
!1420 = !DILocation(line: 432, column: 54, scope: !1419)
!1421 = !DILocation(line: 432, column: 37, scope: !1419)
!1422 = !DILocation(line: 432, column: 37, scope: !1419, atomGroup: 41, atomRank: 2)
!1423 = !DILocation(line: 432, column: 17, scope: !1419)
!1424 = !DILocation(line: 432, column: 26, scope: !1419)
!1425 = !DILocation(line: 432, column: 35, scope: !1419, atomGroup: 41, atomRank: 1)
!1426 = !DILocation(line: 433, column: 13, scope: !1419)
!1427 = !DILocation(line: 437, column: 13, scope: !1428, atomGroup: 43, atomRank: 2)
!1428 = distinct !DILexicalBlock(scope: !1187, file: !112, line: 437, column: 13)
!1429 = !DILocation(line: 437, column: 16, scope: !1428, atomGroup: 43, atomRank: 1)
!1430 = !DILocation(line: 437, column: 28, scope: !1428)
!1431 = !DILocation(line: 437, column: 32, scope: !1428, atomGroup: 44, atomRank: 2)
!1432 = !DILocation(line: 437, column: 16, scope: !1428, atomGroup: 44, atomRank: 1)
!1433 = !DILocation(line: 438, column: 39, scope: !1434)
!1434 = distinct !DILexicalBlock(scope: !1428, file: !112, line: 437, column: 38)
!1435 = !DILocation(line: 438, column: 29, scope: !1434)
!1436 = !DILocation(line: 438, column: 13, scope: !1434)
!1437 = !DILocation(line: 439, column: 13, scope: !1434)
!1438 = !DILocation(line: 439, column: 22, scope: !1434)
!1439 = !DILocation(line: 439, column: 25, scope: !1434)
!1440 = !DILocation(line: 439, column: 25, scope: !1434, atomGroup: 45, atomRank: 2)
!1441 = !DILocation(line: 439, column: 25, scope: !1434, atomGroup: 45, atomRank: 1)
!1442 = !DILocation(line: 440, column: 31, scope: !1434)
!1443 = !DILocation(line: 440, column: 40, scope: !1434)
!1444 = !DILocation(line: 440, column: 44, scope: !1434, atomGroup: 46, atomRank: 2)
!1445 = !DILocation(line: 440, column: 22, scope: !1434)
!1446 = !DILocation(line: 440, column: 29, scope: !1434, atomGroup: 46, atomRank: 1)
!1447 = !DILocation(line: 441, column: 13, scope: !1434)
!1448 = !DILocation(line: 442, column: 9, scope: !1434)
!1449 = !DILocation(line: 442, column: 20, scope: !1450, atomGroup: 47, atomRank: 2)
!1450 = distinct !DILexicalBlock(scope: !1428, file: !112, line: 442, column: 20)
!1451 = !DILocation(line: 442, column: 25, scope: !1450, atomGroup: 47, atomRank: 1)
!1452 = !DILocation(line: 442, column: 37, scope: !1450)
!1453 = !DILocation(line: 442, column: 40, scope: !1450)
!1454 = !DILocalVariable(name: "n", scope: !1455, file: !112, line: 363, type: !34)
!1455 = distinct !DISubprogram(name: "SimTop_RecordCount", scope: !112, file: !112, line: 362, type: !1456, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1458, keyInstructions: true)
!1456 = !DISubroutineType(types: !1457)
!1457 = !{!34}
!1458 = !{!1454}
!1459 = !DILocation(line: 0, scope: !1455, inlinedAt: !1460)
!1460 = distinct !DILocation(line: 442, column: 45, scope: !1450)
!1461 = !DILocation(line: 364, column: 67, scope: !1455, inlinedAt: !1460)
!1462 = !DILocation(line: 364, column: 72, scope: !1455, inlinedAt: !1460)
!1463 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 3, atomRank: 1)
!1464 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 127, atomRank: 1)
!1465 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 130, atomRank: 1)
!1466 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 133, atomRank: 1)
!1467 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 136, atomRank: 1)
!1468 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 139, atomRank: 1)
!1469 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 142, atomRank: 1)
!1470 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 145, atomRank: 1)
!1471 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 148, atomRank: 1)
!1472 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1460, atomGroup: 151, atomRank: 1)
!1473 = !DILocation(line: 442, column: 43, scope: !1450, atomGroup: 48, atomRank: 2)
!1474 = !DILocation(line: 442, column: 25, scope: !1450, atomGroup: 48, atomRank: 1)
!1475 = !DILocation(line: 443, column: 39, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1450, file: !112, line: 442, column: 67)
!1477 = !DILocation(line: 443, column: 29, scope: !1476)
!1478 = !DILocation(line: 443, column: 13, scope: !1476)
!1479 = !DILocation(line: 444, column: 13, scope: !1476)
!1480 = !DILocation(line: 444, column: 22, scope: !1476)
!1481 = !DILocation(line: 444, column: 25, scope: !1476)
!1482 = !DILocation(line: 444, column: 25, scope: !1476, atomGroup: 49, atomRank: 2)
!1483 = !DILocation(line: 444, column: 25, scope: !1476, atomGroup: 49, atomRank: 1)
!1484 = !DILocation(line: 445, column: 31, scope: !1476)
!1485 = !DILocation(line: 445, column: 40, scope: !1476)
!1486 = !DILocation(line: 445, column: 44, scope: !1476, atomGroup: 50, atomRank: 2)
!1487 = !DILocation(line: 445, column: 22, scope: !1476)
!1488 = !DILocation(line: 445, column: 29, scope: !1476, atomGroup: 50, atomRank: 1)
!1489 = !DILocation(line: 446, column: 13, scope: !1476)
!1490 = !DILocation(line: 447, column: 9, scope: !1476)
!1491 = !DILocation(line: 447, column: 20, scope: !1492, atomGroup: 51, atomRank: 2)
!1492 = distinct !DILexicalBlock(scope: !1450, file: !112, line: 447, column: 20)
!1493 = !DILocation(line: 447, column: 20, scope: !1492, atomGroup: 51, atomRank: 1)
!1494 = !DILocation(line: 448, column: 28, scope: !1495, atomGroup: 52, atomRank: 1)
!1495 = distinct !DILexicalBlock(scope: !1492, file: !112, line: 447, column: 28)
!1496 = !DILocation(line: 449, column: 30, scope: !1495)
!1497 = !DILocation(line: 449, column: 39, scope: !1495)
!1498 = !DILocation(line: 449, column: 29, scope: !1495)
!1499 = !DILocation(line: 449, column: 13, scope: !1495)
!1500 = !DILocation(line: 450, column: 13, scope: !1495)
!1501 = !DILocation(line: 451, column: 9, scope: !1495)
!1502 = !DILocation(line: 454, column: 13, scope: !1503, atomGroup: 54, atomRank: 2)
!1503 = distinct !DILexicalBlock(scope: !1187, file: !112, line: 454, column: 13)
!1504 = !DILocation(line: 454, column: 21, scope: !1503, atomGroup: 54, atomRank: 1)
!1505 = !DILocation(line: 455, column: 26, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1507, file: !112, line: 455, column: 17)
!1507 = distinct !DILexicalBlock(scope: !1503, file: !112, line: 454, column: 31)
!1508 = !DILocation(line: 455, column: 31, scope: !1506, atomGroup: 56, atomRank: 2)
!1509 = !DILocation(line: 455, column: 31, scope: !1506, atomGroup: 56, atomRank: 1)
!1510 = !DILocation(line: 456, column: 30, scope: !1511, atomGroup: 57, atomRank: 2)
!1511 = distinct !DILexicalBlock(scope: !1506, file: !112, line: 455, column: 37)
!1512 = !DILocation(line: 456, column: 30, scope: !1511, atomGroup: 57, atomRank: 1)
!1513 = !DILocation(line: 457, column: 13, scope: !1511)
!1514 = !DILocation(line: 458, column: 32, scope: !1515, atomGroup: 58, atomRank: 1)
!1515 = distinct !DILexicalBlock(scope: !1506, file: !112, line: 457, column: 20)
!1516 = !DILocation(line: 459, column: 34, scope: !1515)
!1517 = !DILocation(line: 459, column: 43, scope: !1515)
!1518 = !DILocation(line: 459, column: 33, scope: !1515)
!1519 = !DILocation(line: 459, column: 17, scope: !1515)
!1520 = !DILocation(line: 461, column: 13, scope: !1507)
!1521 = !DILocation(line: 462, column: 9, scope: !1507)
!1522 = !DILocation(line: 462, column: 20, scope: !1523, atomGroup: 59, atomRank: 2)
!1523 = distinct !DILexicalBlock(scope: !1503, file: !112, line: 462, column: 20)
!1524 = !DILocation(line: 462, column: 20, scope: !1523, atomGroup: 59, atomRank: 1)
!1525 = !DILocation(line: 463, column: 28, scope: !1526, atomGroup: 60, atomRank: 1)
!1526 = distinct !DILexicalBlock(scope: !1523, file: !112, line: 462, column: 28)
!1527 = !DILocation(line: 464, column: 30, scope: !1526)
!1528 = !DILocation(line: 464, column: 39, scope: !1526)
!1529 = !DILocation(line: 464, column: 29, scope: !1526)
!1530 = !DILocation(line: 464, column: 13, scope: !1526)
!1531 = !DILocation(line: 465, column: 13, scope: !1526)
!1532 = !DILocation(line: 466, column: 9, scope: !1526)
!1533 = !DILocation(line: 469, column: 1, scope: !1161, atomGroup: 62, atomRank: 1)
!1534 = distinct !DIAssignID()
!1535 = !DILocation(line: 0, scope: !1173)
!1536 = distinct !DIAssignID()
!1537 = !DILocation(line: 473, column: 5, scope: !1173)
!1538 = !DILocation(line: 474, column: 5, scope: !1173)
!1539 = !DILocation(line: 475, column: 38, scope: !1173)
!1540 = !DILocation(line: 475, column: 47, scope: !1173)
!1541 = !DILocation(line: 475, column: 38, scope: !1173, atomGroup: 1, atomRank: 2)
!1542 = !DILocation(line: 477, column: 48, scope: !1173)
!1543 = !DILocation(line: 477, column: 39, scope: !1173)
!1544 = !DILocation(line: 477, column: 59, scope: !1173)
!1545 = !DILocation(line: 477, column: 5, scope: !1173)
!1546 = !DILocation(line: 478, column: 21, scope: !1173)
!1547 = !DILocation(line: 478, column: 5, scope: !1173)
!1548 = !DILocation(line: 479, column: 5, scope: !1173)
!1549 = !DILocation(line: 480, column: 1, scope: !1173)
!1550 = !DILocation(line: 480, column: 1, scope: !1173, atomGroup: 2, atomRank: 1)
!1551 = !DISubprogram(name: "Flash_GotoLabel", scope: !28, file: !28, line: 104, type: !1552, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1552 = !DISubroutineType(types: !1553)
!1553 = !{null, !314, !287, !33}
!1554 = !DISubprogram(name: "Voice_StopWithLip", scope: !40, file: !40, line: 42, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1555 = !DISubprogram(name: "ColorFade_StartOut", scope: !28, file: !28, line: 140, type: !1556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1556 = !DISubroutineType(types: !1557)
!1557 = !{null, !33, !33, !33, !33}
!1558 = !DISubprogram(name: "Rand_Range", scope: !28, file: !28, line: 98, type: !1559, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1559 = !DISubroutineType(types: !1560)
!1560 = !{!21, !21}
!1561 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !28, file: !28, line: 106, type: !1562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1562 = !DISubroutineType(types: !1563)
!1563 = !{null, !314, !315, !287}
!1564 = distinct !DISubprogram(name: "SimTop_Run", scope: !112, file: !112, line: 486, type: !1153, scopeLine: 486, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1565, keyInstructions: true)
!1565 = !{!1566, !1567, !1568, !1569, !1570, !1571, !1572, !1573, !1640, !1641, !1642, !1643, !1678, !1681, !1682}
!1566 = !DILocalVariable(name: "section", arg: 1, scope: !1564, file: !112, line: 486, type: !33)
!1567 = !DILocalVariable(name: "result", scope: !1564, file: !112, line: 487, type: !33)
!1568 = !DILocalVariable(name: "cursor", scope: !1564, file: !112, line: 491, type: !34)
!1569 = !DILocalVariable(name: "page", scope: !1564, file: !112, line: 491, type: !34)
!1570 = !DILocalVariable(name: "scroll", scope: !1564, file: !112, line: 491, type: !34)
!1571 = !DILocalVariable(name: "classic", scope: !1564, file: !112, line: 491, type: !34)
!1572 = !DILocalVariable(name: "release", scope: !1564, file: !112, line: 491, type: !34)
!1573 = !DILocalVariable(name: "view", scope: !1574, file: !112, line: 500, type: !1577)
!1574 = distinct !DILexicalBlock(scope: !1575, file: !112, line: 499, column: 21)
!1575 = distinct !DILexicalBlock(scope: !1576, file: !112, line: 499, column: 12)
!1576 = distinct !DILexicalBlock(scope: !1564, file: !112, line: 494, column: 15)
!1577 = !DIDerivedType(tag: DW_TAG_typedef, name: "SimDragonView", file: !6, line: 43, baseType: !1578)
!1578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SimDragonView", file: !6, line: 17, size: 11488, elements: !1579)
!1579 = !{!1580, !1581, !1582, !1583, !1584, !1585, !1586, !1587, !1588, !1589, !1590, !1591, !1592, !1593, !1594, !1595, !1596, !1597, !1598, !1599, !1600, !1601, !1605, !1609, !1610, !1611, !1612, !1613, !1614, !1615, !1616}
!1580 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1578, file: !6, line: 18, baseType: !34, size: 32)
!1581 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !1578, file: !6, line: 19, baseType: !34, size: 32, offset: 32)
!1582 = !DIDerivedType(tag: DW_TAG_member, name: "disabled", scope: !1578, file: !6, line: 20, baseType: !7, size: 32, offset: 64)
!1583 = !DIDerivedType(tag: DW_TAG_member, name: "fighter", scope: !1578, file: !6, line: 21, baseType: !34, size: 32, offset: 96)
!1584 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !1578, file: !6, line: 22, baseType: !34, size: 32, offset: 128)
!1585 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !1578, file: !6, line: 23, baseType: !34, size: 32, offset: 160)
!1586 = !DIDerivedType(tag: DW_TAG_member, name: "day", scope: !1578, file: !6, line: 24, baseType: !34, size: 32, offset: 192)
!1587 = !DIDerivedType(tag: DW_TAG_member, name: "daysPerRound", scope: !1578, file: !6, line: 25, baseType: !34, size: 32, offset: 224)
!1588 = !DIDerivedType(tag: DW_TAG_member, name: "campaign", scope: !1578, file: !6, line: 25, baseType: !34, size: 32, offset: 256)
!1589 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1578, file: !6, line: 26, baseType: !34, size: 32, offset: 288)
!1590 = !DIDerivedType(tag: DW_TAG_member, name: "attack", scope: !1578, file: !6, line: 27, baseType: !34, size: 32, offset: 320)
!1591 = !DIDerivedType(tag: DW_TAG_member, name: "defense", scope: !1578, file: !6, line: 28, baseType: !34, size: 32, offset: 352)
!1592 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !1578, file: !6, line: 29, baseType: !34, size: 32, offset: 384)
!1593 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !1578, file: !6, line: 30, baseType: !34, size: 32, offset: 416)
!1594 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 448)
!1595 = !DIDerivedType(tag: DW_TAG_member, name: "choice", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 480)
!1596 = !DIDerivedType(tag: DW_TAG_member, name: "waitKey", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 512)
!1597 = !DIDerivedType(tag: DW_TAG_member, name: "face", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 544)
!1598 = !DIDerivedType(tag: DW_TAG_member, name: "hasFace", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 576)
!1599 = !DIDerivedType(tag: DW_TAG_member, name: "guest3d", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 608)
!1600 = !DIDerivedType(tag: DW_TAG_member, name: "levelUp", scope: !1578, file: !6, line: 31, baseType: !34, size: 32, offset: 640)
!1601 = !DIDerivedType(tag: DW_TAG_member, name: "message", scope: !1578, file: !6, line: 32, baseType: !1602, size: 4096, offset: 672)
!1602 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 4096, elements: !1603)
!1603 = !{!1604}
!1604 = !DISubrange(count: 512)
!1605 = !DIDerivedType(tag: DW_TAG_member, name: "carried", scope: !1578, file: !6, line: 33, baseType: !1606, size: 2304, offset: 4768)
!1606 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 2304, elements: !1607)
!1607 = !{!49, !1608}
!1608 = !DISubrange(count: 96)
!1609 = !DIDerivedType(tag: DW_TAG_member, name: "opponent", scope: !1578, file: !6, line: 34, baseType: !34, size: 32, offset: 7072)
!1610 = !DIDerivedType(tag: DW_TAG_member, name: "limit", scope: !1578, file: !6, line: 35, baseType: !34, size: 32, offset: 7104)
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "changeKind", scope: !1578, file: !6, line: 35, baseType: !34, size: 32, offset: 7136)
!1612 = !DIDerivedType(tag: DW_TAG_member, name: "changeAmount", scope: !1578, file: !6, line: 35, baseType: !34, size: 32, offset: 7168)
!1613 = !DIDerivedType(tag: DW_TAG_member, name: "healthPreview", scope: !1578, file: !6, line: 36, baseType: !34, size: 32, offset: 7200)
!1614 = !DIDerivedType(tag: DW_TAG_member, name: "minHealthChange", scope: !1578, file: !6, line: 37, baseType: !34, size: 32, offset: 7232)
!1615 = !DIDerivedType(tag: DW_TAG_member, name: "maxHealthChange", scope: !1578, file: !6, line: 38, baseType: !34, size: 32, offset: 7264)
!1616 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !1578, file: !6, line: 42, baseType: !1617, size: 4192, offset: 7296)
!1617 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1578, file: !6, line: 39, size: 4192, elements: !1618)
!1618 = !{!1619, !1620, !1621, !1622, !1623, !1624, !1625, !1626, !1628, !1629, !1630, !1631, !1632, !1633, !1637}
!1619 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1617, file: !6, line: 40, baseType: !34, size: 32)
!1620 = !DIDerivedType(tag: DW_TAG_member, name: "outcome", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 32)
!1621 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 64)
!1622 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 96)
!1623 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 128)
!1624 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 160)
!1625 = !DIDerivedType(tag: DW_TAG_member, name: "rows", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 192)
!1626 = !DIDerivedType(tag: DW_TAG_member, name: "values", scope: !1617, file: !6, line: 40, baseType: !1627, size: 96, offset: 224)
!1627 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 96, elements: !48)
!1628 = !DIDerivedType(tag: DW_TAG_member, name: "bonusId", scope: !1617, file: !6, line: 40, baseType: !1627, size: 96, offset: 320)
!1629 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !1617, file: !6, line: 40, baseType: !1627, size: 96, offset: 416)
!1630 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 512)
!1631 = !DIDerivedType(tag: DW_TAG_member, name: "convert", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 544)
!1632 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1617, file: !6, line: 40, baseType: !34, size: 32, offset: 576)
!1633 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !1617, file: !6, line: 41, baseType: !1634, size: 2688, offset: 608)
!1634 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 2688, elements: !1635)
!1635 = !{!49, !1636}
!1636 = !DISubrange(count: 112)
!1637 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !1617, file: !6, line: 41, baseType: !1638, size: 896, offset: 3296)
!1638 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 896, elements: !1639)
!1639 = !{!1636}
!1640 = !DILocalVariable(name: "keys", scope: !1574, file: !112, line: 504, type: !34)
!1641 = !DILocalVariable(name: "repeat", scope: !1574, file: !112, line: 504, type: !34)
!1642 = !DILocalVariable(name: "delta", scope: !1574, file: !112, line: 505, type: !34)
!1643 = !DILocalVariable(name: "v", scope: !1644, file: !112, line: 521, type: !1645)
!1644 = distinct !DILexicalBlock(scope: !1576, file: !112, line: 520, column: 9)
!1645 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mission100View", file: !1646, line: 8, baseType: !1647)
!1646 = !DIFile(filename: "port/include/mission100_view.h", directory: "/tmp/bt3")
!1647 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1646, line: 3, size: 24928, elements: !1648)
!1648 = !{!1649, !1650, !1651, !1652, !1653, !1654, !1655, !1656, !1657, !1659, !1660, !1661, !1662, !1663, !1664, !1665, !1669, !1673, !1677}
!1649 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1647, file: !1646, line: 4, baseType: !34, size: 32)
!1650 = !DIDerivedType(tag: DW_TAG_member, name: "speaker", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 32)
!1651 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 64)
!1652 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 96)
!1653 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 128)
!1654 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 160)
!1655 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 192)
!1656 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 224)
!1657 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !1647, file: !1646, line: 5, baseType: !1658, size: 160, offset: 256)
!1658 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 160, elements: !114)
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1647, file: !1646, line: 5, baseType: !1658, size: 160, offset: 416)
!1660 = !DIDerivedType(tag: DW_TAG_member, name: "opponents", scope: !1647, file: !1646, line: 5, baseType: !1658, size: 160, offset: 576)
!1661 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !1647, file: !1646, line: 5, baseType: !1658, size: 160, offset: 736)
!1662 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1647, file: !1646, line: 5, baseType: !34, size: 32, offset: 896)
!1663 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !1647, file: !1646, line: 6, baseType: !34, size: 32, offset: 928)
!1664 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1647, file: !1646, line: 6, baseType: !1627, size: 96, offset: 960)
!1665 = !DIDerivedType(tag: DW_TAG_member, name: "help", scope: !1647, file: !1646, line: 7, baseType: !1666, size: 14400, offset: 1056)
!1666 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 14400, elements: !1667)
!1667 = !{!1668}
!1668 = !DISubrange(count: 1800)
!1669 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !1647, file: !1646, line: 7, baseType: !1670, size: 6400, offset: 15456)
!1670 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 6400, elements: !1671)
!1671 = !{!115, !1672}
!1672 = !DISubrange(count: 160)
!1673 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !1647, file: !1646, line: 7, baseType: !1674, size: 1536, offset: 21856)
!1674 = !DICompositeType(tag: DW_TAG_array_type, baseType: !133, size: 1536, elements: !1675)
!1675 = !{!1676}
!1676 = !DISubrange(count: 192)
!1677 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1647, file: !1646, line: 7, baseType: !1674, size: 1536, offset: 23392)
!1678 = !DILocalVariable(name: "available", scope: !1679, file: !112, line: 527, type: !34)
!1679 = distinct !DILexicalBlock(scope: !1680, file: !112, line: 526, column: 28)
!1680 = distinct !DILexicalBlock(scope: !1644, file: !112, line: 526, column: 16)
!1681 = !DILocalVariable(name: "i", scope: !1679, file: !112, line: 529, type: !34)
!1682 = !DILocalVariable(name: "rec", scope: !1683, file: !112, line: 530, type: !1685)
!1683 = distinct !DILexicalBlock(scope: !1684, file: !112, line: 529, column: 43)
!1684 = distinct !DILexicalBlock(scope: !1679, file: !112, line: 529, column: 17)
!1685 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !87, size: 32)
!1686 = distinct !DIAssignID()
!1687 = !DILocation(line: 0, scope: !1564)
!1688 = distinct !DIAssignID()
!1689 = !DILocation(line: 0, scope: !1574)
!1690 = distinct !DIAssignID()
!1691 = !DILocation(line: 0, scope: !1644)
!1692 = !DILocation(line: 487, column: 5, scope: !1564)
!1693 = !DILocation(line: 487, column: 9, scope: !1564, atomGroup: 1, atomRank: 1)
!1694 = distinct !DIAssignID()
!1695 = !DILocation(line: 489, column: 5, scope: !1564)
!1696 = !DILocation(line: 490, column: 48, scope: !1564)
!1697 = !DILocation(line: 490, column: 60, scope: !1564)
!1698 = !DILocation(line: 490, column: 20, scope: !1564)
!1699 = !DILocation(line: 490, column: 5, scope: !1564)
!1700 = !DILocation(line: 491, column: 16, scope: !1564)
!1701 = !DILocation(line: 491, column: 16, scope: !1564, atomGroup: 2, atomRank: 2)
!1702 = !DILocation(line: 493, column: 5, scope: !1564)
!1703 = !DILocation(line: 499, column: 12, scope: !1575, atomGroup: 160, atomRank: 1)
!1704 = !DILocation(line: 495, column: 9, scope: !1576)
!1705 = !DILocation(line: 496, column: 9, scope: !1576)
!1706 = !DILocation(line: 497, column: 9, scope: !1576)
!1707 = !DILocation(line: 498, column: 9, scope: !1576)
!1708 = !DILocation(line: 500, column: 13, scope: !1574)
!1709 = !DILocation(line: 500, column: 27, scope: !1574, atomGroup: 8, atomRank: 1)
!1710 = distinct !DIAssignID()
!1711 = distinct !DIAssignID()
!1712 = !DILocation(line: 500, column: 47, scope: !1574, atomGroup: 9, atomRank: 1)
!1713 = distinct !DIAssignID()
!1714 = !DILocation(line: 500, column: 71, scope: !1574, atomGroup: 10, atomRank: 1)
!1715 = distinct !DIAssignID()
!1716 = !DILocation(line: 500, column: 95, scope: !1574, atomGroup: 12, atomRank: 2)
!1717 = !DILocation(line: 500, column: 91, scope: !1574, atomGroup: 12, atomRank: 1)
!1718 = !DILocation(line: 500, column: 90, scope: !1574, atomGroup: 11, atomRank: 1)
!1719 = distinct !DIAssignID()
!1720 = !DILocation(line: 501, column: 13, scope: !1574)
!1721 = !DILocation(line: 502, column: 13, scope: !1574)
!1722 = !DILocation(line: 502, column: 29, scope: !1574)
!1723 = !DILocation(line: 502, column: 41, scope: !1574)
!1724 = !DILocation(line: 503, column: 16, scope: !1725, atomGroup: 13, atomRank: 2)
!1725 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 503, column: 16)
!1726 = !DILocation(line: 503, column: 16, scope: !1725, atomGroup: 13, atomRank: 1)
!1727 = !DILocation(line: 503, column: 28, scope: !1728, atomGroup: 14, atomRank: 1)
!1728 = distinct !DILexicalBlock(scope: !1729, file: !112, line: 503, column: 28)
!1729 = distinct !DILexicalBlock(scope: !1725, file: !112, line: 503, column: 24)
!1730 = !DILocation(line: 503, column: 74, scope: !1729, atomGroup: 16, atomRank: 1)
!1731 = distinct !{!1731, !1732, !1733}
!1732 = !DILocation(line: 494, column: 5, scope: !1564)
!1733 = !DILocation(line: 563, column: 5, scope: !1564)
!1734 = !DILocation(line: 504, column: 58, scope: !1574, atomGroup: 18, atomRank: 2)
!1735 = !DILocation(line: 505, column: 30, scope: !1574)
!1736 = !DILocation(line: 505, column: 30, scope: !1574, atomGroup: 20, atomRank: 2)
!1737 = !DILocation(line: 505, column: 23, scope: !1574, atomGroup: 20, atomRank: 1)
!1738 = !DILocation(line: 506, column: 132, scope: !1739)
!1739 = distinct !DILexicalBlock(scope: !1740, file: !112, line: 506, column: 79)
!1740 = distinct !DILexicalBlock(scope: !1741, file: !112, line: 506, column: 33)
!1741 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 506, column: 16)
!1742 = !DILocation(line: 506, column: 20, scope: !1741, atomGroup: 21, atomRank: 2)
!1743 = !DILocation(line: 506, column: 24, scope: !1741, atomGroup: 21, atomRank: 1)
!1744 = !DILocation(line: 506, column: 34, scope: !1740)
!1745 = !DILocation(line: 506, column: 64, scope: !1740)
!1746 = !DILocation(line: 506, column: 70, scope: !1740)
!1747 = !DILocation(line: 506, column: 73, scope: !1740, atomGroup: 23, atomRank: 2)
!1748 = !DILocation(line: 506, column: 85, scope: !1739, atomGroup: 24, atomRank: 2)
!1749 = !DILocation(line: 506, column: 88, scope: !1739, atomGroup: 24, atomRank: 1)
!1750 = !DILocation(line: 506, column: 91, scope: !1739)
!1751 = !DILocation(line: 506, column: 91, scope: !1739, atomGroup: 25, atomRank: 2)
!1752 = !DILocation(line: 506, column: 88, scope: !1739, atomGroup: 25, atomRank: 1)
!1753 = !DILocation(line: 506, column: 135, scope: !1739, atomGroup: 26, atomRank: 2)
!1754 = !DILocation(line: 506, column: 112, scope: !1739)
!1755 = !DILocation(line: 507, column: 24, scope: !1756, atomGroup: 27, atomRank: 1)
!1756 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 507, column: 16)
!1757 = !DILocation(line: 507, column: 40, scope: !1758, atomGroup: 29, atomRank: 2)
!1758 = distinct !DILexicalBlock(scope: !1756, file: !112, line: 507, column: 33)
!1759 = !DILocation(line: 507, column: 57, scope: !1760, atomGroup: 30, atomRank: 1)
!1760 = distinct !DILexicalBlock(scope: !1758, file: !112, line: 507, column: 51)
!1761 = !DILocation(line: 507, column: 115, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1758, file: !112, line: 507, column: 108)
!1763 = !DILocation(line: 507, column: 114, scope: !1762, atomGroup: 32, atomRank: 2)
!1764 = !DILocation(line: 507, column: 114, scope: !1762, atomGroup: 32, atomRank: 1)
!1765 = !DILocation(line: 507, column: 143, scope: !1762, atomGroup: 33, atomRank: 2)
!1766 = !DILocation(line: 507, column: 136, scope: !1762)
!1767 = !DILocation(line: 515, column: 35, scope: !1574)
!1768 = !DILocation(line: 508, column: 20, scope: !1769)
!1769 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 508, column: 16)
!1770 = !DILocation(line: 508, column: 20, scope: !1769, atomGroup: 34, atomRank: 2)
!1771 = !DILocation(line: 508, column: 20, scope: !1769, atomGroup: 34, atomRank: 1)
!1772 = !DILocation(line: 508, column: 33, scope: !1773)
!1773 = distinct !DILexicalBlock(scope: !1769, file: !112, line: 508, column: 32)
!1774 = !DILocation(line: 508, column: 52, scope: !1775, atomGroup: 35, atomRank: 1)
!1775 = distinct !DILexicalBlock(scope: !1773, file: !112, line: 508, column: 52)
!1776 = !DILocation(line: 509, column: 22, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 509, column: 16)
!1778 = !DILocation(line: 509, column: 22, scope: !1777, atomGroup: 40, atomRank: 2)
!1779 = !DILocation(line: 509, column: 16, scope: !1777, atomGroup: 40, atomRank: 1)
!1780 = !DILocation(line: 511, column: 13, scope: !1574)
!1781 = !DILocation(line: 512, column: 22, scope: !1782, atomGroup: 45, atomRank: 1)
!1782 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 512, column: 16)
!1783 = !DILocation(line: 512, column: 47, scope: !1784, atomGroup: 47, atomRank: 2)
!1784 = distinct !DILexicalBlock(scope: !1782, file: !112, line: 512, column: 35)
!1785 = !DILocation(line: 512, column: 59, scope: !1784, atomGroup: 49, atomRank: 1)
!1786 = !DILocation(line: 513, column: 22, scope: !1787, atomGroup: 50, atomRank: 1)
!1787 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 513, column: 16)
!1788 = !DILocation(line: 513, column: 46, scope: !1789)
!1789 = distinct !DILexicalBlock(scope: !1787, file: !112, line: 513, column: 35)
!1790 = !DILocation(line: 513, column: 65, scope: !1789)
!1791 = !DILocation(line: 516, column: 9, scope: !1575)
!1792 = !DILocation(line: 499, column: 12, scope: !1575, atomGroup: 159, atomRank: 1)
!1793 = !DILocation(line: 514, column: 22, scope: !1794, atomGroup: 54, atomRank: 1)
!1794 = distinct !DILexicalBlock(scope: !1574, file: !112, line: 514, column: 16)
!1795 = !DILocation(line: 514, column: 38, scope: !1794)
!1796 = !DILocation(line: 514, column: 38, scope: !1794, atomGroup: 56, atomRank: 2)
!1797 = !DILocation(line: 514, column: 35, scope: !1794, atomGroup: 56, atomRank: 1)
!1798 = !DILocation(line: 515, column: 29, scope: !1574)
!1799 = !DILocation(line: 515, column: 13, scope: !1574)
!1800 = distinct !DIAssignID()
!1801 = !DILocation(line: 515, column: 65, scope: !1574, atomGroup: 60, atomRank: 1)
!1802 = !DILocation(line: 491, column: 71, scope: !1564, atomGroup: 6, atomRank: 1)
!1803 = !DILocation(line: 306, column: 9, scope: !1067, inlinedAt: !1804)
!1804 = distinct !DILocation(line: 517, column: 9, scope: !1576)
!1805 = !DILocation(line: 306, column: 20, scope: !1067, inlinedAt: !1804)
!1806 = !DILocation(line: 306, column: 26, scope: !1067, inlinedAt: !1804)
!1807 = !DILocation(line: 306, column: 26, scope: !1067, inlinedAt: !1804, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 306, column: 26, scope: !1067, inlinedAt: !1804, atomGroup: 1, atomRank: 1)
!1809 = !DILocation(line: 309, column: 9, scope: !1073, inlinedAt: !1804)
!1810 = !DILocation(line: 309, column: 18, scope: !1073, inlinedAt: !1804)
!1811 = !DILocation(line: 309, column: 24, scope: !1073, inlinedAt: !1804, atomGroup: 3, atomRank: 2)
!1812 = !DILocation(line: 309, column: 24, scope: !1073, inlinedAt: !1804, atomGroup: 3, atomRank: 1)
!1813 = !DILocation(line: 310, column: 23, scope: !1078, inlinedAt: !1804, atomGroup: 4, atomRank: 2)
!1814 = !DILocation(line: 310, column: 23, scope: !1078, inlinedAt: !1804, atomGroup: 4, atomRank: 1)
!1815 = !DILocation(line: 313, column: 24, scope: !1081, inlinedAt: !1804)
!1816 = !DILocation(line: 311, column: 5, scope: !1078, inlinedAt: !1804)
!1817 = !DILocation(line: 0, scope: !1063, inlinedAt: !1804)
!1818 = !DILocation(line: 313, column: 33, scope: !1081, inlinedAt: !1804)
!1819 = !DILocation(line: 313, column: 23, scope: !1081, inlinedAt: !1804)
!1820 = !DILocation(line: 313, column: 9, scope: !1081, inlinedAt: !1804)
!1821 = !DILocation(line: 315, column: 1, scope: !1063, inlinedAt: !1804, atomGroup: 10, atomRank: 1)
!1822 = !DILocation(line: 518, column: 9, scope: !1576)
!1823 = !DILocation(line: 519, column: 9, scope: !1576)
!1824 = !DILocation(line: 521, column: 13, scope: !1644)
!1825 = !DILocation(line: 521, column: 28, scope: !1644, atomGroup: 61, atomRank: 1)
!1826 = distinct !DIAssignID()
!1827 = !DILocation(line: 522, column: 22, scope: !1644, atomGroup: 62, atomRank: 1)
!1828 = distinct !DIAssignID()
!1829 = !DILocation(line: 523, column: 16, scope: !1830)
!1830 = distinct !DILexicalBlock(scope: !1644, file: !112, line: 523, column: 16)
!1831 = !DILocation(line: 523, column: 32, scope: !1830, atomGroup: 63, atomRank: 2)
!1832 = !DILocation(line: 524, column: 50, scope: !1644)
!1833 = !DILocation(line: 523, column: 32, scope: !1830, atomGroup: 63, atomRank: 1)
!1834 = !DILocation(line: 523, column: 56, scope: !1830)
!1835 = !DILocation(line: 523, column: 46, scope: !1830, atomGroup: 64, atomRank: 2)
!1836 = !DILocation(line: 523, column: 44, scope: !1830, atomGroup: 64, atomRank: 1)
!1837 = distinct !DIAssignID()
!1838 = !DILocation(line: 523, column: 36, scope: !1830)
!1839 = !DILocation(line: 524, column: 21, scope: !1644, atomGroup: 65, atomRank: 1)
!1840 = distinct !DIAssignID()
!1841 = !DILocation(line: 524, column: 31, scope: !1644, atomGroup: 66, atomRank: 1)
!1842 = distinct !DIAssignID()
!1843 = !DILocation(line: 524, column: 41, scope: !1644, atomGroup: 67, atomRank: 1)
!1844 = distinct !DIAssignID()
!1845 = !DILocation(line: 524, column: 59, scope: !1644)
!1846 = !DILocation(line: 524, column: 50, scope: !1644, atomGroup: 68, atomRank: 2)
!1847 = !DILocation(line: 524, column: 49, scope: !1644, atomGroup: 68, atomRank: 1)
!1848 = distinct !DIAssignID()
!1849 = !DILocation(line: 525, column: 31, scope: !1644)
!1850 = !DILocation(line: 525, column: 31, scope: !1644, atomGroup: 69, atomRank: 2)
!1851 = !DILocation(line: 525, column: 21, scope: !1644, atomGroup: 69, atomRank: 1)
!1852 = distinct !DIAssignID()
!1853 = !DILocation(line: 526, column: 24, scope: !1680, atomGroup: 70, atomRank: 1)
!1854 = !DILocation(line: 0, scope: !1455, inlinedAt: !1855)
!1855 = distinct !DILocation(line: 527, column: 31, scope: !1679)
!1856 = !DILocation(line: 364, column: 67, scope: !1455, inlinedAt: !1855)
!1857 = !DILocation(line: 364, column: 72, scope: !1455, inlinedAt: !1855)
!1858 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 3, atomRank: 1)
!1859 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 127, atomRank: 1)
!1860 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 130, atomRank: 1)
!1861 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 133, atomRank: 1)
!1862 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 136, atomRank: 1)
!1863 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 139, atomRank: 1)
!1864 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 142, atomRank: 1)
!1865 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 145, atomRank: 1)
!1866 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 148, atomRank: 1)
!1867 = !DILocation(line: 364, column: 5, scope: !1455, inlinedAt: !1855, atomGroup: 151, atomRank: 1)
!1868 = !DILocation(line: 527, column: 61, scope: !1679)
!1869 = !DILocation(line: 527, column: 51, scope: !1679, atomGroup: 71, atomRank: 2)
!1870 = !DILocation(line: 0, scope: !1679)
!1871 = !DILocation(line: 528, column: 25, scope: !1679, atomGroup: 73, atomRank: 1)
!1872 = !DILocation(line: 528, column: 24, scope: !1679, atomGroup: 72, atomRank: 1)
!1873 = distinct !DIAssignID()
!1874 = !DILocation(line: 528, column: 65, scope: !1679, atomGroup: 74, atomRank: 2)
!1875 = !DILocation(line: 528, column: 55, scope: !1679, atomGroup: 74, atomRank: 1)
!1876 = distinct !DIAssignID()
!1877 = !DILocation(line: 528, column: 86, scope: !1679)
!1878 = !DILocation(line: 528, column: 77, scope: !1679, atomGroup: 75, atomRank: 2)
!1879 = !DILocation(line: 528, column: 76, scope: !1679, atomGroup: 75, atomRank: 1)
!1880 = distinct !DIAssignID()
!1881 = !DILocation(line: 529, column: 30, scope: !1684, atomGroup: 157, atomRank: 1)
!1882 = !DILocation(line: 529, column: 17, scope: !1679, atomGroup: 158, atomRank: 1)
!1883 = !DILocation(line: 530, column: 108, scope: !1683)
!1884 = !DILocation(line: 530, column: 54, scope: !1683, atomGroup: 79, atomRank: 2)
!1885 = !DILocation(line: 0, scope: !1683)
!1886 = !DILocation(line: 531, column: 41, scope: !1683, atomGroup: 80, atomRank: 2)
!1887 = !DILocation(line: 531, column: 21, scope: !1683)
!1888 = !DILocation(line: 531, column: 35, scope: !1683, atomGroup: 80, atomRank: 1)
!1889 = !DILocation(line: 531, column: 62, scope: !1683)
!1890 = !DILocation(line: 531, column: 67, scope: !1683, atomGroup: 81, atomRank: 2)
!1891 = !DILocation(line: 531, column: 47, scope: !1683)
!1892 = !DILocation(line: 531, column: 56, scope: !1683, atomGroup: 81, atomRank: 1)
!1893 = !DILocation(line: 531, column: 90, scope: !1683)
!1894 = !DILocation(line: 531, column: 90, scope: !1683, atomGroup: 82, atomRank: 3)
!1895 = !DILocation(line: 531, column: 85, scope: !1683, atomGroup: 82, atomRank: 2)
!1896 = !DILocation(line: 531, column: 72, scope: !1683)
!1897 = !DILocation(line: 531, column: 84, scope: !1683, atomGroup: 82, atomRank: 1)
!1898 = !DILocation(line: 529, column: 40, scope: !1684, atomGroup: 83, atomRank: 2)
!1899 = !DILocation(line: 529, column: 33, scope: !1684)
!1900 = !DILocation(line: 529, column: 30, scope: !1684, atomGroup: 77, atomRank: 1)
!1901 = !DILocation(line: 529, column: 17, scope: !1679, atomGroup: 78, atomRank: 1)
!1902 = distinct !{!1902, !1903, !1904}
!1903 = !DILocation(line: 529, column: 17, scope: !1679)
!1904 = !DILocation(line: 532, column: 17, scope: !1679)
!1905 = !DILocation(line: 534, column: 24, scope: !1906, atomGroup: 86, atomRank: 1)
!1906 = distinct !DILexicalBlock(scope: !1907, file: !112, line: 533, column: 34)
!1907 = distinct !DILexicalBlock(scope: !1680, file: !112, line: 533, column: 22)
!1908 = distinct !DIAssignID()
!1909 = !DILocation(line: 534, column: 43, scope: !1906)
!1910 = !DILocation(line: 534, column: 43, scope: !1906, atomGroup: 87, atomRank: 2)
!1911 = !DILocation(line: 534, column: 33, scope: !1906, atomGroup: 87, atomRank: 1)
!1912 = distinct !DIAssignID()
!1913 = !DILocation(line: 535, column: 63, scope: !1906)
!1914 = !DILocation(line: 535, column: 54, scope: !1906)
!1915 = !DILocalVariable(name: "out", arg: 1, scope: !1916, file: !1917, line: 3, type: !287)
!1916 = distinct !DISubprogram(name: "mission100_line", scope: !1917, file: !1917, line: 3, type: !1918, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1920, keyInstructions: true)
!1917 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!1918 = !DISubroutineType(types: !1919)
!1919 = !{null, !287, !34, !701, !34}
!1920 = !{!1915, !1921, !1922, !1923, !1924, !1925}
!1921 = !DILocalVariable(name: "capacity", arg: 2, scope: !1916, file: !1917, line: 3, type: !34)
!1922 = !DILocalVariable(name: "table", arg: 3, scope: !1916, file: !1917, line: 3, type: !701)
!1923 = !DILocalVariable(name: "line", arg: 4, scope: !1916, file: !1917, line: 3, type: !34)
!1924 = !DILocalVariable(name: "entries", scope: !1916, file: !1917, line: 4, type: !103)
!1925 = !DILocalVariable(name: "source", scope: !1916, file: !1917, line: 6, type: !104)
!1926 = !DILocation(line: 0, scope: !1916, inlinedAt: !1927)
!1927 = distinct !DILocation(line: 535, column: 17, scope: !1906)
!1928 = !DILocation(line: 5, column: 9, scope: !1929, inlinedAt: !1927, atomGroup: 2, atomRank: 2)
!1929 = distinct !DILexicalBlock(scope: !1916, file: !1917, line: 5, column: 8)
!1930 = !DILocation(line: 5, column: 14, scope: !1929, inlinedAt: !1927, atomGroup: 2, atomRank: 1)
!1931 = !DILocation(line: 5, column: 39, scope: !1929, inlinedAt: !1927)
!1932 = !DILocation(line: 5, column: 44, scope: !1929, inlinedAt: !1927)
!1933 = !DILocation(line: 5, column: 54, scope: !1929, inlinedAt: !1927)
!1934 = !DILocation(line: 5, column: 42, scope: !1929, inlinedAt: !1927, atomGroup: 4, atomRank: 2)
!1935 = !DILocation(line: 5, column: 22, scope: !1929, inlinedAt: !1927, atomGroup: 4, atomRank: 1)
!1936 = !DILocation(line: 6, column: 56, scope: !1916, inlinedAt: !1927)
!1937 = !DILocation(line: 6, column: 89, scope: !1916, inlinedAt: !1927)
!1938 = !DILocation(line: 6, column: 52, scope: !1916, inlinedAt: !1927)
!1939 = !DILocation(line: 6, column: 52, scope: !1916, inlinedAt: !1927, atomGroup: 6, atomRank: 2)
!1940 = !DILocation(line: 7, column: 8, scope: !1941, inlinedAt: !1927)
!1941 = distinct !DILexicalBlock(scope: !1916, file: !1917, line: 7, column: 8)
!1942 = !DILocation(line: 7, column: 15, scope: !1941, inlinedAt: !1927, atomGroup: 7, atomRank: 2)
!1943 = !DILocation(line: 7, column: 15, scope: !1941, inlinedAt: !1927, atomGroup: 7, atomRank: 1)
!1944 = !DILocation(line: 7, column: 24, scope: !1941, inlinedAt: !1927)
!1945 = !DILocation(line: 537, column: 13, scope: !1644)
!1946 = !DILocation(line: 538, column: 9, scope: !1576)
!1947 = !DILocation(line: 539, column: 9, scope: !1576)
!1948 = !DILocation(line: 540, column: 9, scope: !1576)
!1949 = !DILocation(line: 541, column: 9, scope: !1576)
!1950 = !DILocation(line: 542, column: 9, scope: !1576)
!1951 = !DILocation(line: 543, column: 13, scope: !1952)
!1952 = distinct !DILexicalBlock(scope: !1576, file: !112, line: 543, column: 13)
!1953 = !DILocation(line: 543, column: 13, scope: !1952, atomGroup: 88, atomRank: 2)
!1954 = !DILocation(line: 543, column: 13, scope: !1952, atomGroup: 88, atomRank: 1)
!1955 = !DILocation(line: 544, column: 19, scope: !1956)
!1956 = distinct !DILexicalBlock(scope: !1957, file: !112, line: 544, column: 17)
!1957 = distinct !DILexicalBlock(scope: !1952, file: !112, line: 543, column: 35)
!1958 = !DILocation(line: 544, column: 28, scope: !1956)
!1959 = !DILocation(line: 544, column: 34, scope: !1956)
!1960 = !DILocation(line: 544, column: 34, scope: !1956, atomGroup: 89, atomRank: 2)
!1961 = !DILocation(line: 544, column: 39, scope: !1956, atomGroup: 89, atomRank: 1)
!1962 = !DILocation(line: 544, column: 61, scope: !1956)
!1963 = !DILocation(line: 544, column: 67, scope: !1956)
!1964 = !DILocation(line: 544, column: 67, scope: !1956, atomGroup: 90, atomRank: 2)
!1965 = !DILocation(line: 544, column: 39, scope: !1956, atomGroup: 90, atomRank: 1)
!1966 = !DILocation(line: 545, column: 32, scope: !1967, atomGroup: 91, atomRank: 2)
!1967 = distinct !DILexicalBlock(scope: !1956, file: !112, line: 544, column: 73)
!1968 = !DILocation(line: 545, column: 32, scope: !1967, atomGroup: 91, atomRank: 1)
!1969 = !DILocation(line: 546, column: 13, scope: !1967)
!1970 = !DILocation(line: 548, column: 13, scope: !1971)
!1971 = distinct !DILexicalBlock(scope: !1576, file: !112, line: 548, column: 13)
!1972 = !DILocation(line: 548, column: 13, scope: !1971, atomGroup: 92, atomRank: 2)
!1973 = !DILocation(line: 548, column: 13, scope: !1971, atomGroup: 92, atomRank: 1)
!1974 = !DILocation(line: 549, column: 13, scope: !1975)
!1975 = distinct !DILexicalBlock(scope: !1971, file: !112, line: 548, column: 38)
!1976 = !DILocation(line: 550, column: 13, scope: !1975)
!1977 = !DILocation(line: 551, column: 13, scope: !1975, atomGroup: 93, atomRank: 1)
!1978 = !DILocation(line: 553, column: 13, scope: !1979)
!1979 = distinct !DILexicalBlock(scope: !1576, file: !112, line: 553, column: 13)
!1980 = !DILocation(line: 553, column: 13, scope: !1979, atomGroup: 94, atomRank: 2)
!1981 = !DILocation(line: 553, column: 13, scope: !1979, atomGroup: 94, atomRank: 1)
!1982 = !DILocation(line: 556, column: 13, scope: !1983)
!1983 = distinct !DILexicalBlock(scope: !1576, file: !112, line: 556, column: 13)
!1984 = !DILocation(line: 556, column: 22, scope: !1983)
!1985 = !DILocation(line: 556, column: 28, scope: !1983)
!1986 = !DILocation(line: 556, column: 28, scope: !1983, atomGroup: 96, atomRank: 2)
!1987 = !DILocation(line: 556, column: 28, scope: !1983, atomGroup: 96, atomRank: 1)
!1988 = !DILocation(line: 557, column: 26, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1990, file: !112, line: 557, column: 17)
!1990 = distinct !DILexicalBlock(scope: !1983, file: !112, line: 556, column: 33)
!1991 = !DILocation(line: 557, column: 32, scope: !1989, atomGroup: 97, atomRank: 2)
!1992 = !DILocation(line: 557, column: 32, scope: !1989, atomGroup: 97, atomRank: 1)
!1993 = !DILocation(line: 558, column: 17, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1989, file: !112, line: 557, column: 38)
!1995 = !DILocation(line: 559, column: 13, scope: !1994)
!1996 = !DILocation(line: 560, column: 29, scope: !1997)
!1997 = distinct !DILexicalBlock(scope: !1983, file: !112, line: 560, column: 20)
!1998 = !DILocation(line: 560, column: 38, scope: !1997, atomGroup: 98, atomRank: 2)
!1999 = !DILocation(line: 560, column: 38, scope: !1997, atomGroup: 98, atomRank: 1)
!2000 = !DILocation(line: 561, column: 13, scope: !2001)
!2001 = distinct !DILexicalBlock(scope: !1997, file: !112, line: 560, column: 44)
!2002 = !DILocation(line: 562, column: 9, scope: !2001)
!2003 = !DILocation(line: 564, column: 5, scope: !1564)
!2004 = !DILocation(line: 565, column: 5, scope: !1564)
!2005 = !DILocation(line: 152, column: 5, scope: !734, inlinedAt: !2006)
!2006 = distinct !DILocation(line: 566, column: 5, scope: !1564)
!2007 = !DILocation(line: 0, scope: !734, inlinedAt: !2006)
!2008 = !DILocation(line: 154, column: 24, scope: !740, inlinedAt: !2006)
!2009 = !DILocation(line: 154, column: 33, scope: !740, inlinedAt: !2006)
!2010 = !DILocation(line: 154, column: 23, scope: !740, inlinedAt: !2006)
!2011 = !DILocation(line: 154, column: 9, scope: !740, inlinedAt: !2006)
!2012 = !DILocation(line: 156, column: 9, scope: !746, inlinedAt: !2006)
!2013 = !DILocation(line: 156, column: 18, scope: !746, inlinedAt: !2006)
!2014 = !DILocation(line: 156, column: 22, scope: !746, inlinedAt: !2006, atomGroup: 6, atomRank: 2)
!2015 = !DILocation(line: 156, column: 22, scope: !746, inlinedAt: !2006, atomGroup: 6, atomRank: 1)
!2016 = !DILocation(line: 157, column: 19, scope: !751, inlinedAt: !2006)
!2017 = !DILocation(line: 157, column: 9, scope: !751, inlinedAt: !2006)
!2018 = !DILocation(line: 158, column: 9, scope: !751, inlinedAt: !2006)
!2019 = !DILocation(line: 158, column: 18, scope: !751, inlinedAt: !2006)
!2020 = !DILocation(line: 158, column: 22, scope: !751, inlinedAt: !2006, atomGroup: 7, atomRank: 1)
!2021 = !DILocation(line: 160, column: 9, scope: !757, inlinedAt: !2006)
!2022 = !DILocation(line: 159, column: 5, scope: !751, inlinedAt: !2006)
!2023 = !DILocation(line: 160, column: 17, scope: !757, inlinedAt: !2006, atomGroup: 8, atomRank: 2)
!2024 = !DILocation(line: 160, column: 17, scope: !757, inlinedAt: !2006, atomGroup: 8, atomRank: 1)
!2025 = !DILocation(line: 161, column: 19, scope: !762, inlinedAt: !2006)
!2026 = !DILocation(line: 161, column: 9, scope: !762, inlinedAt: !2006)
!2027 = !DILocation(line: 162, column: 17, scope: !762, inlinedAt: !2006, atomGroup: 9, atomRank: 1)
!2028 = !DILocation(line: 163, column: 5, scope: !762, inlinedAt: !2006)
!2029 = !DILocation(line: 567, column: 5, scope: !1564)
!2030 = !DILocation(line: 568, column: 12, scope: !1564, atomGroup: 100, atomRank: 2)
!2031 = !DILocation(line: 569, column: 1, scope: !1564)
!2032 = !DILocation(line: 568, column: 5, scope: !1564, atomGroup: 100, atomRank: 1)
!2033 = !DISubprogram(name: "Port_DragonHub", scope: !6, file: !6, line: 48, type: !2034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2034 = !DISubroutineType(types: !2035)
!2035 = !{null, !34}
!2036 = !DISubprogram(name: "Port_DragonHasSave", scope: !6, file: !6, line: 49, type: !1456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2037 = !DISubprogram(name: "ColorFade_StartIn", scope: !28, file: !28, line: 139, type: !1556, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2038 = !DISubprogram(name: "Gfx_BeginFrame", scope: !28, file: !28, line: 133, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2039 = !DISubprogram(name: "Pad_Update", scope: !2040, file: !2040, line: 145, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2040 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!2041 = !DISubprogram(name: "Snd_Update", scope: !28, file: !28, line: 131, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2042 = !DISubprogram(name: "ColorFade_Update", scope: !28, file: !28, line: 141, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2043 = !DISubprogram(name: "Port_SimDragonPublish", scope: !6, file: !6, line: 53, type: !2044, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2044 = !DISubroutineType(types: !2045)
!2045 = !{null, !2046}
!2046 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2047, size: 64)
!2047 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1577)
!2048 = !DISubprogram(name: "Gfx_EndFrame", scope: !28, file: !28, line: 134, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2049 = !DISubprogram(name: "Dma_Flush", scope: !28, file: !28, line: 135, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2050 = !DISubprogram(name: "File_Stub264D90", scope: !28, file: !28, line: 137, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2051 = !DISubprogram(name: "Port_DragonLastRow", scope: !112, file: !112, line: 507, type: !1456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2052 = !DISubprogram(name: "Port_DragonMode", scope: !6, file: !6, line: 50, type: !2034, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2053 = !DISubprogram(name: "Port_Mission100Publish", scope: !1646, file: !1646, line: 12, type: !2054, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2054 = !DISubroutineType(types: !2055)
!2055 = !{null, !2056}
!2056 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2057, size: 64)
!2057 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1645)
!2058 = !DISubprogram(name: "ColorFade_Draw", scope: !28, file: !28, line: 142, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2059 = !DISubprogram(name: "ColorFade_IsInDone", scope: !28, file: !28, line: 143, type: !2060, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2060 = !DISubroutineType(types: !2061)
!2061 = !{!33}
!2062 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !28, file: !28, line: 145, type: !2060, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2063 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !28, file: !28, line: 129, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2064 = !DISubprogram(name: "Voice_FadeOutStep", scope: !28, file: !28, line: 128, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2065 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !28, file: !28, line: 144, type: !2060, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2066 = !DISubprogram(name: "Dma_ResetBuffers", scope: !28, file: !28, line: 136, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2067 = !DISubprogram(name: "PortA11y_Utf8", scope: !1917, file: !1917, line: 2, type: !2068, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2068 = !DISubroutineType(types: !2069)
!2069 = !{!34, !287, !34, !104}
