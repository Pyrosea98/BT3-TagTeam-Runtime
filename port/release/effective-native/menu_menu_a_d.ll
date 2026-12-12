; ModuleID = '/src/src/menu/menu_a_d.c'
source_filename = "/src/src/menu/menu_a_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.SaveSlot = type { i32, [3 x i32] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.ModeMenuDescr = type { i32, i32, [6 x i32] }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }

@gModeMenu = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gMenuArc2 = external local_unnamed_addr global i32, align 4
@gProgress = external local_unnamed_addr global i32, align 4
@gSaveData = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_%02d\00", align 1, !dbg !36
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_%02d_eye\00", align 1, !dbg !43
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_%02d_mouth\00", align 1, !dbg !48
@.str.3 = private unnamed_addr constant [13 x i8] c"mc_image_l_1\00", align 1, !dbg !53
@.str.4 = private unnamed_addr constant [15 x i8] c"mc_battle_mask\00", align 1, !dbg !58
@.str.5 = private unnamed_addr constant [17 x i8] c"mc_battle_text_1\00", align 1, !dbg !63
@.str.6 = private unnamed_addr constant [9 x i8] c"mc_clear\00", align 1, !dbg !68
@.str.7 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_left\00", align 1, !dbg !73
@.str.8 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_left\00", align 1, !dbg !75
@.str.9 = private unnamed_addr constant [18 x i8] c"mc_yajirusi_right\00", align 1, !dbg !80
@.str.10 = private unnamed_addr constant [23 x i8] c"mc_yajirusi_icon_right\00", align 1, !dbg !82
@.str.11 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !87
@.str.12 = private unnamed_addr constant [12 x i8] c"mc_icon_new\00", align 1, !dbg !89
@.str.13 = private unnamed_addr constant [11 x i8] c"mc_image_s\00", align 1, !dbg !94
@.str.14 = private unnamed_addr constant [19 x i8] c"mc_episode_text_%d\00", align 1, !dbg !99
@.str.15 = private unnamed_addr constant [16 x i8] c"mc_episode_next\00", align 1, !dbg !104
@.str.16 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !109
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.17 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !111
@.str.18 = private unnamed_addr constant [16 x i8] c"fl_battle_right\00", align 1, !dbg !113
@.str.19 = private unnamed_addr constant [15 x i8] c"fl_battle_left\00", align 1, !dbg !115
@.str.20 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !117
@.str.21 = private unnamed_addr constant [17 x i8] c"fl_battle_cansel\00", align 1, !dbg !120
@.str.22 = private unnamed_addr constant [13 x i8] c"fl_battle_ok\00", align 1, !dbg !122
@switch.table.ModeMenu_Init = private unnamed_addr constant [8 x i32] [i32 124, i32 136, i32 148, i32 164, i32 172, i32 184, i32 196, i32 208], align 4
@switch.table.ModeMenu_Init.23 = private unnamed_addr constant [8 x i32] [i32 128, i32 140, i32 152, i32 160, i32 176, i32 188, i32 200, i32 212], align 4
@switch.table.ModeMenu_Init.24 = private unnamed_addr constant [8 x i32] [i32 3, i32 4, i32 7, i32 5, i32 16, i32 5, i32 4, i32 4], align 16
@switch.table.ModeMenu_Init.25 = private unnamed_addr constant [8 x i32] [i32 34103, i32 33827, i32 33716, i32 33755, i32 33924, i32 33856, i32 33794, i32 33894], align 4
@switch.table.ModeMenu_Init.26 = private unnamed_addr constant [8 x i32] [i32 19, i32 12, i32 18, i32 21, i32 19, i32 20, i32 16, i32 14], align 4
@switch.table.ModeMenu_Init.27 = private unnamed_addr constant [8 x i32] [i32 974, i32 977, i32 981, i32 988, i32 993, i32 1009, i32 1014, i32 1018], align 4
@switch.table.ModeMenu_Run = private unnamed_addr constant [4 x i32] [i32 21, i32 22, i32 23, i32 20], align 4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable
define dso_local noundef i32 @ModeMenu_GetLine(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !206 {
    #dbg_value(i32 %0, !210, !DIExpression(), !218)
    #dbg_value(i32 %1, !211, !DIExpression(), !218)
    #dbg_value(i32 0, !216, !DIExpression(), !218)
    #dbg_value(i32 0, !217, !DIExpression(), !218)
  %3 = icmp sgt i32 %0, 0, !dbg !219
  br i1 %3, label %4, label %48, !dbg !221

4:                                                ; preds = %2
  %5 = zext nneg i32 %0 to i64, !dbg !222
  %6 = and i64 %5, 3, !dbg !223
  %7 = icmp ult i32 %0, 4, !dbg !223
  br i1 %7, label %34, label %8, !dbg !223

8:                                                ; preds = %4
  %9 = and i64 %5, 2147483644, !dbg !223
  br label %10, !dbg !223

10:                                               ; preds = %10, %8
  %11 = phi i64 [ 0, %8 ], [ %29, %10 ]
  %12 = phi i32 [ 0, %8 ], [ %28, %10 ]
  %13 = phi i64 [ 0, %8 ], [ %30, %10 ]
    #dbg_value(i64 %11, !217, !DIExpression(), !218)
    #dbg_value(i32 %12, !216, !DIExpression(), !218)
  %14 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %11, !dbg !224
  %15 = load i32, ptr %14, align 16, !dbg !224
  %16 = add nsw i32 %15, %12, !dbg !226
    #dbg_value(i32 %16, !216, !DIExpression(), !218)
    #dbg_value(i64 %11, !217, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !218)
  %17 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %11, !dbg !224
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !224
  %19 = load i32, ptr %18, align 4, !dbg !224
  %20 = add nsw i32 %19, %16, !dbg !227
    #dbg_value(i32 %20, !216, !DIExpression(), !218)
    #dbg_value(i64 %11, !217, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !218)
  %21 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %11, !dbg !224
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 8, !dbg !224
  %23 = load i32, ptr %22, align 8, !dbg !224
  %24 = add nsw i32 %23, %20, !dbg !228
    #dbg_value(i32 %24, !216, !DIExpression(), !218)
    #dbg_value(i64 %11, !217, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !218)
  %25 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %11, !dbg !224
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 12, !dbg !224
  %27 = load i32, ptr %26, align 4, !dbg !224
  %28 = add nsw i32 %27, %24, !dbg !229
    #dbg_value(i32 %28, !216, !DIExpression(), !218)
  %29 = add nuw nsw i64 %11, 4, !dbg !230
    #dbg_value(i64 %29, !217, !DIExpression(), !218)
  %30 = add i64 %13, 4, !dbg !231
  %31 = icmp eq i64 %30, %9, !dbg !231
  br i1 %31, label %32, label %10, !dbg !231, !llvm.loop !232

32:                                               ; preds = %10
  %33 = icmp eq i64 %6, 0, !dbg !223
  br i1 %33, label %48, label %34, !dbg !223

34:                                               ; preds = %32, %4
  %35 = phi i64 [ 0, %4 ], [ %29, %32 ]
  %36 = phi i32 [ 0, %4 ], [ %28, %32 ]
  %37 = icmp ne i64 %6, 0, !dbg !234
  tail call void @llvm.assume(i1 %37), !dbg !234
  br label %38, !dbg !234

38:                                               ; preds = %38, %34
  %39 = phi i64 [ %35, %34 ], [ %45, %38 ]
  %40 = phi i32 [ %36, %34 ], [ %44, %38 ]
  %41 = phi i64 [ 0, %34 ], [ %46, %38 ]
    #dbg_value(i64 %39, !217, !DIExpression(), !218)
    #dbg_value(i32 %40, !216, !DIExpression(), !218)
  %42 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %39, !dbg !224
  %43 = load i32, ptr %42, align 4, !dbg !224
  %44 = add nsw i32 %43, %40, !dbg !235
    #dbg_value(i32 %44, !216, !DIExpression(), !218)
  %45 = add nuw nsw i64 %39, 1, !dbg !236
    #dbg_value(i64 %45, !217, !DIExpression(), !218)
  %46 = add i64 %41, 1, !dbg !237
  %47 = icmp eq i64 %46, %6, !dbg !237
  br i1 %47, label %48, label %38, !dbg !237, !llvm.loop !238

48:                                               ; preds = %32, %38, %2
  %49 = phi i32 [ 0, %2 ], [ %28, %32 ], [ %44, %38 ], !dbg !218
  %50 = add nsw i32 %49, %1, !dbg !240
    #dbg_value(i32 %50, !216, !DIExpression(), !218)
  %51 = add i32 %50, -20, !dbg !241
  %52 = icmp ult i32 %51, 4, !dbg !241
  br i1 %52, label %53, label %57, !dbg !241

53:                                               ; preds = %48
  %54 = zext nneg i32 %51 to i64, !dbg !241
  %55 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Run, i64 %54, !dbg !241
  %56 = load i32, ptr %55, align 4, !dbg !241
  br label %57, !dbg !241

57:                                               ; preds = %53, %48
  %58 = phi i32 [ %50, %48 ], [ %56, %53 ], !dbg !218
    #dbg_value(i32 %58, !216, !DIExpression(), !218)
  ret i32 %58, !dbg !242
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_UpdateImage() local_unnamed_addr #2 !dbg !243 {
  %1 = alloca ptr addrspace(271), align 4, !DIAssignID !248
    #dbg_assign(i1 poison, !247, !DIExpression(), !248, ptr %1, !DIExpression(), !249)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !250
  %2 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !251
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 396, !dbg !252
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !253
  switch i32 %4, label %71 [
    i32 5, label %5
    i32 6, label %6
    i32 1, label %17
    i32 2, label %33
    i32 3, label %39
    i32 4, label %62
  ], !dbg !254

5:                                                ; preds = %0
  store i32 6, ptr addrspace(271) %3, align 4, !dbg !255
  br label %71, !dbg !257

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 244, !dbg !258
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !258
  %9 = and i32 %8, 64, !dbg !260
  %10 = icmp eq i32 %9, 0, !dbg !261
  br i1 %10, label %14, label %11, !dbg !262

11:                                               ; preds = %6
  %12 = and i32 %8, -65, !dbg !263
  store i32 %12, ptr addrspace(271) %7, align 4, !dbg !265
  %13 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !266
  br label %14, !dbg !267

14:                                               ; preds = %11, %6
  %15 = phi ptr addrspace(271) [ %13, %11 ], [ %2, %6 ], !dbg !266
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 396, !dbg !268
  store i32 1, ptr addrspace(271) %16, align 4, !dbg !269
  br label %71, !dbg !270

17:                                               ; preds = %0
  tail call void @File_CancelRequests() #7, !dbg !271
  %18 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !272
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 272, !dbg !273
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !273
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 296, !dbg !274
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 248, !dbg !275
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !276
  %24 = getelementptr inbounds i32, ptr addrspace(271) %21, i32 %23, !dbg !277
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !277
  %26 = add nsw i32 %25, %20, !dbg !278
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16, !dbg !279
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !279
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !280
  %30 = tail call ptr @File_Request(i32 noundef %26, ptr noundef %29, i32 noundef 114688) #7, !dbg !281
  %31 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !282
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 396, !dbg !283
  store i32 2, ptr addrspace(271) %32, align 4, !dbg !284
  br label %71, !dbg !285

33:                                               ; preds = %0
  %34 = tail call i32 @File_UpdateRequests() #7, !dbg !286
  %35 = icmp eq i32 %34, 0, !dbg !288
  br i1 %35, label %71, label %36, !dbg !289

36:                                               ; preds = %33
  %37 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !290
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 396, !dbg !292
  store i32 3, ptr addrspace(271) %38, align 4, !dbg !293
  br label %71, !dbg !294

39:                                               ; preds = %0
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !295
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !295
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !296
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !297
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !297
  %45 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !298
  %46 = tail call ptr @Sprite_Unpack(ptr noundef %42, ptr noundef %45, ptr noundef null) #7, !dbg !299
  %47 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !300
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 20, !dbg !301
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !302
  store ptr addrspace(271) %49, ptr %1, align 4, !dbg !303, !DIAssignID !304
    #dbg_assign(ptr addrspace(271) %49, !247, !DIExpression(), !304, ptr %1, !DIExpression(), !249)
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !305
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %50, ptr noundef %50) #7, !dbg !306
  %51 = load ptr addrspace(271), ptr %1, align 4, !dbg !307
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 16, !dbg !308
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !308
  %54 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !309
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 116, !dbg !309
  store ptr addrspace(271) %53, ptr addrspace(271) %55, align 4, !dbg !310
  %56 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !311
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 244, !dbg !312
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !313
  %59 = or i32 %58, 128, !dbg !314
  store i32 %59, ptr addrspace(271) %57, align 4, !dbg !315
  %60 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !316
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 396, !dbg !317
  store i32 4, ptr addrspace(271) %61, align 4, !dbg !318
  br label %71, !dbg !319

62:                                               ; preds = %0
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 244, !dbg !320
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !320
  %65 = and i32 %64, 64, !dbg !322
  %66 = icmp eq i32 %65, 0, !dbg !323
  br i1 %66, label %71, label %67, !dbg !324

67:                                               ; preds = %62
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 116, !dbg !325
  store ptr addrspace(271) null, ptr addrspace(271) %68, align 4, !dbg !327
  %69 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !328
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 396, !dbg !329
  store i32 6, ptr addrspace(271) %70, align 4, !dbg !330
  br label %71, !dbg !331

71:                                               ; preds = %62, %67, %33, %36, %0, %39, %17, %14, %5
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !332
  ret void, !dbg !333
}

; Function Attrs: noimplicitfloat
declare !dbg !334 dso_local void @File_CancelRequests() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !335 dso_local ptr @File_Request(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !339 dso_local i32 @File_UpdateRequests() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !342 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !346 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @ModeMenu_ChangeImage() local_unnamed_addr #4 !dbg !349 {
  %1 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !350
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 244, !dbg !352
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !352
  %4 = and i32 %3, 128, !dbg !353
  %5 = icmp eq i32 %4, 0, !dbg !354
  br i1 %5, label %8, label %6, !dbg !355

6:                                                ; preds = %0
  %7 = and i32 %3, -129, !dbg !356
  store i32 %7, ptr addrspace(271) %2, align 4, !dbg !358
  br label %10, !dbg !359

8:                                                ; preds = %0
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 396, !dbg !360
  store i32 5, ptr addrspace(271) %9, align 4, !dbg !362
  br label %10

10:                                               ; preds = %8, %6
  %11 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !363
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 244, !dbg !364
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !365
  %14 = or i32 %13, 64, !dbg !366
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !367
  ret void, !dbg !368
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_Init(i32 noundef %0) local_unnamed_addr #2 !dbg !369 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !387
    #dbg_assign(i1 poison, !374, !DIExpression(), !387, ptr %2, !DIExpression(), !388)
    #dbg_value(i32 %0, !373, !DIExpression(), !388)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !389
    #dbg_assign(ptr addrspace(271) null, !374, !DIExpression(), !390, ptr %2, !DIExpression(), !388)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 828, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !391
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !392
  store ptr addrspace(271) %4, ptr @gModeMenu, align 4, !dbg !393
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 828) #7, !dbg !394
  %6 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !395
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !396
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !396
  %9 = and i32 %8, -4, !dbg !397
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !398
  %11 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !399
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !400
  %12 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !401
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !402
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !401
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #7, !dbg !403
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !404
  %17 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !405
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !406
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !407
  %19 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !408
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !409
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !409
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 52, !dbg !410
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !410
  %24 = add i32 %21, 16, !dbg !411
  %25 = add i32 %24, %23, !dbg !412
  %26 = tail call ptr @File_LoadSync(i32 noundef %25, ptr noundef null, i32 noundef 0) #7, !dbg !413
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !414
  %28 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !415
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8, !dbg !416
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !417
  %30 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !418
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 8, !dbg !419
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !419
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !418
  %34 = tail call ptr @Sprite_Unpack(ptr noundef %33, ptr noundef null, ptr noundef null) #7, !dbg !420
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !421
  %36 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !422
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 12, !dbg !423
  store ptr addrspace(271) %35, ptr addrspace(271) %37, align 4, !dbg !424
  %38 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !425
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !426
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !426
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !425
  tail call void @ModeBg_Init(ptr noundef %41) #7, !dbg !427
  %42 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !428
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !429
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !429
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 28, !dbg !430
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !430
  %47 = and i32 %46, -4, !dbg !431
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 %47, !dbg !432
  store ptr addrspace(271) %48, ptr %2, align 4, !dbg !433, !DIAssignID !434
    #dbg_assign(ptr addrspace(271) %48, !374, !DIExpression(), !434, ptr %2, !DIExpression(), !388)
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !435
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %49, ptr noundef %49) #7, !dbg !436
  %50 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !437
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 52, !dbg !438
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !439
  %53 = icmp ult i32 %52, 8, !dbg !440
  br i1 %53, label %54, label %80, !dbg !440

54:                                               ; preds = %1
  %55 = mul nuw nsw i32 %52, 12, !dbg !440
  %56 = zext nneg i32 %52 to i64, !dbg !440
  %57 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init, i64 %56, !dbg !440
  %58 = load i32, ptr %57, align 4, !dbg !440
  %59 = zext nneg i32 %52 to i64, !dbg !440
  %60 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.23, i64 %59, !dbg !440
  %61 = load i32, ptr %60, align 4, !dbg !440
  %62 = load ptr addrspace(271), ptr %2, align 4, !dbg !441
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !441
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !441
  %65 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !441
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 %55, !dbg !441
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 120, !dbg !441
  store ptr addrspace(271) %64, ptr addrspace(271) %67, align 4, !dbg !441
  %68 = load ptr addrspace(271), ptr %2, align 4, !dbg !441
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !441
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !441
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 64, !dbg !441
  %72 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !441
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 %58, !dbg !441
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !441
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !441
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !441
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !441
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 192, !dbg !441
  %78 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !441
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 %61, !dbg !441
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !441
  br label %80, !dbg !443

80:                                               ; preds = %1, %54
  %81 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !443
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 4, !dbg !444
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !444
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !445
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !445
  %86 = and i32 %85, -4, !dbg !446
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 %86, !dbg !447
  store ptr addrspace(271) %87, ptr %2, align 4, !dbg !448, !DIAssignID !449
    #dbg_assign(ptr addrspace(271) %87, !374, !DIExpression(), !449, ptr %2, !DIExpression(), !388)
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !450
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %88, ptr noundef %88) #7, !dbg !451
  %89 = load ptr addrspace(271), ptr %2, align 4, !dbg !452
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16, !dbg !453
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !453
  %92 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !454
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 112, !dbg !454
  store ptr addrspace(271) %91, ptr addrspace(271) %93, align 4, !dbg !455
  %94 = load ptr addrspace(271), ptr %2, align 4, !dbg !456
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !457
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !457
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 64, !dbg !458
  %98 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !459
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 108, !dbg !459
  store ptr addrspace(271) %97, ptr addrspace(271) %99, align 4, !dbg !460
  %100 = load ptr addrspace(271), ptr %2, align 4, !dbg !461
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 16, !dbg !462
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !462
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 128, !dbg !463
  %104 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !464
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 216, !dbg !464
  store ptr addrspace(271) %103, ptr addrspace(271) %105, align 4, !dbg !465
  %106 = load ptr addrspace(271), ptr %2, align 4, !dbg !466
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 16, !dbg !467
  %108 = load ptr addrspace(271), ptr addrspace(271) %107, align 4, !dbg !467
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 256, !dbg !468
  %110 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !469
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 232, !dbg !469
  store ptr addrspace(271) %109, ptr addrspace(271) %111, align 4, !dbg !470
  %112 = load ptr addrspace(271), ptr %2, align 4, !dbg !471
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 16, !dbg !472
  %114 = load ptr addrspace(271), ptr addrspace(271) %113, align 4, !dbg !472
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 320, !dbg !473
  %116 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !474
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 80, !dbg !475
  store ptr addrspace(271) %115, ptr addrspace(271) %117, align 4, !dbg !476
  %118 = load ptr addrspace(271), ptr %2, align 4, !dbg !477
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 16, !dbg !478
  %120 = load ptr addrspace(271), ptr addrspace(271) %119, align 4, !dbg !478
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 384, !dbg !479
  %122 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !480
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 104, !dbg !480
  store ptr addrspace(271) %121, ptr addrspace(271) %123, align 4, !dbg !481
  %124 = load ptr addrspace(271), ptr %2, align 4, !dbg !482
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 16, !dbg !483
  %126 = load ptr addrspace(271), ptr addrspace(271) %125, align 4, !dbg !483
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 448, !dbg !484
  %128 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !485
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 100, !dbg !485
  store ptr addrspace(271) %127, ptr addrspace(271) %129, align 4, !dbg !486
  %130 = load ptr addrspace(271), ptr %2, align 4, !dbg !487
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 16, !dbg !488
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 4, !dbg !488
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 512, !dbg !489
  %134 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !490
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 92, !dbg !490
  store ptr addrspace(271) %133, ptr addrspace(271) %135, align 4, !dbg !491
  %136 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !492
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 4, !dbg !493
  %138 = load ptr addrspace(271), ptr addrspace(271) %137, align 4, !dbg !493
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8, !dbg !494
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !494
  %141 = and i32 %140, -4, !dbg !495
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 %141, !dbg !496
  store ptr addrspace(271) %142, ptr %2, align 4, !dbg !497, !DIAssignID !498
    #dbg_assign(ptr addrspace(271) %142, !374, !DIExpression(), !498, ptr %2, !DIExpression(), !388)
  %143 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !499
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %143, ptr noundef %143) #7, !dbg !500
  %144 = load ptr addrspace(271), ptr %2, align 4, !dbg !501
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 16, !dbg !502
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !502
  %147 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !503
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 88, !dbg !503
  store ptr addrspace(271) %146, ptr addrspace(271) %148, align 4, !dbg !504
  %149 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !505
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 12, !dbg !506
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 4, !dbg !506
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 8, !dbg !507
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !507
  %154 = and i32 %153, -4, !dbg !508
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 %154, !dbg !509
  store ptr addrspace(271) %155, ptr %2, align 4, !dbg !510, !DIAssignID !511
    #dbg_assign(ptr addrspace(271) %155, !374, !DIExpression(), !511, ptr %2, !DIExpression(), !388)
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !512
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %156, ptr noundef %156) #7, !dbg !513
  %157 = load ptr addrspace(271), ptr %2, align 4, !dbg !514
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 16, !dbg !515
  %159 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !515
  %160 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !516
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 96, !dbg !516
  store ptr addrspace(271) %159, ptr addrspace(271) %161, align 4, !dbg !517
  %162 = load ptr addrspace(271), ptr %2, align 4, !dbg !518
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !519
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !519
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 64, !dbg !520
  %166 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !521
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 224, !dbg !521
  store ptr addrspace(271) %165, ptr addrspace(271) %167, align 4, !dbg !522
  %168 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !523
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 12, !dbg !524
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !524
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 12, !dbg !525
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !525
  %173 = and i32 %172, -4, !dbg !526
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 %173, !dbg !527
  store ptr addrspace(271) %174, ptr %2, align 4, !dbg !528, !DIAssignID !529
    #dbg_assign(ptr addrspace(271) %174, !374, !DIExpression(), !529, ptr %2, !DIExpression(), !388)
  %175 = addrspacecast ptr addrspace(271) %174 to ptr, !dbg !530
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %175, ptr noundef %175) #7, !dbg !531
  %176 = load ptr addrspace(271), ptr %2, align 4, !dbg !532
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 16, !dbg !533
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !533
  %179 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !534
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 228, !dbg !534
  store ptr addrspace(271) %178, ptr addrspace(271) %180, align 4, !dbg !535
  %181 = load ptr addrspace(271), ptr %2, align 4, !dbg !536
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 16, !dbg !537
  %183 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !537
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 64, !dbg !538
  %185 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !539
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 84, !dbg !539
  store ptr addrspace(271) %184, ptr addrspace(271) %186, align 4, !dbg !540
  %187 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !541
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %187, i32 4, !dbg !542
  %189 = load ptr addrspace(271), ptr addrspace(271) %188, align 4, !dbg !542
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 28, !dbg !543
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !543
  %192 = and i32 %191, -4, !dbg !544
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 %192, !dbg !545
  store ptr addrspace(271) %193, ptr %2, align 4, !dbg !546, !DIAssignID !547
    #dbg_assign(ptr addrspace(271) %193, !374, !DIExpression(), !547, ptr %2, !DIExpression(), !388)
  %194 = addrspacecast ptr addrspace(271) %193 to ptr, !dbg !548
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %194, ptr noundef %194) #7, !dbg !549
  %195 = load ptr addrspace(271), ptr %2, align 4, !dbg !550
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 16, !dbg !551
  %197 = load ptr addrspace(271), ptr addrspace(271) %196, align 4, !dbg !551
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 64, !dbg !552
  %199 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !553
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 220, !dbg !553
  store ptr addrspace(271) %198, ptr addrspace(271) %200, align 4, !dbg !554
  %201 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !555
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 36, !dbg !556
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !557
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 4, !dbg !558
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !558
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 12, !dbg !559
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !559
  %208 = and i32 %207, -4, !dbg !560
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 %208, !dbg !561
  %210 = addrspacecast ptr addrspace(271) %209 to ptr, !dbg !562
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 80, !dbg !563
  %212 = addrspacecast ptr addrspace(271) %211 to ptr, !dbg !564
  call void @Flash_Create(ptr noundef %203, ptr noundef %210, ptr noundef %212) #7, !dbg !565
  %213 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !566
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 36, !dbg !567
  %215 = addrspacecast ptr addrspace(271) %214 to ptr, !dbg !568
  call void @Flash_Play(ptr noundef %215, i32 noundef 1) #7, !dbg !569
  %216 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !570
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 12, !dbg !571
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !571
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !572
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !572
  %221 = and i32 %220, -4, !dbg !573
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 %221, !dbg !574
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 24, !dbg !575
  store ptr addrspace(271) %222, ptr addrspace(271) %223, align 4, !dbg !576
  %224 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !577
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 12, !dbg !578
  %226 = load ptr addrspace(271), ptr addrspace(271) %225, align 4, !dbg !578
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 20, !dbg !579
  %228 = load i32, ptr addrspace(271) %227, align 4, !dbg !579
  %229 = and i32 %228, -4, !dbg !580
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 %229, !dbg !581
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 28, !dbg !582
  store ptr addrspace(271) %230, ptr addrspace(271) %231, align 4, !dbg !583
  %232 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !584
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 4, !dbg !585
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !585
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 32, !dbg !586
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !586
  %237 = and i32 %236, -4, !dbg !587
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 %237, !dbg !588
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !589
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 24, !dbg !590
  %241 = load ptr addrspace(271), ptr addrspace(271) %240, align 4, !dbg !590
  %242 = addrspacecast ptr addrspace(271) %241 to ptr, !dbg !591
  call void @MsgWin_Init(ptr noundef %239, ptr noundef %242, i32 noundef 1, i32 noundef 0) #7, !dbg !592
  %243 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !593
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 4, !dbg !594
  %245 = load ptr addrspace(271), ptr addrspace(271) %244, align 4, !dbg !594
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 24, !dbg !595
  %247 = load i32, ptr addrspace(271) %246, align 4, !dbg !595
  %248 = and i32 %247, -4, !dbg !596
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 %248, !dbg !597
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 32, !dbg !598
  store ptr addrspace(271) %249, ptr addrspace(271) %250, align 4, !dbg !599
  %251 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !600
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 52, !dbg !601
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !602
  %254 = icmp ult i32 %253, 8, !dbg !603
  br i1 %254, label %255, label %276, !dbg !603

255:                                              ; preds = %80
  %256 = zext nneg i32 %253 to i64, !dbg !603
  %257 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %256, !dbg !603
  %258 = load i32, ptr %257, align 4, !dbg !603
  %259 = zext nneg i32 %253 to i64, !dbg !603
  %260 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.25, i64 %259, !dbg !603
  %261 = load i32, ptr %260, align 4, !dbg !603
  %262 = zext nneg i32 %253 to i64, !dbg !603
  %263 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.26, i64 %262, !dbg !603
  %264 = load i32, ptr %263, align 4, !dbg !603
  %265 = zext nneg i32 %253 to i64, !dbg !603
  %266 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.27, i64 %265, !dbg !603
  %267 = load i32, ptr %266, align 4, !dbg !603
  %268 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !604
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 376, !dbg !604
  store i32 %258, ptr addrspace(271) %269, align 4, !dbg !604
  %270 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !604
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 264, !dbg !604
  store i32 %261, ptr addrspace(271) %271, align 4, !dbg !604
  %272 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !604
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %272, i32 268, !dbg !604
  store i32 %264, ptr addrspace(271) %273, align 4, !dbg !604
  %274 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !604
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 272, !dbg !604
  store i32 %267, ptr addrspace(271) %275, align 4, !dbg !604
  br label %276, !dbg !606

276:                                              ; preds = %80, %255
    #dbg_value(i32 0, !375, !DIExpression(), !388)
  %277 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !606
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 376, !dbg !607
  %279 = load i32, ptr addrspace(271) %278, align 4, !dbg !607
  %280 = icmp sgt i32 %279, 0, !dbg !608
  br i1 %280, label %281, label %314, !dbg !609

281:                                              ; preds = %276
  %282 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !610
  %283 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !611
  br label %284, !dbg !612

284:                                              ; preds = %281, %306
  %285 = phi ptr addrspace(271) [ %307, %306 ], [ %277, %281 ]
  %286 = phi ptr addrspace(271) [ %308, %306 ], [ %283, %281 ], !dbg !611
  %287 = phi ptr addrspace(271) [ %309, %306 ], [ %282, %281 ], !dbg !610
  %288 = phi i32 [ %310, %306 ], [ 0, %281 ]
    #dbg_value(i32 %288, !375, !DIExpression(), !388)
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 52, !dbg !613
  %290 = load i32, ptr addrspace(271) %289, align 4, !dbg !613
  %291 = getelementptr %struct.SaveSlot, ptr addrspace(271) %287, i32 %290, !dbg !614
    #dbg_value(ptr addrspace(271) %291, !376, !DIExpression(), !615)
  %292 = getelementptr i8, ptr addrspace(271) %291, i32 20, !dbg !616
  %293 = load i32, ptr addrspace(271) %292, align 4, !dbg !618
  %294 = shl nuw i32 1, %288, !dbg !619
  %295 = and i32 %293, %294, !dbg !620
  %296 = icmp eq i32 %295, 0, !dbg !621
  br i1 %296, label %306, label %297, !dbg !622

297:                                              ; preds = %284
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 296, !dbg !623
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %285, i32 360, !dbg !625
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !626
  %301 = add nsw i32 %300, 1, !dbg !627
  store i32 %301, ptr addrspace(271) %299, align 4, !dbg !628
  %302 = getelementptr inbounds i32, ptr addrspace(271) %298, i32 %300, !dbg !629
  store i32 %288, ptr addrspace(271) %302, align 4, !dbg !630
  %303 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !610
  %304 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !611
  %305 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !606
  br label %306, !dbg !631

306:                                              ; preds = %297, %284
  %307 = phi ptr addrspace(271) [ %305, %297 ], [ %285, %284 ], !dbg !606
  %308 = phi ptr addrspace(271) [ %304, %297 ], [ %286, %284 ]
  %309 = phi ptr addrspace(271) [ %303, %297 ], [ %287, %284 ]
  %310 = add nuw nsw i32 %288, 1, !dbg !632
    #dbg_value(i32 %310, !375, !DIExpression(), !388)
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 376, !dbg !607
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !607
  %313 = icmp slt i32 %310, %312, !dbg !633
  br i1 %313, label %284, label %314, !dbg !634, !llvm.loop !635

314:                                              ; preds = %306, %276
  %315 = phi ptr addrspace(271) [ %277, %276 ], [ %307, %306 ], !dbg !606
  %316 = getelementptr inbounds nuw i8, ptr addrspace(271) %315, i32 360, !dbg !637
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !638
    #dbg_value(i32 %317, !375, !DIExpression(), !388)
  %318 = icmp slt i32 %317, 3, !dbg !639
  br i1 %318, label %319, label %357, !dbg !641

319:                                              ; preds = %314
  %320 = and i32 %317, 1, !dbg !642
  %321 = icmp eq i32 %320, 0, !dbg !642
  br i1 %321, label %322, label %332, !dbg !642

322:                                              ; preds = %319
    #dbg_value(i32 %317, !375, !DIExpression(), !388)
  %323 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !643
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 376, !dbg !645
  %325 = load i32, ptr addrspace(271) %324, align 4, !dbg !646
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 296, !dbg !647
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 360, !dbg !648
  %328 = load i32, ptr addrspace(271) %327, align 4, !dbg !649
  %329 = add nsw i32 %328, 1, !dbg !650
  store i32 %329, ptr addrspace(271) %327, align 4, !dbg !651
  %330 = getelementptr inbounds i32, ptr addrspace(271) %326, i32 %328, !dbg !652
  store i32 %325, ptr addrspace(271) %330, align 4, !dbg !653
  %331 = or disjoint i32 %317, 1, !dbg !654
    #dbg_value(i32 %331, !375, !DIExpression(), !388)
  br label %332, !dbg !642

332:                                              ; preds = %322, %319
  %333 = phi i32 [ %317, %319 ], [ %331, %322 ]
  %334 = icmp eq i32 %317, 2, !dbg !642
  br i1 %334, label %355, label %335, !dbg !642

335:                                              ; preds = %332, %335
  %336 = phi i32 [ %353, %335 ], [ %333, %332 ]
    #dbg_value(i32 %336, !375, !DIExpression(), !388)
  %337 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !643
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 376, !dbg !645
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !655
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 296, !dbg !647
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 360, !dbg !648
  %342 = load i32, ptr addrspace(271) %341, align 4, !dbg !649
  %343 = add nsw i32 %342, 1, !dbg !656
  store i32 %343, ptr addrspace(271) %341, align 4, !dbg !657
  %344 = getelementptr inbounds i32, ptr addrspace(271) %340, i32 %342, !dbg !652
  store i32 %339, ptr addrspace(271) %344, align 4, !dbg !658
    #dbg_value(i32 %336, !375, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !388)
  %345 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !643
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 376, !dbg !645
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !659
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 296, !dbg !647
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 360, !dbg !648
  %350 = load i32, ptr addrspace(271) %349, align 4, !dbg !649
  %351 = add nsw i32 %350, 1, !dbg !660
  store i32 %351, ptr addrspace(271) %349, align 4, !dbg !661
  %352 = getelementptr inbounds i32, ptr addrspace(271) %348, i32 %350, !dbg !652
  store i32 %347, ptr addrspace(271) %352, align 4, !dbg !662
  %353 = add i32 %336, 2, !dbg !663
    #dbg_value(i32 %353, !375, !DIExpression(), !388)
  %354 = icmp eq i32 %353, 3, !dbg !664
  br i1 %354, label %355, label %335, !dbg !665, !llvm.loop !666

355:                                              ; preds = %335, %332
  %356 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !668
  br label %357, !dbg !668

357:                                              ; preds = %355, %314
  %358 = phi ptr addrspace(271) [ %356, %355 ], [ %315, %314 ], !dbg !668
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %358, i32 12, !dbg !669
  %360 = load ptr addrspace(271), ptr addrspace(271) %359, align 4, !dbg !669
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %360, i32 24, !dbg !670
  %362 = load i32, ptr addrspace(271) %361, align 4, !dbg !670
  %363 = and i32 %362, -4, !dbg !671
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %360, i32 %363, !dbg !672
  %365 = getelementptr inbounds nuw i8, ptr addrspace(271) %358, i32 824, !dbg !673
  store ptr addrspace(271) %364, ptr addrspace(271) %365, align 4, !dbg !674
  %366 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !675
  %367 = getelementptr inbounds nuw i8, ptr addrspace(271) %366, i32 52, !dbg !677
  %368 = load i32, ptr addrspace(271) %367, align 4, !dbg !677
  %369 = icmp eq i32 %368, 7, !dbg !678
  br i1 %369, label %370, label %375, !dbg !679

370:                                              ; preds = %357
  %371 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !680
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 824, !dbg !682
  %373 = load ptr addrspace(271), ptr addrspace(271) %372, align 4, !dbg !682
  store i32 2, ptr addrspace(271) %373, align 4, !dbg !683
  %374 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !684
  br label %375, !dbg !686

375:                                              ; preds = %370, %357
  %376 = phi ptr addrspace(271) [ %374, %370 ], [ %366, %357 ], !dbg !684
  %377 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 28, !dbg !687
  %378 = load i32, ptr addrspace(271) %377, align 4, !dbg !687
  switch i32 %378, label %398 [
    i32 10, label %379
    i32 8, label %379
  ], !dbg !688

379:                                              ; preds = %375, %375
    #dbg_value(i32 0, !375, !DIExpression(), !388)
  %380 = load ptr addrspace(271), ptr @gModeMenu, align 4
  %381 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 360
  %382 = load i32, ptr addrspace(271) %381, align 4
  %383 = icmp sgt i32 %382, 0, !dbg !689
  br i1 %383, label %384, label %398, !dbg !692

384:                                              ; preds = %379
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 296
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %376, i32 56
  %387 = load i32, ptr addrspace(271) %386, align 4
  br label %388, !dbg !692

388:                                              ; preds = %384, %395
  %389 = phi i32 [ 0, %384 ], [ %396, %395 ]
    #dbg_value(i32 %389, !375, !DIExpression(), !388)
  %390 = getelementptr inbounds nuw i32, ptr addrspace(271) %385, i32 %389, !dbg !693
  %391 = load i32, ptr addrspace(271) %390, align 4, !dbg !693
  %392 = icmp eq i32 %391, %387, !dbg !696
  br i1 %392, label %393, label %395, !dbg !697

393:                                              ; preds = %388
  %394 = getelementptr inbounds nuw i8, ptr addrspace(271) %380, i32 248, !dbg !698
  store i32 %389, ptr addrspace(271) %394, align 4, !dbg !700
  br label %398, !dbg !701

395:                                              ; preds = %388
  %396 = add nuw nsw i32 %389, 1, !dbg !702
    #dbg_value(i32 %396, !375, !DIExpression(), !388)
  %397 = icmp eq i32 %396, %382, !dbg !703
  br i1 %397, label %398, label %388, !dbg !704, !llvm.loop !705

398:                                              ; preds = %395, %379, %375, %393
  %399 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !708
  %400 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 248, !dbg !709
  %401 = load i32, ptr addrspace(271) %400, align 4, !dbg !710
  %402 = getelementptr inbounds nuw i8, ptr addrspace(271) %399, i32 364, !dbg !711
  store i32 %401, ptr addrspace(271) %402, align 4, !dbg !712
  %403 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !713
  %404 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 364, !dbg !714
  %405 = load i32, ptr addrspace(271) %404, align 4, !dbg !714
  %406 = add nsw i32 %405, 2, !dbg !715
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %403, i32 368, !dbg !716
  store i32 %406, ptr addrspace(271) %407, align 4, !dbg !717
  %408 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !718
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 368, !dbg !719
  %410 = load i32, ptr addrspace(271) %409, align 4, !dbg !719
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 360, !dbg !720
  %412 = load i32, ptr addrspace(271) %411, align 4, !dbg !720
  %413 = icmp slt i32 %410, %412, !dbg !721
  br i1 %413, label %429, label %414, !dbg !722

414:                                              ; preds = %398, %414
  %415 = phi ptr addrspace(271) [ %423, %414 ], [ %408, %398 ]
  %416 = getelementptr inbounds nuw i8, ptr addrspace(271) %415, i32 364, !dbg !723
  %417 = load i32, ptr addrspace(271) %416, align 4, !dbg !725
  %418 = add nsw i32 %417, -1, !dbg !726
  store i32 %418, ptr addrspace(271) %416, align 4, !dbg !727
  %419 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !728
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 368, !dbg !729
  %421 = load i32, ptr addrspace(271) %420, align 4, !dbg !730
  %422 = add nsw i32 %421, -1, !dbg !731
  store i32 %422, ptr addrspace(271) %420, align 4, !dbg !732
  %423 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !718
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 368, !dbg !719
  %425 = load i32, ptr addrspace(271) %424, align 4, !dbg !719
  %426 = getelementptr inbounds nuw i8, ptr addrspace(271) %423, i32 360, !dbg !720
  %427 = load i32, ptr addrspace(271) %426, align 4, !dbg !720
  %428 = icmp slt i32 %425, %427, !dbg !733
  br i1 %428, label %429, label %414, !dbg !734, !llvm.loop !735

429:                                              ; preds = %414, %398
  %430 = call ptr @Heap_Alloc(i32 noundef 114688, i32 noundef 64, i32 noundef 0, i32 noundef 2) #7, !dbg !738
  %431 = addrspacecast ptr %430 to ptr addrspace(271), !dbg !739
  %432 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !740
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %432, i32 16, !dbg !741
  store ptr addrspace(271) %431, ptr addrspace(271) %433, align 4, !dbg !742
  %434 = call ptr @Heap_Alloc(i32 noundef 133120, i32 noundef 32, i32 noundef 0, i32 noundef 2) #7, !dbg !743
  %435 = addrspacecast ptr %434 to ptr addrspace(271), !dbg !744
  %436 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !745
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %436, i32 20, !dbg !746
  store ptr addrspace(271) %435, ptr addrspace(271) %437, align 4, !dbg !747
  %438 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !748
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 396, !dbg !749
  store i32 1, ptr addrspace(271) %439, align 4, !dbg !750
  %440 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !751
  %441 = getelementptr inbounds nuw i8, ptr addrspace(271) %440, i32 280, !dbg !752
  store i32 -1, ptr addrspace(271) %441, align 4, !dbg !753
  %442 = call i32 @Rand_Range(i32 noundef 32) #7, !dbg !754
  %443 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !755
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %443, i32 284, !dbg !756
  store i32 %442, ptr addrspace(271) %444, align 4, !dbg !757
    #dbg_value(i32 0, !375, !DIExpression(), !388)
  %445 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !758
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 404, !dbg !761
  %447 = addrspacecast ptr addrspace(271) %446 to ptr, !dbg !762
  %448 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 32, !dbg !763
  %449 = load ptr addrspace(271), ptr addrspace(271) %448, align 4, !dbg !763
  %450 = addrspacecast ptr addrspace(271) %449 to ptr, !dbg !764
  call void @TextBox_Init(ptr noundef %447, ptr noundef %450, i32 noundef 0) #7, !dbg !765
  %451 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !766
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 404, !dbg !767
  %453 = addrspacecast ptr addrspace(271) %452 to ptr, !dbg !768
  call void @TextBox_SetUnk80(ptr noundef %453, i32 noundef 1) #7, !dbg !769
  %454 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !770
  %455 = getelementptr inbounds nuw i8, ptr addrspace(271) %454, i32 404, !dbg !771
  %456 = addrspacecast ptr addrspace(271) %455 to ptr, !dbg !772
  call void @TextBox_SetUnk50(ptr noundef %456, i32 noundef 1) #7, !dbg !773
  %457 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !774
  %458 = getelementptr inbounds nuw i8, ptr addrspace(271) %457, i32 404, !dbg !775
  %459 = addrspacecast ptr addrspace(271) %458 to ptr, !dbg !776
  call void @TextBox_SetRect(ptr noundef %459, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 417) #7, !dbg !777
    #dbg_value(i32 1, !375, !DIExpression(), !388)
  %460 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !758
  %461 = getelementptr inbounds nuw i8, ptr addrspace(271) %460, i32 544, !dbg !758
  %462 = addrspacecast ptr addrspace(271) %461 to ptr, !dbg !762
  %463 = getelementptr inbounds nuw i8, ptr addrspace(271) %460, i32 32, !dbg !763
  %464 = load ptr addrspace(271), ptr addrspace(271) %463, align 4, !dbg !763
  %465 = addrspacecast ptr addrspace(271) %464 to ptr, !dbg !764
  call void @TextBox_Init(ptr noundef %462, ptr noundef %465, i32 noundef 0) #7, !dbg !765
  %466 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !766
  %467 = getelementptr inbounds nuw i8, ptr addrspace(271) %466, i32 544, !dbg !766
  %468 = addrspacecast ptr addrspace(271) %467 to ptr, !dbg !768
  call void @TextBox_SetUnk80(ptr noundef %468, i32 noundef 1) #7, !dbg !769
  %469 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !770
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 544, !dbg !770
  %471 = addrspacecast ptr addrspace(271) %470 to ptr, !dbg !772
  call void @TextBox_SetUnk50(ptr noundef %471, i32 noundef 1) #7, !dbg !773
  %472 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !774
  %473 = getelementptr inbounds nuw i8, ptr addrspace(271) %472, i32 544, !dbg !774
  %474 = addrspacecast ptr addrspace(271) %473 to ptr, !dbg !776
  call void @TextBox_SetRect(ptr noundef %474, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 417) #7, !dbg !777
    #dbg_value(i32 2, !375, !DIExpression(), !388)
  %475 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !758
  %476 = getelementptr inbounds nuw i8, ptr addrspace(271) %475, i32 684, !dbg !758
  %477 = addrspacecast ptr addrspace(271) %476 to ptr, !dbg !762
  %478 = getelementptr inbounds nuw i8, ptr addrspace(271) %475, i32 32, !dbg !763
  %479 = load ptr addrspace(271), ptr addrspace(271) %478, align 4, !dbg !763
  %480 = addrspacecast ptr addrspace(271) %479 to ptr, !dbg !764
  call void @TextBox_Init(ptr noundef %477, ptr noundef %480, i32 noundef 0) #7, !dbg !765
  %481 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !766
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %481, i32 684, !dbg !766
  %483 = addrspacecast ptr addrspace(271) %482 to ptr, !dbg !768
  call void @TextBox_SetUnk80(ptr noundef %483, i32 noundef 1) #7, !dbg !769
  %484 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !770
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 684, !dbg !770
  %486 = addrspacecast ptr addrspace(271) %485 to ptr, !dbg !772
  call void @TextBox_SetUnk50(ptr noundef %486, i32 noundef 1) #7, !dbg !773
  %487 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !774
  %488 = getelementptr inbounds nuw i8, ptr addrspace(271) %487, i32 684, !dbg !774
  %489 = addrspacecast ptr addrspace(271) %488 to ptr, !dbg !776
  call void @TextBox_SetRect(ptr noundef %489, i32 noundef 0, i32 noundef 512, i32 noundef 0, i32 noundef 417) #7, !dbg !777
    #dbg_value(i32 3, !375, !DIExpression(), !388)
  %490 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !778
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 52, !dbg !779
  %492 = load i32, ptr addrspace(271) %491, align 4, !dbg !780
  switch i32 %492, label %500 [
    i32 0, label %493
    i32 1, label %494
    i32 2, label %495
    i32 3, label %496
    i32 4, label %496
    i32 5, label %497
    i32 6, label %498
    i32 7, label %499
  ], !dbg !781

493:                                              ; preds = %429
  call void @Bgm_Play(i32 noundef 68380) #7, !dbg !782
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68572) #7, !dbg !784
  br label %500, !dbg !785

494:                                              ; preds = %429
  call void @Bgm_Play(i32 noundef 68380) #7, !dbg !786
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68573) #7, !dbg !787
  br label %500, !dbg !788

495:                                              ; preds = %429
  call void @Bgm_Play(i32 noundef 68380) #7, !dbg !789
  call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68574) #7, !dbg !790
  br label %500, !dbg !791

496:                                              ; preds = %429, %429
  call void @Bgm_Play(i32 noundef 68380) #7, !dbg !792
  br label %500, !dbg !793

497:                                              ; preds = %429
  call void @Bgm_Play(i32 noundef 68382) #7, !dbg !794
  br label %500, !dbg !795

498:                                              ; preds = %429
  call void @Bgm_Play(i32 noundef 68392) #7, !dbg !796
  br label %500, !dbg !797

499:                                              ; preds = %429
  call void @Bgm_Play(i32 noundef 68380) #7, !dbg !798
  br label %500, !dbg !799

500:                                              ; preds = %429, %499, %498, %497, %496, %495, %494, %493
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !800
  ret void, !dbg !801
}

; Function Attrs: noimplicitfloat
declare !dbg !802 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !805 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !808 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !809 dso_local void @ModeBg_Init(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !813 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !817 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !820 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !823 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !826 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local void @TextBox_SetUnk80(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !833 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !834 dso_local void @TextBox_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !837 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !838 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_Term() local_unnamed_addr #2 !dbg !841 {
  tail call void @ModeBg_Term() #7, !dbg !844
  tail call void @MsgWin_Term() #7, !dbg !845
    #dbg_value(i32 0, !843, !DIExpression(), !846)
    #dbg_value(i32 poison, !843, !DIExpression(), !846)
  %1 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !847
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !850
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !851
  tail call void @Flash_Destroy(ptr noundef %3) #7, !dbg !852
    #dbg_value(i32 poison, !843, !DIExpression(), !846)
  %4 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !853
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !855
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !855
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !856
  br i1 %7, label %13, label %8, !dbg !857

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !858
  tail call void @Heap_Free(ptr noundef %9) #7, !dbg !860
  %10 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !861
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 20, !dbg !862
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !863
  %12 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !864
  br label %13, !dbg !866

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !864
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !867
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !867
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !868
  br i1 %17, label %23, label %18, !dbg !869

18:                                               ; preds = %13
  %19 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !870
  tail call void @Heap_Free(ptr noundef %19) #7, !dbg !872
  %20 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !873
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !874
  store ptr addrspace(271) null, ptr addrspace(271) %21, align 4, !dbg !875
  %22 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !876
  br label %23, !dbg !878

23:                                               ; preds = %18, %13
  %24 = phi ptr addrspace(271) [ %22, %18 ], [ %14, %13 ], !dbg !876
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 12, !dbg !879
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !879
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !880
  br i1 %27, label %33, label %28, !dbg !881

28:                                               ; preds = %23
  %29 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !882
  tail call void @Heap_Free(ptr noundef %29) #7, !dbg !884
  %30 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !885
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !886
  store ptr addrspace(271) null, ptr addrspace(271) %31, align 4, !dbg !887
  %32 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !888
  br label %33, !dbg !890

33:                                               ; preds = %28, %23
  %34 = phi ptr addrspace(271) [ %32, %28 ], [ %24, %23 ], !dbg !888
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !891
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !891
  %37 = icmp eq ptr addrspace(271) %36, null, !dbg !892
  br i1 %37, label %43, label %38, !dbg !893

38:                                               ; preds = %33
  %39 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !894
  tail call void @Heap_Free(ptr noundef %39) #7, !dbg !896
  %40 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !897
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !898
  store ptr addrspace(271) null, ptr addrspace(271) %41, align 4, !dbg !899
  %42 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !900
  br label %43, !dbg !902

43:                                               ; preds = %38, %33
  %44 = phi ptr addrspace(271) [ %42, %38 ], [ %34, %33 ], !dbg !900
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !903
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !903
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !904
  br i1 %47, label %53, label %48, !dbg !905

48:                                               ; preds = %43
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !906
  tail call void @Heap_Free(ptr noundef %49) #7, !dbg !908
  %50 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !909
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !910
  store ptr addrspace(271) null, ptr addrspace(271) %51, align 4, !dbg !911
  %52 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !912
  br label %53, !dbg !914

53:                                               ; preds = %48, %43
  %54 = phi ptr addrspace(271) [ %52, %48 ], [ %44, %43 ], !dbg !912
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !915
  br i1 %55, label %58, label %56, !dbg !916

56:                                               ; preds = %53
  %57 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !917
  tail call void @Heap_Free(ptr noundef %57) #7, !dbg !919
  store ptr addrspace(271) null, ptr @gModeMenu, align 4, !dbg !920
  br label %58, !dbg !921

58:                                               ; preds = %56, %53
  ret void, !dbg !922
}

; Function Attrs: noimplicitfloat
declare !dbg !923 dso_local void @ModeBg_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !924 dso_local void @MsgWin_Term() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !925 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !928 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_Draw() local_unnamed_addr #2 !dbg !931 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !956
    #dbg_assign(i1 poison, !933, !DIExpression(), !956, ptr %1, !DIExpression(), !957)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !958
    #dbg_assign(i1 poison, !939, !DIExpression(), !958, ptr %2, !DIExpression(), !957)
  %3 = alloca [64 x i8], align 16, !DIAssignID !959
    #dbg_assign(i1 poison, !948, !DIExpression(), !959, ptr %3, !DIExpression(), !957)
  %4 = alloca [64 x i8], align 16, !DIAssignID !960
    #dbg_assign(i1 poison, !952, !DIExpression(), !960, ptr %4, !DIExpression(), !957)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !961
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !962
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !963
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !964
  tail call void @ModeBg_Draw() #7, !dbg !965
  %5 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !966
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 36, !dbg !967
    #dbg_value(ptr addrspace(271) %6, !954, !DIExpression(), !957)
  %7 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !968
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !969
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !969
  %10 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str, i32 noundef %9) #7, !dbg !970
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !971
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 52, !dbg !972
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !972
  %14 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.1, i32 noundef %13) #7, !dbg !973
  %15 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !974
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #7, !dbg !975
  %16 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !976
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 284, !dbg !977
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !978
  call void @FlashAnim_Blink(ptr noundef %15, ptr noundef nonnull %1, ptr noundef %18, i32 noundef 0) #7, !dbg !979
  %19 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !980
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 52, !dbg !981
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !981
  %22 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.2, i32 noundef %21) #7, !dbg !982
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #7, !dbg !983
  %23 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !984
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 288, !dbg !985
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !986
  call void @FlashAnim_Talk(ptr noundef %15, ptr noundef nonnull %1, ptr noundef %25, i32 noundef 0) #7, !dbg !987
  %26 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !988
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 244, !dbg !990
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !990
  %29 = and i32 %28, 128, !dbg !991
  %30 = icmp eq i32 %29, 0, !dbg !992
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 400, !dbg !993
  br i1 %30, label %40, label %32, !dbg !994

32:                                               ; preds = %0
  %33 = load float, ptr addrspace(271) %31, align 4, !dbg !995
  %34 = fadd float %33, 0x3FB3333320000000, !dbg !997
  store float %34, ptr addrspace(271) %31, align 4, !dbg !998
  %35 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !999
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 400, !dbg !1001
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !1001
  %38 = fcmp ult float %37, 1.000000e+00, !dbg !1002
  br i1 %38, label %41, label %39, !dbg !1003

39:                                               ; preds = %32
  store float 1.000000e+00, ptr addrspace(271) %36, align 4, !dbg !1004
  br label %41, !dbg !1006

40:                                               ; preds = %0
  store float 0.000000e+00, ptr addrspace(271) %31, align 4, !dbg !1007
  br label %41

41:                                               ; preds = %32, %39, %40
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %1) #7, !dbg !1009
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 128, i32 noundef 1) #7, !dbg !1010
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #7, !dbg !1011
  %42 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1012
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 400, !dbg !1013
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !1013
  call void @Flash_ClipSetAlpha(ptr noundef %15, ptr noundef nonnull %1, float noundef %44) #7, !dbg !1014
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 256, i32 noundef 1) #7, !dbg !1015
  store i32 0, ptr %2, align 4, !dbg !1016, !DIAssignID !1017
    #dbg_assign(i32 0, !939, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1017, ptr %2, !DIExpression(), !957)
  %45 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1018
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 296, !dbg !1019
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 248, !dbg !1020
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1021
  %49 = getelementptr inbounds i32, ptr addrspace(271) %46, i32 %48, !dbg !1018
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1018
  %51 = srem i32 %50, 4, !dbg !1022
  %52 = shl nsw i32 %51, 6, !dbg !1023
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1024
  store i32 %52, ptr %53, align 4, !dbg !1025, !DIAssignID !1026
    #dbg_assign(i32 %52, !939, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1026, ptr %53, !DIExpression(), !957)
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1027
  store i32 512, ptr %54, align 4, !dbg !1028, !DIAssignID !1029
    #dbg_assign(i32 512, !939, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1029, ptr %54, !DIExpression(), !957)
  %55 = add nsw i32 %52, 64, !dbg !1030
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !1031
  store i32 %55, ptr %56, align 4, !dbg !1032, !DIAssignID !1033
    #dbg_assign(i32 %55, !939, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1033, ptr %56, !DIExpression(), !957)
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #7, !dbg !1034
  %57 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1035
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 400, !dbg !1036
  %59 = load float, ptr addrspace(271) %58, align 4, !dbg !1036
  call void @Flash_ClipSetAlpha(ptr noundef %15, ptr noundef nonnull %1, float noundef %59) #7, !dbg !1037
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %1, ptr noundef nonnull %2) #7, !dbg !1038
  %60 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1039
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 296, !dbg !1040
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 248, !dbg !1041
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1042
  %64 = getelementptr inbounds i32, ptr addrspace(271) %61, i32 %63, !dbg !1039
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1039
  %66 = sdiv i32 %65, 4, !dbg !1043
  call void @Flash_ClipSetTex(ptr noundef %15, ptr noundef nonnull %1, i32 noundef %66) #7, !dbg !1044
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #7, !dbg !1045
  %67 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1046
  %68 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1048
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 52, !dbg !1049
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1049
  %71 = getelementptr %struct.SaveSlot, ptr addrspace(271) %67, i32 %70, !dbg !1046
  %72 = getelementptr i8, ptr addrspace(271) %71, i32 24, !dbg !1046
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1046
  %74 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1050
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 296, !dbg !1051
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 248, !dbg !1052
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !1053
  %78 = getelementptr inbounds i32, ptr addrspace(271) %75, i32 %77, !dbg !1050
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1050
  %80 = shl nuw i32 1, %79, !dbg !1054
  %81 = and i32 %80, %73, !dbg !1055
  %82 = icmp eq i32 %81, 0, !dbg !1056
  br i1 %82, label %87, label %83, !dbg !1057

83:                                               ; preds = %41
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 1) #7, !dbg !1058
  %84 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1060
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 400, !dbg !1061
  %86 = load float, ptr addrspace(271) %85, align 4, !dbg !1061
  call void @Flash_ClipSetAlpha(ptr noundef %15, ptr noundef nonnull %1, float noundef %86) #7, !dbg !1062
  br label %88, !dbg !1063

87:                                               ; preds = %41
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #7, !dbg !1064
  br label %88

88:                                               ; preds = %87, %83
    #dbg_value(i32 0, !953, !DIExpression(), !957)
  store i32 0, ptr %53, align 4, !dbg !1066, !DIAssignID !1069
    #dbg_assign(i32 0, !939, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1069, ptr %53, !DIExpression(), !957)
  store i32 0, ptr %2, align 4, !dbg !1070, !DIAssignID !1071
    #dbg_assign(i32 0, !939, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1071, ptr %2, !DIExpression(), !957)
  store i32 32, ptr %54, align 4, !dbg !1072, !DIAssignID !1073
    #dbg_assign(i32 32, !939, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1073, ptr %54, !DIExpression(), !957)
  store i32 32, ptr %56, align 4, !dbg !1074, !DIAssignID !1075
    #dbg_assign(i32 32, !939, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1075, ptr %56, !DIExpression(), !957)
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull @.str.7, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #7, !dbg !1076
  %89 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1078
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 364, !dbg !1079
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1079
  %92 = icmp ne i32 %91, 0, !dbg !1080
  %93 = zext i1 %92 to i32, !dbg !1080
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %93) #7, !dbg !1081
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %1, ptr noundef nonnull %2) #7, !dbg !1082
    #dbg_value(i32 1, !953, !DIExpression(), !957)
  store i32 0, ptr %53, align 4, !dbg !1083, !DIAssignID !1069
    #dbg_assign(i32 0, !939, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1069, ptr %53, !DIExpression(), !957)
  store i32 32, ptr %2, align 4, !dbg !1084, !DIAssignID !1071
    #dbg_assign(i32 32, !939, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1071, ptr %2, !DIExpression(), !957)
  store i32 64, ptr %54, align 4, !dbg !1085, !DIAssignID !1073
    #dbg_assign(i32 64, !939, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1073, ptr %54, !DIExpression(), !957)
  store i32 32, ptr %56, align 4, !dbg !1086, !DIAssignID !1075
    #dbg_assign(i32 32, !939, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1075, ptr %56, !DIExpression(), !957)
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #7, !dbg !1087
  %94 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1088
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 368, !dbg !1089
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !1089
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 360, !dbg !1090
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1090
  %99 = add nsw i32 %98, -1, !dbg !1091
  %100 = icmp ne i32 %96, %99, !dbg !1092
  %101 = zext i1 %100 to i32, !dbg !1092
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %101) #7, !dbg !1093
  call void @Flash_ClipSetUv(ptr noundef %15, ptr noundef nonnull %1, ptr noundef nonnull %2) #7, !dbg !1082
    #dbg_value(i32 0, !953, !DIExpression(), !957)
  %102 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 1) #7, !dbg !1094
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #7, !dbg !1097
  %103 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1098
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 296, !dbg !1100
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 364, !dbg !1101
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1101
  %107 = getelementptr i32, ptr addrspace(271) %104, i32 %106, !dbg !1098
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !1098
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 376, !dbg !1102
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1102
  %111 = icmp eq i32 %108, %110, !dbg !1103
  br i1 %111, label %123, label %112, !dbg !1104

112:                                              ; preds = %88
  %113 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1105
  %114 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1106
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 52, !dbg !1107
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1107
  %117 = getelementptr %struct.SaveSlot, ptr addrspace(271) %113, i32 %116, !dbg !1105
  %118 = getelementptr i8, ptr addrspace(271) %117, i32 28, !dbg !1105
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1105
  %120 = shl nuw i32 1, %108, !dbg !1108
  %121 = and i32 %119, %120, !dbg !1109
  %122 = icmp eq i32 %121, 0, !dbg !1110
  br i1 %122, label %123, label %124, !dbg !1111

123:                                              ; preds = %112, %88
  br label %124

124:                                              ; preds = %112, %123
  %125 = phi i32 [ 0, %123 ], [ 1, %112 ]
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %125) #7, !dbg !1112
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #7, !dbg !1113
  %126 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1114
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 296, !dbg !1115
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 364, !dbg !1116
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1116
  %130 = getelementptr i32, ptr addrspace(271) %127, i32 %129, !dbg !1114
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1114
  call void @Flash_ClipSetTex(ptr noundef %15, ptr noundef nonnull %1, i32 noundef %131) #7, !dbg !1117
    #dbg_value(i32 1, !953, !DIExpression(), !957)
  %132 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 2) #7, !dbg !1094
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #7, !dbg !1097
  %133 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1098
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 364, !dbg !1101
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !1101
  %136 = getelementptr i32, ptr addrspace(271) %133, i32 %135, !dbg !1098
  %137 = getelementptr i8, ptr addrspace(271) %136, i32 300, !dbg !1098
  %138 = load i32, ptr addrspace(271) %137, align 4, !dbg !1098
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 376, !dbg !1102
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1102
  %141 = icmp eq i32 %138, %140, !dbg !1118
  br i1 %141, label %153, label %142, !dbg !1119

142:                                              ; preds = %124
  %143 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1105
  %144 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1106
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 52, !dbg !1107
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !1107
  %147 = getelementptr %struct.SaveSlot, ptr addrspace(271) %143, i32 %146, !dbg !1105
  %148 = getelementptr i8, ptr addrspace(271) %147, i32 28, !dbg !1105
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1105
  %150 = shl nuw i32 1, %138, !dbg !1108
  %151 = and i32 %149, %150, !dbg !1109
  %152 = icmp eq i32 %151, 0, !dbg !1120
  br i1 %152, label %153, label %154, !dbg !1121

153:                                              ; preds = %142, %124
  br label %154

154:                                              ; preds = %142, %153
  %155 = phi i32 [ 0, %153 ], [ 1, %142 ]
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %155) #7, !dbg !1112
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #7, !dbg !1113
  %156 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1114
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 364, !dbg !1116
  %158 = load i32, ptr addrspace(271) %157, align 4, !dbg !1116
  %159 = getelementptr i32, ptr addrspace(271) %156, i32 %158, !dbg !1114
  %160 = getelementptr i8, ptr addrspace(271) %159, i32 300, !dbg !1114
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1114
  call void @Flash_ClipSetTex(ptr noundef %15, ptr noundef nonnull %1, i32 noundef %161) #7, !dbg !1117
    #dbg_value(i32 2, !953, !DIExpression(), !957)
  %162 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 3) #7, !dbg !1094
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #7, !dbg !1097
  %163 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1098
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 364, !dbg !1101
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1101
  %166 = getelementptr i32, ptr addrspace(271) %163, i32 %165, !dbg !1098
  %167 = getelementptr i8, ptr addrspace(271) %166, i32 304, !dbg !1098
  %168 = load i32, ptr addrspace(271) %167, align 4, !dbg !1098
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 376, !dbg !1102
  %170 = load i32, ptr addrspace(271) %169, align 4, !dbg !1102
  %171 = icmp eq i32 %168, %170, !dbg !1122
  br i1 %171, label %183, label %172, !dbg !1123

172:                                              ; preds = %154
  %173 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1105
  %174 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1106
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 52, !dbg !1107
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !1107
  %177 = getelementptr %struct.SaveSlot, ptr addrspace(271) %173, i32 %176, !dbg !1105
  %178 = getelementptr i8, ptr addrspace(271) %177, i32 28, !dbg !1105
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !1105
  %180 = shl nuw i32 1, %168, !dbg !1108
  %181 = and i32 %179, %180, !dbg !1109
  %182 = icmp eq i32 %181, 0, !dbg !1124
  br i1 %182, label %183, label %184, !dbg !1125

183:                                              ; preds = %172, %154
  br label %184

184:                                              ; preds = %172, %183
  %185 = phi i32 [ 0, %183 ], [ 1, %172 ]
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %185) #7, !dbg !1112
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #7, !dbg !1113
  %186 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1114
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 364, !dbg !1116
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !1116
  %189 = getelementptr i32, ptr addrspace(271) %186, i32 %188, !dbg !1114
  %190 = getelementptr i8, ptr addrspace(271) %189, i32 304, !dbg !1114
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !1114
  call void @Flash_ClipSetTex(ptr noundef %15, ptr noundef nonnull %1, i32 noundef %191) #7, !dbg !1117
    #dbg_value(i32 0, !953, !DIExpression(), !957)
  %192 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 4) #7, !dbg !1126
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #7, !dbg !1129
  %193 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1130
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 296, !dbg !1132
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 372, !dbg !1133
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !1133
  %197 = getelementptr inbounds i32, ptr addrspace(271) %194, i32 %196, !dbg !1130
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1130
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 376, !dbg !1134
  %200 = load i32, ptr addrspace(271) %199, align 4, !dbg !1134
  %201 = icmp eq i32 %198, %200, !dbg !1135
  br i1 %201, label %213, label %202, !dbg !1136

202:                                              ; preds = %184
  %203 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1137
  %204 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1138
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 52, !dbg !1139
  %206 = load i32, ptr addrspace(271) %205, align 4, !dbg !1139
  %207 = getelementptr %struct.SaveSlot, ptr addrspace(271) %203, i32 %206, !dbg !1137
  %208 = getelementptr i8, ptr addrspace(271) %207, i32 28, !dbg !1137
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !1137
  %210 = shl nuw i32 1, %198, !dbg !1140
  %211 = and i32 %209, %210, !dbg !1141
  %212 = icmp eq i32 %211, 0, !dbg !1142
  br i1 %212, label %213, label %214, !dbg !1143

213:                                              ; preds = %202, %184
  br label %214

214:                                              ; preds = %202, %213
  %215 = phi i32 [ 0, %213 ], [ 1, %202 ]
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %215) #7, !dbg !1144
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #7, !dbg !1145
  %216 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1146
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 296, !dbg !1147
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 372, !dbg !1148
  %219 = load i32, ptr addrspace(271) %218, align 4, !dbg !1148
  %220 = getelementptr inbounds i32, ptr addrspace(271) %217, i32 %219, !dbg !1146
  %221 = load i32, ptr addrspace(271) %220, align 4, !dbg !1146
  call void @Flash_ClipSetTex(ptr noundef %15, ptr noundef nonnull %1, i32 noundef %221) #7, !dbg !1149
    #dbg_value(i32 1, !953, !DIExpression(), !957)
  %222 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 5) #7, !dbg !1126
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #7, !dbg !1129
  %223 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1130
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 296, !dbg !1132
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 372, !dbg !1133
  %226 = load i32, ptr addrspace(271) %225, align 4, !dbg !1133
  %227 = getelementptr inbounds i32, ptr addrspace(271) %224, i32 %226, !dbg !1130
  %228 = load i32, ptr addrspace(271) %227, align 4, !dbg !1130
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 376, !dbg !1134
  %230 = load i32, ptr addrspace(271) %229, align 4, !dbg !1134
  %231 = icmp eq i32 %228, %230, !dbg !1150
  br i1 %231, label %243, label %232, !dbg !1151

232:                                              ; preds = %214
  %233 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1137
  %234 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1138
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 52, !dbg !1139
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !1139
  %237 = getelementptr %struct.SaveSlot, ptr addrspace(271) %233, i32 %236, !dbg !1137
  %238 = getelementptr i8, ptr addrspace(271) %237, i32 28, !dbg !1137
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !1137
  %240 = shl nuw i32 1, %228, !dbg !1140
  %241 = and i32 %239, %240, !dbg !1141
  %242 = icmp eq i32 %241, 0, !dbg !1152
  br i1 %242, label %243, label %244, !dbg !1153

243:                                              ; preds = %232, %214
  br label %244

244:                                              ; preds = %232, %243
  %245 = phi i32 [ 0, %243 ], [ 1, %232 ]
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %245) #7, !dbg !1144
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #7, !dbg !1145
  %246 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1146
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 296, !dbg !1147
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 372, !dbg !1148
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !1148
  %250 = getelementptr inbounds i32, ptr addrspace(271) %247, i32 %249, !dbg !1146
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !1146
  call void @Flash_ClipSetTex(ptr noundef %15, ptr noundef nonnull %1, i32 noundef %251) #7, !dbg !1149
    #dbg_value(i32 0, !953, !DIExpression(), !957)
  %252 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 1) #7, !dbg !1154
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #7, !dbg !1157
  %253 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1158
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 824, !dbg !1160
  %255 = load ptr addrspace(271), ptr addrspace(271) %254, align 4, !dbg !1160
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 296, !dbg !1161
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 248, !dbg !1162
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !1163
  %259 = getelementptr inbounds i32, ptr addrspace(271) %256, i32 %258, !dbg !1164
  %260 = load i32, ptr addrspace(271) %259, align 4, !dbg !1164
  %261 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %255, i32 %260, !dbg !1158
  %262 = load i32, ptr addrspace(271) %261, align 4, !dbg !1165
  %263 = icmp sgt i32 %262, 0, !dbg !1166
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 380, !dbg !1167
  %265 = load float, ptr addrspace(271) %264, align 4, !dbg !1167
  %266 = fptosi float %265 to i32, !dbg !1167
  %267 = sub nsw i32 0, %266, !dbg !1167
  br i1 %263, label %268, label %271, !dbg !1168

268:                                              ; preds = %244
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 4, !dbg !1169
  %270 = load i32, ptr addrspace(271) %269, align 4, !dbg !1169
  br label %271

271:                                              ; preds = %244, %268
  %272 = phi i32 [ %270, %268 ], [ -1, %244 ]
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 404, !dbg !1167
  %274 = addrspacecast ptr addrspace(271) %273 to ptr, !dbg !1167
  call void @TextBox_AttachLine(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 0, i32 noundef %267, i32 noundef %272, ptr noundef %274) #7, !dbg !1167
    #dbg_value(i32 1, !953, !DIExpression(), !957)
  %275 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 2) #7, !dbg !1154
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #7, !dbg !1157
  %276 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1158
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 824, !dbg !1160
  %278 = load ptr addrspace(271), ptr addrspace(271) %277, align 4, !dbg !1160
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 296, !dbg !1161
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 248, !dbg !1162
  %281 = load i32, ptr addrspace(271) %280, align 4, !dbg !1163
  %282 = getelementptr inbounds i32, ptr addrspace(271) %279, i32 %281, !dbg !1164
  %283 = load i32, ptr addrspace(271) %282, align 4, !dbg !1164
  %284 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %278, i32 %283, !dbg !1158
  %285 = load i32, ptr addrspace(271) %284, align 4, !dbg !1165
  %286 = icmp sgt i32 %285, 1, !dbg !1171
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 380, !dbg !1167
  %288 = load float, ptr addrspace(271) %287, align 4, !dbg !1167
  %289 = fptosi float %288 to i32, !dbg !1167
  %290 = sub nsw i32 0, %289, !dbg !1167
  br i1 %286, label %291, label %295, !dbg !1172

291:                                              ; preds = %271
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 4, !dbg !1169
  %293 = load i32, ptr addrspace(271) %292, align 4, !dbg !1169
  %294 = add nsw i32 %293, 1, !dbg !1173
  br label %295

295:                                              ; preds = %271, %291
  %296 = phi i32 [ %294, %291 ], [ -1, %271 ]
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 544, !dbg !1167
  %298 = addrspacecast ptr addrspace(271) %297 to ptr, !dbg !1167
  call void @TextBox_AttachLine(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 0, i32 noundef %290, i32 noundef %296, ptr noundef %298) #7, !dbg !1167
    #dbg_value(i32 2, !953, !DIExpression(), !957)
  %299 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 3) #7, !dbg !1154
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #7, !dbg !1157
  %300 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1158
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 824, !dbg !1160
  %302 = load ptr addrspace(271), ptr addrspace(271) %301, align 4, !dbg !1160
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 296, !dbg !1161
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 248, !dbg !1162
  %305 = load i32, ptr addrspace(271) %304, align 4, !dbg !1163
  %306 = getelementptr inbounds i32, ptr addrspace(271) %303, i32 %305, !dbg !1164
  %307 = load i32, ptr addrspace(271) %306, align 4, !dbg !1164
  %308 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %302, i32 %307, !dbg !1158
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !1165
  %310 = icmp sgt i32 %309, 2, !dbg !1174
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 380, !dbg !1167
  %312 = load float, ptr addrspace(271) %311, align 4, !dbg !1167
  br i1 %310, label %313, label %317, !dbg !1175

313:                                              ; preds = %295
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 4, !dbg !1169
  %315 = load i32, ptr addrspace(271) %314, align 4, !dbg !1169
  %316 = add nsw i32 %315, 2, !dbg !1173
  br label %317

317:                                              ; preds = %295, %313
  %318 = phi i32 [ %316, %313 ], [ -1, %295 ]
  %319 = fptosi float %312 to i32, !dbg !1167
  %320 = sub nsw i32 0, %319, !dbg !1167
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 684, !dbg !1167
  %322 = addrspacecast ptr addrspace(271) %321 to ptr, !dbg !1167
  call void @TextBox_AttachLine(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 0, i32 noundef %320, i32 noundef %318, ptr noundef %322) #7, !dbg !1167
    #dbg_value(i32 3, !953, !DIExpression(), !957)
  call void @Flash_FindLabel(ptr noundef %15, ptr noundef null, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #7, !dbg !1176
  %323 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1177
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 244, !dbg !1178
  %325 = load i32, ptr addrspace(271) %324, align 4, !dbg !1178
  %326 = lshr i32 %325, 5, !dbg !1179
  %327 = and i32 %326, 1, !dbg !1180
  call void @Flash_ClipSetFlags(ptr noundef %15, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %327) #7, !dbg !1181
    #dbg_value(i32 poison, !953, !DIExpression(), !957)
  %328 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1182
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 36, !dbg !1185
  %330 = addrspacecast ptr addrspace(271) %329 to ptr, !dbg !1186
  call void @Flash_Draw(ptr noundef %330) #7, !dbg !1187
  call void @Font_FlushAll() #7, !dbg !1188
  %331 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1189
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 280, !dbg !1190
  %333 = load i32, ptr addrspace(271) %332, align 4, !dbg !1190
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %333) #7, !dbg !1191
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !1192
  ret void, !dbg !1193
}

; Function Attrs: noimplicitfloat
declare !dbg !1194 dso_local void @ModeBg_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1195 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1201 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1205 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1208 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1209 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1212 dso_local void @Flash_ClipSetAlpha(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1215 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1219 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1222 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1225 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1226 dso_local void @Font_FlushAll() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1227 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_Update() local_unnamed_addr #2 !dbg !1230 {
  %1 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1233
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 244, !dbg !1235
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1235
  %4 = and i32 %3, 8, !dbg !1236
  %5 = icmp eq i32 %4, 0, !dbg !1237
  br i1 %5, label %39, label %6, !dbg !1238

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 280, !dbg !1239
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1239
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 268, !dbg !1240
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1240
  %11 = icmp eq i32 %8, %10, !dbg !1241
  %12 = add nsw i32 %10, 3
  %13 = icmp eq i32 %8, %12
  %14 = select i1 %11, i1 true, i1 %13, !dbg !1242
  br i1 %14, label %15, label %39, !dbg !1242

15:                                               ; preds = %6
  %16 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1243
  %17 = icmp eq i32 %16, 5, !dbg !1246
  %18 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1247
  br i1 %17, label %19, label %39, !dbg !1250

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 296, !dbg !1251
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 248, !dbg !1253
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1254
  %23 = getelementptr inbounds i32, ptr addrspace(271) %20, i32 %22, !dbg !1255
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1255
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 268, !dbg !1256
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1256
  %27 = add i32 %24, 4, !dbg !1257
  %28 = add i32 %27, %26, !dbg !1258
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 280, !dbg !1259
  store i32 %28, ptr addrspace(271) %29, align 4, !dbg !1260
  %30 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1261
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 28, !dbg !1262
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1262
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1261
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 264, !dbg !1263
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1263
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 280, !dbg !1264
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !1264
  tail call void @Voice_PlayWithSubtitle(ptr noundef %33, i32 noundef %35, i32 noundef %37) #7, !dbg !1265
  %38 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1247
  br label %39, !dbg !1266

39:                                               ; preds = %0, %19, %15, %6
  %40 = phi ptr addrspace(271) [ %1, %0 ], [ %38, %19 ], [ %18, %15 ], [ %1, %6 ], !dbg !1247
    #dbg_value(i32 0, !1232, !DIExpression(), !1267)
    #dbg_value(i32 poison, !1232, !DIExpression(), !1267)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 36, !dbg !1268
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1269
  tail call void @Flash_Advance(ptr noundef %42) #7, !dbg !1270
    #dbg_value(i32 poison, !1232, !DIExpression(), !1267)
  %43 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1271
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 244, !dbg !1273
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1273
  %46 = and i32 %45, 4, !dbg !1274
  %47 = icmp eq i32 %46, 0, !dbg !1275
  br i1 %47, label %48, label %57, !dbg !1276

48:                                               ; preds = %39
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 48, !dbg !1277
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1277
  %51 = and i32 %50, 2, !dbg !1278
  %52 = icmp eq i32 %51, 0, !dbg !1279
  br i1 %52, label %57, label %53, !dbg !1280

53:                                               ; preds = %48
  tail call void @MsgWin_Open() #7, !dbg !1281
  %54 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1283
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 244
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1285
  br label %57, !dbg !1286

57:                                               ; preds = %53, %48, %39
  %58 = phi i32 [ %56, %53 ], [ %45, %48 ], [ %45, %39 ], !dbg !1285
  %59 = phi ptr addrspace(271) [ %54, %53 ], [ %43, %48 ], [ %43, %39 ], !dbg !1283
  %60 = and i32 %58, 16, !dbg !1287
  %61 = icmp eq i32 %60, 0, !dbg !1288
  br i1 %61, label %81, label %62, !dbg !1289

62:                                               ; preds = %57
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 380, !dbg !1290
  %64 = load float, ptr addrspace(271) %63, align 4, !dbg !1292
  %65 = fadd float %64, 0x3FCDDDDDC0000000, !dbg !1293
  store float %65, ptr addrspace(271) %63, align 4, !dbg !1294
  %66 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1295
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 380, !dbg !1297
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1297
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 384, !dbg !1298
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !1298
  %71 = fcmp ult float %68, %70, !dbg !1299
  br i1 %71, label %81, label %72, !dbg !1300

72:                                               ; preds = %62
  store float %70, ptr addrspace(271) %67, align 4, !dbg !1301
  %73 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1303
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 244, !dbg !1304
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1305
  %76 = and i32 %75, -17, !dbg !1306
  store i32 %76, ptr addrspace(271) %74, align 4, !dbg !1307
  %77 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1308
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 244, !dbg !1309
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1310
  %80 = or i32 %79, 32, !dbg !1311
  store i32 %80, ptr addrspace(271) %78, align 4, !dbg !1312
  br label %81, !dbg !1313

81:                                               ; preds = %62, %72, %57
  ret void, !dbg !1314
}

; Function Attrs: noimplicitfloat
declare !dbg !1315 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1318 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1321 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1322 dso_local void @MsgWin_Open() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_PlateGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !1323 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1333
    #dbg_assign(i1 poison, !1330, !DIExpression(), !1333, ptr %4, !DIExpression(), !1334)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1335
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1335, ptr %5, !DIExpression(), !1334)
    #dbg_value(i32 %0, !1327, !DIExpression(), !1334)
    #dbg_value(i32 %1, !1328, !DIExpression(), !1334)
    #dbg_value(ptr %2, !1329, !DIExpression(), !1334)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1336
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1337
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1334)
  %6 = icmp eq i32 %1, 0, !dbg !1338
  br i1 %6, label %7, label %19, !dbg !1340

7:                                                ; preds = %3
  %8 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1341
    #dbg_value(!DIArgList(ptr addrspace(271) %8, i32 %0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1334)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 36, !dbg !1342
    #dbg_value(!DIArgList(ptr addrspace(271) %9, i32 %0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1334)
  %10 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %9, i32 %0, !dbg !1343
    #dbg_value(ptr addrspace(271) %10, !1332, !DIExpression(), !1334)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 248, !dbg !1344
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1346
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 364, !dbg !1347
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1347
  %15 = add i32 %12, 1, !dbg !1348
  %16 = sub i32 %15, %14, !dbg !1349
  %17 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.11, i32 noundef %16) #7, !dbg !1350
  %18 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1351
  call void @Flash_FindLabel(ptr noundef %18, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !1352
  call void @Flash_ClipGotoLabel(ptr noundef %18, ptr noundef nonnull %4, ptr noundef %2) #7, !dbg !1353
  br label %19, !dbg !1354

19:                                               ; preds = %7, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1355
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1355
  ret void, !dbg !1356
}

; Function Attrs: noimplicitfloat
declare !dbg !1357 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #2 !dbg !1360 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1365
    #dbg_assign(i1 poison, !1330, !DIExpression(), !1365, ptr %2, !DIExpression(), !1366)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1372
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1373
    #dbg_assign(i1 poison, !1330, !DIExpression(), !1373, ptr %4, !DIExpression(), !1374)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1380
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1381
    #dbg_assign(i1 poison, !1330, !DIExpression(), !1381, ptr %6, !DIExpression(), !1382)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1387
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1388
    #dbg_assign(i1 poison, !1330, !DIExpression(), !1388, ptr %8, !DIExpression(), !1389)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1391
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1392
    #dbg_assign(i1 poison, !1330, !DIExpression(), !1392, ptr %10, !DIExpression(), !1393)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1397
    #dbg_value(ptr %0, !1364, !DIExpression(), !1398)
  %12 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1399
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 44, !dbg !1401
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1401
  %15 = and i32 %14, 2, !dbg !1402
  %16 = icmp eq i32 %15, 0, !dbg !1403
  br i1 %16, label %331, label %17, !dbg !1404

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 244, !dbg !1405
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1405
  %20 = and i32 %19, 4, !dbg !1406
  %21 = icmp eq i32 %20, 0, !dbg !1407
  br i1 %21, label %22, label %37, !dbg !1408

22:                                               ; preds = %17
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1397, ptr %11, !DIExpression(), !1393)
    #dbg_value(i32 0, !1327, !DIExpression(), !1393)
    #dbg_value(i32 0, !1328, !DIExpression(), !1393)
    #dbg_value(ptr @.str.16, !1329, !DIExpression(), !1393)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !1409
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !1410
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1393)
    #dbg_value(!DIArgList(ptr addrspace(271) %12, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1393)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 36, !dbg !1411
    #dbg_value(!DIArgList(ptr addrspace(271) %23, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1393)
    #dbg_value(ptr addrspace(271) %23, !1332, !DIExpression(), !1393)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 248, !dbg !1412
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1413
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 364, !dbg !1414
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1414
  %28 = add i32 %25, 1, !dbg !1415
  %29 = sub i32 %28, %27, !dbg !1416
  %30 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.11, i32 noundef %29) #7, !dbg !1417
  %31 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !1418
  call void @Flash_FindLabel(ptr noundef %31, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #7, !dbg !1419
  call void @Flash_ClipGotoLabel(ptr noundef %31, ptr noundef nonnull %10, ptr noundef nonnull @.str.16) #7, !dbg !1420
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !1421
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !1421
  %32 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1422
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 244, !dbg !1423
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1424
  %35 = or i32 %34, 4, !dbg !1425
  store i32 %35, ptr addrspace(271) %33, align 4, !dbg !1426
  %36 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1427
  br label %37, !dbg !1428

37:                                               ; preds = %22, %17
  %38 = phi ptr addrspace(271) [ %36, %22 ], [ %12, %17 ], !dbg !1427
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 260, !dbg !1429
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1430
  switch i32 %40, label %331 [
    i32 0, label %41
    i32 1, label %280
  ], !dbg !1431

41:                                               ; preds = %37
  %42 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1432
  %43 = and i32 %42, 1, !dbg !1433
  %44 = icmp eq i32 %43, 0, !dbg !1434
  br i1 %44, label %147, label %45, !dbg !1435

45:                                               ; preds = %41
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 292, !dbg !1436
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !1437
  %47 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1438
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 248, !dbg !1439
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 260, !dbg !1440
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1440
  %51 = getelementptr inbounds i32, ptr addrspace(271) %48, i32 %50, !dbg !1438
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1438
  %53 = icmp sgt i32 %52, 0, !dbg !1441
  br i1 %53, label %54, label %331, !dbg !1442

54:                                               ; preds = %45
  %55 = getelementptr i8, ptr addrspace(271) %47, i32 292, !dbg !1443
  %56 = getelementptr i32, ptr addrspace(271) %55, i32 %52, !dbg !1443
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1443
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 376, !dbg !1444
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1444
  %60 = icmp eq i32 %57, %59, !dbg !1445
  br i1 %60, label %331, label %61, !dbg !1446

61:                                               ; preds = %54
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1391, ptr %9, !DIExpression(), !1389)
    #dbg_value(i32 0, !1327, !DIExpression(), !1389)
    #dbg_value(i32 0, !1328, !DIExpression(), !1389)
    #dbg_value(ptr @.str.17, !1329, !DIExpression(), !1389)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !1447
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !1448
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1389)
    #dbg_value(!DIArgList(ptr addrspace(271) %47, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1389)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 36, !dbg !1449
    #dbg_value(!DIArgList(ptr addrspace(271) %62, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1389)
    #dbg_value(ptr addrspace(271) %62, !1332, !DIExpression(), !1389)
  %63 = load i32, ptr addrspace(271) %48, align 4, !dbg !1450
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 364, !dbg !1451
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1451
  %66 = add i32 %63, 1, !dbg !1452
  %67 = sub i32 %66, %65, !dbg !1453
  %68 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.11, i32 noundef %67) #7, !dbg !1454
  %69 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !1455
  call void @Flash_FindLabel(ptr noundef %69, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #7, !dbg !1456
  call void @Flash_ClipGotoLabel(ptr noundef %69, ptr noundef nonnull %8, ptr noundef nonnull @.str.17) #7, !dbg !1457
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !1458
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !1458
  %70 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1459
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 248, !dbg !1460
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 260, !dbg !1461
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1461
  %74 = getelementptr inbounds i32, ptr addrspace(271) %71, i32 %73, !dbg !1459
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1462
  %76 = add nsw i32 %75, -1, !dbg !1463
  store i32 %76, ptr addrspace(271) %74, align 4, !dbg !1464
  %77 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1465
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 248, !dbg !1467
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 260, !dbg !1468
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1468
  %81 = getelementptr inbounds i32, ptr addrspace(271) %78, i32 %80, !dbg !1465
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !1465
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 364, !dbg !1469
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !1469
  %85 = icmp slt i32 %82, %84, !dbg !1470
  br i1 %85, label %86, label %104, !dbg !1471

86:                                               ; preds = %61
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 36, !dbg !1472
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !1474
  call void @Flash_GotoLabel(ptr noundef %88, ptr noundef nonnull @.str.18, i32 noundef 1) #7, !dbg !1475
  %89 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1476
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 368, !dbg !1477
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !1478
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 372, !dbg !1479
  store i32 %91, ptr addrspace(271) %92, align 4, !dbg !1480
  %93 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1481
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 364, !dbg !1482
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1483
  %96 = add nsw i32 %95, -1, !dbg !1484
  store i32 %96, ptr addrspace(271) %94, align 4, !dbg !1485
  %97 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1486
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 368, !dbg !1487
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1488
  %100 = add nsw i32 %99, -1, !dbg !1489
  store i32 %100, ptr addrspace(271) %98, align 4, !dbg !1490
  %101 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1491
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 364
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !1492
  br label %104, !dbg !1493

104:                                              ; preds = %86, %61
  %105 = phi i32 [ %103, %86 ], [ %84, %61 ], !dbg !1492
  %106 = phi ptr addrspace(271) [ %101, %86 ], [ %77, %61 ], !dbg !1491
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1387, ptr %7, !DIExpression(), !1382)
    #dbg_value(i32 0, !1327, !DIExpression(), !1382)
    #dbg_value(i32 0, !1328, !DIExpression(), !1382)
    #dbg_value(ptr @.str.16, !1329, !DIExpression(), !1382)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !1494
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !1495
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1382)
    #dbg_value(!DIArgList(ptr addrspace(271) %106, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1382)
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 36, !dbg !1496
    #dbg_value(!DIArgList(ptr addrspace(271) %107, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1382)
    #dbg_value(ptr addrspace(271) %107, !1332, !DIExpression(), !1382)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 248, !dbg !1497
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1498
  %110 = add i32 %109, 1, !dbg !1499
  %111 = sub i32 %110, %105, !dbg !1500
  %112 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.11, i32 noundef %111) #7, !dbg !1501
  %113 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !1502
  call void @Flash_FindLabel(ptr noundef %113, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #7, !dbg !1503
  call void @Flash_ClipGotoLabel(ptr noundef %113, ptr noundef nonnull %6, ptr noundef nonnull @.str.16) #7, !dbg !1504
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !1505
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !1505
  %114 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1506
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 296, !dbg !1507
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 248, !dbg !1508
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1509
  %118 = getelementptr inbounds i32, ptr addrspace(271) %115, i32 %117, !dbg !1510
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1510
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 268, !dbg !1511
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1511
  %122 = add i32 %119, 4, !dbg !1512
  %123 = add i32 %122, %121, !dbg !1513
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 280, !dbg !1514
  store i32 %123, ptr addrspace(271) %124, align 4, !dbg !1515
  %125 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1516
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 28, !dbg !1517
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !1517
  %128 = addrspacecast ptr addrspace(271) %127 to ptr, !dbg !1516
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 264, !dbg !1518
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1518
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 280, !dbg !1519
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !1519
  call void @Voice_PlayWithSubtitle(ptr noundef %128, i32 noundef %130, i32 noundef %132) #7, !dbg !1520
  %133 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1521
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 244, !dbg !1523
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !1523
  %136 = and i32 %135, 128, !dbg !1524
  %137 = icmp eq i32 %136, 0, !dbg !1525
  br i1 %137, label %140, label %138, !dbg !1526

138:                                              ; preds = %104
  %139 = and i32 %135, -129, !dbg !1527
  store i32 %139, ptr addrspace(271) %134, align 4, !dbg !1528
  br label %142, !dbg !1529

140:                                              ; preds = %104
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 396, !dbg !1530
  store i32 5, ptr addrspace(271) %141, align 4, !dbg !1531
  br label %142

142:                                              ; preds = %138, %140
  %143 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1532
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 244, !dbg !1533
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1534
  %146 = or i32 %145, 64, !dbg !1535
  store i32 %146, ptr addrspace(271) %144, align 4, !dbg !1536
  br label %328, !dbg !1537

147:                                              ; preds = %41
  %148 = and i32 %42, 2, !dbg !1538
  %149 = icmp eq i32 %148, 0, !dbg !1539
  br i1 %149, label %235, label %150, !dbg !1540

150:                                              ; preds = %147
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 292, !dbg !1541
  store i32 0, ptr addrspace(271) %151, align 4, !dbg !1543
  %152 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1544
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 248, !dbg !1546
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 260, !dbg !1547
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1547
  %156 = getelementptr inbounds i32, ptr addrspace(271) %153, i32 %155, !dbg !1544
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !1544
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 360, !dbg !1548
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1548
  %160 = add nsw i32 %159, -1, !dbg !1549
  %161 = icmp slt i32 %157, %160, !dbg !1550
  br i1 %161, label %162, label %331, !dbg !1551

162:                                              ; preds = %150
  %163 = getelementptr i8, ptr addrspace(271) %152, i32 300, !dbg !1552
  %164 = getelementptr i32, ptr addrspace(271) %163, i32 %157, !dbg !1552
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1552
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 376, !dbg !1553
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1553
  %168 = icmp eq i32 %165, %167, !dbg !1554
  br i1 %168, label %331, label %169, !dbg !1555

169:                                              ; preds = %162
  call void @ModeMenu_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.17) #8, !dbg !1556
  %170 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1558
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 248, !dbg !1559
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 260, !dbg !1560
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !1560
  %174 = getelementptr inbounds i32, ptr addrspace(271) %171, i32 %173, !dbg !1558
  %175 = load i32, ptr addrspace(271) %174, align 4, !dbg !1561
  %176 = add nsw i32 %175, 1, !dbg !1562
  store i32 %176, ptr addrspace(271) %174, align 4, !dbg !1563
  %177 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1564
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 248, !dbg !1566
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 260, !dbg !1567
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !1567
  %181 = getelementptr inbounds i32, ptr addrspace(271) %178, i32 %180, !dbg !1564
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !1564
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 368, !dbg !1568
  %184 = load i32, ptr addrspace(271) %183, align 4, !dbg !1568
  %185 = icmp sgt i32 %182, %184, !dbg !1569
  br i1 %185, label %186, label %201, !dbg !1570

186:                                              ; preds = %169
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 36, !dbg !1571
  %188 = addrspacecast ptr addrspace(271) %187 to ptr, !dbg !1573
  call void @Flash_GotoLabel(ptr noundef %188, ptr noundef nonnull @.str.19, i32 noundef 1) #7, !dbg !1574
  %189 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1575
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 364, !dbg !1576
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !1577
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 372, !dbg !1578
  store i32 %191, ptr addrspace(271) %192, align 4, !dbg !1579
  %193 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1580
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 364, !dbg !1581
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !1582
  %196 = add nsw i32 %195, 1, !dbg !1583
  store i32 %196, ptr addrspace(271) %194, align 4, !dbg !1584
  %197 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1585
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 368, !dbg !1586
  %199 = load i32, ptr addrspace(271) %198, align 4, !dbg !1587
  %200 = add nsw i32 %199, 1, !dbg !1588
  store i32 %200, ptr addrspace(271) %198, align 4, !dbg !1589
  br label %201, !dbg !1590

201:                                              ; preds = %186, %169
  call void @ModeMenu_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.16) #8, !dbg !1591
  %202 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1592
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 296, !dbg !1593
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 248, !dbg !1594
  %205 = load i32, ptr addrspace(271) %204, align 4, !dbg !1595
  %206 = getelementptr inbounds i32, ptr addrspace(271) %203, i32 %205, !dbg !1596
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !1596
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 268, !dbg !1597
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !1597
  %210 = add i32 %207, 4, !dbg !1598
  %211 = add i32 %210, %209, !dbg !1599
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 280, !dbg !1600
  store i32 %211, ptr addrspace(271) %212, align 4, !dbg !1601
  %213 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1602
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 28, !dbg !1603
  %215 = load ptr addrspace(271), ptr addrspace(271) %214, align 4, !dbg !1603
  %216 = addrspacecast ptr addrspace(271) %215 to ptr, !dbg !1602
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 264, !dbg !1604
  %218 = load i32, ptr addrspace(271) %217, align 4, !dbg !1604
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 280, !dbg !1605
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1605
  call void @Voice_PlayWithSubtitle(ptr noundef %216, i32 noundef %218, i32 noundef %220) #7, !dbg !1606
  %221 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1607
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 244, !dbg !1609
  %223 = load i32, ptr addrspace(271) %222, align 4, !dbg !1609
  %224 = and i32 %223, 128, !dbg !1610
  %225 = icmp eq i32 %224, 0, !dbg !1611
  br i1 %225, label %228, label %226, !dbg !1612

226:                                              ; preds = %201
  %227 = and i32 %223, -129, !dbg !1613
  store i32 %227, ptr addrspace(271) %222, align 4, !dbg !1614
  br label %230, !dbg !1615

228:                                              ; preds = %201
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 396, !dbg !1616
  store i32 5, ptr addrspace(271) %229, align 4, !dbg !1617
  br label %230

230:                                              ; preds = %226, %228
  %231 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1618
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 244, !dbg !1619
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !1620
  %234 = or i32 %233, 64, !dbg !1621
  store i32 %234, ptr addrspace(271) %232, align 4, !dbg !1622
  br label %328, !dbg !1623

235:                                              ; preds = %147
  %236 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1624
  %237 = and i32 %236, 512, !dbg !1625
  %238 = icmp eq i32 %237, 0, !dbg !1626
  br i1 %238, label %275, label %239, !dbg !1627

239:                                              ; preds = %235
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 292, !dbg !1628
  store i32 0, ptr addrspace(271) %240, align 4, !dbg !1629
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1380, ptr %5, !DIExpression(), !1374)
    #dbg_value(i32 0, !1327, !DIExpression(), !1374)
    #dbg_value(i32 0, !1328, !DIExpression(), !1374)
    #dbg_value(ptr @.str.20, !1329, !DIExpression(), !1374)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1630
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1631
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1374)
  %241 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1632
    #dbg_value(!DIArgList(ptr addrspace(271) %241, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1374)
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 36, !dbg !1633
    #dbg_value(!DIArgList(ptr addrspace(271) %242, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1374)
    #dbg_value(ptr addrspace(271) %242, !1332, !DIExpression(), !1374)
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 248, !dbg !1634
  %244 = load i32, ptr addrspace(271) %243, align 4, !dbg !1635
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 364, !dbg !1636
  %246 = load i32, ptr addrspace(271) %245, align 4, !dbg !1636
  %247 = add i32 %244, 1, !dbg !1637
  %248 = sub i32 %247, %246, !dbg !1638
  %249 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.11, i32 noundef %248) #7, !dbg !1639
  %250 = addrspacecast ptr addrspace(271) %242 to ptr, !dbg !1640
  call void @Flash_FindLabel(ptr noundef %250, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #7, !dbg !1641
  call void @Flash_ClipGotoLabel(ptr noundef %250, ptr noundef nonnull %4, ptr noundef nonnull @.str.20) #7, !dbg !1642
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1643
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1643
  %251 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1644
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 276, !dbg !1645
  store i32 1, ptr addrspace(271) %252, align 4, !dbg !1646
  %253 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1647
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 380, !dbg !1648
  store float 0.000000e+00, ptr addrspace(271) %254, align 4, !dbg !1649
  %255 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1650
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 824, !dbg !1651
  %257 = load ptr addrspace(271), ptr addrspace(271) %256, align 4, !dbg !1651
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 296, !dbg !1652
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 248, !dbg !1653
  %260 = load i32, ptr addrspace(271) %259, align 4, !dbg !1654
  %261 = getelementptr inbounds i32, ptr addrspace(271) %258, i32 %260, !dbg !1655
  %262 = load i32, ptr addrspace(271) %261, align 4, !dbg !1655
  %263 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %257, i32 %262, !dbg !1650
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !1656
  %265 = sitofp i32 %264 to float, !dbg !1650
  %266 = fmul float %265, 4.000000e+01, !dbg !1657
  %267 = fadd float %266, 1.600000e+02, !dbg !1658
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 384, !dbg !1659
  store float %267, ptr addrspace(271) %268, align 4, !dbg !1660
  %269 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1661
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 244, !dbg !1662
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !1663
  %272 = and i32 %271, -33, !dbg !1664
  store i32 %272, ptr addrspace(271) %270, align 4, !dbg !1665
  %273 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1666
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 260, !dbg !1667
  store i32 1, ptr addrspace(271) %274, align 4, !dbg !1668
  br label %328, !dbg !1669

275:                                              ; preds = %235
  %276 = and i32 %236, 1024, !dbg !1670
  %277 = icmp eq i32 %276, 0, !dbg !1672
  br i1 %277, label %331, label %278, !dbg !1673

278:                                              ; preds = %275
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 292, !dbg !1674
  store i32 0, ptr addrspace(271) %279, align 4, !dbg !1676
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1677
  store i32 0, ptr %0, align 4, !dbg !1678
  br label %328, !dbg !1679

280:                                              ; preds = %37
  %281 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1680
  %282 = and i32 %281, 4608, !dbg !1681
  %283 = icmp eq i32 %282, 0, !dbg !1682
  br i1 %283, label %294, label %284, !dbg !1683

284:                                              ; preds = %280
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 244, !dbg !1684
  %286 = load i32, ptr addrspace(271) %285, align 4, !dbg !1686
  %287 = or i32 %286, 1, !dbg !1687
  store i32 %287, ptr addrspace(271) %285, align 4, !dbg !1688
  %288 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1689
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 244, !dbg !1690
  %290 = load i32, ptr addrspace(271) %289, align 4, !dbg !1691
  %291 = or i32 %290, 2, !dbg !1692
  store i32 %291, ptr addrspace(271) %289, align 4, !dbg !1693
  %292 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1694
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 256, !dbg !1695
  store i32 15, ptr addrspace(271) %293, align 4, !dbg !1696
  br label %328, !dbg !1697

294:                                              ; preds = %280
  %295 = and i32 %281, 1024, !dbg !1698
  %296 = icmp eq i32 %295, 0, !dbg !1699
  br i1 %296, label %331, label %297, !dbg !1700

297:                                              ; preds = %294
    #dbg_assign(i1 poison, !1331, !DIExpression(), !1372, ptr %3, !DIExpression(), !1366)
    #dbg_value(i32 0, !1327, !DIExpression(), !1366)
    #dbg_value(i32 0, !1328, !DIExpression(), !1366)
    #dbg_value(ptr @.str.16, !1329, !DIExpression(), !1366)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1701
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1702
    #dbg_value(!DIArgList(ptr addrspace(271) poison, i32 poison), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1366)
    #dbg_value(!DIArgList(ptr addrspace(271) %38, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_plus_uconst, 36, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1366)
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 36, !dbg !1703
    #dbg_value(!DIArgList(ptr addrspace(271) %298, i32 0), !1332, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_constu, 44, DW_OP_mul, DW_OP_plus, DW_OP_stack_value), !1366)
    #dbg_value(ptr addrspace(271) %298, !1332, !DIExpression(), !1366)
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 248, !dbg !1704
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !1705
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 364, !dbg !1706
  %302 = load i32, ptr addrspace(271) %301, align 4, !dbg !1706
  %303 = add i32 %300, 1, !dbg !1707
  %304 = sub i32 %303, %302, !dbg !1708
  %305 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef %304) #7, !dbg !1709
  %306 = addrspacecast ptr addrspace(271) %298 to ptr, !dbg !1710
  call void @Flash_FindLabel(ptr noundef %306, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #7, !dbg !1711
  call void @Flash_ClipGotoLabel(ptr noundef %306, ptr noundef nonnull %2, ptr noundef nonnull @.str.16) #7, !dbg !1712
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1713
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1713
  %307 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1714
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 36, !dbg !1715
  %309 = addrspacecast ptr addrspace(271) %308 to ptr, !dbg !1716
  call void @Flash_GotoLabel(ptr noundef %309, ptr noundef nonnull @.str.21, i32 noundef 1) #7, !dbg !1717
  call void @MsgWin_Open() #7, !dbg !1718
  %310 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1719
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 248, !dbg !1720
  %312 = load i32, ptr addrspace(271) %311, align 4, !dbg !1719
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 268, !dbg !1721
  %314 = load i32, ptr addrspace(271) %313, align 4, !dbg !1721
  %315 = add i32 %312, 4, !dbg !1722
  %316 = add i32 %315, %314, !dbg !1723
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 280, !dbg !1724
  store i32 %316, ptr addrspace(271) %317, align 4, !dbg !1725
  %318 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1726
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 28, !dbg !1727
  %320 = load ptr addrspace(271), ptr addrspace(271) %319, align 4, !dbg !1727
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !1726
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 264, !dbg !1728
  %323 = load i32, ptr addrspace(271) %322, align 4, !dbg !1728
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 280, !dbg !1729
  %325 = load i32, ptr addrspace(271) %324, align 4, !dbg !1729
  call void @Voice_PlayWithSubtitle(ptr noundef %321, i32 noundef %323, i32 noundef %325) #7, !dbg !1730
  %326 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1731
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 260, !dbg !1732
  store i32 0, ptr addrspace(271) %327, align 4, !dbg !1733
  br label %328, !dbg !1734

328:                                              ; preds = %230, %278, %239, %142, %297, %284
  %329 = phi i32 [ 1, %284 ], [ 2, %297 ], [ 0, %142 ], [ 1, %239 ], [ 2, %278 ], [ 0, %230 ]
  %330 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef %329) #7, !dbg !1735
  br label %331, !dbg !1736

331:                                              ; preds = %328, %294, %54, %45, %275, %150, %162, %1, %37
  ret void, !dbg !1736
}

; Function Attrs: noimplicitfloat
declare !dbg !1737 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1740 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1743 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @ModeMenu_UpdateStep() local_unnamed_addr #2 !dbg !1746 {
  %1 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1747
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 276, !dbg !1749
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1749
  switch i32 %3, label %186 [
    i32 101, label %175
    i32 1, label %4
    i32 2, label %21
    i32 3, label %39
    i32 4, label %46
    i32 51, label %47
    i32 52, label %55
    i32 53, label %68
    i32 54, label %107
    i32 55, label %174
  ], !dbg !1750

4:                                                ; preds = %0
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 268, !dbg !1751
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1751
  %7 = add nsw i32 %6, 1, !dbg !1753
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 280, !dbg !1754
  store i32 %7, ptr addrspace(271) %8, align 4, !dbg !1755
  %9 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1756
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !1757
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1757
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1756
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 264, !dbg !1758
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1758
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 280, !dbg !1759
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !1759
  tail call void @Voice_PlayWithSubtitle(ptr noundef %12, i32 noundef %14, i32 noundef %16) #7, !dbg !1760
  %17 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1761
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 276, !dbg !1762
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1763
  %20 = add nsw i32 %19, 1, !dbg !1764
  store i32 %20, ptr addrspace(271) %18, align 4, !dbg !1765
  br label %186, !dbg !1766

21:                                               ; preds = %0
  %22 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1767
  %23 = icmp eq i32 %22, 5, !dbg !1769
  br i1 %23, label %24, label %29, !dbg !1770

24:                                               ; preds = %21
  %25 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1771
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 276, !dbg !1773
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1774
  %28 = add nsw i32 %27, 1, !dbg !1775
  store i32 %28, ptr addrspace(271) %26, align 4, !dbg !1776
  br label %186, !dbg !1777

29:                                               ; preds = %21
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1778
  %31 = and i32 %30, 512, !dbg !1780
  %32 = icmp eq i32 %31, 0, !dbg !1781
  br i1 %32, label %186, label %33, !dbg !1782

33:                                               ; preds = %29
  %34 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1783
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 276, !dbg !1785
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1786
  %37 = add nsw i32 %36, 1, !dbg !1787
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !1788
  tail call void @Voice_StopWithLip() #7, !dbg !1789
  %38 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1790
  br label %186, !dbg !1791

39:                                               ; preds = %0
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !1792
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1793
  tail call void @Flash_GotoLabel(ptr noundef %41, ptr noundef nonnull @.str.22, i32 noundef 1) #7, !dbg !1794
  tail call void @MsgWin_Close() #7, !dbg !1795
  %42 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1796
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 276, !dbg !1797
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1798
  %45 = add nsw i32 %44, 1, !dbg !1799
  store i32 %45, ptr addrspace(271) %43, align 4, !dbg !1800
  br label %186, !dbg !1801

46:                                               ; preds = %0
  store i32 51, ptr addrspace(271) %2, align 4, !dbg !1802
  br label %186, !dbg !1803

47:                                               ; preds = %0
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 388, !dbg !1804
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !1805
  %49 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1806
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 392, !dbg !1807
  store i32 0, ptr addrspace(271) %50, align 4, !dbg !1808
  %51 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1809
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 276, !dbg !1810
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !1811
  %54 = add nsw i32 %53, 1, !dbg !1812
  store i32 %54, ptr addrspace(271) %52, align 4, !dbg !1813
  br label %186, !dbg !1814

55:                                               ; preds = %0
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 48, !dbg !1815
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !1815
  %58 = and i32 %57, 1, !dbg !1817
  %59 = icmp eq i32 %58, 0, !dbg !1818
  br i1 %59, label %186, label %60, !dbg !1819

60:                                               ; preds = %55
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 244, !dbg !1820
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1822
  %63 = or i32 %62, 16, !dbg !1823
  store i32 %63, ptr addrspace(271) %61, align 4, !dbg !1824
  %64 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1825
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 276, !dbg !1826
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1827
  %67 = add nsw i32 %66, 1, !dbg !1828
  store i32 %67, ptr addrspace(271) %65, align 4, !dbg !1829
  br label %186, !dbg !1830

68:                                               ; preds = %0
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 824, !dbg !1831
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !1831
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 296, !dbg !1833
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 248, !dbg !1834
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1835
  %74 = getelementptr inbounds i32, ptr addrspace(271) %71, i32 %73, !dbg !1836
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !1836
  %76 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %70, i32 %75, !dbg !1837
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 8, !dbg !1838
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 392, !dbg !1839
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1839
  %80 = getelementptr inbounds i32, ptr addrspace(271) %77, i32 %79, !dbg !1837
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1837
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 388, !dbg !1840
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1841
  %84 = add nsw i32 %83, 1, !dbg !1842
  store i32 %84, ptr addrspace(271) %82, align 4, !dbg !1843
  %85 = icmp sgt i32 %81, %83, !dbg !1844
  br i1 %85, label %186, label %86, !dbg !1845

86:                                               ; preds = %68
  %87 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1846
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 824, !dbg !1848
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !1848
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 296, !dbg !1849
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 248, !dbg !1850
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !1851
  %93 = getelementptr inbounds i32, ptr addrspace(271) %90, i32 %92, !dbg !1852
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !1852
  %95 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %89, i32 %94, !dbg !1846
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !1853
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1853
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 392, !dbg !1854
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1854
  %100 = add nsw i32 %99, %97, !dbg !1855
  tail call void @Voice_PlayWithSubtitle(ptr noundef null, i32 noundef 33974, i32 noundef %100) #7, !dbg !1856
  %101 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1857
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 388, !dbg !1858
  store i32 0, ptr addrspace(271) %102, align 4, !dbg !1859
  %103 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1860
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 276, !dbg !1861
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1862
  %106 = add nsw i32 %105, 1, !dbg !1863
  store i32 %106, ptr addrspace(271) %104, align 4, !dbg !1864
  br label %186, !dbg !1865

107:                                              ; preds = %0
  %108 = tail call i32 @Voice_GetStat(i32 noundef 0) #7, !dbg !1866
  %109 = icmp eq i32 %108, 5, !dbg !1868
  br i1 %109, label %110, label %132, !dbg !1869

110:                                              ; preds = %107
  %111 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1870
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 824, !dbg !1873
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1873
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 296, !dbg !1874
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 248, !dbg !1875
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1876
  %117 = getelementptr inbounds i32, ptr addrspace(271) %114, i32 %116, !dbg !1877
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1877
  %119 = getelementptr inbounds %struct.ModeMenuDescr, ptr addrspace(271) %113, i32 %118, !dbg !1870
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1878
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 392, !dbg !1879
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1880
  %123 = add nsw i32 %122, 1, !dbg !1881
  store i32 %123, ptr addrspace(271) %121, align 4, !dbg !1882
  %124 = icmp sgt i32 %120, %123, !dbg !1883
  %125 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1884
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 276, !dbg !1884
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !1884
  br i1 %124, label %130, label %128, !dbg !1885

128:                                              ; preds = %110
  %129 = add nsw i32 %127, 1, !dbg !1886
  store i32 %129, ptr addrspace(271) %126, align 4, !dbg !1888
  br label %186, !dbg !1889

130:                                              ; preds = %110
  %131 = add nsw i32 %127, -1, !dbg !1890
  store i32 %131, ptr addrspace(271) %126, align 4, !dbg !1892
  br label %186

132:                                              ; preds = %107
  %133 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1893
  %134 = and i32 %133, 4096, !dbg !1895
  %135 = icmp eq i32 %134, 0, !dbg !1896
  br i1 %135, label %140, label %136, !dbg !1897

136:                                              ; preds = %132
  %137 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1898
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 276, !dbg !1900
  store i32 101, ptr addrspace(271) %138, align 4, !dbg !1901
  %139 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #7, !dbg !1902
  br label %186, !dbg !1903

140:                                              ; preds = %132
  %141 = and i32 %133, 1024, !dbg !1904
  %142 = icmp eq i32 %141, 0, !dbg !1906
  br i1 %142, label %186, label %143, !dbg !1907

143:                                              ; preds = %140
  tail call void @ModeMenu_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.16) #8, !dbg !1908
  %144 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1910
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 36, !dbg !1911
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !1912
  tail call void @Flash_GotoLabel(ptr noundef %146, ptr noundef nonnull @.str.21, i32 noundef 1) #7, !dbg !1913
  tail call void @MsgWin_Open() #7, !dbg !1914
  %147 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1915
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 248, !dbg !1916
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1915
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 268, !dbg !1917
  %151 = load i32, ptr addrspace(271) %150, align 4, !dbg !1917
  %152 = add i32 %149, 4, !dbg !1918
  %153 = add i32 %152, %151, !dbg !1919
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 280, !dbg !1920
  store i32 %153, ptr addrspace(271) %154, align 4, !dbg !1921
  %155 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1922
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 28, !dbg !1923
  %157 = load ptr addrspace(271), ptr addrspace(271) %156, align 4, !dbg !1923
  %158 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !1922
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 264, !dbg !1924
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !1924
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 280, !dbg !1925
  %162 = load i32, ptr addrspace(271) %161, align 4, !dbg !1925
  tail call void @Voice_PlayWithSubtitle(ptr noundef %158, i32 noundef %160, i32 noundef %162) #7, !dbg !1926
  %163 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1927
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 388, !dbg !1928
  store i32 0, ptr addrspace(271) %164, align 4, !dbg !1929
  %165 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1930
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 392, !dbg !1931
  store i32 0, ptr addrspace(271) %166, align 4, !dbg !1932
  %167 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1933
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 276, !dbg !1934
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1935
  %170 = add nsw i32 %169, 1, !dbg !1936
  store i32 %170, ptr addrspace(271) %168, align 4, !dbg !1937
  %171 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1938
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 260, !dbg !1939
  store i32 0, ptr addrspace(271) %172, align 4, !dbg !1940
  %173 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #7, !dbg !1941
  br label %186, !dbg !1942

174:                                              ; preds = %0
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1943
  br label %186, !dbg !1944

175:                                              ; preds = %0
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !1945
  %176 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1946
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 244, !dbg !1947
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !1948
  %179 = or i32 %178, 1, !dbg !1949
  store i32 %179, ptr addrspace(271) %177, align 4, !dbg !1950
  %180 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1951
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 244, !dbg !1952
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !1953
  %183 = or i32 %182, 2, !dbg !1954
  store i32 %183, ptr addrspace(271) %181, align 4, !dbg !1955
  %184 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !1956
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 256, !dbg !1957
  store i32 15, ptr addrspace(271) %185, align 4, !dbg !1958
  br label %186, !dbg !1959

186:                                              ; preds = %0, %130, %128, %140, %143, %136, %68, %86, %55, %60, %24, %33, %29, %175, %174, %47, %46, %39, %4
  ret void, !dbg !1960
}

; Function Attrs: noimplicitfloat
declare !dbg !1961 dso_local void @Voice_StopWithLip() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1962 dso_local void @MsgWin_Close() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @ModeMenu_Run(i32 noundef %0) local_unnamed_addr #2 !dbg !1963 {
  %2 = alloca i32, align 4, !DIAssignID !1974
    #dbg_assign(i1 poison, !1966, !DIExpression(), !1974, ptr %2, !DIExpression(), !1975)
    #dbg_value(i32 %0, !1965, !DIExpression(), !1975)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1976
  store i32 1, ptr %2, align 4, !dbg !1977, !DIAssignID !1978
    #dbg_assign(i32 1, !1966, !DIExpression(), !1978, ptr %2, !DIExpression(), !1975)
  tail call void @ModeMenu_Init(i32 noundef %0) #8, !dbg !1979
  %3 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1980
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !1982
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1982
  %6 = icmp eq i32 %5, 6, !dbg !1983
  br i1 %6, label %7, label %8, !dbg !1984

7:                                                ; preds = %1
  tail call void @ColorFade_StartIn(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 20) #7, !dbg !1985
  br label %9, !dbg !1987

8:                                                ; preds = %1
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !1988
  br label %9

9:                                                ; preds = %8, %7
  br label %10, !dbg !1990

10:                                               ; preds = %108, %9
  tail call void @Gfx_BeginFrame() #7, !dbg !1992
  tail call void @ModeMenu_UpdateImage() #8, !dbg !1993
  tail call void @Pad_Update() #7, !dbg !1994
  tail call void @Snd_Update() #7, !dbg !1995
  tail call void @ColorFade_Update() #7, !dbg !1996
  %11 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1997
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 20, !dbg !1998
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1998
  %14 = and i32 %13, 256, !dbg !1999
  %15 = icmp eq i32 %14, 0, !dbg !2000
  br i1 %15, label %16, label %17, !dbg !1990

16:                                               ; preds = %10
  tail call void @ModeMenu_Update() #8, !dbg !2001
  tail call void @ModeMenu_UpdateStep() #8, !dbg !2003
  br label %17, !dbg !2004

17:                                               ; preds = %16, %10
  tail call void @ModeMenu_Draw() #8, !dbg !2005
  tail call void @ColorFade_Draw() #7, !dbg !2006
  tail call void @Gfx_EndFrame(i32 noundef 1) #7, !dbg !2007
  tail call void @Dma_Flush() #7, !dbg !2008
  tail call void @File_Stub264D90() #7, !dbg !2009
  %18 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2010
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 20, !dbg !2012
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2012
  %21 = and i32 %20, 256, !dbg !2013
  %22 = icmp eq i32 %21, 0, !dbg !2014
  br i1 %22, label %23, label %108, !dbg !2015

23:                                               ; preds = %17
  %24 = tail call i32 @ColorFade_IsInDone() #7, !dbg !2016
  %25 = icmp eq i32 %24, 0, !dbg !2017
  br i1 %25, label %73, label %26, !dbg !2018

26:                                               ; preds = %23
  %27 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !2019
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 244, !dbg !2020
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2020
  %30 = and i32 %29, 8, !dbg !2021
  %31 = icmp eq i32 %30, 0, !dbg !2022
  br i1 %31, label %32, label %73, !dbg !2023

32:                                               ; preds = %26
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !2024
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !2024
  %35 = and i32 %34, 2, !dbg !2025
  %36 = icmp eq i32 %35, 0, !dbg !2026
  br i1 %36, label %73, label %37, !dbg !2027

37:                                               ; preds = %32
  %38 = or disjoint i32 %29, 8, !dbg !2028
  store i32 %38, ptr addrspace(271) %28, align 4, !dbg !2029
  %39 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2030
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !2031
  %41 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2032
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 52, !dbg !2033
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2033
  %44 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %40, i32 %43, !dbg !2034
    #dbg_value(ptr addrspace(271) %44, !1967, !DIExpression(), !2035)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !2036
  %46 = and i32 %45, 64, !dbg !2038
  %47 = icmp eq i32 %46, 0, !dbg !2039
  %48 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !2040
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 268, !dbg !2040
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !2040
  br i1 %47, label %62, label %51, !dbg !2041

51:                                               ; preds = %37
  %52 = add nsw i32 %50, 3, !dbg !2042
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 280, !dbg !2044
  store i32 %52, ptr addrspace(271) %53, align 4, !dbg !2045
  %54 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2046
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !2047
    #dbg_value(ptr addrspace(271) %55, !1967, !DIExpression(), !2035)
  %56 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2048
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 52, !dbg !2049
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2049
  %59 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %55, i32 %58, !dbg !2050
    #dbg_value(ptr addrspace(271) %59, !1967, !DIExpression(), !2035)
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !2051
  %61 = and i32 %60, -65, !dbg !2052
  store i32 %61, ptr addrspace(271) %59, align 4, !dbg !2053
  br label %64, !dbg !2054

62:                                               ; preds = %37
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 280, !dbg !2055
  store i32 %50, ptr addrspace(271) %63, align 4, !dbg !2057
  br label %64

64:                                               ; preds = %62, %51
  %65 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !2058
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 28, !dbg !2059
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2059
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !2058
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 264, !dbg !2060
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !2060
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 280, !dbg !2061
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !2061
  tail call void @Voice_PlayWithSubtitle(ptr noundef %68, i32 noundef %70, i32 noundef %72) #7, !dbg !2062
  br label %73, !dbg !2063

73:                                               ; preds = %26, %32, %64, %23
  %74 = tail call i32 @ColorFade_IsFadingOut() #7, !dbg !2064
  %75 = icmp eq i32 %74, 0, !dbg !2066
  br i1 %75, label %77, label %76, !dbg !2067

76:                                               ; preds = %73
  tail call void @Voice_FadeOutStep(i32 noundef 0) #7, !dbg !2068
  tail call void @Bgm_FadeOutStep() #7, !dbg !2070
  tail call void @StreamSe_FadeOutStep(i32 noundef 0) #7, !dbg !2071
  br label %108, !dbg !2072

77:                                               ; preds = %73
  %78 = tail call i32 @ColorFade_IsOutDone() #7, !dbg !2073
  %79 = icmp eq i32 %78, 0, !dbg !2075
  %80 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !2076
  br i1 %79, label %85, label %81, !dbg !2077

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 396, !dbg !2078
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !2078
  %84 = icmp eq i32 %83, 4, !dbg !2081
  br i1 %84, label %110, label %108, !dbg !2082

85:                                               ; preds = %77
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 244, !dbg !2083
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !2083
  %88 = and i32 %87, 2, !dbg !2085
  %89 = icmp eq i32 %88, 0, !dbg !2086
  br i1 %89, label %104, label %90, !dbg !2087

90:                                               ; preds = %85
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 256, !dbg !2088
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !2091
  %93 = add nsw i32 %92, -1, !dbg !2092
  store i32 %93, ptr addrspace(271) %91, align 4, !dbg !2093
  %94 = icmp eq i32 %92, 0, !dbg !2094
  br i1 %94, label %95, label %108, !dbg !2095

95:                                               ; preds = %90
  tail call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #7, !dbg !2096
  %96 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !2098
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 296, !dbg !2099
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 248, !dbg !2100
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !2101
  %100 = getelementptr inbounds i32, ptr addrspace(271) %97, i32 %99, !dbg !2102
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !2103
  %102 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2104
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 56, !dbg !2105
  store i32 %101, ptr addrspace(271) %103, align 4, !dbg !2106
  br label %108, !dbg !2107

104:                                              ; preds = %85
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 276, !dbg !2108
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !2108
  %107 = icmp eq i32 %106, 0, !dbg !2110
  br i1 %107, label %109, label %108, !dbg !2111

108:                                              ; preds = %104, %109, %90, %95, %76, %17, %81
  br label %10, !dbg !1992

109:                                              ; preds = %104
  call void @ModeMenu_Input(ptr noundef nonnull %2) #8, !dbg !2112
  br label %108, !dbg !2114

110:                                              ; preds = %81
  %111 = load i32, ptr %2, align 4, !dbg !2115
  %112 = icmp eq i32 %111, 0, !dbg !2117
  br i1 %112, label %194, label %113, !dbg !2118

113:                                              ; preds = %110
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 296, !dbg !2119
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 248, !dbg !2121
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !2122
  %117 = getelementptr inbounds i32, ptr addrspace(271) %114, i32 %116, !dbg !2123
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !2123
  %119 = shl nuw i32 1, %118, !dbg !2124
  %120 = xor i32 %119, -1, !dbg !2125
  %121 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2126
  %122 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2127
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 52, !dbg !2128
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !2128
  %125 = getelementptr %struct.SaveSlot, ptr addrspace(271) %121, i32 %124, !dbg !2126
  %126 = getelementptr i8, ptr addrspace(271) %125, i32 28, !dbg !2126
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !2129
  %128 = and i32 %127, %120, !dbg !2130
  store i32 %128, ptr addrspace(271) %126, align 4, !dbg !2131
  tail call void @BattleSetup_Clear() #7, !dbg !2132
  %129 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2133
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 52, !dbg !2134
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !2134
  %132 = load ptr addrspace(271), ptr @gModeMenu, align 4, !dbg !2135
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 296, !dbg !2136
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 248, !dbg !2137
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !2138
  %136 = getelementptr inbounds i32, ptr addrspace(271) %133, i32 %135, !dbg !2139
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !2139
    #dbg_value(i32 %131, !210, !DIExpression(), !2140)
    #dbg_value(i32 %137, !211, !DIExpression(), !2140)
    #dbg_value(i32 0, !216, !DIExpression(), !2140)
    #dbg_value(i32 0, !217, !DIExpression(), !2140)
  %138 = icmp sgt i32 %131, 0, !dbg !2142
  br i1 %138, label %139, label %183, !dbg !2143

139:                                              ; preds = %113
  %140 = zext nneg i32 %131 to i64, !dbg !2144
  %141 = and i64 %140, 3, !dbg !2145
  %142 = icmp ult i32 %131, 4, !dbg !2145
  br i1 %142, label %169, label %143, !dbg !2145

143:                                              ; preds = %139
  %144 = and i64 %140, 2147483644, !dbg !2145
  br label %145, !dbg !2145

145:                                              ; preds = %145, %143
  %146 = phi i64 [ 0, %143 ], [ %164, %145 ]
  %147 = phi i32 [ 0, %143 ], [ %163, %145 ]
  %148 = phi i64 [ 0, %143 ], [ %165, %145 ]
    #dbg_value(i64 %146, !217, !DIExpression(), !2140)
    #dbg_value(i32 %147, !216, !DIExpression(), !2140)
  %149 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %146, !dbg !2146
  %150 = load i32, ptr %149, align 16, !dbg !2146
  %151 = add nsw i32 %150, %147, !dbg !2147
    #dbg_value(i32 %151, !216, !DIExpression(), !2140)
    #dbg_value(i64 %146, !217, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !2140)
  %152 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %146, !dbg !2146
  %153 = getelementptr inbounds nuw i8, ptr %152, i64 4, !dbg !2146
  %154 = load i32, ptr %153, align 4, !dbg !2146
  %155 = add nsw i32 %154, %151, !dbg !2148
    #dbg_value(i32 %155, !216, !DIExpression(), !2140)
    #dbg_value(i64 %146, !217, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !2140)
  %156 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %146, !dbg !2146
  %157 = getelementptr inbounds nuw i8, ptr %156, i64 8, !dbg !2146
  %158 = load i32, ptr %157, align 8, !dbg !2146
  %159 = add nsw i32 %158, %155, !dbg !2149
    #dbg_value(i32 %159, !216, !DIExpression(), !2140)
    #dbg_value(i64 %146, !217, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !2140)
  %160 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %146, !dbg !2146
  %161 = getelementptr inbounds nuw i8, ptr %160, i64 12, !dbg !2146
  %162 = load i32, ptr %161, align 4, !dbg !2146
  %163 = add nsw i32 %162, %159, !dbg !2150
    #dbg_value(i32 %163, !216, !DIExpression(), !2140)
  %164 = add nuw nsw i64 %146, 4, !dbg !2151
    #dbg_value(i64 %164, !217, !DIExpression(), !2140)
  %165 = add i64 %148, 4, !dbg !2152
  %166 = icmp eq i64 %165, %144, !dbg !2152
  br i1 %166, label %167, label %145, !dbg !2152, !llvm.loop !2153

167:                                              ; preds = %145
  %168 = icmp eq i64 %141, 0, !dbg !2145
  br i1 %168, label %183, label %169, !dbg !2145

169:                                              ; preds = %167, %139
  %170 = phi i64 [ 0, %139 ], [ %164, %167 ]
  %171 = phi i32 [ 0, %139 ], [ %163, %167 ]
  %172 = icmp ne i64 %141, 0, !dbg !2155
  tail call void @llvm.assume(i1 %172), !dbg !2155
  br label %173, !dbg !2155

173:                                              ; preds = %173, %169
  %174 = phi i64 [ %170, %169 ], [ %180, %173 ]
  %175 = phi i32 [ %171, %169 ], [ %179, %173 ]
  %176 = phi i64 [ 0, %169 ], [ %181, %173 ]
    #dbg_value(i64 %174, !217, !DIExpression(), !2140)
    #dbg_value(i32 %175, !216, !DIExpression(), !2140)
  %177 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Init.24, i64 %174, !dbg !2146
  %178 = load i32, ptr %177, align 4, !dbg !2146
  %179 = add nsw i32 %178, %175, !dbg !2156
    #dbg_value(i32 %179, !216, !DIExpression(), !2140)
  %180 = add nuw nsw i64 %174, 1, !dbg !2157
    #dbg_value(i64 %180, !217, !DIExpression(), !2140)
  %181 = add i64 %176, 1, !dbg !2158
  %182 = icmp eq i64 %181, %141, !dbg !2158
  br i1 %182, label %183, label %173, !dbg !2158, !llvm.loop !2159

183:                                              ; preds = %167, %173, %113
  %184 = phi i32 [ 0, %113 ], [ %163, %167 ], [ %179, %173 ], !dbg !2140
  %185 = add nsw i32 %184, %137, !dbg !2160
    #dbg_value(i32 %185, !216, !DIExpression(), !2140)
  %186 = add i32 %185, -20, !dbg !2161
  %187 = icmp ult i32 %186, 4, !dbg !2161
  br i1 %187, label %188, label %192, !dbg !2161

188:                                              ; preds = %183
  %189 = zext nneg i32 %186 to i64, !dbg !2161
  %190 = getelementptr inbounds nuw i32, ptr @switch.table.ModeMenu_Run, i64 %189, !dbg !2161
  %191 = load i32, ptr %190, align 4, !dbg !2161
  br label %192, !dbg !2161

192:                                              ; preds = %188, %183
  %193 = phi i32 [ %185, %183 ], [ %191, %188 ], !dbg !2140
    #dbg_value(i32 %193, !216, !DIExpression(), !2140)
  tail call void @BattleSetup_SetScript(i32 noundef %193) #7, !dbg !2162
  br label %194, !dbg !2163

194:                                              ; preds = %192, %110
  tail call void @ModeMenu_Term() #8, !dbg !2164
  tail call void @Dma_ResetBuffers() #7, !dbg !2165
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2166
  ret i32 %111, !dbg !2167
}

; Function Attrs: noimplicitfloat
declare !dbg !2168 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2169 dso_local void @Gfx_BeginFrame() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2170 dso_local void @Pad_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2172 dso_local void @Snd_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2173 dso_local void @ColorFade_Update() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2174 dso_local void @ColorFade_Draw() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2175 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2176 dso_local void @Dma_Flush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2177 dso_local void @File_Stub264D90() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2178 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2179 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2180 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2181 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2182 dso_local void @StreamSe_FadeOutStep(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2183 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2184 dso_local void @BattleSetup_Clear() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2185 dso_local void @BattleSetup_SetScript(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2186 dso_local void @Dma_ResetBuffers() local_unnamed_addr #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #5

attributes #0 = { nofree noimplicitfloat norecurse nosync nounwind memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #8 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!198, !199, !200, !201, !202, !203, !204}
!llvm.ident = !{!205}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gModeMenu", scope: !2, file: !38, line: 6, type: !124, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !35, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_a_d.c", directory: "/src")
!4 = !{!5, !9, !12, !19, !24}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !7, line: 18, baseType: !8)
!7 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!8 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !7, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !14, line: 50, baseType: !15)
!14 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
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
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "ModeMenuDescr", file: !26, line: 25, baseType: !27)
!26 = !DIFile(filename: "include/menu/menu_b.h", directory: "/src")
!27 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ModeMenuDescr", file: !26, line: 21, size: 256, elements: !28)
!28 = !{!29, !30, !31}
!29 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !27, file: !26, line: 22, baseType: !19, size: 32)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !27, file: !26, line: 23, baseType: !19, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !27, file: !26, line: 24, baseType: !32, size: 192, offset: 64)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 192, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 6)
!35 = !{!0, !36, !43, !48, !53, !58, !63, !68, !73, !75, !80, !82, !87, !89, !94, !99, !104, !109, !111, !113, !115, !117, !120, !122}
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !38, line: 316, type: !39, isLocal: true, isDefinition: true)
!38 = !DIFile(filename: "src/menu/menu_a_d.c", directory: "/src")
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 112, elements: !41)
!40 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!41 = !{!42}
!42 = !DISubrange(count: 14)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !38, line: 317, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 144, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 18)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !38, line: 320, type: !50, isLocal: true, isDefinition: true)
!50 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 160, elements: !51)
!51 = !{!52}
!52 = !DISubrange(count: 20)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(scope: null, file: !38, line: 332, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 104, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 13)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !38, line: 334, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 120, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 15)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !38, line: 342, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 136, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 17)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !38, line: 347, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 72, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 9)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !38, line: 362, type: !65, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !38, line: 362, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 176, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 22)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !38, line: 366, type: !45, isLocal: true, isDefinition: true)
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(scope: null, file: !38, line: 366, type: !84, isLocal: true, isDefinition: true)
!84 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 184, elements: !85)
!85 = !{!86}
!86 = !DISubrange(count: 23)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !38, line: 374, type: !65, isLocal: true, isDefinition: true)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !38, line: 375, type: !91, isLocal: true, isDefinition: true)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 96, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 12)
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !38, line: 382, type: !96, isLocal: true, isDefinition: true)
!96 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 88, elements: !97)
!97 = !{!98}
!98 = !DISubrange(count: 11)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !38, line: 399, type: !101, isLocal: true, isDefinition: true)
!101 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 152, elements: !102)
!102 = !{!103}
!103 = !DISubrange(count: 19)
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !38, line: 408, type: !106, isLocal: true, isDefinition: true)
!106 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 128, elements: !107)
!107 = !{!108}
!108 = !DISubrange(count: 16)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !38, line: 487, type: !91, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !38, line: 496, type: !55, isLocal: true, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !38, line: 499, type: !106, isLocal: true, isDefinition: true)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !38, line: 513, type: !60, isLocal: true, isDefinition: true)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !38, line: 522, type: !119, isLocal: true, isDefinition: true)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 48, elements: !33)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !38, line: 544, type: !65, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !38, line: 574, type: !55, isLocal: true, isDefinition: true)
!124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !125, size: 32)
!125 = !DIDerivedType(tag: DW_TAG_typedef, name: "ModeMenu", file: !26, line: 65, baseType: !126)
!126 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ModeMenu", file: !26, line: 27, size: 6624, elements: !127)
!127 = !{!128, !129, !130, !132, !133, !134, !135, !136, !137, !138, !152, !156, !157, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !173, !174, !175, !176, !177, !178, !181, !182, !183, !184, !185, !186, !197}
!128 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !126, file: !26, line: 28, baseType: !5, size: 32)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !126, file: !26, line: 29, baseType: !5, size: 32, offset: 32)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !126, file: !26, line: 30, baseType: !131, size: 32, offset: 64)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "fileRes", scope: !126, file: !26, line: 31, baseType: !5, size: 32, offset: 96)
!133 = !DIDerivedType(tag: DW_TAG_member, name: "imageFile", scope: !126, file: !26, line: 32, baseType: !131, size: 32, offset: 128)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "imageRes", scope: !126, file: !26, line: 33, baseType: !12, size: 32, offset: 160)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !126, file: !26, line: 34, baseType: !131, size: 32, offset: 192)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !126, file: !26, line: 35, baseType: !131, size: 32, offset: 224)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !126, file: !26, line: 36, baseType: !131, size: 32, offset: 256)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !126, file: !26, line: 37, baseType: !139, size: 352, offset: 288)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !140, size: 352, elements: !150)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !14, line: 27, baseType: !141)
!141 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !14, line: 20, size: 352, elements: !142)
!142 = !{!143, !144, !146, !147, !148, !149}
!143 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !141, file: !14, line: 21, baseType: !9, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !141, file: !14, line: 22, baseType: !145, size: 32, offset: 32)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !131, size: 32)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !141, file: !14, line: 23, baseType: !6, size: 32, offset: 64)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !141, file: !14, line: 24, baseType: !6, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !141, file: !14, line: 25, baseType: !6, size: 32, offset: 128)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !141, file: !14, line: 26, baseType: !32, size: 192, offset: 160)
!150 = !{!151}
!151 = !DISubrange(count: 1)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !126, file: !26, line: 38, baseType: !153, size: 1312, offset: 640)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 1312, elements: !154)
!154 = !{!155}
!155 = !DISubrange(count: 41)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !126, file: !26, line: 39, baseType: !19, size: 32, offset: 1952)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !126, file: !26, line: 40, baseType: !158, size: 64, offset: 1984)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 64, elements: !159)
!159 = !{!160}
!160 = !DISubrange(count: 2)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !126, file: !26, line: 41, baseType: !19, size: 32, offset: 2048)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "focus", scope: !126, file: !26, line: 42, baseType: !19, size: 32, offset: 2080)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "voiceBase", scope: !126, file: !26, line: 43, baseType: !19, size: 32, offset: 2112)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "lineBase", scope: !126, file: !26, line: 44, baseType: !19, size: 32, offset: 2144)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "imageBase", scope: !126, file: !26, line: 45, baseType: !19, size: 32, offset: 2176)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !126, file: !26, line: 46, baseType: !19, size: 32, offset: 2208)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !126, file: !26, line: 47, baseType: !19, size: 32, offset: 2240)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !126, file: !26, line: 48, baseType: !19, size: 32, offset: 2272)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !126, file: !26, line: 49, baseType: !19, size: 32, offset: 2304)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unk124", scope: !126, file: !26, line: 50, baseType: !19, size: 32, offset: 2336)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !126, file: !26, line: 51, baseType: !172, size: 512, offset: 2368)
!172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 512, elements: !107)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "itemCount", scope: !126, file: !26, line: 52, baseType: !19, size: 32, offset: 2880)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !126, file: !26, line: 53, baseType: !19, size: 32, offset: 2912)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "bottom", scope: !126, file: !26, line: 54, baseType: !19, size: 32, offset: 2944)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "extra", scope: !126, file: !26, line: 55, baseType: !19, size: 32, offset: 2976)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "itemMax", scope: !126, file: !26, line: 56, baseType: !19, size: 32, offset: 3008)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !126, file: !26, line: 57, baseType: !179, size: 32, offset: 3040)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !7, line: 21, baseType: !180)
!180 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "scrollMax", scope: !126, file: !26, line: 58, baseType: !179, size: 32, offset: 3072)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "narrWait", scope: !126, file: !26, line: 59, baseType: !19, size: 32, offset: 3104)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "narrLine", scope: !126, file: !26, line: 60, baseType: !19, size: 32, offset: 3136)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "loadState", scope: !126, file: !26, line: 61, baseType: !19, size: 32, offset: 3168)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "imageAlpha", scope: !126, file: !26, line: 62, baseType: !179, size: 32, offset: 3200)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !126, file: !26, line: 63, baseType: !187, size: 3360, offset: 3232)
!187 = !DICompositeType(tag: DW_TAG_array_type, baseType: !188, size: 3360, elements: !195)
!188 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !14, line: 270, baseType: !189)
!189 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !14, line: 268, size: 1120, elements: !190)
!190 = !{!191}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !189, file: !14, line: 269, baseType: !192, size: 1120)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1120, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 140)
!195 = !{!196}
!196 = !DISubrange(count: 3)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "descr", scope: !126, file: !26, line: 64, baseType: !24, size: 32, offset: 6592)
!198 = !{i32 7, !"Dwarf Version", i32 4}
!199 = !{i32 2, !"Debug Info Version", i32 3}
!200 = !{i32 1, !"wchar_size", i32 2}
!201 = !{i32 8, !"PIC Level", i32 2}
!202 = !{i32 7, !"uwtable", i32 2}
!203 = !{i32 1, !"MaxTLSAlign", i32 65536}
!204 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!205 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!206 = distinct !DISubprogram(name: "ModeMenu_GetLine", scope: !38, file: !38, line: 25, type: !207, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !209, keyInstructions: true)
!207 = !DISubroutineType(types: !208)
!208 = !{!19, !19, !19}
!209 = !{!210, !211, !212, !216, !217}
!210 = !DILocalVariable(name: "menu", arg: 1, scope: !206, file: !38, line: 25, type: !19)
!211 = !DILocalVariable(name: "item", arg: 2, scope: !206, file: !38, line: 25, type: !19)
!212 = !DILocalVariable(name: "count", scope: !206, file: !38, line: 26, type: !213)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 256, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 8)
!216 = !DILocalVariable(name: "line", scope: !206, file: !38, line: 27, type: !19)
!217 = !DILocalVariable(name: "i", scope: !206, file: !38, line: 28, type: !19)
!218 = !DILocation(line: 0, scope: !206)
!219 = !DILocation(line: 30, column: 19, scope: !220, atomGroup: 158, atomRank: 1)
!220 = distinct !DILexicalBlock(scope: !206, file: !38, line: 30, column: 5)
!221 = !DILocation(line: 30, column: 5, scope: !206, atomGroup: 159, atomRank: 1)
!222 = !DILocation(line: 30, column: 19, scope: !220, atomGroup: 4, atomRank: 1)
!223 = !DILocation(line: 30, column: 5, scope: !206)
!224 = !DILocation(line: 31, column: 17, scope: !225)
!225 = distinct !DILexicalBlock(scope: !220, file: !38, line: 30, column: 32)
!226 = !DILocation(line: 31, column: 14, scope: !225, atomGroup: 6, atomRank: 2)
!227 = !DILocation(line: 31, column: 14, scope: !225, atomGroup: 220, atomRank: 2)
!228 = !DILocation(line: 31, column: 14, scope: !225, atomGroup: 224, atomRank: 2)
!229 = !DILocation(line: 31, column: 14, scope: !225, atomGroup: 228, atomRank: 2)
!230 = !DILocation(line: 30, column: 28, scope: !220, atomGroup: 229, atomRank: 2)
!231 = !DILocation(line: 30, column: 5, scope: !206, atomGroup: 231, atomRank: 1)
!232 = distinct !{!232, !223, !233}
!233 = !DILocation(line: 32, column: 5, scope: !206)
!234 = !DILocation(line: 30, column: 5, scope: !206, atomGroup: 5, atomRank: 1)
!235 = !DILocation(line: 31, column: 14, scope: !225, atomGroup: 216, atomRank: 2)
!236 = !DILocation(line: 30, column: 28, scope: !220, atomGroup: 217, atomRank: 2)
!237 = !DILocation(line: 30, column: 5, scope: !206, atomGroup: 219, atomRank: 1)
!238 = distinct !{!238, !239}
!239 = !{!"llvm.loop.unroll.disable"}
!240 = !DILocation(line: 33, column: 10, scope: !206, atomGroup: 9, atomRank: 2)
!241 = !DILocation(line: 34, column: 5, scope: !206, atomGroup: 10, atomRank: 1)
!242 = !DILocation(line: 48, column: 5, scope: !206, atomGroup: 20, atomRank: 1)
!243 = distinct !DISubprogram(name: "ModeMenu_UpdateImage", scope: !38, file: !38, line: 52, type: !244, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !246, keyInstructions: true)
!244 = !DISubroutineType(types: !245)
!245 = !{null}
!246 = !{!247}
!247 = !DILocalVariable(name: "res", scope: !243, file: !38, line: 53, type: !12)
!248 = distinct !DIAssignID()
!249 = !DILocation(line: 0, scope: !243)
!250 = !DILocation(line: 53, column: 5, scope: !243)
!251 = !DILocation(line: 55, column: 13, scope: !243)
!252 = !DILocation(line: 55, column: 24, scope: !243)
!253 = !DILocation(line: 55, column: 24, scope: !243, atomGroup: 1, atomRank: 2)
!254 = !DILocation(line: 55, column: 5, scope: !243, atomGroup: 1, atomRank: 1)
!255 = !DILocation(line: 57, column: 30, scope: !256, atomGroup: 2, atomRank: 1)
!256 = distinct !DILexicalBlock(scope: !243, file: !38, line: 55, column: 35)
!257 = !DILocation(line: 58, column: 9, scope: !256, atomGroup: 3, atomRank: 1)
!258 = !DILocation(line: 60, column: 24, scope: !259)
!259 = distinct !DILexicalBlock(scope: !256, file: !38, line: 60, column: 13)
!260 = !DILocation(line: 60, column: 30, scope: !259)
!261 = !DILocation(line: 60, column: 30, scope: !259, atomGroup: 4, atomRank: 2)
!262 = !DILocation(line: 60, column: 30, scope: !259, atomGroup: 4, atomRank: 1)
!263 = !DILocation(line: 61, column: 30, scope: !264, atomGroup: 5, atomRank: 2)
!264 = distinct !DILexicalBlock(scope: !259, file: !38, line: 60, column: 38)
!265 = !DILocation(line: 61, column: 30, scope: !264, atomGroup: 5, atomRank: 1)
!266 = !DILocation(line: 63, column: 9, scope: !256)
!267 = !DILocation(line: 62, column: 9, scope: !264)
!268 = !DILocation(line: 63, column: 20, scope: !256)
!269 = !DILocation(line: 63, column: 30, scope: !256, atomGroup: 6, atomRank: 1)
!270 = !DILocation(line: 64, column: 9, scope: !256, atomGroup: 7, atomRank: 1)
!271 = !DILocation(line: 66, column: 9, scope: !256)
!272 = !DILocation(line: 67, column: 22, scope: !256)
!273 = !DILocation(line: 67, column: 33, scope: !256)
!274 = !DILocation(line: 67, column: 56, scope: !256)
!275 = !DILocation(line: 67, column: 73, scope: !256)
!276 = !DILocation(line: 67, column: 62, scope: !256)
!277 = !DILocation(line: 67, column: 45, scope: !256)
!278 = !DILocation(line: 67, column: 43, scope: !256)
!279 = !DILocation(line: 67, column: 96, scope: !256)
!280 = !DILocation(line: 67, column: 85, scope: !256)
!281 = !DILocation(line: 67, column: 9, scope: !256)
!282 = !DILocation(line: 68, column: 9, scope: !256)
!283 = !DILocation(line: 68, column: 20, scope: !256)
!284 = !DILocation(line: 68, column: 30, scope: !256, atomGroup: 8, atomRank: 1)
!285 = !DILocation(line: 69, column: 9, scope: !256, atomGroup: 9, atomRank: 1)
!286 = !DILocation(line: 71, column: 13, scope: !287)
!287 = distinct !DILexicalBlock(scope: !256, file: !38, line: 71, column: 13)
!288 = !DILocation(line: 71, column: 13, scope: !287, atomGroup: 10, atomRank: 2)
!289 = !DILocation(line: 71, column: 13, scope: !287, atomGroup: 10, atomRank: 1)
!290 = !DILocation(line: 72, column: 13, scope: !291)
!291 = distinct !DILexicalBlock(scope: !287, file: !38, line: 71, column: 36)
!292 = !DILocation(line: 72, column: 24, scope: !291)
!293 = !DILocation(line: 72, column: 34, scope: !291, atomGroup: 11, atomRank: 1)
!294 = !DILocation(line: 73, column: 9, scope: !291)
!295 = !DILocation(line: 76, column: 34, scope: !256)
!296 = !DILocation(line: 76, column: 23, scope: !256)
!297 = !DILocation(line: 76, column: 56, scope: !256)
!298 = !DILocation(line: 76, column: 45, scope: !256)
!299 = !DILocation(line: 76, column: 9, scope: !256)
!300 = !DILocation(line: 77, column: 15, scope: !256)
!301 = !DILocation(line: 77, column: 26, scope: !256)
!302 = !DILocation(line: 77, column: 26, scope: !256, atomGroup: 13, atomRank: 2)
!303 = !DILocation(line: 77, column: 13, scope: !256, atomGroup: 13, atomRank: 1)
!304 = distinct !DIAssignID()
!305 = !DILocation(line: 78, column: 35, scope: !256)
!306 = !DILocation(line: 78, column: 9, scope: !256)
!307 = !DILocation(line: 79, column: 31, scope: !256)
!308 = !DILocation(line: 79, column: 37, scope: !256)
!309 = !DILocation(line: 79, column: 9, scope: !256)
!310 = !DILocation(line: 79, column: 27, scope: !256, atomGroup: 14, atomRank: 1)
!311 = !DILocation(line: 80, column: 9, scope: !256)
!312 = !DILocation(line: 80, column: 20, scope: !256)
!313 = !DILocation(line: 80, column: 26, scope: !256)
!314 = !DILocation(line: 80, column: 26, scope: !256, atomGroup: 15, atomRank: 2)
!315 = !DILocation(line: 80, column: 26, scope: !256, atomGroup: 15, atomRank: 1)
!316 = !DILocation(line: 81, column: 9, scope: !256)
!317 = !DILocation(line: 81, column: 20, scope: !256)
!318 = !DILocation(line: 81, column: 30, scope: !256, atomGroup: 16, atomRank: 1)
!319 = !DILocation(line: 82, column: 9, scope: !256, atomGroup: 17, atomRank: 1)
!320 = !DILocation(line: 84, column: 24, scope: !321)
!321 = distinct !DILexicalBlock(scope: !256, file: !38, line: 84, column: 13)
!322 = !DILocation(line: 84, column: 30, scope: !321)
!323 = !DILocation(line: 84, column: 30, scope: !321, atomGroup: 18, atomRank: 2)
!324 = !DILocation(line: 84, column: 30, scope: !321, atomGroup: 18, atomRank: 1)
!325 = !DILocation(line: 85, column: 13, scope: !326)
!326 = distinct !DILexicalBlock(scope: !321, file: !38, line: 84, column: 38)
!327 = !DILocation(line: 85, column: 31, scope: !326, atomGroup: 19, atomRank: 1)
!328 = !DILocation(line: 86, column: 13, scope: !326)
!329 = !DILocation(line: 86, column: 24, scope: !326)
!330 = !DILocation(line: 86, column: 34, scope: !326, atomGroup: 20, atomRank: 1)
!331 = !DILocation(line: 87, column: 9, scope: !326)
!332 = !DILocation(line: 90, column: 1, scope: !243)
!333 = !DILocation(line: 90, column: 1, scope: !243, atomGroup: 22, atomRank: 1)
!334 = !DISubprogram(name: "File_CancelRequests", scope: !14, file: !14, line: 166, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!335 = !DISubprogram(name: "File_Request", scope: !14, file: !14, line: 167, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!336 = !DISubroutineType(types: !337)
!337 = !{!338, !19, !338, !19}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!339 = !DISubprogram(name: "File_UpdateRequests", scope: !14, file: !14, line: 168, type: !340, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!340 = !DISubroutineType(types: !341)
!341 = !{!19}
!342 = !DISubprogram(name: "Sprite_Unpack", scope: !14, file: !14, line: 92, type: !343, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!343 = !DISubroutineType(types: !344)
!344 = !{!338, !338, !338, !345}
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!346 = !DISubprogram(name: "Res_RelocateOffsets", scope: !14, file: !14, line: 94, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !338, !338, !338}
!349 = distinct !DISubprogram(name: "ModeMenu_ChangeImage", scope: !38, file: !38, line: 93, type: !244, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!350 = !DILocation(line: 94, column: 9, scope: !351)
!351 = distinct !DILexicalBlock(scope: !349, file: !38, line: 94, column: 9)
!352 = !DILocation(line: 94, column: 20, scope: !351)
!353 = !DILocation(line: 94, column: 26, scope: !351)
!354 = !DILocation(line: 94, column: 26, scope: !351, atomGroup: 1, atomRank: 2)
!355 = !DILocation(line: 94, column: 26, scope: !351, atomGroup: 1, atomRank: 1)
!356 = !DILocation(line: 95, column: 26, scope: !357, atomGroup: 2, atomRank: 2)
!357 = distinct !DILexicalBlock(scope: !351, file: !38, line: 94, column: 34)
!358 = !DILocation(line: 95, column: 26, scope: !357, atomGroup: 2, atomRank: 1)
!359 = !DILocation(line: 96, column: 5, scope: !357)
!360 = !DILocation(line: 97, column: 20, scope: !361)
!361 = distinct !DILexicalBlock(scope: !351, file: !38, line: 96, column: 12)
!362 = !DILocation(line: 97, column: 30, scope: !361, atomGroup: 3, atomRank: 1)
!363 = !DILocation(line: 99, column: 5, scope: !349)
!364 = !DILocation(line: 99, column: 16, scope: !349)
!365 = !DILocation(line: 99, column: 22, scope: !349)
!366 = !DILocation(line: 99, column: 22, scope: !349, atomGroup: 4, atomRank: 2)
!367 = !DILocation(line: 99, column: 22, scope: !349, atomGroup: 4, atomRank: 1)
!368 = !DILocation(line: 100, column: 1, scope: !349, atomGroup: 5, atomRank: 1)
!369 = distinct !DISubprogram(name: "ModeMenu_Init", scope: !38, file: !38, line: 119, type: !370, scopeLine: 119, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !372, keyInstructions: true)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !19}
!372 = !{!373, !374, !375, !376}
!373 = !DILocalVariable(name: "section", arg: 1, scope: !369, file: !38, line: 119, type: !19)
!374 = !DILocalVariable(name: "res", scope: !369, file: !38, line: 120, type: !12)
!375 = !DILocalVariable(name: "i", scope: !369, file: !38, line: 121, type: !19)
!376 = !DILocalVariable(name: "slot", scope: !377, file: !38, line: 211, type: !379)
!377 = distinct !DILexicalBlock(scope: !378, file: !38, line: 210, column: 46)
!378 = distinct !DILexicalBlock(scope: !369, file: !38, line: 210, column: 5)
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !380, size: 32)
!380 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveSlot", file: !381, line: 62, baseType: !382)
!381 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!382 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveSlot", file: !381, line: 59, size: 128, elements: !383)
!383 = !{!384, !385}
!384 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !382, file: !381, line: 60, baseType: !19, size: 32)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !382, file: !381, line: 61, baseType: !386, size: 96, offset: 32)
!386 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !195)
!387 = distinct !DIAssignID()
!388 = !DILocation(line: 0, scope: !369)
!389 = !DILocation(line: 120, column: 5, scope: !369)
!390 = distinct !DIAssignID()
!391 = !DILocation(line: 123, column: 17, scope: !369, atomGroup: 2, atomRank: 3)
!392 = !DILocation(line: 123, column: 17, scope: !369, atomGroup: 2, atomRank: 2)
!393 = !DILocation(line: 123, column: 15, scope: !369, atomGroup: 2, atomRank: 1)
!394 = !DILocation(line: 124, column: 5, scope: !369)
!395 = !DILocation(line: 125, column: 70, scope: !369)
!396 = !DILocation(line: 125, column: 85, scope: !369)
!397 = !DILocation(line: 125, column: 137, scope: !369)
!398 = !DILocation(line: 125, column: 81, scope: !369, atomGroup: 3, atomRank: 2)
!399 = !DILocation(line: 125, column: 5, scope: !369)
!400 = !DILocation(line: 125, column: 21, scope: !369, atomGroup: 3, atomRank: 1)
!401 = !DILocation(line: 126, column: 36, scope: !369)
!402 = !DILocation(line: 126, column: 47, scope: !369)
!403 = !DILocation(line: 126, column: 22, scope: !369, atomGroup: 4, atomRank: 3)
!404 = !DILocation(line: 126, column: 22, scope: !369, atomGroup: 4, atomRank: 2)
!405 = !DILocation(line: 126, column: 5, scope: !369)
!406 = !DILocation(line: 126, column: 16, scope: !369)
!407 = !DILocation(line: 126, column: 20, scope: !369, atomGroup: 4, atomRank: 1)
!408 = !DILocation(line: 127, column: 37, scope: !369)
!409 = !DILocation(line: 127, column: 48, scope: !369)
!410 = !DILocation(line: 127, column: 70, scope: !369)
!411 = !DILocation(line: 127, column: 57, scope: !369)
!412 = !DILocation(line: 127, column: 78, scope: !369)
!413 = !DILocation(line: 127, column: 23, scope: !369, atomGroup: 5, atomRank: 3)
!414 = !DILocation(line: 127, column: 23, scope: !369, atomGroup: 5, atomRank: 2)
!415 = !DILocation(line: 127, column: 5, scope: !369)
!416 = !DILocation(line: 127, column: 16, scope: !369)
!417 = !DILocation(line: 127, column: 21, scope: !369, atomGroup: 5, atomRank: 1)
!418 = !DILocation(line: 128, column: 40, scope: !369)
!419 = !DILocation(line: 128, column: 51, scope: !369)
!420 = !DILocation(line: 128, column: 26, scope: !369, atomGroup: 6, atomRank: 3)
!421 = !DILocation(line: 128, column: 26, scope: !369, atomGroup: 6, atomRank: 2)
!422 = !DILocation(line: 128, column: 5, scope: !369)
!423 = !DILocation(line: 128, column: 16, scope: !369)
!424 = !DILocation(line: 128, column: 24, scope: !369, atomGroup: 6, atomRank: 1)
!425 = !DILocation(line: 129, column: 17, scope: !369)
!426 = !DILocation(line: 129, column: 28, scope: !369)
!427 = !DILocation(line: 129, column: 5, scope: !369)
!428 = !DILocation(line: 130, column: 62, scope: !369)
!429 = !DILocation(line: 130, column: 73, scope: !369)
!430 = !DILocation(line: 130, column: 86, scope: !369)
!431 = !DILocation(line: 130, column: 141, scope: !369)
!432 = !DILocation(line: 130, column: 82, scope: !369, atomGroup: 7, atomRank: 2)
!433 = !DILocation(line: 130, column: 9, scope: !369, atomGroup: 7, atomRank: 1)
!434 = distinct !DIAssignID()
!435 = !DILocation(line: 130, column: 175, scope: !369)
!436 = !DILocation(line: 130, column: 149, scope: !369)
!437 = !DILocation(line: 131, column: 13, scope: !369)
!438 = !DILocation(line: 131, column: 24, scope: !369)
!439 = !DILocation(line: 131, column: 24, scope: !369, atomGroup: 8, atomRank: 2)
!440 = !DILocation(line: 131, column: 5, scope: !369, atomGroup: 8, atomRank: 1)
!441 = !DILocation(line: 0, scope: !442)
!442 = distinct !DILexicalBlock(scope: !369, file: !38, line: 131, column: 33)
!443 = !DILocation(line: 157, column: 62, scope: !369)
!444 = !DILocation(line: 157, column: 73, scope: !369)
!445 = !DILocation(line: 157, column: 82, scope: !369)
!446 = !DILocation(line: 157, column: 133, scope: !369)
!447 = !DILocation(line: 157, column: 78, scope: !369, atomGroup: 41, atomRank: 2)
!448 = !DILocation(line: 157, column: 9, scope: !369, atomGroup: 41, atomRank: 1)
!449 = distinct !DIAssignID()
!450 = !DILocation(line: 157, column: 167, scope: !369)
!451 = !DILocation(line: 157, column: 141, scope: !369)
!452 = !DILocation(line: 158, column: 27, scope: !369)
!453 = !DILocation(line: 158, column: 33, scope: !369)
!454 = !DILocation(line: 158, column: 5, scope: !369)
!455 = !DILocation(line: 158, column: 23, scope: !369, atomGroup: 42, atomRank: 1)
!456 = !DILocation(line: 159, column: 27, scope: !369)
!457 = !DILocation(line: 159, column: 33, scope: !369)
!458 = !DILocation(line: 159, column: 37, scope: !369, atomGroup: 43, atomRank: 2)
!459 = !DILocation(line: 159, column: 5, scope: !369)
!460 = !DILocation(line: 159, column: 23, scope: !369, atomGroup: 43, atomRank: 1)
!461 = !DILocation(line: 160, column: 28, scope: !369)
!462 = !DILocation(line: 160, column: 34, scope: !369)
!463 = !DILocation(line: 160, column: 38, scope: !369, atomGroup: 44, atomRank: 2)
!464 = !DILocation(line: 160, column: 5, scope: !369)
!465 = !DILocation(line: 160, column: 24, scope: !369, atomGroup: 44, atomRank: 1)
!466 = !DILocation(line: 161, column: 28, scope: !369)
!467 = !DILocation(line: 161, column: 34, scope: !369)
!468 = !DILocation(line: 161, column: 38, scope: !369, atomGroup: 45, atomRank: 2)
!469 = !DILocation(line: 161, column: 5, scope: !369)
!470 = !DILocation(line: 161, column: 24, scope: !369, atomGroup: 45, atomRank: 1)
!471 = !DILocation(line: 162, column: 27, scope: !369)
!472 = !DILocation(line: 162, column: 33, scope: !369)
!473 = !DILocation(line: 162, column: 37, scope: !369, atomGroup: 46, atomRank: 2)
!474 = !DILocation(line: 162, column: 5, scope: !369)
!475 = !DILocation(line: 162, column: 16, scope: !369)
!476 = !DILocation(line: 162, column: 23, scope: !369, atomGroup: 46, atomRank: 1)
!477 = !DILocation(line: 163, column: 27, scope: !369)
!478 = !DILocation(line: 163, column: 33, scope: !369)
!479 = !DILocation(line: 163, column: 37, scope: !369, atomGroup: 47, atomRank: 2)
!480 = !DILocation(line: 163, column: 5, scope: !369)
!481 = !DILocation(line: 163, column: 23, scope: !369, atomGroup: 47, atomRank: 1)
!482 = !DILocation(line: 164, column: 27, scope: !369)
!483 = !DILocation(line: 164, column: 33, scope: !369)
!484 = !DILocation(line: 164, column: 37, scope: !369, atomGroup: 48, atomRank: 2)
!485 = !DILocation(line: 164, column: 5, scope: !369)
!486 = !DILocation(line: 164, column: 23, scope: !369, atomGroup: 48, atomRank: 1)
!487 = !DILocation(line: 165, column: 27, scope: !369)
!488 = !DILocation(line: 165, column: 33, scope: !369)
!489 = !DILocation(line: 165, column: 37, scope: !369, atomGroup: 49, atomRank: 2)
!490 = !DILocation(line: 165, column: 5, scope: !369)
!491 = !DILocation(line: 165, column: 23, scope: !369, atomGroup: 49, atomRank: 1)
!492 = !DILocation(line: 166, column: 62, scope: !369)
!493 = !DILocation(line: 166, column: 73, scope: !369)
!494 = !DILocation(line: 166, column: 82, scope: !369)
!495 = !DILocation(line: 166, column: 133, scope: !369)
!496 = !DILocation(line: 166, column: 78, scope: !369, atomGroup: 50, atomRank: 2)
!497 = !DILocation(line: 166, column: 9, scope: !369, atomGroup: 50, atomRank: 1)
!498 = distinct !DIAssignID()
!499 = !DILocation(line: 166, column: 167, scope: !369)
!500 = !DILocation(line: 166, column: 141, scope: !369)
!501 = !DILocation(line: 167, column: 27, scope: !369)
!502 = !DILocation(line: 167, column: 33, scope: !369)
!503 = !DILocation(line: 167, column: 5, scope: !369)
!504 = !DILocation(line: 167, column: 23, scope: !369, atomGroup: 51, atomRank: 1)
!505 = !DILocation(line: 168, column: 62, scope: !369)
!506 = !DILocation(line: 168, column: 73, scope: !369)
!507 = !DILocation(line: 168, column: 86, scope: !369)
!508 = !DILocation(line: 168, column: 141, scope: !369)
!509 = !DILocation(line: 168, column: 82, scope: !369, atomGroup: 52, atomRank: 2)
!510 = !DILocation(line: 168, column: 9, scope: !369, atomGroup: 52, atomRank: 1)
!511 = distinct !DIAssignID()
!512 = !DILocation(line: 168, column: 175, scope: !369)
!513 = !DILocation(line: 168, column: 149, scope: !369)
!514 = !DILocation(line: 169, column: 27, scope: !369)
!515 = !DILocation(line: 169, column: 33, scope: !369)
!516 = !DILocation(line: 169, column: 5, scope: !369)
!517 = !DILocation(line: 169, column: 23, scope: !369, atomGroup: 53, atomRank: 1)
!518 = !DILocation(line: 170, column: 28, scope: !369)
!519 = !DILocation(line: 170, column: 34, scope: !369)
!520 = !DILocation(line: 170, column: 38, scope: !369, atomGroup: 54, atomRank: 2)
!521 = !DILocation(line: 170, column: 5, scope: !369)
!522 = !DILocation(line: 170, column: 24, scope: !369, atomGroup: 54, atomRank: 1)
!523 = !DILocation(line: 171, column: 62, scope: !369)
!524 = !DILocation(line: 171, column: 73, scope: !369)
!525 = !DILocation(line: 171, column: 86, scope: !369)
!526 = !DILocation(line: 171, column: 141, scope: !369)
!527 = !DILocation(line: 171, column: 82, scope: !369, atomGroup: 55, atomRank: 2)
!528 = !DILocation(line: 171, column: 9, scope: !369, atomGroup: 55, atomRank: 1)
!529 = distinct !DIAssignID()
!530 = !DILocation(line: 171, column: 175, scope: !369)
!531 = !DILocation(line: 171, column: 149, scope: !369)
!532 = !DILocation(line: 172, column: 28, scope: !369)
!533 = !DILocation(line: 172, column: 34, scope: !369)
!534 = !DILocation(line: 172, column: 5, scope: !369)
!535 = !DILocation(line: 172, column: 24, scope: !369, atomGroup: 56, atomRank: 1)
!536 = !DILocation(line: 173, column: 27, scope: !369)
!537 = !DILocation(line: 173, column: 33, scope: !369)
!538 = !DILocation(line: 173, column: 37, scope: !369, atomGroup: 57, atomRank: 2)
!539 = !DILocation(line: 173, column: 5, scope: !369)
!540 = !DILocation(line: 173, column: 23, scope: !369, atomGroup: 57, atomRank: 1)
!541 = !DILocation(line: 174, column: 62, scope: !369)
!542 = !DILocation(line: 174, column: 73, scope: !369)
!543 = !DILocation(line: 174, column: 82, scope: !369)
!544 = !DILocation(line: 174, column: 133, scope: !369)
!545 = !DILocation(line: 174, column: 78, scope: !369, atomGroup: 58, atomRank: 2)
!546 = !DILocation(line: 174, column: 9, scope: !369, atomGroup: 58, atomRank: 1)
!547 = distinct !DIAssignID()
!548 = !DILocation(line: 174, column: 167, scope: !369)
!549 = !DILocation(line: 174, column: 141, scope: !369)
!550 = !DILocation(line: 175, column: 28, scope: !369)
!551 = !DILocation(line: 175, column: 34, scope: !369)
!552 = !DILocation(line: 175, column: 38, scope: !369, atomGroup: 59, atomRank: 2)
!553 = !DILocation(line: 175, column: 5, scope: !369)
!554 = !DILocation(line: 175, column: 24, scope: !369, atomGroup: 59, atomRank: 1)
!555 = !DILocation(line: 176, column: 19, scope: !369)
!556 = !DILocation(line: 176, column: 30, scope: !369)
!557 = !DILocation(line: 176, column: 18, scope: !369)
!558 = !DILocation(line: 176, column: 75, scope: !369)
!559 = !DILocation(line: 176, column: 84, scope: !369)
!560 = !DILocation(line: 176, column: 135, scope: !369)
!561 = !DILocation(line: 176, column: 80, scope: !369)
!562 = !DILocation(line: 176, column: 40, scope: !369)
!563 = !DILocation(line: 176, column: 154, scope: !369)
!564 = !DILocation(line: 176, column: 143, scope: !369)
!565 = !DILocation(line: 176, column: 5, scope: !369)
!566 = !DILocation(line: 177, column: 17, scope: !369)
!567 = !DILocation(line: 177, column: 28, scope: !369)
!568 = !DILocation(line: 177, column: 16, scope: !369)
!569 = !DILocation(line: 177, column: 5, scope: !369)
!570 = !DILocation(line: 178, column: 50, scope: !369)
!571 = !DILocation(line: 178, column: 61, scope: !369)
!572 = !DILocation(line: 178, column: 74, scope: !369)
!573 = !DILocation(line: 178, column: 129, scope: !369)
!574 = !DILocation(line: 178, column: 70, scope: !369, atomGroup: 60, atomRank: 2)
!575 = !DILocation(line: 178, column: 16, scope: !369)
!576 = !DILocation(line: 178, column: 24, scope: !369, atomGroup: 60, atomRank: 1)
!577 = !DILocation(line: 179, column: 52, scope: !369)
!578 = !DILocation(line: 179, column: 63, scope: !369)
!579 = !DILocation(line: 179, column: 76, scope: !369)
!580 = !DILocation(line: 179, column: 131, scope: !369)
!581 = !DILocation(line: 179, column: 72, scope: !369, atomGroup: 61, atomRank: 2)
!582 = !DILocation(line: 179, column: 16, scope: !369)
!583 = !DILocation(line: 179, column: 26, scope: !369, atomGroup: 61, atomRank: 1)
!584 = !DILocation(line: 180, column: 41, scope: !369)
!585 = !DILocation(line: 180, column: 52, scope: !369)
!586 = !DILocation(line: 180, column: 61, scope: !369)
!587 = !DILocation(line: 180, column: 112, scope: !369)
!588 = !DILocation(line: 180, column: 57, scope: !369)
!589 = !DILocation(line: 180, column: 17, scope: !369)
!590 = !DILocation(line: 180, column: 131, scope: !369)
!591 = !DILocation(line: 180, column: 120, scope: !369)
!592 = !DILocation(line: 180, column: 5, scope: !369)
!593 = !DILocation(line: 181, column: 47, scope: !369)
!594 = !DILocation(line: 181, column: 58, scope: !369)
!595 = !DILocation(line: 181, column: 67, scope: !369)
!596 = !DILocation(line: 181, column: 118, scope: !369)
!597 = !DILocation(line: 181, column: 63, scope: !369, atomGroup: 62, atomRank: 2)
!598 = !DILocation(line: 181, column: 16, scope: !369)
!599 = !DILocation(line: 181, column: 21, scope: !369, atomGroup: 62, atomRank: 1)
!600 = !DILocation(line: 183, column: 13, scope: !369)
!601 = !DILocation(line: 183, column: 24, scope: !369)
!602 = !DILocation(line: 183, column: 24, scope: !369, atomGroup: 63, atomRank: 2)
!603 = !DILocation(line: 183, column: 5, scope: !369, atomGroup: 63, atomRank: 1)
!604 = !DILocation(line: 0, scope: !605)
!605 = distinct !DILexicalBlock(scope: !369, file: !38, line: 183, column: 33)
!606 = !DILocation(line: 210, column: 21, scope: !378)
!607 = !DILocation(line: 210, column: 32, scope: !378)
!608 = !DILocation(line: 210, column: 19, scope: !378, atomGroup: 160, atomRank: 1)
!609 = !DILocation(line: 210, column: 5, scope: !369, atomGroup: 161, atomRank: 1)
!610 = !DILocation(line: 211, column: 43, scope: !377)
!611 = !DILocation(line: 211, column: 59, scope: !377)
!612 = !DILocation(line: 210, column: 5, scope: !369)
!613 = !DILocation(line: 211, column: 70, scope: !377)
!614 = !DILocation(line: 211, column: 43, scope: !377, atomGroup: 107, atomRank: 2)
!615 = !DILocation(line: 0, scope: !377)
!616 = !DILocation(line: 213, column: 19, scope: !617)
!617 = distinct !DILexicalBlock(scope: !377, file: !38, line: 213, column: 13)
!618 = !DILocation(line: 213, column: 13, scope: !617)
!619 = !DILocation(line: 213, column: 37, scope: !617)
!620 = !DILocation(line: 213, column: 26, scope: !617)
!621 = !DILocation(line: 213, column: 26, scope: !617, atomGroup: 108, atomRank: 2)
!622 = !DILocation(line: 213, column: 26, scope: !617, atomGroup: 108, atomRank: 1)
!623 = !DILocation(line: 214, column: 24, scope: !624)
!624 = distinct !DILexicalBlock(scope: !617, file: !38, line: 213, column: 44)
!625 = !DILocation(line: 214, column: 41, scope: !624)
!626 = !DILocation(line: 214, column: 50, scope: !624)
!627 = !DILocation(line: 214, column: 50, scope: !624, atomGroup: 110, atomRank: 2)
!628 = !DILocation(line: 214, column: 50, scope: !624, atomGroup: 110, atomRank: 1)
!629 = !DILocation(line: 214, column: 13, scope: !624)
!630 = !DILocation(line: 214, column: 54, scope: !624, atomGroup: 109, atomRank: 1)
!631 = !DILocation(line: 215, column: 9, scope: !624)
!632 = !DILocation(line: 210, column: 42, scope: !378, atomGroup: 111, atomRank: 2)
!633 = !DILocation(line: 210, column: 19, scope: !378, atomGroup: 105, atomRank: 1)
!634 = !DILocation(line: 210, column: 5, scope: !369, atomGroup: 106, atomRank: 1)
!635 = distinct !{!635, !612, !636}
!636 = !DILocation(line: 216, column: 5, scope: !369)
!637 = !DILocation(line: 217, column: 25, scope: !369)
!638 = !DILocation(line: 217, column: 25, scope: !369, atomGroup: 113, atomRank: 2)
!639 = !DILocation(line: 217, column: 38, scope: !640, atomGroup: 162, atomRank: 1)
!640 = distinct !DILexicalBlock(scope: !369, file: !38, line: 217, column: 5)
!641 = !DILocation(line: 217, column: 5, scope: !369, atomGroup: 163, atomRank: 1)
!642 = !DILocation(line: 217, column: 5, scope: !369)
!643 = !DILocation(line: 218, column: 52, scope: !644)
!644 = distinct !DILexicalBlock(scope: !640, file: !38, line: 217, column: 48)
!645 = !DILocation(line: 218, column: 63, scope: !644)
!646 = !DILocation(line: 218, column: 63, scope: !644, atomGroup: 232, atomRank: 2)
!647 = !DILocation(line: 218, column: 20, scope: !644)
!648 = !DILocation(line: 218, column: 37, scope: !644)
!649 = !DILocation(line: 218, column: 46, scope: !644)
!650 = !DILocation(line: 218, column: 46, scope: !644, atomGroup: 233, atomRank: 2)
!651 = !DILocation(line: 218, column: 46, scope: !644, atomGroup: 233, atomRank: 1)
!652 = !DILocation(line: 218, column: 9, scope: !644)
!653 = !DILocation(line: 218, column: 50, scope: !644, atomGroup: 232, atomRank: 1)
!654 = !DILocation(line: 217, column: 44, scope: !640, atomGroup: 234, atomRank: 2)
!655 = !DILocation(line: 218, column: 63, scope: !644, atomGroup: 116, atomRank: 2)
!656 = !DILocation(line: 218, column: 46, scope: !644, atomGroup: 117, atomRank: 2)
!657 = !DILocation(line: 218, column: 46, scope: !644, atomGroup: 117, atomRank: 1)
!658 = !DILocation(line: 218, column: 50, scope: !644, atomGroup: 116, atomRank: 1)
!659 = !DILocation(line: 218, column: 63, scope: !644, atomGroup: 237, atomRank: 2)
!660 = !DILocation(line: 218, column: 46, scope: !644, atomGroup: 238, atomRank: 2)
!661 = !DILocation(line: 218, column: 46, scope: !644, atomGroup: 238, atomRank: 1)
!662 = !DILocation(line: 218, column: 50, scope: !644, atomGroup: 237, atomRank: 1)
!663 = !DILocation(line: 217, column: 44, scope: !640, atomGroup: 239, atomRank: 2)
!664 = !DILocation(line: 217, column: 38, scope: !640, atomGroup: 240, atomRank: 1)
!665 = !DILocation(line: 217, column: 5, scope: !369, atomGroup: 241, atomRank: 1)
!666 = distinct !{!666, !642, !667}
!667 = !DILocation(line: 219, column: 5, scope: !369)
!668 = !DILocation(line: 220, column: 81, scope: !369)
!669 = !DILocation(line: 220, column: 92, scope: !369)
!670 = !DILocation(line: 220, column: 105, scope: !369)
!671 = !DILocation(line: 220, column: 160, scope: !369)
!672 = !DILocation(line: 220, column: 101, scope: !369, atomGroup: 120, atomRank: 2)
!673 = !DILocation(line: 220, column: 16, scope: !369)
!674 = !DILocation(line: 220, column: 22, scope: !369, atomGroup: 120, atomRank: 1)
!675 = !DILocation(line: 221, column: 9, scope: !676)
!676 = distinct !DILexicalBlock(scope: !369, file: !38, line: 221, column: 9)
!677 = !DILocation(line: 221, column: 20, scope: !676)
!678 = !DILocation(line: 221, column: 28, scope: !676, atomGroup: 121, atomRank: 2)
!679 = !DILocation(line: 221, column: 28, scope: !676, atomGroup: 121, atomRank: 1)
!680 = !DILocation(line: 222, column: 9, scope: !681)
!681 = distinct !DILexicalBlock(scope: !676, file: !38, line: 221, column: 34)
!682 = !DILocation(line: 222, column: 20, scope: !681)
!683 = !DILocation(line: 222, column: 33, scope: !681, atomGroup: 122, atomRank: 1)
!684 = !DILocation(line: 224, column: 9, scope: !685)
!685 = distinct !DILexicalBlock(scope: !369, file: !38, line: 224, column: 9)
!686 = !DILocation(line: 223, column: 5, scope: !681)
!687 = !DILocation(line: 224, column: 20, scope: !685)
!688 = !DILocation(line: 224, column: 35, scope: !685, atomGroup: 123, atomRank: 1)
!689 = !DILocation(line: 225, column: 23, scope: !690, atomGroup: 164, atomRank: 1)
!690 = distinct !DILexicalBlock(scope: !691, file: !38, line: 225, column: 9)
!691 = distinct !DILexicalBlock(scope: !685, file: !38, line: 224, column: 64)
!692 = !DILocation(line: 225, column: 9, scope: !691, atomGroup: 165, atomRank: 1)
!693 = !DILocation(line: 226, column: 17, scope: !694)
!694 = distinct !DILexicalBlock(scope: !695, file: !38, line: 226, column: 17)
!695 = distinct !DILexicalBlock(scope: !690, file: !38, line: 225, column: 52)
!696 = !DILocation(line: 226, column: 37, scope: !694, atomGroup: 128, atomRank: 2)
!697 = !DILocation(line: 226, column: 37, scope: !694, atomGroup: 128, atomRank: 1)
!698 = !DILocation(line: 227, column: 28, scope: !699)
!699 = distinct !DILexicalBlock(scope: !694, file: !38, line: 226, column: 64)
!700 = !DILocation(line: 227, column: 38, scope: !699, atomGroup: 129, atomRank: 1)
!701 = !DILocation(line: 228, column: 17, scope: !699, atomGroup: 130, atomRank: 1)
!702 = !DILocation(line: 225, column: 48, scope: !690, atomGroup: 131, atomRank: 2)
!703 = !DILocation(line: 225, column: 23, scope: !690, atomGroup: 126, atomRank: 1)
!704 = !DILocation(line: 225, column: 9, scope: !691, atomGroup: 127, atomRank: 1)
!705 = distinct !{!705, !706, !707}
!706 = !DILocation(line: 225, column: 9, scope: !691)
!707 = !DILocation(line: 230, column: 9, scope: !691)
!708 = !DILocation(line: 232, column: 22, scope: !369)
!709 = !DILocation(line: 232, column: 33, scope: !369)
!710 = !DILocation(line: 232, column: 22, scope: !369, atomGroup: 133, atomRank: 2)
!711 = !DILocation(line: 232, column: 16, scope: !369)
!712 = !DILocation(line: 232, column: 20, scope: !369, atomGroup: 133, atomRank: 1)
!713 = !DILocation(line: 233, column: 25, scope: !369)
!714 = !DILocation(line: 233, column: 36, scope: !369)
!715 = !DILocation(line: 233, column: 40, scope: !369, atomGroup: 134, atomRank: 2)
!716 = !DILocation(line: 233, column: 16, scope: !369)
!717 = !DILocation(line: 233, column: 23, scope: !369, atomGroup: 134, atomRank: 1)
!718 = !DILocation(line: 234, column: 12, scope: !369)
!719 = !DILocation(line: 234, column: 23, scope: !369)
!720 = !DILocation(line: 234, column: 44, scope: !369)
!721 = !DILocation(line: 234, column: 30, scope: !369, atomGroup: 166, atomRank: 1)
!722 = !DILocation(line: 234, column: 5, scope: !369, atomGroup: 167, atomRank: 1)
!723 = !DILocation(line: 235, column: 20, scope: !724)
!724 = distinct !DILexicalBlock(scope: !369, file: !38, line: 234, column: 55)
!725 = !DILocation(line: 235, column: 23, scope: !724)
!726 = !DILocation(line: 235, column: 23, scope: !724, atomGroup: 137, atomRank: 2)
!727 = !DILocation(line: 235, column: 23, scope: !724, atomGroup: 137, atomRank: 1)
!728 = !DILocation(line: 236, column: 9, scope: !724)
!729 = !DILocation(line: 236, column: 20, scope: !724)
!730 = !DILocation(line: 236, column: 26, scope: !724)
!731 = !DILocation(line: 236, column: 26, scope: !724, atomGroup: 138, atomRank: 2)
!732 = !DILocation(line: 236, column: 26, scope: !724, atomGroup: 138, atomRank: 1)
!733 = !DILocation(line: 234, column: 30, scope: !369, atomGroup: 135, atomRank: 1)
!734 = !DILocation(line: 234, column: 5, scope: !369, atomGroup: 136, atomRank: 1)
!735 = distinct !{!735, !736, !737}
!736 = !DILocation(line: 234, column: 5, scope: !369)
!737 = !DILocation(line: 237, column: 5, scope: !369)
!738 = !DILocation(line: 238, column: 28, scope: !369, atomGroup: 139, atomRank: 3)
!739 = !DILocation(line: 238, column: 28, scope: !369, atomGroup: 139, atomRank: 2)
!740 = !DILocation(line: 238, column: 5, scope: !369)
!741 = !DILocation(line: 238, column: 16, scope: !369)
!742 = !DILocation(line: 238, column: 26, scope: !369, atomGroup: 139, atomRank: 1)
!743 = !DILocation(line: 239, column: 27, scope: !369, atomGroup: 140, atomRank: 3)
!744 = !DILocation(line: 239, column: 27, scope: !369, atomGroup: 140, atomRank: 2)
!745 = !DILocation(line: 239, column: 5, scope: !369)
!746 = !DILocation(line: 239, column: 16, scope: !369)
!747 = !DILocation(line: 239, column: 25, scope: !369, atomGroup: 140, atomRank: 1)
!748 = !DILocation(line: 240, column: 5, scope: !369)
!749 = !DILocation(line: 240, column: 16, scope: !369)
!750 = !DILocation(line: 240, column: 26, scope: !369, atomGroup: 141, atomRank: 1)
!751 = !DILocation(line: 241, column: 5, scope: !369)
!752 = !DILocation(line: 241, column: 16, scope: !369)
!753 = !DILocation(line: 241, column: 26, scope: !369, atomGroup: 142, atomRank: 1)
!754 = !DILocation(line: 242, column: 24, scope: !369, atomGroup: 143, atomRank: 2)
!755 = !DILocation(line: 242, column: 5, scope: !369)
!756 = !DILocation(line: 242, column: 16, scope: !369)
!757 = !DILocation(line: 242, column: 22, scope: !369, atomGroup: 143, atomRank: 1)
!758 = !DILocation(line: 244, column: 23, scope: !759)
!759 = distinct !DILexicalBlock(scope: !760, file: !38, line: 243, column: 29)
!760 = distinct !DILexicalBlock(scope: !369, file: !38, line: 243, column: 5)
!761 = !DILocation(line: 244, column: 34, scope: !759)
!762 = !DILocation(line: 244, column: 22, scope: !759)
!763 = !DILocation(line: 244, column: 53, scope: !759)
!764 = !DILocation(line: 244, column: 42, scope: !759)
!765 = !DILocation(line: 244, column: 9, scope: !759)
!766 = !DILocation(line: 245, column: 27, scope: !759)
!767 = !DILocation(line: 245, column: 38, scope: !759)
!768 = !DILocation(line: 245, column: 26, scope: !759)
!769 = !DILocation(line: 245, column: 9, scope: !759)
!770 = !DILocation(line: 246, column: 27, scope: !759)
!771 = !DILocation(line: 246, column: 38, scope: !759)
!772 = !DILocation(line: 246, column: 26, scope: !759)
!773 = !DILocation(line: 246, column: 9, scope: !759)
!774 = !DILocation(line: 247, column: 26, scope: !759)
!775 = !DILocation(line: 247, column: 37, scope: !759)
!776 = !DILocation(line: 247, column: 25, scope: !759)
!777 = !DILocation(line: 247, column: 9, scope: !759)
!778 = !DILocation(line: 250, column: 13, scope: !369)
!779 = !DILocation(line: 250, column: 24, scope: !369)
!780 = !DILocation(line: 250, column: 24, scope: !369, atomGroup: 149, atomRank: 2)
!781 = !DILocation(line: 250, column: 5, scope: !369, atomGroup: 149, atomRank: 1)
!782 = !DILocation(line: 252, column: 9, scope: !783)
!783 = distinct !DILexicalBlock(scope: !369, file: !38, line: 250, column: 33)
!784 = !DILocation(line: 253, column: 9, scope: !783)
!785 = !DILocation(line: 254, column: 9, scope: !783, atomGroup: 150, atomRank: 1)
!786 = !DILocation(line: 256, column: 9, scope: !783)
!787 = !DILocation(line: 257, column: 9, scope: !783)
!788 = !DILocation(line: 258, column: 9, scope: !783, atomGroup: 151, atomRank: 1)
!789 = !DILocation(line: 260, column: 9, scope: !783)
!790 = !DILocation(line: 261, column: 9, scope: !783)
!791 = !DILocation(line: 262, column: 9, scope: !783, atomGroup: 152, atomRank: 1)
!792 = !DILocation(line: 265, column: 9, scope: !783)
!793 = !DILocation(line: 266, column: 9, scope: !783, atomGroup: 153, atomRank: 1)
!794 = !DILocation(line: 268, column: 9, scope: !783)
!795 = !DILocation(line: 269, column: 9, scope: !783, atomGroup: 154, atomRank: 1)
!796 = !DILocation(line: 271, column: 9, scope: !783)
!797 = !DILocation(line: 272, column: 9, scope: !783, atomGroup: 155, atomRank: 1)
!798 = !DILocation(line: 274, column: 9, scope: !783)
!799 = !DILocation(line: 275, column: 9, scope: !783, atomGroup: 156, atomRank: 1)
!800 = !DILocation(line: 277, column: 1, scope: !369)
!801 = !DILocation(line: 277, column: 1, scope: !369, atomGroup: 157, atomRank: 1)
!802 = !DISubprogram(name: "Heap_Alloc", scope: !14, file: !14, line: 90, type: !803, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!803 = !DISubroutineType(types: !804)
!804 = !{!338, !19, !6, !19, !19}
!805 = !DISubprogram(name: "memset", scope: !14, file: !14, line: 88, type: !806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!806 = !DISubroutineType(types: !807)
!807 = !{!338, !338, !19, !6}
!808 = !DISubprogram(name: "File_LoadSync", scope: !14, file: !14, line: 89, type: !336, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!809 = !DISubprogram(name: "ModeBg_Init", scope: !26, file: !26, line: 108, type: !810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!810 = !DISubroutineType(types: !811)
!811 = !{null, !812}
!812 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 64)
!813 = !DISubprogram(name: "Flash_Create", scope: !14, file: !14, line: 99, type: !814, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!814 = !DISubroutineType(types: !815)
!815 = !{null, !816, !338, !338}
!816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64)
!817 = !DISubprogram(name: "Flash_Play", scope: !14, file: !14, line: 103, type: !818, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!818 = !DISubroutineType(types: !819)
!819 = !{null, !816, !19}
!820 = !DISubprogram(name: "MsgWin_Init", scope: !14, file: !14, line: 116, type: !821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!821 = !DISubroutineType(types: !822)
!822 = !{null, !338, !338, !19, !19}
!823 = !DISubprogram(name: "Rand_Range", scope: !14, file: !14, line: 98, type: !824, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!824 = !DISubroutineType(types: !825)
!825 = !{!6, !6}
!826 = !DISubprogram(name: "TextBox_Init", scope: !38, file: !38, line: 15, type: !827, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!827 = !DISubroutineType(types: !828)
!828 = !{null, !829, !338, !6}
!829 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 64)
!830 = !DISubprogram(name: "TextBox_SetUnk80", scope: !38, file: !38, line: 16, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{null, !829, !19}
!833 = !DISubprogram(name: "TextBox_SetUnk50", scope: !38, file: !38, line: 17, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!834 = !DISubprogram(name: "TextBox_SetRect", scope: !38, file: !38, line: 18, type: !835, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!835 = !DISubroutineType(types: !836)
!836 = !{null, !829, !19, !19, !19, !19}
!837 = !DISubprogram(name: "Bgm_Play", scope: !14, file: !14, line: 163, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !14, file: !14, line: 165, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!839 = !DISubroutineType(types: !840)
!840 = !{null, !19, !19}
!841 = distinct !DISubprogram(name: "ModeMenu_Term", scope: !38, file: !38, line: 286, type: !244, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !842, keyInstructions: true)
!842 = !{!843}
!843 = !DILocalVariable(name: "i", scope: !841, file: !38, line: 287, type: !19)
!844 = !DILocation(line: 289, column: 5, scope: !841)
!845 = !DILocation(line: 290, column: 5, scope: !841)
!846 = !DILocation(line: 0, scope: !841)
!847 = !DILocation(line: 292, column: 24, scope: !848)
!848 = distinct !DILexicalBlock(scope: !849, file: !38, line: 291, column: 29)
!849 = distinct !DILexicalBlock(scope: !841, file: !38, line: 291, column: 5)
!850 = !DILocation(line: 292, column: 35, scope: !848)
!851 = !DILocation(line: 292, column: 23, scope: !848)
!852 = !DILocation(line: 292, column: 9, scope: !848)
!853 = !DILocation(line: 294, column: 10, scope: !854)
!854 = distinct !DILexicalBlock(scope: !841, file: !38, line: 294, column: 9)
!855 = !DILocation(line: 294, column: 21, scope: !854)
!856 = !DILocation(line: 294, column: 31, scope: !854, atomGroup: 6, atomRank: 2)
!857 = !DILocation(line: 294, column: 31, scope: !854, atomGroup: 6, atomRank: 1)
!858 = !DILocation(line: 294, column: 49, scope: !859)
!859 = distinct !DILexicalBlock(scope: !854, file: !38, line: 294, column: 37)
!860 = !DILocation(line: 294, column: 39, scope: !859)
!861 = !DILocation(line: 294, column: 72, scope: !859)
!862 = !DILocation(line: 294, column: 83, scope: !859)
!863 = !DILocation(line: 294, column: 93, scope: !859, atomGroup: 7, atomRank: 1)
!864 = !DILocation(line: 295, column: 10, scope: !865)
!865 = distinct !DILexicalBlock(scope: !841, file: !38, line: 295, column: 9)
!866 = !DILocation(line: 294, column: 98, scope: !859)
!867 = !DILocation(line: 295, column: 21, scope: !865)
!868 = !DILocation(line: 295, column: 32, scope: !865, atomGroup: 8, atomRank: 2)
!869 = !DILocation(line: 295, column: 32, scope: !865, atomGroup: 8, atomRank: 1)
!870 = !DILocation(line: 295, column: 50, scope: !871)
!871 = distinct !DILexicalBlock(scope: !865, file: !38, line: 295, column: 38)
!872 = !DILocation(line: 295, column: 40, scope: !871)
!873 = !DILocation(line: 295, column: 74, scope: !871)
!874 = !DILocation(line: 295, column: 85, scope: !871)
!875 = !DILocation(line: 295, column: 96, scope: !871, atomGroup: 9, atomRank: 1)
!876 = !DILocation(line: 296, column: 10, scope: !877)
!877 = distinct !DILexicalBlock(scope: !841, file: !38, line: 296, column: 9)
!878 = !DILocation(line: 295, column: 101, scope: !871)
!879 = !DILocation(line: 296, column: 21, scope: !877)
!880 = !DILocation(line: 296, column: 30, scope: !877, atomGroup: 10, atomRank: 2)
!881 = !DILocation(line: 296, column: 30, scope: !877, atomGroup: 10, atomRank: 1)
!882 = !DILocation(line: 296, column: 48, scope: !883)
!883 = distinct !DILexicalBlock(scope: !877, file: !38, line: 296, column: 36)
!884 = !DILocation(line: 296, column: 38, scope: !883)
!885 = !DILocation(line: 296, column: 70, scope: !883)
!886 = !DILocation(line: 296, column: 81, scope: !883)
!887 = !DILocation(line: 296, column: 90, scope: !883, atomGroup: 11, atomRank: 1)
!888 = !DILocation(line: 297, column: 10, scope: !889)
!889 = distinct !DILexicalBlock(scope: !841, file: !38, line: 297, column: 9)
!890 = !DILocation(line: 296, column: 95, scope: !883)
!891 = !DILocation(line: 297, column: 21, scope: !889)
!892 = !DILocation(line: 297, column: 27, scope: !889, atomGroup: 12, atomRank: 2)
!893 = !DILocation(line: 297, column: 27, scope: !889, atomGroup: 12, atomRank: 1)
!894 = !DILocation(line: 297, column: 45, scope: !895)
!895 = distinct !DILexicalBlock(scope: !889, file: !38, line: 297, column: 33)
!896 = !DILocation(line: 297, column: 35, scope: !895)
!897 = !DILocation(line: 297, column: 64, scope: !895)
!898 = !DILocation(line: 297, column: 75, scope: !895)
!899 = !DILocation(line: 297, column: 81, scope: !895, atomGroup: 13, atomRank: 1)
!900 = !DILocation(line: 298, column: 10, scope: !901)
!901 = distinct !DILexicalBlock(scope: !841, file: !38, line: 298, column: 9)
!902 = !DILocation(line: 297, column: 86, scope: !895)
!903 = !DILocation(line: 298, column: 21, scope: !901)
!904 = !DILocation(line: 298, column: 26, scope: !901, atomGroup: 14, atomRank: 2)
!905 = !DILocation(line: 298, column: 26, scope: !901, atomGroup: 14, atomRank: 1)
!906 = !DILocation(line: 298, column: 44, scope: !907)
!907 = distinct !DILexicalBlock(scope: !901, file: !38, line: 298, column: 32)
!908 = !DILocation(line: 298, column: 34, scope: !907)
!909 = !DILocation(line: 298, column: 62, scope: !907)
!910 = !DILocation(line: 298, column: 73, scope: !907)
!911 = !DILocation(line: 298, column: 78, scope: !907, atomGroup: 15, atomRank: 1)
!912 = !DILocation(line: 299, column: 10, scope: !913)
!913 = distinct !DILexicalBlock(scope: !841, file: !38, line: 299, column: 9)
!914 = !DILocation(line: 298, column: 83, scope: !907)
!915 = !DILocation(line: 299, column: 21, scope: !913, atomGroup: 16, atomRank: 2)
!916 = !DILocation(line: 299, column: 21, scope: !913, atomGroup: 16, atomRank: 1)
!917 = !DILocation(line: 299, column: 39, scope: !918)
!918 = distinct !DILexicalBlock(scope: !913, file: !38, line: 299, column: 27)
!919 = !DILocation(line: 299, column: 29, scope: !918)
!920 = !DILocation(line: 299, column: 63, scope: !918, atomGroup: 17, atomRank: 1)
!921 = !DILocation(line: 299, column: 68, scope: !918)
!922 = !DILocation(line: 300, column: 1, scope: !841, atomGroup: 18, atomRank: 1)
!923 = !DISubprogram(name: "ModeBg_Term", scope: !26, file: !26, line: 109, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!924 = !DISubprogram(name: "MsgWin_Term", scope: !14, file: !14, line: 117, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!925 = !DISubprogram(name: "Flash_Destroy", scope: !14, file: !14, line: 100, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!926 = !DISubroutineType(types: !927)
!927 = !{null, !816}
!928 = !DISubprogram(name: "Heap_Free", scope: !14, file: !14, line: 91, type: !929, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!929 = !DISubroutineType(types: !930)
!930 = !{null, !338}
!931 = distinct !DISubprogram(name: "ModeMenu_Draw", scope: !38, file: !38, line: 306, type: !244, scopeLine: 306, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !932, keyInstructions: true)
!932 = !{!933, !939, !948, !952, !953, !954}
!933 = !DILocalVariable(name: "ref", scope: !931, file: !38, line: 307, type: !934)
!934 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !14, line: 35, baseType: !935)
!935 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !14, line: 32, size: 64, elements: !936)
!936 = !{!937, !938}
!937 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !935, file: !14, line: 33, baseType: !19, size: 32)
!938 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !935, file: !14, line: 34, baseType: !19, size: 32, offset: 32)
!939 = !DILocalVariable(name: "uv", scope: !931, file: !38, line: 308, type: !940)
!940 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !14, line: 44, baseType: !941)
!941 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !14, line: 38, size: 160, elements: !942)
!942 = !{!943, !944, !945, !946, !947}
!943 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !941, file: !14, line: 39, baseType: !19, size: 32)
!944 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !941, file: !14, line: 40, baseType: !19, size: 32, offset: 32)
!945 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !941, file: !14, line: 41, baseType: !19, size: 32, offset: 64)
!946 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !941, file: !14, line: 42, baseType: !19, size: 32, offset: 96)
!947 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !941, file: !14, line: 43, baseType: !19, size: 32, offset: 128)
!948 = !DILocalVariable(name: "name", scope: !931, file: !38, line: 309, type: !949)
!949 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 512, elements: !950)
!950 = !{!951}
!951 = !DISubrange(count: 64)
!952 = !DILocalVariable(name: "sub", scope: !931, file: !38, line: 310, type: !949)
!953 = !DILocalVariable(name: "i", scope: !931, file: !38, line: 311, type: !19)
!954 = !DILocalVariable(name: "flash", scope: !931, file: !38, line: 312, type: !955)
!955 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 32)
!956 = distinct !DIAssignID()
!957 = !DILocation(line: 0, scope: !931)
!958 = distinct !DIAssignID()
!959 = distinct !DIAssignID()
!960 = distinct !DIAssignID()
!961 = !DILocation(line: 307, column: 5, scope: !931)
!962 = !DILocation(line: 308, column: 5, scope: !931)
!963 = !DILocation(line: 309, column: 5, scope: !931)
!964 = !DILocation(line: 310, column: 5, scope: !931)
!965 = !DILocation(line: 314, column: 5, scope: !931)
!966 = !DILocation(line: 315, column: 14, scope: !931)
!967 = !DILocation(line: 315, column: 25, scope: !931)
!968 = !DILocation(line: 316, column: 36, scope: !931)
!969 = !DILocation(line: 316, column: 47, scope: !931)
!970 = !DILocation(line: 316, column: 5, scope: !931)
!971 = !DILocation(line: 317, column: 39, scope: !931)
!972 = !DILocation(line: 317, column: 50, scope: !931)
!973 = !DILocation(line: 317, column: 5, scope: !931)
!974 = !DILocation(line: 318, column: 21, scope: !931)
!975 = !DILocation(line: 318, column: 5, scope: !931)
!976 = !DILocation(line: 319, column: 35, scope: !931)
!977 = !DILocation(line: 319, column: 46, scope: !931)
!978 = !DILocation(line: 319, column: 34, scope: !931)
!979 = !DILocation(line: 319, column: 5, scope: !931)
!980 = !DILocation(line: 320, column: 41, scope: !931)
!981 = !DILocation(line: 320, column: 52, scope: !931)
!982 = !DILocation(line: 320, column: 5, scope: !931)
!983 = !DILocation(line: 321, column: 5, scope: !931)
!984 = !DILocation(line: 322, column: 34, scope: !931)
!985 = !DILocation(line: 322, column: 45, scope: !931)
!986 = !DILocation(line: 322, column: 33, scope: !931)
!987 = !DILocation(line: 322, column: 5, scope: !931)
!988 = !DILocation(line: 324, column: 9, scope: !989)
!989 = distinct !DILexicalBlock(scope: !931, file: !38, line: 324, column: 9)
!990 = !DILocation(line: 324, column: 20, scope: !989)
!991 = !DILocation(line: 324, column: 26, scope: !989)
!992 = !DILocation(line: 324, column: 26, scope: !989, atomGroup: 2, atomRank: 2)
!993 = !DILocation(line: 0, scope: !989)
!994 = !DILocation(line: 324, column: 26, scope: !989, atomGroup: 2, atomRank: 1)
!995 = !DILocation(line: 325, column: 31, scope: !996)
!996 = distinct !DILexicalBlock(scope: !989, file: !38, line: 324, column: 34)
!997 = !DILocation(line: 325, column: 31, scope: !996, atomGroup: 3, atomRank: 2)
!998 = !DILocation(line: 325, column: 31, scope: !996, atomGroup: 3, atomRank: 1)
!999 = !DILocation(line: 326, column: 13, scope: !1000)
!1000 = distinct !DILexicalBlock(scope: !996, file: !38, line: 326, column: 13)
!1001 = !DILocation(line: 326, column: 24, scope: !1000)
!1002 = !DILocation(line: 326, column: 35, scope: !1000, atomGroup: 4, atomRank: 2)
!1003 = !DILocation(line: 326, column: 35, scope: !1000, atomGroup: 4, atomRank: 1)
!1004 = !DILocation(line: 327, column: 35, scope: !1005, atomGroup: 5, atomRank: 1)
!1005 = distinct !DILexicalBlock(scope: !1000, file: !38, line: 326, column: 53)
!1006 = !DILocation(line: 328, column: 9, scope: !1005)
!1007 = !DILocation(line: 330, column: 31, scope: !1008, atomGroup: 6, atomRank: 1)
!1008 = distinct !DILexicalBlock(scope: !989, file: !38, line: 329, column: 12)
!1009 = !DILocation(line: 332, column: 5, scope: !931)
!1010 = !DILocation(line: 333, column: 5, scope: !931)
!1011 = !DILocation(line: 334, column: 5, scope: !931)
!1012 = !DILocation(line: 335, column: 37, scope: !931)
!1013 = !DILocation(line: 335, column: 48, scope: !931)
!1014 = !DILocation(line: 335, column: 5, scope: !931)
!1015 = !DILocation(line: 336, column: 5, scope: !931)
!1016 = !DILocation(line: 338, column: 11, scope: !931, atomGroup: 7, atomRank: 1)
!1017 = distinct !DIAssignID()
!1018 = !DILocation(line: 339, column: 14, scope: !931)
!1019 = !DILocation(line: 339, column: 25, scope: !931)
!1020 = !DILocation(line: 339, column: 42, scope: !931)
!1021 = !DILocation(line: 339, column: 31, scope: !931)
!1022 = !DILocation(line: 339, column: 53, scope: !931)
!1023 = !DILocation(line: 339, column: 58, scope: !931, atomGroup: 8, atomRank: 2)
!1024 = !DILocation(line: 339, column: 8, scope: !931)
!1025 = !DILocation(line: 339, column: 11, scope: !931, atomGroup: 8, atomRank: 1)
!1026 = distinct !DIAssignID()
!1027 = !DILocation(line: 340, column: 8, scope: !931)
!1028 = !DILocation(line: 340, column: 11, scope: !931, atomGroup: 9, atomRank: 1)
!1029 = distinct !DIAssignID()
!1030 = !DILocation(line: 341, column: 19, scope: !931, atomGroup: 10, atomRank: 2)
!1031 = !DILocation(line: 341, column: 8, scope: !931)
!1032 = !DILocation(line: 341, column: 11, scope: !931, atomGroup: 10, atomRank: 1)
!1033 = distinct !DIAssignID()
!1034 = !DILocation(line: 342, column: 5, scope: !931)
!1035 = !DILocation(line: 343, column: 37, scope: !931)
!1036 = !DILocation(line: 343, column: 48, scope: !931)
!1037 = !DILocation(line: 343, column: 5, scope: !931)
!1038 = !DILocation(line: 344, column: 5, scope: !931)
!1039 = !DILocation(line: 345, column: 35, scope: !931)
!1040 = !DILocation(line: 345, column: 46, scope: !931)
!1041 = !DILocation(line: 345, column: 63, scope: !931)
!1042 = !DILocation(line: 345, column: 52, scope: !931)
!1043 = !DILocation(line: 345, column: 74, scope: !931)
!1044 = !DILocation(line: 345, column: 5, scope: !931)
!1045 = !DILocation(line: 347, column: 5, scope: !931)
!1046 = !DILocation(line: 348, column: 10, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !931, file: !38, line: 348, column: 9)
!1048 = !DILocation(line: 348, column: 26, scope: !1047)
!1049 = !DILocation(line: 348, column: 37, scope: !1047)
!1050 = !DILocation(line: 348, column: 68, scope: !1047)
!1051 = !DILocation(line: 348, column: 79, scope: !1047)
!1052 = !DILocation(line: 348, column: 96, scope: !1047)
!1053 = !DILocation(line: 348, column: 85, scope: !1047)
!1054 = !DILocation(line: 348, column: 64, scope: !1047)
!1055 = !DILocation(line: 348, column: 53, scope: !1047)
!1056 = !DILocation(line: 348, column: 53, scope: !1047, atomGroup: 11, atomRank: 2)
!1057 = !DILocation(line: 348, column: 9, scope: !1047, atomGroup: 11, atomRank: 1)
!1058 = !DILocation(line: 349, column: 9, scope: !1059)
!1059 = distinct !DILexicalBlock(scope: !1047, file: !38, line: 348, column: 111)
!1060 = !DILocation(line: 350, column: 41, scope: !1059)
!1061 = !DILocation(line: 350, column: 52, scope: !1059)
!1062 = !DILocation(line: 350, column: 9, scope: !1059)
!1063 = !DILocation(line: 351, column: 5, scope: !1059)
!1064 = !DILocation(line: 352, column: 9, scope: !1065)
!1065 = distinct !DILexicalBlock(scope: !1047, file: !38, line: 351, column: 12)
!1066 = !DILocation(line: 356, column: 15, scope: !1067, atomGroup: 15, atomRank: 1)
!1067 = distinct !DILexicalBlock(scope: !1068, file: !38, line: 355, column: 29)
!1068 = distinct !DILexicalBlock(scope: !931, file: !38, line: 355, column: 5)
!1069 = distinct !DIAssignID()
!1070 = !DILocation(line: 357, column: 15, scope: !1067, atomGroup: 16, atomRank: 1)
!1071 = distinct !DIAssignID()
!1072 = !DILocation(line: 358, column: 15, scope: !1067, atomGroup: 17, atomRank: 1)
!1073 = distinct !DIAssignID()
!1074 = !DILocation(line: 359, column: 15, scope: !1067, atomGroup: 18, atomRank: 1)
!1075 = distinct !DIAssignID()
!1076 = !DILocation(line: 362, column: 13, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !1067, file: !38, line: 360, column: 20)
!1078 = !DILocation(line: 363, column: 48, scope: !1077)
!1079 = !DILocation(line: 363, column: 59, scope: !1077)
!1080 = !DILocation(line: 363, column: 63, scope: !1077)
!1081 = !DILocation(line: 363, column: 13, scope: !1077)
!1082 = !DILocation(line: 370, column: 9, scope: !1067)
!1083 = !DILocation(line: 356, column: 15, scope: !1067, atomGroup: 186, atomRank: 1)
!1084 = !DILocation(line: 357, column: 15, scope: !1067, atomGroup: 187, atomRank: 1)
!1085 = !DILocation(line: 358, column: 15, scope: !1067, atomGroup: 188, atomRank: 1)
!1086 = !DILocation(line: 359, column: 15, scope: !1067, atomGroup: 189, atomRank: 1)
!1087 = !DILocation(line: 366, column: 13, scope: !1077)
!1088 = !DILocation(line: 367, column: 48, scope: !1077)
!1089 = !DILocation(line: 367, column: 59, scope: !1077)
!1090 = !DILocation(line: 367, column: 80, scope: !1077)
!1091 = !DILocation(line: 367, column: 90, scope: !1077)
!1092 = !DILocation(line: 367, column: 66, scope: !1077)
!1093 = !DILocation(line: 367, column: 13, scope: !1077)
!1094 = !DILocation(line: 374, column: 9, scope: !1095)
!1095 = distinct !DILexicalBlock(scope: !1096, file: !38, line: 373, column: 29)
!1096 = distinct !DILexicalBlock(scope: !931, file: !38, line: 373, column: 5)
!1097 = !DILocation(line: 375, column: 9, scope: !1095)
!1098 = !DILocation(line: 376, column: 13, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1095, file: !38, line: 376, column: 13)
!1100 = !DILocation(line: 376, column: 24, scope: !1099)
!1101 = !DILocation(line: 376, column: 41, scope: !1099)
!1102 = !DILocation(line: 376, column: 64, scope: !1099)
!1103 = !DILocation(line: 376, column: 50, scope: !1099, atomGroup: 27, atomRank: 2)
!1104 = !DILocation(line: 376, column: 72, scope: !1099, atomGroup: 27, atomRank: 1)
!1105 = !DILocation(line: 377, column: 14, scope: !1099)
!1106 = !DILocation(line: 377, column: 30, scope: !1099)
!1107 = !DILocation(line: 377, column: 41, scope: !1099)
!1108 = !DILocation(line: 377, column: 68, scope: !1099)
!1109 = !DILocation(line: 377, column: 57, scope: !1099)
!1110 = !DILocation(line: 377, column: 57, scope: !1099, atomGroup: 28, atomRank: 2)
!1111 = !DILocation(line: 376, column: 72, scope: !1099, atomGroup: 28, atomRank: 1)
!1112 = !DILocation(line: 0, scope: !1099)
!1113 = !DILocation(line: 382, column: 9, scope: !1095)
!1114 = !DILocation(line: 383, column: 39, scope: !1095)
!1115 = !DILocation(line: 383, column: 50, scope: !1095)
!1116 = !DILocation(line: 383, column: 67, scope: !1095)
!1117 = !DILocation(line: 383, column: 9, scope: !1095)
!1118 = !DILocation(line: 376, column: 50, scope: !1099, atomGroup: 196, atomRank: 2)
!1119 = !DILocation(line: 376, column: 72, scope: !1099, atomGroup: 196, atomRank: 1)
!1120 = !DILocation(line: 377, column: 57, scope: !1099, atomGroup: 197, atomRank: 2)
!1121 = !DILocation(line: 376, column: 72, scope: !1099, atomGroup: 197, atomRank: 1)
!1122 = !DILocation(line: 376, column: 50, scope: !1099, atomGroup: 200, atomRank: 2)
!1123 = !DILocation(line: 376, column: 72, scope: !1099, atomGroup: 200, atomRank: 1)
!1124 = !DILocation(line: 377, column: 57, scope: !1099, atomGroup: 201, atomRank: 2)
!1125 = !DILocation(line: 376, column: 72, scope: !1099, atomGroup: 201, atomRank: 1)
!1126 = !DILocation(line: 386, column: 9, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1128, file: !38, line: 385, column: 29)
!1128 = distinct !DILexicalBlock(scope: !931, file: !38, line: 385, column: 5)
!1129 = !DILocation(line: 387, column: 9, scope: !1127)
!1130 = !DILocation(line: 388, column: 13, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1127, file: !38, line: 388, column: 13)
!1132 = !DILocation(line: 388, column: 24, scope: !1131)
!1133 = !DILocation(line: 388, column: 41, scope: !1131)
!1134 = !DILocation(line: 388, column: 62, scope: !1131)
!1135 = !DILocation(line: 388, column: 48, scope: !1131, atomGroup: 34, atomRank: 2)
!1136 = !DILocation(line: 388, column: 70, scope: !1131, atomGroup: 34, atomRank: 1)
!1137 = !DILocation(line: 389, column: 14, scope: !1131)
!1138 = !DILocation(line: 389, column: 30, scope: !1131)
!1139 = !DILocation(line: 389, column: 41, scope: !1131)
!1140 = !DILocation(line: 389, column: 68, scope: !1131)
!1141 = !DILocation(line: 389, column: 57, scope: !1131)
!1142 = !DILocation(line: 389, column: 57, scope: !1131, atomGroup: 35, atomRank: 2)
!1143 = !DILocation(line: 388, column: 70, scope: !1131, atomGroup: 35, atomRank: 1)
!1144 = !DILocation(line: 0, scope: !1131)
!1145 = !DILocation(line: 394, column: 9, scope: !1127)
!1146 = !DILocation(line: 395, column: 39, scope: !1127)
!1147 = !DILocation(line: 395, column: 50, scope: !1127)
!1148 = !DILocation(line: 395, column: 67, scope: !1127)
!1149 = !DILocation(line: 395, column: 9, scope: !1127)
!1150 = !DILocation(line: 388, column: 48, scope: !1131, atomGroup: 204, atomRank: 2)
!1151 = !DILocation(line: 388, column: 70, scope: !1131, atomGroup: 204, atomRank: 1)
!1152 = !DILocation(line: 389, column: 57, scope: !1131, atomGroup: 205, atomRank: 2)
!1153 = !DILocation(line: 388, column: 70, scope: !1131, atomGroup: 205, atomRank: 1)
!1154 = !DILocation(line: 399, column: 9, scope: !1155)
!1155 = distinct !DILexicalBlock(scope: !1156, file: !38, line: 398, column: 29)
!1156 = distinct !DILexicalBlock(scope: !931, file: !38, line: 398, column: 5)
!1157 = !DILocation(line: 400, column: 9, scope: !1155)
!1158 = !DILocation(line: 401, column: 18, scope: !1159)
!1159 = distinct !DILexicalBlock(scope: !1155, file: !38, line: 401, column: 13)
!1160 = !DILocation(line: 401, column: 29, scope: !1159)
!1161 = !DILocation(line: 401, column: 46, scope: !1159)
!1162 = !DILocation(line: 401, column: 63, scope: !1159)
!1163 = !DILocation(line: 401, column: 52, scope: !1159)
!1164 = !DILocation(line: 401, column: 35, scope: !1159)
!1165 = !DILocation(line: 401, column: 75, scope: !1159)
!1166 = !DILocation(line: 401, column: 15, scope: !1159, atomGroup: 41, atomRank: 2)
!1167 = !DILocation(line: 0, scope: !1159)
!1168 = !DILocation(line: 401, column: 15, scope: !1159, atomGroup: 41, atomRank: 1)
!1169 = !DILocation(line: 405, column: 89, scope: !1170)
!1170 = distinct !DILexicalBlock(scope: !1159, file: !38, line: 403, column: 16)
!1171 = !DILocation(line: 401, column: 15, scope: !1159, atomGroup: 209, atomRank: 2)
!1172 = !DILocation(line: 401, column: 15, scope: !1159, atomGroup: 209, atomRank: 1)
!1173 = !DILocation(line: 405, column: 94, scope: !1170)
!1174 = !DILocation(line: 401, column: 15, scope: !1159, atomGroup: 212, atomRank: 2)
!1175 = !DILocation(line: 401, column: 15, scope: !1159, atomGroup: 212, atomRank: 1)
!1176 = !DILocation(line: 408, column: 5, scope: !931)
!1177 = !DILocation(line: 409, column: 41, scope: !931)
!1178 = !DILocation(line: 409, column: 52, scope: !931)
!1179 = !DILocation(line: 409, column: 58, scope: !931)
!1180 = !DILocation(line: 409, column: 64, scope: !931)
!1181 = !DILocation(line: 409, column: 5, scope: !931)
!1182 = !DILocation(line: 412, column: 21, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1184, file: !38, line: 411, column: 29)
!1184 = distinct !DILexicalBlock(scope: !931, file: !38, line: 411, column: 5)
!1185 = !DILocation(line: 412, column: 32, scope: !1183)
!1186 = !DILocation(line: 412, column: 20, scope: !1183)
!1187 = !DILocation(line: 412, column: 9, scope: !1183)
!1188 = !DILocation(line: 414, column: 5, scope: !931)
!1189 = !DILocation(line: 415, column: 23, scope: !931)
!1190 = !DILocation(line: 415, column: 34, scope: !931)
!1191 = !DILocation(line: 415, column: 5, scope: !931)
!1192 = !DILocation(line: 416, column: 1, scope: !931)
!1193 = !DILocation(line: 416, column: 1, scope: !931, atomGroup: 49, atomRank: 1)
!1194 = !DISubprogram(name: "ModeBg_Draw", scope: !26, file: !26, line: 110, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1195 = !DISubprogram(name: "sprintf", scope: !14, file: !14, line: 87, type: !1196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1196 = !DISubroutineType(types: !1197)
!1197 = !{!19, !1198, !1199, null}
!1198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!1199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1200, size: 64)
!1200 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !40)
!1201 = !DISubprogram(name: "Flash_FindLabel", scope: !14, file: !14, line: 105, type: !1202, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1202 = !DISubroutineType(types: !1203)
!1203 = !{null, !816, !1198, !1198, !1204}
!1204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !934, size: 64)
!1205 = !DISubprogram(name: "FlashAnim_Blink", scope: !14, file: !14, line: 110, type: !1206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1206 = !DISubroutineType(types: !1207)
!1207 = !{null, !816, !1204, !345, !19}
!1208 = !DISubprogram(name: "FlashAnim_Talk", scope: !14, file: !14, line: 111, type: !1206, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1209 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !14, file: !14, line: 107, type: !1210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1210 = !DISubroutineType(types: !1211)
!1211 = !{null, !816, !1204, !19, !19}
!1212 = !DISubprogram(name: "Flash_ClipSetAlpha", scope: !14, file: !14, line: 146, type: !1213, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{null, !816, !1204, !179}
!1215 = !DISubprogram(name: "Flash_ClipSetUv", scope: !14, file: !14, line: 108, type: !1216, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1216 = !DISubroutineType(types: !1217)
!1217 = !{null, !816, !1204, !1218}
!1218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !940, size: 64)
!1219 = !DISubprogram(name: "Flash_ClipSetTex", scope: !14, file: !14, line: 109, type: !1220, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1220 = !DISubroutineType(types: !1221)
!1221 = !{null, !816, !1204, !19}
!1222 = !DISubprogram(name: "TextBox_AttachLine", scope: !38, file: !38, line: 19, type: !1223, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1223 = !DISubroutineType(types: !1224)
!1224 = !{null, !816, !1204, !19, !19, !19, !829}
!1225 = !DISubprogram(name: "Flash_Draw", scope: !14, file: !14, line: 102, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1226 = !DISubprogram(name: "Font_FlushAll", scope: !14, file: !14, line: 169, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1227 = !DISubprogram(name: "MsgWin_Draw", scope: !14, file: !14, line: 118, type: !1228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1228 = !DISubroutineType(types: !1229)
!1229 = !{null, !19, !19, !19}
!1230 = distinct !DISubprogram(name: "ModeMenu_Update", scope: !38, file: !38, line: 431, type: !244, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1231, keyInstructions: true)
!1231 = !{!1232}
!1232 = !DILocalVariable(name: "i", scope: !1230, file: !38, line: 432, type: !19)
!1233 = !DILocation(line: 434, column: 10, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !1230, file: !38, line: 434, column: 9)
!1235 = !DILocation(line: 434, column: 21, scope: !1234)
!1236 = !DILocation(line: 434, column: 27, scope: !1234)
!1237 = !DILocation(line: 434, column: 27, scope: !1234, atomGroup: 1, atomRank: 2)
!1238 = !DILocation(line: 434, column: 32, scope: !1234, atomGroup: 1, atomRank: 1)
!1239 = !DILocation(line: 435, column: 21, scope: !1234)
!1240 = !DILocation(line: 435, column: 45, scope: !1234)
!1241 = !DILocation(line: 435, column: 31, scope: !1234, atomGroup: 2, atomRank: 2)
!1242 = !DILocation(line: 435, column: 54, scope: !1234, atomGroup: 2, atomRank: 1)
!1243 = !DILocation(line: 436, column: 13, scope: !1244)
!1244 = distinct !DILexicalBlock(scope: !1245, file: !38, line: 436, column: 13)
!1245 = distinct !DILexicalBlock(scope: !1234, file: !38, line: 435, column: 107)
!1246 = !DILocation(line: 436, column: 30, scope: !1244, atomGroup: 4, atomRank: 2)
!1247 = !DILocation(line: 442, column: 24, scope: !1248)
!1248 = distinct !DILexicalBlock(scope: !1249, file: !38, line: 441, column: 29)
!1249 = distinct !DILexicalBlock(scope: !1230, file: !38, line: 441, column: 5)
!1250 = !DILocation(line: 436, column: 30, scope: !1244, atomGroup: 4, atomRank: 1)
!1251 = !DILocation(line: 437, column: 50, scope: !1252)
!1252 = distinct !DILexicalBlock(scope: !1244, file: !38, line: 436, column: 36)
!1253 = !DILocation(line: 437, column: 69, scope: !1252)
!1254 = !DILocation(line: 437, column: 56, scope: !1252)
!1255 = !DILocation(line: 437, column: 37, scope: !1252)
!1256 = !DILocation(line: 437, column: 94, scope: !1252)
!1257 = !DILocation(line: 437, column: 81, scope: !1252)
!1258 = !DILocation(line: 437, column: 103, scope: !1252, atomGroup: 5, atomRank: 2)
!1259 = !DILocation(line: 437, column: 24, scope: !1252)
!1260 = !DILocation(line: 437, column: 34, scope: !1252, atomGroup: 5, atomRank: 1)
!1261 = !DILocation(line: 438, column: 36, scope: !1252)
!1262 = !DILocation(line: 438, column: 47, scope: !1252)
!1263 = !DILocation(line: 438, column: 69, scope: !1252)
!1264 = !DILocation(line: 438, column: 91, scope: !1252)
!1265 = !DILocation(line: 438, column: 13, scope: !1252)
!1266 = !DILocation(line: 439, column: 9, scope: !1252)
!1267 = !DILocation(line: 0, scope: !1230)
!1268 = !DILocation(line: 442, column: 35, scope: !1248)
!1269 = !DILocation(line: 442, column: 23, scope: !1248)
!1270 = !DILocation(line: 442, column: 9, scope: !1248)
!1271 = !DILocation(line: 444, column: 11, scope: !1272)
!1272 = distinct !DILexicalBlock(scope: !1230, file: !38, line: 444, column: 9)
!1273 = !DILocation(line: 444, column: 22, scope: !1272)
!1274 = !DILocation(line: 444, column: 28, scope: !1272)
!1275 = !DILocation(line: 444, column: 28, scope: !1272, atomGroup: 11, atomRank: 2)
!1276 = !DILocation(line: 444, column: 33, scope: !1272, atomGroup: 11, atomRank: 1)
!1277 = !DILocation(line: 444, column: 57, scope: !1272)
!1278 = !DILocation(line: 444, column: 62, scope: !1272)
!1279 = !DILocation(line: 444, column: 62, scope: !1272, atomGroup: 12, atomRank: 2)
!1280 = !DILocation(line: 444, column: 33, scope: !1272, atomGroup: 12, atomRank: 1)
!1281 = !DILocation(line: 445, column: 9, scope: !1282)
!1282 = distinct !DILexicalBlock(scope: !1272, file: !38, line: 444, column: 68)
!1283 = !DILocation(line: 447, column: 9, scope: !1284)
!1284 = distinct !DILexicalBlock(scope: !1230, file: !38, line: 447, column: 9)
!1285 = !DILocation(line: 447, column: 20, scope: !1284)
!1286 = !DILocation(line: 446, column: 5, scope: !1282)
!1287 = !DILocation(line: 447, column: 26, scope: !1284)
!1288 = !DILocation(line: 447, column: 26, scope: !1284, atomGroup: 13, atomRank: 2)
!1289 = !DILocation(line: 447, column: 26, scope: !1284, atomGroup: 13, atomRank: 1)
!1290 = !DILocation(line: 448, column: 20, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1284, file: !38, line: 447, column: 34)
!1292 = !DILocation(line: 448, column: 27, scope: !1291)
!1293 = !DILocation(line: 448, column: 27, scope: !1291, atomGroup: 14, atomRank: 2)
!1294 = !DILocation(line: 448, column: 27, scope: !1291, atomGroup: 14, atomRank: 1)
!1295 = !DILocation(line: 449, column: 13, scope: !1296)
!1296 = distinct !DILexicalBlock(scope: !1291, file: !38, line: 449, column: 13)
!1297 = !DILocation(line: 449, column: 24, scope: !1296)
!1298 = !DILocation(line: 449, column: 45, scope: !1296)
!1299 = !DILocation(line: 449, column: 31, scope: !1296, atomGroup: 15, atomRank: 2)
!1300 = !DILocation(line: 449, column: 31, scope: !1296, atomGroup: 15, atomRank: 1)
!1301 = !DILocation(line: 450, column: 31, scope: !1302, atomGroup: 16, atomRank: 1)
!1302 = distinct !DILexicalBlock(scope: !1296, file: !38, line: 449, column: 56)
!1303 = !DILocation(line: 451, column: 13, scope: !1302)
!1304 = !DILocation(line: 451, column: 24, scope: !1302)
!1305 = !DILocation(line: 451, column: 30, scope: !1302)
!1306 = !DILocation(line: 451, column: 30, scope: !1302, atomGroup: 17, atomRank: 2)
!1307 = !DILocation(line: 451, column: 30, scope: !1302, atomGroup: 17, atomRank: 1)
!1308 = !DILocation(line: 452, column: 13, scope: !1302)
!1309 = !DILocation(line: 452, column: 24, scope: !1302)
!1310 = !DILocation(line: 452, column: 30, scope: !1302)
!1311 = !DILocation(line: 452, column: 30, scope: !1302, atomGroup: 18, atomRank: 2)
!1312 = !DILocation(line: 452, column: 30, scope: !1302, atomGroup: 18, atomRank: 1)
!1313 = !DILocation(line: 453, column: 9, scope: !1302)
!1314 = !DILocation(line: 455, column: 1, scope: !1230, atomGroup: 19, atomRank: 1)
!1315 = !DISubprogram(name: "Voice_GetStat", scope: !14, file: !14, line: 126, type: !1316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1316 = !DISubroutineType(types: !1317)
!1317 = !{!19, !19}
!1318 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !14, file: !14, line: 127, type: !1319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1319 = !DISubroutineType(types: !1320)
!1320 = !{null, !338, !19, !19}
!1321 = !DISubprogram(name: "Flash_Advance", scope: !14, file: !14, line: 101, type: !926, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1322 = !DISubprogram(name: "MsgWin_Open", scope: !14, file: !14, line: 119, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1323 = distinct !DISubprogram(name: "ModeMenu_PlateGoto", scope: !38, file: !38, line: 458, type: !1324, scopeLine: 458, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1326, keyInstructions: true)
!1324 = !DISubroutineType(types: !1325)
!1325 = !{null, !19, !19, !1198}
!1326 = !{!1327, !1328, !1329, !1330, !1331, !1332}
!1327 = !DILocalVariable(name: "movie", arg: 1, scope: !1323, file: !38, line: 458, type: !19)
!1328 = !DILocalVariable(name: "kind", arg: 2, scope: !1323, file: !38, line: 458, type: !19)
!1329 = !DILocalVariable(name: "label", arg: 3, scope: !1323, file: !38, line: 458, type: !1198)
!1330 = !DILocalVariable(name: "ref", scope: !1323, file: !38, line: 459, type: !934)
!1331 = !DILocalVariable(name: "name", scope: !1323, file: !38, line: 460, type: !949)
!1332 = !DILocalVariable(name: "flash", scope: !1323, file: !38, line: 461, type: !955)
!1333 = distinct !DIAssignID()
!1334 = !DILocation(line: 0, scope: !1323)
!1335 = distinct !DIAssignID()
!1336 = !DILocation(line: 459, column: 5, scope: !1323)
!1337 = !DILocation(line: 460, column: 5, scope: !1323)
!1338 = !DILocation(line: 463, column: 14, scope: !1339, atomGroup: 2, atomRank: 2)
!1339 = distinct !DILexicalBlock(scope: !1323, file: !38, line: 463, column: 9)
!1340 = !DILocation(line: 463, column: 14, scope: !1339, atomGroup: 2, atomRank: 1)
!1341 = !DILocation(line: 461, column: 38, scope: !1323)
!1342 = !DILocation(line: 461, column: 49, scope: !1323)
!1343 = !DILocation(line: 461, column: 38, scope: !1323, atomGroup: 1, atomRank: 2)
!1344 = !DILocation(line: 464, column: 54, scope: !1345)
!1345 = distinct !DILexicalBlock(scope: !1339, file: !38, line: 463, column: 20)
!1346 = !DILocation(line: 464, column: 43, scope: !1345)
!1347 = !DILocation(line: 464, column: 77, scope: !1345)
!1348 = !DILocation(line: 464, column: 64, scope: !1345)
!1349 = !DILocation(line: 464, column: 81, scope: !1345)
!1350 = !DILocation(line: 464, column: 9, scope: !1345)
!1351 = !DILocation(line: 465, column: 25, scope: !1345)
!1352 = !DILocation(line: 465, column: 9, scope: !1345)
!1353 = !DILocation(line: 466, column: 9, scope: !1345)
!1354 = !DILocation(line: 467, column: 5, scope: !1345)
!1355 = !DILocation(line: 468, column: 1, scope: !1323)
!1356 = !DILocation(line: 468, column: 1, scope: !1323, atomGroup: 3, atomRank: 1)
!1357 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !14, file: !14, line: 106, type: !1358, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1358 = !DISubroutineType(types: !1359)
!1359 = !{null, !816, !1204, !1198}
!1360 = distinct !DISubprogram(name: "ModeMenu_Input", scope: !38, file: !38, line: 482, type: !1361, scopeLine: 482, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1363, keyInstructions: true)
!1361 = !DISubroutineType(types: !1362)
!1362 = !{null, !345}
!1363 = !{!1364}
!1364 = !DILocalVariable(name: "result", arg: 1, scope: !1360, file: !38, line: 482, type: !345)
!1365 = distinct !DIAssignID()
!1366 = !DILocation(line: 0, scope: !1323, inlinedAt: !1367)
!1367 = distinct !DILocation(line: 543, column: 13, scope: !1368)
!1368 = distinct !DILexicalBlock(scope: !1369, file: !38, line: 542, column: 49)
!1369 = distinct !DILexicalBlock(scope: !1370, file: !38, line: 542, column: 20)
!1370 = distinct !DILexicalBlock(scope: !1371, file: !38, line: 537, column: 13)
!1371 = distinct !DILexicalBlock(scope: !1360, file: !38, line: 490, column: 31)
!1372 = distinct !DIAssignID()
!1373 = distinct !DIAssignID()
!1374 = !DILocation(line: 0, scope: !1323, inlinedAt: !1375)
!1375 = distinct !DILocation(line: 522, column: 13, scope: !1376)
!1376 = distinct !DILexicalBlock(scope: !1377, file: !38, line: 520, column: 49)
!1377 = distinct !DILexicalBlock(scope: !1378, file: !38, line: 520, column: 20)
!1378 = distinct !DILexicalBlock(scope: !1379, file: !38, line: 506, column: 20)
!1379 = distinct !DILexicalBlock(scope: !1371, file: !38, line: 492, column: 13)
!1380 = distinct !DIAssignID()
!1381 = distinct !DIAssignID()
!1382 = !DILocation(line: 0, scope: !1323, inlinedAt: !1383)
!1383 = distinct !DILocation(line: 504, column: 17, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1385, file: !38, line: 495, column: 98)
!1385 = distinct !DILexicalBlock(scope: !1386, file: !38, line: 494, column: 17)
!1386 = distinct !DILexicalBlock(scope: !1379, file: !38, line: 492, column: 37)
!1387 = distinct !DIAssignID()
!1388 = distinct !DIAssignID()
!1389 = !DILocation(line: 0, scope: !1323, inlinedAt: !1390)
!1390 = distinct !DILocation(line: 496, column: 17, scope: !1384)
!1391 = distinct !DIAssignID()
!1392 = distinct !DIAssignID()
!1393 = !DILocation(line: 0, scope: !1323, inlinedAt: !1394)
!1394 = distinct !DILocation(line: 487, column: 9, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1396, file: !38, line: 486, column: 34)
!1396 = distinct !DILexicalBlock(scope: !1360, file: !38, line: 486, column: 9)
!1397 = distinct !DIAssignID()
!1398 = !DILocation(line: 0, scope: !1360)
!1399 = !DILocation(line: 483, column: 11, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1360, file: !38, line: 483, column: 9)
!1401 = !DILocation(line: 483, column: 31, scope: !1400)
!1402 = !DILocation(line: 483, column: 37, scope: !1400)
!1403 = !DILocation(line: 483, column: 37, scope: !1400, atomGroup: 1, atomRank: 2)
!1404 = !DILocation(line: 483, column: 9, scope: !1400, atomGroup: 1, atomRank: 1)
!1405 = !DILocation(line: 486, column: 22, scope: !1396)
!1406 = !DILocation(line: 486, column: 28, scope: !1396)
!1407 = !DILocation(line: 486, column: 28, scope: !1396, atomGroup: 3, atomRank: 2)
!1408 = !DILocation(line: 486, column: 9, scope: !1396, atomGroup: 3, atomRank: 1)
!1409 = !DILocation(line: 459, column: 5, scope: !1323, inlinedAt: !1394)
!1410 = !DILocation(line: 460, column: 5, scope: !1323, inlinedAt: !1394)
!1411 = !DILocation(line: 461, column: 49, scope: !1323, inlinedAt: !1394)
!1412 = !DILocation(line: 464, column: 54, scope: !1345, inlinedAt: !1394)
!1413 = !DILocation(line: 464, column: 43, scope: !1345, inlinedAt: !1394)
!1414 = !DILocation(line: 464, column: 77, scope: !1345, inlinedAt: !1394)
!1415 = !DILocation(line: 464, column: 64, scope: !1345, inlinedAt: !1394)
!1416 = !DILocation(line: 464, column: 81, scope: !1345, inlinedAt: !1394)
!1417 = !DILocation(line: 464, column: 9, scope: !1345, inlinedAt: !1394)
!1418 = !DILocation(line: 465, column: 25, scope: !1345, inlinedAt: !1394)
!1419 = !DILocation(line: 465, column: 9, scope: !1345, inlinedAt: !1394)
!1420 = !DILocation(line: 466, column: 9, scope: !1345, inlinedAt: !1394)
!1421 = !DILocation(line: 468, column: 1, scope: !1323, inlinedAt: !1394)
!1422 = !DILocation(line: 488, column: 9, scope: !1395)
!1423 = !DILocation(line: 488, column: 20, scope: !1395)
!1424 = !DILocation(line: 488, column: 26, scope: !1395)
!1425 = !DILocation(line: 488, column: 26, scope: !1395, atomGroup: 4, atomRank: 2)
!1426 = !DILocation(line: 488, column: 26, scope: !1395, atomGroup: 4, atomRank: 1)
!1427 = !DILocation(line: 490, column: 13, scope: !1360)
!1428 = !DILocation(line: 489, column: 5, scope: !1395)
!1429 = !DILocation(line: 490, column: 24, scope: !1360)
!1430 = !DILocation(line: 490, column: 24, scope: !1360, atomGroup: 5, atomRank: 2)
!1431 = !DILocation(line: 490, column: 5, scope: !1360, atomGroup: 5, atomRank: 1)
!1432 = !DILocation(line: 492, column: 21, scope: !1379)
!1433 = !DILocation(line: 492, column: 32, scope: !1379)
!1434 = !DILocation(line: 492, column: 32, scope: !1379, atomGroup: 6, atomRank: 2)
!1435 = !DILocation(line: 492, column: 32, scope: !1379, atomGroup: 6, atomRank: 1)
!1436 = !DILocation(line: 493, column: 24, scope: !1386)
!1437 = !DILocation(line: 493, column: 31, scope: !1386, atomGroup: 7, atomRank: 1)
!1438 = !DILocation(line: 494, column: 17, scope: !1385)
!1439 = !DILocation(line: 494, column: 28, scope: !1385)
!1440 = !DILocation(line: 494, column: 46, scope: !1385)
!1441 = !DILocation(line: 494, column: 53, scope: !1385, atomGroup: 8, atomRank: 2)
!1442 = !DILocation(line: 494, column: 57, scope: !1385, atomGroup: 8, atomRank: 1)
!1443 = !DILocation(line: 495, column: 17, scope: !1385)
!1444 = !DILocation(line: 495, column: 89, scope: !1385)
!1445 = !DILocation(line: 495, column: 75, scope: !1385, atomGroup: 9, atomRank: 2)
!1446 = !DILocation(line: 494, column: 57, scope: !1385, atomGroup: 9, atomRank: 1)
!1447 = !DILocation(line: 459, column: 5, scope: !1323, inlinedAt: !1390)
!1448 = !DILocation(line: 460, column: 5, scope: !1323, inlinedAt: !1390)
!1449 = !DILocation(line: 461, column: 49, scope: !1323, inlinedAt: !1390)
!1450 = !DILocation(line: 464, column: 43, scope: !1345, inlinedAt: !1390)
!1451 = !DILocation(line: 464, column: 77, scope: !1345, inlinedAt: !1390)
!1452 = !DILocation(line: 464, column: 64, scope: !1345, inlinedAt: !1390)
!1453 = !DILocation(line: 464, column: 81, scope: !1345, inlinedAt: !1390)
!1454 = !DILocation(line: 464, column: 9, scope: !1345, inlinedAt: !1390)
!1455 = !DILocation(line: 465, column: 25, scope: !1345, inlinedAt: !1390)
!1456 = !DILocation(line: 465, column: 9, scope: !1345, inlinedAt: !1390)
!1457 = !DILocation(line: 466, column: 9, scope: !1345, inlinedAt: !1390)
!1458 = !DILocation(line: 468, column: 1, scope: !1323, inlinedAt: !1390)
!1459 = !DILocation(line: 497, column: 17, scope: !1384)
!1460 = !DILocation(line: 497, column: 28, scope: !1384)
!1461 = !DILocation(line: 497, column: 46, scope: !1384)
!1462 = !DILocation(line: 497, column: 52, scope: !1384)
!1463 = !DILocation(line: 497, column: 52, scope: !1384, atomGroup: 10, atomRank: 2)
!1464 = !DILocation(line: 497, column: 52, scope: !1384, atomGroup: 10, atomRank: 1)
!1465 = !DILocation(line: 498, column: 21, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1384, file: !38, line: 498, column: 21)
!1467 = !DILocation(line: 498, column: 32, scope: !1466)
!1468 = !DILocation(line: 498, column: 50, scope: !1466)
!1469 = !DILocation(line: 498, column: 70, scope: !1466)
!1470 = !DILocation(line: 498, column: 57, scope: !1466, atomGroup: 11, atomRank: 2)
!1471 = !DILocation(line: 498, column: 57, scope: !1466, atomGroup: 11, atomRank: 1)
!1472 = !DILocation(line: 499, column: 49, scope: !1473)
!1473 = distinct !DILexicalBlock(scope: !1466, file: !38, line: 498, column: 75)
!1474 = !DILocation(line: 499, column: 37, scope: !1473)
!1475 = !DILocation(line: 499, column: 21, scope: !1473)
!1476 = !DILocation(line: 500, column: 40, scope: !1473)
!1477 = !DILocation(line: 500, column: 51, scope: !1473)
!1478 = !DILocation(line: 500, column: 51, scope: !1473, atomGroup: 12, atomRank: 2)
!1479 = !DILocation(line: 500, column: 32, scope: !1473)
!1480 = !DILocation(line: 500, column: 38, scope: !1473, atomGroup: 12, atomRank: 1)
!1481 = !DILocation(line: 501, column: 21, scope: !1473)
!1482 = !DILocation(line: 501, column: 32, scope: !1473)
!1483 = !DILocation(line: 501, column: 35, scope: !1473)
!1484 = !DILocation(line: 501, column: 35, scope: !1473, atomGroup: 13, atomRank: 2)
!1485 = !DILocation(line: 501, column: 35, scope: !1473, atomGroup: 13, atomRank: 1)
!1486 = !DILocation(line: 502, column: 21, scope: !1473)
!1487 = !DILocation(line: 502, column: 32, scope: !1473)
!1488 = !DILocation(line: 502, column: 38, scope: !1473)
!1489 = !DILocation(line: 502, column: 38, scope: !1473, atomGroup: 14, atomRank: 2)
!1490 = !DILocation(line: 502, column: 38, scope: !1473, atomGroup: 14, atomRank: 1)
!1491 = !DILocation(line: 461, column: 38, scope: !1323, inlinedAt: !1383)
!1492 = !DILocation(line: 464, column: 77, scope: !1345, inlinedAt: !1383)
!1493 = !DILocation(line: 503, column: 17, scope: !1473)
!1494 = !DILocation(line: 459, column: 5, scope: !1323, inlinedAt: !1383)
!1495 = !DILocation(line: 460, column: 5, scope: !1323, inlinedAt: !1383)
!1496 = !DILocation(line: 461, column: 49, scope: !1323, inlinedAt: !1383)
!1497 = !DILocation(line: 464, column: 54, scope: !1345, inlinedAt: !1383)
!1498 = !DILocation(line: 464, column: 43, scope: !1345, inlinedAt: !1383)
!1499 = !DILocation(line: 464, column: 64, scope: !1345, inlinedAt: !1383)
!1500 = !DILocation(line: 464, column: 81, scope: !1345, inlinedAt: !1383)
!1501 = !DILocation(line: 464, column: 9, scope: !1345, inlinedAt: !1383)
!1502 = !DILocation(line: 465, column: 25, scope: !1345, inlinedAt: !1383)
!1503 = !DILocation(line: 465, column: 9, scope: !1345, inlinedAt: !1383)
!1504 = !DILocation(line: 466, column: 9, scope: !1345, inlinedAt: !1383)
!1505 = !DILocation(line: 468, column: 1, scope: !1323, inlinedAt: !1383)
!1506 = !DILocation(line: 504, column: 84, scope: !1384)
!1507 = !DILocation(line: 504, column: 96, scope: !1384)
!1508 = !DILocation(line: 504, column: 115, scope: !1384)
!1509 = !DILocation(line: 504, column: 102, scope: !1384)
!1510 = !DILocation(line: 504, column: 83, scope: !1384)
!1511 = !DILocation(line: 504, column: 140, scope: !1384)
!1512 = !DILocation(line: 504, column: 127, scope: !1384)
!1513 = !DILocation(line: 504, column: 149, scope: !1384, atomGroup: 15, atomRank: 2)
!1514 = !DILocation(line: 504, column: 69, scope: !1384)
!1515 = !DILocation(line: 504, column: 79, scope: !1384, atomGroup: 15, atomRank: 1)
!1516 = !DILocation(line: 504, column: 178, scope: !1384)
!1517 = !DILocation(line: 504, column: 189, scope: !1384)
!1518 = !DILocation(line: 504, column: 211, scope: !1384)
!1519 = !DILocation(line: 504, column: 233, scope: !1384)
!1520 = !DILocation(line: 504, column: 155, scope: !1384)
!1521 = !DILocation(line: 94, column: 9, scope: !351, inlinedAt: !1522)
!1522 = distinct !DILocation(line: 504, column: 245, scope: !1384)
!1523 = !DILocation(line: 94, column: 20, scope: !351, inlinedAt: !1522)
!1524 = !DILocation(line: 94, column: 26, scope: !351, inlinedAt: !1522)
!1525 = !DILocation(line: 94, column: 26, scope: !351, inlinedAt: !1522, atomGroup: 1, atomRank: 2)
!1526 = !DILocation(line: 94, column: 26, scope: !351, inlinedAt: !1522, atomGroup: 1, atomRank: 1)
!1527 = !DILocation(line: 95, column: 26, scope: !357, inlinedAt: !1522, atomGroup: 2, atomRank: 2)
!1528 = !DILocation(line: 95, column: 26, scope: !357, inlinedAt: !1522, atomGroup: 2, atomRank: 1)
!1529 = !DILocation(line: 96, column: 5, scope: !357, inlinedAt: !1522)
!1530 = !DILocation(line: 97, column: 20, scope: !361, inlinedAt: !1522)
!1531 = !DILocation(line: 97, column: 30, scope: !361, inlinedAt: !1522, atomGroup: 3, atomRank: 1)
!1532 = !DILocation(line: 99, column: 5, scope: !349, inlinedAt: !1522)
!1533 = !DILocation(line: 99, column: 16, scope: !349, inlinedAt: !1522)
!1534 = !DILocation(line: 99, column: 22, scope: !349, inlinedAt: !1522)
!1535 = !DILocation(line: 99, column: 22, scope: !349, inlinedAt: !1522, atomGroup: 4, atomRank: 2)
!1536 = !DILocation(line: 99, column: 22, scope: !349, inlinedAt: !1522, atomGroup: 4, atomRank: 1)
!1537 = !DILocation(line: 505, column: 13, scope: !1384)
!1538 = !DILocation(line: 506, column: 39, scope: !1378)
!1539 = !DILocation(line: 506, column: 39, scope: !1378, atomGroup: 16, atomRank: 2)
!1540 = !DILocation(line: 506, column: 39, scope: !1378, atomGroup: 16, atomRank: 1)
!1541 = !DILocation(line: 507, column: 24, scope: !1542)
!1542 = distinct !DILexicalBlock(scope: !1378, file: !38, line: 506, column: 44)
!1543 = !DILocation(line: 507, column: 31, scope: !1542, atomGroup: 17, atomRank: 1)
!1544 = !DILocation(line: 508, column: 17, scope: !1545)
!1545 = distinct !DILexicalBlock(scope: !1542, file: !38, line: 508, column: 17)
!1546 = !DILocation(line: 508, column: 28, scope: !1545)
!1547 = !DILocation(line: 508, column: 46, scope: !1545)
!1548 = !DILocation(line: 508, column: 66, scope: !1545)
!1549 = !DILocation(line: 508, column: 76, scope: !1545)
!1550 = !DILocation(line: 508, column: 53, scope: !1545, atomGroup: 18, atomRank: 2)
!1551 = !DILocation(line: 508, column: 80, scope: !1545, atomGroup: 18, atomRank: 1)
!1552 = !DILocation(line: 509, column: 17, scope: !1545)
!1553 = !DILocation(line: 509, column: 89, scope: !1545)
!1554 = !DILocation(line: 509, column: 75, scope: !1545, atomGroup: 19, atomRank: 2)
!1555 = !DILocation(line: 508, column: 80, scope: !1545, atomGroup: 19, atomRank: 1)
!1556 = !DILocation(line: 510, column: 17, scope: !1557)
!1557 = distinct !DILexicalBlock(scope: !1545, file: !38, line: 509, column: 98)
!1558 = !DILocation(line: 511, column: 17, scope: !1557)
!1559 = !DILocation(line: 511, column: 28, scope: !1557)
!1560 = !DILocation(line: 511, column: 46, scope: !1557)
!1561 = !DILocation(line: 511, column: 52, scope: !1557)
!1562 = !DILocation(line: 511, column: 52, scope: !1557, atomGroup: 20, atomRank: 2)
!1563 = !DILocation(line: 511, column: 52, scope: !1557, atomGroup: 20, atomRank: 1)
!1564 = !DILocation(line: 512, column: 21, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1557, file: !38, line: 512, column: 21)
!1566 = !DILocation(line: 512, column: 32, scope: !1565)
!1567 = !DILocation(line: 512, column: 50, scope: !1565)
!1568 = !DILocation(line: 512, column: 70, scope: !1565)
!1569 = !DILocation(line: 512, column: 57, scope: !1565, atomGroup: 21, atomRank: 2)
!1570 = !DILocation(line: 512, column: 57, scope: !1565, atomGroup: 21, atomRank: 1)
!1571 = !DILocation(line: 513, column: 49, scope: !1572)
!1572 = distinct !DILexicalBlock(scope: !1565, file: !38, line: 512, column: 78)
!1573 = !DILocation(line: 513, column: 37, scope: !1572)
!1574 = !DILocation(line: 513, column: 21, scope: !1572)
!1575 = !DILocation(line: 514, column: 40, scope: !1572)
!1576 = !DILocation(line: 514, column: 51, scope: !1572)
!1577 = !DILocation(line: 514, column: 51, scope: !1572, atomGroup: 22, atomRank: 2)
!1578 = !DILocation(line: 514, column: 32, scope: !1572)
!1579 = !DILocation(line: 514, column: 38, scope: !1572, atomGroup: 22, atomRank: 1)
!1580 = !DILocation(line: 515, column: 21, scope: !1572)
!1581 = !DILocation(line: 515, column: 32, scope: !1572)
!1582 = !DILocation(line: 515, column: 35, scope: !1572)
!1583 = !DILocation(line: 515, column: 35, scope: !1572, atomGroup: 23, atomRank: 2)
!1584 = !DILocation(line: 515, column: 35, scope: !1572, atomGroup: 23, atomRank: 1)
!1585 = !DILocation(line: 516, column: 21, scope: !1572)
!1586 = !DILocation(line: 516, column: 32, scope: !1572)
!1587 = !DILocation(line: 516, column: 38, scope: !1572)
!1588 = !DILocation(line: 516, column: 38, scope: !1572, atomGroup: 24, atomRank: 2)
!1589 = !DILocation(line: 516, column: 38, scope: !1572, atomGroup: 24, atomRank: 1)
!1590 = !DILocation(line: 517, column: 17, scope: !1572)
!1591 = !DILocation(line: 518, column: 17, scope: !1557)
!1592 = !DILocation(line: 518, column: 84, scope: !1557)
!1593 = !DILocation(line: 518, column: 96, scope: !1557)
!1594 = !DILocation(line: 518, column: 115, scope: !1557)
!1595 = !DILocation(line: 518, column: 102, scope: !1557)
!1596 = !DILocation(line: 518, column: 83, scope: !1557)
!1597 = !DILocation(line: 518, column: 140, scope: !1557)
!1598 = !DILocation(line: 518, column: 127, scope: !1557)
!1599 = !DILocation(line: 518, column: 149, scope: !1557, atomGroup: 25, atomRank: 2)
!1600 = !DILocation(line: 518, column: 69, scope: !1557)
!1601 = !DILocation(line: 518, column: 79, scope: !1557, atomGroup: 25, atomRank: 1)
!1602 = !DILocation(line: 518, column: 178, scope: !1557)
!1603 = !DILocation(line: 518, column: 189, scope: !1557)
!1604 = !DILocation(line: 518, column: 211, scope: !1557)
!1605 = !DILocation(line: 518, column: 233, scope: !1557)
!1606 = !DILocation(line: 518, column: 155, scope: !1557)
!1607 = !DILocation(line: 94, column: 9, scope: !351, inlinedAt: !1608)
!1608 = distinct !DILocation(line: 518, column: 245, scope: !1557)
!1609 = !DILocation(line: 94, column: 20, scope: !351, inlinedAt: !1608)
!1610 = !DILocation(line: 94, column: 26, scope: !351, inlinedAt: !1608)
!1611 = !DILocation(line: 94, column: 26, scope: !351, inlinedAt: !1608, atomGroup: 1, atomRank: 2)
!1612 = !DILocation(line: 94, column: 26, scope: !351, inlinedAt: !1608, atomGroup: 1, atomRank: 1)
!1613 = !DILocation(line: 95, column: 26, scope: !357, inlinedAt: !1608, atomGroup: 2, atomRank: 2)
!1614 = !DILocation(line: 95, column: 26, scope: !357, inlinedAt: !1608, atomGroup: 2, atomRank: 1)
!1615 = !DILocation(line: 96, column: 5, scope: !357, inlinedAt: !1608)
!1616 = !DILocation(line: 97, column: 20, scope: !361, inlinedAt: !1608)
!1617 = !DILocation(line: 97, column: 30, scope: !361, inlinedAt: !1608, atomGroup: 3, atomRank: 1)
!1618 = !DILocation(line: 99, column: 5, scope: !349, inlinedAt: !1608)
!1619 = !DILocation(line: 99, column: 16, scope: !349, inlinedAt: !1608)
!1620 = !DILocation(line: 99, column: 22, scope: !349, inlinedAt: !1608)
!1621 = !DILocation(line: 99, column: 22, scope: !349, inlinedAt: !1608, atomGroup: 4, atomRank: 2)
!1622 = !DILocation(line: 99, column: 22, scope: !349, inlinedAt: !1608, atomGroup: 4, atomRank: 1)
!1623 = !DILocation(line: 519, column: 13, scope: !1557)
!1624 = !DILocation(line: 520, column: 28, scope: !1377)
!1625 = !DILocation(line: 520, column: 40, scope: !1377)
!1626 = !DILocation(line: 520, column: 40, scope: !1377, atomGroup: 26, atomRank: 2)
!1627 = !DILocation(line: 520, column: 40, scope: !1377, atomGroup: 26, atomRank: 1)
!1628 = !DILocation(line: 521, column: 24, scope: !1376)
!1629 = !DILocation(line: 521, column: 31, scope: !1376, atomGroup: 27, atomRank: 1)
!1630 = !DILocation(line: 459, column: 5, scope: !1323, inlinedAt: !1375)
!1631 = !DILocation(line: 460, column: 5, scope: !1323, inlinedAt: !1375)
!1632 = !DILocation(line: 461, column: 38, scope: !1323, inlinedAt: !1375)
!1633 = !DILocation(line: 461, column: 49, scope: !1323, inlinedAt: !1375)
!1634 = !DILocation(line: 464, column: 54, scope: !1345, inlinedAt: !1375)
!1635 = !DILocation(line: 464, column: 43, scope: !1345, inlinedAt: !1375)
!1636 = !DILocation(line: 464, column: 77, scope: !1345, inlinedAt: !1375)
!1637 = !DILocation(line: 464, column: 64, scope: !1345, inlinedAt: !1375)
!1638 = !DILocation(line: 464, column: 81, scope: !1345, inlinedAt: !1375)
!1639 = !DILocation(line: 464, column: 9, scope: !1345, inlinedAt: !1375)
!1640 = !DILocation(line: 465, column: 25, scope: !1345, inlinedAt: !1375)
!1641 = !DILocation(line: 465, column: 9, scope: !1345, inlinedAt: !1375)
!1642 = !DILocation(line: 466, column: 9, scope: !1345, inlinedAt: !1375)
!1643 = !DILocation(line: 468, column: 1, scope: !1323, inlinedAt: !1375)
!1644 = !DILocation(line: 523, column: 13, scope: !1376)
!1645 = !DILocation(line: 523, column: 24, scope: !1376)
!1646 = !DILocation(line: 523, column: 29, scope: !1376, atomGroup: 28, atomRank: 1)
!1647 = !DILocation(line: 524, column: 13, scope: !1376)
!1648 = !DILocation(line: 524, column: 24, scope: !1376)
!1649 = !DILocation(line: 524, column: 31, scope: !1376, atomGroup: 29, atomRank: 1)
!1650 = !DILocation(line: 525, column: 36, scope: !1376)
!1651 = !DILocation(line: 525, column: 47, scope: !1376)
!1652 = !DILocation(line: 525, column: 67, scope: !1376)
!1653 = !DILocation(line: 525, column: 86, scope: !1376)
!1654 = !DILocation(line: 525, column: 73, scope: !1376)
!1655 = !DILocation(line: 525, column: 54, scope: !1376)
!1656 = !DILocation(line: 525, column: 99, scope: !1376)
!1657 = !DILocation(line: 525, column: 105, scope: !1376)
!1658 = !DILocation(line: 525, column: 121, scope: !1376, atomGroup: 30, atomRank: 2)
!1659 = !DILocation(line: 525, column: 24, scope: !1376)
!1660 = !DILocation(line: 525, column: 34, scope: !1376, atomGroup: 30, atomRank: 1)
!1661 = !DILocation(line: 526, column: 13, scope: !1376)
!1662 = !DILocation(line: 526, column: 24, scope: !1376)
!1663 = !DILocation(line: 526, column: 30, scope: !1376)
!1664 = !DILocation(line: 526, column: 30, scope: !1376, atomGroup: 31, atomRank: 2)
!1665 = !DILocation(line: 526, column: 30, scope: !1376, atomGroup: 31, atomRank: 1)
!1666 = !DILocation(line: 527, column: 13, scope: !1376)
!1667 = !DILocation(line: 527, column: 24, scope: !1376)
!1668 = !DILocation(line: 527, column: 30, scope: !1376, atomGroup: 32, atomRank: 1)
!1669 = !DILocation(line: 529, column: 9, scope: !1376)
!1670 = !DILocation(line: 529, column: 40, scope: !1671)
!1671 = distinct !DILexicalBlock(scope: !1377, file: !38, line: 529, column: 20)
!1672 = !DILocation(line: 529, column: 40, scope: !1671, atomGroup: 33, atomRank: 2)
!1673 = !DILocation(line: 529, column: 40, scope: !1671, atomGroup: 33, atomRank: 1)
!1674 = !DILocation(line: 530, column: 24, scope: !1675)
!1675 = distinct !DILexicalBlock(scope: !1671, file: !38, line: 529, column: 49)
!1676 = !DILocation(line: 530, column: 31, scope: !1675, atomGroup: 34, atomRank: 1)
!1677 = !DILocation(line: 531, column: 13, scope: !1675)
!1678 = !DILocation(line: 532, column: 21, scope: !1675, atomGroup: 35, atomRank: 1)
!1679 = !DILocation(line: 534, column: 9, scope: !1675)
!1680 = !DILocation(line: 537, column: 21, scope: !1370)
!1681 = !DILocation(line: 537, column: 33, scope: !1370)
!1682 = !DILocation(line: 537, column: 33, scope: !1370, atomGroup: 37, atomRank: 2)
!1683 = !DILocation(line: 537, column: 33, scope: !1370, atomGroup: 37, atomRank: 1)
!1684 = !DILocation(line: 538, column: 24, scope: !1685)
!1685 = distinct !DILexicalBlock(scope: !1370, file: !38, line: 537, column: 43)
!1686 = !DILocation(line: 538, column: 30, scope: !1685)
!1687 = !DILocation(line: 538, column: 30, scope: !1685, atomGroup: 38, atomRank: 2)
!1688 = !DILocation(line: 538, column: 30, scope: !1685, atomGroup: 38, atomRank: 1)
!1689 = !DILocation(line: 539, column: 13, scope: !1685)
!1690 = !DILocation(line: 539, column: 24, scope: !1685)
!1691 = !DILocation(line: 539, column: 30, scope: !1685)
!1692 = !DILocation(line: 539, column: 30, scope: !1685, atomGroup: 39, atomRank: 2)
!1693 = !DILocation(line: 539, column: 30, scope: !1685, atomGroup: 39, atomRank: 1)
!1694 = !DILocation(line: 540, column: 13, scope: !1685)
!1695 = !DILocation(line: 540, column: 24, scope: !1685)
!1696 = !DILocation(line: 540, column: 30, scope: !1685, atomGroup: 40, atomRank: 1)
!1697 = !DILocation(line: 542, column: 9, scope: !1685)
!1698 = !DILocation(line: 542, column: 40, scope: !1369)
!1699 = !DILocation(line: 542, column: 40, scope: !1369, atomGroup: 41, atomRank: 2)
!1700 = !DILocation(line: 542, column: 40, scope: !1369, atomGroup: 41, atomRank: 1)
!1701 = !DILocation(line: 459, column: 5, scope: !1323, inlinedAt: !1367)
!1702 = !DILocation(line: 460, column: 5, scope: !1323, inlinedAt: !1367)
!1703 = !DILocation(line: 461, column: 49, scope: !1323, inlinedAt: !1367)
!1704 = !DILocation(line: 464, column: 54, scope: !1345, inlinedAt: !1367)
!1705 = !DILocation(line: 464, column: 43, scope: !1345, inlinedAt: !1367)
!1706 = !DILocation(line: 464, column: 77, scope: !1345, inlinedAt: !1367)
!1707 = !DILocation(line: 464, column: 64, scope: !1345, inlinedAt: !1367)
!1708 = !DILocation(line: 464, column: 81, scope: !1345, inlinedAt: !1367)
!1709 = !DILocation(line: 464, column: 9, scope: !1345, inlinedAt: !1367)
!1710 = !DILocation(line: 465, column: 25, scope: !1345, inlinedAt: !1367)
!1711 = !DILocation(line: 465, column: 9, scope: !1345, inlinedAt: !1367)
!1712 = !DILocation(line: 466, column: 9, scope: !1345, inlinedAt: !1367)
!1713 = !DILocation(line: 468, column: 1, scope: !1323, inlinedAt: !1367)
!1714 = !DILocation(line: 544, column: 30, scope: !1368)
!1715 = !DILocation(line: 544, column: 41, scope: !1368)
!1716 = !DILocation(line: 544, column: 29, scope: !1368)
!1717 = !DILocation(line: 544, column: 13, scope: !1368)
!1718 = !DILocation(line: 545, column: 13, scope: !1368)
!1719 = !DILocation(line: 546, column: 37, scope: !1368)
!1720 = !DILocation(line: 546, column: 48, scope: !1368)
!1721 = !DILocation(line: 546, column: 71, scope: !1368)
!1722 = !DILocation(line: 546, column: 58, scope: !1368)
!1723 = !DILocation(line: 546, column: 80, scope: !1368, atomGroup: 42, atomRank: 2)
!1724 = !DILocation(line: 546, column: 24, scope: !1368)
!1725 = !DILocation(line: 546, column: 34, scope: !1368, atomGroup: 42, atomRank: 1)
!1726 = !DILocation(line: 546, column: 109, scope: !1368)
!1727 = !DILocation(line: 546, column: 120, scope: !1368)
!1728 = !DILocation(line: 546, column: 142, scope: !1368)
!1729 = !DILocation(line: 546, column: 164, scope: !1368)
!1730 = !DILocation(line: 546, column: 86, scope: !1368)
!1731 = !DILocation(line: 547, column: 13, scope: !1368)
!1732 = !DILocation(line: 547, column: 24, scope: !1368)
!1733 = !DILocation(line: 547, column: 30, scope: !1368, atomGroup: 43, atomRank: 1)
!1734 = !DILocation(line: 549, column: 9, scope: !1368)
!1735 = !DILocation(line: 0, scope: !1371)
!1736 = !DILocation(line: 552, column: 1, scope: !1360, atomGroup: 45, atomRank: 1)
!1737 = !DISubprogram(name: "Flash_GotoLabel", scope: !14, file: !14, line: 104, type: !1738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1738 = !DISubroutineType(types: !1739)
!1739 = !{null, !816, !1198, !19}
!1740 = !DISubprogram(name: "Snd_PlaySe", scope: !14, file: !14, line: 130, type: !1741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1741 = !DISubroutineType(types: !1742)
!1742 = !{!19, !6, !19}
!1743 = !DISubprogram(name: "ColorFade_StartOut", scope: !14, file: !14, line: 140, type: !1744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{null, !19, !19, !19, !19}
!1746 = distinct !DISubprogram(name: "ModeMenu_UpdateStep", scope: !38, file: !38, line: 555, type: !244, scopeLine: 555, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1747 = !DILocation(line: 556, column: 9, scope: !1748)
!1748 = distinct !DILexicalBlock(scope: !1746, file: !38, line: 556, column: 9)
!1749 = !DILocation(line: 556, column: 20, scope: !1748)
!1750 = !DILocation(line: 556, column: 25, scope: !1748, atomGroup: 1, atomRank: 1)
!1751 = !DILocation(line: 561, column: 44, scope: !1752)
!1752 = distinct !DILexicalBlock(scope: !1746, file: !38, line: 559, column: 30)
!1753 = !DILocation(line: 561, column: 53, scope: !1752, atomGroup: 4, atomRank: 2)
!1754 = !DILocation(line: 561, column: 20, scope: !1752)
!1755 = !DILocation(line: 561, column: 30, scope: !1752, atomGroup: 4, atomRank: 1)
!1756 = !DILocation(line: 561, column: 82, scope: !1752)
!1757 = !DILocation(line: 561, column: 93, scope: !1752)
!1758 = !DILocation(line: 561, column: 115, scope: !1752)
!1759 = !DILocation(line: 561, column: 137, scope: !1752)
!1760 = !DILocation(line: 561, column: 59, scope: !1752)
!1761 = !DILocation(line: 562, column: 9, scope: !1752)
!1762 = !DILocation(line: 562, column: 20, scope: !1752)
!1763 = !DILocation(line: 562, column: 24, scope: !1752)
!1764 = !DILocation(line: 562, column: 24, scope: !1752, atomGroup: 5, atomRank: 2)
!1765 = !DILocation(line: 562, column: 24, scope: !1752, atomGroup: 5, atomRank: 1)
!1766 = !DILocation(line: 563, column: 9, scope: !1752, atomGroup: 6, atomRank: 1)
!1767 = !DILocation(line: 565, column: 13, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1752, file: !38, line: 565, column: 13)
!1769 = !DILocation(line: 565, column: 30, scope: !1768, atomGroup: 7, atomRank: 2)
!1770 = !DILocation(line: 565, column: 30, scope: !1768, atomGroup: 7, atomRank: 1)
!1771 = !DILocation(line: 566, column: 13, scope: !1772)
!1772 = distinct !DILexicalBlock(scope: !1768, file: !38, line: 565, column: 36)
!1773 = !DILocation(line: 566, column: 24, scope: !1772)
!1774 = !DILocation(line: 566, column: 28, scope: !1772)
!1775 = !DILocation(line: 566, column: 28, scope: !1772, atomGroup: 8, atomRank: 2)
!1776 = !DILocation(line: 566, column: 28, scope: !1772, atomGroup: 8, atomRank: 1)
!1777 = !DILocation(line: 567, column: 9, scope: !1772)
!1778 = !DILocation(line: 567, column: 28, scope: !1779)
!1779 = distinct !DILexicalBlock(scope: !1768, file: !38, line: 567, column: 20)
!1780 = !DILocation(line: 567, column: 40, scope: !1779)
!1781 = !DILocation(line: 567, column: 40, scope: !1779, atomGroup: 9, atomRank: 2)
!1782 = !DILocation(line: 567, column: 40, scope: !1779, atomGroup: 9, atomRank: 1)
!1783 = !DILocation(line: 568, column: 13, scope: !1784)
!1784 = distinct !DILexicalBlock(scope: !1779, file: !38, line: 567, column: 49)
!1785 = !DILocation(line: 568, column: 24, scope: !1784)
!1786 = !DILocation(line: 568, column: 28, scope: !1784)
!1787 = !DILocation(line: 568, column: 28, scope: !1784, atomGroup: 10, atomRank: 2)
!1788 = !DILocation(line: 568, column: 28, scope: !1784, atomGroup: 10, atomRank: 1)
!1789 = !DILocation(line: 569, column: 13, scope: !1784)
!1790 = !DILocation(line: 570, column: 13, scope: !1784)
!1791 = !DILocation(line: 571, column: 9, scope: !1784)
!1792 = !DILocation(line: 574, column: 37, scope: !1752)
!1793 = !DILocation(line: 574, column: 25, scope: !1752)
!1794 = !DILocation(line: 574, column: 9, scope: !1752)
!1795 = !DILocation(line: 575, column: 9, scope: !1752)
!1796 = !DILocation(line: 576, column: 9, scope: !1752)
!1797 = !DILocation(line: 576, column: 20, scope: !1752)
!1798 = !DILocation(line: 576, column: 24, scope: !1752)
!1799 = !DILocation(line: 576, column: 24, scope: !1752, atomGroup: 12, atomRank: 2)
!1800 = !DILocation(line: 576, column: 24, scope: !1752, atomGroup: 12, atomRank: 1)
!1801 = !DILocation(line: 577, column: 9, scope: !1752, atomGroup: 13, atomRank: 1)
!1802 = !DILocation(line: 579, column: 25, scope: !1752, atomGroup: 14, atomRank: 1)
!1803 = !DILocation(line: 580, column: 9, scope: !1752, atomGroup: 15, atomRank: 1)
!1804 = !DILocation(line: 582, column: 20, scope: !1752)
!1805 = !DILocation(line: 582, column: 29, scope: !1752, atomGroup: 16, atomRank: 1)
!1806 = !DILocation(line: 583, column: 9, scope: !1752)
!1807 = !DILocation(line: 583, column: 20, scope: !1752)
!1808 = !DILocation(line: 583, column: 29, scope: !1752, atomGroup: 17, atomRank: 1)
!1809 = !DILocation(line: 584, column: 9, scope: !1752)
!1810 = !DILocation(line: 584, column: 20, scope: !1752)
!1811 = !DILocation(line: 584, column: 24, scope: !1752)
!1812 = !DILocation(line: 584, column: 24, scope: !1752, atomGroup: 18, atomRank: 2)
!1813 = !DILocation(line: 584, column: 24, scope: !1752, atomGroup: 18, atomRank: 1)
!1814 = !DILocation(line: 585, column: 9, scope: !1752, atomGroup: 19, atomRank: 1)
!1815 = !DILocation(line: 587, column: 33, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1752, file: !38, line: 587, column: 13)
!1817 = !DILocation(line: 587, column: 38, scope: !1816)
!1818 = !DILocation(line: 587, column: 38, scope: !1816, atomGroup: 20, atomRank: 2)
!1819 = !DILocation(line: 587, column: 38, scope: !1816, atomGroup: 20, atomRank: 1)
!1820 = !DILocation(line: 588, column: 24, scope: !1821)
!1821 = distinct !DILexicalBlock(scope: !1816, file: !38, line: 587, column: 43)
!1822 = !DILocation(line: 588, column: 30, scope: !1821)
!1823 = !DILocation(line: 588, column: 30, scope: !1821, atomGroup: 21, atomRank: 2)
!1824 = !DILocation(line: 588, column: 30, scope: !1821, atomGroup: 21, atomRank: 1)
!1825 = !DILocation(line: 589, column: 13, scope: !1821)
!1826 = !DILocation(line: 589, column: 24, scope: !1821)
!1827 = !DILocation(line: 589, column: 28, scope: !1821)
!1828 = !DILocation(line: 589, column: 28, scope: !1821, atomGroup: 22, atomRank: 2)
!1829 = !DILocation(line: 589, column: 28, scope: !1821, atomGroup: 22, atomRank: 1)
!1830 = !DILocation(line: 590, column: 9, scope: !1821)
!1831 = !DILocation(line: 593, column: 24, scope: !1832)
!1832 = distinct !DILexicalBlock(scope: !1752, file: !38, line: 593, column: 13)
!1833 = !DILocation(line: 593, column: 44, scope: !1832)
!1834 = !DILocation(line: 593, column: 63, scope: !1832)
!1835 = !DILocation(line: 593, column: 50, scope: !1832)
!1836 = !DILocation(line: 593, column: 31, scope: !1832)
!1837 = !DILocation(line: 593, column: 13, scope: !1832)
!1838 = !DILocation(line: 593, column: 76, scope: !1832)
!1839 = !DILocation(line: 593, column: 93, scope: !1832)
!1840 = !DILocation(line: 593, column: 117, scope: !1832)
!1841 = !DILocation(line: 593, column: 125, scope: !1832)
!1842 = !DILocation(line: 593, column: 125, scope: !1832, atomGroup: 24, atomRank: 2)
!1843 = !DILocation(line: 593, column: 125, scope: !1832, atomGroup: 24, atomRank: 1)
!1844 = !DILocation(line: 593, column: 103, scope: !1832, atomGroup: 25, atomRank: 2)
!1845 = !DILocation(line: 593, column: 103, scope: !1832, atomGroup: 25, atomRank: 1)
!1846 = !DILocation(line: 595, column: 36, scope: !1847)
!1847 = distinct !DILexicalBlock(scope: !1832, file: !38, line: 593, column: 129)
!1848 = !DILocation(line: 595, column: 47, scope: !1847)
!1849 = !DILocation(line: 595, column: 67, scope: !1847)
!1850 = !DILocation(line: 595, column: 86, scope: !1847)
!1851 = !DILocation(line: 595, column: 73, scope: !1847)
!1852 = !DILocation(line: 595, column: 54, scope: !1847)
!1853 = !DILocation(line: 595, column: 99, scope: !1847)
!1854 = !DILocation(line: 595, column: 117, scope: !1847)
!1855 = !DILocation(line: 595, column: 104, scope: !1847)
!1856 = !DILocation(line: 594, column: 13, scope: !1847)
!1857 = !DILocation(line: 596, column: 13, scope: !1847)
!1858 = !DILocation(line: 596, column: 24, scope: !1847)
!1859 = !DILocation(line: 596, column: 33, scope: !1847, atomGroup: 26, atomRank: 1)
!1860 = !DILocation(line: 597, column: 13, scope: !1847)
!1861 = !DILocation(line: 597, column: 24, scope: !1847)
!1862 = !DILocation(line: 597, column: 28, scope: !1847)
!1863 = !DILocation(line: 597, column: 28, scope: !1847, atomGroup: 27, atomRank: 2)
!1864 = !DILocation(line: 597, column: 28, scope: !1847, atomGroup: 27, atomRank: 1)
!1865 = !DILocation(line: 598, column: 9, scope: !1847)
!1866 = !DILocation(line: 601, column: 13, scope: !1867)
!1867 = distinct !DILexicalBlock(scope: !1752, file: !38, line: 601, column: 13)
!1868 = !DILocation(line: 601, column: 30, scope: !1867, atomGroup: 29, atomRank: 2)
!1869 = !DILocation(line: 601, column: 30, scope: !1867, atomGroup: 29, atomRank: 1)
!1870 = !DILocation(line: 602, column: 17, scope: !1871)
!1871 = distinct !DILexicalBlock(scope: !1872, file: !38, line: 602, column: 17)
!1872 = distinct !DILexicalBlock(scope: !1867, file: !38, line: 601, column: 36)
!1873 = !DILocation(line: 602, column: 28, scope: !1871)
!1874 = !DILocation(line: 602, column: 48, scope: !1871)
!1875 = !DILocation(line: 602, column: 67, scope: !1871)
!1876 = !DILocation(line: 602, column: 54, scope: !1871)
!1877 = !DILocation(line: 602, column: 35, scope: !1871)
!1878 = !DILocation(line: 602, column: 80, scope: !1871)
!1879 = !DILocation(line: 602, column: 102, scope: !1871)
!1880 = !DILocation(line: 602, column: 89, scope: !1871)
!1881 = !DILocation(line: 602, column: 89, scope: !1871, atomGroup: 30, atomRank: 2)
!1882 = !DILocation(line: 602, column: 89, scope: !1871, atomGroup: 30, atomRank: 1)
!1883 = !DILocation(line: 602, column: 86, scope: !1871, atomGroup: 31, atomRank: 2)
!1884 = !DILocation(line: 0, scope: !1871)
!1885 = !DILocation(line: 602, column: 86, scope: !1871, atomGroup: 31, atomRank: 1)
!1886 = !DILocation(line: 603, column: 32, scope: !1887, atomGroup: 32, atomRank: 2)
!1887 = distinct !DILexicalBlock(scope: !1871, file: !38, line: 602, column: 112)
!1888 = !DILocation(line: 603, column: 32, scope: !1887, atomGroup: 32, atomRank: 1)
!1889 = !DILocation(line: 604, column: 13, scope: !1887)
!1890 = !DILocation(line: 605, column: 32, scope: !1891, atomGroup: 33, atomRank: 2)
!1891 = distinct !DILexicalBlock(scope: !1871, file: !38, line: 604, column: 20)
!1892 = !DILocation(line: 605, column: 32, scope: !1891, atomGroup: 33, atomRank: 1)
!1893 = !DILocation(line: 607, column: 28, scope: !1894)
!1894 = distinct !DILexicalBlock(scope: !1867, file: !38, line: 607, column: 20)
!1895 = !DILocation(line: 607, column: 40, scope: !1894)
!1896 = !DILocation(line: 607, column: 40, scope: !1894, atomGroup: 34, atomRank: 2)
!1897 = !DILocation(line: 607, column: 40, scope: !1894, atomGroup: 34, atomRank: 1)
!1898 = !DILocation(line: 608, column: 13, scope: !1899)
!1899 = distinct !DILexicalBlock(scope: !1894, file: !38, line: 607, column: 50)
!1900 = !DILocation(line: 608, column: 24, scope: !1899)
!1901 = !DILocation(line: 608, column: 29, scope: !1899, atomGroup: 35, atomRank: 1)
!1902 = !DILocation(line: 609, column: 13, scope: !1899)
!1903 = !DILocation(line: 610, column: 9, scope: !1899)
!1904 = !DILocation(line: 610, column: 40, scope: !1905)
!1905 = distinct !DILexicalBlock(scope: !1894, file: !38, line: 610, column: 20)
!1906 = !DILocation(line: 610, column: 40, scope: !1905, atomGroup: 36, atomRank: 2)
!1907 = !DILocation(line: 610, column: 40, scope: !1905, atomGroup: 36, atomRank: 1)
!1908 = !DILocation(line: 611, column: 13, scope: !1909)
!1909 = distinct !DILexicalBlock(scope: !1905, file: !38, line: 610, column: 49)
!1910 = !DILocation(line: 612, column: 30, scope: !1909)
!1911 = !DILocation(line: 612, column: 41, scope: !1909)
!1912 = !DILocation(line: 612, column: 29, scope: !1909)
!1913 = !DILocation(line: 612, column: 13, scope: !1909)
!1914 = !DILocation(line: 613, column: 13, scope: !1909)
!1915 = !DILocation(line: 614, column: 37, scope: !1909)
!1916 = !DILocation(line: 614, column: 48, scope: !1909)
!1917 = !DILocation(line: 614, column: 71, scope: !1909)
!1918 = !DILocation(line: 614, column: 58, scope: !1909)
!1919 = !DILocation(line: 614, column: 80, scope: !1909, atomGroup: 37, atomRank: 2)
!1920 = !DILocation(line: 614, column: 24, scope: !1909)
!1921 = !DILocation(line: 614, column: 34, scope: !1909, atomGroup: 37, atomRank: 1)
!1922 = !DILocation(line: 614, column: 109, scope: !1909)
!1923 = !DILocation(line: 614, column: 120, scope: !1909)
!1924 = !DILocation(line: 614, column: 142, scope: !1909)
!1925 = !DILocation(line: 614, column: 164, scope: !1909)
!1926 = !DILocation(line: 614, column: 86, scope: !1909)
!1927 = !DILocation(line: 615, column: 13, scope: !1909)
!1928 = !DILocation(line: 615, column: 24, scope: !1909)
!1929 = !DILocation(line: 615, column: 33, scope: !1909, atomGroup: 38, atomRank: 1)
!1930 = !DILocation(line: 616, column: 13, scope: !1909)
!1931 = !DILocation(line: 616, column: 24, scope: !1909)
!1932 = !DILocation(line: 616, column: 33, scope: !1909, atomGroup: 39, atomRank: 1)
!1933 = !DILocation(line: 617, column: 13, scope: !1909)
!1934 = !DILocation(line: 617, column: 24, scope: !1909)
!1935 = !DILocation(line: 617, column: 28, scope: !1909)
!1936 = !DILocation(line: 617, column: 28, scope: !1909, atomGroup: 40, atomRank: 2)
!1937 = !DILocation(line: 617, column: 28, scope: !1909, atomGroup: 40, atomRank: 1)
!1938 = !DILocation(line: 618, column: 13, scope: !1909)
!1939 = !DILocation(line: 618, column: 24, scope: !1909)
!1940 = !DILocation(line: 618, column: 30, scope: !1909, atomGroup: 41, atomRank: 1)
!1941 = !DILocation(line: 619, column: 13, scope: !1909)
!1942 = !DILocation(line: 620, column: 9, scope: !1909)
!1943 = !DILocation(line: 623, column: 25, scope: !1752, atomGroup: 43, atomRank: 1)
!1944 = !DILocation(line: 624, column: 9, scope: !1752, atomGroup: 44, atomRank: 1)
!1945 = !DILocation(line: 626, column: 25, scope: !1752, atomGroup: 45, atomRank: 1)
!1946 = !DILocation(line: 627, column: 9, scope: !1752)
!1947 = !DILocation(line: 627, column: 20, scope: !1752)
!1948 = !DILocation(line: 627, column: 26, scope: !1752)
!1949 = !DILocation(line: 627, column: 26, scope: !1752, atomGroup: 46, atomRank: 2)
!1950 = !DILocation(line: 627, column: 26, scope: !1752, atomGroup: 46, atomRank: 1)
!1951 = !DILocation(line: 628, column: 9, scope: !1752)
!1952 = !DILocation(line: 628, column: 20, scope: !1752)
!1953 = !DILocation(line: 628, column: 26, scope: !1752)
!1954 = !DILocation(line: 628, column: 26, scope: !1752, atomGroup: 47, atomRank: 2)
!1955 = !DILocation(line: 628, column: 26, scope: !1752, atomGroup: 47, atomRank: 1)
!1956 = !DILocation(line: 629, column: 9, scope: !1752)
!1957 = !DILocation(line: 629, column: 20, scope: !1752)
!1958 = !DILocation(line: 629, column: 26, scope: !1752, atomGroup: 48, atomRank: 1)
!1959 = !DILocation(line: 630, column: 9, scope: !1752, atomGroup: 49, atomRank: 1)
!1960 = !DILocation(line: 632, column: 1, scope: !1746, atomGroup: 50, atomRank: 1)
!1961 = !DISubprogram(name: "Voice_StopWithLip", scope: !38, file: !38, line: 423, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1962 = !DISubprogram(name: "MsgWin_Close", scope: !14, file: !14, line: 120, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1963 = distinct !DISubprogram(name: "ModeMenu_Run", scope: !38, file: !38, line: 635, type: !1316, scopeLine: 635, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1964, keyInstructions: true)
!1964 = !{!1965, !1966, !1967}
!1965 = !DILocalVariable(name: "section", arg: 1, scope: !1963, file: !38, line: 635, type: !19)
!1966 = !DILocalVariable(name: "result", scope: !1963, file: !38, line: 636, type: !19)
!1967 = !DILocalVariable(name: "slot", scope: !1968, file: !38, line: 666, type: !379)
!1968 = distinct !DILexicalBlock(scope: !1969, file: !38, line: 665, column: 17)
!1969 = distinct !DILexicalBlock(scope: !1970, file: !38, line: 663, column: 77)
!1970 = distinct !DILexicalBlock(scope: !1971, file: !38, line: 663, column: 17)
!1971 = distinct !DILexicalBlock(scope: !1972, file: !38, line: 662, column: 35)
!1972 = distinct !DILexicalBlock(scope: !1973, file: !38, line: 662, column: 13)
!1973 = distinct !DILexicalBlock(scope: !1963, file: !38, line: 644, column: 15)
!1974 = distinct !DIAssignID()
!1975 = !DILocation(line: 0, scope: !1963)
!1976 = !DILocation(line: 636, column: 5, scope: !1963)
!1977 = !DILocation(line: 636, column: 9, scope: !1963, atomGroup: 1, atomRank: 1)
!1978 = distinct !DIAssignID()
!1979 = !DILocation(line: 638, column: 5, scope: !1963)
!1980 = !DILocation(line: 639, column: 9, scope: !1981)
!1981 = distinct !DILexicalBlock(scope: !1963, file: !38, line: 639, column: 9)
!1982 = !DILocation(line: 639, column: 20, scope: !1981)
!1983 = !DILocation(line: 639, column: 29, scope: !1981, atomGroup: 2, atomRank: 2)
!1984 = !DILocation(line: 639, column: 29, scope: !1981, atomGroup: 2, atomRank: 1)
!1985 = !DILocation(line: 640, column: 9, scope: !1986)
!1986 = distinct !DILexicalBlock(scope: !1981, file: !38, line: 639, column: 35)
!1987 = !DILocation(line: 641, column: 5, scope: !1986)
!1988 = !DILocation(line: 642, column: 9, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1981, file: !38, line: 641, column: 12)
!1990 = !DILocation(line: 650, column: 13, scope: !1991, atomGroup: 3, atomRank: 1)
!1991 = distinct !DILexicalBlock(scope: !1973, file: !38, line: 650, column: 13)
!1992 = !DILocation(line: 645, column: 9, scope: !1973)
!1993 = !DILocation(line: 646, column: 9, scope: !1973)
!1994 = !DILocation(line: 647, column: 9, scope: !1973)
!1995 = !DILocation(line: 648, column: 9, scope: !1973)
!1996 = !DILocation(line: 649, column: 9, scope: !1973)
!1997 = !DILocation(line: 650, column: 15, scope: !1991)
!1998 = !DILocation(line: 650, column: 26, scope: !1991)
!1999 = !DILocation(line: 650, column: 32, scope: !1991)
!2000 = !DILocation(line: 650, column: 32, scope: !1991, atomGroup: 3, atomRank: 2)
!2001 = !DILocation(line: 651, column: 13, scope: !2002)
!2002 = distinct !DILexicalBlock(scope: !1991, file: !38, line: 650, column: 42)
!2003 = !DILocation(line: 652, column: 13, scope: !2002)
!2004 = !DILocation(line: 653, column: 9, scope: !2002)
!2005 = !DILocation(line: 654, column: 9, scope: !1973)
!2006 = !DILocation(line: 655, column: 9, scope: !1973)
!2007 = !DILocation(line: 656, column: 9, scope: !1973)
!2008 = !DILocation(line: 657, column: 9, scope: !1973)
!2009 = !DILocation(line: 658, column: 9, scope: !1973)
!2010 = !DILocation(line: 659, column: 13, scope: !2011)
!2011 = distinct !DILexicalBlock(scope: !1973, file: !38, line: 659, column: 13)
!2012 = !DILocation(line: 659, column: 24, scope: !2011)
!2013 = !DILocation(line: 659, column: 30, scope: !2011)
!2014 = !DILocation(line: 659, column: 30, scope: !2011, atomGroup: 4, atomRank: 2)
!2015 = !DILocation(line: 659, column: 30, scope: !2011, atomGroup: 4, atomRank: 1)
!2016 = !DILocation(line: 662, column: 13, scope: !1972)
!2017 = !DILocation(line: 662, column: 13, scope: !1972, atomGroup: 6, atomRank: 2)
!2018 = !DILocation(line: 662, column: 13, scope: !1972, atomGroup: 6, atomRank: 1)
!2019 = !DILocation(line: 663, column: 19, scope: !1970)
!2020 = !DILocation(line: 663, column: 30, scope: !1970)
!2021 = !DILocation(line: 663, column: 36, scope: !1970)
!2022 = !DILocation(line: 663, column: 36, scope: !1970, atomGroup: 7, atomRank: 2)
!2023 = !DILocation(line: 663, column: 41, scope: !1970, atomGroup: 7, atomRank: 1)
!2024 = !DILocation(line: 663, column: 65, scope: !1970)
!2025 = !DILocation(line: 663, column: 71, scope: !1970)
!2026 = !DILocation(line: 663, column: 71, scope: !1970, atomGroup: 8, atomRank: 2)
!2027 = !DILocation(line: 663, column: 41, scope: !1970, atomGroup: 8, atomRank: 1)
!2028 = !DILocation(line: 664, column: 34, scope: !1969, atomGroup: 9, atomRank: 2)
!2029 = !DILocation(line: 664, column: 34, scope: !1969, atomGroup: 9, atomRank: 1)
!2030 = !DILocation(line: 666, column: 55, scope: !1968)
!2031 = !DILocation(line: 666, column: 66, scope: !1968)
!2032 = !DILocation(line: 666, column: 71, scope: !1968)
!2033 = !DILocation(line: 666, column: 82, scope: !1968)
!2034 = !DILocation(line: 666, column: 55, scope: !1968, atomGroup: 10, atomRank: 2)
!2035 = !DILocation(line: 0, scope: !1968)
!2036 = !DILocation(line: 668, column: 31, scope: !2037)
!2037 = distinct !DILexicalBlock(scope: !1968, file: !38, line: 668, column: 25)
!2038 = !DILocation(line: 668, column: 37, scope: !2037)
!2039 = !DILocation(line: 668, column: 37, scope: !2037, atomGroup: 11, atomRank: 2)
!2040 = !DILocation(line: 0, scope: !2037)
!2041 = !DILocation(line: 668, column: 37, scope: !2037, atomGroup: 11, atomRank: 1)
!2042 = !DILocation(line: 669, column: 68, scope: !2043, atomGroup: 12, atomRank: 2)
!2043 = distinct !DILexicalBlock(scope: !2037, file: !38, line: 668, column: 45)
!2044 = !DILocation(line: 669, column: 36, scope: !2043)
!2045 = !DILocation(line: 669, column: 46, scope: !2043, atomGroup: 12, atomRank: 1)
!2046 = !DILocation(line: 670, column: 32, scope: !2043)
!2047 = !DILocation(line: 670, column: 43, scope: !2043)
!2048 = !DILocation(line: 671, column: 33, scope: !2043)
!2049 = !DILocation(line: 671, column: 44, scope: !2043)
!2050 = !DILocation(line: 671, column: 30, scope: !2043, atomGroup: 14, atomRank: 2)
!2051 = !DILocation(line: 672, column: 37, scope: !2043)
!2052 = !DILocation(line: 672, column: 37, scope: !2043, atomGroup: 15, atomRank: 2)
!2053 = !DILocation(line: 672, column: 37, scope: !2043, atomGroup: 15, atomRank: 1)
!2054 = !DILocation(line: 673, column: 21, scope: !2043)
!2055 = !DILocation(line: 674, column: 36, scope: !2056)
!2056 = distinct !DILexicalBlock(scope: !2037, file: !38, line: 673, column: 28)
!2057 = !DILocation(line: 674, column: 46, scope: !2056, atomGroup: 16, atomRank: 1)
!2058 = !DILocation(line: 677, column: 40, scope: !1969)
!2059 = !DILocation(line: 677, column: 51, scope: !1969)
!2060 = !DILocation(line: 677, column: 73, scope: !1969)
!2061 = !DILocation(line: 677, column: 95, scope: !1969)
!2062 = !DILocation(line: 677, column: 17, scope: !1969)
!2063 = !DILocation(line: 678, column: 13, scope: !1969)
!2064 = !DILocation(line: 680, column: 13, scope: !2065)
!2065 = distinct !DILexicalBlock(scope: !1973, file: !38, line: 680, column: 13)
!2066 = !DILocation(line: 680, column: 13, scope: !2065, atomGroup: 17, atomRank: 2)
!2067 = !DILocation(line: 680, column: 13, scope: !2065, atomGroup: 17, atomRank: 1)
!2068 = !DILocation(line: 681, column: 13, scope: !2069)
!2069 = distinct !DILexicalBlock(scope: !2065, file: !38, line: 680, column: 38)
!2070 = !DILocation(line: 682, column: 13, scope: !2069)
!2071 = !DILocation(line: 683, column: 13, scope: !2069)
!2072 = !DILocation(line: 684, column: 13, scope: !2069, atomGroup: 18, atomRank: 1)
!2073 = !DILocation(line: 686, column: 13, scope: !2074)
!2074 = distinct !DILexicalBlock(scope: !1973, file: !38, line: 686, column: 13)
!2075 = !DILocation(line: 686, column: 13, scope: !2074, atomGroup: 19, atomRank: 2)
!2076 = !DILocation(line: 0, scope: !2074)
!2077 = !DILocation(line: 686, column: 13, scope: !2074, atomGroup: 19, atomRank: 1)
!2078 = !DILocation(line: 687, column: 28, scope: !2079)
!2079 = distinct !DILexicalBlock(scope: !2080, file: !38, line: 687, column: 17)
!2080 = distinct !DILexicalBlock(scope: !2074, file: !38, line: 686, column: 36)
!2081 = !DILocation(line: 687, column: 38, scope: !2079, atomGroup: 20, atomRank: 2)
!2082 = !DILocation(line: 687, column: 38, scope: !2079, atomGroup: 20, atomRank: 1)
!2083 = !DILocation(line: 691, column: 31, scope: !2084)
!2084 = distinct !DILexicalBlock(scope: !2074, file: !38, line: 691, column: 20)
!2085 = !DILocation(line: 691, column: 37, scope: !2084)
!2086 = !DILocation(line: 691, column: 37, scope: !2084, atomGroup: 23, atomRank: 2)
!2087 = !DILocation(line: 691, column: 37, scope: !2084, atomGroup: 23, atomRank: 1)
!2088 = !DILocation(line: 692, column: 30, scope: !2089)
!2089 = distinct !DILexicalBlock(scope: !2090, file: !38, line: 692, column: 17)
!2090 = distinct !DILexicalBlock(scope: !2084, file: !38, line: 691, column: 42)
!2091 = !DILocation(line: 692, column: 17, scope: !2089)
!2092 = !DILocation(line: 692, column: 17, scope: !2089, atomGroup: 24, atomRank: 2)
!2093 = !DILocation(line: 692, column: 17, scope: !2089, atomGroup: 24, atomRank: 1)
!2094 = !DILocation(line: 692, column: 36, scope: !2089, atomGroup: 25, atomRank: 2)
!2095 = !DILocation(line: 692, column: 36, scope: !2089, atomGroup: 25, atomRank: 1)
!2096 = !DILocation(line: 693, column: 17, scope: !2097)
!2097 = distinct !DILexicalBlock(scope: !2089, file: !38, line: 692, column: 43)
!2098 = !DILocation(line: 694, column: 44, scope: !2097)
!2099 = !DILocation(line: 694, column: 56, scope: !2097)
!2100 = !DILocation(line: 694, column: 75, scope: !2097)
!2101 = !DILocation(line: 694, column: 62, scope: !2097)
!2102 = !DILocation(line: 694, column: 43, scope: !2097)
!2103 = !DILocation(line: 694, column: 43, scope: !2097, atomGroup: 26, atomRank: 2)
!2104 = !DILocation(line: 694, column: 17, scope: !2097)
!2105 = !DILocation(line: 694, column: 28, scope: !2097)
!2106 = !DILocation(line: 694, column: 40, scope: !2097, atomGroup: 26, atomRank: 1)
!2107 = !DILocation(line: 695, column: 13, scope: !2097)
!2108 = !DILocation(line: 696, column: 31, scope: !2109)
!2109 = distinct !DILexicalBlock(scope: !2084, file: !38, line: 696, column: 20)
!2110 = !DILocation(line: 696, column: 36, scope: !2109, atomGroup: 27, atomRank: 2)
!2111 = !DILocation(line: 696, column: 36, scope: !2109, atomGroup: 27, atomRank: 1)
!2112 = !DILocation(line: 697, column: 13, scope: !2113)
!2113 = distinct !DILexicalBlock(scope: !2109, file: !38, line: 696, column: 42)
!2114 = !DILocation(line: 698, column: 9, scope: !2113)
!2115 = !DILocation(line: 700, column: 9, scope: !2116)
!2116 = distinct !DILexicalBlock(scope: !1963, file: !38, line: 700, column: 9)
!2117 = !DILocation(line: 700, column: 9, scope: !2116, atomGroup: 28, atomRank: 2)
!2118 = !DILocation(line: 700, column: 9, scope: !2116, atomGroup: 28, atomRank: 1)
!2119 = !DILocation(line: 701, column: 76, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !2116, file: !38, line: 700, column: 17)
!2121 = !DILocation(line: 701, column: 95, scope: !2120)
!2122 = !DILocation(line: 701, column: 82, scope: !2120)
!2123 = !DILocation(line: 701, column: 63, scope: !2120)
!2124 = !DILocation(line: 701, column: 59, scope: !2120)
!2125 = !DILocation(line: 701, column: 55, scope: !2120)
!2126 = !DILocation(line: 701, column: 9, scope: !2120)
!2127 = !DILocation(line: 701, column: 25, scope: !2120)
!2128 = !DILocation(line: 701, column: 36, scope: !2120)
!2129 = !DILocation(line: 701, column: 52, scope: !2120)
!2130 = !DILocation(line: 701, column: 52, scope: !2120, atomGroup: 29, atomRank: 2)
!2131 = !DILocation(line: 701, column: 52, scope: !2120, atomGroup: 29, atomRank: 1)
!2132 = !DILocation(line: 702, column: 9, scope: !2120)
!2133 = !DILocation(line: 703, column: 48, scope: !2120)
!2134 = !DILocation(line: 703, column: 59, scope: !2120)
!2135 = !DILocation(line: 703, column: 70, scope: !2120)
!2136 = !DILocation(line: 703, column: 82, scope: !2120)
!2137 = !DILocation(line: 703, column: 101, scope: !2120)
!2138 = !DILocation(line: 703, column: 88, scope: !2120)
!2139 = !DILocation(line: 703, column: 69, scope: !2120)
!2140 = !DILocation(line: 0, scope: !206, inlinedAt: !2141)
!2141 = distinct !DILocation(line: 703, column: 31, scope: !2120)
!2142 = !DILocation(line: 30, column: 19, scope: !220, inlinedAt: !2141, atomGroup: 158, atomRank: 1)
!2143 = !DILocation(line: 30, column: 5, scope: !206, inlinedAt: !2141, atomGroup: 159, atomRank: 1)
!2144 = !DILocation(line: 30, column: 19, scope: !220, inlinedAt: !2141, atomGroup: 4, atomRank: 1)
!2145 = !DILocation(line: 30, column: 5, scope: !206, inlinedAt: !2141)
!2146 = !DILocation(line: 31, column: 17, scope: !225, inlinedAt: !2141)
!2147 = !DILocation(line: 31, column: 14, scope: !225, inlinedAt: !2141, atomGroup: 6, atomRank: 2)
!2148 = !DILocation(line: 31, column: 14, scope: !225, inlinedAt: !2141, atomGroup: 246, atomRank: 2)
!2149 = !DILocation(line: 31, column: 14, scope: !225, inlinedAt: !2141, atomGroup: 250, atomRank: 2)
!2150 = !DILocation(line: 31, column: 14, scope: !225, inlinedAt: !2141, atomGroup: 254, atomRank: 2)
!2151 = !DILocation(line: 30, column: 28, scope: !220, inlinedAt: !2141, atomGroup: 255, atomRank: 2)
!2152 = !DILocation(line: 30, column: 5, scope: !206, inlinedAt: !2141, atomGroup: 257, atomRank: 1)
!2153 = distinct !{!2153, !2145, !2154}
!2154 = !DILocation(line: 32, column: 5, scope: !206, inlinedAt: !2141)
!2155 = !DILocation(line: 30, column: 5, scope: !206, inlinedAt: !2141, atomGroup: 5, atomRank: 1)
!2156 = !DILocation(line: 31, column: 14, scope: !225, inlinedAt: !2141, atomGroup: 242, atomRank: 2)
!2157 = !DILocation(line: 30, column: 28, scope: !220, inlinedAt: !2141, atomGroup: 243, atomRank: 2)
!2158 = !DILocation(line: 30, column: 5, scope: !206, inlinedAt: !2141, atomGroup: 245, atomRank: 1)
!2159 = distinct !{!2159, !239}
!2160 = !DILocation(line: 33, column: 10, scope: !206, inlinedAt: !2141, atomGroup: 9, atomRank: 2)
!2161 = !DILocation(line: 34, column: 5, scope: !206, inlinedAt: !2141, atomGroup: 10, atomRank: 1)
!2162 = !DILocation(line: 703, column: 9, scope: !2120)
!2163 = !DILocation(line: 704, column: 5, scope: !2120)
!2164 = !DILocation(line: 705, column: 5, scope: !1963)
!2165 = !DILocation(line: 706, column: 5, scope: !1963)
!2166 = !DILocation(line: 708, column: 1, scope: !1963)
!2167 = !DILocation(line: 707, column: 5, scope: !1963, atomGroup: 31, atomRank: 1)
!2168 = !DISubprogram(name: "ColorFade_StartIn", scope: !14, file: !14, line: 139, type: !1744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2169 = !DISubprogram(name: "Gfx_BeginFrame", scope: !14, file: !14, line: 133, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2170 = !DISubprogram(name: "Pad_Update", scope: !2171, file: !2171, line: 145, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2171 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!2172 = !DISubprogram(name: "Snd_Update", scope: !14, file: !14, line: 131, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2173 = !DISubprogram(name: "ColorFade_Update", scope: !14, file: !14, line: 141, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2174 = !DISubprogram(name: "ColorFade_Draw", scope: !14, file: !14, line: 142, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2175 = !DISubprogram(name: "Gfx_EndFrame", scope: !14, file: !14, line: 134, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2176 = !DISubprogram(name: "Dma_Flush", scope: !14, file: !14, line: 135, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2177 = !DISubprogram(name: "File_Stub264D90", scope: !14, file: !14, line: 137, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2178 = !DISubprogram(name: "ColorFade_IsInDone", scope: !14, file: !14, line: 143, type: !340, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2179 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !14, file: !14, line: 145, type: !340, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2180 = !DISubprogram(name: "Voice_FadeOutStep", scope: !14, file: !14, line: 128, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2181 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !14, file: !14, line: 129, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2182 = !DISubprogram(name: "StreamSe_FadeOutStep", scope: !38, file: !38, line: 424, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2183 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !14, file: !14, line: 144, type: !340, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2184 = !DISubprogram(name: "BattleSetup_Clear", scope: !38, file: !38, line: 425, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2185 = !DISubprogram(name: "BattleSetup_SetScript", scope: !38, file: !38, line: 426, type: !370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2186 = !DISubprogram(name: "Dma_ResetBuffers", scope: !14, file: !14, line: 136, type: !244, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
