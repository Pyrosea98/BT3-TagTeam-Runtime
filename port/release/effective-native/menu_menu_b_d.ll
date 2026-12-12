; ModuleID = '/src/src/menu/menu_b_d.c'
source_filename = "/src/src/menu/menu_b_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.SaveSlot = type { i32, [3 x i32] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }

@gHistSel = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gSaveData = external local_unnamed_addr global i32, align 4
@gMenuArc2 = external local_unnamed_addr global i32, align 4
@__const.HistSel_Init.count = private unnamed_addr constant [8 x i32] [i32 3, i32 4, i32 7, i32 5, i32 16, i32 5, i32 4, i32 4], align 16
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [15 x i8] c"mc_guide_gokuu\00", align 1, !dbg !104
@.str.1 = private unnamed_addr constant [19 x i8] c"mc_guide_gokuu_eye\00", align 1, !dbg !111
@.str.2 = private unnamed_addr constant [21 x i8] c"mc_guide_gokuu_mouth\00", align 1, !dbg !116
@.str.3 = private unnamed_addr constant [14 x i8] c"mc_guide_%02d\00", align 1, !dbg !121
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_guide_%02d_eye\00", align 1, !dbg !126
@.str.5 = private unnamed_addr constant [20 x i8] c"mc_guide_%02d_mouth\00", align 1, !dbg !131
@.str.6 = private unnamed_addr constant [17 x i8] c"mc_tassei_num_%d\00", align 1, !dbg !136
@.str.7 = private unnamed_addr constant [17 x i8] c"mc_yajirusi_left\00", align 1, !dbg !141
@.str.8 = private unnamed_addr constant [22 x i8] c"mc_yajirusi_icon_left\00", align 1, !dbg !143
@.str.9 = private unnamed_addr constant [18 x i8] c"mc_yajirusi_right\00", align 1, !dbg !148
@.str.10 = private unnamed_addr constant [23 x i8] c"mc_yajirusi_icon_right\00", align 1, !dbg !150
@.str.11 = private unnamed_addr constant [17 x i8] c"mc_menu_plate_%d\00", align 1, !dbg !155
@.str.12 = private unnamed_addr constant [17 x i8] c"mc_menu_text_off\00", align 1, !dbg !157
@.str.13 = private unnamed_addr constant [16 x i8] c"mc_menu_text_on\00", align 1, !dbg !159
@.str.14 = private unnamed_addr constant [18 x i8] c"mc_level_plate_%d\00", align 1, !dbg !164
@.str.15 = private unnamed_addr constant [18 x i8] c"mc_level_text_off\00", align 1, !dbg !166
@.str.16 = private unnamed_addr constant [17 x i8] c"mc_level_text_on\00", align 1, !dbg !168
@.str.17 = private unnamed_addr constant [15 x i8] c"mc_scenario_%d\00", align 1, !dbg !170
@.str.18 = private unnamed_addr constant [14 x i8] c"mc_scenario_4\00", align 1, !dbg !172
@.str.19 = private unnamed_addr constant [20 x i8] c"mc_scenario_text_%d\00", align 1, !dbg !174
@.str.20 = private unnamed_addr constant [12 x i8] c"mc_icon_new\00", align 1, !dbg !176
@.str.21 = private unnamed_addr constant [13 x i8] c"mc_yuragi_%d\00", align 1, !dbg !181
@.str.22 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !186
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.23 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !188
@.str.24 = private unnamed_addr constant [6 x i8] c"fl_ok\00", align 1, !dbg !190
@.str.25 = private unnamed_addr constant [15 x i8] c"fl_scenario_in\00", align 1, !dbg !195
@.str.26 = private unnamed_addr constant [12 x i8] c"fl_level_in\00", align 1, !dbg !197
@.str.27 = private unnamed_addr constant [18 x i8] c"fl_scenario_right\00", align 1, !dbg !199
@.str.28 = private unnamed_addr constant [17 x i8] c"fl_scenario_left\00", align 1, !dbg !201
@.str.29 = private unnamed_addr constant [19 x i8] c"fl_scenario_cansel\00", align 1, !dbg !203
@.str.30 = private unnamed_addr constant [13 x i8] c"fl_level_out\00", align 1, !dbg !205
@.str.31 = private unnamed_addr constant [11 x i8] c"fl_menu_in\00", align 1, !dbg !207
@switch.table.HistSel_Run = private unnamed_addr constant [9 x i32] [i32 34103, i32 33827, i32 33716, i32 33755, i32 33924, i32 33856, i32 33794, i32 33894, i32 34139], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_PlayVoice() local_unnamed_addr #0 !dbg !271 {
  %1 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !274
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 484, !dbg !275
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !276
  %4 = icmp ult i32 %3, 9, !dbg !277
  br i1 %4, label %5, label %16, !dbg !277

5:                                                ; preds = %0
  %6 = shl nuw nsw i32 %3, 2, !dbg !277
  %7 = zext nneg i32 %3 to i64, !dbg !277
  %8 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %7, !dbg !277
  %9 = load i32, ptr %8, align 4, !dbg !277
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 %6, !dbg !278
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 44, !dbg !278
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !278
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !278
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 480, !dbg !278
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !278
  tail call void @Voice_PlayWithSubtitle(ptr noundef %13, i32 noundef %9, i32 noundef %15) #5, !dbg !278
  br label %16, !dbg !280

16:                                               ; preds = %0, %5
  ret void, !dbg !280
}

; Function Attrs: noimplicitfloat
declare !dbg !281 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_Idle() local_unnamed_addr #0 !dbg !285 {
  %1 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !286
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 488, !dbg !287
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !288
  %4 = add nsw i32 %3, 1, !dbg !289
  store i32 %4, ptr addrspace(271) %2, align 4, !dbg !290
  %5 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !291
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 488, !dbg !293
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !293
  %8 = icmp eq i32 %7, 3600, !dbg !294
  br i1 %8, label %9, label %36, !dbg !295

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 484, !dbg !296
  store i32 8, ptr addrspace(271) %10, align 4, !dbg !298
  %11 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !299
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 560, !dbg !300
  store i32 0, ptr addrspace(271) %12, align 4, !dbg !301
  %13 = tail call i32 @Rand_Range(i32 noundef 4) #5, !dbg !302
  %14 = add i32 %13, 10, !dbg !303
  %15 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !304
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 480, !dbg !305
  store i32 %14, ptr addrspace(271) %16, align 4, !dbg !306
  %17 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !307
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 484, !dbg !309
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !310
  %20 = icmp ult i32 %19, 9, !dbg !311
  br i1 %20, label %21, label %33, !dbg !311

21:                                               ; preds = %9
  %22 = shl nuw nsw i32 %19, 2, !dbg !311
  %23 = zext nneg i32 %19 to i64, !dbg !311
  %24 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %23, !dbg !311
  %25 = load i32, ptr %24, align 4, !dbg !311
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %22, !dbg !312
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 44, !dbg !312
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !312
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !312
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 480, !dbg !312
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !312
  tail call void @Voice_PlayWithSubtitle(ptr noundef %29, i32 noundef %25, i32 noundef %31) #5, !dbg !312
  %32 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !313
  br label %33, !dbg !314

33:                                               ; preds = %9, %21
  %34 = phi ptr addrspace(271) [ %17, %9 ], [ %32, %21 ], !dbg !313
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 488, !dbg !315
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !316
  br label %36, !dbg !317

36:                                               ; preds = %33, %0
  ret void, !dbg !318
}

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_SayItem() local_unnamed_addr #0 !dbg !322 {
  %1 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !323
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 500, !dbg !324
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 468, !dbg !325
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !325
  %5 = getelementptr inbounds i32, ptr addrspace(271) %2, i32 %4, !dbg !323
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !326
  switch i32 %6, label %184 [
    i32 0, label %7
    i32 1, label %27
    i32 2, label %47
    i32 3, label %67
    i32 4, label %87
    i32 5, label %107
    i32 6, label %127
    i32 7, label %147
    i32 8, label %167
  ], !dbg !327

7:                                                ; preds = %0
  %8 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !328
  %9 = add i32 %8, 22, !dbg !330
  %10 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !331
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 480, !dbg !332
  store i32 %9, ptr addrspace(271) %11, align 4, !dbg !333
  %12 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !334
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 484, !dbg !336
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !337
  %15 = icmp ult i32 %14, 9, !dbg !338
  br i1 %15, label %16, label %186, !dbg !338

16:                                               ; preds = %7
  %17 = shl nuw nsw i32 %14, 2, !dbg !338
  %18 = zext nneg i32 %14 to i64, !dbg !338
  %19 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %18, !dbg !338
  %20 = load i32, ptr %19, align 4, !dbg !338
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 %17, !dbg !339
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !339
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !339
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !339
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 480, !dbg !339
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !339
  tail call void @Voice_PlayWithSubtitle(ptr noundef %24, i32 noundef %20, i32 noundef %26) #5, !dbg !339
  br label %186, !dbg !340

27:                                               ; preds = %0
  %28 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !341
  %29 = add i32 %28, 24, !dbg !342
  %30 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !343
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 480, !dbg !344
  store i32 %29, ptr addrspace(271) %31, align 4, !dbg !345
  %32 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !346
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 484, !dbg !348
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !349
  %35 = icmp ult i32 %34, 9, !dbg !350
  br i1 %35, label %36, label %186, !dbg !350

36:                                               ; preds = %27
  %37 = shl nuw nsw i32 %34, 2, !dbg !350
  %38 = zext nneg i32 %34 to i64, !dbg !350
  %39 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %38, !dbg !350
  %40 = load i32, ptr %39, align 4, !dbg !350
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %37, !dbg !351
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 44, !dbg !351
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !351
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !351
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 480, !dbg !351
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !351
  tail call void @Voice_PlayWithSubtitle(ptr noundef %44, i32 noundef %40, i32 noundef %46) #5, !dbg !351
  br label %186, !dbg !352

47:                                               ; preds = %0
  %48 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !353
  %49 = add i32 %48, 26, !dbg !354
  %50 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !355
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 480, !dbg !356
  store i32 %49, ptr addrspace(271) %51, align 4, !dbg !357
  %52 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !358
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 484, !dbg !360
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !361
  %55 = icmp ult i32 %54, 9, !dbg !362
  br i1 %55, label %56, label %186, !dbg !362

56:                                               ; preds = %47
  %57 = shl nuw nsw i32 %54, 2, !dbg !362
  %58 = zext nneg i32 %54 to i64, !dbg !362
  %59 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %58, !dbg !362
  %60 = load i32, ptr %59, align 4, !dbg !362
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 %57, !dbg !363
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 44, !dbg !363
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !363
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !363
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 480, !dbg !363
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !363
  tail call void @Voice_PlayWithSubtitle(ptr noundef %64, i32 noundef %60, i32 noundef %66) #5, !dbg !363
  br label %186, !dbg !364

67:                                               ; preds = %0
  %68 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !365
  %69 = add i32 %68, 28, !dbg !366
  %70 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !367
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 480, !dbg !368
  store i32 %69, ptr addrspace(271) %71, align 4, !dbg !369
  %72 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !370
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 484, !dbg !372
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !373
  %75 = icmp ult i32 %74, 9, !dbg !374
  br i1 %75, label %76, label %186, !dbg !374

76:                                               ; preds = %67
  %77 = shl nuw nsw i32 %74, 2, !dbg !374
  %78 = zext nneg i32 %74 to i64, !dbg !374
  %79 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %78, !dbg !374
  %80 = load i32, ptr %79, align 4, !dbg !374
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 %77, !dbg !375
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 44, !dbg !375
  %83 = load ptr addrspace(271), ptr addrspace(271) %82, align 4, !dbg !375
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !375
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 480, !dbg !375
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !375
  tail call void @Voice_PlayWithSubtitle(ptr noundef %84, i32 noundef %80, i32 noundef %86) #5, !dbg !375
  br label %186, !dbg !376

87:                                               ; preds = %0
  %88 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !377
  %89 = add i32 %88, 32, !dbg !378
  %90 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !379
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 480, !dbg !380
  store i32 %89, ptr addrspace(271) %91, align 4, !dbg !381
  %92 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !382
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 484, !dbg !384
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !385
  %95 = icmp ult i32 %94, 9, !dbg !386
  br i1 %95, label %96, label %186, !dbg !386

96:                                               ; preds = %87
  %97 = shl nuw nsw i32 %94, 2, !dbg !386
  %98 = zext nneg i32 %94 to i64, !dbg !386
  %99 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %98, !dbg !386
  %100 = load i32, ptr %99, align 4, !dbg !386
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 %97, !dbg !387
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 44, !dbg !387
  %103 = load ptr addrspace(271), ptr addrspace(271) %102, align 4, !dbg !387
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !387
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 480, !dbg !387
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !387
  tail call void @Voice_PlayWithSubtitle(ptr noundef %104, i32 noundef %100, i32 noundef %106) #5, !dbg !387
  br label %186, !dbg !388

107:                                              ; preds = %0
  %108 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !389
  %109 = add i32 %108, 30, !dbg !390
  %110 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !391
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 480, !dbg !392
  store i32 %109, ptr addrspace(271) %111, align 4, !dbg !393
  %112 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !394
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 484, !dbg !396
  %114 = load i32, ptr addrspace(271) %113, align 4, !dbg !397
  %115 = icmp ult i32 %114, 9, !dbg !398
  br i1 %115, label %116, label %186, !dbg !398

116:                                              ; preds = %107
  %117 = shl nuw nsw i32 %114, 2, !dbg !398
  %118 = zext nneg i32 %114 to i64, !dbg !398
  %119 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %118, !dbg !398
  %120 = load i32, ptr %119, align 4, !dbg !398
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 %117, !dbg !399
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 44, !dbg !399
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !399
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !399
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 480, !dbg !399
  %126 = load i32, ptr addrspace(271) %125, align 4, !dbg !399
  tail call void @Voice_PlayWithSubtitle(ptr noundef %124, i32 noundef %120, i32 noundef %126) #5, !dbg !399
  br label %186, !dbg !400

127:                                              ; preds = %0
  %128 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !401
  %129 = add i32 %128, 34, !dbg !402
  %130 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !403
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 480, !dbg !404
  store i32 %129, ptr addrspace(271) %131, align 4, !dbg !405
  %132 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !406
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 484, !dbg !408
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !409
  %135 = icmp ult i32 %134, 9, !dbg !410
  br i1 %135, label %136, label %186, !dbg !410

136:                                              ; preds = %127
  %137 = shl nuw nsw i32 %134, 2, !dbg !410
  %138 = zext nneg i32 %134 to i64, !dbg !410
  %139 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %138, !dbg !410
  %140 = load i32, ptr %139, align 4, !dbg !410
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 %137, !dbg !411
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 44, !dbg !411
  %143 = load ptr addrspace(271), ptr addrspace(271) %142, align 4, !dbg !411
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !411
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 480, !dbg !411
  %146 = load i32, ptr addrspace(271) %145, align 4, !dbg !411
  tail call void @Voice_PlayWithSubtitle(ptr noundef %144, i32 noundef %140, i32 noundef %146) #5, !dbg !411
  br label %186, !dbg !412

147:                                              ; preds = %0
  %148 = tail call i32 @Rand_Range(i32 noundef 2) #5, !dbg !413
  %149 = add i32 %148, 36, !dbg !414
  %150 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !415
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 480, !dbg !416
  store i32 %149, ptr addrspace(271) %151, align 4, !dbg !417
  %152 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !418
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 484, !dbg !420
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !421
  %155 = icmp ult i32 %154, 9, !dbg !422
  br i1 %155, label %156, label %186, !dbg !422

156:                                              ; preds = %147
  %157 = shl nuw nsw i32 %154, 2, !dbg !422
  %158 = zext nneg i32 %154 to i64, !dbg !422
  %159 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %158, !dbg !422
  %160 = load i32, ptr %159, align 4, !dbg !422
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 %157, !dbg !423
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 44, !dbg !423
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 4, !dbg !423
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !423
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 480, !dbg !423
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !423
  tail call void @Voice_PlayWithSubtitle(ptr noundef %164, i32 noundef %160, i32 noundef %166) #5, !dbg !423
  br label %186, !dbg !424

167:                                              ; preds = %0
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 480, !dbg !425
  store i32 47, ptr addrspace(271) %168, align 4, !dbg !426
  %169 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !427
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 484, !dbg !429
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !430
  %172 = icmp ult i32 %171, 9, !dbg !431
  br i1 %172, label %173, label %186, !dbg !431

173:                                              ; preds = %167
  %174 = shl nuw nsw i32 %171, 2, !dbg !431
  %175 = zext nneg i32 %171 to i64, !dbg !431
  %176 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %175, !dbg !431
  %177 = load i32, ptr %176, align 4, !dbg !431
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 %174, !dbg !432
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 44, !dbg !432
  %180 = load ptr addrspace(271), ptr addrspace(271) %179, align 4, !dbg !432
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !432
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 480, !dbg !432
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !432
  tail call void @Voice_PlayWithSubtitle(ptr noundef %181, i32 noundef %177, i32 noundef %183) #5, !dbg !432
  br label %186, !dbg !433

184:                                              ; preds = %0
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 480, !dbg !434
  store i32 -1, ptr addrspace(271) %185, align 4, !dbg !435
  tail call void @Voice_StopWithLip() #5, !dbg !436
  br label %186, !dbg !437

186:                                              ; preds = %167, %147, %127, %107, %87, %67, %47, %27, %7, %173, %156, %136, %116, %96, %76, %56, %36, %16, %184
  ret void, !dbg !438
}

; Function Attrs: noimplicitfloat
declare !dbg !439 dso_local void @Voice_StopWithLip() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_RollEvent() local_unnamed_addr #0 !dbg !440 {
    #dbg_value(i32 0, !442, !DIExpression(), !449)
  %1 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !451
    #dbg_value(ptr addrspace(271) %2, !443, !DIExpression(), !452)
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !453
    #dbg_value(i32 %3, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %3, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %4 = and i32 %3, 36, !dbg !454
  %5 = icmp eq i32 %4, 4, !dbg !454
  br i1 %5, label %6, label %15, !dbg !454

6:                                                ; preds = %0
  %7 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %8 = icmp slt i32 %7, 4, !dbg !457
  br i1 %8, label %11, label %9, !dbg !458

9:                                                ; preds = %6
  %10 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %15, !dbg !458

11:                                               ; preds = %87, %76, %65, %54, %43, %32, %21, %6
  %12 = phi i32 [ 0, %6 ], [ 1, %21 ], [ 2, %32 ], [ 3, %43 ], [ 4, %54 ], [ 5, %65 ], [ 6, %76 ], [ 7, %87 ]
  %13 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !459
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 556, !dbg !461
  store i32 %12, ptr addrspace(271) %14, align 4, !dbg !462
  br label %90

15:                                               ; preds = %9, %0
  %16 = phi ptr addrspace(271) [ %10, %9 ], [ %1, %0 ], !dbg !450
    #dbg_value(i32 1, !442, !DIExpression(), !449)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 32, !dbg !463
    #dbg_value(ptr addrspace(271) %17, !443, !DIExpression(), !452)
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !464
    #dbg_value(i32 %18, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %18, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %19 = and i32 %18, 36, !dbg !465
  %20 = icmp eq i32 %19, 4, !dbg !465
  br i1 %20, label %21, label %26, !dbg !465

21:                                               ; preds = %15
  %22 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %23 = icmp slt i32 %22, 4, !dbg !466
  br i1 %23, label %11, label %24, !dbg !467

24:                                               ; preds = %21
  %25 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %26, !dbg !467

26:                                               ; preds = %24, %15
  %27 = phi ptr addrspace(271) [ %25, %24 ], [ %16, %15 ], !dbg !450
    #dbg_value(i32 2, !442, !DIExpression(), !449)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 48, !dbg !468
    #dbg_value(ptr addrspace(271) %28, !443, !DIExpression(), !452)
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !469
    #dbg_value(i32 %29, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %29, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %30 = and i32 %29, 36, !dbg !470
  %31 = icmp eq i32 %30, 4, !dbg !470
  br i1 %31, label %32, label %37, !dbg !470

32:                                               ; preds = %26
  %33 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %34 = icmp slt i32 %33, 4, !dbg !471
  br i1 %34, label %11, label %35, !dbg !472

35:                                               ; preds = %32
  %36 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %37, !dbg !472

37:                                               ; preds = %35, %26
  %38 = phi ptr addrspace(271) [ %36, %35 ], [ %27, %26 ], !dbg !450
    #dbg_value(i32 3, !442, !DIExpression(), !449)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 64, !dbg !473
    #dbg_value(ptr addrspace(271) %39, !443, !DIExpression(), !452)
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !474
    #dbg_value(i32 %40, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %40, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %41 = and i32 %40, 36, !dbg !475
  %42 = icmp eq i32 %41, 4, !dbg !475
  br i1 %42, label %43, label %48, !dbg !475

43:                                               ; preds = %37
  %44 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %45 = icmp slt i32 %44, 4, !dbg !476
  br i1 %45, label %11, label %46, !dbg !477

46:                                               ; preds = %43
  %47 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %48, !dbg !477

48:                                               ; preds = %46, %37
  %49 = phi ptr addrspace(271) [ %47, %46 ], [ %38, %37 ], !dbg !450
    #dbg_value(i32 4, !442, !DIExpression(), !449)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 80, !dbg !478
    #dbg_value(ptr addrspace(271) %50, !443, !DIExpression(), !452)
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !479
    #dbg_value(i32 %51, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %51, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %52 = and i32 %51, 36, !dbg !480
  %53 = icmp eq i32 %52, 4, !dbg !480
  br i1 %53, label %54, label %59, !dbg !480

54:                                               ; preds = %48
  %55 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %56 = icmp slt i32 %55, 4, !dbg !481
  br i1 %56, label %11, label %57, !dbg !482

57:                                               ; preds = %54
  %58 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %59, !dbg !482

59:                                               ; preds = %57, %48
  %60 = phi ptr addrspace(271) [ %58, %57 ], [ %49, %48 ], !dbg !450
    #dbg_value(i32 5, !442, !DIExpression(), !449)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 96, !dbg !483
    #dbg_value(ptr addrspace(271) %61, !443, !DIExpression(), !452)
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !484
    #dbg_value(i32 %62, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %62, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %63 = and i32 %62, 36, !dbg !485
  %64 = icmp eq i32 %63, 4, !dbg !485
  br i1 %64, label %65, label %70, !dbg !485

65:                                               ; preds = %59
  %66 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %67 = icmp slt i32 %66, 4, !dbg !486
  br i1 %67, label %11, label %68, !dbg !487

68:                                               ; preds = %65
  %69 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %70, !dbg !487

70:                                               ; preds = %68, %59
  %71 = phi ptr addrspace(271) [ %69, %68 ], [ %60, %59 ], !dbg !450
    #dbg_value(i32 6, !442, !DIExpression(), !449)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 112, !dbg !488
    #dbg_value(ptr addrspace(271) %72, !443, !DIExpression(), !452)
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !489
    #dbg_value(i32 %73, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %73, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %74 = and i32 %73, 36, !dbg !490
  %75 = icmp eq i32 %74, 4, !dbg !490
  br i1 %75, label %76, label %81, !dbg !490

76:                                               ; preds = %70
  %77 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %78 = icmp slt i32 %77, 4, !dbg !491
  br i1 %78, label %11, label %79, !dbg !492

79:                                               ; preds = %76
  %80 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !450
  br label %81, !dbg !492

81:                                               ; preds = %79, %70
  %82 = phi ptr addrspace(271) [ %80, %79 ], [ %71, %70 ], !dbg !450
    #dbg_value(i32 7, !442, !DIExpression(), !449)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 128, !dbg !493
    #dbg_value(ptr addrspace(271) %83, !443, !DIExpression(), !452)
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !494
    #dbg_value(i32 %84, !448, !DIExpression(DW_OP_constu, 32, DW_OP_and, DW_OP_stack_value), !452)
    #dbg_value(i32 %84, !447, !DIExpression(DW_OP_constu, 4, DW_OP_and, DW_OP_stack_value), !452)
  %85 = and i32 %84, 36, !dbg !495
  %86 = icmp eq i32 %85, 4, !dbg !495
  br i1 %86, label %87, label %90, !dbg !495

87:                                               ; preds = %81
  %88 = tail call i32 @Rand_Range(i32 noundef 100) #5, !dbg !456
  %89 = icmp slt i32 %88, 4, !dbg !496
  br i1 %89, label %11, label %90, !dbg !497

90:                                               ; preds = %81, %87, %11
  ret void, !dbg !498
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !499 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !516
    #dbg_assign(i1 poison, !504, !DIExpression(), !516, ptr %2, !DIExpression(), !517)
    #dbg_value(i32 %0, !503, !DIExpression(), !517)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !518
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !519, !DIAssignID !520
    #dbg_assign(ptr addrspace(271) null, !504, !DIExpression(), !520, ptr %2, !DIExpression(), !517)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 596, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !521
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !522
  store ptr addrspace(271) %4, ptr @gHistSel, align 4, !dbg !523
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 596) #5, !dbg !524
  %6 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !525
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !526
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !526
  %9 = and i32 %8, -4, !dbg !527
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !528
  %11 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !529
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !530
  %12 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !531
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !532
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !531
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !533
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !534
  %17 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !535
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !536
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !537
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68571) #5, !dbg !538
  %19 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !539
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !540
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !540
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !541
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !541
  %24 = and i32 %23, -4, !dbg !542
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !543
  store ptr addrspace(271) %25, ptr %2, align 4, !dbg !544, !DIAssignID !545
    #dbg_assign(ptr addrspace(271) %25, !504, !DIExpression(), !545, ptr %2, !DIExpression(), !517)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !546
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %26, ptr noundef %26) #5, !dbg !547
  %27 = load ptr addrspace(271), ptr %2, align 4, !dbg !548
  %28 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !549
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 124, !dbg !550
  store ptr addrspace(271) %27, ptr addrspace(271) %29, align 4, !dbg !551
  %30 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !552
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !553
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !553
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8, !dbg !554
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !554
  %35 = and i32 %34, -4, !dbg !555
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 %35, !dbg !556
  store ptr addrspace(271) %36, ptr %2, align 4, !dbg !557, !DIAssignID !558
    #dbg_assign(ptr addrspace(271) %36, !504, !DIExpression(), !558, ptr %2, !DIExpression(), !517)
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !559
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %37, ptr noundef %37) #5, !dbg !560
  %38 = load ptr addrspace(271), ptr %2, align 4, !dbg !561
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 16, !dbg !562
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !562
  %41 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !563
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 248, !dbg !563
  store ptr addrspace(271) %40, ptr addrspace(271) %42, align 4, !dbg !564
  %43 = load ptr addrspace(271), ptr %2, align 4, !dbg !565
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 16, !dbg !566
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !566
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 64, !dbg !567
  %47 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !568
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 244, !dbg !568
  store ptr addrspace(271) %46, ptr addrspace(271) %48, align 4, !dbg !569
  %49 = load ptr addrspace(271), ptr %2, align 4, !dbg !570
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 16, !dbg !571
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !571
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 128, !dbg !572
  %53 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !573
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 216, !dbg !573
  store ptr addrspace(271) %52, ptr addrspace(271) %54, align 4, !dbg !574
  %55 = load ptr addrspace(271), ptr %2, align 4, !dbg !575
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !576
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !576
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 192, !dbg !577
  %59 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !578
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 128, !dbg !579
  store ptr addrspace(271) %58, ptr addrspace(271) %60, align 4, !dbg !580
  %61 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !581
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 4, !dbg !582
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !582
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 12, !dbg !583
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !583
  %66 = and i32 %65, -4, !dbg !584
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 %66, !dbg !585
  store ptr addrspace(271) %67, ptr %2, align 4, !dbg !586, !DIAssignID !587
    #dbg_assign(ptr addrspace(271) %67, !504, !DIExpression(), !587, ptr %2, !DIExpression(), !517)
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !588
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %68, ptr noundef %68) #5, !dbg !589
  %69 = load ptr addrspace(271), ptr %2, align 4, !dbg !590
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !591
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !591
  %72 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !592
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 132, !dbg !592
  store ptr addrspace(271) %71, ptr addrspace(271) %73, align 4, !dbg !593
  %74 = load ptr addrspace(271), ptr %2, align 4, !dbg !594
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 16, !dbg !595
  %76 = load ptr addrspace(271), ptr addrspace(271) %75, align 4, !dbg !595
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 64, !dbg !596
  %78 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !597
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 136, !dbg !597
  store ptr addrspace(271) %77, ptr addrspace(271) %79, align 4, !dbg !598
  %80 = load ptr addrspace(271), ptr %2, align 4, !dbg !599
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !600
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !600
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 128, !dbg !601
  %84 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !602
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 140, !dbg !602
  store ptr addrspace(271) %83, ptr addrspace(271) %85, align 4, !dbg !603
  %86 = load ptr addrspace(271), ptr %2, align 4, !dbg !604
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 16, !dbg !605
  %88 = load ptr addrspace(271), ptr addrspace(271) %87, align 4, !dbg !605
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 192, !dbg !606
  %90 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !607
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 144, !dbg !607
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !608
  %92 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !609
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 4, !dbg !610
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !610
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 16, !dbg !611
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !611
  %97 = and i32 %96, -4, !dbg !612
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 %97, !dbg !613
  store ptr addrspace(271) %98, ptr %2, align 4, !dbg !614, !DIAssignID !615
    #dbg_assign(ptr addrspace(271) %98, !504, !DIExpression(), !615, ptr %2, !DIExpression(), !517)
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !616
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %99, ptr noundef %99) #5, !dbg !617
  %100 = load ptr addrspace(271), ptr %2, align 4, !dbg !618
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 16, !dbg !619
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !619
  %103 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !620
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 220, !dbg !620
  store ptr addrspace(271) %102, ptr addrspace(271) %104, align 4, !dbg !621
  %105 = load ptr addrspace(271), ptr %2, align 4, !dbg !622
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 16, !dbg !623
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !623
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 64, !dbg !624
  %109 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !625
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 224, !dbg !625
  store ptr addrspace(271) %108, ptr addrspace(271) %110, align 4, !dbg !626
  %111 = load ptr addrspace(271), ptr %2, align 4, !dbg !627
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 16, !dbg !628
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !628
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 128, !dbg !629
  %115 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !630
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 228, !dbg !630
  store ptr addrspace(271) %114, ptr addrspace(271) %116, align 4, !dbg !631
  %117 = load ptr addrspace(271), ptr %2, align 4, !dbg !632
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 16, !dbg !633
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !633
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 192, !dbg !634
  %121 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !635
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 232, !dbg !635
  store ptr addrspace(271) %120, ptr addrspace(271) %122, align 4, !dbg !636
  %123 = load ptr addrspace(271), ptr %2, align 4, !dbg !637
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 16, !dbg !638
  %125 = load ptr addrspace(271), ptr addrspace(271) %124, align 4, !dbg !638
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 256, !dbg !639
  %127 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !640
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 236, !dbg !640
  store ptr addrspace(271) %126, ptr addrspace(271) %128, align 4, !dbg !641
  %129 = load ptr addrspace(271), ptr %2, align 4, !dbg !642
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 16, !dbg !643
  %131 = load ptr addrspace(271), ptr addrspace(271) %130, align 4, !dbg !643
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 320, !dbg !644
  %133 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !645
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 240, !dbg !645
  store ptr addrspace(271) %132, ptr addrspace(271) %134, align 4, !dbg !646
  %135 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !647
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 4, !dbg !648
  %137 = load ptr addrspace(271), ptr addrspace(271) %136, align 4, !dbg !648
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 20, !dbg !649
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !649
  %140 = and i32 %139, -4, !dbg !650
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 %140, !dbg !651
  store ptr addrspace(271) %141, ptr %2, align 4, !dbg !652, !DIAssignID !653
    #dbg_assign(ptr addrspace(271) %141, !504, !DIExpression(), !653, ptr %2, !DIExpression(), !517)
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !654
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %142, ptr noundef %142) #5, !dbg !655
  %143 = load ptr addrspace(271), ptr %2, align 4, !dbg !656
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !657
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !657
  %146 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !658
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 424, !dbg !658
  store ptr addrspace(271) %145, ptr addrspace(271) %147, align 4, !dbg !659
  %148 = load ptr addrspace(271), ptr %2, align 4, !dbg !660
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 16, !dbg !661
  %150 = load ptr addrspace(271), ptr addrspace(271) %149, align 4, !dbg !661
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 64, !dbg !662
  %152 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !663
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 428, !dbg !663
  store ptr addrspace(271) %151, ptr addrspace(271) %153, align 4, !dbg !664
  %154 = load ptr addrspace(271), ptr %2, align 4, !dbg !665
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 16, !dbg !666
  %156 = load ptr addrspace(271), ptr addrspace(271) %155, align 4, !dbg !666
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 128, !dbg !667
  %158 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !668
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 148, !dbg !668
  store ptr addrspace(271) %157, ptr addrspace(271) %159, align 4, !dbg !669
  %160 = load ptr addrspace(271), ptr %2, align 4, !dbg !670
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 16, !dbg !671
  %162 = load ptr addrspace(271), ptr addrspace(271) %161, align 4, !dbg !671
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 192, !dbg !672
  %164 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !673
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 412, !dbg !673
  store ptr addrspace(271) %163, ptr addrspace(271) %165, align 4, !dbg !674
  %166 = load ptr addrspace(271), ptr %2, align 4, !dbg !675
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 16, !dbg !676
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 4, !dbg !676
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 256, !dbg !677
  %170 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !678
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 408, !dbg !678
  store ptr addrspace(271) %169, ptr addrspace(271) %171, align 4, !dbg !679
  %172 = load ptr addrspace(271), ptr %2, align 4, !dbg !680
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !681
  %174 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !681
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 320, !dbg !682
  %176 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !683
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 420, !dbg !683
  store ptr addrspace(271) %175, ptr addrspace(271) %177, align 4, !dbg !684
  %178 = load ptr addrspace(271), ptr %2, align 4, !dbg !685
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 16, !dbg !686
  %180 = load ptr addrspace(271), ptr addrspace(271) %179, align 4, !dbg !686
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 384, !dbg !687
  %182 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !688
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 416, !dbg !688
  store ptr addrspace(271) %181, ptr addrspace(271) %183, align 4, !dbg !689
    #dbg_value(i32 0, !505, !DIExpression(), !517)
  %184 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 16, !dbg !693
  %186 = load ptr addrspace(271), ptr addrspace(271) %185, align 4, !dbg !693
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 448, !dbg !694
  %188 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %189 = getelementptr i8, ptr addrspace(271) %188, i32 152, !dbg !695
  store ptr addrspace(271) %187, ptr addrspace(271) %189, align 4, !dbg !696
    #dbg_value(i32 1, !505, !DIExpression(), !517)
  %190 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 16, !dbg !693
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !693
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 512, !dbg !697
  %194 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %195 = getelementptr i8, ptr addrspace(271) %194, i32 156, !dbg !695
  store ptr addrspace(271) %193, ptr addrspace(271) %195, align 4, !dbg !698
    #dbg_value(i32 2, !505, !DIExpression(), !517)
  %196 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 16, !dbg !693
  %198 = load ptr addrspace(271), ptr addrspace(271) %197, align 4, !dbg !693
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 576, !dbg !699
  %200 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %201 = getelementptr i8, ptr addrspace(271) %200, i32 160, !dbg !695
  store ptr addrspace(271) %199, ptr addrspace(271) %201, align 4, !dbg !700
    #dbg_value(i32 3, !505, !DIExpression(), !517)
  %202 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 16, !dbg !693
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !693
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 640, !dbg !701
  %206 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %207 = getelementptr i8, ptr addrspace(271) %206, i32 164, !dbg !695
  store ptr addrspace(271) %205, ptr addrspace(271) %207, align 4, !dbg !702
    #dbg_value(i32 4, !505, !DIExpression(), !517)
  %208 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 16, !dbg !693
  %210 = load ptr addrspace(271), ptr addrspace(271) %209, align 4, !dbg !693
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 704, !dbg !703
  %212 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %213 = getelementptr i8, ptr addrspace(271) %212, i32 168, !dbg !695
  store ptr addrspace(271) %211, ptr addrspace(271) %213, align 4, !dbg !704
    #dbg_value(i32 5, !505, !DIExpression(), !517)
  %214 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 16, !dbg !693
  %216 = load ptr addrspace(271), ptr addrspace(271) %215, align 4, !dbg !693
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 768, !dbg !705
  %218 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %219 = getelementptr i8, ptr addrspace(271) %218, i32 172, !dbg !695
  store ptr addrspace(271) %217, ptr addrspace(271) %219, align 4, !dbg !706
    #dbg_value(i32 6, !505, !DIExpression(), !517)
  %220 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 16, !dbg !693
  %222 = load ptr addrspace(271), ptr addrspace(271) %221, align 4, !dbg !693
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 832, !dbg !707
  %224 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %225 = getelementptr i8, ptr addrspace(271) %224, i32 176, !dbg !695
  store ptr addrspace(271) %223, ptr addrspace(271) %225, align 4, !dbg !708
    #dbg_value(i32 7, !505, !DIExpression(), !517)
  %226 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 16, !dbg !693
  %228 = load ptr addrspace(271), ptr addrspace(271) %227, align 4, !dbg !693
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 896, !dbg !709
  %230 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %231 = getelementptr i8, ptr addrspace(271) %230, i32 180, !dbg !695
  store ptr addrspace(271) %229, ptr addrspace(271) %231, align 4, !dbg !710
    #dbg_value(i32 8, !505, !DIExpression(), !517)
  %232 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 16, !dbg !693
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !693
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 960, !dbg !711
  %236 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %237 = getelementptr i8, ptr addrspace(271) %236, i32 184, !dbg !695
  store ptr addrspace(271) %235, ptr addrspace(271) %237, align 4, !dbg !712
    #dbg_value(i32 9, !505, !DIExpression(), !517)
  %238 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 16, !dbg !693
  %240 = load ptr addrspace(271), ptr addrspace(271) %239, align 4, !dbg !693
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 1024, !dbg !713
  %242 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %243 = getelementptr i8, ptr addrspace(271) %242, i32 188, !dbg !695
  store ptr addrspace(271) %241, ptr addrspace(271) %243, align 4, !dbg !714
    #dbg_value(i32 10, !505, !DIExpression(), !517)
  %244 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 16, !dbg !693
  %246 = load ptr addrspace(271), ptr addrspace(271) %245, align 4, !dbg !693
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 1088, !dbg !715
  %248 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %249 = getelementptr i8, ptr addrspace(271) %248, i32 192, !dbg !695
  store ptr addrspace(271) %247, ptr addrspace(271) %249, align 4, !dbg !716
    #dbg_value(i32 11, !505, !DIExpression(), !517)
  %250 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 16, !dbg !693
  %252 = load ptr addrspace(271), ptr addrspace(271) %251, align 4, !dbg !693
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 1152, !dbg !717
  %254 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %255 = getelementptr i8, ptr addrspace(271) %254, i32 196, !dbg !695
  store ptr addrspace(271) %253, ptr addrspace(271) %255, align 4, !dbg !718
    #dbg_value(i32 12, !505, !DIExpression(), !517)
  %256 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 16, !dbg !693
  %258 = load ptr addrspace(271), ptr addrspace(271) %257, align 4, !dbg !693
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 1216, !dbg !719
  %260 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %261 = getelementptr i8, ptr addrspace(271) %260, i32 200, !dbg !695
  store ptr addrspace(271) %259, ptr addrspace(271) %261, align 4, !dbg !720
    #dbg_value(i32 13, !505, !DIExpression(), !517)
  %262 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 16, !dbg !693
  %264 = load ptr addrspace(271), ptr addrspace(271) %263, align 4, !dbg !693
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %264, i32 1280, !dbg !721
  %266 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %267 = getelementptr i8, ptr addrspace(271) %266, i32 204, !dbg !695
  store ptr addrspace(271) %265, ptr addrspace(271) %267, align 4, !dbg !722
    #dbg_value(i32 14, !505, !DIExpression(), !517)
  %268 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 16, !dbg !693
  %270 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !693
  %271 = getelementptr inbounds nuw i8, ptr addrspace(271) %270, i32 1344, !dbg !723
  %272 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %273 = getelementptr i8, ptr addrspace(271) %272, i32 208, !dbg !695
  store ptr addrspace(271) %271, ptr addrspace(271) %273, align 4, !dbg !724
    #dbg_value(i32 15, !505, !DIExpression(), !517)
  %274 = load ptr addrspace(271), ptr %2, align 4, !dbg !690
  %275 = getelementptr inbounds nuw i8, ptr addrspace(271) %274, i32 16, !dbg !693
  %276 = load ptr addrspace(271), ptr addrspace(271) %275, align 4, !dbg !693
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %276, i32 1408, !dbg !725
  %278 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !695
  %279 = getelementptr i8, ptr addrspace(271) %278, i32 212, !dbg !695
  store ptr addrspace(271) %277, ptr addrspace(271) %279, align 4, !dbg !726
    #dbg_value(i32 16, !505, !DIExpression(), !517)
  %280 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !727
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 4, !dbg !728
  %282 = load ptr addrspace(271), ptr addrspace(271) %281, align 4, !dbg !728
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 24, !dbg !729
  %284 = load i32, ptr addrspace(271) %283, align 4, !dbg !729
  %285 = and i32 %284, -4, !dbg !730
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 %285, !dbg !731
  store ptr addrspace(271) %286, ptr %2, align 4, !dbg !732, !DIAssignID !733
    #dbg_assign(ptr addrspace(271) %286, !504, !DIExpression(), !733, ptr %2, !DIExpression(), !517)
  %287 = addrspacecast ptr addrspace(271) %286 to ptr, !dbg !734
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %287, ptr noundef %287) #5, !dbg !735
  %288 = load ptr addrspace(271), ptr %2, align 4, !dbg !736
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 16, !dbg !737
  %290 = load ptr addrspace(271), ptr addrspace(271) %289, align 4, !dbg !737
  %291 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !738
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %291, i32 252, !dbg !738
  store ptr addrspace(271) %290, ptr addrspace(271) %292, align 4, !dbg !739
  %293 = load ptr addrspace(271), ptr %2, align 4, !dbg !740
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %293, i32 16, !dbg !741
  %295 = load ptr addrspace(271), ptr addrspace(271) %294, align 4, !dbg !741
  %296 = getelementptr inbounds nuw i8, ptr addrspace(271) %295, i32 64, !dbg !742
  %297 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !743
  %298 = getelementptr inbounds nuw i8, ptr addrspace(271) %297, i32 256, !dbg !743
  store ptr addrspace(271) %296, ptr addrspace(271) %298, align 4, !dbg !744
  %299 = load ptr addrspace(271), ptr %2, align 4, !dbg !745
  %300 = getelementptr inbounds nuw i8, ptr addrspace(271) %299, i32 16, !dbg !746
  %301 = load ptr addrspace(271), ptr addrspace(271) %300, align 4, !dbg !746
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 192, !dbg !747
  %303 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !748
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %303, i32 260, !dbg !748
  store ptr addrspace(271) %302, ptr addrspace(271) %304, align 4, !dbg !749
  %305 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !750
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 4, !dbg !751
  %307 = load ptr addrspace(271), ptr addrspace(271) %306, align 4, !dbg !751
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 28, !dbg !752
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !752
  %310 = and i32 %309, -4, !dbg !753
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 %310, !dbg !754
  store ptr addrspace(271) %311, ptr %2, align 4, !dbg !755, !DIAssignID !756
    #dbg_assign(ptr addrspace(271) %311, !504, !DIExpression(), !756, ptr %2, !DIExpression(), !517)
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !757
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %312, ptr noundef %312) #5, !dbg !758
  %313 = load ptr addrspace(271), ptr %2, align 4, !dbg !759
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %313, i32 16, !dbg !760
  %315 = load ptr addrspace(271), ptr addrspace(271) %314, align 4, !dbg !760
  %316 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !761
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 272, !dbg !761
  store ptr addrspace(271) %315, ptr addrspace(271) %317, align 4, !dbg !762
  %318 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !763
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 4, !dbg !764
  %320 = load ptr addrspace(271), ptr addrspace(271) %319, align 4, !dbg !764
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 32, !dbg !765
  %322 = load i32, ptr addrspace(271) %321, align 4, !dbg !765
  %323 = and i32 %322, -4, !dbg !766
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 %323, !dbg !767
  store ptr addrspace(271) %324, ptr %2, align 4, !dbg !768, !DIAssignID !769
    #dbg_assign(ptr addrspace(271) %324, !504, !DIExpression(), !769, ptr %2, !DIExpression(), !517)
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !770
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %325, ptr noundef %325) #5, !dbg !771
  %326 = load ptr addrspace(271), ptr %2, align 4, !dbg !772
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 16, !dbg !773
  %328 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !773
  %329 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !774
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 304, !dbg !774
  store ptr addrspace(271) %328, ptr addrspace(271) %330, align 4, !dbg !775
  %331 = load ptr addrspace(271), ptr %2, align 4, !dbg !776
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 16, !dbg !777
  %333 = load ptr addrspace(271), ptr addrspace(271) %332, align 4, !dbg !777
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 64, !dbg !778
  %335 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !779
  %336 = getelementptr inbounds nuw i8, ptr addrspace(271) %335, i32 288, !dbg !779
  store ptr addrspace(271) %334, ptr addrspace(271) %336, align 4, !dbg !780
  %337 = load ptr addrspace(271), ptr %2, align 4, !dbg !781
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 16, !dbg !782
  %339 = load ptr addrspace(271), ptr addrspace(271) %338, align 4, !dbg !782
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 128, !dbg !783
  %341 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !784
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 300, !dbg !784
  store ptr addrspace(271) %340, ptr addrspace(271) %342, align 4, !dbg !785
  %343 = load ptr addrspace(271), ptr %2, align 4, !dbg !786
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %343, i32 16, !dbg !787
  %345 = load ptr addrspace(271), ptr addrspace(271) %344, align 4, !dbg !787
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %345, i32 192, !dbg !788
  %347 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !789
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 296, !dbg !789
  store ptr addrspace(271) %346, ptr addrspace(271) %348, align 4, !dbg !790
  %349 = load ptr addrspace(271), ptr %2, align 4, !dbg !791
  %350 = getelementptr inbounds nuw i8, ptr addrspace(271) %349, i32 16, !dbg !792
  %351 = load ptr addrspace(271), ptr addrspace(271) %350, align 4, !dbg !792
  %352 = getelementptr inbounds nuw i8, ptr addrspace(271) %351, i32 256, !dbg !793
  %353 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !794
  %354 = getelementptr inbounds nuw i8, ptr addrspace(271) %353, i32 276, !dbg !794
  store ptr addrspace(271) %352, ptr addrspace(271) %354, align 4, !dbg !795
  %355 = load ptr addrspace(271), ptr %2, align 4, !dbg !796
  %356 = getelementptr inbounds nuw i8, ptr addrspace(271) %355, i32 16, !dbg !797
  %357 = load ptr addrspace(271), ptr addrspace(271) %356, align 4, !dbg !797
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 320, !dbg !798
  %359 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !799
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 432, !dbg !799
  store ptr addrspace(271) %358, ptr addrspace(271) %360, align 4, !dbg !800
  %361 = load ptr addrspace(271), ptr %2, align 4, !dbg !801
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 16, !dbg !802
  %363 = load ptr addrspace(271), ptr addrspace(271) %362, align 4, !dbg !802
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %363, i32 384, !dbg !803
  %365 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !804
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 444, !dbg !804
  store ptr addrspace(271) %364, ptr addrspace(271) %366, align 4, !dbg !805
  %367 = load ptr addrspace(271), ptr %2, align 4, !dbg !806
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 16, !dbg !807
  %369 = load ptr addrspace(271), ptr addrspace(271) %368, align 4, !dbg !807
  %370 = getelementptr inbounds nuw i8, ptr addrspace(271) %369, i32 448, !dbg !808
  %371 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !809
  %372 = getelementptr inbounds nuw i8, ptr addrspace(271) %371, i32 440, !dbg !809
  store ptr addrspace(271) %370, ptr addrspace(271) %372, align 4, !dbg !810
  %373 = load ptr addrspace(271), ptr %2, align 4, !dbg !811
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 16, !dbg !812
  %375 = load ptr addrspace(271), ptr addrspace(271) %374, align 4, !dbg !812
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %375, i32 512, !dbg !813
  %377 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !814
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 452, !dbg !814
  store ptr addrspace(271) %376, ptr addrspace(271) %378, align 4, !dbg !815
  %379 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !816
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 4, !dbg !817
  %381 = load ptr addrspace(271), ptr addrspace(271) %380, align 4, !dbg !817
  %382 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 36, !dbg !818
  %383 = load i32, ptr addrspace(271) %382, align 4, !dbg !818
  %384 = and i32 %383, -4, !dbg !819
  %385 = getelementptr inbounds nuw i8, ptr addrspace(271) %381, i32 %384, !dbg !820
  store ptr addrspace(271) %385, ptr %2, align 4, !dbg !821, !DIAssignID !822
    #dbg_assign(ptr addrspace(271) %385, !504, !DIExpression(), !822, ptr %2, !DIExpression(), !517)
  %386 = addrspacecast ptr addrspace(271) %385 to ptr, !dbg !823
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %386, ptr noundef %386) #5, !dbg !824
  %387 = load ptr addrspace(271), ptr %2, align 4, !dbg !825
  %388 = getelementptr inbounds nuw i8, ptr addrspace(271) %387, i32 16, !dbg !826
  %389 = load ptr addrspace(271), ptr addrspace(271) %388, align 4, !dbg !826
  %390 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !827
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %390, i32 284, !dbg !827
  store ptr addrspace(271) %389, ptr addrspace(271) %391, align 4, !dbg !828
  %392 = load ptr addrspace(271), ptr %2, align 4, !dbg !829
  %393 = getelementptr inbounds nuw i8, ptr addrspace(271) %392, i32 16, !dbg !830
  %394 = load ptr addrspace(271), ptr addrspace(271) %393, align 4, !dbg !830
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 64, !dbg !831
  %396 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !832
  %397 = getelementptr inbounds nuw i8, ptr addrspace(271) %396, i32 456, !dbg !832
  store ptr addrspace(271) %395, ptr addrspace(271) %397, align 4, !dbg !833
  %398 = load ptr addrspace(271), ptr %2, align 4, !dbg !834
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %398, i32 16, !dbg !835
  %400 = load ptr addrspace(271), ptr addrspace(271) %399, align 4, !dbg !835
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 128, !dbg !836
  %402 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !837
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %402, i32 264, !dbg !837
  store ptr addrspace(271) %401, ptr addrspace(271) %403, align 4, !dbg !838
  %404 = load ptr addrspace(271), ptr %2, align 4, !dbg !839
  %405 = getelementptr inbounds nuw i8, ptr addrspace(271) %404, i32 16, !dbg !840
  %406 = load ptr addrspace(271), ptr addrspace(271) %405, align 4, !dbg !840
  %407 = getelementptr inbounds nuw i8, ptr addrspace(271) %406, i32 192, !dbg !841
  %408 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !842
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %408, i32 268, !dbg !842
  store ptr addrspace(271) %407, ptr addrspace(271) %409, align 4, !dbg !843
  %410 = load ptr addrspace(271), ptr %2, align 4, !dbg !844
  %411 = getelementptr inbounds nuw i8, ptr addrspace(271) %410, i32 16, !dbg !845
  %412 = load ptr addrspace(271), ptr addrspace(271) %411, align 4, !dbg !845
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %412, i32 256, !dbg !846
  %414 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !847
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %414, i32 292, !dbg !847
  store ptr addrspace(271) %413, ptr addrspace(271) %415, align 4, !dbg !848
  %416 = load ptr addrspace(271), ptr %2, align 4, !dbg !849
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 16, !dbg !850
  %418 = load ptr addrspace(271), ptr addrspace(271) %417, align 4, !dbg !850
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %418, i32 320, !dbg !851
  %420 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !852
  %421 = getelementptr inbounds nuw i8, ptr addrspace(271) %420, i32 308, !dbg !852
  store ptr addrspace(271) %419, ptr addrspace(271) %421, align 4, !dbg !853
  %422 = load ptr addrspace(271), ptr %2, align 4, !dbg !854
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 16, !dbg !855
  %424 = load ptr addrspace(271), ptr addrspace(271) %423, align 4, !dbg !855
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %424, i32 384, !dbg !856
  %426 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !857
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 280, !dbg !857
  store ptr addrspace(271) %425, ptr addrspace(271) %427, align 4, !dbg !858
  %428 = load ptr addrspace(271), ptr %2, align 4, !dbg !859
  %429 = getelementptr inbounds nuw i8, ptr addrspace(271) %428, i32 16, !dbg !860
  %430 = load ptr addrspace(271), ptr addrspace(271) %429, align 4, !dbg !860
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %430, i32 512, !dbg !861
  %432 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !862
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %432, i32 436, !dbg !862
  store ptr addrspace(271) %431, ptr addrspace(271) %433, align 4, !dbg !863
    #dbg_value(i32 0, !505, !DIExpression(), !517)
  br label %434, !dbg !864

434:                                              ; preds = %456, %1
  %435 = phi i32 [ 0, %1 ], [ %473, %456 ]
    #dbg_value(i32 %435, !505, !DIExpression(), !517)
  %436 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !865
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %436, i32 4, !dbg !868
  %438 = load ptr addrspace(271), ptr addrspace(271) %437, align 4, !dbg !868
  %439 = getelementptr inbounds nuw i32, ptr addrspace(271) %438, i32 %435, !dbg !869
  %440 = getelementptr inbounds nuw i8, ptr addrspace(271) %439, i32 132, !dbg !869
  %441 = load i32, ptr addrspace(271) %440, align 4, !dbg !869
  %442 = and i32 %441, -4, !dbg !870
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %438, i32 %442, !dbg !871
  store ptr addrspace(271) %443, ptr %2, align 4, !dbg !872, !DIAssignID !873
    #dbg_assign(ptr addrspace(271) %443, !504, !DIExpression(), !873, ptr %2, !DIExpression(), !517)
  %444 = addrspacecast ptr addrspace(271) %443 to ptr, !dbg !874
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %444, ptr noundef %444) #5, !dbg !875
  %445 = load ptr addrspace(271), ptr %2, align 4, !dbg !876
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %445, i32 16, !dbg !876
  %447 = load ptr addrspace(271), ptr addrspace(271) %446, align 4, !dbg !876
  %448 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !876
  switch i32 %435, label %455 [
    i32 0, label %456
    i32 1, label %449
    i32 2, label %450
    i32 3, label %451
    i32 4, label %452
    i32 5, label %453
    i32 6, label %454
    i32 7, label %474
  ], !dbg !878

449:                                              ; preds = %434
  br label %456, !dbg !879

450:                                              ; preds = %434
  br label %456, !dbg !880

451:                                              ; preds = %434
  br label %456, !dbg !881

452:                                              ; preds = %434
  br label %456, !dbg !882

453:                                              ; preds = %434
  br label %456, !dbg !883

454:                                              ; preds = %434
  br label %456, !dbg !884

455:                                              ; preds = %434
  unreachable

456:                                              ; preds = %434, %449, %450, %451, %452, %453, %454
  %457 = phi i32 [ 384, %454 ], [ 324, %449 ], [ 336, %450 ], [ 348, %451 ], [ 360, %452 ], [ 372, %453 ], [ 312, %434 ]
  %458 = phi i32 [ 388, %454 ], [ 328, %449 ], [ 340, %450 ], [ 356, %451 ], [ 364, %452 ], [ 376, %453 ], [ 316, %434 ]
  %459 = phi i32 [ 392, %454 ], [ 332, %449 ], [ 344, %450 ], [ 352, %451 ], [ 368, %452 ], [ 380, %453 ], [ 320, %434 ]
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %448, i32 %457, !dbg !876
  store ptr addrspace(271) %447, ptr addrspace(271) %460, align 4, !dbg !876
  %461 = load ptr addrspace(271), ptr %2, align 4, !dbg !876
  %462 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 16, !dbg !876
  %463 = load ptr addrspace(271), ptr addrspace(271) %462, align 4, !dbg !876
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %463, i32 64, !dbg !876
  %465 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !876
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 %458, !dbg !876
  store ptr addrspace(271) %464, ptr addrspace(271) %466, align 4, !dbg !876
  %467 = load ptr addrspace(271), ptr %2, align 4, !dbg !876
  %468 = getelementptr inbounds nuw i8, ptr addrspace(271) %467, i32 16, !dbg !876
  %469 = load ptr addrspace(271), ptr addrspace(271) %468, align 4, !dbg !876
  %470 = getelementptr inbounds nuw i8, ptr addrspace(271) %469, i32 192, !dbg !876
  %471 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !876
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %471, i32 %459, !dbg !876
  store ptr addrspace(271) %470, ptr addrspace(271) %472, align 4, !dbg !876
  %473 = add nuw nsw i32 %435, 1, !dbg !885
    #dbg_value(i32 %473, !505, !DIExpression(), !517)
  br label %434, !dbg !886

474:                                              ; preds = %434
  %475 = getelementptr inbounds nuw i8, ptr addrspace(271) %448, i32 396, !dbg !887
  store ptr addrspace(271) %447, ptr addrspace(271) %475, align 4, !dbg !888
  %476 = load ptr addrspace(271), ptr %2, align 4, !dbg !889
  %477 = getelementptr inbounds nuw i8, ptr addrspace(271) %476, i32 16, !dbg !890
  %478 = load ptr addrspace(271), ptr addrspace(271) %477, align 4, !dbg !890
  %479 = getelementptr inbounds nuw i8, ptr addrspace(271) %478, i32 64, !dbg !891
  %480 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !892
  %481 = getelementptr inbounds nuw i8, ptr addrspace(271) %480, i32 400, !dbg !892
  store ptr addrspace(271) %479, ptr addrspace(271) %481, align 4, !dbg !893
  %482 = load ptr addrspace(271), ptr %2, align 4, !dbg !894
  %483 = getelementptr inbounds nuw i8, ptr addrspace(271) %482, i32 16, !dbg !895
  %484 = load ptr addrspace(271), ptr addrspace(271) %483, align 4, !dbg !895
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %484, i32 192, !dbg !896
  %486 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !897
  %487 = getelementptr inbounds nuw i8, ptr addrspace(271) %486, i32 404, !dbg !897
  store ptr addrspace(271) %485, ptr addrspace(271) %487, align 4, !dbg !898
    #dbg_value(i32 %435, !505, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !517)
  %488 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !899
  %489 = getelementptr inbounds nuw i8, ptr addrspace(271) %488, i32 4, !dbg !900
  %490 = load ptr addrspace(271), ptr addrspace(271) %489, align 4, !dbg !900
  %491 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 48, !dbg !901
  %492 = load i32, ptr addrspace(271) %491, align 4, !dbg !901
  %493 = and i32 %492, -4, !dbg !902
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %490, i32 %493, !dbg !903
  store ptr addrspace(271) %494, ptr %2, align 4, !dbg !904, !DIAssignID !905
    #dbg_assign(ptr addrspace(271) %494, !504, !DIExpression(), !905, ptr %2, !DIExpression(), !517)
  %495 = addrspacecast ptr addrspace(271) %494 to ptr, !dbg !906
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %495, ptr noundef %495) #5, !dbg !907
  %496 = load ptr addrspace(271), ptr %2, align 4, !dbg !908
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %496, i32 16, !dbg !909
  %498 = load ptr addrspace(271), ptr addrspace(271) %497, align 4, !dbg !909
  %499 = getelementptr inbounds nuw i8, ptr addrspace(271) %498, i32 64, !dbg !910
  %500 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !911
  %501 = getelementptr inbounds nuw i8, ptr addrspace(271) %500, i32 448, !dbg !911
  store ptr addrspace(271) %499, ptr addrspace(271) %501, align 4, !dbg !912
  %502 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !913
  %503 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 80, !dbg !914
  %504 = addrspacecast ptr addrspace(271) %503 to ptr, !dbg !915
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 4, !dbg !916
  %506 = load ptr addrspace(271), ptr addrspace(271) %505, align 4, !dbg !916
  %507 = getelementptr inbounds nuw i8, ptr addrspace(271) %506, i32 40, !dbg !917
  %508 = load i32, ptr addrspace(271) %507, align 4, !dbg !917
  %509 = and i32 %508, -4, !dbg !918
  %510 = getelementptr inbounds nuw i8, ptr addrspace(271) %506, i32 %509, !dbg !919
  %511 = addrspacecast ptr addrspace(271) %510 to ptr, !dbg !920
  %512 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 128, !dbg !921
  %513 = addrspacecast ptr addrspace(271) %512 to ptr, !dbg !922
  call void @Flash_Create(ptr noundef %504, ptr noundef %511, ptr noundef %513) #5, !dbg !923
  %514 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !924
  %515 = getelementptr inbounds nuw i8, ptr addrspace(271) %514, i32 80, !dbg !925
  %516 = addrspacecast ptr addrspace(271) %515 to ptr, !dbg !926
  call void @Flash_Play(ptr noundef %516, i32 noundef 1) #5, !dbg !927
  %517 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !928
  %518 = getelementptr inbounds nuw i8, ptr addrspace(271) %517, i32 4, !dbg !929
  %519 = load ptr addrspace(271), ptr addrspace(271) %518, align 4, !dbg !929
  %520 = getelementptr inbounds nuw i8, ptr addrspace(271) %519, i32 44, !dbg !930
  %521 = load i32, ptr addrspace(271) %520, align 4, !dbg !930
  %522 = and i32 %521, -4, !dbg !931
  %523 = getelementptr inbounds nuw i8, ptr addrspace(271) %519, i32 %522, !dbg !932
  store ptr addrspace(271) %523, ptr %2, align 4, !dbg !933, !DIAssignID !934
    #dbg_assign(ptr addrspace(271) %523, !504, !DIExpression(), !934, ptr %2, !DIExpression(), !517)
  %524 = addrspacecast ptr addrspace(271) %523 to ptr, !dbg !935
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %524, ptr noundef %524) #5, !dbg !936
  %525 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !937
  %526 = getelementptr inbounds nuw i8, ptr addrspace(271) %525, i32 4, !dbg !938
  %527 = load ptr addrspace(271), ptr addrspace(271) %526, align 4, !dbg !938
  %528 = getelementptr inbounds nuw i8, ptr addrspace(271) %527, i32 52, !dbg !939
  %529 = load i32, ptr addrspace(271) %528, align 4, !dbg !939
  %530 = and i32 %529, -4, !dbg !940
  %531 = getelementptr inbounds nuw i8, ptr addrspace(271) %527, i32 %530, !dbg !941
  %532 = addrspacecast ptr addrspace(271) %531 to ptr, !dbg !942
  %533 = load ptr addrspace(271), ptr %2, align 4, !dbg !943
  %534 = addrspacecast ptr addrspace(271) %533 to ptr, !dbg !943
  call void @IconWin_Init(ptr noundef %532, ptr noundef %534) #5, !dbg !944
  call void @IconWin_Open() #5, !dbg !945
    #dbg_value(i32 0, !505, !DIExpression(), !517)
  %535 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %536 = getelementptr inbounds nuw i8, ptr addrspace(271) %535, i32 4, !dbg !951
  %537 = load ptr addrspace(271), ptr addrspace(271) %536, align 4, !dbg !951
  %538 = getelementptr inbounds nuw i8, ptr addrspace(271) %537, i32 64, !dbg !952
  %539 = load i32, ptr addrspace(271) %538, align 4, !dbg !952
  %540 = and i32 %539, -4, !dbg !953
  %541 = getelementptr inbounds nuw i8, ptr addrspace(271) %537, i32 %540, !dbg !954
  %542 = getelementptr inbounds nuw i8, ptr addrspace(271) %535, i32 8, !dbg !955
  store ptr addrspace(271) %541, ptr addrspace(271) %542, align 4, !dbg !956
  %543 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %544 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 4, !dbg !958
  %545 = load ptr addrspace(271), ptr addrspace(271) %544, align 4, !dbg !958
  %546 = getelementptr inbounds nuw i8, ptr addrspace(271) %545, i32 100, !dbg !959
  %547 = load i32, ptr addrspace(271) %546, align 4, !dbg !959
  %548 = and i32 %547, -4, !dbg !960
  %549 = getelementptr inbounds nuw i8, ptr addrspace(271) %545, i32 %548, !dbg !961
  %550 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 44, !dbg !962
  store ptr addrspace(271) %549, ptr addrspace(271) %550, align 4, !dbg !963
    #dbg_value(i32 1, !505, !DIExpression(), !517)
  %551 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %552 = getelementptr inbounds nuw i8, ptr addrspace(271) %551, i32 4, !dbg !951
  %553 = load ptr addrspace(271), ptr addrspace(271) %552, align 4, !dbg !951
  %554 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 68, !dbg !952
  %555 = load i32, ptr addrspace(271) %554, align 4, !dbg !952
  %556 = and i32 %555, -4, !dbg !953
  %557 = getelementptr inbounds nuw i8, ptr addrspace(271) %553, i32 %556, !dbg !964
  %558 = getelementptr inbounds nuw i8, ptr addrspace(271) %551, i32 12, !dbg !965
  store ptr addrspace(271) %557, ptr addrspace(271) %558, align 4, !dbg !966
  %559 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %560 = getelementptr inbounds nuw i8, ptr addrspace(271) %559, i32 4, !dbg !958
  %561 = load ptr addrspace(271), ptr addrspace(271) %560, align 4, !dbg !958
  %562 = getelementptr inbounds nuw i8, ptr addrspace(271) %561, i32 104, !dbg !959
  %563 = load i32, ptr addrspace(271) %562, align 4, !dbg !959
  %564 = and i32 %563, -4, !dbg !960
  %565 = getelementptr inbounds nuw i8, ptr addrspace(271) %561, i32 %564, !dbg !967
  %566 = getelementptr inbounds nuw i8, ptr addrspace(271) %559, i32 48, !dbg !968
  store ptr addrspace(271) %565, ptr addrspace(271) %566, align 4, !dbg !969
    #dbg_value(i32 2, !505, !DIExpression(), !517)
  %567 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %568 = getelementptr inbounds nuw i8, ptr addrspace(271) %567, i32 4, !dbg !951
  %569 = load ptr addrspace(271), ptr addrspace(271) %568, align 4, !dbg !951
  %570 = getelementptr inbounds nuw i8, ptr addrspace(271) %569, i32 72, !dbg !952
  %571 = load i32, ptr addrspace(271) %570, align 4, !dbg !952
  %572 = and i32 %571, -4, !dbg !953
  %573 = getelementptr inbounds nuw i8, ptr addrspace(271) %569, i32 %572, !dbg !970
  %574 = getelementptr inbounds nuw i8, ptr addrspace(271) %567, i32 16, !dbg !965
  store ptr addrspace(271) %573, ptr addrspace(271) %574, align 4, !dbg !971
  %575 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %576 = getelementptr inbounds nuw i8, ptr addrspace(271) %575, i32 4, !dbg !958
  %577 = load ptr addrspace(271), ptr addrspace(271) %576, align 4, !dbg !958
  %578 = getelementptr inbounds nuw i8, ptr addrspace(271) %577, i32 108, !dbg !959
  %579 = load i32, ptr addrspace(271) %578, align 4, !dbg !959
  %580 = and i32 %579, -4, !dbg !960
  %581 = getelementptr inbounds nuw i8, ptr addrspace(271) %577, i32 %580, !dbg !972
  %582 = getelementptr inbounds nuw i8, ptr addrspace(271) %575, i32 52, !dbg !968
  store ptr addrspace(271) %581, ptr addrspace(271) %582, align 4, !dbg !973
    #dbg_value(i32 3, !505, !DIExpression(), !517)
  %583 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %584 = getelementptr inbounds nuw i8, ptr addrspace(271) %583, i32 4, !dbg !951
  %585 = load ptr addrspace(271), ptr addrspace(271) %584, align 4, !dbg !951
  %586 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 76, !dbg !952
  %587 = load i32, ptr addrspace(271) %586, align 4, !dbg !952
  %588 = and i32 %587, -4, !dbg !953
  %589 = getelementptr inbounds nuw i8, ptr addrspace(271) %585, i32 %588, !dbg !974
  %590 = getelementptr inbounds nuw i8, ptr addrspace(271) %583, i32 20, !dbg !965
  store ptr addrspace(271) %589, ptr addrspace(271) %590, align 4, !dbg !975
  %591 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %592 = getelementptr inbounds nuw i8, ptr addrspace(271) %591, i32 4, !dbg !958
  %593 = load ptr addrspace(271), ptr addrspace(271) %592, align 4, !dbg !958
  %594 = getelementptr inbounds nuw i8, ptr addrspace(271) %593, i32 112, !dbg !959
  %595 = load i32, ptr addrspace(271) %594, align 4, !dbg !959
  %596 = and i32 %595, -4, !dbg !960
  %597 = getelementptr inbounds nuw i8, ptr addrspace(271) %593, i32 %596, !dbg !976
  %598 = getelementptr inbounds nuw i8, ptr addrspace(271) %591, i32 56, !dbg !968
  store ptr addrspace(271) %597, ptr addrspace(271) %598, align 4, !dbg !977
    #dbg_value(i32 4, !505, !DIExpression(), !517)
  %599 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %600 = getelementptr inbounds nuw i8, ptr addrspace(271) %599, i32 4, !dbg !951
  %601 = load ptr addrspace(271), ptr addrspace(271) %600, align 4, !dbg !951
  %602 = getelementptr inbounds nuw i8, ptr addrspace(271) %601, i32 80, !dbg !952
  %603 = load i32, ptr addrspace(271) %602, align 4, !dbg !952
  %604 = and i32 %603, -4, !dbg !953
  %605 = getelementptr inbounds nuw i8, ptr addrspace(271) %601, i32 %604, !dbg !978
  %606 = getelementptr inbounds nuw i8, ptr addrspace(271) %599, i32 24, !dbg !965
  store ptr addrspace(271) %605, ptr addrspace(271) %606, align 4, !dbg !979
  %607 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %608 = getelementptr inbounds nuw i8, ptr addrspace(271) %607, i32 4, !dbg !958
  %609 = load ptr addrspace(271), ptr addrspace(271) %608, align 4, !dbg !958
  %610 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 116, !dbg !959
  %611 = load i32, ptr addrspace(271) %610, align 4, !dbg !959
  %612 = and i32 %611, -4, !dbg !960
  %613 = getelementptr inbounds nuw i8, ptr addrspace(271) %609, i32 %612, !dbg !980
  %614 = getelementptr inbounds nuw i8, ptr addrspace(271) %607, i32 60, !dbg !968
  store ptr addrspace(271) %613, ptr addrspace(271) %614, align 4, !dbg !981
    #dbg_value(i32 5, !505, !DIExpression(), !517)
  %615 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %616 = getelementptr inbounds nuw i8, ptr addrspace(271) %615, i32 4, !dbg !951
  %617 = load ptr addrspace(271), ptr addrspace(271) %616, align 4, !dbg !951
  %618 = getelementptr inbounds nuw i8, ptr addrspace(271) %617, i32 84, !dbg !952
  %619 = load i32, ptr addrspace(271) %618, align 4, !dbg !952
  %620 = and i32 %619, -4, !dbg !953
  %621 = getelementptr inbounds nuw i8, ptr addrspace(271) %617, i32 %620, !dbg !982
  %622 = getelementptr inbounds nuw i8, ptr addrspace(271) %615, i32 28, !dbg !965
  store ptr addrspace(271) %621, ptr addrspace(271) %622, align 4, !dbg !983
  %623 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %624 = getelementptr inbounds nuw i8, ptr addrspace(271) %623, i32 4, !dbg !958
  %625 = load ptr addrspace(271), ptr addrspace(271) %624, align 4, !dbg !958
  %626 = getelementptr inbounds nuw i8, ptr addrspace(271) %625, i32 120, !dbg !959
  %627 = load i32, ptr addrspace(271) %626, align 4, !dbg !959
  %628 = and i32 %627, -4, !dbg !960
  %629 = getelementptr inbounds nuw i8, ptr addrspace(271) %625, i32 %628, !dbg !984
  %630 = getelementptr inbounds nuw i8, ptr addrspace(271) %623, i32 64, !dbg !968
  store ptr addrspace(271) %629, ptr addrspace(271) %630, align 4, !dbg !985
    #dbg_value(i32 6, !505, !DIExpression(), !517)
  %631 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %632 = getelementptr inbounds nuw i8, ptr addrspace(271) %631, i32 4, !dbg !951
  %633 = load ptr addrspace(271), ptr addrspace(271) %632, align 4, !dbg !951
  %634 = getelementptr inbounds nuw i8, ptr addrspace(271) %633, i32 88, !dbg !952
  %635 = load i32, ptr addrspace(271) %634, align 4, !dbg !952
  %636 = and i32 %635, -4, !dbg !953
  %637 = getelementptr inbounds nuw i8, ptr addrspace(271) %633, i32 %636, !dbg !986
  %638 = getelementptr inbounds nuw i8, ptr addrspace(271) %631, i32 32, !dbg !965
  store ptr addrspace(271) %637, ptr addrspace(271) %638, align 4, !dbg !987
  %639 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %640 = getelementptr inbounds nuw i8, ptr addrspace(271) %639, i32 4, !dbg !958
  %641 = load ptr addrspace(271), ptr addrspace(271) %640, align 4, !dbg !958
  %642 = getelementptr inbounds nuw i8, ptr addrspace(271) %641, i32 124, !dbg !959
  %643 = load i32, ptr addrspace(271) %642, align 4, !dbg !959
  %644 = and i32 %643, -4, !dbg !960
  %645 = getelementptr inbounds nuw i8, ptr addrspace(271) %641, i32 %644, !dbg !988
  %646 = getelementptr inbounds nuw i8, ptr addrspace(271) %639, i32 68, !dbg !968
  store ptr addrspace(271) %645, ptr addrspace(271) %646, align 4, !dbg !989
    #dbg_value(i32 7, !505, !DIExpression(), !517)
  %647 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !946
  %648 = getelementptr inbounds nuw i8, ptr addrspace(271) %647, i32 4, !dbg !951
  %649 = load ptr addrspace(271), ptr addrspace(271) %648, align 4, !dbg !951
  %650 = getelementptr inbounds nuw i8, ptr addrspace(271) %649, i32 92, !dbg !952
  %651 = load i32, ptr addrspace(271) %650, align 4, !dbg !952
  %652 = and i32 %651, -4, !dbg !953
  %653 = getelementptr inbounds nuw i8, ptr addrspace(271) %649, i32 %652, !dbg !990
  %654 = getelementptr inbounds nuw i8, ptr addrspace(271) %647, i32 36, !dbg !965
  store ptr addrspace(271) %653, ptr addrspace(271) %654, align 4, !dbg !991
  %655 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !957
  %656 = getelementptr inbounds nuw i8, ptr addrspace(271) %655, i32 4, !dbg !958
  %657 = load ptr addrspace(271), ptr addrspace(271) %656, align 4, !dbg !958
  %658 = getelementptr inbounds nuw i8, ptr addrspace(271) %657, i32 128, !dbg !959
  %659 = load i32, ptr addrspace(271) %658, align 4, !dbg !959
  %660 = and i32 %659, -4, !dbg !960
  %661 = getelementptr inbounds nuw i8, ptr addrspace(271) %657, i32 %660, !dbg !992
  %662 = getelementptr inbounds nuw i8, ptr addrspace(271) %655, i32 72, !dbg !968
  store ptr addrspace(271) %661, ptr addrspace(271) %662, align 4, !dbg !993
    #dbg_value(i32 8, !505, !DIExpression(), !517)
  %663 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !994
  %664 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 4, !dbg !996
  %665 = load ptr addrspace(271), ptr addrspace(271) %664, align 4, !dbg !996
  %666 = getelementptr inbounds nuw i8, ptr addrspace(271) %665, i32 60, !dbg !997
  %667 = load i32, ptr addrspace(271) %666, align 4, !dbg !997
  %668 = and i32 %667, -4, !dbg !998
  %669 = getelementptr inbounds nuw i8, ptr addrspace(271) %665, i32 %668, !dbg !999
  %670 = getelementptr inbounds nuw i8, ptr addrspace(271) %663, i32 40, !dbg !1000
  store ptr addrspace(271) %669, ptr addrspace(271) %670, align 4, !dbg !1001
  %671 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1002
  %672 = getelementptr inbounds nuw i8, ptr addrspace(271) %671, i32 4, !dbg !1003
  %673 = load ptr addrspace(271), ptr addrspace(271) %672, align 4, !dbg !1003
  %674 = getelementptr inbounds nuw i8, ptr addrspace(271) %673, i32 96, !dbg !1004
  %675 = load i32, ptr addrspace(271) %674, align 4, !dbg !1004
  %676 = and i32 %675, -4, !dbg !1005
  %677 = getelementptr inbounds nuw i8, ptr addrspace(271) %673, i32 %676, !dbg !1006
  %678 = getelementptr inbounds nuw i8, ptr addrspace(271) %671, i32 76, !dbg !1007
  store ptr addrspace(271) %677, ptr addrspace(271) %678, align 4, !dbg !1008
  %679 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1009
    #dbg_value(i32 9, !505, !DIExpression(), !517)
  %680 = getelementptr inbounds nuw i8, ptr addrspace(271) %679, i32 4, !dbg !1010
  %681 = load ptr addrspace(271), ptr addrspace(271) %680, align 4, !dbg !1010
  %682 = getelementptr inbounds nuw i8, ptr addrspace(271) %681, i32 56, !dbg !1011
  %683 = load i32, ptr addrspace(271) %682, align 4, !dbg !1011
  %684 = and i32 %683, -4, !dbg !1012
  %685 = getelementptr inbounds nuw i8, ptr addrspace(271) %681, i32 %684, !dbg !1013
  %686 = addrspacecast ptr addrspace(271) %685 to ptr, !dbg !1014
  call void @MsgWin_Init(ptr noundef %686, ptr noundef null, i32 noundef 1, i32 noundef 0) #5, !dbg !1015
  call void @MsgWin_Open() #5, !dbg !1016
    #dbg_assign(i1 poison, !508, !DIExpression(), !1017, ptr @__const.HistSel_Init.count, !DIExpression(), !1018)
  %687 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1019
  %688 = getelementptr inbounds nuw i8, ptr addrspace(271) %687, i32 536, !dbg !1020
  store i32 0, ptr addrspace(271) %688, align 4, !dbg !1021
    #dbg_value(i32 0, !507, !DIExpression(), !517)
    #dbg_value(i32 0, !505, !DIExpression(), !517)
  %689 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  %690 = getelementptr inbounds nuw i8, ptr addrspace(271) %689, i32 16, !dbg !1026
  %691 = getelementptr inbounds nuw i8, ptr addrspace(271) %689, i32 20, !dbg !1027
  %692 = load i32, ptr addrspace(271) %691, align 4, !dbg !1022
  %693 = icmp eq i32 %692, 0, !dbg !1028
  br i1 %693, label %705, label %694, !dbg !1029

694:                                              ; preds = %474
  %695 = load i32, ptr addrspace(271) %690, align 8, !dbg !1030
  %696 = and i32 %695, 1, !dbg !1031
  %697 = icmp eq i32 %696, 0, !dbg !1032
  br i1 %697, label %698, label %705, !dbg !1033

698:                                              ; preds = %694
  %699 = or i32 %695, 3, !dbg !1034
  store i32 %699, ptr addrspace(271) %690, align 8, !dbg !1036
  %700 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %701 = getelementptr inbounds nuw i8, ptr addrspace(271) %700, i32 8, !dbg !1038
  %702 = load i32, ptr addrspace(271) %701, align 8, !dbg !1039
  %703 = or i32 %702, 512, !dbg !1040
  store i32 %703, ptr addrspace(271) %701, align 8, !dbg !1041
  %704 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %705, !dbg !1042

705:                                              ; preds = %474, %694, %698
  %706 = phi ptr addrspace(271) [ %689, %474 ], [ %689, %694 ], [ %704, %698 ], !dbg !1022
    #dbg_value(i32 1, !505, !DIExpression(), !517)
  %707 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 32, !dbg !1022
  %708 = getelementptr inbounds nuw i8, ptr addrspace(271) %706, i32 36, !dbg !1027
  %709 = load i32, ptr addrspace(271) %708, align 4, !dbg !1022
  %710 = icmp eq i32 %709, 0, !dbg !1043
  br i1 %710, label %722, label %711, !dbg !1044

711:                                              ; preds = %705
  %712 = load i32, ptr addrspace(271) %707, align 8, !dbg !1030
  %713 = and i32 %712, 1, !dbg !1031
  %714 = icmp eq i32 %713, 0, !dbg !1045
  br i1 %714, label %715, label %722, !dbg !1046

715:                                              ; preds = %711
  %716 = or i32 %712, 3, !dbg !1047
  store i32 %716, ptr addrspace(271) %707, align 8, !dbg !1048
  %717 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %718 = getelementptr inbounds nuw i8, ptr addrspace(271) %717, i32 8, !dbg !1038
  %719 = load i32, ptr addrspace(271) %718, align 8, !dbg !1039
  %720 = or i32 %719, 512, !dbg !1049
  store i32 %720, ptr addrspace(271) %718, align 8, !dbg !1050
  %721 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %722, !dbg !1042

722:                                              ; preds = %715, %711, %705
  %723 = phi ptr addrspace(271) [ %721, %715 ], [ %706, %711 ], [ %706, %705 ], !dbg !1022
    #dbg_value(i32 2, !505, !DIExpression(), !517)
  %724 = getelementptr inbounds nuw i8, ptr addrspace(271) %723, i32 48, !dbg !1022
  %725 = getelementptr inbounds nuw i8, ptr addrspace(271) %723, i32 52, !dbg !1027
  %726 = load i32, ptr addrspace(271) %725, align 4, !dbg !1022
  %727 = icmp eq i32 %726, 0, !dbg !1051
  br i1 %727, label %739, label %728, !dbg !1052

728:                                              ; preds = %722
  %729 = load i32, ptr addrspace(271) %724, align 8, !dbg !1030
  %730 = and i32 %729, 1, !dbg !1031
  %731 = icmp eq i32 %730, 0, !dbg !1053
  br i1 %731, label %732, label %739, !dbg !1054

732:                                              ; preds = %728
  %733 = or i32 %729, 3, !dbg !1055
  store i32 %733, ptr addrspace(271) %724, align 8, !dbg !1056
  %734 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %735 = getelementptr inbounds nuw i8, ptr addrspace(271) %734, i32 8, !dbg !1038
  %736 = load i32, ptr addrspace(271) %735, align 8, !dbg !1039
  %737 = or i32 %736, 512, !dbg !1057
  store i32 %737, ptr addrspace(271) %735, align 8, !dbg !1058
  %738 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %739, !dbg !1042

739:                                              ; preds = %732, %728, %722
  %740 = phi ptr addrspace(271) [ %738, %732 ], [ %723, %728 ], [ %723, %722 ], !dbg !1022
    #dbg_value(i32 3, !505, !DIExpression(), !517)
  %741 = getelementptr inbounds nuw i8, ptr addrspace(271) %740, i32 64, !dbg !1022
  %742 = getelementptr inbounds nuw i8, ptr addrspace(271) %740, i32 68, !dbg !1027
  %743 = load i32, ptr addrspace(271) %742, align 4, !dbg !1022
  %744 = icmp eq i32 %743, 0, !dbg !1059
  br i1 %744, label %756, label %745, !dbg !1060

745:                                              ; preds = %739
  %746 = load i32, ptr addrspace(271) %741, align 8, !dbg !1030
  %747 = and i32 %746, 1, !dbg !1031
  %748 = icmp eq i32 %747, 0, !dbg !1061
  br i1 %748, label %749, label %756, !dbg !1062

749:                                              ; preds = %745
  %750 = or i32 %746, 3, !dbg !1063
  store i32 %750, ptr addrspace(271) %741, align 8, !dbg !1064
  %751 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %752 = getelementptr inbounds nuw i8, ptr addrspace(271) %751, i32 8, !dbg !1038
  %753 = load i32, ptr addrspace(271) %752, align 8, !dbg !1039
  %754 = or i32 %753, 512, !dbg !1065
  store i32 %754, ptr addrspace(271) %752, align 8, !dbg !1066
  %755 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %756, !dbg !1042

756:                                              ; preds = %749, %745, %739
  %757 = phi ptr addrspace(271) [ %755, %749 ], [ %740, %745 ], [ %740, %739 ], !dbg !1022
    #dbg_value(i32 4, !505, !DIExpression(), !517)
  %758 = getelementptr inbounds nuw i8, ptr addrspace(271) %757, i32 80, !dbg !1022
  %759 = getelementptr inbounds nuw i8, ptr addrspace(271) %757, i32 84, !dbg !1027
  %760 = load i32, ptr addrspace(271) %759, align 4, !dbg !1022
  %761 = icmp eq i32 %760, 0, !dbg !1067
  br i1 %761, label %773, label %762, !dbg !1068

762:                                              ; preds = %756
  %763 = load i32, ptr addrspace(271) %758, align 8, !dbg !1030
  %764 = and i32 %763, 1, !dbg !1031
  %765 = icmp eq i32 %764, 0, !dbg !1069
  br i1 %765, label %766, label %773, !dbg !1070

766:                                              ; preds = %762
  %767 = or i32 %763, 3, !dbg !1071
  store i32 %767, ptr addrspace(271) %758, align 8, !dbg !1072
  %768 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %769 = getelementptr inbounds nuw i8, ptr addrspace(271) %768, i32 8, !dbg !1038
  %770 = load i32, ptr addrspace(271) %769, align 8, !dbg !1039
  %771 = or i32 %770, 512, !dbg !1073
  store i32 %771, ptr addrspace(271) %769, align 8, !dbg !1074
  %772 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %773, !dbg !1042

773:                                              ; preds = %766, %762, %756
  %774 = phi ptr addrspace(271) [ %772, %766 ], [ %757, %762 ], [ %757, %756 ], !dbg !1022
    #dbg_value(i32 5, !505, !DIExpression(), !517)
  %775 = getelementptr inbounds nuw i8, ptr addrspace(271) %774, i32 96, !dbg !1022
  %776 = getelementptr inbounds nuw i8, ptr addrspace(271) %774, i32 100, !dbg !1027
  %777 = load i32, ptr addrspace(271) %776, align 4, !dbg !1022
  %778 = icmp eq i32 %777, 0, !dbg !1075
  br i1 %778, label %790, label %779, !dbg !1076

779:                                              ; preds = %773
  %780 = load i32, ptr addrspace(271) %775, align 8, !dbg !1030
  %781 = and i32 %780, 1, !dbg !1031
  %782 = icmp eq i32 %781, 0, !dbg !1077
  br i1 %782, label %783, label %790, !dbg !1078

783:                                              ; preds = %779
  %784 = or i32 %780, 3, !dbg !1079
  store i32 %784, ptr addrspace(271) %775, align 8, !dbg !1080
  %785 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %786 = getelementptr inbounds nuw i8, ptr addrspace(271) %785, i32 8, !dbg !1038
  %787 = load i32, ptr addrspace(271) %786, align 8, !dbg !1039
  %788 = or i32 %787, 512, !dbg !1081
  store i32 %788, ptr addrspace(271) %786, align 8, !dbg !1082
  %789 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %790, !dbg !1042

790:                                              ; preds = %783, %779, %773
  %791 = phi ptr addrspace(271) [ %789, %783 ], [ %774, %779 ], [ %774, %773 ], !dbg !1022
    #dbg_value(i32 6, !505, !DIExpression(), !517)
  %792 = getelementptr inbounds nuw i8, ptr addrspace(271) %791, i32 112, !dbg !1022
  %793 = getelementptr inbounds nuw i8, ptr addrspace(271) %791, i32 116, !dbg !1027
  %794 = load i32, ptr addrspace(271) %793, align 4, !dbg !1022
  %795 = icmp eq i32 %794, 0, !dbg !1083
  br i1 %795, label %807, label %796, !dbg !1084

796:                                              ; preds = %790
  %797 = load i32, ptr addrspace(271) %792, align 8, !dbg !1030
  %798 = and i32 %797, 1, !dbg !1031
  %799 = icmp eq i32 %798, 0, !dbg !1085
  br i1 %799, label %800, label %807, !dbg !1086

800:                                              ; preds = %796
  %801 = or i32 %797, 3, !dbg !1087
  store i32 %801, ptr addrspace(271) %792, align 8, !dbg !1088
  %802 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %803 = getelementptr inbounds nuw i8, ptr addrspace(271) %802, i32 8, !dbg !1038
  %804 = load i32, ptr addrspace(271) %803, align 8, !dbg !1039
  %805 = or i32 %804, 512, !dbg !1089
  store i32 %805, ptr addrspace(271) %803, align 8, !dbg !1090
  %806 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1022
  br label %807, !dbg !1042

807:                                              ; preds = %800, %796, %790
  %808 = phi ptr addrspace(271) [ %806, %800 ], [ %791, %796 ], [ %791, %790 ], !dbg !1022
    #dbg_value(i32 7, !505, !DIExpression(), !517)
  %809 = getelementptr inbounds nuw i8, ptr addrspace(271) %808, i32 128, !dbg !1022
  %810 = getelementptr inbounds nuw i8, ptr addrspace(271) %808, i32 132, !dbg !1027
  %811 = load i32, ptr addrspace(271) %810, align 4, !dbg !1022
  %812 = icmp eq i32 %811, 0, !dbg !1091
  br i1 %812, label %824, label %813, !dbg !1092

813:                                              ; preds = %807
  %814 = load i32, ptr addrspace(271) %809, align 8, !dbg !1030
  %815 = and i32 %814, 1, !dbg !1031
  %816 = icmp eq i32 %815, 0, !dbg !1093
  br i1 %816, label %817, label %824, !dbg !1094

817:                                              ; preds = %813
  %818 = or i32 %814, 3, !dbg !1095
  store i32 %818, ptr addrspace(271) %809, align 8, !dbg !1096
  %819 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1037
  %820 = getelementptr inbounds nuw i8, ptr addrspace(271) %819, i32 8, !dbg !1038
  %821 = load i32, ptr addrspace(271) %820, align 8, !dbg !1039
  %822 = or i32 %821, 512, !dbg !1097
  store i32 %822, ptr addrspace(271) %820, align 8, !dbg !1098
  %823 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1099
  br label %824, !dbg !1042

824:                                              ; preds = %817, %813, %807
  %825 = phi ptr addrspace(271) [ %808, %807 ], [ %808, %813 ], [ %823, %817 ]
  br label %826, !dbg !1100

826:                                              ; preds = %824, %896
  %827 = phi ptr addrspace(271) [ %845, %896 ], [ %825, %824 ]
  %828 = phi i64 [ %898, %896 ], [ 0, %824 ]
  %829 = phi i32 [ %897, %896 ], [ 0, %824 ]
    #dbg_value(i64 %828, !505, !DIExpression(), !517)
    #dbg_value(i32 %829, !507, !DIExpression(), !517)
  %830 = getelementptr inbounds nuw i8, ptr addrspace(271) %827, i32 16, !dbg !1102
  %831 = trunc nuw nsw i64 %828 to i32, !dbg !1103
  %832 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %830, i32 %831, !dbg !1103
    #dbg_value(ptr addrspace(271) %832, !513, !DIExpression(), !1104)
  %833 = load i32, ptr addrspace(271) %832, align 4, !dbg !1105
  %834 = and i32 %833, 1, !dbg !1106
  %835 = icmp eq i32 %834, 0, !dbg !1107
  br i1 %835, label %844, label %836, !dbg !1100

836:                                              ; preds = %826
  %837 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1108
  %838 = getelementptr inbounds nuw i8, ptr addrspace(271) %837, i32 500, !dbg !1110
  %839 = getelementptr inbounds nuw i8, ptr addrspace(271) %837, i32 536, !dbg !1111
  %840 = load i32, ptr addrspace(271) %839, align 4, !dbg !1112
  %841 = add nsw i32 %840, 1, !dbg !1113
  store i32 %841, ptr addrspace(271) %839, align 4, !dbg !1114
  %842 = getelementptr inbounds i32, ptr addrspace(271) %838, i32 %840, !dbg !1108
  store i32 %831, ptr addrspace(271) %842, align 4, !dbg !1115
  %843 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1099
  br label %844, !dbg !1116

844:                                              ; preds = %836, %826
  %845 = phi ptr addrspace(271) [ %843, %836 ], [ %827, %826 ]
  %846 = icmp eq i64 %828, 8, !dbg !1117
  br i1 %846, label %899, label %847, !dbg !1119

847:                                              ; preds = %844
    #dbg_value(i32 %829, !507, !DIExpression(), !517)
    #dbg_value(i32 0, !506, !DIExpression(), !517)
  %848 = getelementptr inbounds nuw i32, ptr @__const.HistSel_Init.count, i64 %828
  %849 = load i32, ptr %848, align 4
  %850 = getelementptr inbounds nuw %struct.SaveSlot, ptr addrspace(271) %845, i32 %831
  %851 = getelementptr inbounds nuw i8, ptr addrspace(271) %850, i32 24
  %852 = load i32, ptr addrspace(271) %851, align 4
  %853 = call i32 @llvm.smax.i32(i32 %849, i32 1), !dbg !1120
  %854 = and i32 %853, 3, !dbg !1122
  %855 = icmp eq i64 %828, 0, !dbg !1122
  br i1 %855, label %882, label %856, !dbg !1122

856:                                              ; preds = %847
  %857 = and i32 %853, 2147483644, !dbg !1120
  br label %858, !dbg !1120

858:                                              ; preds = %858, %856
  %859 = phi i32 [ %829, %856 ], [ %876, %858 ]
  %860 = phi i32 [ 0, %856 ], [ %877, %858 ]
  %861 = phi i32 [ 0, %856 ], [ %878, %858 ]
    #dbg_value(i32 %859, !507, !DIExpression(), !517)
    #dbg_value(i32 %860, !506, !DIExpression(), !517)
  %862 = lshr i32 %852, %860, !dbg !1123
  %863 = and i32 %862, 1, !dbg !1123
  %864 = add nsw i32 %863, %859, !dbg !1123
    #dbg_value(i32 %864, !507, !DIExpression(), !517)
  %865 = or disjoint i32 %860, 1, !dbg !1127
    #dbg_value(i32 %865, !506, !DIExpression(), !517)
  %866 = lshr i32 %852, %865, !dbg !1128
  %867 = and i32 %866, 1, !dbg !1128
  %868 = add nsw i32 %867, %864, !dbg !1128
    #dbg_value(i32 %868, !507, !DIExpression(), !517)
  %869 = or disjoint i32 %860, 2, !dbg !1129
    #dbg_value(i32 %869, !506, !DIExpression(), !517)
  %870 = lshr i32 %852, %869, !dbg !1130
  %871 = and i32 %870, 1, !dbg !1130
  %872 = add nsw i32 %871, %868, !dbg !1130
    #dbg_value(i32 %872, !507, !DIExpression(), !517)
  %873 = or disjoint i32 %860, 3, !dbg !1131
    #dbg_value(i32 %873, !506, !DIExpression(), !517)
  %874 = lshr i32 %852, %873, !dbg !1132
  %875 = and i32 %874, 1, !dbg !1132
  %876 = add nsw i32 %875, %872, !dbg !1132
    #dbg_value(i32 %876, !507, !DIExpression(), !517)
  %877 = add nuw nsw i32 %860, 4, !dbg !1133
    #dbg_value(i32 %877, !506, !DIExpression(), !517)
  %878 = add i32 %861, 4, !dbg !1134
  %879 = icmp eq i32 %878, %857, !dbg !1134
  br i1 %879, label %880, label %858, !dbg !1134, !llvm.loop !1135

880:                                              ; preds = %858
  %881 = icmp eq i32 %854, 0, !dbg !1122
  br i1 %881, label %896, label %882, !dbg !1122

882:                                              ; preds = %880, %847
  %883 = phi i32 [ %829, %847 ], [ %876, %880 ]
  %884 = phi i32 [ 0, %847 ], [ %877, %880 ]
  %885 = icmp ne i32 %854, 0, !dbg !1137
  call void @llvm.assume(i1 %885), !dbg !1137
  br label %886, !dbg !1137

886:                                              ; preds = %886, %882
  %887 = phi i32 [ %883, %882 ], [ %892, %886 ]
  %888 = phi i32 [ %884, %882 ], [ %893, %886 ]
  %889 = phi i32 [ 0, %882 ], [ %894, %886 ]
    #dbg_value(i32 %887, !507, !DIExpression(), !517)
    #dbg_value(i32 %888, !506, !DIExpression(), !517)
  %890 = lshr i32 %852, %888, !dbg !1138
  %891 = and i32 %890, 1, !dbg !1138
  %892 = add nsw i32 %891, %887, !dbg !1138
    #dbg_value(i32 %892, !507, !DIExpression(), !517)
  %893 = add nuw nsw i32 %888, 1, !dbg !1139
    #dbg_value(i32 %893, !506, !DIExpression(), !517)
  %894 = add i32 %889, 1, !dbg !1140
  %895 = icmp eq i32 %894, %854, !dbg !1140
  br i1 %895, label %896, label %886, !dbg !1140, !llvm.loop !1141

896:                                              ; preds = %886, %880
  %897 = phi i32 [ %876, %880 ], [ %892, %886 ], !dbg !1123
    #dbg_value(i32 %897, !507, !DIExpression(), !517)
  %898 = add nuw nsw i64 %828, 1, !dbg !1143
    #dbg_value(i64 %898, !505, !DIExpression(), !517)
  br label %826, !dbg !1144

899:                                              ; preds = %844
    #dbg_value(i32 %829, !507, !DIExpression(), !517)
    #dbg_value(i64 %828, !505, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !517)
  %900 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1145
  %901 = getelementptr inbounds nuw i8, ptr addrspace(271) %900, i32 536, !dbg !1146
  %902 = load i32, ptr addrspace(271) %901, align 4, !dbg !1147
    #dbg_value(i32 %902, !505, !DIExpression(), !517)
  %903 = icmp slt i32 %902, 3, !dbg !1148
  br i1 %903, label %904, label %939, !dbg !1150

904:                                              ; preds = %899
  %905 = and i32 %902, 1, !dbg !1151
  %906 = icmp eq i32 %905, 0, !dbg !1151
  br i1 %906, label %907, label %916, !dbg !1151

907:                                              ; preds = %904
    #dbg_value(i32 %902, !505, !DIExpression(), !517)
  %908 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1152
  %909 = getelementptr inbounds nuw i8, ptr addrspace(271) %908, i32 500, !dbg !1154
  %910 = getelementptr inbounds i32, ptr addrspace(271) %909, i32 %902, !dbg !1152
  store i32 9, ptr addrspace(271) %910, align 4, !dbg !1155
  %911 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1156
  %912 = getelementptr inbounds nuw i8, ptr addrspace(271) %911, i32 536, !dbg !1157
  %913 = load i32, ptr addrspace(271) %912, align 4, !dbg !1158
  %914 = add nsw i32 %913, 1, !dbg !1159
  store i32 %914, ptr addrspace(271) %912, align 4, !dbg !1160
  %915 = or disjoint i32 %902, 1, !dbg !1161
    #dbg_value(i32 %915, !505, !DIExpression(), !517)
  br label %916, !dbg !1151

916:                                              ; preds = %907, %904
  %917 = phi i32 [ %902, %904 ], [ %915, %907 ]
  %918 = icmp eq i32 %902, 2, !dbg !1151
  br i1 %918, label %937, label %919, !dbg !1151

919:                                              ; preds = %916, %919
  %920 = phi i32 [ %935, %919 ], [ %917, %916 ]
    #dbg_value(i32 %920, !505, !DIExpression(), !517)
  %921 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1152
  %922 = getelementptr inbounds nuw i8, ptr addrspace(271) %921, i32 500, !dbg !1154
  %923 = getelementptr inbounds i32, ptr addrspace(271) %922, i32 %920, !dbg !1152
  store i32 9, ptr addrspace(271) %923, align 4, !dbg !1162
  %924 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1156
  %925 = getelementptr inbounds nuw i8, ptr addrspace(271) %924, i32 536, !dbg !1157
  %926 = load i32, ptr addrspace(271) %925, align 4, !dbg !1158
  %927 = add nsw i32 %926, 1, !dbg !1163
  store i32 %927, ptr addrspace(271) %925, align 4, !dbg !1164
    #dbg_value(i32 %920, !505, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !517)
  %928 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1152
  %929 = getelementptr i8, ptr addrspace(271) %928, i32 504, !dbg !1152
  %930 = getelementptr i32, ptr addrspace(271) %929, i32 %920, !dbg !1152
  store i32 9, ptr addrspace(271) %930, align 4, !dbg !1165
  %931 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1156
  %932 = getelementptr inbounds nuw i8, ptr addrspace(271) %931, i32 536, !dbg !1157
  %933 = load i32, ptr addrspace(271) %932, align 4, !dbg !1158
  %934 = add nsw i32 %933, 1, !dbg !1166
  store i32 %934, ptr addrspace(271) %932, align 4, !dbg !1167
  %935 = add i32 %920, 2, !dbg !1168
    #dbg_value(i32 %935, !505, !DIExpression(), !517)
  %936 = icmp eq i32 %935, 3, !dbg !1169
  br i1 %936, label %937, label %919, !dbg !1170, !llvm.loop !1171

937:                                              ; preds = %919, %916
  %938 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1173
  br label %939, !dbg !1174

939:                                              ; preds = %937, %899
  %940 = phi ptr addrspace(271) [ %938, %937 ], [ %900, %899 ], !dbg !1173
  %941 = sitofp i32 %829 to float, !dbg !1174
  %942 = fdiv float %941, 4.800000e+01, !dbg !1175
  %943 = fmul float %942, 1.000000e+02, !dbg !1176
  %944 = fptosi float %943 to i32, !dbg !1177
  %945 = getelementptr inbounds nuw i8, ptr addrspace(271) %940, i32 552, !dbg !1178
  store i32 %944, ptr addrspace(271) %945, align 4, !dbg !1179
  %946 = icmp eq i32 %829, 0, !dbg !1180
  %947 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1182
  br i1 %946, label %954, label %948, !dbg !1184

948:                                              ; preds = %939
  %949 = getelementptr inbounds nuw i8, ptr addrspace(271) %947, i32 552, !dbg !1185
  %950 = load i32, ptr addrspace(271) %949, align 4, !dbg !1185
  %951 = icmp eq i32 %950, 0, !dbg !1186
  br i1 %951, label %952, label %954, !dbg !1187

952:                                              ; preds = %948
  store i32 1, ptr addrspace(271) %949, align 4, !dbg !1188
  %953 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1182
  br label %954, !dbg !1190

954:                                              ; preds = %952, %948, %939
  %955 = phi ptr addrspace(271) [ %953, %952 ], [ %947, %948 ], [ %947, %939 ], !dbg !1182
  %956 = getelementptr inbounds nuw i8, ptr addrspace(271) %955, i32 552, !dbg !1191
  %957 = load i32, ptr addrspace(271) %956, align 4, !dbg !1191
  %958 = icmp eq i32 %957, 100, !dbg !1192
  br i1 %958, label %959, label %970, !dbg !1193

959:                                              ; preds = %954
  %960 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1194
  %961 = getelementptr inbounds nuw i8, ptr addrspace(271) %960, i32 8, !dbg !1195
  %962 = load i32, ptr addrspace(271) %961, align 8, !dbg !1195
  %963 = and i32 %962, 256, !dbg !1196
  %964 = icmp eq i32 %963, 0, !dbg !1197
  br i1 %964, label %965, label %970, !dbg !1198

965:                                              ; preds = %959
  %966 = getelementptr inbounds nuw i8, ptr addrspace(271) %955, i32 460, !dbg !1199
  %967 = load i32, ptr addrspace(271) %966, align 4, !dbg !1201
  %968 = or i32 %967, 64, !dbg !1202
  store i32 %968, ptr addrspace(271) %966, align 4, !dbg !1203
  %969 = load ptr addrspace(271), ptr @gHistSel, align 4
  br label %970, !dbg !1204

970:                                              ; preds = %965, %959, %954
  %971 = phi ptr addrspace(271) [ %969, %965 ], [ %955, %959 ], [ %955, %954 ]
    #dbg_value(i32 0, !505, !DIExpression(), !517)
  %972 = getelementptr inbounds nuw i8, ptr addrspace(271) %971, i32 536
  %973 = load i32, ptr addrspace(271) %972, align 4
  %974 = icmp sgt i32 %973, 0, !dbg !1205
  br i1 %974, label %975, label %991, !dbg !1207

975:                                              ; preds = %970
  %976 = getelementptr inbounds nuw i8, ptr addrspace(271) %971, i32 500
  %977 = load ptr addrspace(271), ptr @gProgress, align 4
  %978 = getelementptr inbounds nuw i8, ptr addrspace(271) %977, i32 52
  %979 = load i32, ptr addrspace(271) %978, align 4
  br label %980, !dbg !1207

980:                                              ; preds = %975, %988
  %981 = phi i32 [ 0, %975 ], [ %989, %988 ]
    #dbg_value(i32 %981, !505, !DIExpression(), !517)
  %982 = getelementptr inbounds nuw i32, ptr addrspace(271) %976, i32 %981, !dbg !1208
  %983 = load i32, ptr addrspace(271) %982, align 4, !dbg !1208
  %984 = icmp eq i32 %983, %979, !dbg !1211
  br i1 %984, label %985, label %988, !dbg !1212

985:                                              ; preds = %980
  %986 = getelementptr inbounds nuw i8, ptr addrspace(271) %971, i32 468, !dbg !1213
  store i32 %981, ptr addrspace(271) %986, align 4, !dbg !1215
  %987 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1216
  br label %991, !dbg !1217

988:                                              ; preds = %980
  %989 = add nuw nsw i32 %981, 1, !dbg !1218
    #dbg_value(i32 %989, !505, !DIExpression(), !517)
  %990 = icmp eq i32 %989, %973, !dbg !1219
  br i1 %990, label %991, label %980, !dbg !1220, !llvm.loop !1221

991:                                              ; preds = %988, %970, %985
  %992 = phi ptr addrspace(271) [ %987, %985 ], [ %971, %970 ], [ %971, %988 ], !dbg !1216
  %993 = getelementptr inbounds nuw i8, ptr addrspace(271) %992, i32 468, !dbg !1216
  %994 = load i32, ptr addrspace(271) %993, align 4, !dbg !1216
  %995 = add nsw i32 %994, -1, !dbg !1224
  %996 = getelementptr inbounds nuw i8, ptr addrspace(271) %992, i32 540, !dbg !1225
  store i32 %995, ptr addrspace(271) %996, align 4, !dbg !1226
  %997 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1227
  %998 = getelementptr inbounds nuw i8, ptr addrspace(271) %997, i32 540, !dbg !1229
  %999 = load i32, ptr addrspace(271) %998, align 4, !dbg !1229
  %1000 = icmp slt i32 %999, 0, !dbg !1230
  br i1 %1000, label %1001, label %1006, !dbg !1231

1001:                                             ; preds = %991
  %1002 = getelementptr inbounds nuw i8, ptr addrspace(271) %997, i32 536, !dbg !1232
  %1003 = load i32, ptr addrspace(271) %1002, align 4, !dbg !1232
  %1004 = add nsw i32 %1003, %999, !dbg !1234
  store i32 %1004, ptr addrspace(271) %998, align 4, !dbg !1235
  %1005 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1236
  br label %1006, !dbg !1237

1006:                                             ; preds = %1001, %991
  %1007 = phi ptr addrspace(271) [ %1005, %1001 ], [ %997, %991 ], !dbg !1236
  %1008 = getelementptr inbounds nuw i8, ptr addrspace(271) %1007, i32 480, !dbg !1238
  store i32 -1, ptr addrspace(271) %1008, align 4, !dbg !1239
  %1009 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1240
  %1010 = getelementptr inbounds nuw i8, ptr addrspace(271) %1009, i32 484, !dbg !1241
  store i32 8, ptr addrspace(271) %1010, align 4, !dbg !1242
  %1011 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1243
  %1012 = getelementptr inbounds nuw i8, ptr addrspace(271) %1011, i32 556, !dbg !1244
  store i32 -1, ptr addrspace(271) %1012, align 4, !dbg !1245
    #dbg_value(i32 0, !505, !DIExpression(), !517)
  %1013 = call i32 @Rand_Range(i32 noundef 32) #5, !dbg !1246
  %1014 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1249
  %1015 = getelementptr inbounds nuw i8, ptr addrspace(271) %1014, i32 564, !dbg !1250
  store i32 %1013, ptr addrspace(271) %1015, align 4, !dbg !1251
    #dbg_value(i32 1, !505, !DIExpression(), !517)
  %1016 = call i32 @Rand_Range(i32 noundef 32) #5, !dbg !1252
  %1017 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1249
  %1018 = getelementptr inbounds nuw i8, ptr addrspace(271) %1017, i32 568, !dbg !1249
  store i32 %1016, ptr addrspace(271) %1018, align 4, !dbg !1253
    #dbg_value(i32 2, !505, !DIExpression(), !517)
  %1019 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1254
  %1020 = getelementptr inbounds nuw i8, ptr addrspace(271) %1019, i32 8, !dbg !1256
  %1021 = load i32, ptr addrspace(271) %1020, align 8, !dbg !1256
  %1022 = and i32 %1021, 128, !dbg !1257
  %1023 = icmp eq i32 %1022, 0, !dbg !1258
  br i1 %1023, label %1029, label %1024, !dbg !1259

1024:                                             ; preds = %1006
  call void @HistSel_RollEvent() #7, !dbg !1260
  %1025 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1262
  %1026 = getelementptr inbounds nuw i8, ptr addrspace(271) %1025, i32 556, !dbg !1264
  %1027 = load i32, ptr addrspace(271) %1026, align 4, !dbg !1264
  %1028 = icmp sgt i32 %1027, -1, !dbg !1265
  br i1 %1028, label %1031, label %1037, !dbg !1266

1029:                                             ; preds = %1006
  %1030 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1267
  br label %1031

1031:                                             ; preds = %1024, %1029
  %1032 = phi ptr addrspace(271) [ %1030, %1029 ], [ %1025, %1024 ]
  %1033 = phi i32 [ 16, %1029 ], [ 32, %1024 ]
  %1034 = getelementptr inbounds nuw i8, ptr addrspace(271) %1032, i32 460, !dbg !1269
  %1035 = load i32, ptr addrspace(271) %1034, align 4, !dbg !1269
  %1036 = or i32 %1035, %1033, !dbg !1269
  store i32 %1036, ptr addrspace(271) %1034, align 4, !dbg !1269
  br label %1037, !dbg !1270

1037:                                             ; preds = %1031, %1024
  %1038 = call i32 @Rand_Range(i32 noundef 10) #5, !dbg !1270
  %1039 = mul i32 %1038, 60, !dbg !1271
  %1040 = add i32 %1039, 300, !dbg !1272
  %1041 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1273
  %1042 = getelementptr inbounds nuw i8, ptr addrspace(271) %1041, i32 592, !dbg !1274
  store i32 %1040, ptr addrspace(271) %1042, align 4, !dbg !1275
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1276
  ret void, !dbg !1277
}

; Function Attrs: noimplicitfloat
declare !dbg !1278 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1281 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1284 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1288 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1291 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1294 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1298 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1301 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1304 dso_local void @IconWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1305 dso_local void @MsgWin_Init(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1308 dso_local void @MsgWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_Term() local_unnamed_addr #0 !dbg !1309 {
  tail call void @MsgWin_Term() #5, !dbg !1312
  tail call void @IconWin_Term() #5, !dbg !1313
    #dbg_value(i32 0, !1311, !DIExpression(), !1314)
    #dbg_value(i32 poison, !1311, !DIExpression(), !1314)
  %1 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1315
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 80, !dbg !1318
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1319
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !1320
    #dbg_value(i32 poison, !1311, !DIExpression(), !1314)
  %4 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1321
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !1323
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1323
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1324
  br i1 %7, label %13, label %8, !dbg !1325

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1326
  tail call void @Heap_Free(ptr noundef %9) #5, !dbg !1328
  %10 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1329
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !1330
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !1331
  %12 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1332
  br label %13, !dbg !1334

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !1332
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1335
  br i1 %15, label %18, label %16, !dbg !1336

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1337
  tail call void @Heap_Free(ptr noundef %17) #5, !dbg !1339
  store ptr addrspace(271) null, ptr @gHistSel, align 4, !dbg !1340
  br label %18, !dbg !1341

18:                                               ; preds = %16, %13
  ret void, !dbg !1342
}

; Function Attrs: noimplicitfloat
declare !dbg !1343 dso_local void @MsgWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1344 dso_local void @IconWin_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1345 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1348 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_Draw() local_unnamed_addr #0 !dbg !1351 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !1378
    #dbg_assign(i1 poison, !1353, !DIExpression(), !1378, ptr %1, !DIExpression(), !1379)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !1380
    #dbg_assign(i1 poison, !1359, !DIExpression(), !1380, ptr %2, !DIExpression(), !1379)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1381
    #dbg_assign(i1 poison, !1368, !DIExpression(), !1381, ptr %3, !DIExpression(), !1379)
  %4 = alloca [64 x i8], align 16, !DIAssignID !1382
    #dbg_assign(i1 poison, !1372, !DIExpression(), !1382, ptr %4, !DIExpression(), !1379)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #6, !dbg !1383
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1384
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !1385
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1386
  %5 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1387
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 124, !dbg !1388
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1388
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1387
  tail call void @Sprite_DrawPicture(ptr noundef %8, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !1389
  %9 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1390
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 80, !dbg !1391
    #dbg_value(ptr addrspace(271) %10, !1374, !DIExpression(), !1379)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1392
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #5, !dbg !1393
  %12 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1394
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 564, !dbg !1395
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1396
  call void @FlashAnim_Blink(ptr noundef %11, ptr noundef nonnull %1, ptr noundef %14, i32 noundef 0) #5, !dbg !1397
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #5, !dbg !1398
  %15 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1399
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 560, !dbg !1401
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1401
  %18 = icmp eq i32 %17, 0, !dbg !1402
  br i1 %18, label %19, label %22, !dbg !1403

19:                                               ; preds = %0
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 572, !dbg !1404
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1406
  call void @FlashAnim_Talk(ptr noundef %11, ptr noundef nonnull %1, ptr noundef %21, i32 noundef 0) #5, !dbg !1407
  br label %23, !dbg !1408

22:                                               ; preds = %0
  call void @FlashAnim_ShowNext2(ptr noundef %11, ptr noundef nonnull %1, i32 noundef 0) #5, !dbg !1409
  br label %23

23:                                               ; preds = %22, %19
  %24 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1411
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 556, !dbg !1413
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1413
  %27 = icmp sgt i32 %26, -1, !dbg !1414
  br i1 %27, label %28, label %49, !dbg !1415

28:                                               ; preds = %23
  %29 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %26) #5, !dbg !1416
  %30 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1418
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 556, !dbg !1419
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1419
  %33 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.4, i32 noundef %32) #5, !dbg !1420
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #5, !dbg !1421
  %34 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1422
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 568, !dbg !1422
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1423
  call void @FlashAnim_Blink(ptr noundef %11, ptr noundef nonnull %1, ptr noundef %36, i32 noundef 0) #5, !dbg !1424
  %37 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1425
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 556, !dbg !1426
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1426
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @.str.5, i32 noundef %39) #5, !dbg !1427
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull %4, ptr noundef nonnull %1) #5, !dbg !1428
  %41 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1429
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 560, !dbg !1431
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !1431
  %44 = icmp eq i32 %43, 1, !dbg !1432
  br i1 %44, label %45, label %48, !dbg !1433

45:                                               ; preds = %28
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 576, !dbg !1434
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !1436
  call void @FlashAnim_Talk(ptr noundef %11, ptr noundef nonnull %1, ptr noundef %47, i32 noundef 0) #5, !dbg !1437
  br label %49, !dbg !1438

48:                                               ; preds = %28
  call void @FlashAnim_ShowNext2(ptr noundef %11, ptr noundef nonnull %1, i32 noundef 0) #5, !dbg !1439
  br label %49

49:                                               ; preds = %23, %48, %45
  %50 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1441
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 552, !dbg !1442
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1442
  call void @Num_Draw(ptr noundef %11, ptr noundef nonnull @.str.6, i32 noundef 0, i32 noundef 3, i32 noundef %52, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1443
    #dbg_value(i32 0, !1373, !DIExpression(), !1379)
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %55 = getelementptr inbounds nuw i8, ptr %2, i64 12
  store i32 0, ptr %2, align 4, !dbg !1444, !DIAssignID !1447
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1447, ptr %2, !DIExpression(), !1379)
  store i32 0, ptr %53, align 4, !dbg !1448, !DIAssignID !1449
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1449, ptr %53, !DIExpression(), !1379)
  store i32 32, ptr %54, align 4, !dbg !1450, !DIAssignID !1451
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1451, ptr %54, !DIExpression(), !1379)
  store i32 32, ptr %55, align 4, !dbg !1452, !DIAssignID !1453
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1453, ptr %55, !DIExpression(), !1379)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull @.str.7, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #5, !dbg !1454
  %56 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1456
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 500, !dbg !1458
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 540, !dbg !1459
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !1459
  %60 = getelementptr inbounds i32, ptr addrspace(271) %57, i32 %59, !dbg !1456
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1456
  %62 = icmp ne i32 %61, 9, !dbg !1460
  %63 = zext i1 %62 to i32
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %63) #5, !dbg !1461
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1462
    #dbg_value(i32 1, !1373, !DIExpression(), !1379)
  store i32 32, ptr %2, align 4, !dbg !1463, !DIAssignID !1447
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1447, ptr %2, !DIExpression(), !1379)
  store i32 0, ptr %53, align 4, !dbg !1464, !DIAssignID !1449
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1449, ptr %53, !DIExpression(), !1379)
  store i32 64, ptr %54, align 4, !dbg !1465, !DIAssignID !1451
    #dbg_assign(i32 64, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1451, ptr %54, !DIExpression(), !1379)
  store i32 32, ptr %55, align 4, !dbg !1466, !DIAssignID !1453
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1453, ptr %55, !DIExpression(), !1379)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull @.str.9, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #5, !dbg !1467
  %64 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1468
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 500, !dbg !1470
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 468, !dbg !1471
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1471
  %68 = add nsw i32 %67, 1, !dbg !1472
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 536, !dbg !1473
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1473
  %71 = srem i32 %68, %70, !dbg !1474
  %72 = getelementptr inbounds i32, ptr addrspace(271) %65, i32 %71, !dbg !1468
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1468
  %74 = icmp ne i32 %73, 9, !dbg !1475
  %75 = zext i1 %74 to i32, !dbg !1476
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %75) #5, !dbg !1477
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1462
    #dbg_value(i32 0, !1373, !DIExpression(), !1379)
  store i32 0, ptr %2, align 4, !dbg !1478, !DIAssignID !1481
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1481, ptr %2, !DIExpression(), !1379)
  store i32 0, ptr %53, align 4, !dbg !1482, !DIAssignID !1483
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1483, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1484, !DIAssignID !1485
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1485, ptr %54, !DIExpression(), !1379)
  store i32 32, ptr %55, align 4, !dbg !1486, !DIAssignID !1487
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1487, ptr %55, !DIExpression(), !1379)
  %76 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 1) #5, !dbg !1488
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #5, !dbg !1489
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1490
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #5, !dbg !1491
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1492
    #dbg_value(i32 1, !1373, !DIExpression(), !1379)
  store i32 0, ptr %2, align 4, !dbg !1493, !DIAssignID !1481
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1481, ptr %2, !DIExpression(), !1379)
  store i32 32, ptr %53, align 4, !dbg !1494, !DIAssignID !1483
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1483, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1495, !DIAssignID !1485
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1485, ptr %54, !DIExpression(), !1379)
  store i32 64, ptr %55, align 4, !dbg !1496, !DIAssignID !1487
    #dbg_assign(i32 64, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1487, ptr %55, !DIExpression(), !1379)
  %77 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.11, i32 noundef 2) #5, !dbg !1488
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.12, ptr noundef nonnull %1) #5, !dbg !1489
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1490
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #5, !dbg !1491
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1492
    #dbg_value(i32 0, !1373, !DIExpression(), !1379)
  store i32 0, ptr %2, align 4, !dbg !1497, !DIAssignID !1500
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1500, ptr %2, !DIExpression(), !1379)
  store i32 0, ptr %53, align 4, !dbg !1501, !DIAssignID !1502
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1502, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1503, !DIAssignID !1504
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1504, ptr %54, !DIExpression(), !1379)
  store i32 32, ptr %55, align 4, !dbg !1505, !DIAssignID !1506
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1506, ptr %55, !DIExpression(), !1379)
  %78 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 1) #5, !dbg !1507
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1508
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1509
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1510
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1511
    #dbg_value(i32 1, !1373, !DIExpression(), !1379)
  store i32 0, ptr %2, align 4, !dbg !1512, !DIAssignID !1500
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1500, ptr %2, !DIExpression(), !1379)
  store i32 32, ptr %53, align 4, !dbg !1513, !DIAssignID !1502
    #dbg_assign(i32 32, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1502, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1514, !DIAssignID !1504
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1504, ptr %54, !DIExpression(), !1379)
  store i32 64, ptr %55, align 4, !dbg !1515, !DIAssignID !1506
    #dbg_assign(i32 64, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1506, ptr %55, !DIExpression(), !1379)
  %79 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 2) #5, !dbg !1507
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1508
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1509
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1510
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1511
    #dbg_value(i32 2, !1373, !DIExpression(), !1379)
  store i32 0, ptr %2, align 4, !dbg !1516, !DIAssignID !1500
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1500, ptr %2, !DIExpression(), !1379)
  store i32 64, ptr %53, align 4, !dbg !1517, !DIAssignID !1502
    #dbg_assign(i32 64, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1502, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1518, !DIAssignID !1504
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1504, ptr %54, !DIExpression(), !1379)
  store i32 96, ptr %55, align 4, !dbg !1519, !DIAssignID !1506
    #dbg_assign(i32 96, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1506, ptr %55, !DIExpression(), !1379)
  %80 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef 3) #5, !dbg !1507
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.15, ptr noundef nonnull %1) #5, !dbg !1508
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1509
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef nonnull %3, ptr noundef nonnull @.str.16, ptr noundef nonnull %1) #5, !dbg !1510
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1511
    #dbg_value(i32 0, !1373, !DIExpression(), !1379)
  %81 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.17, i32 noundef 1) #5, !dbg !1520
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1523
  %82 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1524
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 500, !dbg !1525
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 540, !dbg !1526
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !1526
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 536, !dbg !1527
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1527
  %88 = srem i32 %85, %87, !dbg !1528
  %89 = getelementptr inbounds i32, ptr addrspace(271) %83, i32 %88, !dbg !1524
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1524
  call void @Flash_ClipSetTex(ptr noundef %11, ptr noundef nonnull %1, i32 noundef %90) #5, !dbg !1529
    #dbg_value(i32 1, !1373, !DIExpression(), !1379)
  %91 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.17, i32 noundef 2) #5, !dbg !1520
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1523
  %92 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1524
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 500, !dbg !1525
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 540, !dbg !1526
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1526
  %96 = add nsw i32 %95, 1, !dbg !1530
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 536, !dbg !1527
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !1527
  %99 = srem i32 %96, %98, !dbg !1528
  %100 = getelementptr inbounds i32, ptr addrspace(271) %93, i32 %99, !dbg !1524
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !1524
  call void @Flash_ClipSetTex(ptr noundef %11, ptr noundef nonnull %1, i32 noundef %101) #5, !dbg !1529
    #dbg_value(i32 2, !1373, !DIExpression(), !1379)
  %102 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.17, i32 noundef 3) #5, !dbg !1520
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1523
  %103 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1524
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 500, !dbg !1525
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 540, !dbg !1526
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1526
  %107 = add nsw i32 %106, 2, !dbg !1530
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 536, !dbg !1527
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1527
  %110 = srem i32 %107, %109, !dbg !1528
  %111 = getelementptr inbounds i32, ptr addrspace(271) %104, i32 %110, !dbg !1524
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1524
  call void @Flash_ClipSetTex(ptr noundef %11, ptr noundef nonnull %1, i32 noundef %112) #5, !dbg !1529
    #dbg_value(i32 3, !1373, !DIExpression(), !1379)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.18, ptr noundef nonnull %1) #5, !dbg !1531
  %113 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1532
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 500, !dbg !1533
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 544, !dbg !1534
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1534
  %117 = getelementptr inbounds i32, ptr addrspace(271) %114, i32 %116, !dbg !1532
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1532
  call void @Flash_ClipSetTex(ptr noundef %11, ptr noundef nonnull %1, i32 noundef %118) #5, !dbg !1535
    #dbg_value(i32 0, !1373, !DIExpression(), !1379)
  %119 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.19, i32 noundef 1) #5, !dbg !1536
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1539
  store i32 0, ptr %2, align 4, !dbg !1540, !DIAssignID !1543
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1543, ptr %2, !DIExpression(), !1379)
  %120 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1544
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 500, !dbg !1545
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 468, !dbg !1546
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1546
  %124 = getelementptr inbounds i32, ptr addrspace(271) %121, i32 %123, !dbg !1544
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1544
  %126 = srem i32 %125, 8, !dbg !1547
  %127 = shl nsw i32 %126, 5, !dbg !1548
  store i32 %127, ptr %53, align 4, !dbg !1549, !DIAssignID !1550
    #dbg_assign(i32 %127, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1550, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1551, !DIAssignID !1552
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1552, ptr %54, !DIExpression(), !1379)
  %128 = add nsw i32 %127, 32, !dbg !1553
  store i32 %128, ptr %55, align 4, !dbg !1554, !DIAssignID !1555
    #dbg_assign(i32 %128, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1555, ptr %55, !DIExpression(), !1379)
  %129 = load i32, ptr addrspace(271) %122, align 4, !dbg !1556
  %130 = getelementptr inbounds i32, ptr addrspace(271) %121, i32 %129, !dbg !1557
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1557
  %132 = sdiv i32 %131, 8, !dbg !1558
  call void @Flash_ClipSetTex(ptr noundef %11, ptr noundef nonnull %1, i32 noundef %132) #5, !dbg !1559
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1560
    #dbg_value(i32 1, !1373, !DIExpression(), !1379)
  %133 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.19, i32 noundef 2) #5, !dbg !1536
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1539
  store i32 0, ptr %2, align 4, !dbg !1561, !DIAssignID !1563
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1563, ptr %2, !DIExpression(), !1379)
  %134 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1564
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 500, !dbg !1565
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 548, !dbg !1566
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1566
  %138 = getelementptr inbounds i32, ptr addrspace(271) %135, i32 %137, !dbg !1564
  %139 = load i32, ptr addrspace(271) %138, align 4, !dbg !1564
  %140 = srem i32 %139, 8, !dbg !1567
  %141 = shl nsw i32 %140, 5, !dbg !1568
  store i32 %141, ptr %53, align 4, !dbg !1569, !DIAssignID !1570
    #dbg_assign(i32 %141, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1570, ptr %53, !DIExpression(), !1379)
  store i32 512, ptr %54, align 4, !dbg !1571, !DIAssignID !1572
    #dbg_assign(i32 512, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1572, ptr %54, !DIExpression(), !1379)
  %142 = add nsw i32 %141, 32, !dbg !1573
  store i32 %142, ptr %55, align 4, !dbg !1574, !DIAssignID !1575
    #dbg_assign(i32 %142, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1575, ptr %55, !DIExpression(), !1379)
  %143 = load i32, ptr addrspace(271) %136, align 4, !dbg !1576
  %144 = getelementptr inbounds i32, ptr addrspace(271) %135, i32 %143, !dbg !1577
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !1577
  %146 = sdiv i32 %145, 8, !dbg !1578
  call void @Flash_ClipSetTex(ptr noundef %11, ptr noundef nonnull %1, i32 noundef %146) #5, !dbg !1579
  call void @Flash_ClipSetUv(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1560
    #dbg_value(i32 2, !1373, !DIExpression(), !1379)
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull @.str.20, ptr noundef nonnull %1) #5, !dbg !1580
  %147 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1581
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 16, !dbg !1583
  %149 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1584
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 500, !dbg !1585
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 468, !dbg !1586
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !1586
  %153 = getelementptr inbounds i32, ptr addrspace(271) %150, i32 %152, !dbg !1584
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !1584
  %155 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %148, i32 %154, !dbg !1587
  %156 = load i32, ptr addrspace(271) %155, align 8, !dbg !1588
  %157 = lshr i32 %156, 1, !dbg !1589
  %158 = and i32 %157, 1, !dbg !1589
  call void @Flash_ClipSetFlags(ptr noundef %11, ptr noundef nonnull %1, i32 noundef 2, i32 noundef %158) #5, !dbg !1590
    #dbg_assign(i1 poison, !1376, !DIExpression(), !1591, ptr poison, !DIExpression(), !1592)
  store i32 0, ptr %2, align 4, !dbg !1593, !DIAssignID !1594
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1594, ptr %2, !DIExpression(), !1379)
  store i32 0, ptr %53, align 4, !dbg !1595, !DIAssignID !1596
    #dbg_assign(i32 0, !1359, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1596, ptr %53, !DIExpression(), !1379)
  store i32 64, ptr %54, align 4, !dbg !1597, !DIAssignID !1598
    #dbg_assign(i32 64, !1359, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1598, ptr %54, !DIExpression(), !1379)
  store i32 64, ptr %55, align 4, !dbg !1599, !DIAssignID !1600
    #dbg_assign(i32 64, !1359, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1600, ptr %55, !DIExpression(), !1379)
    #dbg_value(i64 0, !1373, !DIExpression(), !1379)
  %159 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 1) #5, !dbg !1601
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1604
  %160 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1605
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 580, !dbg !1606
  %162 = addrspacecast ptr addrspace(271) %161 to ptr, !dbg !1607
  call void @FlashAnim_Scroll(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %162, float noundef 0.000000e+00, float noundef 0x3FD6C16C00000000) #5, !dbg !1608
    #dbg_value(i64 1, !1373, !DIExpression(), !1379)
  %163 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 2) #5, !dbg !1601
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1604
  %164 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1605
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 584, !dbg !1605
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !1607
  call void @FlashAnim_Scroll(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %166, float noundef 0.000000e+00, float noundef 0x3FD6C16C00000000) #5, !dbg !1608
    #dbg_value(i64 2, !1373, !DIExpression(), !1379)
  %167 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.21, i32 noundef 3) #5, !dbg !1601
  call void @Flash_FindLabel(ptr noundef %11, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !1604
  %168 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1605
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 588, !dbg !1605
  %170 = addrspacecast ptr addrspace(271) %169 to ptr, !dbg !1607
  call void @FlashAnim_Scroll(ptr noundef %11, ptr noundef nonnull %1, ptr noundef nonnull %2, ptr noundef null, ptr noundef %170, float noundef 0.000000e+00, float noundef 0x3FE1111100000000) #5, !dbg !1608
    #dbg_value(i32 poison, !1373, !DIExpression(), !1379)
  %171 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1609
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 80, !dbg !1612
  %173 = addrspacecast ptr addrspace(271) %172 to ptr, !dbg !1613
  call void @Flash_Draw(ptr noundef %173) #5, !dbg !1614
  call void @IconWin_Draw() #5, !dbg !1615
  %174 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1616
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 8, !dbg !1617
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 484, !dbg !1618
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1618
  %178 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %175, i32 %177, !dbg !1616
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1616
  %180 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !1616
  call void @MsgWin_SetText(ptr noundef %180) #5, !dbg !1619
  %181 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1620
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 480, !dbg !1621
  %183 = load i32, ptr addrspace(271) %182, align 4, !dbg !1621
  call void @MsgWin_Draw(i32 noundef 0, i32 noundef 0, i32 noundef %183) #5, !dbg !1622
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1623
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !1623
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1623
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #6, !dbg !1623
  ret void, !dbg !1624
}

; Function Attrs: noimplicitfloat
declare !dbg !1625 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1628 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1636 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1637 dso_local void @FlashAnim_ShowNext2(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1640 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1645 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1648 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1651 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1655 dso_local void @Flash_ClipSetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1656 dso_local void @FlashAnim_Scroll(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1660 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1661 dso_local void @IconWin_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1662 dso_local void @MsgWin_SetText(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1663 dso_local void @MsgWin_Draw(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_PlateGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1666 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1676
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1676, ptr %4, !DIExpression(), !1677)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1678
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1678, ptr %5, !DIExpression(), !1677)
    #dbg_value(i32 %0, !1670, !DIExpression(), !1677)
    #dbg_value(i32 %1, !1671, !DIExpression(), !1677)
    #dbg_value(ptr %2, !1672, !DIExpression(), !1677)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1679
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1680
  %6 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1681
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 80, !dbg !1682
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1683
    #dbg_value(ptr addrspace(271) %8, !1675, !DIExpression(), !1677)
  switch i32 %1, label %18 [
    i32 0, label %10
    i32 2, label %9
  ], !dbg !1684

9:                                                ; preds = %3
  br label %10, !dbg !1685

10:                                               ; preds = %3, %9
  %11 = phi i32 [ 472, %9 ], [ 464, %3 ]
  %12 = phi ptr [ @.str.14, %9 ], [ @.str.11, %3 ]
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %11, !dbg !1687
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1687
  %15 = add nsw i32 %14, 1, !dbg !1687
  %16 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull %12, i32 noundef %15) #5, !dbg !1687
  %17 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1688
  call void @Flash_FindLabel(ptr noundef %17, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1689
  call void @Flash_ClipGotoLabel(ptr noundef %17, ptr noundef nonnull %4, ptr noundef %2) #5, !dbg !1690
  br label %18, !dbg !1691

18:                                               ; preds = %3, %10
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1691
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1691
  ret void, !dbg !1692
}

; Function Attrs: noimplicitfloat
declare !dbg !1693 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_Update() local_unnamed_addr #0 !dbg !1696 {
  %1 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1699
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 460, !dbg !1701
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1701
  %4 = and i32 %3, 8, !dbg !1702
  %5 = icmp eq i32 %4, 0, !dbg !1703
  br i1 %5, label %41, label %6, !dbg !1704

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 480, !dbg !1705
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !1705
  %9 = add i32 %8, -14, !dbg !1708
  %10 = icmp ult i32 %9, 6, !dbg !1708
  br i1 %10, label %11, label %41, !dbg !1708

11:                                               ; preds = %6
  %12 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1709
  %13 = icmp eq i32 %12, 5, !dbg !1712
  %14 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1713
  br i1 %13, label %15, label %41, !dbg !1716

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 560, !dbg !1717
  store i32 0, ptr addrspace(271) %16, align 4, !dbg !1719
  %17 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1720
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 464, !dbg !1721
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 492, !dbg !1722
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1722
  %21 = getelementptr inbounds i32, ptr addrspace(271) %18, i32 %20, !dbg !1720
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1720
  %23 = add nsw i32 %22, 5, !dbg !1723
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 480, !dbg !1724
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !1725
  %25 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1726
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 484, !dbg !1728
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1729
  %28 = icmp ult i32 %27, 9, !dbg !1730
  br i1 %28, label %29, label %41, !dbg !1730

29:                                               ; preds = %15
  %30 = shl nuw nsw i32 %27, 2, !dbg !1730
  %31 = zext nneg i32 %27 to i64, !dbg !1730
  %32 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %31, !dbg !1730
  %33 = load i32, ptr %32, align 4, !dbg !1730
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 %30, !dbg !1731
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 44, !dbg !1731
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !1731
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1731
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 480, !dbg !1731
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1731
  tail call void @Voice_PlayWithSubtitle(ptr noundef %37, i32 noundef %33, i32 noundef %39) #5, !dbg !1731
  %40 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1713
  br label %41, !dbg !1732

41:                                               ; preds = %15, %0, %11, %6, %29
  %42 = phi ptr addrspace(271) [ %1, %0 ], [ %14, %11 ], [ %1, %6 ], [ %25, %15 ], [ %40, %29 ], !dbg !1713
    #dbg_value(i32 0, !1698, !DIExpression(), !1733)
    #dbg_value(i32 poison, !1698, !DIExpression(), !1733)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 80, !dbg !1734
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1735
  tail call void @Flash_Advance(ptr noundef %44) #5, !dbg !1736
    #dbg_value(i32 poison, !1698, !DIExpression(), !1733)
  %45 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1737
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 96, !dbg !1739
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !1739
  %48 = and i32 %47, 1, !dbg !1740
  %49 = icmp eq i32 %48, 0, !dbg !1741
  br i1 %49, label %53, label %50, !dbg !1742

50:                                               ; preds = %41
  %51 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 15) #5, !dbg !1743
  %52 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1745
  br label %53, !dbg !1747

53:                                               ; preds = %50, %41
  %54 = phi ptr addrspace(271) [ %52, %50 ], [ %45, %41 ], !dbg !1745
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 592, !dbg !1748
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1749
  %57 = add nsw i32 %56, -1, !dbg !1750
  store i32 %57, ptr addrspace(271) %55, align 4, !dbg !1751
  %58 = icmp eq i32 %56, 0, !dbg !1752
  br i1 %58, label %59, label %66, !dbg !1753

59:                                               ; preds = %53
  %60 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 13) #5, !dbg !1754
  %61 = tail call i32 @Rand_Range(i32 noundef 10) #5, !dbg !1756
  %62 = mul i32 %61, 60, !dbg !1757
  %63 = add i32 %62, 300, !dbg !1758
  %64 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1759
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 592, !dbg !1760
  store i32 %63, ptr addrspace(271) %65, align 4, !dbg !1761
  br label %66, !dbg !1762

66:                                               ; preds = %59, %53
  ret void, !dbg !1763
}

; Function Attrs: noimplicitfloat
declare !dbg !1764 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1767 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1768 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HistSel_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1771 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1776
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1776, ptr %2, !DIExpression(), !1777)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1783
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1784
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1784, ptr %4, !DIExpression(), !1785)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1787
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1788
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1788, ptr %6, !DIExpression(), !1789)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1792
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1793
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1793, ptr %8, !DIExpression(), !1794)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1796
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1797
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1797, ptr %10, !DIExpression(), !1798)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1803
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1804
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1804, ptr %12, !DIExpression(), !1805)
  %13 = alloca [64 x i8], align 16, !DIAssignID !1807
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1808
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1808, ptr %14, !DIExpression(), !1809)
  %15 = alloca [64 x i8], align 16, !DIAssignID !1812
  %16 = alloca %struct.MFlashRef, align 4, !DIAssignID !1813
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1813, ptr %16, !DIExpression(), !1814)
  %17 = alloca [64 x i8], align 16, !DIAssignID !1816
  %18 = alloca %struct.MFlashRef, align 4, !DIAssignID !1817
    #dbg_assign(i1 poison, !1673, !DIExpression(), !1817, ptr %18, !DIExpression(), !1818)
  %19 = alloca [64 x i8], align 16, !DIAssignID !1822
    #dbg_value(ptr %0, !1775, !DIExpression(), !1823)
  %20 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1824
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 88, !dbg !1826
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1826
  %23 = and i32 %22, 2, !dbg !1827
  %24 = icmp eq i32 %23, 0, !dbg !1828
  br i1 %24, label %593, label %25, !dbg !1829

25:                                               ; preds = %1
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 460, !dbg !1830
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1830
  %28 = and i32 %27, 4, !dbg !1831
  %29 = icmp eq i32 %28, 0, !dbg !1832
  br i1 %29, label %30, label %42, !dbg !1833

30:                                               ; preds = %25
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1822, ptr %19, !DIExpression(), !1818)
    #dbg_value(i32 0, !1670, !DIExpression(), !1818)
    #dbg_value(i32 0, !1671, !DIExpression(), !1818)
    #dbg_value(ptr @.str.22, !1672, !DIExpression(), !1818)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #6, !dbg !1834
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #6, !dbg !1835
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 80, !dbg !1836
    #dbg_value(ptr addrspace(271) %31, !1675, !DIExpression(), !1818)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 464, !dbg !1837
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1837
  %34 = add nsw i32 %33, 1, !dbg !1837
  %35 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %19, ptr noundef nonnull @.str.11, i32 noundef %34) #5, !dbg !1837
  %36 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !1838
  call void @Flash_FindLabel(ptr noundef %36, ptr noundef null, ptr noundef nonnull %19, ptr noundef nonnull %18) #5, !dbg !1839
  call void @Flash_ClipGotoLabel(ptr noundef %36, ptr noundef nonnull %18, ptr noundef nonnull @.str.22) #5, !dbg !1840
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #6, !dbg !1841
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #6, !dbg !1841
  %37 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1842
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 460, !dbg !1843
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !1844
  %40 = or i32 %39, 4, !dbg !1845
  store i32 %40, ptr addrspace(271) %38, align 4, !dbg !1846
  %41 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1847
  br label %42, !dbg !1848

42:                                               ; preds = %30, %25
  %43 = phi ptr addrspace(271) [ %41, %30 ], [ %20, %25 ], !dbg !1847
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 492, !dbg !1849
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1850
  switch i32 %45, label %593 [
    i32 0, label %46
    i32 1, label %227
    i32 2, label %428
  ], !dbg !1851

46:                                               ; preds = %42
  %47 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1852
  %48 = and i32 %47, 8, !dbg !1853
  %49 = icmp eq i32 %48, 0, !dbg !1854
  br i1 %49, label %108, label %50, !dbg !1855

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !1856
  store i32 0, ptr addrspace(271) %51, align 4, !dbg !1857
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1816, ptr %17, !DIExpression(), !1814)
    #dbg_value(i32 0, !1670, !DIExpression(), !1814)
    #dbg_value(i32 0, !1671, !DIExpression(), !1814)
    #dbg_value(ptr @.str.23, !1672, !DIExpression(), !1814)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #6, !dbg !1858
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #6, !dbg !1859
  %52 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1860
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 80, !dbg !1861
    #dbg_value(ptr addrspace(271) %53, !1675, !DIExpression(), !1814)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 464, !dbg !1862
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1862
  %56 = add nsw i32 %55, 1, !dbg !1862
  %57 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %17, ptr noundef nonnull @.str.11, i32 noundef %56) #5, !dbg !1862
  %58 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1863
  call void @Flash_FindLabel(ptr noundef %58, ptr noundef null, ptr noundef nonnull %17, ptr noundef nonnull %16) #5, !dbg !1864
  call void @Flash_ClipGotoLabel(ptr noundef %58, ptr noundef nonnull %16, ptr noundef nonnull @.str.23) #5, !dbg !1865
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #6, !dbg !1866
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #6, !dbg !1866
  %59 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1867
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 464, !dbg !1868
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 492, !dbg !1869
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1869
  %63 = getelementptr inbounds i32, ptr addrspace(271) %60, i32 %62, !dbg !1867
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !1870
  %65 = add nsw i32 %64, -1, !dbg !1871
  store i32 %65, ptr addrspace(271) %63, align 4, !dbg !1872
  %66 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1873
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 464, !dbg !1875
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 492, !dbg !1876
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !1876
  %70 = getelementptr inbounds i32, ptr addrspace(271) %67, i32 %69, !dbg !1873
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !1873
  %72 = icmp slt i32 %71, 0, !dbg !1877
  br i1 %72, label %73, label %75, !dbg !1878

73:                                               ; preds = %50
  store i32 1, ptr addrspace(271) %70, align 4, !dbg !1879
  %74 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1881
  br label %75, !dbg !1882

75:                                               ; preds = %73, %50
  %76 = phi ptr addrspace(271) [ %74, %73 ], [ %66, %50 ], !dbg !1881
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1812, ptr %15, !DIExpression(), !1809)
    #dbg_value(i32 0, !1670, !DIExpression(), !1809)
    #dbg_value(i32 0, !1671, !DIExpression(), !1809)
    #dbg_value(ptr @.str.22, !1672, !DIExpression(), !1809)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #6, !dbg !1883
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #6, !dbg !1884
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 80, !dbg !1885
    #dbg_value(ptr addrspace(271) %77, !1675, !DIExpression(), !1809)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 464, !dbg !1886
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1886
  %80 = add nsw i32 %79, 1, !dbg !1886
  %81 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.11, i32 noundef %80) #5, !dbg !1886
  %82 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !1887
  call void @Flash_FindLabel(ptr noundef %82, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #5, !dbg !1888
  call void @Flash_ClipGotoLabel(ptr noundef %82, ptr noundef nonnull %14, ptr noundef nonnull @.str.22) #5, !dbg !1889
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #6, !dbg !1890
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #6, !dbg !1890
  %83 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1891
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 464, !dbg !1892
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 492, !dbg !1893
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !1893
  %87 = getelementptr inbounds i32, ptr addrspace(271) %84, i32 %86, !dbg !1891
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !1891
  %89 = add nsw i32 %88, 5, !dbg !1894
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 480, !dbg !1895
  store i32 %89, ptr addrspace(271) %90, align 4, !dbg !1896
  %91 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1897
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 484, !dbg !1899
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !1900
  %94 = icmp ult i32 %93, 9, !dbg !1901
  br i1 %94, label %95, label %106, !dbg !1901

95:                                               ; preds = %75
  %96 = shl nuw nsw i32 %93, 2, !dbg !1901
  %97 = zext nneg i32 %93 to i64, !dbg !1901
  %98 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %97, !dbg !1901
  %99 = load i32, ptr %98, align 4, !dbg !1901
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 %96, !dbg !1902
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 44, !dbg !1902
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !1902
  %103 = addrspacecast ptr addrspace(271) %102 to ptr, !dbg !1902
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 480, !dbg !1902
  %105 = load i32, ptr addrspace(271) %104, align 4, !dbg !1902
  call void @Voice_PlayWithSubtitle(ptr noundef %103, i32 noundef %99, i32 noundef %105) #5, !dbg !1902
  br label %106, !dbg !1903

106:                                              ; preds = %75, %95
  %107 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1904
  br label %593, !dbg !1905

108:                                              ; preds = %46
  %109 = and i32 %47, 4, !dbg !1906
  %110 = icmp eq i32 %109, 0, !dbg !1907
  br i1 %110, label %169, label %111, !dbg !1908

111:                                              ; preds = %108
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !1909
  store i32 0, ptr addrspace(271) %112, align 4, !dbg !1910
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1807, ptr %13, !DIExpression(), !1805)
    #dbg_value(i32 0, !1670, !DIExpression(), !1805)
    #dbg_value(i32 0, !1671, !DIExpression(), !1805)
    #dbg_value(ptr @.str.23, !1672, !DIExpression(), !1805)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #6, !dbg !1911
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #6, !dbg !1912
  %113 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1913
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 80, !dbg !1914
    #dbg_value(ptr addrspace(271) %114, !1675, !DIExpression(), !1805)
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 464, !dbg !1915
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1915
  %117 = add nsw i32 %116, 1, !dbg !1915
  %118 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.11, i32 noundef %117) #5, !dbg !1915
  %119 = addrspacecast ptr addrspace(271) %114 to ptr, !dbg !1916
  call void @Flash_FindLabel(ptr noundef %119, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #5, !dbg !1917
  call void @Flash_ClipGotoLabel(ptr noundef %119, ptr noundef nonnull %12, ptr noundef nonnull @.str.23) #5, !dbg !1918
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #6, !dbg !1919
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #6, !dbg !1919
  %120 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1920
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 464, !dbg !1921
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 492, !dbg !1922
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1922
  %124 = getelementptr inbounds i32, ptr addrspace(271) %121, i32 %123, !dbg !1920
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1923
  %126 = add nsw i32 %125, 1, !dbg !1924
  store i32 %126, ptr addrspace(271) %124, align 4, !dbg !1925
  %127 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1926
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 464, !dbg !1928
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 492, !dbg !1929
  %130 = load i32, ptr addrspace(271) %129, align 4, !dbg !1929
  %131 = getelementptr inbounds i32, ptr addrspace(271) %128, i32 %130, !dbg !1926
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !1926
  %133 = icmp sgt i32 %132, 1, !dbg !1930
  br i1 %133, label %134, label %136, !dbg !1931

134:                                              ; preds = %111
  store i32 0, ptr addrspace(271) %131, align 4, !dbg !1932
  %135 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1934
  br label %136, !dbg !1935

136:                                              ; preds = %134, %111
  %137 = phi ptr addrspace(271) [ %135, %134 ], [ %127, %111 ], !dbg !1934
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1803, ptr %11, !DIExpression(), !1798)
    #dbg_value(i32 0, !1670, !DIExpression(), !1798)
    #dbg_value(i32 0, !1671, !DIExpression(), !1798)
    #dbg_value(ptr @.str.22, !1672, !DIExpression(), !1798)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !1936
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !1937
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 80, !dbg !1938
    #dbg_value(ptr addrspace(271) %138, !1675, !DIExpression(), !1798)
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 464, !dbg !1939
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1939
  %141 = add nsw i32 %140, 1, !dbg !1939
  %142 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.11, i32 noundef %141) #5, !dbg !1939
  %143 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !1940
  call void @Flash_FindLabel(ptr noundef %143, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #5, !dbg !1941
  call void @Flash_ClipGotoLabel(ptr noundef %143, ptr noundef nonnull %10, ptr noundef nonnull @.str.22) #5, !dbg !1942
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !1943
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !1943
  %144 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1944
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 464, !dbg !1945
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 492, !dbg !1946
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1946
  %148 = getelementptr inbounds i32, ptr addrspace(271) %145, i32 %147, !dbg !1944
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1944
  %150 = add nsw i32 %149, 5, !dbg !1947
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 480, !dbg !1948
  store i32 %150, ptr addrspace(271) %151, align 4, !dbg !1949
  %152 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1950
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 484, !dbg !1952
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !1953
  %155 = icmp ult i32 %154, 9, !dbg !1954
  br i1 %155, label %156, label %167, !dbg !1954

156:                                              ; preds = %136
  %157 = shl nuw nsw i32 %154, 2, !dbg !1954
  %158 = zext nneg i32 %154 to i64, !dbg !1954
  %159 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %158, !dbg !1954
  %160 = load i32, ptr %159, align 4, !dbg !1954
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 %157, !dbg !1955
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 44, !dbg !1955
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 4, !dbg !1955
  %164 = addrspacecast ptr addrspace(271) %163 to ptr, !dbg !1955
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 480, !dbg !1955
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1955
  call void @Voice_PlayWithSubtitle(ptr noundef %164, i32 noundef %160, i32 noundef %166) #5, !dbg !1955
  br label %167, !dbg !1956

167:                                              ; preds = %136, %156
  %168 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1957
  br label %593, !dbg !1958

169:                                              ; preds = %108
  %170 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1959
  %171 = and i32 %170, 512, !dbg !1961
  %172 = icmp eq i32 %171, 0, !dbg !1962
  br i1 %172, label %218, label %173, !dbg !1963

173:                                              ; preds = %169
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !1964
  store i32 0, ptr addrspace(271) %174, align 4, !dbg !1966
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.24) #7, !dbg !1967
  %175 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1968
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 464, !dbg !1969
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 492, !dbg !1970
  %178 = load i32, ptr addrspace(271) %177, align 4, !dbg !1970
  %179 = getelementptr inbounds i32, ptr addrspace(271) %176, i32 %178, !dbg !1968
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !1971
  switch i32 %180, label %216 [
    i32 0, label %181
    i32 1, label %197
  ], !dbg !1972

181:                                              ; preds = %173
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 80, !dbg !1973
  %183 = addrspacecast ptr addrspace(271) %182 to ptr, !dbg !1975
  call void @Flash_GotoLabel(ptr noundef %183, ptr noundef nonnull @.str.25, i32 noundef 1) #5, !dbg !1976
  %184 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1977
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 8, !dbg !1979
  %186 = load i32, ptr addrspace(271) %185, align 8, !dbg !1980
  %187 = and i32 %186, 512, !dbg !1981
  %188 = icmp eq i32 %187, 0, !dbg !1982
  br i1 %188, label %191, label %189, !dbg !1983

189:                                              ; preds = %181
  %190 = and i32 %186, -513, !dbg !1984
  store i32 %190, ptr addrspace(271) %185, align 8, !dbg !1986
  br label %194, !dbg !1987

191:                                              ; preds = %181
  %192 = call i32 @Rand_Range(i32 noundef 3) #5, !dbg !1988
  %193 = add i32 %192, 19, !dbg !1990
  br label %194

194:                                              ; preds = %191, %189
  %195 = phi i32 [ %193, %191 ], [ 42, %189 ]
  %196 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1991
  br label %209, !dbg !1992

197:                                              ; preds = %173
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 80, !dbg !1993
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !1994
  call void @Flash_GotoLabel(ptr noundef %199, ptr noundef nonnull @.str.26, i32 noundef 1) #5, !dbg !1995
  %200 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1996
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 12, !dbg !1997
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !1998
  %203 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !1999
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 472, !dbg !1999
  store i32 %202, ptr addrspace(271) %204, align 4, !dbg !2000
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.22) #7, !dbg !2001
  %205 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2002
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 472, !dbg !2002
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !2002
  %208 = add nsw i32 %207, 7, !dbg !2003
  br label %209, !dbg !2004

209:                                              ; preds = %194, %197
  %210 = phi ptr addrspace(271) [ %205, %197 ], [ %196, %194 ]
  %211 = phi i32 [ %208, %197 ], [ %195, %194 ]
  %212 = phi i32 [ 2, %197 ], [ 1, %194 ]
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 480, !dbg !2005
  store i32 %211, ptr addrspace(271) %213, align 4, !dbg !2005
  call void @HistSel_PlayVoice() #7, !dbg !2005
  %214 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2005
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 492, !dbg !2005
  store i32 %212, ptr addrspace(271) %215, align 4, !dbg !2005
  br label %216, !dbg !2006

216:                                              ; preds = %209, %173
  %217 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2006
  br label %593, !dbg !2007

218:                                              ; preds = %169
  %219 = and i32 %170, 1024, !dbg !2008
  %220 = icmp eq i32 %219, 0, !dbg !2010
  br i1 %220, label %226, label %221, !dbg !2011

221:                                              ; preds = %218
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2012
  store i32 0, ptr addrspace(271) %222, align 4, !dbg !2014
  %223 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2015
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 496, !dbg !2016
  store i32 51, ptr addrspace(271) %224, align 4, !dbg !2017
  store i32 0, ptr %0, align 4, !dbg !2018
  %225 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !2019
  br label %593, !dbg !2020

226:                                              ; preds = %218
  call void @HistSel_Idle() #7, !dbg !2021
  br label %593

227:                                              ; preds = %42
  %228 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2023
  %229 = and i32 %228, 1, !dbg !2025
  %230 = icmp eq i32 %229, 0, !dbg !2026
  br i1 %230, label %300, label %231, !dbg !2027

231:                                              ; preds = %227
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2028
  store i32 0, ptr addrspace(271) %232, align 4, !dbg !2030
  %233 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2031
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 500, !dbg !2033
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 540, !dbg !2034
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !2034
  %237 = getelementptr inbounds i32, ptr addrspace(271) %234, i32 %236, !dbg !2031
  %238 = load i32, ptr addrspace(271) %237, align 4, !dbg !2031
  %239 = icmp eq i32 %238, 9, !dbg !2035
  br i1 %239, label %593, label %240, !dbg !2036

240:                                              ; preds = %231
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 80, !dbg !2037
  %242 = addrspacecast ptr addrspace(271) %241 to ptr, !dbg !2038
  call void @Flash_GotoLabel(ptr noundef %242, ptr noundef nonnull @.str.27, i32 noundef 1) #5, !dbg !2039
  %243 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2040
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 464, !dbg !2041
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 492, !dbg !2042
  %246 = load i32, ptr addrspace(271) %245, align 4, !dbg !2042
  %247 = getelementptr inbounds i32, ptr addrspace(271) %244, i32 %246, !dbg !2040
  %248 = load i32, ptr addrspace(271) %247, align 4, !dbg !2040
  %249 = add nsw i32 %248, 1, !dbg !2043
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 536, !dbg !2044
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !2044
  %252 = srem i32 %249, %251, !dbg !2045
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 544, !dbg !2046
  store i32 %252, ptr addrspace(271) %253, align 4, !dbg !2047
  %254 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2048
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 464, !dbg !2049
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 492, !dbg !2050
  %257 = load i32, ptr addrspace(271) %256, align 4, !dbg !2050
  %258 = getelementptr inbounds i32, ptr addrspace(271) %255, i32 %257, !dbg !2048
  %259 = load i32, ptr addrspace(271) %258, align 4, !dbg !2051
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 548, !dbg !2052
  store i32 %259, ptr addrspace(271) %260, align 4, !dbg !2053
  %261 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2054
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 464, !dbg !2055
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 492, !dbg !2056
  %264 = load i32, ptr addrspace(271) %263, align 4, !dbg !2056
  %265 = getelementptr inbounds i32, ptr addrspace(271) %262, i32 %264, !dbg !2054
  %266 = load i32, ptr addrspace(271) %265, align 4, !dbg !2057
  %267 = add nsw i32 %266, -1, !dbg !2058
  store i32 %267, ptr addrspace(271) %265, align 4, !dbg !2059
  %268 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2060
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 464, !dbg !2062
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 492, !dbg !2063
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !2063
  %272 = getelementptr inbounds i32, ptr addrspace(271) %269, i32 %271, !dbg !2060
  %273 = load i32, ptr addrspace(271) %272, align 4, !dbg !2060
  %274 = icmp slt i32 %273, 0, !dbg !2064
  br i1 %274, label %275, label %285, !dbg !2065

275:                                              ; preds = %240
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 536, !dbg !2066
  %277 = load i32, ptr addrspace(271) %276, align 4, !dbg !2066
  %278 = add nsw i32 %277, -1, !dbg !2068
  store i32 %278, ptr addrspace(271) %272, align 4, !dbg !2069
  %279 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2070
  %280 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 492
  %281 = load i32, ptr addrspace(271) %280, align 4, !dbg !2071
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %279, i32 464
  %283 = getelementptr inbounds i32, ptr addrspace(271) %282, i32 %281
  %284 = load i32, ptr addrspace(271) %283, align 4, !dbg !2070
  br label %285, !dbg !2072

285:                                              ; preds = %275, %240
  %286 = phi i32 [ %284, %275 ], [ %273, %240 ], !dbg !2070
  %287 = phi ptr addrspace(271) [ %279, %275 ], [ %268, %240 ], !dbg !2070
  %288 = add nsw i32 %286, -1, !dbg !2073
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %287, i32 540, !dbg !2074
  store i32 %288, ptr addrspace(271) %289, align 4, !dbg !2075
  %290 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2076
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 540, !dbg !2078
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !2078
  %293 = icmp slt i32 %292, 0, !dbg !2079
  br i1 %293, label %294, label %298, !dbg !2080

294:                                              ; preds = %285
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 536, !dbg !2081
  %296 = load i32, ptr addrspace(271) %295, align 4, !dbg !2081
  %297 = add nsw i32 %296, %292, !dbg !2083
  store i32 %297, ptr addrspace(271) %291, align 4, !dbg !2084
  br label %298, !dbg !2085

298:                                              ; preds = %294, %285
  call void @HistSel_SayItem() #7, !dbg !2086
  %299 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 10) #5, !dbg !2087
  br label %593, !dbg !2088

300:                                              ; preds = %227
  %301 = and i32 %228, 2, !dbg !2089
  %302 = icmp eq i32 %301, 0, !dbg !2091
  br i1 %302, label %371, label %303, !dbg !2092

303:                                              ; preds = %300
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2093
  store i32 0, ptr addrspace(271) %304, align 4, !dbg !2095
  %305 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2096
  %306 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 500, !dbg !2098
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 464, !dbg !2099
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 492, !dbg !2100
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !2100
  %310 = getelementptr inbounds i32, ptr addrspace(271) %307, i32 %309, !dbg !2101
  %311 = load i32, ptr addrspace(271) %310, align 4, !dbg !2101
  %312 = add nsw i32 %311, 1, !dbg !2102
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 536, !dbg !2103
  %314 = load i32, ptr addrspace(271) %313, align 4, !dbg !2103
  %315 = srem i32 %312, %314, !dbg !2104
  %316 = getelementptr inbounds i32, ptr addrspace(271) %306, i32 %315, !dbg !2096
  %317 = load i32, ptr addrspace(271) %316, align 4, !dbg !2096
  %318 = icmp eq i32 %317, 9, !dbg !2105
  br i1 %318, label %593, label %319, !dbg !2106

319:                                              ; preds = %303
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 80, !dbg !2107
  %321 = addrspacecast ptr addrspace(271) %320 to ptr, !dbg !2108
  call void @Flash_GotoLabel(ptr noundef %321, ptr noundef nonnull @.str.28, i32 noundef 1) #5, !dbg !2109
  %322 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2110
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 540, !dbg !2111
  %324 = load i32, ptr addrspace(271) %323, align 4, !dbg !2112
  %325 = getelementptr inbounds nuw i8, ptr addrspace(271) %322, i32 544, !dbg !2113
  store i32 %324, ptr addrspace(271) %325, align 4, !dbg !2114
  %326 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2115
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 464, !dbg !2116
  %328 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 492, !dbg !2117
  %329 = load i32, ptr addrspace(271) %328, align 4, !dbg !2117
  %330 = getelementptr inbounds i32, ptr addrspace(271) %327, i32 %329, !dbg !2115
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !2118
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %326, i32 548, !dbg !2119
  store i32 %331, ptr addrspace(271) %332, align 4, !dbg !2120
  %333 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2121
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 464, !dbg !2122
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 492, !dbg !2123
  %336 = load i32, ptr addrspace(271) %335, align 4, !dbg !2123
  %337 = getelementptr inbounds i32, ptr addrspace(271) %334, i32 %336, !dbg !2121
  %338 = load i32, ptr addrspace(271) %337, align 4, !dbg !2124
  %339 = add nsw i32 %338, 1, !dbg !2125
  store i32 %339, ptr addrspace(271) %337, align 4, !dbg !2126
  %340 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2127
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %340, i32 464, !dbg !2129
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %340, i32 492, !dbg !2130
  %343 = load i32, ptr addrspace(271) %342, align 4, !dbg !2130
  %344 = getelementptr inbounds i32, ptr addrspace(271) %341, i32 %343, !dbg !2127
  %345 = load i32, ptr addrspace(271) %344, align 4, !dbg !2127
  %346 = getelementptr inbounds nuw i8, ptr addrspace(271) %340, i32 536, !dbg !2131
  %347 = load i32, ptr addrspace(271) %346, align 4, !dbg !2131
  %348 = icmp slt i32 %345, %347, !dbg !2132
  br i1 %348, label %356, label %349, !dbg !2133

349:                                              ; preds = %319
  store i32 0, ptr addrspace(271) %344, align 4, !dbg !2134
  %350 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2136
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 492
  %352 = load i32, ptr addrspace(271) %351, align 4, !dbg !2137
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 464
  %354 = getelementptr inbounds i32, ptr addrspace(271) %353, i32 %352
  %355 = load i32, ptr addrspace(271) %354, align 4, !dbg !2136
  br label %356, !dbg !2138

356:                                              ; preds = %349, %319
  %357 = phi i32 [ %355, %349 ], [ %345, %319 ], !dbg !2136
  %358 = phi ptr addrspace(271) [ %350, %349 ], [ %340, %319 ], !dbg !2136
  %359 = add nsw i32 %357, -1, !dbg !2139
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %358, i32 540, !dbg !2140
  store i32 %359, ptr addrspace(271) %360, align 4, !dbg !2141
  %361 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2142
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 540, !dbg !2144
  %363 = load i32, ptr addrspace(271) %362, align 4, !dbg !2144
  %364 = icmp slt i32 %363, 0, !dbg !2145
  br i1 %364, label %365, label %369, !dbg !2146

365:                                              ; preds = %356
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %361, i32 536, !dbg !2147
  %367 = load i32, ptr addrspace(271) %366, align 4, !dbg !2147
  %368 = add nsw i32 %367, %363, !dbg !2149
  store i32 %368, ptr addrspace(271) %362, align 4, !dbg !2150
  br label %369, !dbg !2151

369:                                              ; preds = %365, %356
  call void @HistSel_SayItem() #7, !dbg !2152
  %370 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 10) #5, !dbg !2153
  br label %593, !dbg !2154

371:                                              ; preds = %300
  %372 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2155
  %373 = and i32 %372, 512, !dbg !2157
  %374 = icmp eq i32 %373, 0, !dbg !2158
  br i1 %374, label %411, label %375, !dbg !2159

375:                                              ; preds = %371
  %376 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2160
  store i32 0, ptr addrspace(271) %376, align 4, !dbg !2162
  %377 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2163
  %378 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 500, !dbg !2164
  %379 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 468, !dbg !2165
  %380 = load i32, ptr addrspace(271) %379, align 4, !dbg !2165
  %381 = getelementptr inbounds i32, ptr addrspace(271) %378, i32 %380, !dbg !2163
  %382 = load i32, ptr addrspace(271) %381, align 4, !dbg !2166
  switch i32 %382, label %401 [
    i32 9, label %383
    i32 8, label %385
  ], !dbg !2167

383:                                              ; preds = %375
  %384 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 7) #5, !dbg !2168
  br label %593, !dbg !2170

385:                                              ; preds = %375
  %386 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2171
  %387 = getelementptr inbounds nuw i8, ptr addrspace(271) %386, i32 144, !dbg !2172
  %388 = load i32, ptr addrspace(271) %387, align 8, !dbg !2173
  %389 = and i32 %388, -3, !dbg !2174
  store i32 %389, ptr addrspace(271) %387, align 8, !dbg !2175
  store i32 2, ptr %0, align 4, !dbg !2176
  %390 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2177
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %390, i32 460, !dbg !2178
  %392 = load i32, ptr addrspace(271) %391, align 4, !dbg !2179
  %393 = or i32 %392, 1, !dbg !2180
  store i32 %393, ptr addrspace(271) %391, align 4, !dbg !2181
  %394 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2182
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %394, i32 460, !dbg !2183
  %396 = load i32, ptr addrspace(271) %395, align 4, !dbg !2184
  %397 = or i32 %396, 2, !dbg !2185
  store i32 %397, ptr addrspace(271) %395, align 4, !dbg !2186
  %398 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2187
  %399 = getelementptr inbounds nuw i8, ptr addrspace(271) %398, i32 476, !dbg !2188
  store i32 15, ptr addrspace(271) %399, align 4, !dbg !2189
  %400 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 11) #5, !dbg !2190
  br label %593, !dbg !2191

401:                                              ; preds = %375
  %402 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2192
  %403 = getelementptr inbounds nuw i8, ptr addrspace(271) %402, i32 16, !dbg !2194
  %404 = getelementptr inbounds %struct.SaveSlot, ptr addrspace(271) %403, i32 %382, !dbg !2195
  %405 = load i32, ptr addrspace(271) %404, align 8, !dbg !2196
  %406 = and i32 %405, 8, !dbg !2197
  %407 = icmp eq i32 %406, 0, !dbg !2198
  %408 = select i1 %407, i32 151, i32 101, !dbg !2199
  %409 = getelementptr inbounds nuw i8, ptr addrspace(271) %377, i32 496, !dbg !2200
  store i32 %408, ptr addrspace(271) %409, align 4, !dbg !2200
  %410 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 11) #5, !dbg !2201
  br label %593, !dbg !2202

411:                                              ; preds = %371
  %412 = and i32 %372, 1024, !dbg !2203
  %413 = icmp eq i32 %412, 0, !dbg !2205
  br i1 %413, label %427, label %414, !dbg !2206

414:                                              ; preds = %411
  %415 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2207
  store i32 0, ptr addrspace(271) %415, align 4, !dbg !2209
  %416 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2210
  %417 = getelementptr inbounds nuw i8, ptr addrspace(271) %416, i32 80, !dbg !2211
  %418 = addrspacecast ptr addrspace(271) %417 to ptr, !dbg !2212
  call void @Flash_GotoLabel(ptr noundef %418, ptr noundef nonnull @.str.29, i32 noundef 1) #5, !dbg !2213
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.22) #7, !dbg !2214
  %419 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2215
  %420 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 464, !dbg !2216
  %421 = load i32, ptr addrspace(271) %420, align 4, !dbg !2215
  %422 = add nsw i32 %421, 5, !dbg !2217
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %419, i32 480, !dbg !2218
  store i32 %422, ptr addrspace(271) %423, align 4, !dbg !2219
  call void @HistSel_PlayVoice() #7, !dbg !2220
  %424 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2221
  %425 = getelementptr inbounds nuw i8, ptr addrspace(271) %424, i32 492, !dbg !2222
  store i32 0, ptr addrspace(271) %425, align 4, !dbg !2223
  %426 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !2224
  br label %593, !dbg !2225

427:                                              ; preds = %411
  call void @HistSel_Idle() #7, !dbg !2226
  br label %593

428:                                              ; preds = %42
  %429 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !2228
  %430 = and i32 %429, 8, !dbg !2229
  %431 = icmp eq i32 %430, 0, !dbg !2230
  br i1 %431, label %490, label %432, !dbg !2231

432:                                              ; preds = %428
  %433 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2232
  store i32 0, ptr addrspace(271) %433, align 4, !dbg !2233
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1796, ptr %9, !DIExpression(), !1794)
    #dbg_value(i32 0, !1670, !DIExpression(), !1794)
    #dbg_value(i32 2, !1671, !DIExpression(), !1794)
    #dbg_value(ptr @.str.23, !1672, !DIExpression(), !1794)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !2234
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !2235
  %434 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2236
  %435 = getelementptr inbounds nuw i8, ptr addrspace(271) %434, i32 80, !dbg !2237
    #dbg_value(ptr addrspace(271) %435, !1675, !DIExpression(), !1794)
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %434, i32 472, !dbg !2238
  %437 = load i32, ptr addrspace(271) %436, align 4, !dbg !2238
  %438 = add nsw i32 %437, 1, !dbg !2238
  %439 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.14, i32 noundef %438) #5, !dbg !2238
  %440 = addrspacecast ptr addrspace(271) %435 to ptr, !dbg !2239
  call void @Flash_FindLabel(ptr noundef %440, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #5, !dbg !2240
  call void @Flash_ClipGotoLabel(ptr noundef %440, ptr noundef nonnull %8, ptr noundef nonnull @.str.23) #5, !dbg !2241
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !2242
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !2242
  %441 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2243
  %442 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 464, !dbg !2244
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %441, i32 492, !dbg !2245
  %444 = load i32, ptr addrspace(271) %443, align 4, !dbg !2245
  %445 = getelementptr inbounds i32, ptr addrspace(271) %442, i32 %444, !dbg !2243
  %446 = load i32, ptr addrspace(271) %445, align 4, !dbg !2246
  %447 = add nsw i32 %446, -1, !dbg !2247
  store i32 %447, ptr addrspace(271) %445, align 4, !dbg !2248
  %448 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2249
  %449 = getelementptr inbounds nuw i8, ptr addrspace(271) %448, i32 464, !dbg !2251
  %450 = getelementptr inbounds nuw i8, ptr addrspace(271) %448, i32 492, !dbg !2252
  %451 = load i32, ptr addrspace(271) %450, align 4, !dbg !2252
  %452 = getelementptr inbounds i32, ptr addrspace(271) %449, i32 %451, !dbg !2249
  %453 = load i32, ptr addrspace(271) %452, align 4, !dbg !2249
  %454 = icmp slt i32 %453, 0, !dbg !2253
  br i1 %454, label %455, label %457, !dbg !2254

455:                                              ; preds = %432
  store i32 2, ptr addrspace(271) %452, align 4, !dbg !2255
  %456 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2257
  br label %457, !dbg !2258

457:                                              ; preds = %455, %432
  %458 = phi ptr addrspace(271) [ %456, %455 ], [ %448, %432 ], !dbg !2257
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1792, ptr %7, !DIExpression(), !1789)
    #dbg_value(i32 0, !1670, !DIExpression(), !1789)
    #dbg_value(i32 2, !1671, !DIExpression(), !1789)
    #dbg_value(ptr @.str.22, !1672, !DIExpression(), !1789)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2259
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !2260
  %459 = getelementptr inbounds nuw i8, ptr addrspace(271) %458, i32 80, !dbg !2261
    #dbg_value(ptr addrspace(271) %459, !1675, !DIExpression(), !1789)
  %460 = getelementptr inbounds nuw i8, ptr addrspace(271) %458, i32 472, !dbg !2262
  %461 = load i32, ptr addrspace(271) %460, align 4, !dbg !2262
  %462 = add nsw i32 %461, 1, !dbg !2262
  %463 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.14, i32 noundef %462) #5, !dbg !2262
  %464 = addrspacecast ptr addrspace(271) %459 to ptr, !dbg !2263
  call void @Flash_FindLabel(ptr noundef %464, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #5, !dbg !2264
  call void @Flash_ClipGotoLabel(ptr noundef %464, ptr noundef nonnull %6, ptr noundef nonnull @.str.22) #5, !dbg !2265
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2266
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2266
  %465 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2267
  %466 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 464, !dbg !2268
  %467 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 492, !dbg !2269
  %468 = load i32, ptr addrspace(271) %467, align 4, !dbg !2269
  %469 = getelementptr inbounds i32, ptr addrspace(271) %466, i32 %468, !dbg !2267
  %470 = load i32, ptr addrspace(271) %469, align 4, !dbg !2267
  %471 = add nsw i32 %470, 7, !dbg !2270
  %472 = getelementptr inbounds nuw i8, ptr addrspace(271) %465, i32 480, !dbg !2271
  store i32 %471, ptr addrspace(271) %472, align 4, !dbg !2272
  %473 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2273
  %474 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 484, !dbg !2275
  %475 = load i32, ptr addrspace(271) %474, align 4, !dbg !2276
  %476 = icmp ult i32 %475, 9, !dbg !2277
  br i1 %476, label %477, label %488, !dbg !2277

477:                                              ; preds = %457
  %478 = shl nuw nsw i32 %475, 2, !dbg !2277
  %479 = zext nneg i32 %475 to i64, !dbg !2277
  %480 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %479, !dbg !2277
  %481 = load i32, ptr %480, align 4, !dbg !2277
  %482 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 %478, !dbg !2278
  %483 = getelementptr inbounds nuw i8, ptr addrspace(271) %482, i32 44, !dbg !2278
  %484 = load ptr addrspace(271), ptr addrspace(271) %483, align 4, !dbg !2278
  %485 = addrspacecast ptr addrspace(271) %484 to ptr, !dbg !2278
  %486 = getelementptr inbounds nuw i8, ptr addrspace(271) %473, i32 480, !dbg !2278
  %487 = load i32, ptr addrspace(271) %486, align 4, !dbg !2278
  call void @Voice_PlayWithSubtitle(ptr noundef %485, i32 noundef %481, i32 noundef %487) #5, !dbg !2278
  br label %488, !dbg !2279

488:                                              ; preds = %457, %477
  %489 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !2280
  br label %593, !dbg !2281

490:                                              ; preds = %428
  %491 = and i32 %429, 4, !dbg !2282
  %492 = icmp eq i32 %491, 0, !dbg !2283
  br i1 %492, label %551, label %493, !dbg !2284

493:                                              ; preds = %490
  %494 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2285
  store i32 0, ptr addrspace(271) %494, align 4, !dbg !2286
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1787, ptr %5, !DIExpression(), !1785)
    #dbg_value(i32 0, !1670, !DIExpression(), !1785)
    #dbg_value(i32 2, !1671, !DIExpression(), !1785)
    #dbg_value(ptr @.str.23, !1672, !DIExpression(), !1785)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !2287
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2288
  %495 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2289
  %496 = getelementptr inbounds nuw i8, ptr addrspace(271) %495, i32 80, !dbg !2290
    #dbg_value(ptr addrspace(271) %496, !1675, !DIExpression(), !1785)
  %497 = getelementptr inbounds nuw i8, ptr addrspace(271) %495, i32 472, !dbg !2291
  %498 = load i32, ptr addrspace(271) %497, align 4, !dbg !2291
  %499 = add nsw i32 %498, 1, !dbg !2291
  %500 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.14, i32 noundef %499) #5, !dbg !2291
  %501 = addrspacecast ptr addrspace(271) %496 to ptr, !dbg !2292
  call void @Flash_FindLabel(ptr noundef %501, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !2293
  call void @Flash_ClipGotoLabel(ptr noundef %501, ptr noundef nonnull %4, ptr noundef nonnull @.str.23) #5, !dbg !2294
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2295
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !2295
  %502 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2296
  %503 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 464, !dbg !2297
  %504 = getelementptr inbounds nuw i8, ptr addrspace(271) %502, i32 492, !dbg !2298
  %505 = load i32, ptr addrspace(271) %504, align 4, !dbg !2298
  %506 = getelementptr inbounds i32, ptr addrspace(271) %503, i32 %505, !dbg !2296
  %507 = load i32, ptr addrspace(271) %506, align 4, !dbg !2299
  %508 = add nsw i32 %507, 1, !dbg !2300
  store i32 %508, ptr addrspace(271) %506, align 4, !dbg !2301
  %509 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2302
  %510 = getelementptr inbounds nuw i8, ptr addrspace(271) %509, i32 464, !dbg !2304
  %511 = getelementptr inbounds nuw i8, ptr addrspace(271) %509, i32 492, !dbg !2305
  %512 = load i32, ptr addrspace(271) %511, align 4, !dbg !2305
  %513 = getelementptr inbounds i32, ptr addrspace(271) %510, i32 %512, !dbg !2302
  %514 = load i32, ptr addrspace(271) %513, align 4, !dbg !2302
  %515 = icmp sgt i32 %514, 2, !dbg !2306
  br i1 %515, label %516, label %518, !dbg !2307

516:                                              ; preds = %493
  store i32 0, ptr addrspace(271) %513, align 4, !dbg !2308
  %517 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2310
  br label %518, !dbg !2311

518:                                              ; preds = %516, %493
  %519 = phi ptr addrspace(271) [ %517, %516 ], [ %509, %493 ], !dbg !2310
    #dbg_assign(i1 poison, !1674, !DIExpression(), !1783, ptr %3, !DIExpression(), !1777)
    #dbg_value(i32 0, !1670, !DIExpression(), !1777)
    #dbg_value(i32 2, !1671, !DIExpression(), !1777)
    #dbg_value(ptr @.str.22, !1672, !DIExpression(), !1777)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !2312
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2313
  %520 = getelementptr inbounds nuw i8, ptr addrspace(271) %519, i32 80, !dbg !2314
    #dbg_value(ptr addrspace(271) %520, !1675, !DIExpression(), !1777)
  %521 = getelementptr inbounds nuw i8, ptr addrspace(271) %519, i32 472, !dbg !2315
  %522 = load i32, ptr addrspace(271) %521, align 4, !dbg !2315
  %523 = add nsw i32 %522, 1, !dbg !2315
  %524 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.14, i32 noundef %523) #5, !dbg !2315
  %525 = addrspacecast ptr addrspace(271) %520 to ptr, !dbg !2316
  call void @Flash_FindLabel(ptr noundef %525, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !2317
  call void @Flash_ClipGotoLabel(ptr noundef %525, ptr noundef nonnull %2, ptr noundef nonnull @.str.22) #5, !dbg !2318
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2319
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2319
  %526 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2320
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 464, !dbg !2321
  %528 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 492, !dbg !2322
  %529 = load i32, ptr addrspace(271) %528, align 4, !dbg !2322
  %530 = getelementptr inbounds i32, ptr addrspace(271) %527, i32 %529, !dbg !2320
  %531 = load i32, ptr addrspace(271) %530, align 4, !dbg !2320
  %532 = add nsw i32 %531, 7, !dbg !2323
  %533 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 480, !dbg !2324
  store i32 %532, ptr addrspace(271) %533, align 4, !dbg !2325
  %534 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2326
  %535 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 484, !dbg !2328
  %536 = load i32, ptr addrspace(271) %535, align 4, !dbg !2329
  %537 = icmp ult i32 %536, 9, !dbg !2330
  br i1 %537, label %538, label %549, !dbg !2330

538:                                              ; preds = %518
  %539 = shl nuw nsw i32 %536, 2, !dbg !2330
  %540 = zext nneg i32 %536 to i64, !dbg !2330
  %541 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %540, !dbg !2330
  %542 = load i32, ptr %541, align 4, !dbg !2330
  %543 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 %539, !dbg !2331
  %544 = getelementptr inbounds nuw i8, ptr addrspace(271) %543, i32 44, !dbg !2331
  %545 = load ptr addrspace(271), ptr addrspace(271) %544, align 4, !dbg !2331
  %546 = addrspacecast ptr addrspace(271) %545 to ptr, !dbg !2331
  %547 = getelementptr inbounds nuw i8, ptr addrspace(271) %534, i32 480, !dbg !2331
  %548 = load i32, ptr addrspace(271) %547, align 4, !dbg !2331
  call void @Voice_PlayWithSubtitle(ptr noundef %546, i32 noundef %542, i32 noundef %548) #5, !dbg !2331
  br label %549, !dbg !2332

549:                                              ; preds = %518, %538
  %550 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !2333
  br label %593, !dbg !2334

551:                                              ; preds = %490
  %552 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !2335
  %553 = and i32 %552, 512, !dbg !2337
  %554 = icmp eq i32 %553, 0, !dbg !2338
  br i1 %554, label %576, label %555, !dbg !2339

555:                                              ; preds = %551
  %556 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2340
  store i32 0, ptr addrspace(271) %556, align 4, !dbg !2342
  %557 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2343
  %558 = getelementptr inbounds nuw i8, ptr addrspace(271) %557, i32 464, !dbg !2344
  %559 = getelementptr inbounds nuw i8, ptr addrspace(271) %557, i32 492, !dbg !2345
  %560 = load i32, ptr addrspace(271) %559, align 4, !dbg !2345
  %561 = getelementptr inbounds i32, ptr addrspace(271) %558, i32 %560, !dbg !2343
  %562 = load i32, ptr addrspace(271) %561, align 4, !dbg !2346
  %563 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2347
  %564 = getelementptr inbounds nuw i8, ptr addrspace(271) %563, i32 12, !dbg !2348
  store i32 %562, ptr addrspace(271) %564, align 4, !dbg !2349
  %565 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2350
  %566 = getelementptr inbounds nuw i8, ptr addrspace(271) %565, i32 80, !dbg !2351
  %567 = addrspacecast ptr addrspace(271) %566 to ptr, !dbg !2352
  call void @Flash_GotoLabel(ptr noundef %567, ptr noundef nonnull @.str.30, i32 noundef 1) #5, !dbg !2353
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.24) #7, !dbg !2354
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.22) #7, !dbg !2355
  %568 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2356
  %569 = getelementptr inbounds nuw i8, ptr addrspace(271) %568, i32 464, !dbg !2357
  %570 = load i32, ptr addrspace(271) %569, align 4, !dbg !2356
  %571 = add nsw i32 %570, 5, !dbg !2358
  %572 = getelementptr inbounds nuw i8, ptr addrspace(271) %568, i32 480, !dbg !2359
  store i32 %571, ptr addrspace(271) %572, align 4, !dbg !2360
  call void @HistSel_PlayVoice() #7, !dbg !2361
  %573 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2362
  %574 = getelementptr inbounds nuw i8, ptr addrspace(271) %573, i32 492, !dbg !2363
  store i32 0, ptr addrspace(271) %574, align 4, !dbg !2364
  %575 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !2365
  br label %593, !dbg !2366

576:                                              ; preds = %551
  %577 = and i32 %552, 1024, !dbg !2367
  %578 = icmp eq i32 %577, 0, !dbg !2369
  br i1 %578, label %592, label %579, !dbg !2370

579:                                              ; preds = %576
  %580 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 488, !dbg !2371
  store i32 0, ptr addrspace(271) %580, align 4, !dbg !2373
  %581 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2374
  %582 = getelementptr inbounds nuw i8, ptr addrspace(271) %581, i32 80, !dbg !2375
  %583 = addrspacecast ptr addrspace(271) %582 to ptr, !dbg !2376
  call void @Flash_GotoLabel(ptr noundef %583, ptr noundef nonnull @.str.30, i32 noundef 1) #5, !dbg !2377
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 2, ptr noundef nonnull @.str.23) #7, !dbg !2378
  call void @HistSel_PlateGoto(i32 noundef 0, i32 noundef 0, ptr noundef nonnull @.str.22) #7, !dbg !2379
  %584 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2380
  %585 = getelementptr inbounds nuw i8, ptr addrspace(271) %584, i32 464, !dbg !2381
  %586 = load i32, ptr addrspace(271) %585, align 4, !dbg !2380
  %587 = add nsw i32 %586, 5, !dbg !2382
  %588 = getelementptr inbounds nuw i8, ptr addrspace(271) %584, i32 480, !dbg !2383
  store i32 %587, ptr addrspace(271) %588, align 4, !dbg !2384
  call void @HistSel_PlayVoice() #7, !dbg !2385
  %589 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2386
  %590 = getelementptr inbounds nuw i8, ptr addrspace(271) %589, i32 492, !dbg !2387
  store i32 0, ptr addrspace(271) %590, align 4, !dbg !2388
  %591 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !2389
  br label %593, !dbg !2390

592:                                              ; preds = %576
  call void @HistSel_Idle() #7, !dbg !2391
  br label %593

593:                                              ; preds = %488, %555, %592, %579, %549, %298, %401, %385, %383, %427, %414, %369, %303, %231, %106, %216, %226, %221, %167, %1, %42
  ret void, !dbg !2393
}

; Function Attrs: noimplicitfloat
declare !dbg !2394 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @HistSel_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !2397 {
  %2 = alloca i32, align 4, !DIAssignID !2401
    #dbg_assign(i1 poison, !2400, !DIExpression(), !2401, ptr %2, !DIExpression(), !2402)
    #dbg_value(i32 %0, !2399, !DIExpression(), !2402)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !2403
  store i32 1, ptr %2, align 4, !dbg !2404, !DIAssignID !2405
    #dbg_assign(i32 1, !2400, !DIExpression(), !2405, ptr %2, !DIExpression(), !2402)
  tail call void @HistSel_Init(i32 noundef %0) #7, !dbg !2406
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2407
  br label %3, !dbg !2408

3:                                                ; preds = %116, %1
  call void @Gfx_BeginFrame() #5, !dbg !2409
  call void @Pad_Update() #5, !dbg !2411
  call void @Snd_Update() #5, !dbg !2412
  call void @ColorFade_Update() #5, !dbg !2413
  %4 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2414
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2416
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2416
  %7 = and i32 %6, 256, !dbg !2417
  %8 = icmp eq i32 %7, 0, !dbg !2418
  br i1 %8, label %9, label %12, !dbg !2419

9:                                                ; preds = %3
  call void @HistSel_Update() #7, !dbg !2420
  %10 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2422
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2422
  call void @HistGuide_Update(ptr noundef %11, ptr noundef nonnull %2) #5, !dbg !2423
  br label %12, !dbg !2424

12:                                               ; preds = %9, %3
  call void @HistSel_Draw() #7, !dbg !2425
  call void @ColorFade_Draw() #5, !dbg !2426
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !2427
  call void @Dma_Flush() #5, !dbg !2428
  call void @File_Stub264D90() #5, !dbg !2429
  %13 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2430
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 20, !dbg !2432
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2432
  %16 = and i32 %15, 256, !dbg !2433
  %17 = icmp eq i32 %16, 0, !dbg !2434
  br i1 %17, label %18, label %116, !dbg !2435

18:                                               ; preds = %12
  %19 = call i32 @ColorFade_IsInDone() #5, !dbg !2436
  %20 = icmp eq i32 %19, 0, !dbg !2438
  br i1 %20, label %79, label %21, !dbg !2439

21:                                               ; preds = %18
  %22 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2440
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 460, !dbg !2443
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2443
  %25 = and i32 %24, 8, !dbg !2444
  %26 = icmp eq i32 %25, 0, !dbg !2445
  br i1 %26, label %27, label %79, !dbg !2446

27:                                               ; preds = %21
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 88, !dbg !2447
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !2447
  %30 = and i32 %29, 2, !dbg !2448
  %31 = icmp eq i32 %30, 0, !dbg !2449
  br i1 %31, label %79, label %32, !dbg !2450

32:                                               ; preds = %27
  %33 = or disjoint i32 %24, 8, !dbg !2451
  store i32 %33, ptr addrspace(271) %23, align 4, !dbg !2453
  %34 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2454
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 460, !dbg !2456
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2456
  %37 = and i32 %36, 64, !dbg !2457
  %38 = icmp eq i32 %37, 0, !dbg !2458
  br i1 %38, label %41, label %39, !dbg !2459

39:                                               ; preds = %32
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 496, !dbg !2460
  store i32 1151, ptr addrspace(271) %40, align 4, !dbg !2462
  br label %79, !dbg !2463

41:                                               ; preds = %32
  %42 = and i32 %36, 16, !dbg !2464
  %43 = icmp eq i32 %42, 0, !dbg !2466
  br i1 %43, label %46, label %44, !dbg !2467

44:                                               ; preds = %41
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 496, !dbg !2468
  store i32 1, ptr addrspace(271) %45, align 4, !dbg !2470
  br label %79, !dbg !2471

46:                                               ; preds = %41
  %47 = and i32 %36, 32, !dbg !2472
  %48 = icmp eq i32 %47, 0, !dbg !2474
  br i1 %48, label %51, label %49, !dbg !2475

49:                                               ; preds = %46
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 496, !dbg !2476
  store i32 651, ptr addrspace(271) %50, align 4, !dbg !2478
  br label %79, !dbg !2479

51:                                               ; preds = %46
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 80, !dbg !2480
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2482
  call void @Flash_GotoLabel(ptr noundef %53, ptr noundef nonnull @.str.31, i32 noundef 1) #5, !dbg !2483
  %54 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2484
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 484, !dbg !2485
  store i32 8, ptr addrspace(271) %55, align 4, !dbg !2486
  %56 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2487
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 560, !dbg !2488
  store i32 0, ptr addrspace(271) %57, align 4, !dbg !2489
  %58 = call i32 @Rand_Range(i32 noundef 5) #5, !dbg !2490
  %59 = add i32 %58, 14, !dbg !2491
  %60 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2492
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 480, !dbg !2493
  store i32 %59, ptr addrspace(271) %61, align 4, !dbg !2494
  %62 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2495
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 484, !dbg !2497
  %64 = load i32, ptr addrspace(271) %63, align 4, !dbg !2498
  %65 = icmp ult i32 %64, 9, !dbg !2499
  br i1 %65, label %66, label %77, !dbg !2499

66:                                               ; preds = %51
  %67 = shl nuw nsw i32 %64, 2, !dbg !2499
  %68 = zext nneg i32 %64 to i64, !dbg !2499
  %69 = getelementptr inbounds nuw i32, ptr @switch.table.HistSel_Run, i64 %68, !dbg !2499
  %70 = load i32, ptr %69, align 4, !dbg !2499
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 %67, !dbg !2500
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 44, !dbg !2500
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !2500
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !2500
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 480, !dbg !2500
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !2500
  call void @Voice_PlayWithSubtitle(ptr noundef %74, i32 noundef %70, i32 noundef %76) #5, !dbg !2500
  br label %77, !dbg !2501

77:                                               ; preds = %51, %66
  %78 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 14) #5, !dbg !2502
  br label %79

79:                                               ; preds = %21, %27, %44, %77, %49, %39, %18
  %80 = call i32 @ColorFade_IsFadingOut() #5, !dbg !2503
  %81 = icmp eq i32 %80, 0, !dbg !2505
  br i1 %81, label %83, label %82, !dbg !2506

82:                                               ; preds = %79
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !2507
  call void @Bgm_FadeOutStep() #5, !dbg !2509
  call void @StreamSe_FadeOutStep(i32 noundef 0) #5, !dbg !2510
  br label %116, !dbg !2511

83:                                               ; preds = %79
  %84 = call i32 @ColorFade_IsOutDone() #5, !dbg !2512
  %85 = icmp eq i32 %84, 0, !dbg !2514
  br i1 %85, label %86, label %122, !dbg !2515

86:                                               ; preds = %83
  %87 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2516
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 460, !dbg !2518
  %89 = load i32, ptr addrspace(271) %88, align 4, !dbg !2518
  %90 = and i32 %89, 2, !dbg !2519
  %91 = icmp eq i32 %90, 0, !dbg !2520
  br i1 %91, label %117, label %92, !dbg !2521

92:                                               ; preds = %86
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 476, !dbg !2522
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !2525
  %95 = add nsw i32 %94, -1, !dbg !2526
  store i32 %95, ptr addrspace(271) %93, align 4, !dbg !2527
  %96 = icmp eq i32 %94, 0, !dbg !2528
  br i1 %96, label %97, label %116, !dbg !2529

97:                                               ; preds = %92
  %98 = load i32, ptr %2, align 4, !dbg !2530
  %99 = icmp eq i32 %98, 1, !dbg !2533
  br i1 %99, label %101, label %100, !dbg !2534

100:                                              ; preds = %97
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !2535
  br label %102, !dbg !2537

101:                                              ; preds = %97
  call void @ColorFade_StartOut(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 20) #5, !dbg !2538
  br label %102

102:                                              ; preds = %101, %100
  %103 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2540
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 500, !dbg !2541
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 468, !dbg !2542
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !2542
  %107 = getelementptr inbounds i32, ptr addrspace(271) %104, i32 %106, !dbg !2540
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !2543
  %109 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2544
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 52, !dbg !2545
  store i32 %108, ptr addrspace(271) %110, align 4, !dbg !2546
  %111 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !2547
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 12, !dbg !2548
  %113 = load i32, ptr addrspace(271) %112, align 4, !dbg !2549
  %114 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !2550
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 60, !dbg !2551
  store i32 %113, ptr addrspace(271) %115, align 4, !dbg !2552
  br label %116, !dbg !2553

116:                                              ; preds = %102, %92, %121, %117, %82, %12
  br label %3, !dbg !2409

117:                                              ; preds = %86
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 496, !dbg !2554
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !2554
  %120 = icmp eq i32 %119, 0, !dbg !2556
  br i1 %120, label %121, label %116, !dbg !2557

121:                                              ; preds = %117
  call void @HistSel_Input(ptr noundef nonnull %2) #7, !dbg !2558
  br label %116, !dbg !2560

122:                                              ; preds = %83
  call void @MsgWin_Term() #5, !dbg !2561
  call void @IconWin_Term() #5, !dbg !2563
    #dbg_value(i32 0, !1311, !DIExpression(), !2564)
    #dbg_value(i32 poison, !1311, !DIExpression(), !2564)
  %123 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2565
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 80, !dbg !2566
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !2567
  call void @Flash_Destroy(ptr noundef %125) #5, !dbg !2568
    #dbg_value(i32 poison, !1311, !DIExpression(), !2564)
  %126 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2569
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 4, !dbg !2570
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !2570
  %129 = icmp eq ptr addrspace(271) %128, null, !dbg !2571
  br i1 %129, label %135, label %130, !dbg !2572

130:                                              ; preds = %122
  %131 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !2573
  call void @Heap_Free(ptr noundef %131) #5, !dbg !2574
  %132 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2575
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !2576
  store ptr addrspace(271) null, ptr addrspace(271) %133, align 4, !dbg !2577
  %134 = load ptr addrspace(271), ptr @gHistSel, align 4, !dbg !2578
  br label %135, !dbg !2579

135:                                              ; preds = %130, %122
  %136 = phi ptr addrspace(271) [ %134, %130 ], [ %126, %122 ], !dbg !2578
  %137 = icmp eq ptr addrspace(271) %136, null, !dbg !2580
  br i1 %137, label %140, label %138, !dbg !2581

138:                                              ; preds = %135
  %139 = addrspacecast ptr addrspace(271) %136 to ptr, !dbg !2582
  call void @Heap_Free(ptr noundef %139) #5, !dbg !2583
  store ptr addrspace(271) null, ptr @gHistSel, align 4, !dbg !2584
  br label %140, !dbg !2585

140:                                              ; preds = %135, %138
  call void @Dma_ResetBuffers() #5, !dbg !2586
  %141 = load i32, ptr %2, align 4, !dbg !2587
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2588
  ret i32 %141, !dbg !2589
}

; Function Attrs: noimplicitfloat
declare !dbg !2590 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2593 dso_local void @Gfx_BeginFrame() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2594 dso_local void @Pad_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2596 dso_local void @Snd_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2597 dso_local void @ColorFade_Update() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2598 dso_local void @HistGuide_Update(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2602 dso_local void @ColorFade_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2603 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2604 dso_local void @Dma_Flush() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2605 dso_local void @File_Stub264D90() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2606 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2609 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2610 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2611 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2612 dso_local void @StreamSe_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2613 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2614 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2615 dso_local void @Dma_ResetBuffers() local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!263, !264, !265, !266, !267, !268, !269}
!llvm.ident = !{!270}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHistSel", scope: !2, file: !106, line: 6, type: !212, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !103, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/menu/menu_b_d.c", directory: "/src")
!4 = !{!5, !8, !11, !14, !24, !26, !75}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !10)
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !13)
!13 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !16, line: 50, baseType: !17)
!16 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !16, line: 47, size: 160, elements: !18)
!18 = !{!19, !23}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !17, file: !16, line: 48, baseType: !20, size: 128)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !21)
!21 = !{!22}
!22 = !DISubrange(count: 4)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !17, file: !16, line: 49, baseType: !11, size: 32, offset: 128)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !25)
!25 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "MSave", file: !28, line: 72, baseType: !29)
!28 = !DIFile(filename: "include/menu/menu_c.h", directory: "/src")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MSave", file: !28, line: 69, size: 98688, elements: !30)
!30 = !{!31, !35}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "sum", scope: !29, file: !28, line: 70, baseType: !32, size: 64)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 2)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "body", scope: !29, file: !28, line: 71, baseType: !36, size: 98624, offset: 64)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "MSaveBody", file: !28, line: 67, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MSaveBody", file: !28, line: 55, size: 98624, elements: !38)
!38 = !{!39, !40, !41, !54, !58, !62, !63, !64, !68, !72, !74}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "unlockFlags", scope: !37, file: !28, line: 56, baseType: !5, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !37, file: !28, line: 57, baseType: !5, size: 32, offset: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !37, file: !28, line: 58, baseType: !42, size: 1152, offset: 64)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 1152, elements: !52)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "SaveSlot", file: !44, line: 62, baseType: !45)
!44 = !DIFile(filename: "include/sys/save.h", directory: "/src")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SaveSlot", file: !44, line: 59, size: 128, elements: !46)
!46 = !{!47, !48}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !45, file: !44, line: 60, baseType: !5, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !45, file: !44, line: 61, baseType: !49, size: 96, offset: 32)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 96, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 3)
!52 = !{!53}
!53 = !DISubrange(count: 9)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "unkA0", scope: !37, file: !28, line: 59, baseType: !55, size: 23424, offset: 1216)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 23424, elements: !56)
!56 = !{!57}
!57 = !DISubrange(count: 2928)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !37, file: !28, line: 60, baseType: !59, size: 192, offset: 24640)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !60, size: 192, elements: !50)
!60 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !61)
!61 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "stageBits", scope: !37, file: !28, line: 61, baseType: !60, size: 64, offset: 24832)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "bgmBits", scope: !37, file: !28, line: 62, baseType: !9, size: 32, offset: 24896)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unkC34", scope: !37, file: !28, line: 63, baseType: !65, size: 70816, offset: 24928)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 70816, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 8852)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !37, file: !28, line: 64, baseType: !69, size: 2800, offset: 95744)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 2800, elements: !70)
!70 = !{!71}
!71 = !DISubrange(count: 350)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk3026", scope: !37, file: !28, line: 65, baseType: !73, size: 16, offset: 98544)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 16, elements: !33)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "money", scope: !37, file: !28, line: 66, baseType: !5, size: 32, offset: 98560)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistProgress", file: !28, line: 45, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistProgress", file: !28, line: 33, size: 992, elements: !78)
!78 = !{!79, !80, !81, !84, !85, !86, !87, !91, !92, !93, !94}
!79 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !77, file: !28, line: 34, baseType: !5, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !77, file: !28, line: 35, baseType: !5, size: 32, offset: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !77, file: !28, line: 36, baseType: !82, size: 96, offset: 64)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 96, elements: !50)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !77, file: !28, line: 37, baseType: !5, size: 32, offset: 160)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !77, file: !28, line: 38, baseType: !5, size: 32, offset: 192)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "prevMode", scope: !77, file: !28, line: 39, baseType: !5, size: 32, offset: 224)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !77, file: !28, line: 40, baseType: !88, size: 160, offset: 256)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 160, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 5)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "subMenu", scope: !77, file: !28, line: 41, baseType: !5, size: 32, offset: 416)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "subMenuItem", scope: !77, file: !28, line: 42, baseType: !5, size: 32, offset: 448)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !77, file: !28, line: 43, baseType: !5, size: 32, offset: 480)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !77, file: !28, line: 44, baseType: !95, size: 480, offset: 512)
!95 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistReward", file: !28, line: 31, baseType: !96)
!96 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistReward", file: !28, line: 25, size: 480, elements: !97)
!97 = !{!98, !99, !100, !101, !102}
!98 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !96, file: !28, line: 26, baseType: !49, size: 96)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !96, file: !28, line: 27, baseType: !49, size: 96, offset: 96)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !96, file: !28, line: 28, baseType: !49, size: 96, offset: 192)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !96, file: !28, line: 29, baseType: !49, size: 96, offset: 288)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "episode", scope: !96, file: !28, line: 30, baseType: !49, size: 96, offset: 384)
!103 = !{!0, !104, !111, !116, !121, !126, !131, !136, !141, !143, !148, !150, !155, !157, !159, !164, !166, !168, !170, !172, !174, !176, !181, !186, !188, !190, !195, !197, !199, !201, !203, !205, !207}
!104 = !DIGlobalVariableExpression(var: !105, expr: !DIExpression())
!105 = distinct !DIGlobalVariable(scope: null, file: !106, line: 359, type: !107, isLocal: true, isDefinition: true)
!106 = !DIFile(filename: "src/menu/menu_b_d.c", directory: "/src")
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 120, elements: !109)
!108 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!109 = !{!110}
!110 = !DISubrange(count: 15)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !106, line: 359, type: !113, isLocal: true, isDefinition: true)
!113 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 152, elements: !114)
!114 = !{!115}
!115 = !DISubrange(count: 19)
!116 = !DIGlobalVariableExpression(var: !117, expr: !DIExpression())
!117 = distinct !DIGlobalVariable(scope: null, file: !106, line: 361, type: !118, isLocal: true, isDefinition: true)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 168, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 21)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !106, line: 368, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 112, elements: !124)
!124 = !{!125}
!125 = !DISubrange(count: 14)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !106, line: 369, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 144, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 18)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !106, line: 372, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 160, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 20)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !106, line: 380, type: !138, isLocal: true, isDefinition: true)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 136, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 17)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !106, line: 389, type: !138, isLocal: true, isDefinition: true)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !106, line: 389, type: !145, isLocal: true, isDefinition: true)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 176, elements: !146)
!146 = !{!147}
!147 = !DISubrange(count: 22)
!148 = !DIGlobalVariableExpression(var: !149, expr: !DIExpression())
!149 = distinct !DIGlobalVariable(scope: null, file: !106, line: 397, type: !128, isLocal: true, isDefinition: true)
!150 = !DIGlobalVariableExpression(var: !151, expr: !DIExpression())
!151 = distinct !DIGlobalVariable(scope: null, file: !106, line: 397, type: !152, isLocal: true, isDefinition: true)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 184, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 23)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(scope: null, file: !106, line: 413, type: !138, isLocal: true, isDefinition: true)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(scope: null, file: !106, line: 414, type: !138, isLocal: true, isDefinition: true)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !106, line: 416, type: !161, isLocal: true, isDefinition: true)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 128, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 16)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !106, line: 424, type: !128, isLocal: true, isDefinition: true)
!166 = !DIGlobalVariableExpression(var: !167, expr: !DIExpression())
!167 = distinct !DIGlobalVariable(scope: null, file: !106, line: 425, type: !128, isLocal: true, isDefinition: true)
!168 = !DIGlobalVariableExpression(var: !169, expr: !DIExpression())
!169 = distinct !DIGlobalVariable(scope: null, file: !106, line: 427, type: !138, isLocal: true, isDefinition: true)
!170 = !DIGlobalVariableExpression(var: !171, expr: !DIExpression())
!171 = distinct !DIGlobalVariable(scope: null, file: !106, line: 432, type: !107, isLocal: true, isDefinition: true)
!172 = !DIGlobalVariableExpression(var: !173, expr: !DIExpression())
!173 = distinct !DIGlobalVariable(scope: null, file: !106, line: 436, type: !123, isLocal: true, isDefinition: true)
!174 = !DIGlobalVariableExpression(var: !175, expr: !DIExpression())
!175 = distinct !DIGlobalVariable(scope: null, file: !106, line: 440, type: !133, isLocal: true, isDefinition: true)
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(scope: null, file: !106, line: 458, type: !178, isLocal: true, isDefinition: true)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 96, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 12)
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(scope: null, file: !106, line: 473, type: !183, isLocal: true, isDefinition: true)
!183 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 104, elements: !184)
!184 = !{!185}
!185 = !DISubrange(count: 13)
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !106, line: 538, type: !178, isLocal: true, isDefinition: true)
!188 = !DIGlobalVariableExpression(var: !189, expr: !DIExpression())
!189 = distinct !DIGlobalVariable(scope: null, file: !106, line: 545, type: !183, isLocal: true, isDefinition: true)
!190 = !DIGlobalVariableExpression(var: !191, expr: !DIExpression())
!191 = distinct !DIGlobalVariable(scope: null, file: !106, line: 567, type: !192, isLocal: true, isDefinition: true)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 48, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 6)
!195 = !DIGlobalVariableExpression(var: !196, expr: !DIExpression())
!196 = distinct !DIGlobalVariable(scope: null, file: !106, line: 570, type: !107, isLocal: true, isDefinition: true)
!197 = !DIGlobalVariableExpression(var: !198, expr: !DIExpression())
!198 = distinct !DIGlobalVariable(scope: null, file: !106, line: 581, type: !178, isLocal: true, isDefinition: true)
!199 = !DIGlobalVariableExpression(var: !200, expr: !DIExpression())
!200 = distinct !DIGlobalVariable(scope: null, file: !106, line: 605, type: !128, isLocal: true, isDefinition: true)
!201 = !DIGlobalVariableExpression(var: !202, expr: !DIExpression())
!202 = distinct !DIGlobalVariable(scope: null, file: !106, line: 623, type: !138, isLocal: true, isDefinition: true)
!203 = !DIGlobalVariableExpression(var: !204, expr: !DIExpression())
!204 = distinct !DIGlobalVariable(scope: null, file: !106, line: 661, type: !113, isLocal: true, isDefinition: true)
!205 = !DIGlobalVariableExpression(var: !206, expr: !DIExpression())
!206 = distinct !DIGlobalVariable(scope: null, file: !106, line: 697, type: !183, isLocal: true, isDefinition: true)
!207 = !DIGlobalVariableExpression(var: !208, expr: !DIExpression())
!208 = distinct !DIGlobalVariable(scope: null, file: !106, line: 754, type: !209, isLocal: true, isDefinition: true)
!209 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 88, elements: !210)
!210 = !{!211}
!211 = !DISubrange(count: 11)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !213, size: 32)
!213 = !DIDerivedType(tag: DW_TAG_typedef, name: "HistSel", file: !28, line: 168, baseType: !214)
!214 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HistSel", file: !28, line: 140, size: 4768, elements: !215)
!215 = !{!216, !217, !218, !220, !221, !236, !237, !241, !242, !243, !244, !245, !246, !247, !248, !249, !251, !252, !253, !254, !255, !256, !257, !258, !259, !260, !262}
!216 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !214, file: !28, line: 141, baseType: !8, size: 32)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !214, file: !28, line: 142, baseType: !8, size: 32, offset: 32)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !214, file: !28, line: 143, baseType: !219, size: 288, offset: 64)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 288, elements: !52)
!220 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !214, file: !28, line: 144, baseType: !219, size: 288, offset: 352)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !214, file: !28, line: 145, baseType: !222, size: 352, offset: 640)
!222 = !DICompositeType(tag: DW_TAG_array_type, baseType: !223, size: 352, elements: !234)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !16, line: 27, baseType: !224)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !16, line: 20, size: 352, elements: !225)
!225 = !{!226, !227, !229, !230, !231, !232}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !224, file: !16, line: 21, baseType: !11, size: 32)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !224, file: !16, line: 22, baseType: !228, size: 32, offset: 32)
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !224, file: !16, line: 23, baseType: !9, size: 32, offset: 64)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !224, file: !16, line: 24, baseType: !9, size: 32, offset: 96)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !224, file: !16, line: 25, baseType: !9, size: 32, offset: 128)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !224, file: !16, line: 26, baseType: !233, size: 192, offset: 160)
!233 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 192, elements: !193)
!234 = !{!235}
!235 = !DISubrange(count: 1)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !214, file: !28, line: 146, baseType: !83, size: 32, offset: 992)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !214, file: !28, line: 147, baseType: !238, size: 2656, offset: 1024)
!238 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 2656, elements: !239)
!239 = !{!240}
!240 = !DISubrange(count: 83)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !214, file: !28, line: 148, baseType: !5, size: 32, offset: 3680)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !214, file: !28, line: 149, baseType: !49, size: 96, offset: 3712)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !214, file: !28, line: 150, baseType: !5, size: 32, offset: 3808)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !214, file: !28, line: 151, baseType: !5, size: 32, offset: 3840)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "guide", scope: !214, file: !28, line: 152, baseType: !5, size: 32, offset: 3872)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !214, file: !28, line: 153, baseType: !5, size: 32, offset: 3904)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "focus", scope: !214, file: !28, line: 154, baseType: !5, size: 32, offset: 3936)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !214, file: !28, line: 155, baseType: !5, size: 32, offset: 3968)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !214, file: !28, line: 156, baseType: !250, size: 288, offset: 4000)
!250 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 288, elements: !52)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "itemCount", scope: !214, file: !28, line: 157, baseType: !5, size: 32, offset: 4288)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !214, file: !28, line: 158, baseType: !5, size: 32, offset: 4320)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "extra", scope: !214, file: !28, line: 159, baseType: !5, size: 32, offset: 4352)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !214, file: !28, line: 160, baseType: !5, size: 32, offset: 4384)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "percent", scope: !214, file: !28, line: 161, baseType: !5, size: 32, offset: 4416)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "guest", scope: !214, file: !28, line: 162, baseType: !5, size: 32, offset: 4448)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "talker", scope: !214, file: !28, line: 163, baseType: !5, size: 32, offset: 4480)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !214, file: !28, line: 164, baseType: !32, size: 64, offset: 4512)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !214, file: !28, line: 165, baseType: !32, size: 64, offset: 4576)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !214, file: !28, line: 166, baseType: !261, size: 96, offset: 4640)
!261 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 96, elements: !50)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "seTimer", scope: !214, file: !28, line: 167, baseType: !5, size: 32, offset: 4736)
!263 = !{i32 7, !"Dwarf Version", i32 4}
!264 = !{i32 2, !"Debug Info Version", i32 3}
!265 = !{i32 1, !"wchar_size", i32 2}
!266 = !{i32 8, !"PIC Level", i32 2}
!267 = !{i32 7, !"uwtable", i32 2}
!268 = !{i32 1, !"MaxTLSAlign", i32 65536}
!269 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!270 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!271 = distinct !DISubprogram(name: "HistSel_PlayVoice", scope: !106, file: !106, line: 17, type: !272, scopeLine: 17, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!272 = !DISubroutineType(types: !273)
!273 = !{null}
!274 = !DILocation(line: 18, column: 13, scope: !271)
!275 = !DILocation(line: 18, column: 23, scope: !271)
!276 = !DILocation(line: 18, column: 23, scope: !271, atomGroup: 1, atomRank: 2)
!277 = !DILocation(line: 18, column: 5, scope: !271, atomGroup: 1, atomRank: 1)
!278 = !DILocation(line: 0, scope: !279)
!279 = distinct !DILexicalBlock(scope: !271, file: !106, line: 18, column: 30)
!280 = !DILocation(line: 47, column: 1, scope: !271, atomGroup: 11, atomRank: 1)
!281 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !16, file: !16, line: 127, type: !282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!282 = !DISubroutineType(types: !283)
!283 = !{null, !284, !5, !5}
!284 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!285 = distinct !DISubprogram(name: "HistSel_Idle", scope: !106, file: !106, line: 50, type: !272, scopeLine: 50, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!286 = !DILocation(line: 51, column: 5, scope: !285)
!287 = !DILocation(line: 51, column: 15, scope: !285)
!288 = !DILocation(line: 51, column: 19, scope: !285)
!289 = !DILocation(line: 51, column: 19, scope: !285, atomGroup: 1, atomRank: 2)
!290 = !DILocation(line: 51, column: 19, scope: !285, atomGroup: 1, atomRank: 1)
!291 = !DILocation(line: 52, column: 9, scope: !292)
!292 = distinct !DILexicalBlock(scope: !285, file: !106, line: 52, column: 9)
!293 = !DILocation(line: 52, column: 19, scope: !292)
!294 = !DILocation(line: 52, column: 24, scope: !292, atomGroup: 2, atomRank: 2)
!295 = !DILocation(line: 52, column: 24, scope: !292, atomGroup: 2, atomRank: 1)
!296 = !DILocation(line: 53, column: 19, scope: !297)
!297 = distinct !DILexicalBlock(scope: !292, file: !106, line: 52, column: 33)
!298 = !DILocation(line: 53, column: 25, scope: !297, atomGroup: 3, atomRank: 1)
!299 = !DILocation(line: 54, column: 9, scope: !297)
!300 = !DILocation(line: 54, column: 19, scope: !297)
!301 = !DILocation(line: 54, column: 26, scope: !297, atomGroup: 4, atomRank: 1)
!302 = !DILocation(line: 55, column: 31, scope: !297)
!303 = !DILocation(line: 55, column: 45, scope: !297, atomGroup: 5, atomRank: 2)
!304 = !DILocation(line: 55, column: 9, scope: !297)
!305 = !DILocation(line: 55, column: 19, scope: !297)
!306 = !DILocation(line: 55, column: 29, scope: !297, atomGroup: 5, atomRank: 1)
!307 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !308)
!308 = distinct !DILocation(line: 56, column: 9, scope: !297)
!309 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !308)
!310 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !308, atomGroup: 1, atomRank: 2)
!311 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !308, atomGroup: 1, atomRank: 1)
!312 = !DILocation(line: 0, scope: !279, inlinedAt: !308)
!313 = !DILocation(line: 57, column: 9, scope: !297)
!314 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !308, atomGroup: 11, atomRank: 1)
!315 = !DILocation(line: 57, column: 19, scope: !297)
!316 = !DILocation(line: 57, column: 24, scope: !297, atomGroup: 6, atomRank: 1)
!317 = !DILocation(line: 58, column: 5, scope: !297)
!318 = !DILocation(line: 59, column: 1, scope: !285, atomGroup: 7, atomRank: 1)
!319 = !DISubprogram(name: "Rand_Range", scope: !16, file: !16, line: 98, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubroutineType(types: !321)
!321 = !{!9, !9}
!322 = distinct !DISubprogram(name: "HistSel_SayItem", scope: !106, file: !106, line: 62, type: !272, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!323 = !DILocation(line: 63, column: 13, scope: !322)
!324 = !DILocation(line: 63, column: 23, scope: !322)
!325 = !DILocation(line: 63, column: 29, scope: !322)
!326 = !DILocation(line: 63, column: 13, scope: !322, atomGroup: 1, atomRank: 2)
!327 = !DILocation(line: 63, column: 5, scope: !322, atomGroup: 1, atomRank: 1)
!328 = !DILocation(line: 65, column: 31, scope: !329)
!329 = distinct !DILexicalBlock(scope: !322, file: !106, line: 63, column: 51)
!330 = !DILocation(line: 65, column: 45, scope: !329, atomGroup: 2, atomRank: 2)
!331 = !DILocation(line: 65, column: 9, scope: !329)
!332 = !DILocation(line: 65, column: 19, scope: !329)
!333 = !DILocation(line: 65, column: 29, scope: !329, atomGroup: 2, atomRank: 1)
!334 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !335)
!335 = distinct !DILocation(line: 66, column: 9, scope: !329)
!336 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !335)
!337 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !335, atomGroup: 1, atomRank: 2)
!338 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !335, atomGroup: 1, atomRank: 1)
!339 = !DILocation(line: 0, scope: !279, inlinedAt: !335)
!340 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !335, atomGroup: 11, atomRank: 1)
!341 = !DILocation(line: 69, column: 31, scope: !329)
!342 = !DILocation(line: 69, column: 45, scope: !329, atomGroup: 4, atomRank: 2)
!343 = !DILocation(line: 69, column: 9, scope: !329)
!344 = !DILocation(line: 69, column: 19, scope: !329)
!345 = !DILocation(line: 69, column: 29, scope: !329, atomGroup: 4, atomRank: 1)
!346 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !347)
!347 = distinct !DILocation(line: 70, column: 9, scope: !329)
!348 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !347)
!349 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !347, atomGroup: 1, atomRank: 2)
!350 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !347, atomGroup: 1, atomRank: 1)
!351 = !DILocation(line: 0, scope: !279, inlinedAt: !347)
!352 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !347, atomGroup: 11, atomRank: 1)
!353 = !DILocation(line: 73, column: 31, scope: !329)
!354 = !DILocation(line: 73, column: 45, scope: !329, atomGroup: 6, atomRank: 2)
!355 = !DILocation(line: 73, column: 9, scope: !329)
!356 = !DILocation(line: 73, column: 19, scope: !329)
!357 = !DILocation(line: 73, column: 29, scope: !329, atomGroup: 6, atomRank: 1)
!358 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !359)
!359 = distinct !DILocation(line: 74, column: 9, scope: !329)
!360 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !359)
!361 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !359, atomGroup: 1, atomRank: 2)
!362 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !359, atomGroup: 1, atomRank: 1)
!363 = !DILocation(line: 0, scope: !279, inlinedAt: !359)
!364 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !359, atomGroup: 11, atomRank: 1)
!365 = !DILocation(line: 77, column: 31, scope: !329)
!366 = !DILocation(line: 77, column: 45, scope: !329, atomGroup: 8, atomRank: 2)
!367 = !DILocation(line: 77, column: 9, scope: !329)
!368 = !DILocation(line: 77, column: 19, scope: !329)
!369 = !DILocation(line: 77, column: 29, scope: !329, atomGroup: 8, atomRank: 1)
!370 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !371)
!371 = distinct !DILocation(line: 78, column: 9, scope: !329)
!372 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !371)
!373 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !371, atomGroup: 1, atomRank: 2)
!374 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !371, atomGroup: 1, atomRank: 1)
!375 = !DILocation(line: 0, scope: !279, inlinedAt: !371)
!376 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !371, atomGroup: 11, atomRank: 1)
!377 = !DILocation(line: 81, column: 31, scope: !329)
!378 = !DILocation(line: 81, column: 45, scope: !329, atomGroup: 10, atomRank: 2)
!379 = !DILocation(line: 81, column: 9, scope: !329)
!380 = !DILocation(line: 81, column: 19, scope: !329)
!381 = !DILocation(line: 81, column: 29, scope: !329, atomGroup: 10, atomRank: 1)
!382 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !383)
!383 = distinct !DILocation(line: 82, column: 9, scope: !329)
!384 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !383)
!385 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !383, atomGroup: 1, atomRank: 2)
!386 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !383, atomGroup: 1, atomRank: 1)
!387 = !DILocation(line: 0, scope: !279, inlinedAt: !383)
!388 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !383, atomGroup: 11, atomRank: 1)
!389 = !DILocation(line: 85, column: 31, scope: !329)
!390 = !DILocation(line: 85, column: 45, scope: !329, atomGroup: 12, atomRank: 2)
!391 = !DILocation(line: 85, column: 9, scope: !329)
!392 = !DILocation(line: 85, column: 19, scope: !329)
!393 = !DILocation(line: 85, column: 29, scope: !329, atomGroup: 12, atomRank: 1)
!394 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !395)
!395 = distinct !DILocation(line: 86, column: 9, scope: !329)
!396 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !395)
!397 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !395, atomGroup: 1, atomRank: 2)
!398 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !395, atomGroup: 1, atomRank: 1)
!399 = !DILocation(line: 0, scope: !279, inlinedAt: !395)
!400 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !395, atomGroup: 11, atomRank: 1)
!401 = !DILocation(line: 89, column: 31, scope: !329)
!402 = !DILocation(line: 89, column: 45, scope: !329, atomGroup: 14, atomRank: 2)
!403 = !DILocation(line: 89, column: 9, scope: !329)
!404 = !DILocation(line: 89, column: 19, scope: !329)
!405 = !DILocation(line: 89, column: 29, scope: !329, atomGroup: 14, atomRank: 1)
!406 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !407)
!407 = distinct !DILocation(line: 90, column: 9, scope: !329)
!408 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !407)
!409 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !407, atomGroup: 1, atomRank: 2)
!410 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !407, atomGroup: 1, atomRank: 1)
!411 = !DILocation(line: 0, scope: !279, inlinedAt: !407)
!412 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !407, atomGroup: 11, atomRank: 1)
!413 = !DILocation(line: 93, column: 31, scope: !329)
!414 = !DILocation(line: 93, column: 45, scope: !329, atomGroup: 16, atomRank: 2)
!415 = !DILocation(line: 93, column: 9, scope: !329)
!416 = !DILocation(line: 93, column: 19, scope: !329)
!417 = !DILocation(line: 93, column: 29, scope: !329, atomGroup: 16, atomRank: 1)
!418 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !419)
!419 = distinct !DILocation(line: 94, column: 9, scope: !329)
!420 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !419)
!421 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !419, atomGroup: 1, atomRank: 2)
!422 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !419, atomGroup: 1, atomRank: 1)
!423 = !DILocation(line: 0, scope: !279, inlinedAt: !419)
!424 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !419, atomGroup: 11, atomRank: 1)
!425 = !DILocation(line: 97, column: 19, scope: !329)
!426 = !DILocation(line: 97, column: 29, scope: !329, atomGroup: 18, atomRank: 1)
!427 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !428)
!428 = distinct !DILocation(line: 98, column: 9, scope: !329)
!429 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !428)
!430 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !428, atomGroup: 1, atomRank: 2)
!431 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !428, atomGroup: 1, atomRank: 1)
!432 = !DILocation(line: 0, scope: !279, inlinedAt: !428)
!433 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !428, atomGroup: 11, atomRank: 1)
!434 = !DILocation(line: 101, column: 19, scope: !329)
!435 = !DILocation(line: 101, column: 29, scope: !329, atomGroup: 20, atomRank: 1)
!436 = !DILocation(line: 102, column: 9, scope: !329)
!437 = !DILocation(line: 103, column: 9, scope: !329, atomGroup: 21, atomRank: 1)
!438 = !DILocation(line: 105, column: 1, scope: !322, atomGroup: 22, atomRank: 1)
!439 = !DISubprogram(name: "Voice_StopWithLip", scope: !106, file: !106, line: 14, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!440 = distinct !DISubprogram(name: "HistSel_RollEvent", scope: !106, file: !106, line: 109, type: !272, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !441, keyInstructions: true)
!441 = !{!442, !443, !447, !448}
!442 = !DILocalVariable(name: "i", scope: !440, file: !106, line: 110, type: !5)
!443 = !DILocalVariable(name: "slot", scope: !444, file: !106, line: 113, type: !446)
!444 = distinct !DILexicalBlock(scope: !445, file: !106, line: 112, column: 29)
!445 = distinct !DILexicalBlock(scope: !440, file: !106, line: 112, column: 5)
!446 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!447 = !DILocalVariable(name: "flags", scope: !444, file: !106, line: 114, type: !5)
!448 = !DILocalVariable(name: "done", scope: !444, file: !106, line: 115, type: !5)
!449 = !DILocation(line: 0, scope: !440)
!450 = !DILocation(line: 113, column: 43, scope: !444)
!451 = !DILocation(line: 113, column: 54, scope: !444)
!452 = !DILocation(line: 0, scope: !444)
!453 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 5, atomRank: 2)
!454 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 8, atomRank: 1)
!455 = distinct !DILexicalBlock(scope: !444, file: !106, line: 118, column: 13)
!456 = !DILocation(line: 118, column: 36, scope: !455)
!457 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 10, atomRank: 2)
!458 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 10, atomRank: 1)
!459 = !DILocation(line: 119, column: 13, scope: !460)
!460 = distinct !DILexicalBlock(scope: !455, file: !106, line: 118, column: 57)
!461 = !DILocation(line: 119, column: 23, scope: !460)
!462 = !DILocation(line: 119, column: 29, scope: !460, atomGroup: 11, atomRank: 1)
!463 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 186, atomRank: 2)
!464 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 187, atomRank: 2)
!465 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 188, atomRank: 1)
!466 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 189, atomRank: 2)
!467 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 189, atomRank: 1)
!468 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 193, atomRank: 2)
!469 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 194, atomRank: 2)
!470 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 195, atomRank: 1)
!471 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 196, atomRank: 2)
!472 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 196, atomRank: 1)
!473 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 200, atomRank: 2)
!474 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 201, atomRank: 2)
!475 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 202, atomRank: 1)
!476 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 203, atomRank: 2)
!477 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 203, atomRank: 1)
!478 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 207, atomRank: 2)
!479 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 208, atomRank: 2)
!480 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 209, atomRank: 1)
!481 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 210, atomRank: 2)
!482 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 210, atomRank: 1)
!483 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 214, atomRank: 2)
!484 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 215, atomRank: 2)
!485 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 216, atomRank: 1)
!486 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 217, atomRank: 2)
!487 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 217, atomRank: 1)
!488 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 221, atomRank: 2)
!489 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 222, atomRank: 2)
!490 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 223, atomRank: 1)
!491 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 224, atomRank: 2)
!492 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 224, atomRank: 1)
!493 = !DILocation(line: 113, column: 43, scope: !444, atomGroup: 228, atomRank: 2)
!494 = !DILocation(line: 114, column: 27, scope: !444, atomGroup: 229, atomRank: 2)
!495 = !DILocation(line: 118, column: 19, scope: !455, atomGroup: 230, atomRank: 1)
!496 = !DILocation(line: 118, column: 52, scope: !455, atomGroup: 231, atomRank: 2)
!497 = !DILocation(line: 118, column: 28, scope: !455, atomGroup: 231, atomRank: 1)
!498 = !DILocation(line: 123, column: 1, scope: !440, atomGroup: 15, atomRank: 1)
!499 = distinct !DISubprogram(name: "HistSel_Init", scope: !106, file: !106, line: 138, type: !500, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !502, keyInstructions: true)
!500 = !DISubroutineType(types: !501)
!501 = !{null, !5}
!502 = !{!503, !504, !505, !506, !507, !508, !513}
!503 = !DILocalVariable(name: "section", arg: 1, scope: !499, file: !106, line: 138, type: !5)
!504 = !DILocalVariable(name: "res", scope: !499, file: !106, line: 139, type: !14)
!505 = !DILocalVariable(name: "i", scope: !499, file: !106, line: 140, type: !5)
!506 = !DILocalVariable(name: "j", scope: !499, file: !106, line: 141, type: !5)
!507 = !DILocalVariable(name: "cleared", scope: !499, file: !106, line: 142, type: !5)
!508 = !DILocalVariable(name: "count", scope: !509, file: !106, line: 250, type: !510)
!509 = distinct !DILexicalBlock(scope: !499, file: !106, line: 249, column: 5)
!510 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 256, elements: !511)
!511 = !{!512}
!512 = !DISubrange(count: 8)
!513 = !DILocalVariable(name: "slot", scope: !514, file: !106, line: 265, type: !446)
!514 = distinct !DILexicalBlock(scope: !515, file: !106, line: 264, column: 33)
!515 = distinct !DILexicalBlock(scope: !509, file: !106, line: 264, column: 9)
!516 = distinct !DIAssignID()
!517 = !DILocation(line: 0, scope: !499)
!518 = !DILocation(line: 139, column: 5, scope: !499)
!519 = !DILocation(line: 139, column: 30, scope: !499, atomGroup: 1, atomRank: 1)
!520 = distinct !DIAssignID()
!521 = !DILocation(line: 144, column: 16, scope: !499, atomGroup: 2, atomRank: 3)
!522 = !DILocation(line: 144, column: 16, scope: !499, atomGroup: 2, atomRank: 2)
!523 = !DILocation(line: 144, column: 14, scope: !499, atomGroup: 2, atomRank: 1)
!524 = !DILocation(line: 145, column: 5, scope: !499)
!525 = !DILocation(line: 146, column: 69, scope: !499)
!526 = !DILocation(line: 146, column: 84, scope: !499)
!527 = !DILocation(line: 146, column: 136, scope: !499)
!528 = !DILocation(line: 146, column: 80, scope: !499, atomGroup: 3, atomRank: 2)
!529 = !DILocation(line: 146, column: 5, scope: !499)
!530 = !DILocation(line: 146, column: 20, scope: !499, atomGroup: 3, atomRank: 1)
!531 = !DILocation(line: 147, column: 35, scope: !499)
!532 = !DILocation(line: 147, column: 45, scope: !499)
!533 = !DILocation(line: 147, column: 21, scope: !499, atomGroup: 4, atomRank: 3)
!534 = !DILocation(line: 147, column: 21, scope: !499, atomGroup: 4, atomRank: 2)
!535 = !DILocation(line: 147, column: 5, scope: !499)
!536 = !DILocation(line: 147, column: 15, scope: !499)
!537 = !DILocation(line: 147, column: 19, scope: !499, atomGroup: 4, atomRank: 1)
!538 = !DILocation(line: 148, column: 5, scope: !499)
!539 = !DILocation(line: 149, column: 62, scope: !499)
!540 = !DILocation(line: 149, column: 72, scope: !499)
!541 = !DILocation(line: 149, column: 81, scope: !499)
!542 = !DILocation(line: 149, column: 131, scope: !499)
!543 = !DILocation(line: 149, column: 77, scope: !499, atomGroup: 5, atomRank: 2)
!544 = !DILocation(line: 149, column: 9, scope: !499, atomGroup: 5, atomRank: 1)
!545 = distinct !DIAssignID()
!546 = !DILocation(line: 149, column: 165, scope: !499)
!547 = !DILocation(line: 149, column: 139, scope: !499)
!548 = !DILocation(line: 150, column: 20, scope: !499, atomGroup: 6, atomRank: 2)
!549 = !DILocation(line: 150, column: 5, scope: !499)
!550 = !DILocation(line: 150, column: 15, scope: !499)
!551 = !DILocation(line: 150, column: 18, scope: !499, atomGroup: 6, atomRank: 1)
!552 = !DILocation(line: 151, column: 62, scope: !499)
!553 = !DILocation(line: 151, column: 72, scope: !499)
!554 = !DILocation(line: 151, column: 81, scope: !499)
!555 = !DILocation(line: 151, column: 131, scope: !499)
!556 = !DILocation(line: 151, column: 77, scope: !499, atomGroup: 7, atomRank: 2)
!557 = !DILocation(line: 151, column: 9, scope: !499, atomGroup: 7, atomRank: 1)
!558 = distinct !DIAssignID()
!559 = !DILocation(line: 151, column: 165, scope: !499)
!560 = !DILocation(line: 151, column: 139, scope: !499)
!561 = !DILocation(line: 152, column: 27, scope: !499)
!562 = !DILocation(line: 152, column: 33, scope: !499)
!563 = !DILocation(line: 152, column: 5, scope: !499)
!564 = !DILocation(line: 152, column: 23, scope: !499, atomGroup: 8, atomRank: 1)
!565 = !DILocation(line: 153, column: 27, scope: !499)
!566 = !DILocation(line: 153, column: 33, scope: !499)
!567 = !DILocation(line: 153, column: 37, scope: !499, atomGroup: 9, atomRank: 2)
!568 = !DILocation(line: 153, column: 5, scope: !499)
!569 = !DILocation(line: 153, column: 23, scope: !499, atomGroup: 9, atomRank: 1)
!570 = !DILocation(line: 154, column: 27, scope: !499)
!571 = !DILocation(line: 154, column: 33, scope: !499)
!572 = !DILocation(line: 154, column: 37, scope: !499, atomGroup: 10, atomRank: 2)
!573 = !DILocation(line: 154, column: 5, scope: !499)
!574 = !DILocation(line: 154, column: 23, scope: !499, atomGroup: 10, atomRank: 1)
!575 = !DILocation(line: 155, column: 26, scope: !499)
!576 = !DILocation(line: 155, column: 32, scope: !499)
!577 = !DILocation(line: 155, column: 36, scope: !499, atomGroup: 11, atomRank: 2)
!578 = !DILocation(line: 155, column: 5, scope: !499)
!579 = !DILocation(line: 155, column: 15, scope: !499)
!580 = !DILocation(line: 155, column: 22, scope: !499, atomGroup: 11, atomRank: 1)
!581 = !DILocation(line: 156, column: 62, scope: !499)
!582 = !DILocation(line: 156, column: 72, scope: !499)
!583 = !DILocation(line: 156, column: 81, scope: !499)
!584 = !DILocation(line: 156, column: 131, scope: !499)
!585 = !DILocation(line: 156, column: 77, scope: !499, atomGroup: 12, atomRank: 2)
!586 = !DILocation(line: 156, column: 9, scope: !499, atomGroup: 12, atomRank: 1)
!587 = distinct !DIAssignID()
!588 = !DILocation(line: 156, column: 165, scope: !499)
!589 = !DILocation(line: 156, column: 139, scope: !499)
!590 = !DILocation(line: 157, column: 26, scope: !499)
!591 = !DILocation(line: 157, column: 32, scope: !499)
!592 = !DILocation(line: 157, column: 5, scope: !499)
!593 = !DILocation(line: 157, column: 22, scope: !499, atomGroup: 13, atomRank: 1)
!594 = !DILocation(line: 158, column: 26, scope: !499)
!595 = !DILocation(line: 158, column: 32, scope: !499)
!596 = !DILocation(line: 158, column: 36, scope: !499, atomGroup: 14, atomRank: 2)
!597 = !DILocation(line: 158, column: 5, scope: !499)
!598 = !DILocation(line: 158, column: 22, scope: !499, atomGroup: 14, atomRank: 1)
!599 = !DILocation(line: 159, column: 26, scope: !499)
!600 = !DILocation(line: 159, column: 32, scope: !499)
!601 = !DILocation(line: 159, column: 36, scope: !499, atomGroup: 15, atomRank: 2)
!602 = !DILocation(line: 159, column: 5, scope: !499)
!603 = !DILocation(line: 159, column: 22, scope: !499, atomGroup: 15, atomRank: 1)
!604 = !DILocation(line: 160, column: 26, scope: !499)
!605 = !DILocation(line: 160, column: 32, scope: !499)
!606 = !DILocation(line: 160, column: 36, scope: !499, atomGroup: 16, atomRank: 2)
!607 = !DILocation(line: 160, column: 5, scope: !499)
!608 = !DILocation(line: 160, column: 22, scope: !499, atomGroup: 16, atomRank: 1)
!609 = !DILocation(line: 161, column: 62, scope: !499)
!610 = !DILocation(line: 161, column: 72, scope: !499)
!611 = !DILocation(line: 161, column: 81, scope: !499)
!612 = !DILocation(line: 161, column: 131, scope: !499)
!613 = !DILocation(line: 161, column: 77, scope: !499, atomGroup: 17, atomRank: 2)
!614 = !DILocation(line: 161, column: 9, scope: !499, atomGroup: 17, atomRank: 1)
!615 = distinct !DIAssignID()
!616 = !DILocation(line: 161, column: 165, scope: !499)
!617 = !DILocation(line: 161, column: 139, scope: !499)
!618 = !DILocation(line: 162, column: 27, scope: !499)
!619 = !DILocation(line: 162, column: 33, scope: !499)
!620 = !DILocation(line: 162, column: 5, scope: !499)
!621 = !DILocation(line: 162, column: 23, scope: !499, atomGroup: 18, atomRank: 1)
!622 = !DILocation(line: 163, column: 27, scope: !499)
!623 = !DILocation(line: 163, column: 33, scope: !499)
!624 = !DILocation(line: 163, column: 37, scope: !499, atomGroup: 19, atomRank: 2)
!625 = !DILocation(line: 163, column: 5, scope: !499)
!626 = !DILocation(line: 163, column: 23, scope: !499, atomGroup: 19, atomRank: 1)
!627 = !DILocation(line: 164, column: 27, scope: !499)
!628 = !DILocation(line: 164, column: 33, scope: !499)
!629 = !DILocation(line: 164, column: 37, scope: !499, atomGroup: 20, atomRank: 2)
!630 = !DILocation(line: 164, column: 5, scope: !499)
!631 = !DILocation(line: 164, column: 23, scope: !499, atomGroup: 20, atomRank: 1)
!632 = !DILocation(line: 165, column: 27, scope: !499)
!633 = !DILocation(line: 165, column: 33, scope: !499)
!634 = !DILocation(line: 165, column: 37, scope: !499, atomGroup: 21, atomRank: 2)
!635 = !DILocation(line: 165, column: 5, scope: !499)
!636 = !DILocation(line: 165, column: 23, scope: !499, atomGroup: 21, atomRank: 1)
!637 = !DILocation(line: 166, column: 27, scope: !499)
!638 = !DILocation(line: 166, column: 33, scope: !499)
!639 = !DILocation(line: 166, column: 37, scope: !499, atomGroup: 22, atomRank: 2)
!640 = !DILocation(line: 166, column: 5, scope: !499)
!641 = !DILocation(line: 166, column: 23, scope: !499, atomGroup: 22, atomRank: 1)
!642 = !DILocation(line: 167, column: 27, scope: !499)
!643 = !DILocation(line: 167, column: 33, scope: !499)
!644 = !DILocation(line: 167, column: 37, scope: !499, atomGroup: 23, atomRank: 2)
!645 = !DILocation(line: 167, column: 5, scope: !499)
!646 = !DILocation(line: 167, column: 23, scope: !499, atomGroup: 23, atomRank: 1)
!647 = !DILocation(line: 168, column: 62, scope: !499)
!648 = !DILocation(line: 168, column: 72, scope: !499)
!649 = !DILocation(line: 168, column: 81, scope: !499)
!650 = !DILocation(line: 168, column: 131, scope: !499)
!651 = !DILocation(line: 168, column: 77, scope: !499, atomGroup: 24, atomRank: 2)
!652 = !DILocation(line: 168, column: 9, scope: !499, atomGroup: 24, atomRank: 1)
!653 = distinct !DIAssignID()
!654 = !DILocation(line: 168, column: 165, scope: !499)
!655 = !DILocation(line: 168, column: 139, scope: !499)
!656 = !DILocation(line: 169, column: 27, scope: !499)
!657 = !DILocation(line: 169, column: 33, scope: !499)
!658 = !DILocation(line: 169, column: 5, scope: !499)
!659 = !DILocation(line: 169, column: 23, scope: !499, atomGroup: 25, atomRank: 1)
!660 = !DILocation(line: 170, column: 27, scope: !499)
!661 = !DILocation(line: 170, column: 33, scope: !499)
!662 = !DILocation(line: 170, column: 37, scope: !499, atomGroup: 26, atomRank: 2)
!663 = !DILocation(line: 170, column: 5, scope: !499)
!664 = !DILocation(line: 170, column: 23, scope: !499, atomGroup: 26, atomRank: 1)
!665 = !DILocation(line: 171, column: 26, scope: !499)
!666 = !DILocation(line: 171, column: 32, scope: !499)
!667 = !DILocation(line: 171, column: 36, scope: !499, atomGroup: 27, atomRank: 2)
!668 = !DILocation(line: 171, column: 5, scope: !499)
!669 = !DILocation(line: 171, column: 22, scope: !499, atomGroup: 27, atomRank: 1)
!670 = !DILocation(line: 172, column: 27, scope: !499)
!671 = !DILocation(line: 172, column: 33, scope: !499)
!672 = !DILocation(line: 172, column: 37, scope: !499, atomGroup: 28, atomRank: 2)
!673 = !DILocation(line: 172, column: 5, scope: !499)
!674 = !DILocation(line: 172, column: 23, scope: !499, atomGroup: 28, atomRank: 1)
!675 = !DILocation(line: 173, column: 27, scope: !499)
!676 = !DILocation(line: 173, column: 33, scope: !499)
!677 = !DILocation(line: 173, column: 37, scope: !499, atomGroup: 29, atomRank: 2)
!678 = !DILocation(line: 173, column: 5, scope: !499)
!679 = !DILocation(line: 173, column: 23, scope: !499, atomGroup: 29, atomRank: 1)
!680 = !DILocation(line: 174, column: 27, scope: !499)
!681 = !DILocation(line: 174, column: 33, scope: !499)
!682 = !DILocation(line: 174, column: 37, scope: !499, atomGroup: 30, atomRank: 2)
!683 = !DILocation(line: 174, column: 5, scope: !499)
!684 = !DILocation(line: 174, column: 23, scope: !499, atomGroup: 30, atomRank: 1)
!685 = !DILocation(line: 175, column: 27, scope: !499)
!686 = !DILocation(line: 175, column: 33, scope: !499)
!687 = !DILocation(line: 175, column: 37, scope: !499, atomGroup: 31, atomRank: 2)
!688 = !DILocation(line: 175, column: 5, scope: !499)
!689 = !DILocation(line: 175, column: 23, scope: !499, atomGroup: 31, atomRank: 1)
!690 = !DILocation(line: 177, column: 34, scope: !691)
!691 = distinct !DILexicalBlock(scope: !692, file: !106, line: 176, column: 30)
!692 = distinct !DILexicalBlock(scope: !499, file: !106, line: 176, column: 5)
!693 = !DILocation(line: 177, column: 40, scope: !691)
!694 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 35, atomRank: 2)
!695 = !DILocation(line: 177, column: 9, scope: !691)
!696 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 35, atomRank: 1)
!697 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 253, atomRank: 2)
!698 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 253, atomRank: 1)
!699 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 257, atomRank: 2)
!700 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 257, atomRank: 1)
!701 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 261, atomRank: 2)
!702 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 261, atomRank: 1)
!703 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 265, atomRank: 2)
!704 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 265, atomRank: 1)
!705 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 269, atomRank: 2)
!706 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 269, atomRank: 1)
!707 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 273, atomRank: 2)
!708 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 273, atomRank: 1)
!709 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 277, atomRank: 2)
!710 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 277, atomRank: 1)
!711 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 281, atomRank: 2)
!712 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 281, atomRank: 1)
!713 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 285, atomRank: 2)
!714 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 285, atomRank: 1)
!715 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 289, atomRank: 2)
!716 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 289, atomRank: 1)
!717 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 293, atomRank: 2)
!718 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 293, atomRank: 1)
!719 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 297, atomRank: 2)
!720 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 297, atomRank: 1)
!721 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 301, atomRank: 2)
!722 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 301, atomRank: 1)
!723 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 305, atomRank: 2)
!724 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 305, atomRank: 1)
!725 = !DILocation(line: 177, column: 58, scope: !691, atomGroup: 309, atomRank: 2)
!726 = !DILocation(line: 177, column: 30, scope: !691, atomGroup: 309, atomRank: 1)
!727 = !DILocation(line: 179, column: 62, scope: !499)
!728 = !DILocation(line: 179, column: 72, scope: !499)
!729 = !DILocation(line: 179, column: 81, scope: !499)
!730 = !DILocation(line: 179, column: 131, scope: !499)
!731 = !DILocation(line: 179, column: 77, scope: !499, atomGroup: 38, atomRank: 2)
!732 = !DILocation(line: 179, column: 9, scope: !499, atomGroup: 38, atomRank: 1)
!733 = distinct !DIAssignID()
!734 = !DILocation(line: 179, column: 165, scope: !499)
!735 = !DILocation(line: 179, column: 139, scope: !499)
!736 = !DILocation(line: 180, column: 27, scope: !499)
!737 = !DILocation(line: 180, column: 33, scope: !499)
!738 = !DILocation(line: 180, column: 5, scope: !499)
!739 = !DILocation(line: 180, column: 23, scope: !499, atomGroup: 39, atomRank: 1)
!740 = !DILocation(line: 180, column: 74, scope: !499)
!741 = !DILocation(line: 180, column: 80, scope: !499)
!742 = !DILocation(line: 180, column: 84, scope: !499, atomGroup: 40, atomRank: 2)
!743 = !DILocation(line: 180, column: 52, scope: !499)
!744 = !DILocation(line: 180, column: 70, scope: !499, atomGroup: 40, atomRank: 1)
!745 = !DILocation(line: 180, column: 121, scope: !499)
!746 = !DILocation(line: 180, column: 127, scope: !499)
!747 = !DILocation(line: 180, column: 131, scope: !499, atomGroup: 41, atomRank: 2)
!748 = !DILocation(line: 180, column: 99, scope: !499)
!749 = !DILocation(line: 180, column: 117, scope: !499, atomGroup: 41, atomRank: 1)
!750 = !DILocation(line: 181, column: 62, scope: !499)
!751 = !DILocation(line: 181, column: 72, scope: !499)
!752 = !DILocation(line: 181, column: 81, scope: !499)
!753 = !DILocation(line: 181, column: 131, scope: !499)
!754 = !DILocation(line: 181, column: 77, scope: !499, atomGroup: 42, atomRank: 2)
!755 = !DILocation(line: 181, column: 9, scope: !499, atomGroup: 42, atomRank: 1)
!756 = distinct !DIAssignID()
!757 = !DILocation(line: 181, column: 165, scope: !499)
!758 = !DILocation(line: 181, column: 139, scope: !499)
!759 = !DILocation(line: 182, column: 27, scope: !499)
!760 = !DILocation(line: 182, column: 33, scope: !499)
!761 = !DILocation(line: 182, column: 5, scope: !499)
!762 = !DILocation(line: 182, column: 23, scope: !499, atomGroup: 43, atomRank: 1)
!763 = !DILocation(line: 183, column: 62, scope: !499)
!764 = !DILocation(line: 183, column: 72, scope: !499)
!765 = !DILocation(line: 183, column: 81, scope: !499)
!766 = !DILocation(line: 183, column: 131, scope: !499)
!767 = !DILocation(line: 183, column: 77, scope: !499, atomGroup: 44, atomRank: 2)
!768 = !DILocation(line: 183, column: 9, scope: !499, atomGroup: 44, atomRank: 1)
!769 = distinct !DIAssignID()
!770 = !DILocation(line: 183, column: 165, scope: !499)
!771 = !DILocation(line: 183, column: 139, scope: !499)
!772 = !DILocation(line: 184, column: 27, scope: !499)
!773 = !DILocation(line: 184, column: 33, scope: !499)
!774 = !DILocation(line: 184, column: 5, scope: !499)
!775 = !DILocation(line: 184, column: 23, scope: !499, atomGroup: 45, atomRank: 1)
!776 = !DILocation(line: 185, column: 27, scope: !499)
!777 = !DILocation(line: 185, column: 33, scope: !499)
!778 = !DILocation(line: 185, column: 37, scope: !499, atomGroup: 46, atomRank: 2)
!779 = !DILocation(line: 185, column: 5, scope: !499)
!780 = !DILocation(line: 185, column: 23, scope: !499, atomGroup: 46, atomRank: 1)
!781 = !DILocation(line: 186, column: 27, scope: !499)
!782 = !DILocation(line: 186, column: 33, scope: !499)
!783 = !DILocation(line: 186, column: 37, scope: !499, atomGroup: 47, atomRank: 2)
!784 = !DILocation(line: 186, column: 5, scope: !499)
!785 = !DILocation(line: 186, column: 23, scope: !499, atomGroup: 47, atomRank: 1)
!786 = !DILocation(line: 187, column: 27, scope: !499)
!787 = !DILocation(line: 187, column: 33, scope: !499)
!788 = !DILocation(line: 187, column: 37, scope: !499, atomGroup: 48, atomRank: 2)
!789 = !DILocation(line: 187, column: 5, scope: !499)
!790 = !DILocation(line: 187, column: 23, scope: !499, atomGroup: 48, atomRank: 1)
!791 = !DILocation(line: 188, column: 27, scope: !499)
!792 = !DILocation(line: 188, column: 33, scope: !499)
!793 = !DILocation(line: 188, column: 37, scope: !499, atomGroup: 49, atomRank: 2)
!794 = !DILocation(line: 188, column: 5, scope: !499)
!795 = !DILocation(line: 188, column: 23, scope: !499, atomGroup: 49, atomRank: 1)
!796 = !DILocation(line: 189, column: 27, scope: !499)
!797 = !DILocation(line: 189, column: 33, scope: !499)
!798 = !DILocation(line: 189, column: 37, scope: !499, atomGroup: 50, atomRank: 2)
!799 = !DILocation(line: 189, column: 5, scope: !499)
!800 = !DILocation(line: 189, column: 23, scope: !499, atomGroup: 50, atomRank: 1)
!801 = !DILocation(line: 190, column: 27, scope: !499)
!802 = !DILocation(line: 190, column: 33, scope: !499)
!803 = !DILocation(line: 190, column: 37, scope: !499, atomGroup: 51, atomRank: 2)
!804 = !DILocation(line: 190, column: 5, scope: !499)
!805 = !DILocation(line: 190, column: 23, scope: !499, atomGroup: 51, atomRank: 1)
!806 = !DILocation(line: 191, column: 27, scope: !499)
!807 = !DILocation(line: 191, column: 33, scope: !499)
!808 = !DILocation(line: 191, column: 37, scope: !499, atomGroup: 52, atomRank: 2)
!809 = !DILocation(line: 191, column: 5, scope: !499)
!810 = !DILocation(line: 191, column: 23, scope: !499, atomGroup: 52, atomRank: 1)
!811 = !DILocation(line: 192, column: 27, scope: !499)
!812 = !DILocation(line: 192, column: 33, scope: !499)
!813 = !DILocation(line: 192, column: 37, scope: !499, atomGroup: 53, atomRank: 2)
!814 = !DILocation(line: 192, column: 5, scope: !499)
!815 = !DILocation(line: 192, column: 23, scope: !499, atomGroup: 53, atomRank: 1)
!816 = !DILocation(line: 193, column: 62, scope: !499)
!817 = !DILocation(line: 193, column: 72, scope: !499)
!818 = !DILocation(line: 193, column: 81, scope: !499)
!819 = !DILocation(line: 193, column: 131, scope: !499)
!820 = !DILocation(line: 193, column: 77, scope: !499, atomGroup: 54, atomRank: 2)
!821 = !DILocation(line: 193, column: 9, scope: !499, atomGroup: 54, atomRank: 1)
!822 = distinct !DIAssignID()
!823 = !DILocation(line: 193, column: 165, scope: !499)
!824 = !DILocation(line: 193, column: 139, scope: !499)
!825 = !DILocation(line: 194, column: 27, scope: !499)
!826 = !DILocation(line: 194, column: 33, scope: !499)
!827 = !DILocation(line: 194, column: 5, scope: !499)
!828 = !DILocation(line: 194, column: 23, scope: !499, atomGroup: 55, atomRank: 1)
!829 = !DILocation(line: 195, column: 27, scope: !499)
!830 = !DILocation(line: 195, column: 33, scope: !499)
!831 = !DILocation(line: 195, column: 37, scope: !499, atomGroup: 56, atomRank: 2)
!832 = !DILocation(line: 195, column: 5, scope: !499)
!833 = !DILocation(line: 195, column: 23, scope: !499, atomGroup: 56, atomRank: 1)
!834 = !DILocation(line: 196, column: 27, scope: !499)
!835 = !DILocation(line: 196, column: 33, scope: !499)
!836 = !DILocation(line: 196, column: 37, scope: !499, atomGroup: 57, atomRank: 2)
!837 = !DILocation(line: 196, column: 5, scope: !499)
!838 = !DILocation(line: 196, column: 23, scope: !499, atomGroup: 57, atomRank: 1)
!839 = !DILocation(line: 197, column: 27, scope: !499)
!840 = !DILocation(line: 197, column: 33, scope: !499)
!841 = !DILocation(line: 197, column: 37, scope: !499, atomGroup: 58, atomRank: 2)
!842 = !DILocation(line: 197, column: 5, scope: !499)
!843 = !DILocation(line: 197, column: 23, scope: !499, atomGroup: 58, atomRank: 1)
!844 = !DILocation(line: 198, column: 27, scope: !499)
!845 = !DILocation(line: 198, column: 33, scope: !499)
!846 = !DILocation(line: 198, column: 37, scope: !499, atomGroup: 59, atomRank: 2)
!847 = !DILocation(line: 198, column: 5, scope: !499)
!848 = !DILocation(line: 198, column: 23, scope: !499, atomGroup: 59, atomRank: 1)
!849 = !DILocation(line: 199, column: 27, scope: !499)
!850 = !DILocation(line: 199, column: 33, scope: !499)
!851 = !DILocation(line: 199, column: 37, scope: !499, atomGroup: 60, atomRank: 2)
!852 = !DILocation(line: 199, column: 5, scope: !499)
!853 = !DILocation(line: 199, column: 23, scope: !499, atomGroup: 60, atomRank: 1)
!854 = !DILocation(line: 200, column: 27, scope: !499)
!855 = !DILocation(line: 200, column: 33, scope: !499)
!856 = !DILocation(line: 200, column: 37, scope: !499, atomGroup: 61, atomRank: 2)
!857 = !DILocation(line: 200, column: 5, scope: !499)
!858 = !DILocation(line: 200, column: 23, scope: !499, atomGroup: 61, atomRank: 1)
!859 = !DILocation(line: 201, column: 27, scope: !499)
!860 = !DILocation(line: 201, column: 33, scope: !499)
!861 = !DILocation(line: 201, column: 37, scope: !499, atomGroup: 62, atomRank: 2)
!862 = !DILocation(line: 201, column: 5, scope: !499)
!863 = !DILocation(line: 201, column: 23, scope: !499, atomGroup: 62, atomRank: 1)
!864 = !DILocation(line: 202, column: 5, scope: !499, atomGroup: 238, atomRank: 1)
!865 = !DILocation(line: 203, column: 66, scope: !866)
!866 = distinct !DILexicalBlock(scope: !867, file: !106, line: 202, column: 29)
!867 = distinct !DILexicalBlock(scope: !499, file: !106, line: 202, column: 5)
!868 = !DILocation(line: 203, column: 76, scope: !866)
!869 = !DILocation(line: 203, column: 85, scope: !866)
!870 = !DILocation(line: 203, column: 140, scope: !866)
!871 = !DILocation(line: 203, column: 81, scope: !866, atomGroup: 66, atomRank: 2)
!872 = !DILocation(line: 203, column: 13, scope: !866, atomGroup: 66, atomRank: 1)
!873 = distinct !DIAssignID()
!874 = !DILocation(line: 203, column: 174, scope: !866)
!875 = !DILocation(line: 203, column: 148, scope: !866)
!876 = !DILocation(line: 0, scope: !877)
!877 = distinct !DILexicalBlock(scope: !866, file: !106, line: 204, column: 20)
!878 = !DILocation(line: 204, column: 9, scope: !866, atomGroup: 67, atomRank: 1)
!879 = !DILocation(line: 210, column: 13, scope: !877, atomGroup: 75, atomRank: 1)
!880 = !DILocation(line: 213, column: 13, scope: !877, atomGroup: 79, atomRank: 1)
!881 = !DILocation(line: 216, column: 13, scope: !877, atomGroup: 83, atomRank: 1)
!882 = !DILocation(line: 219, column: 13, scope: !877, atomGroup: 87, atomRank: 1)
!883 = !DILocation(line: 222, column: 13, scope: !877, atomGroup: 91, atomRank: 1)
!884 = !DILocation(line: 225, column: 13, scope: !877, atomGroup: 95, atomRank: 1)
!885 = !DILocation(line: 202, column: 25, scope: !867, atomGroup: 100, atomRank: 2)
!886 = !DILocation(line: 202, column: 5, scope: !499, atomGroup: 65, atomRank: 1)
!887 = !DILocation(line: 227, column: 13, scope: !877)
!888 = !DILocation(line: 227, column: 31, scope: !877, atomGroup: 96, atomRank: 1)
!889 = !DILocation(line: 227, column: 82, scope: !877)
!890 = !DILocation(line: 227, column: 88, scope: !877)
!891 = !DILocation(line: 227, column: 92, scope: !877, atomGroup: 97, atomRank: 2)
!892 = !DILocation(line: 227, column: 60, scope: !877)
!893 = !DILocation(line: 227, column: 78, scope: !877, atomGroup: 97, atomRank: 1)
!894 = !DILocation(line: 227, column: 129, scope: !877)
!895 = !DILocation(line: 227, column: 135, scope: !877)
!896 = !DILocation(line: 227, column: 139, scope: !877, atomGroup: 98, atomRank: 2)
!897 = !DILocation(line: 227, column: 107, scope: !877)
!898 = !DILocation(line: 227, column: 125, scope: !877, atomGroup: 98, atomRank: 1)
!899 = !DILocation(line: 231, column: 62, scope: !499)
!900 = !DILocation(line: 231, column: 72, scope: !499)
!901 = !DILocation(line: 231, column: 81, scope: !499)
!902 = !DILocation(line: 231, column: 132, scope: !499)
!903 = !DILocation(line: 231, column: 77, scope: !499, atomGroup: 102, atomRank: 2)
!904 = !DILocation(line: 231, column: 9, scope: !499, atomGroup: 102, atomRank: 1)
!905 = distinct !DIAssignID()
!906 = !DILocation(line: 231, column: 166, scope: !499)
!907 = !DILocation(line: 231, column: 140, scope: !499)
!908 = !DILocation(line: 232, column: 27, scope: !499)
!909 = !DILocation(line: 232, column: 33, scope: !499)
!910 = !DILocation(line: 232, column: 37, scope: !499, atomGroup: 103, atomRank: 2)
!911 = !DILocation(line: 232, column: 5, scope: !499)
!912 = !DILocation(line: 232, column: 23, scope: !499, atomGroup: 103, atomRank: 1)
!913 = !DILocation(line: 233, column: 19, scope: !499)
!914 = !DILocation(line: 233, column: 29, scope: !499)
!915 = !DILocation(line: 233, column: 18, scope: !499)
!916 = !DILocation(line: 233, column: 73, scope: !499)
!917 = !DILocation(line: 233, column: 82, scope: !499)
!918 = !DILocation(line: 233, column: 133, scope: !499)
!919 = !DILocation(line: 233, column: 78, scope: !499)
!920 = !DILocation(line: 233, column: 39, scope: !499)
!921 = !DILocation(line: 233, column: 151, scope: !499)
!922 = !DILocation(line: 233, column: 141, scope: !499)
!923 = !DILocation(line: 233, column: 5, scope: !499)
!924 = !DILocation(line: 234, column: 17, scope: !499)
!925 = !DILocation(line: 234, column: 27, scope: !499)
!926 = !DILocation(line: 234, column: 16, scope: !499)
!927 = !DILocation(line: 234, column: 5, scope: !499)
!928 = !DILocation(line: 235, column: 62, scope: !499)
!929 = !DILocation(line: 235, column: 72, scope: !499)
!930 = !DILocation(line: 235, column: 81, scope: !499)
!931 = !DILocation(line: 235, column: 132, scope: !499)
!932 = !DILocation(line: 235, column: 77, scope: !499, atomGroup: 104, atomRank: 2)
!933 = !DILocation(line: 235, column: 9, scope: !499, atomGroup: 104, atomRank: 1)
!934 = distinct !DIAssignID()
!935 = !DILocation(line: 235, column: 166, scope: !499)
!936 = !DILocation(line: 235, column: 140, scope: !499)
!937 = !DILocation(line: 236, column: 42, scope: !499)
!938 = !DILocation(line: 236, column: 52, scope: !499)
!939 = !DILocation(line: 236, column: 61, scope: !499)
!940 = !DILocation(line: 236, column: 112, scope: !499)
!941 = !DILocation(line: 236, column: 57, scope: !499)
!942 = !DILocation(line: 236, column: 18, scope: !499)
!943 = !DILocation(line: 236, column: 120, scope: !499)
!944 = !DILocation(line: 236, column: 5, scope: !499)
!945 = !DILocation(line: 237, column: 5, scope: !499)
!946 = !DILocation(line: 243, column: 60, scope: !947)
!947 = distinct !DILexicalBlock(scope: !948, file: !106, line: 242, column: 16)
!948 = distinct !DILexicalBlock(scope: !949, file: !106, line: 239, column: 13)
!949 = distinct !DILexicalBlock(scope: !950, file: !106, line: 238, column: 29)
!950 = distinct !DILexicalBlock(scope: !499, file: !106, line: 238, column: 5)
!951 = !DILocation(line: 243, column: 70, scope: !947)
!952 = !DILocation(line: 243, column: 79, scope: !947)
!953 = !DILocation(line: 243, column: 134, scope: !947)
!954 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 111, atomRank: 2)
!955 = !DILocation(line: 243, column: 23, scope: !947)
!956 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 111, atomRank: 1)
!957 = !DILocation(line: 244, column: 62, scope: !947)
!958 = !DILocation(line: 244, column: 72, scope: !947)
!959 = !DILocation(line: 244, column: 81, scope: !947)
!960 = !DILocation(line: 244, column: 136, scope: !947)
!961 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 112, atomRank: 2)
!962 = !DILocation(line: 244, column: 23, scope: !947)
!963 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 112, atomRank: 1)
!964 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 314, atomRank: 2)
!965 = !DILocation(line: 243, column: 13, scope: !947)
!966 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 314, atomRank: 1)
!967 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 315, atomRank: 2)
!968 = !DILocation(line: 244, column: 13, scope: !947)
!969 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 315, atomRank: 1)
!970 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 322, atomRank: 2)
!971 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 322, atomRank: 1)
!972 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 323, atomRank: 2)
!973 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 323, atomRank: 1)
!974 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 330, atomRank: 2)
!975 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 330, atomRank: 1)
!976 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 331, atomRank: 2)
!977 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 331, atomRank: 1)
!978 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 338, atomRank: 2)
!979 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 338, atomRank: 1)
!980 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 339, atomRank: 2)
!981 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 339, atomRank: 1)
!982 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 346, atomRank: 2)
!983 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 346, atomRank: 1)
!984 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 347, atomRank: 2)
!985 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 347, atomRank: 1)
!986 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 354, atomRank: 2)
!987 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 354, atomRank: 1)
!988 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 355, atomRank: 2)
!989 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 355, atomRank: 1)
!990 = !DILocation(line: 243, column: 75, scope: !947, atomGroup: 362, atomRank: 2)
!991 = !DILocation(line: 243, column: 34, scope: !947, atomGroup: 362, atomRank: 1)
!992 = !DILocation(line: 244, column: 77, scope: !947, atomGroup: 363, atomRank: 2)
!993 = !DILocation(line: 244, column: 36, scope: !947, atomGroup: 363, atomRank: 1)
!994 = !DILocation(line: 240, column: 60, scope: !995)
!995 = distinct !DILexicalBlock(scope: !948, file: !106, line: 239, column: 21)
!996 = !DILocation(line: 240, column: 70, scope: !995)
!997 = !DILocation(line: 240, column: 79, scope: !995)
!998 = !DILocation(line: 240, column: 130, scope: !995)
!999 = !DILocation(line: 240, column: 75, scope: !995, atomGroup: 372, atomRank: 2)
!1000 = !DILocation(line: 240, column: 13, scope: !995)
!1001 = !DILocation(line: 240, column: 34, scope: !995, atomGroup: 372, atomRank: 1)
!1002 = !DILocation(line: 241, column: 62, scope: !995)
!1003 = !DILocation(line: 241, column: 72, scope: !995)
!1004 = !DILocation(line: 241, column: 81, scope: !995)
!1005 = !DILocation(line: 241, column: 132, scope: !995)
!1006 = !DILocation(line: 241, column: 77, scope: !995, atomGroup: 373, atomRank: 2)
!1007 = !DILocation(line: 241, column: 13, scope: !995)
!1008 = !DILocation(line: 241, column: 36, scope: !995, atomGroup: 373, atomRank: 1)
!1009 = !DILocation(line: 247, column: 41, scope: !499)
!1010 = !DILocation(line: 247, column: 51, scope: !499)
!1011 = !DILocation(line: 247, column: 60, scope: !499)
!1012 = !DILocation(line: 247, column: 111, scope: !499)
!1013 = !DILocation(line: 247, column: 56, scope: !499)
!1014 = !DILocation(line: 247, column: 17, scope: !499)
!1015 = !DILocation(line: 247, column: 5, scope: !499)
!1016 = !DILocation(line: 248, column: 5, scope: !499)
!1017 = distinct !DIAssignID()
!1018 = !DILocation(line: 0, scope: !509)
!1019 = !DILocation(line: 252, column: 9, scope: !509)
!1020 = !DILocation(line: 252, column: 19, scope: !509)
!1021 = !DILocation(line: 252, column: 29, scope: !509, atomGroup: 116, atomRank: 1)
!1022 = !DILocation(line: 258, column: 17, scope: !1023)
!1023 = distinct !DILexicalBlock(scope: !1024, file: !106, line: 258, column: 17)
!1024 = distinct !DILexicalBlock(scope: !1025, file: !106, line: 257, column: 33)
!1025 = distinct !DILexicalBlock(scope: !509, file: !106, line: 257, column: 9)
!1026 = !DILocation(line: 258, column: 28, scope: !1023)
!1027 = !DILocation(line: 258, column: 36, scope: !1023)
!1028 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 121, atomRank: 2)
!1029 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 121, atomRank: 1)
!1030 = !DILocation(line: 258, column: 72, scope: !1023)
!1031 = !DILocation(line: 258, column: 78, scope: !1023)
!1032 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 122, atomRank: 2)
!1033 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 122, atomRank: 1)
!1034 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 123, atomRank: 2)
!1035 = distinct !DILexicalBlock(scope: !1023, file: !106, line: 258, column: 84)
!1036 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 123, atomRank: 1)
!1037 = !DILocation(line: 260, column: 17, scope: !1035)
!1038 = !DILocation(line: 260, column: 28, scope: !1035)
!1039 = !DILocation(line: 260, column: 40, scope: !1035)
!1040 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 124, atomRank: 2)
!1041 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 124, atomRank: 1)
!1042 = !DILocation(line: 261, column: 13, scope: !1035)
!1043 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 377, atomRank: 2)
!1044 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 377, atomRank: 1)
!1045 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 378, atomRank: 2)
!1046 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 378, atomRank: 1)
!1047 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 379, atomRank: 2)
!1048 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 379, atomRank: 1)
!1049 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 380, atomRank: 2)
!1050 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 380, atomRank: 1)
!1051 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 384, atomRank: 2)
!1052 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 384, atomRank: 1)
!1053 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 385, atomRank: 2)
!1054 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 385, atomRank: 1)
!1055 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 386, atomRank: 2)
!1056 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 386, atomRank: 1)
!1057 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 387, atomRank: 2)
!1058 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 387, atomRank: 1)
!1059 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 391, atomRank: 2)
!1060 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 391, atomRank: 1)
!1061 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 392, atomRank: 2)
!1062 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 392, atomRank: 1)
!1063 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 393, atomRank: 2)
!1064 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 393, atomRank: 1)
!1065 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 394, atomRank: 2)
!1066 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 394, atomRank: 1)
!1067 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 398, atomRank: 2)
!1068 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 398, atomRank: 1)
!1069 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 399, atomRank: 2)
!1070 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 399, atomRank: 1)
!1071 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 400, atomRank: 2)
!1072 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 400, atomRank: 1)
!1073 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 401, atomRank: 2)
!1074 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 401, atomRank: 1)
!1075 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 405, atomRank: 2)
!1076 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 405, atomRank: 1)
!1077 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 406, atomRank: 2)
!1078 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 406, atomRank: 1)
!1079 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 407, atomRank: 2)
!1080 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 407, atomRank: 1)
!1081 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 408, atomRank: 2)
!1082 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 408, atomRank: 1)
!1083 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 412, atomRank: 2)
!1084 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 412, atomRank: 1)
!1085 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 413, atomRank: 2)
!1086 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 413, atomRank: 1)
!1087 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 414, atomRank: 2)
!1088 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 414, atomRank: 1)
!1089 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 415, atomRank: 2)
!1090 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 415, atomRank: 1)
!1091 = !DILocation(line: 258, column: 43, scope: !1023, atomGroup: 419, atomRank: 2)
!1092 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 419, atomRank: 1)
!1093 = !DILocation(line: 258, column: 78, scope: !1023, atomGroup: 420, atomRank: 2)
!1094 = !DILocation(line: 258, column: 48, scope: !1023, atomGroup: 420, atomRank: 1)
!1095 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 421, atomRank: 2)
!1096 = !DILocation(line: 259, column: 42, scope: !1035, atomGroup: 421, atomRank: 1)
!1097 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 422, atomRank: 2)
!1098 = !DILocation(line: 260, column: 40, scope: !1035, atomGroup: 422, atomRank: 1)
!1099 = !DILocation(line: 265, column: 47, scope: !514)
!1100 = !DILocation(line: 267, column: 29, scope: !1101, atomGroup: 131, atomRank: 1)
!1101 = distinct !DILexicalBlock(scope: !514, file: !106, line: 267, column: 17)
!1102 = !DILocation(line: 265, column: 58, scope: !514)
!1103 = !DILocation(line: 265, column: 47, scope: !514, atomGroup: 130, atomRank: 2)
!1104 = !DILocation(line: 0, scope: !514)
!1105 = !DILocation(line: 267, column: 23, scope: !1101)
!1106 = !DILocation(line: 267, column: 29, scope: !1101)
!1107 = !DILocation(line: 267, column: 29, scope: !1101, atomGroup: 131, atomRank: 2)
!1108 = !DILocation(line: 268, column: 17, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1101, file: !106, line: 267, column: 34)
!1110 = !DILocation(line: 268, column: 27, scope: !1109)
!1111 = !DILocation(line: 268, column: 43, scope: !1109)
!1112 = !DILocation(line: 268, column: 52, scope: !1109)
!1113 = !DILocation(line: 268, column: 52, scope: !1109, atomGroup: 133, atomRank: 2)
!1114 = !DILocation(line: 268, column: 52, scope: !1109, atomGroup: 133, atomRank: 1)
!1115 = !DILocation(line: 268, column: 56, scope: !1109, atomGroup: 132, atomRank: 1)
!1116 = !DILocation(line: 269, column: 13, scope: !1109)
!1117 = !DILocation(line: 270, column: 19, scope: !1118, atomGroup: 134, atomRank: 2)
!1118 = distinct !DILexicalBlock(scope: !514, file: !106, line: 270, column: 17)
!1119 = !DILocation(line: 270, column: 19, scope: !1118, atomGroup: 134, atomRank: 1)
!1120 = !DILocation(line: 271, column: 17, scope: !1121, atomGroup: 244, atomRank: 1)
!1121 = distinct !DILexicalBlock(scope: !1118, file: !106, line: 270, column: 24)
!1122 = !DILocation(line: 271, column: 17, scope: !1121)
!1123 = !DILocation(line: 272, column: 51, scope: !1124, atomGroup: 138, atomRank: 1)
!1124 = distinct !DILexicalBlock(scope: !1125, file: !106, line: 272, column: 25)
!1125 = distinct !DILexicalBlock(scope: !1126, file: !106, line: 271, column: 48)
!1126 = distinct !DILexicalBlock(scope: !1121, file: !106, line: 271, column: 17)
!1127 = !DILocation(line: 271, column: 44, scope: !1126, atomGroup: 140, atomRank: 2)
!1128 = !DILocation(line: 272, column: 51, scope: !1124, atomGroup: 501, atomRank: 1)
!1129 = !DILocation(line: 271, column: 44, scope: !1126, atomGroup: 502, atomRank: 2)
!1130 = !DILocation(line: 272, column: 51, scope: !1124, atomGroup: 505, atomRank: 1)
!1131 = !DILocation(line: 271, column: 44, scope: !1126, atomGroup: 506, atomRank: 2)
!1132 = !DILocation(line: 272, column: 51, scope: !1124, atomGroup: 509, atomRank: 1)
!1133 = !DILocation(line: 271, column: 44, scope: !1126, atomGroup: 510, atomRank: 2)
!1134 = !DILocation(line: 271, column: 17, scope: !1121, atomGroup: 512, atomRank: 1)
!1135 = distinct !{!1135, !1122, !1136}
!1136 = !DILocation(line: 275, column: 17, scope: !1121)
!1137 = !DILocation(line: 271, column: 17, scope: !1121, atomGroup: 137, atomRank: 1)
!1138 = !DILocation(line: 272, column: 51, scope: !1124, atomGroup: 497, atomRank: 1)
!1139 = !DILocation(line: 271, column: 44, scope: !1126, atomGroup: 498, atomRank: 2)
!1140 = !DILocation(line: 271, column: 17, scope: !1121, atomGroup: 500, atomRank: 1)
!1141 = distinct !{!1141, !1142}
!1142 = !{!"llvm.loop.unroll.disable"}
!1143 = !DILocation(line: 264, column: 29, scope: !515, atomGroup: 142, atomRank: 2)
!1144 = !DILocation(line: 264, column: 9, scope: !509, atomGroup: 129, atomRank: 1)
!1145 = !DILocation(line: 279, column: 14, scope: !499)
!1146 = !DILocation(line: 279, column: 24, scope: !499)
!1147 = !DILocation(line: 279, column: 24, scope: !499, atomGroup: 144, atomRank: 2)
!1148 = !DILocation(line: 279, column: 37, scope: !1149, atomGroup: 247, atomRank: 1)
!1149 = distinct !DILexicalBlock(scope: !499, file: !106, line: 279, column: 5)
!1150 = !DILocation(line: 279, column: 5, scope: !499, atomGroup: 248, atomRank: 1)
!1151 = !DILocation(line: 279, column: 5, scope: !499)
!1152 = !DILocation(line: 280, column: 9, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1149, file: !106, line: 279, column: 47)
!1154 = !DILocation(line: 280, column: 19, scope: !1153)
!1155 = !DILocation(line: 280, column: 28, scope: !1153, atomGroup: 513, atomRank: 1)
!1156 = !DILocation(line: 281, column: 9, scope: !1153)
!1157 = !DILocation(line: 281, column: 19, scope: !1153)
!1158 = !DILocation(line: 281, column: 28, scope: !1153)
!1159 = !DILocation(line: 281, column: 28, scope: !1153, atomGroup: 514, atomRank: 2)
!1160 = !DILocation(line: 281, column: 28, scope: !1153, atomGroup: 514, atomRank: 1)
!1161 = !DILocation(line: 279, column: 43, scope: !1149, atomGroup: 515, atomRank: 2)
!1162 = !DILocation(line: 280, column: 28, scope: !1153, atomGroup: 147, atomRank: 1)
!1163 = !DILocation(line: 281, column: 28, scope: !1153, atomGroup: 148, atomRank: 2)
!1164 = !DILocation(line: 281, column: 28, scope: !1153, atomGroup: 148, atomRank: 1)
!1165 = !DILocation(line: 280, column: 28, scope: !1153, atomGroup: 518, atomRank: 1)
!1166 = !DILocation(line: 281, column: 28, scope: !1153, atomGroup: 519, atomRank: 2)
!1167 = !DILocation(line: 281, column: 28, scope: !1153, atomGroup: 519, atomRank: 1)
!1168 = !DILocation(line: 279, column: 43, scope: !1149, atomGroup: 520, atomRank: 2)
!1169 = !DILocation(line: 279, column: 37, scope: !1149, atomGroup: 521, atomRank: 1)
!1170 = !DILocation(line: 279, column: 5, scope: !499, atomGroup: 522, atomRank: 1)
!1171 = distinct !{!1171, !1151, !1172}
!1172 = !DILocation(line: 282, column: 5, scope: !499)
!1173 = !DILocation(line: 283, column: 5, scope: !499)
!1174 = !DILocation(line: 283, column: 25, scope: !499)
!1175 = !DILocation(line: 283, column: 38, scope: !499)
!1176 = !DILocation(line: 283, column: 54, scope: !499, atomGroup: 151, atomRank: 3)
!1177 = !DILocation(line: 283, column: 25, scope: !499, atomGroup: 151, atomRank: 2)
!1178 = !DILocation(line: 283, column: 15, scope: !499)
!1179 = !DILocation(line: 283, column: 23, scope: !499, atomGroup: 151, atomRank: 1)
!1180 = !DILocation(line: 284, column: 17, scope: !1181, atomGroup: 152, atomRank: 2)
!1181 = distinct !DILexicalBlock(scope: !499, file: !106, line: 284, column: 9)
!1182 = !DILocation(line: 287, column: 9, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !499, file: !106, line: 287, column: 9)
!1184 = !DILocation(line: 284, column: 22, scope: !1181, atomGroup: 152, atomRank: 1)
!1185 = !DILocation(line: 284, column: 35, scope: !1181)
!1186 = !DILocation(line: 284, column: 43, scope: !1181, atomGroup: 153, atomRank: 2)
!1187 = !DILocation(line: 284, column: 22, scope: !1181, atomGroup: 153, atomRank: 1)
!1188 = !DILocation(line: 285, column: 27, scope: !1189, atomGroup: 154, atomRank: 1)
!1189 = distinct !DILexicalBlock(scope: !1181, file: !106, line: 284, column: 49)
!1190 = !DILocation(line: 286, column: 5, scope: !1189)
!1191 = !DILocation(line: 287, column: 19, scope: !1183)
!1192 = !DILocation(line: 287, column: 27, scope: !1183, atomGroup: 155, atomRank: 2)
!1193 = !DILocation(line: 287, column: 34, scope: !1183, atomGroup: 155, atomRank: 1)
!1194 = !DILocation(line: 287, column: 39, scope: !1183)
!1195 = !DILocation(line: 287, column: 50, scope: !1183)
!1196 = !DILocation(line: 287, column: 62, scope: !1183)
!1197 = !DILocation(line: 287, column: 62, scope: !1183, atomGroup: 156, atomRank: 2)
!1198 = !DILocation(line: 287, column: 34, scope: !1183, atomGroup: 156, atomRank: 1)
!1199 = !DILocation(line: 288, column: 19, scope: !1200)
!1200 = distinct !DILexicalBlock(scope: !1183, file: !106, line: 287, column: 72)
!1201 = !DILocation(line: 288, column: 25, scope: !1200)
!1202 = !DILocation(line: 288, column: 25, scope: !1200, atomGroup: 157, atomRank: 2)
!1203 = !DILocation(line: 288, column: 25, scope: !1200, atomGroup: 157, atomRank: 1)
!1204 = !DILocation(line: 289, column: 5, scope: !1200)
!1205 = !DILocation(line: 290, column: 19, scope: !1206, atomGroup: 249, atomRank: 1)
!1206 = distinct !DILexicalBlock(scope: !499, file: !106, line: 290, column: 5)
!1207 = !DILocation(line: 290, column: 5, scope: !499, atomGroup: 250, atomRank: 1)
!1208 = !DILocation(line: 291, column: 13, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1210, file: !106, line: 291, column: 13)
!1210 = distinct !DILexicalBlock(scope: !1206, file: !106, line: 290, column: 47)
!1211 = !DILocation(line: 291, column: 32, scope: !1209, atomGroup: 161, atomRank: 2)
!1212 = !DILocation(line: 291, column: 32, scope: !1209, atomGroup: 161, atomRank: 1)
!1213 = !DILocation(line: 292, column: 13, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1209, file: !106, line: 291, column: 55)
!1215 = !DILocation(line: 292, column: 33, scope: !1214, atomGroup: 162, atomRank: 1)
!1216 = !DILocation(line: 296, column: 21, scope: !499)
!1217 = !DILocation(line: 293, column: 13, scope: !1214, atomGroup: 163, atomRank: 1)
!1218 = !DILocation(line: 290, column: 43, scope: !1206, atomGroup: 164, atomRank: 2)
!1219 = !DILocation(line: 290, column: 19, scope: !1206, atomGroup: 159, atomRank: 1)
!1220 = !DILocation(line: 290, column: 5, scope: !499, atomGroup: 160, atomRank: 1)
!1221 = distinct !{!1221, !1222, !1223}
!1222 = !DILocation(line: 290, column: 5, scope: !499)
!1223 = !DILocation(line: 295, column: 5, scope: !499)
!1224 = !DILocation(line: 296, column: 41, scope: !499, atomGroup: 166, atomRank: 2)
!1225 = !DILocation(line: 296, column: 15, scope: !499)
!1226 = !DILocation(line: 296, column: 19, scope: !499, atomGroup: 166, atomRank: 1)
!1227 = !DILocation(line: 297, column: 9, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !499, file: !106, line: 297, column: 9)
!1229 = !DILocation(line: 297, column: 19, scope: !1228)
!1230 = !DILocation(line: 297, column: 23, scope: !1228, atomGroup: 167, atomRank: 2)
!1231 = !DILocation(line: 297, column: 23, scope: !1228, atomGroup: 167, atomRank: 1)
!1232 = !DILocation(line: 298, column: 36, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1228, file: !106, line: 297, column: 28)
!1234 = !DILocation(line: 298, column: 23, scope: !1233, atomGroup: 168, atomRank: 2)
!1235 = !DILocation(line: 298, column: 23, scope: !1233, atomGroup: 168, atomRank: 1)
!1236 = !DILocation(line: 300, column: 5, scope: !499)
!1237 = !DILocation(line: 299, column: 5, scope: !1233)
!1238 = !DILocation(line: 300, column: 15, scope: !499)
!1239 = !DILocation(line: 300, column: 25, scope: !499, atomGroup: 169, atomRank: 1)
!1240 = !DILocation(line: 301, column: 5, scope: !499)
!1241 = !DILocation(line: 301, column: 15, scope: !499)
!1242 = !DILocation(line: 301, column: 21, scope: !499, atomGroup: 170, atomRank: 1)
!1243 = !DILocation(line: 302, column: 5, scope: !499)
!1244 = !DILocation(line: 302, column: 15, scope: !499)
!1245 = !DILocation(line: 302, column: 21, scope: !499, atomGroup: 171, atomRank: 1)
!1246 = !DILocation(line: 304, column: 30, scope: !1247, atomGroup: 175, atomRank: 2)
!1247 = distinct !DILexicalBlock(scope: !1248, file: !106, line: 303, column: 29)
!1248 = distinct !DILexicalBlock(scope: !499, file: !106, line: 303, column: 5)
!1249 = !DILocation(line: 304, column: 9, scope: !1247)
!1250 = !DILocation(line: 304, column: 19, scope: !1247)
!1251 = !DILocation(line: 304, column: 28, scope: !1247, atomGroup: 175, atomRank: 1)
!1252 = !DILocation(line: 304, column: 30, scope: !1247, atomGroup: 426, atomRank: 2)
!1253 = !DILocation(line: 304, column: 28, scope: !1247, atomGroup: 426, atomRank: 1)
!1254 = !DILocation(line: 306, column: 9, scope: !1255)
!1255 = distinct !DILexicalBlock(scope: !499, file: !106, line: 306, column: 9)
!1256 = !DILocation(line: 306, column: 20, scope: !1255)
!1257 = !DILocation(line: 306, column: 32, scope: !1255)
!1258 = !DILocation(line: 306, column: 32, scope: !1255, atomGroup: 178, atomRank: 2)
!1259 = !DILocation(line: 306, column: 32, scope: !1255, atomGroup: 178, atomRank: 1)
!1260 = !DILocation(line: 307, column: 9, scope: !1261)
!1261 = distinct !DILexicalBlock(scope: !1255, file: !106, line: 306, column: 40)
!1262 = !DILocation(line: 308, column: 13, scope: !1263)
!1263 = distinct !DILexicalBlock(scope: !1261, file: !106, line: 308, column: 13)
!1264 = !DILocation(line: 308, column: 23, scope: !1263)
!1265 = !DILocation(line: 308, column: 29, scope: !1263, atomGroup: 179, atomRank: 2)
!1266 = !DILocation(line: 308, column: 29, scope: !1263, atomGroup: 179, atomRank: 1)
!1267 = !DILocation(line: 312, column: 9, scope: !1268)
!1268 = distinct !DILexicalBlock(scope: !1255, file: !106, line: 311, column: 12)
!1269 = !DILocation(line: 0, scope: !1255)
!1270 = !DILocation(line: 314, column: 25, scope: !499)
!1271 = !DILocation(line: 314, column: 40, scope: !499)
!1272 = !DILocation(line: 314, column: 45, scope: !499, atomGroup: 182, atomRank: 2)
!1273 = !DILocation(line: 314, column: 5, scope: !499)
!1274 = !DILocation(line: 314, column: 15, scope: !499)
!1275 = !DILocation(line: 314, column: 23, scope: !499, atomGroup: 182, atomRank: 1)
!1276 = !DILocation(line: 315, column: 1, scope: !499)
!1277 = !DILocation(line: 315, column: 1, scope: !499, atomGroup: 183, atomRank: 1)
!1278 = !DISubprogram(name: "Heap_Alloc", scope: !16, file: !16, line: 90, type: !1279, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1279 = !DISubroutineType(types: !1280)
!1280 = !{!284, !5, !9, !5, !5}
!1281 = !DISubprogram(name: "memset", scope: !16, file: !16, line: 88, type: !1282, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1282 = !DISubroutineType(types: !1283)
!1283 = !{!284, !284, !5, !9}
!1284 = !DISubprogram(name: "Sprite_Unpack", scope: !16, file: !16, line: 92, type: !1285, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1285 = !DISubroutineType(types: !1286)
!1286 = !{!284, !284, !284, !1287}
!1287 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!1288 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !16, file: !16, line: 165, type: !1289, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1289 = !DISubroutineType(types: !1290)
!1290 = !{null, !5, !5}
!1291 = !DISubprogram(name: "Res_RelocateOffsets", scope: !16, file: !16, line: 94, type: !1292, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1292 = !DISubroutineType(types: !1293)
!1293 = !{null, !284, !284, !284}
!1294 = !DISubprogram(name: "Flash_Create", scope: !16, file: !16, line: 99, type: !1295, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{null, !1297, !284, !284}
!1297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 64)
!1298 = !DISubprogram(name: "Flash_Play", scope: !16, file: !16, line: 103, type: !1299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{null, !1297, !5}
!1301 = !DISubprogram(name: "IconWin_Init", scope: !16, file: !16, line: 121, type: !1302, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1302 = !DISubroutineType(types: !1303)
!1303 = !{null, !284, !284}
!1304 = !DISubprogram(name: "IconWin_Open", scope: !16, file: !16, line: 122, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1305 = !DISubprogram(name: "MsgWin_Init", scope: !16, file: !16, line: 116, type: !1306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1306 = !DISubroutineType(types: !1307)
!1307 = !{null, !284, !284, !5, !5}
!1308 = !DISubprogram(name: "MsgWin_Open", scope: !16, file: !16, line: 119, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1309 = distinct !DISubprogram(name: "HistSel_Term", scope: !106, file: !106, line: 336, type: !272, scopeLine: 336, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1310, keyInstructions: true)
!1310 = !{!1311}
!1311 = !DILocalVariable(name: "i", scope: !1309, file: !106, line: 337, type: !5)
!1312 = !DILocation(line: 339, column: 5, scope: !1309)
!1313 = !DILocation(line: 340, column: 5, scope: !1309)
!1314 = !DILocation(line: 0, scope: !1309)
!1315 = !DILocation(line: 342, column: 24, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1317, file: !106, line: 341, column: 29)
!1317 = distinct !DILexicalBlock(scope: !1309, file: !106, line: 341, column: 5)
!1318 = !DILocation(line: 342, column: 34, scope: !1316)
!1319 = !DILocation(line: 342, column: 23, scope: !1316)
!1320 = !DILocation(line: 342, column: 9, scope: !1316)
!1321 = !DILocation(line: 344, column: 10, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1309, file: !106, line: 344, column: 9)
!1323 = !DILocation(line: 344, column: 20, scope: !1322)
!1324 = !DILocation(line: 344, column: 25, scope: !1322, atomGroup: 6, atomRank: 2)
!1325 = !DILocation(line: 344, column: 25, scope: !1322, atomGroup: 6, atomRank: 1)
!1326 = !DILocation(line: 344, column: 43, scope: !1327)
!1327 = distinct !DILexicalBlock(scope: !1322, file: !106, line: 344, column: 31)
!1328 = !DILocation(line: 344, column: 33, scope: !1327)
!1329 = !DILocation(line: 344, column: 60, scope: !1327)
!1330 = !DILocation(line: 344, column: 70, scope: !1327)
!1331 = !DILocation(line: 344, column: 75, scope: !1327, atomGroup: 7, atomRank: 1)
!1332 = !DILocation(line: 345, column: 10, scope: !1333)
!1333 = distinct !DILexicalBlock(scope: !1309, file: !106, line: 345, column: 9)
!1334 = !DILocation(line: 344, column: 80, scope: !1327)
!1335 = !DILocation(line: 345, column: 20, scope: !1333, atomGroup: 8, atomRank: 2)
!1336 = !DILocation(line: 345, column: 20, scope: !1333, atomGroup: 8, atomRank: 1)
!1337 = !DILocation(line: 345, column: 38, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1333, file: !106, line: 345, column: 26)
!1339 = !DILocation(line: 345, column: 28, scope: !1338)
!1340 = !DILocation(line: 345, column: 60, scope: !1338, atomGroup: 9, atomRank: 1)
!1341 = !DILocation(line: 345, column: 65, scope: !1338)
!1342 = !DILocation(line: 346, column: 1, scope: !1309, atomGroup: 10, atomRank: 1)
!1343 = !DISubprogram(name: "MsgWin_Term", scope: !16, file: !16, line: 117, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1344 = !DISubprogram(name: "IconWin_Term", scope: !16, file: !16, line: 125, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1345 = !DISubprogram(name: "Flash_Destroy", scope: !16, file: !16, line: 100, type: !1346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1346 = !DISubroutineType(types: !1347)
!1347 = !{null, !1297}
!1348 = !DISubprogram(name: "Heap_Free", scope: !16, file: !16, line: 91, type: !1349, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1349 = !DISubroutineType(types: !1350)
!1350 = !{null, !284}
!1351 = distinct !DISubprogram(name: "HistSel_Draw", scope: !106, file: !106, line: 349, type: !272, scopeLine: 349, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1352, keyInstructions: true)
!1352 = !{!1353, !1359, !1368, !1372, !1373, !1374, !1376}
!1353 = !DILocalVariable(name: "ref", scope: !1351, file: !106, line: 350, type: !1354)
!1354 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !16, line: 35, baseType: !1355)
!1355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !16, line: 32, size: 64, elements: !1356)
!1356 = !{!1357, !1358}
!1357 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !1355, file: !16, line: 33, baseType: !5, size: 32)
!1358 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !1355, file: !16, line: 34, baseType: !5, size: 32, offset: 32)
!1359 = !DILocalVariable(name: "uv", scope: !1351, file: !106, line: 351, type: !1360)
!1360 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !16, line: 44, baseType: !1361)
!1361 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !16, line: 38, size: 160, elements: !1362)
!1362 = !{!1363, !1364, !1365, !1366, !1367}
!1363 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !1361, file: !16, line: 39, baseType: !5, size: 32)
!1364 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !1361, file: !16, line: 40, baseType: !5, size: 32, offset: 32)
!1365 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !1361, file: !16, line: 41, baseType: !5, size: 32, offset: 64)
!1366 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !1361, file: !16, line: 42, baseType: !5, size: 32, offset: 96)
!1367 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !1361, file: !16, line: 43, baseType: !5, size: 32, offset: 128)
!1368 = !DILocalVariable(name: "name", scope: !1351, file: !106, line: 352, type: !1369)
!1369 = !DICompositeType(tag: DW_TAG_array_type, baseType: !108, size: 512, elements: !1370)
!1370 = !{!1371}
!1371 = !DISubrange(count: 64)
!1372 = !DILocalVariable(name: "sub", scope: !1351, file: !106, line: 353, type: !1369)
!1373 = !DILocalVariable(name: "i", scope: !1351, file: !106, line: 354, type: !5)
!1374 = !DILocalVariable(name: "flash", scope: !1351, file: !106, line: 355, type: !1375)
!1375 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!1376 = !DILocalVariable(name: "speed", scope: !1377, file: !106, line: 466, type: !261)
!1377 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 465, column: 5)
!1378 = distinct !DIAssignID()
!1379 = !DILocation(line: 0, scope: !1351)
!1380 = distinct !DIAssignID()
!1381 = distinct !DIAssignID()
!1382 = distinct !DIAssignID()
!1383 = !DILocation(line: 350, column: 5, scope: !1351)
!1384 = !DILocation(line: 351, column: 5, scope: !1351)
!1385 = !DILocation(line: 352, column: 5, scope: !1351)
!1386 = !DILocation(line: 353, column: 5, scope: !1351)
!1387 = !DILocation(line: 357, column: 24, scope: !1351)
!1388 = !DILocation(line: 357, column: 34, scope: !1351)
!1389 = !DILocation(line: 357, column: 5, scope: !1351)
!1390 = !DILocation(line: 358, column: 14, scope: !1351)
!1391 = !DILocation(line: 358, column: 24, scope: !1351)
!1392 = !DILocation(line: 359, column: 21, scope: !1351)
!1393 = !DILocation(line: 359, column: 5, scope: !1351)
!1394 = !DILocation(line: 360, column: 35, scope: !1351)
!1395 = !DILocation(line: 360, column: 45, scope: !1351)
!1396 = !DILocation(line: 360, column: 34, scope: !1351)
!1397 = !DILocation(line: 360, column: 5, scope: !1351)
!1398 = !DILocation(line: 361, column: 5, scope: !1351)
!1399 = !DILocation(line: 362, column: 9, scope: !1400)
!1400 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 362, column: 9)
!1401 = !DILocation(line: 362, column: 19, scope: !1400)
!1402 = !DILocation(line: 362, column: 26, scope: !1400, atomGroup: 2, atomRank: 2)
!1403 = !DILocation(line: 362, column: 26, scope: !1400, atomGroup: 2, atomRank: 1)
!1404 = !DILocation(line: 363, column: 48, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !1400, file: !106, line: 362, column: 32)
!1406 = !DILocation(line: 363, column: 37, scope: !1405)
!1407 = !DILocation(line: 363, column: 9, scope: !1405)
!1408 = !DILocation(line: 364, column: 5, scope: !1405)
!1409 = !DILocation(line: 365, column: 9, scope: !1410)
!1410 = distinct !DILexicalBlock(scope: !1400, file: !106, line: 364, column: 12)
!1411 = !DILocation(line: 367, column: 9, scope: !1412)
!1412 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 367, column: 9)
!1413 = !DILocation(line: 367, column: 19, scope: !1412)
!1414 = !DILocation(line: 367, column: 25, scope: !1412, atomGroup: 3, atomRank: 2)
!1415 = !DILocation(line: 367, column: 25, scope: !1412, atomGroup: 3, atomRank: 1)
!1416 = !DILocation(line: 368, column: 9, scope: !1417)
!1417 = distinct !DILexicalBlock(scope: !1412, file: !106, line: 367, column: 31)
!1418 = !DILocation(line: 369, column: 43, scope: !1417)
!1419 = !DILocation(line: 369, column: 53, scope: !1417)
!1420 = !DILocation(line: 369, column: 9, scope: !1417)
!1421 = !DILocation(line: 370, column: 9, scope: !1417)
!1422 = !DILocation(line: 371, column: 39, scope: !1417)
!1423 = !DILocation(line: 371, column: 38, scope: !1417)
!1424 = !DILocation(line: 371, column: 9, scope: !1417)
!1425 = !DILocation(line: 372, column: 45, scope: !1417)
!1426 = !DILocation(line: 372, column: 55, scope: !1417)
!1427 = !DILocation(line: 372, column: 9, scope: !1417)
!1428 = !DILocation(line: 373, column: 9, scope: !1417)
!1429 = !DILocation(line: 374, column: 13, scope: !1430)
!1430 = distinct !DILexicalBlock(scope: !1417, file: !106, line: 374, column: 13)
!1431 = !DILocation(line: 374, column: 23, scope: !1430)
!1432 = !DILocation(line: 374, column: 30, scope: !1430, atomGroup: 4, atomRank: 2)
!1433 = !DILocation(line: 374, column: 30, scope: !1430, atomGroup: 4, atomRank: 1)
!1434 = !DILocation(line: 375, column: 42, scope: !1435)
!1435 = distinct !DILexicalBlock(scope: !1430, file: !106, line: 374, column: 36)
!1436 = !DILocation(line: 375, column: 41, scope: !1435)
!1437 = !DILocation(line: 375, column: 13, scope: !1435)
!1438 = !DILocation(line: 376, column: 9, scope: !1435)
!1439 = !DILocation(line: 377, column: 13, scope: !1440)
!1440 = distinct !DILexicalBlock(scope: !1430, file: !106, line: 376, column: 16)
!1441 = !DILocation(line: 380, column: 47, scope: !1351)
!1442 = !DILocation(line: 380, column: 57, scope: !1351)
!1443 = !DILocation(line: 380, column: 5, scope: !1351)
!1444 = !DILocation(line: 383, column: 15, scope: !1445, atomGroup: 8, atomRank: 1)
!1445 = distinct !DILexicalBlock(scope: !1446, file: !106, line: 382, column: 29)
!1446 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 382, column: 5)
!1447 = distinct !DIAssignID()
!1448 = !DILocation(line: 384, column: 15, scope: !1445, atomGroup: 9, atomRank: 1)
!1449 = distinct !DIAssignID()
!1450 = !DILocation(line: 385, column: 15, scope: !1445, atomGroup: 10, atomRank: 1)
!1451 = distinct !DIAssignID()
!1452 = !DILocation(line: 386, column: 15, scope: !1445, atomGroup: 11, atomRank: 1)
!1453 = distinct !DIAssignID()
!1454 = !DILocation(line: 389, column: 13, scope: !1455)
!1455 = distinct !DILexicalBlock(scope: !1445, file: !106, line: 387, column: 20)
!1456 = !DILocation(line: 390, column: 17, scope: !1457)
!1457 = distinct !DILexicalBlock(scope: !1455, file: !106, line: 390, column: 17)
!1458 = !DILocation(line: 390, column: 27, scope: !1457)
!1459 = !DILocation(line: 390, column: 43, scope: !1457)
!1460 = !DILocation(line: 390, column: 48, scope: !1457, atomGroup: 13, atomRank: 2)
!1461 = !DILocation(line: 0, scope: !1457)
!1462 = !DILocation(line: 405, column: 9, scope: !1445)
!1463 = !DILocation(line: 383, column: 15, scope: !1445, atomGroup: 449, atomRank: 1)
!1464 = !DILocation(line: 384, column: 15, scope: !1445, atomGroup: 450, atomRank: 1)
!1465 = !DILocation(line: 385, column: 15, scope: !1445, atomGroup: 451, atomRank: 1)
!1466 = !DILocation(line: 386, column: 15, scope: !1445, atomGroup: 452, atomRank: 1)
!1467 = !DILocation(line: 397, column: 13, scope: !1455)
!1468 = !DILocation(line: 398, column: 17, scope: !1469)
!1469 = distinct !DILexicalBlock(scope: !1455, file: !106, line: 398, column: 17)
!1470 = !DILocation(line: 398, column: 27, scope: !1469)
!1471 = !DILocation(line: 398, column: 34, scope: !1469)
!1472 = !DILocation(line: 398, column: 54, scope: !1469)
!1473 = !DILocation(line: 398, column: 71, scope: !1469)
!1474 = !DILocation(line: 398, column: 59, scope: !1469)
!1475 = !DILocation(line: 398, column: 82, scope: !1469, atomGroup: 455, atomRank: 2)
!1476 = !DILocation(line: 398, column: 82, scope: !1469, atomGroup: 455, atomRank: 1)
!1477 = !DILocation(line: 0, scope: !1469)
!1478 = !DILocation(line: 409, column: 15, scope: !1479, atomGroup: 22, atomRank: 1)
!1479 = distinct !DILexicalBlock(scope: !1480, file: !106, line: 408, column: 29)
!1480 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 408, column: 5)
!1481 = distinct !DIAssignID()
!1482 = !DILocation(line: 410, column: 15, scope: !1479, atomGroup: 23, atomRank: 1)
!1483 = distinct !DIAssignID()
!1484 = !DILocation(line: 411, column: 15, scope: !1479, atomGroup: 24, atomRank: 1)
!1485 = distinct !DIAssignID()
!1486 = !DILocation(line: 412, column: 15, scope: !1479, atomGroup: 25, atomRank: 1)
!1487 = distinct !DIAssignID()
!1488 = !DILocation(line: 413, column: 9, scope: !1479)
!1489 = !DILocation(line: 414, column: 9, scope: !1479)
!1490 = !DILocation(line: 415, column: 9, scope: !1479)
!1491 = !DILocation(line: 416, column: 9, scope: !1479)
!1492 = !DILocation(line: 417, column: 9, scope: !1479)
!1493 = !DILocation(line: 409, column: 15, scope: !1479, atomGroup: 459, atomRank: 1)
!1494 = !DILocation(line: 410, column: 15, scope: !1479, atomGroup: 460, atomRank: 1)
!1495 = !DILocation(line: 411, column: 15, scope: !1479, atomGroup: 461, atomRank: 1)
!1496 = !DILocation(line: 412, column: 15, scope: !1479, atomGroup: 462, atomRank: 1)
!1497 = !DILocation(line: 420, column: 15, scope: !1498, atomGroup: 31, atomRank: 1)
!1498 = distinct !DILexicalBlock(scope: !1499, file: !106, line: 419, column: 29)
!1499 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 419, column: 5)
!1500 = distinct !DIAssignID()
!1501 = !DILocation(line: 421, column: 15, scope: !1498, atomGroup: 32, atomRank: 1)
!1502 = distinct !DIAssignID()
!1503 = !DILocation(line: 422, column: 15, scope: !1498, atomGroup: 33, atomRank: 1)
!1504 = distinct !DIAssignID()
!1505 = !DILocation(line: 423, column: 15, scope: !1498, atomGroup: 34, atomRank: 1)
!1506 = distinct !DIAssignID()
!1507 = !DILocation(line: 424, column: 9, scope: !1498)
!1508 = !DILocation(line: 425, column: 9, scope: !1498)
!1509 = !DILocation(line: 426, column: 9, scope: !1498)
!1510 = !DILocation(line: 427, column: 9, scope: !1498)
!1511 = !DILocation(line: 428, column: 9, scope: !1498)
!1512 = !DILocation(line: 420, column: 15, scope: !1498, atomGroup: 465, atomRank: 1)
!1513 = !DILocation(line: 421, column: 15, scope: !1498, atomGroup: 466, atomRank: 1)
!1514 = !DILocation(line: 422, column: 15, scope: !1498, atomGroup: 467, atomRank: 1)
!1515 = !DILocation(line: 423, column: 15, scope: !1498, atomGroup: 468, atomRank: 1)
!1516 = !DILocation(line: 420, column: 15, scope: !1498, atomGroup: 471, atomRank: 1)
!1517 = !DILocation(line: 421, column: 15, scope: !1498, atomGroup: 472, atomRank: 1)
!1518 = !DILocation(line: 422, column: 15, scope: !1498, atomGroup: 473, atomRank: 1)
!1519 = !DILocation(line: 423, column: 15, scope: !1498, atomGroup: 474, atomRank: 1)
!1520 = !DILocation(line: 432, column: 9, scope: !1521)
!1521 = distinct !DILexicalBlock(scope: !1522, file: !106, line: 431, column: 29)
!1522 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 431, column: 5)
!1523 = !DILocation(line: 433, column: 9, scope: !1521)
!1524 = !DILocation(line: 434, column: 39, scope: !1521)
!1525 = !DILocation(line: 434, column: 49, scope: !1521)
!1526 = !DILocation(line: 434, column: 66, scope: !1521)
!1527 = !DILocation(line: 434, column: 87, scope: !1521)
!1528 = !DILocation(line: 434, column: 75, scope: !1521)
!1529 = !DILocation(line: 434, column: 9, scope: !1521)
!1530 = !DILocation(line: 434, column: 70, scope: !1521)
!1531 = !DILocation(line: 436, column: 5, scope: !1351)
!1532 = !DILocation(line: 437, column: 35, scope: !1351)
!1533 = !DILocation(line: 437, column: 45, scope: !1351)
!1534 = !DILocation(line: 437, column: 61, scope: !1351)
!1535 = !DILocation(line: 437, column: 5, scope: !1351)
!1536 = !DILocation(line: 440, column: 9, scope: !1537)
!1537 = distinct !DILexicalBlock(scope: !1538, file: !106, line: 439, column: 29)
!1538 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 439, column: 5)
!1539 = !DILocation(line: 441, column: 9, scope: !1537)
!1540 = !DILocation(line: 449, column: 19, scope: !1541, atomGroup: 50, atomRank: 1)
!1541 = distinct !DILexicalBlock(scope: !1542, file: !106, line: 448, column: 16)
!1542 = distinct !DILexicalBlock(scope: !1537, file: !106, line: 442, column: 13)
!1543 = distinct !DIAssignID()
!1544 = !DILocation(line: 450, column: 22, scope: !1541)
!1545 = !DILocation(line: 450, column: 32, scope: !1541)
!1546 = !DILocation(line: 450, column: 38, scope: !1541)
!1547 = !DILocation(line: 450, column: 59, scope: !1541)
!1548 = !DILocation(line: 450, column: 64, scope: !1541, atomGroup: 51, atomRank: 2)
!1549 = !DILocation(line: 450, column: 19, scope: !1541, atomGroup: 51, atomRank: 1)
!1550 = distinct !DIAssignID()
!1551 = !DILocation(line: 451, column: 19, scope: !1541, atomGroup: 52, atomRank: 1)
!1552 = distinct !DIAssignID()
!1553 = !DILocation(line: 452, column: 27, scope: !1541, atomGroup: 53, atomRank: 2)
!1554 = !DILocation(line: 452, column: 19, scope: !1541, atomGroup: 53, atomRank: 1)
!1555 = distinct !DIAssignID()
!1556 = !DILocation(line: 453, column: 59, scope: !1541)
!1557 = !DILocation(line: 453, column: 43, scope: !1541)
!1558 = !DILocation(line: 453, column: 80, scope: !1541)
!1559 = !DILocation(line: 453, column: 13, scope: !1541)
!1560 = !DILocation(line: 455, column: 9, scope: !1537)
!1561 = !DILocation(line: 443, column: 19, scope: !1562, atomGroup: 482, atomRank: 1)
!1562 = distinct !DILexicalBlock(scope: !1542, file: !106, line: 442, column: 21)
!1563 = distinct !DIAssignID()
!1564 = !DILocation(line: 444, column: 22, scope: !1562)
!1565 = !DILocation(line: 444, column: 32, scope: !1562)
!1566 = !DILocation(line: 444, column: 48, scope: !1562)
!1567 = !DILocation(line: 444, column: 54, scope: !1562)
!1568 = !DILocation(line: 444, column: 59, scope: !1562, atomGroup: 483, atomRank: 2)
!1569 = !DILocation(line: 444, column: 19, scope: !1562, atomGroup: 483, atomRank: 1)
!1570 = distinct !DIAssignID()
!1571 = !DILocation(line: 445, column: 19, scope: !1562, atomGroup: 484, atomRank: 1)
!1572 = distinct !DIAssignID()
!1573 = !DILocation(line: 446, column: 27, scope: !1562, atomGroup: 485, atomRank: 2)
!1574 = !DILocation(line: 446, column: 19, scope: !1562, atomGroup: 485, atomRank: 1)
!1575 = distinct !DIAssignID()
!1576 = !DILocation(line: 447, column: 69, scope: !1562)
!1577 = !DILocation(line: 447, column: 43, scope: !1562)
!1578 = !DILocation(line: 447, column: 75, scope: !1562)
!1579 = !DILocation(line: 447, column: 13, scope: !1562)
!1580 = !DILocation(line: 458, column: 5, scope: !1351)
!1581 = !DILocation(line: 459, column: 37, scope: !1582)
!1582 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 459, column: 9)
!1583 = !DILocation(line: 459, column: 56, scope: !1582)
!1584 = !DILocation(line: 459, column: 61, scope: !1582)
!1585 = !DILocation(line: 459, column: 71, scope: !1582)
!1586 = !DILocation(line: 459, column: 77, scope: !1582)
!1587 = !DILocation(line: 459, column: 9, scope: !1582)
!1588 = !DILocation(line: 459, column: 99, scope: !1582)
!1589 = !DILocation(line: 459, column: 105, scope: !1582, atomGroup: 56, atomRank: 1)
!1590 = !DILocation(line: 0, scope: !1582)
!1591 = distinct !DIAssignID()
!1592 = !DILocation(line: 0, scope: !1377)
!1593 = !DILocation(line: 468, column: 15, scope: !1377, atomGroup: 58, atomRank: 1)
!1594 = distinct !DIAssignID()
!1595 = !DILocation(line: 469, column: 15, scope: !1377, atomGroup: 59, atomRank: 1)
!1596 = distinct !DIAssignID()
!1597 = !DILocation(line: 470, column: 15, scope: !1377, atomGroup: 60, atomRank: 1)
!1598 = distinct !DIAssignID()
!1599 = !DILocation(line: 471, column: 15, scope: !1377, atomGroup: 61, atomRank: 1)
!1600 = distinct !DIAssignID()
!1601 = !DILocation(line: 473, column: 13, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1603, file: !106, line: 472, column: 33)
!1603 = distinct !DILexicalBlock(scope: !1377, file: !106, line: 472, column: 9)
!1604 = !DILocation(line: 474, column: 13, scope: !1602)
!1605 = !DILocation(line: 475, column: 52, scope: !1602)
!1606 = !DILocation(line: 475, column: 62, scope: !1602)
!1607 = !DILocation(line: 475, column: 51, scope: !1602)
!1608 = !DILocation(line: 475, column: 13, scope: !1602)
!1609 = !DILocation(line: 480, column: 21, scope: !1610)
!1610 = distinct !DILexicalBlock(scope: !1611, file: !106, line: 479, column: 29)
!1611 = distinct !DILexicalBlock(scope: !1351, file: !106, line: 479, column: 5)
!1612 = !DILocation(line: 480, column: 31, scope: !1610)
!1613 = !DILocation(line: 480, column: 20, scope: !1610)
!1614 = !DILocation(line: 480, column: 9, scope: !1610)
!1615 = !DILocation(line: 482, column: 5, scope: !1351)
!1616 = !DILocation(line: 483, column: 20, scope: !1351)
!1617 = !DILocation(line: 483, column: 30, scope: !1351)
!1618 = !DILocation(line: 483, column: 48, scope: !1351)
!1619 = !DILocation(line: 483, column: 5, scope: !1351)
!1620 = !DILocation(line: 484, column: 23, scope: !1351)
!1621 = !DILocation(line: 484, column: 33, scope: !1351)
!1622 = !DILocation(line: 484, column: 5, scope: !1351)
!1623 = !DILocation(line: 485, column: 1, scope: !1351)
!1624 = !DILocation(line: 485, column: 1, scope: !1351, atomGroup: 72, atomRank: 1)
!1625 = !DISubprogram(name: "Sprite_DrawPicture", scope: !16, file: !16, line: 93, type: !1626, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1626 = !DISubroutineType(types: !1627)
!1627 = !{null, !284, !5, !5, !5}
!1628 = !DISubprogram(name: "Flash_FindLabel", scope: !16, file: !16, line: 105, type: !1629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1629 = !DISubroutineType(types: !1630)
!1630 = !{null, !1297, !1631, !1631, !1632}
!1631 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!1632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1354, size: 64)
!1633 = !DISubprogram(name: "FlashAnim_Blink", scope: !16, file: !16, line: 110, type: !1634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubroutineType(types: !1635)
!1635 = !{null, !1297, !1632, !1287, !5}
!1636 = !DISubprogram(name: "FlashAnim_Talk", scope: !16, file: !16, line: 111, type: !1634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1637 = !DISubprogram(name: "FlashAnim_ShowNext2", scope: !16, file: !16, line: 112, type: !1638, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1638 = !DISubroutineType(types: !1639)
!1639 = !{null, !1297, !1632, !5}
!1640 = !DISubprogram(name: "sprintf", scope: !16, file: !16, line: 87, type: !1641, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1641 = !DISubroutineType(types: !1642)
!1642 = !{!5, !1631, !1643, null}
!1643 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1644, size: 64)
!1644 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !108)
!1645 = !DISubprogram(name: "Num_Draw", scope: !28, file: !28, line: 202, type: !1646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1646 = !DISubroutineType(types: !1647)
!1647 = !{null, !1297, !1631, !5, !5, !5, !5, !5, !5}
!1648 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !16, file: !16, line: 107, type: !1649, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1649 = !DISubroutineType(types: !1650)
!1650 = !{null, !1297, !1632, !5, !5}
!1651 = !DISubprogram(name: "Flash_ClipSetUv", scope: !16, file: !16, line: 108, type: !1652, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1652 = !DISubroutineType(types: !1653)
!1653 = !{null, !1297, !1632, !1654}
!1654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1360, size: 64)
!1655 = !DISubprogram(name: "Flash_ClipSetTex", scope: !16, file: !16, line: 109, type: !1638, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1656 = !DISubprogram(name: "FlashAnim_Scroll", scope: !16, file: !16, line: 115, type: !1657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1657 = !DISubroutineType(types: !1658)
!1658 = !{null, !1297, !1632, !1654, !1659, !1659, !24, !24}
!1659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!1660 = !DISubprogram(name: "Flash_Draw", scope: !16, file: !16, line: 102, type: !1346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1661 = !DISubprogram(name: "IconWin_Draw", scope: !16, file: !16, line: 124, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1662 = !DISubprogram(name: "MsgWin_SetText", scope: !28, file: !28, line: 209, type: !1349, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1663 = !DISubprogram(name: "MsgWin_Draw", scope: !16, file: !16, line: 118, type: !1664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1664 = !DISubroutineType(types: !1665)
!1665 = !{null, !5, !5, !5}
!1666 = distinct !DISubprogram(name: "HistSel_PlateGoto", scope: !106, file: !106, line: 488, type: !1667, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1669, keyInstructions: true)
!1667 = !DISubroutineType(types: !1668)
!1668 = !{null, !5, !5, !1631}
!1669 = !{!1670, !1671, !1672, !1673, !1674, !1675}
!1670 = !DILocalVariable(name: "idx", arg: 1, scope: !1666, file: !106, line: 488, type: !5)
!1671 = !DILocalVariable(name: "kind", arg: 2, scope: !1666, file: !106, line: 488, type: !5)
!1672 = !DILocalVariable(name: "label", arg: 3, scope: !1666, file: !106, line: 488, type: !1631)
!1673 = !DILocalVariable(name: "ref", scope: !1666, file: !106, line: 489, type: !1354)
!1674 = !DILocalVariable(name: "name", scope: !1666, file: !106, line: 490, type: !1369)
!1675 = !DILocalVariable(name: "flash", scope: !1666, file: !106, line: 491, type: !1375)
!1676 = distinct !DIAssignID()
!1677 = !DILocation(line: 0, scope: !1666)
!1678 = distinct !DIAssignID()
!1679 = !DILocation(line: 489, column: 5, scope: !1666)
!1680 = !DILocation(line: 490, column: 5, scope: !1666)
!1681 = !DILocation(line: 491, column: 38, scope: !1666)
!1682 = !DILocation(line: 491, column: 48, scope: !1666)
!1683 = !DILocation(line: 491, column: 38, scope: !1666, atomGroup: 1, atomRank: 2)
!1684 = !DILocation(line: 493, column: 5, scope: !1666, atomGroup: 2, atomRank: 1)
!1685 = !DILocation(line: 499, column: 9, scope: !1686, atomGroup: 4, atomRank: 1)
!1686 = distinct !DILexicalBlock(scope: !1666, file: !106, line: 493, column: 19)
!1687 = !DILocation(line: 0, scope: !1686)
!1688 = !DILocation(line: 503, column: 21, scope: !1666)
!1689 = !DILocation(line: 503, column: 5, scope: !1666)
!1690 = !DILocation(line: 504, column: 5, scope: !1666)
!1691 = !DILocation(line: 505, column: 1, scope: !1666)
!1692 = !DILocation(line: 505, column: 1, scope: !1666, atomGroup: 6, atomRank: 1)
!1693 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !16, file: !16, line: 106, type: !1694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1694 = !DISubroutineType(types: !1695)
!1695 = !{null, !1297, !1632, !1631}
!1696 = distinct !DISubprogram(name: "HistSel_Update", scope: !106, file: !106, line: 508, type: !272, scopeLine: 508, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1697, keyInstructions: true)
!1697 = !{!1698}
!1698 = !DILocalVariable(name: "i", scope: !1696, file: !106, line: 509, type: !5)
!1699 = !DILocation(line: 511, column: 9, scope: !1700)
!1700 = distinct !DILexicalBlock(scope: !1696, file: !106, line: 511, column: 9)
!1701 = !DILocation(line: 511, column: 19, scope: !1700)
!1702 = !DILocation(line: 511, column: 25, scope: !1700)
!1703 = !DILocation(line: 511, column: 25, scope: !1700, atomGroup: 1, atomRank: 2)
!1704 = !DILocation(line: 511, column: 25, scope: !1700, atomGroup: 1, atomRank: 1)
!1705 = !DILocation(line: 512, column: 23, scope: !1706)
!1706 = distinct !DILexicalBlock(scope: !1707, file: !106, line: 512, column: 13)
!1707 = distinct !DILexicalBlock(scope: !1700, file: !106, line: 511, column: 30)
!1708 = !DILocation(line: 512, column: 39, scope: !1706, atomGroup: 2, atomRank: 1)
!1709 = !DILocation(line: 513, column: 17, scope: !1710)
!1710 = distinct !DILexicalBlock(scope: !1711, file: !106, line: 513, column: 17)
!1711 = distinct !DILexicalBlock(scope: !1706, file: !106, line: 512, column: 69)
!1712 = !DILocation(line: 513, column: 34, scope: !1710, atomGroup: 4, atomRank: 2)
!1713 = !DILocation(line: 521, column: 24, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1715, file: !106, line: 520, column: 29)
!1715 = distinct !DILexicalBlock(scope: !1696, file: !106, line: 520, column: 5)
!1716 = !DILocation(line: 513, column: 34, scope: !1710, atomGroup: 4, atomRank: 1)
!1717 = !DILocation(line: 514, column: 27, scope: !1718)
!1718 = distinct !DILexicalBlock(scope: !1710, file: !106, line: 513, column: 40)
!1719 = !DILocation(line: 514, column: 34, scope: !1718, atomGroup: 5, atomRank: 1)
!1720 = !DILocation(line: 515, column: 39, scope: !1718)
!1721 = !DILocation(line: 515, column: 49, scope: !1718)
!1722 = !DILocation(line: 515, column: 66, scope: !1718)
!1723 = !DILocation(line: 515, column: 73, scope: !1718, atomGroup: 6, atomRank: 2)
!1724 = !DILocation(line: 515, column: 27, scope: !1718)
!1725 = !DILocation(line: 515, column: 37, scope: !1718, atomGroup: 6, atomRank: 1)
!1726 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !1727)
!1727 = distinct !DILocation(line: 516, column: 17, scope: !1718)
!1728 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !1727)
!1729 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !1727, atomGroup: 1, atomRank: 2)
!1730 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !1727, atomGroup: 1, atomRank: 1)
!1731 = !DILocation(line: 0, scope: !279, inlinedAt: !1727)
!1732 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !1727, atomGroup: 11, atomRank: 1)
!1733 = !DILocation(line: 0, scope: !1696)
!1734 = !DILocation(line: 521, column: 34, scope: !1714)
!1735 = !DILocation(line: 521, column: 23, scope: !1714)
!1736 = !DILocation(line: 521, column: 9, scope: !1714)
!1737 = !DILocation(line: 523, column: 9, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1696, file: !106, line: 523, column: 9)
!1739 = !DILocation(line: 523, column: 28, scope: !1738)
!1740 = !DILocation(line: 523, column: 31, scope: !1738)
!1741 = !DILocation(line: 523, column: 31, scope: !1738, atomGroup: 12, atomRank: 2)
!1742 = !DILocation(line: 523, column: 31, scope: !1738, atomGroup: 12, atomRank: 1)
!1743 = !DILocation(line: 524, column: 9, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1738, file: !106, line: 523, column: 36)
!1745 = !DILocation(line: 526, column: 11, scope: !1746)
!1746 = distinct !DILexicalBlock(scope: !1696, file: !106, line: 526, column: 9)
!1747 = !DILocation(line: 525, column: 5, scope: !1744)
!1748 = !DILocation(line: 526, column: 21, scope: !1746)
!1749 = !DILocation(line: 526, column: 9, scope: !1746)
!1750 = !DILocation(line: 526, column: 9, scope: !1746, atomGroup: 13, atomRank: 2)
!1751 = !DILocation(line: 526, column: 9, scope: !1746, atomGroup: 13, atomRank: 1)
!1752 = !DILocation(line: 526, column: 29, scope: !1746, atomGroup: 14, atomRank: 2)
!1753 = !DILocation(line: 526, column: 29, scope: !1746, atomGroup: 14, atomRank: 1)
!1754 = !DILocation(line: 527, column: 9, scope: !1755)
!1755 = distinct !DILexicalBlock(scope: !1746, file: !106, line: 526, column: 36)
!1756 = !DILocation(line: 528, column: 29, scope: !1755)
!1757 = !DILocation(line: 528, column: 44, scope: !1755)
!1758 = !DILocation(line: 528, column: 49, scope: !1755, atomGroup: 15, atomRank: 2)
!1759 = !DILocation(line: 528, column: 9, scope: !1755)
!1760 = !DILocation(line: 528, column: 19, scope: !1755)
!1761 = !DILocation(line: 528, column: 27, scope: !1755, atomGroup: 15, atomRank: 1)
!1762 = !DILocation(line: 529, column: 5, scope: !1755)
!1763 = !DILocation(line: 530, column: 1, scope: !1696, atomGroup: 16, atomRank: 1)
!1764 = !DISubprogram(name: "Voice_GetStat", scope: !16, file: !16, line: 126, type: !1765, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1765 = !DISubroutineType(types: !1766)
!1766 = !{!5, !5}
!1767 = !DISubprogram(name: "Flash_Advance", scope: !16, file: !16, line: 101, type: !1346, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1768 = !DISubprogram(name: "Snd_PlaySe", scope: !16, file: !16, line: 130, type: !1769, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1769 = !DISubroutineType(types: !1770)
!1770 = !{!5, !9, !5}
!1771 = distinct !DISubprogram(name: "HistSel_Input", scope: !106, file: !106, line: 533, type: !1772, scopeLine: 533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1774, keyInstructions: true)
!1772 = !DISubroutineType(types: !1773)
!1773 = !{null, !1287}
!1774 = !{!1775}
!1775 = !DILocalVariable(name: "result", arg: 1, scope: !1771, file: !106, line: 533, type: !1287)
!1776 = distinct !DIAssignID()
!1777 = !DILocation(line: 0, scope: !1666, inlinedAt: !1778)
!1778 = distinct !DILocation(line: 690, column: 13, scope: !1779)
!1779 = distinct !DILexicalBlock(scope: !1780, file: !106, line: 683, column: 44)
!1780 = distinct !DILexicalBlock(scope: !1781, file: !106, line: 683, column: 20)
!1781 = distinct !DILexicalBlock(scope: !1782, file: !106, line: 672, column: 13)
!1782 = distinct !DILexicalBlock(scope: !1771, file: !106, line: 541, column: 30)
!1783 = distinct !DIAssignID()
!1784 = distinct !DIAssignID()
!1785 = !DILocation(line: 0, scope: !1666, inlinedAt: !1786)
!1786 = distinct !DILocation(line: 685, column: 13, scope: !1779)
!1787 = distinct !DIAssignID()
!1788 = distinct !DIAssignID()
!1789 = !DILocation(line: 0, scope: !1666, inlinedAt: !1790)
!1790 = distinct !DILocation(line: 679, column: 13, scope: !1791)
!1791 = distinct !DILexicalBlock(scope: !1781, file: !106, line: 672, column: 37)
!1792 = distinct !DIAssignID()
!1793 = distinct !DIAssignID()
!1794 = !DILocation(line: 0, scope: !1666, inlinedAt: !1795)
!1795 = distinct !DILocation(line: 674, column: 13, scope: !1791)
!1796 = distinct !DIAssignID()
!1797 = distinct !DIAssignID()
!1798 = !DILocation(line: 0, scope: !1666, inlinedAt: !1799)
!1799 = distinct !DILocation(line: 561, column: 13, scope: !1800)
!1800 = distinct !DILexicalBlock(scope: !1801, file: !106, line: 554, column: 44)
!1801 = distinct !DILexicalBlock(scope: !1802, file: !106, line: 554, column: 20)
!1802 = distinct !DILexicalBlock(scope: !1782, file: !106, line: 543, column: 13)
!1803 = distinct !DIAssignID()
!1804 = distinct !DIAssignID()
!1805 = !DILocation(line: 0, scope: !1666, inlinedAt: !1806)
!1806 = distinct !DILocation(line: 556, column: 13, scope: !1800)
!1807 = distinct !DIAssignID()
!1808 = distinct !DIAssignID()
!1809 = !DILocation(line: 0, scope: !1666, inlinedAt: !1810)
!1810 = distinct !DILocation(line: 550, column: 13, scope: !1811)
!1811 = distinct !DILexicalBlock(scope: !1802, file: !106, line: 543, column: 37)
!1812 = distinct !DIAssignID()
!1813 = distinct !DIAssignID()
!1814 = !DILocation(line: 0, scope: !1666, inlinedAt: !1815)
!1815 = distinct !DILocation(line: 545, column: 13, scope: !1811)
!1816 = distinct !DIAssignID()
!1817 = distinct !DIAssignID()
!1818 = !DILocation(line: 0, scope: !1666, inlinedAt: !1819)
!1819 = distinct !DILocation(line: 538, column: 9, scope: !1820)
!1820 = distinct !DILexicalBlock(scope: !1821, file: !106, line: 537, column: 33)
!1821 = distinct !DILexicalBlock(scope: !1771, file: !106, line: 537, column: 9)
!1822 = distinct !DIAssignID()
!1823 = !DILocation(line: 0, scope: !1771)
!1824 = !DILocation(line: 534, column: 11, scope: !1825)
!1825 = distinct !DILexicalBlock(scope: !1771, file: !106, line: 534, column: 9)
!1826 = !DILocation(line: 534, column: 30, scope: !1825)
!1827 = !DILocation(line: 534, column: 36, scope: !1825)
!1828 = !DILocation(line: 534, column: 36, scope: !1825, atomGroup: 1, atomRank: 2)
!1829 = !DILocation(line: 534, column: 9, scope: !1825, atomGroup: 1, atomRank: 1)
!1830 = !DILocation(line: 537, column: 21, scope: !1821)
!1831 = !DILocation(line: 537, column: 27, scope: !1821)
!1832 = !DILocation(line: 537, column: 27, scope: !1821, atomGroup: 3, atomRank: 2)
!1833 = !DILocation(line: 537, column: 9, scope: !1821, atomGroup: 3, atomRank: 1)
!1834 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1819)
!1835 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1819)
!1836 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1819)
!1837 = !DILocation(line: 0, scope: !1686, inlinedAt: !1819)
!1838 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1819)
!1839 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1819)
!1840 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1819)
!1841 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1819)
!1842 = !DILocation(line: 539, column: 9, scope: !1820)
!1843 = !DILocation(line: 539, column: 19, scope: !1820)
!1844 = !DILocation(line: 539, column: 25, scope: !1820)
!1845 = !DILocation(line: 539, column: 25, scope: !1820, atomGroup: 4, atomRank: 2)
!1846 = !DILocation(line: 539, column: 25, scope: !1820, atomGroup: 4, atomRank: 1)
!1847 = !DILocation(line: 541, column: 13, scope: !1771)
!1848 = !DILocation(line: 540, column: 5, scope: !1820)
!1849 = !DILocation(line: 541, column: 23, scope: !1771)
!1850 = !DILocation(line: 541, column: 23, scope: !1771, atomGroup: 5, atomRank: 2)
!1851 = !DILocation(line: 541, column: 5, scope: !1771, atomGroup: 5, atomRank: 1)
!1852 = !DILocation(line: 543, column: 21, scope: !1802)
!1853 = !DILocation(line: 543, column: 32, scope: !1802)
!1854 = !DILocation(line: 543, column: 32, scope: !1802, atomGroup: 6, atomRank: 2)
!1855 = !DILocation(line: 543, column: 32, scope: !1802, atomGroup: 6, atomRank: 1)
!1856 = !DILocation(line: 544, column: 23, scope: !1811)
!1857 = !DILocation(line: 544, column: 28, scope: !1811, atomGroup: 7, atomRank: 1)
!1858 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1815)
!1859 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1815)
!1860 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1815)
!1861 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1815)
!1862 = !DILocation(line: 0, scope: !1686, inlinedAt: !1815)
!1863 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1815)
!1864 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1815)
!1865 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1815)
!1866 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1815)
!1867 = !DILocation(line: 546, column: 13, scope: !1811)
!1868 = !DILocation(line: 546, column: 23, scope: !1811)
!1869 = !DILocation(line: 546, column: 40, scope: !1811)
!1870 = !DILocation(line: 546, column: 46, scope: !1811)
!1871 = !DILocation(line: 546, column: 46, scope: !1811, atomGroup: 8, atomRank: 2)
!1872 = !DILocation(line: 546, column: 46, scope: !1811, atomGroup: 8, atomRank: 1)
!1873 = !DILocation(line: 547, column: 17, scope: !1874)
!1874 = distinct !DILexicalBlock(scope: !1811, file: !106, line: 547, column: 17)
!1875 = !DILocation(line: 547, column: 27, scope: !1874)
!1876 = !DILocation(line: 547, column: 44, scope: !1874)
!1877 = !DILocation(line: 547, column: 51, scope: !1874, atomGroup: 9, atomRank: 2)
!1878 = !DILocation(line: 547, column: 51, scope: !1874, atomGroup: 9, atomRank: 1)
!1879 = !DILocation(line: 548, column: 51, scope: !1880, atomGroup: 10, atomRank: 1)
!1880 = distinct !DILexicalBlock(scope: !1874, file: !106, line: 547, column: 56)
!1881 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1810)
!1882 = !DILocation(line: 549, column: 13, scope: !1880)
!1883 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1810)
!1884 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1810)
!1885 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1810)
!1886 = !DILocation(line: 0, scope: !1686, inlinedAt: !1810)
!1887 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1810)
!1888 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1810)
!1889 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1810)
!1890 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1810)
!1891 = !DILocation(line: 551, column: 35, scope: !1811)
!1892 = !DILocation(line: 551, column: 45, scope: !1811)
!1893 = !DILocation(line: 551, column: 62, scope: !1811)
!1894 = !DILocation(line: 551, column: 69, scope: !1811, atomGroup: 11, atomRank: 2)
!1895 = !DILocation(line: 551, column: 23, scope: !1811)
!1896 = !DILocation(line: 551, column: 33, scope: !1811, atomGroup: 11, atomRank: 1)
!1897 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !1898)
!1898 = distinct !DILocation(line: 552, column: 13, scope: !1811)
!1899 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !1898)
!1900 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !1898, atomGroup: 1, atomRank: 2)
!1901 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !1898, atomGroup: 1, atomRank: 1)
!1902 = !DILocation(line: 0, scope: !279, inlinedAt: !1898)
!1903 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !1898, atomGroup: 11, atomRank: 1)
!1904 = !DILocation(line: 553, column: 13, scope: !1811)
!1905 = !DILocation(line: 554, column: 9, scope: !1811)
!1906 = !DILocation(line: 554, column: 39, scope: !1801)
!1907 = !DILocation(line: 554, column: 39, scope: !1801, atomGroup: 12, atomRank: 2)
!1908 = !DILocation(line: 554, column: 39, scope: !1801, atomGroup: 12, atomRank: 1)
!1909 = !DILocation(line: 555, column: 23, scope: !1800)
!1910 = !DILocation(line: 555, column: 28, scope: !1800, atomGroup: 13, atomRank: 1)
!1911 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1806)
!1912 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1806)
!1913 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1806)
!1914 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1806)
!1915 = !DILocation(line: 0, scope: !1686, inlinedAt: !1806)
!1916 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1806)
!1917 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1806)
!1918 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1806)
!1919 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1806)
!1920 = !DILocation(line: 557, column: 13, scope: !1800)
!1921 = !DILocation(line: 557, column: 23, scope: !1800)
!1922 = !DILocation(line: 557, column: 40, scope: !1800)
!1923 = !DILocation(line: 557, column: 46, scope: !1800)
!1924 = !DILocation(line: 557, column: 46, scope: !1800, atomGroup: 14, atomRank: 2)
!1925 = !DILocation(line: 557, column: 46, scope: !1800, atomGroup: 14, atomRank: 1)
!1926 = !DILocation(line: 558, column: 17, scope: !1927)
!1927 = distinct !DILexicalBlock(scope: !1800, file: !106, line: 558, column: 17)
!1928 = !DILocation(line: 558, column: 27, scope: !1927)
!1929 = !DILocation(line: 558, column: 44, scope: !1927)
!1930 = !DILocation(line: 558, column: 51, scope: !1927, atomGroup: 15, atomRank: 2)
!1931 = !DILocation(line: 558, column: 51, scope: !1927, atomGroup: 15, atomRank: 1)
!1932 = !DILocation(line: 559, column: 51, scope: !1933, atomGroup: 16, atomRank: 1)
!1933 = distinct !DILexicalBlock(scope: !1927, file: !106, line: 558, column: 57)
!1934 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1799)
!1935 = !DILocation(line: 560, column: 13, scope: !1933)
!1936 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1799)
!1937 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1799)
!1938 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1799)
!1939 = !DILocation(line: 0, scope: !1686, inlinedAt: !1799)
!1940 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1799)
!1941 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1799)
!1942 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1799)
!1943 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1799)
!1944 = !DILocation(line: 562, column: 35, scope: !1800)
!1945 = !DILocation(line: 562, column: 45, scope: !1800)
!1946 = !DILocation(line: 562, column: 62, scope: !1800)
!1947 = !DILocation(line: 562, column: 69, scope: !1800, atomGroup: 17, atomRank: 2)
!1948 = !DILocation(line: 562, column: 23, scope: !1800)
!1949 = !DILocation(line: 562, column: 33, scope: !1800, atomGroup: 17, atomRank: 1)
!1950 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !1951)
!1951 = distinct !DILocation(line: 563, column: 13, scope: !1800)
!1952 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !1951)
!1953 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !1951, atomGroup: 1, atomRank: 2)
!1954 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !1951, atomGroup: 1, atomRank: 1)
!1955 = !DILocation(line: 0, scope: !279, inlinedAt: !1951)
!1956 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !1951, atomGroup: 11, atomRank: 1)
!1957 = !DILocation(line: 564, column: 13, scope: !1800)
!1958 = !DILocation(line: 565, column: 9, scope: !1800)
!1959 = !DILocation(line: 565, column: 28, scope: !1960)
!1960 = distinct !DILexicalBlock(scope: !1801, file: !106, line: 565, column: 20)
!1961 = !DILocation(line: 565, column: 40, scope: !1960)
!1962 = !DILocation(line: 565, column: 40, scope: !1960, atomGroup: 18, atomRank: 2)
!1963 = !DILocation(line: 565, column: 40, scope: !1960, atomGroup: 18, atomRank: 1)
!1964 = !DILocation(line: 566, column: 23, scope: !1965)
!1965 = distinct !DILexicalBlock(scope: !1960, file: !106, line: 565, column: 49)
!1966 = !DILocation(line: 566, column: 28, scope: !1965, atomGroup: 19, atomRank: 1)
!1967 = !DILocation(line: 567, column: 13, scope: !1965)
!1968 = !DILocation(line: 568, column: 21, scope: !1965)
!1969 = !DILocation(line: 568, column: 31, scope: !1965)
!1970 = !DILocation(line: 568, column: 48, scope: !1965)
!1971 = !DILocation(line: 568, column: 21, scope: !1965, atomGroup: 20, atomRank: 2)
!1972 = !DILocation(line: 568, column: 13, scope: !1965, atomGroup: 20, atomRank: 1)
!1973 = !DILocation(line: 570, column: 44, scope: !1974)
!1974 = distinct !DILexicalBlock(scope: !1965, file: !106, line: 568, column: 56)
!1975 = !DILocation(line: 570, column: 33, scope: !1974)
!1976 = !DILocation(line: 570, column: 17, scope: !1974)
!1977 = !DILocation(line: 571, column: 49, scope: !1978)
!1978 = distinct !DILexicalBlock(scope: !1974, file: !106, line: 571, column: 21)
!1979 = !DILocation(line: 571, column: 61, scope: !1978)
!1980 = !DILocation(line: 571, column: 68, scope: !1978)
!1981 = !DILocation(line: 571, column: 80, scope: !1978)
!1982 = !DILocation(line: 571, column: 80, scope: !1978, atomGroup: 21, atomRank: 2)
!1983 = !DILocation(line: 571, column: 80, scope: !1978, atomGroup: 21, atomRank: 1)
!1984 = !DILocation(line: 572, column: 80, scope: !1985, atomGroup: 22, atomRank: 2)
!1985 = distinct !DILexicalBlock(scope: !1978, file: !106, line: 571, column: 89)
!1986 = !DILocation(line: 572, column: 80, scope: !1985, atomGroup: 22, atomRank: 1)
!1987 = !DILocation(line: 574, column: 17, scope: !1985)
!1988 = !DILocation(line: 575, column: 43, scope: !1989)
!1989 = distinct !DILexicalBlock(scope: !1978, file: !106, line: 574, column: 24)
!1990 = !DILocation(line: 575, column: 57, scope: !1989, atomGroup: 24, atomRank: 2)
!1991 = !DILocation(line: 0, scope: !1978)
!1992 = !DILocation(line: 579, column: 17, scope: !1974, atomGroup: 26, atomRank: 1)
!1993 = !DILocation(line: 581, column: 44, scope: !1974)
!1994 = !DILocation(line: 581, column: 33, scope: !1974)
!1995 = !DILocation(line: 581, column: 17, scope: !1974)
!1996 = !DILocation(line: 582, column: 67, scope: !1974)
!1997 = !DILocation(line: 582, column: 86, scope: !1974)
!1998 = !DILocation(line: 582, column: 86, scope: !1974, atomGroup: 27, atomRank: 2)
!1999 = !DILocation(line: 582, column: 17, scope: !1974)
!2000 = !DILocation(line: 582, column: 37, scope: !1974, atomGroup: 27, atomRank: 1)
!2001 = !DILocation(line: 583, column: 17, scope: !1974)
!2002 = !DILocation(line: 584, column: 39, scope: !1974)
!2003 = !DILocation(line: 584, column: 59, scope: !1974, atomGroup: 28, atomRank: 2)
!2004 = !DILocation(line: 587, column: 17, scope: !1974, atomGroup: 30, atomRank: 1)
!2005 = !DILocation(line: 0, scope: !1974)
!2006 = !DILocation(line: 589, column: 13, scope: !1965)
!2007 = !DILocation(line: 590, column: 9, scope: !1965)
!2008 = !DILocation(line: 590, column: 40, scope: !2009)
!2009 = distinct !DILexicalBlock(scope: !1960, file: !106, line: 590, column: 20)
!2010 = !DILocation(line: 590, column: 40, scope: !2009, atomGroup: 31, atomRank: 2)
!2011 = !DILocation(line: 590, column: 40, scope: !2009, atomGroup: 31, atomRank: 1)
!2012 = !DILocation(line: 591, column: 23, scope: !2013)
!2013 = distinct !DILexicalBlock(scope: !2009, file: !106, line: 590, column: 49)
!2014 = !DILocation(line: 591, column: 28, scope: !2013, atomGroup: 32, atomRank: 1)
!2015 = !DILocation(line: 592, column: 13, scope: !2013)
!2016 = !DILocation(line: 592, column: 23, scope: !2013)
!2017 = !DILocation(line: 592, column: 30, scope: !2013, atomGroup: 33, atomRank: 1)
!2018 = !DILocation(line: 593, column: 21, scope: !2013, atomGroup: 34, atomRank: 1)
!2019 = !DILocation(line: 594, column: 13, scope: !2013)
!2020 = !DILocation(line: 595, column: 9, scope: !2013)
!2021 = !DILocation(line: 596, column: 13, scope: !2022)
!2022 = distinct !DILexicalBlock(scope: !2009, file: !106, line: 595, column: 16)
!2023 = !DILocation(line: 600, column: 21, scope: !2024)
!2024 = distinct !DILexicalBlock(scope: !1782, file: !106, line: 600, column: 13)
!2025 = !DILocation(line: 600, column: 32, scope: !2024)
!2026 = !DILocation(line: 600, column: 32, scope: !2024, atomGroup: 36, atomRank: 2)
!2027 = !DILocation(line: 600, column: 32, scope: !2024, atomGroup: 36, atomRank: 1)
!2028 = !DILocation(line: 601, column: 23, scope: !2029)
!2029 = distinct !DILexicalBlock(scope: !2024, file: !106, line: 600, column: 37)
!2030 = !DILocation(line: 601, column: 28, scope: !2029, atomGroup: 37, atomRank: 1)
!2031 = !DILocation(line: 602, column: 17, scope: !2032)
!2032 = distinct !DILexicalBlock(scope: !2029, file: !106, line: 602, column: 17)
!2033 = !DILocation(line: 602, column: 27, scope: !2032)
!2034 = !DILocation(line: 602, column: 43, scope: !2032)
!2035 = !DILocation(line: 602, column: 48, scope: !2032, atomGroup: 38, atomRank: 2)
!2036 = !DILocation(line: 602, column: 48, scope: !2032, atomGroup: 38, atomRank: 1)
!2037 = !DILocation(line: 605, column: 40, scope: !2029)
!2038 = !DILocation(line: 605, column: 29, scope: !2029)
!2039 = !DILocation(line: 605, column: 13, scope: !2029)
!2040 = !DILocation(line: 606, column: 32, scope: !2029)
!2041 = !DILocation(line: 606, column: 42, scope: !2029)
!2042 = !DILocation(line: 606, column: 59, scope: !2029)
!2043 = !DILocation(line: 606, column: 66, scope: !2029)
!2044 = !DILocation(line: 606, column: 83, scope: !2029)
!2045 = !DILocation(line: 606, column: 71, scope: !2029, atomGroup: 40, atomRank: 2)
!2046 = !DILocation(line: 606, column: 23, scope: !2029)
!2047 = !DILocation(line: 606, column: 29, scope: !2029, atomGroup: 40, atomRank: 1)
!2048 = !DILocation(line: 607, column: 30, scope: !2029)
!2049 = !DILocation(line: 607, column: 40, scope: !2029)
!2050 = !DILocation(line: 607, column: 57, scope: !2029)
!2051 = !DILocation(line: 607, column: 30, scope: !2029, atomGroup: 41, atomRank: 2)
!2052 = !DILocation(line: 607, column: 23, scope: !2029)
!2053 = !DILocation(line: 607, column: 28, scope: !2029, atomGroup: 41, atomRank: 1)
!2054 = !DILocation(line: 608, column: 13, scope: !2029)
!2055 = !DILocation(line: 608, column: 23, scope: !2029)
!2056 = !DILocation(line: 608, column: 40, scope: !2029)
!2057 = !DILocation(line: 608, column: 46, scope: !2029)
!2058 = !DILocation(line: 608, column: 46, scope: !2029, atomGroup: 42, atomRank: 2)
!2059 = !DILocation(line: 608, column: 46, scope: !2029, atomGroup: 42, atomRank: 1)
!2060 = !DILocation(line: 609, column: 17, scope: !2061)
!2061 = distinct !DILexicalBlock(scope: !2029, file: !106, line: 609, column: 17)
!2062 = !DILocation(line: 609, column: 27, scope: !2061)
!2063 = !DILocation(line: 609, column: 44, scope: !2061)
!2064 = !DILocation(line: 609, column: 51, scope: !2061, atomGroup: 43, atomRank: 2)
!2065 = !DILocation(line: 609, column: 51, scope: !2061, atomGroup: 43, atomRank: 1)
!2066 = !DILocation(line: 610, column: 63, scope: !2067)
!2067 = distinct !DILexicalBlock(scope: !2061, file: !106, line: 609, column: 56)
!2068 = !DILocation(line: 610, column: 73, scope: !2067, atomGroup: 44, atomRank: 2)
!2069 = !DILocation(line: 610, column: 51, scope: !2067, atomGroup: 44, atomRank: 1)
!2070 = !DILocation(line: 612, column: 29, scope: !2029)
!2071 = !DILocation(line: 612, column: 56, scope: !2029)
!2072 = !DILocation(line: 611, column: 13, scope: !2067)
!2073 = !DILocation(line: 612, column: 63, scope: !2029, atomGroup: 45, atomRank: 2)
!2074 = !DILocation(line: 612, column: 23, scope: !2029)
!2075 = !DILocation(line: 612, column: 27, scope: !2029, atomGroup: 45, atomRank: 1)
!2076 = !DILocation(line: 613, column: 17, scope: !2077)
!2077 = distinct !DILexicalBlock(scope: !2029, file: !106, line: 613, column: 17)
!2078 = !DILocation(line: 613, column: 27, scope: !2077)
!2079 = !DILocation(line: 613, column: 31, scope: !2077, atomGroup: 46, atomRank: 2)
!2080 = !DILocation(line: 613, column: 31, scope: !2077, atomGroup: 46, atomRank: 1)
!2081 = !DILocation(line: 614, column: 44, scope: !2082)
!2082 = distinct !DILexicalBlock(scope: !2077, file: !106, line: 613, column: 36)
!2083 = !DILocation(line: 614, column: 31, scope: !2082, atomGroup: 47, atomRank: 2)
!2084 = !DILocation(line: 614, column: 31, scope: !2082, atomGroup: 47, atomRank: 1)
!2085 = !DILocation(line: 615, column: 13, scope: !2082)
!2086 = !DILocation(line: 616, column: 13, scope: !2029)
!2087 = !DILocation(line: 617, column: 13, scope: !2029)
!2088 = !DILocation(line: 618, column: 9, scope: !2029)
!2089 = !DILocation(line: 618, column: 39, scope: !2090)
!2090 = distinct !DILexicalBlock(scope: !2024, file: !106, line: 618, column: 20)
!2091 = !DILocation(line: 618, column: 39, scope: !2090, atomGroup: 48, atomRank: 2)
!2092 = !DILocation(line: 618, column: 39, scope: !2090, atomGroup: 48, atomRank: 1)
!2093 = !DILocation(line: 619, column: 23, scope: !2094)
!2094 = distinct !DILexicalBlock(scope: !2090, file: !106, line: 618, column: 44)
!2095 = !DILocation(line: 619, column: 28, scope: !2094, atomGroup: 49, atomRank: 1)
!2096 = !DILocation(line: 620, column: 17, scope: !2097)
!2097 = distinct !DILexicalBlock(scope: !2094, file: !106, line: 620, column: 17)
!2098 = !DILocation(line: 620, column: 27, scope: !2097)
!2099 = !DILocation(line: 620, column: 44, scope: !2097)
!2100 = !DILocation(line: 620, column: 61, scope: !2097)
!2101 = !DILocation(line: 620, column: 34, scope: !2097)
!2102 = !DILocation(line: 620, column: 68, scope: !2097)
!2103 = !DILocation(line: 620, column: 85, scope: !2097)
!2104 = !DILocation(line: 620, column: 73, scope: !2097)
!2105 = !DILocation(line: 620, column: 96, scope: !2097, atomGroup: 50, atomRank: 2)
!2106 = !DILocation(line: 620, column: 96, scope: !2097, atomGroup: 50, atomRank: 1)
!2107 = !DILocation(line: 623, column: 40, scope: !2094)
!2108 = !DILocation(line: 623, column: 29, scope: !2094)
!2109 = !DILocation(line: 623, column: 13, scope: !2094)
!2110 = !DILocation(line: 624, column: 31, scope: !2094)
!2111 = !DILocation(line: 624, column: 41, scope: !2094)
!2112 = !DILocation(line: 624, column: 41, scope: !2094, atomGroup: 52, atomRank: 2)
!2113 = !DILocation(line: 624, column: 23, scope: !2094)
!2114 = !DILocation(line: 624, column: 29, scope: !2094, atomGroup: 52, atomRank: 1)
!2115 = !DILocation(line: 625, column: 30, scope: !2094)
!2116 = !DILocation(line: 625, column: 40, scope: !2094)
!2117 = !DILocation(line: 625, column: 57, scope: !2094)
!2118 = !DILocation(line: 625, column: 30, scope: !2094, atomGroup: 53, atomRank: 2)
!2119 = !DILocation(line: 625, column: 23, scope: !2094)
!2120 = !DILocation(line: 625, column: 28, scope: !2094, atomGroup: 53, atomRank: 1)
!2121 = !DILocation(line: 626, column: 13, scope: !2094)
!2122 = !DILocation(line: 626, column: 23, scope: !2094)
!2123 = !DILocation(line: 626, column: 40, scope: !2094)
!2124 = !DILocation(line: 626, column: 46, scope: !2094)
!2125 = !DILocation(line: 626, column: 46, scope: !2094, atomGroup: 54, atomRank: 2)
!2126 = !DILocation(line: 626, column: 46, scope: !2094, atomGroup: 54, atomRank: 1)
!2127 = !DILocation(line: 627, column: 17, scope: !2128)
!2128 = distinct !DILexicalBlock(scope: !2094, file: !106, line: 627, column: 17)
!2129 = !DILocation(line: 627, column: 27, scope: !2128)
!2130 = !DILocation(line: 627, column: 44, scope: !2128)
!2131 = !DILocation(line: 627, column: 64, scope: !2128)
!2132 = !DILocation(line: 627, column: 51, scope: !2128, atomGroup: 55, atomRank: 2)
!2133 = !DILocation(line: 627, column: 51, scope: !2128, atomGroup: 55, atomRank: 1)
!2134 = !DILocation(line: 628, column: 51, scope: !2135, atomGroup: 56, atomRank: 1)
!2135 = distinct !DILexicalBlock(scope: !2128, file: !106, line: 627, column: 75)
!2136 = !DILocation(line: 630, column: 29, scope: !2094)
!2137 = !DILocation(line: 630, column: 56, scope: !2094)
!2138 = !DILocation(line: 629, column: 13, scope: !2135)
!2139 = !DILocation(line: 630, column: 63, scope: !2094, atomGroup: 57, atomRank: 2)
!2140 = !DILocation(line: 630, column: 23, scope: !2094)
!2141 = !DILocation(line: 630, column: 27, scope: !2094, atomGroup: 57, atomRank: 1)
!2142 = !DILocation(line: 631, column: 17, scope: !2143)
!2143 = distinct !DILexicalBlock(scope: !2094, file: !106, line: 631, column: 17)
!2144 = !DILocation(line: 631, column: 27, scope: !2143)
!2145 = !DILocation(line: 631, column: 31, scope: !2143, atomGroup: 58, atomRank: 2)
!2146 = !DILocation(line: 631, column: 31, scope: !2143, atomGroup: 58, atomRank: 1)
!2147 = !DILocation(line: 632, column: 44, scope: !2148)
!2148 = distinct !DILexicalBlock(scope: !2143, file: !106, line: 631, column: 36)
!2149 = !DILocation(line: 632, column: 31, scope: !2148, atomGroup: 59, atomRank: 2)
!2150 = !DILocation(line: 632, column: 31, scope: !2148, atomGroup: 59, atomRank: 1)
!2151 = !DILocation(line: 633, column: 13, scope: !2148)
!2152 = !DILocation(line: 634, column: 13, scope: !2094)
!2153 = !DILocation(line: 635, column: 13, scope: !2094)
!2154 = !DILocation(line: 636, column: 9, scope: !2094)
!2155 = !DILocation(line: 636, column: 28, scope: !2156)
!2156 = distinct !DILexicalBlock(scope: !2090, file: !106, line: 636, column: 20)
!2157 = !DILocation(line: 636, column: 40, scope: !2156)
!2158 = !DILocation(line: 636, column: 40, scope: !2156, atomGroup: 60, atomRank: 2)
!2159 = !DILocation(line: 636, column: 40, scope: !2156, atomGroup: 60, atomRank: 1)
!2160 = !DILocation(line: 637, column: 23, scope: !2161)
!2161 = distinct !DILexicalBlock(scope: !2156, file: !106, line: 636, column: 49)
!2162 = !DILocation(line: 637, column: 28, scope: !2161, atomGroup: 61, atomRank: 1)
!2163 = !DILocation(line: 638, column: 21, scope: !2161)
!2164 = !DILocation(line: 638, column: 31, scope: !2161)
!2165 = !DILocation(line: 638, column: 37, scope: !2161)
!2166 = !DILocation(line: 638, column: 21, scope: !2161, atomGroup: 62, atomRank: 2)
!2167 = !DILocation(line: 638, column: 13, scope: !2161, atomGroup: 62, atomRank: 1)
!2168 = !DILocation(line: 640, column: 17, scope: !2169)
!2169 = distinct !DILexicalBlock(scope: !2161, file: !106, line: 638, column: 59)
!2170 = !DILocation(line: 641, column: 17, scope: !2169, atomGroup: 63, atomRank: 1)
!2171 = !DILocation(line: 643, column: 45, scope: !2169)
!2172 = !DILocation(line: 643, column: 17, scope: !2169)
!2173 = !DILocation(line: 643, column: 78, scope: !2169)
!2174 = !DILocation(line: 643, column: 78, scope: !2169, atomGroup: 64, atomRank: 2)
!2175 = !DILocation(line: 643, column: 78, scope: !2169, atomGroup: 64, atomRank: 1)
!2176 = !DILocation(line: 644, column: 25, scope: !2169, atomGroup: 65, atomRank: 1)
!2177 = !DILocation(line: 645, column: 17, scope: !2169)
!2178 = !DILocation(line: 645, column: 27, scope: !2169)
!2179 = !DILocation(line: 645, column: 33, scope: !2169)
!2180 = !DILocation(line: 645, column: 33, scope: !2169, atomGroup: 66, atomRank: 2)
!2181 = !DILocation(line: 645, column: 33, scope: !2169, atomGroup: 66, atomRank: 1)
!2182 = !DILocation(line: 646, column: 17, scope: !2169)
!2183 = !DILocation(line: 646, column: 27, scope: !2169)
!2184 = !DILocation(line: 646, column: 33, scope: !2169)
!2185 = !DILocation(line: 646, column: 33, scope: !2169, atomGroup: 67, atomRank: 2)
!2186 = !DILocation(line: 646, column: 33, scope: !2169, atomGroup: 67, atomRank: 1)
!2187 = !DILocation(line: 647, column: 17, scope: !2169)
!2188 = !DILocation(line: 647, column: 27, scope: !2169)
!2189 = !DILocation(line: 647, column: 33, scope: !2169, atomGroup: 68, atomRank: 1)
!2190 = !DILocation(line: 648, column: 17, scope: !2169)
!2191 = !DILocation(line: 649, column: 17, scope: !2169, atomGroup: 69, atomRank: 1)
!2192 = !DILocation(line: 651, column: 49, scope: !2193)
!2193 = distinct !DILexicalBlock(scope: !2169, file: !106, line: 651, column: 21)
!2194 = !DILocation(line: 651, column: 68, scope: !2193)
!2195 = !DILocation(line: 651, column: 21, scope: !2193)
!2196 = !DILocation(line: 651, column: 111, scope: !2193)
!2197 = !DILocation(line: 651, column: 117, scope: !2193)
!2198 = !DILocation(line: 651, column: 117, scope: !2193, atomGroup: 70, atomRank: 2)
!2199 = !DILocation(line: 651, column: 117, scope: !2193, atomGroup: 70, atomRank: 1)
!2200 = !DILocation(line: 0, scope: !2193)
!2201 = !DILocation(line: 656, column: 17, scope: !2169)
!2202 = !DILocation(line: 657, column: 17, scope: !2169, atomGroup: 73, atomRank: 1)
!2203 = !DILocation(line: 659, column: 40, scope: !2204)
!2204 = distinct !DILexicalBlock(scope: !2156, file: !106, line: 659, column: 20)
!2205 = !DILocation(line: 659, column: 40, scope: !2204, atomGroup: 74, atomRank: 2)
!2206 = !DILocation(line: 659, column: 40, scope: !2204, atomGroup: 74, atomRank: 1)
!2207 = !DILocation(line: 660, column: 23, scope: !2208)
!2208 = distinct !DILexicalBlock(scope: !2204, file: !106, line: 659, column: 49)
!2209 = !DILocation(line: 660, column: 28, scope: !2208, atomGroup: 75, atomRank: 1)
!2210 = !DILocation(line: 661, column: 30, scope: !2208)
!2211 = !DILocation(line: 661, column: 40, scope: !2208)
!2212 = !DILocation(line: 661, column: 29, scope: !2208)
!2213 = !DILocation(line: 661, column: 13, scope: !2208)
!2214 = !DILocation(line: 662, column: 13, scope: !2208)
!2215 = !DILocation(line: 663, column: 35, scope: !2208)
!2216 = !DILocation(line: 663, column: 45, scope: !2208)
!2217 = !DILocation(line: 663, column: 55, scope: !2208, atomGroup: 76, atomRank: 2)
!2218 = !DILocation(line: 663, column: 23, scope: !2208)
!2219 = !DILocation(line: 663, column: 33, scope: !2208, atomGroup: 76, atomRank: 1)
!2220 = !DILocation(line: 664, column: 13, scope: !2208)
!2221 = !DILocation(line: 665, column: 13, scope: !2208)
!2222 = !DILocation(line: 665, column: 23, scope: !2208)
!2223 = !DILocation(line: 665, column: 29, scope: !2208, atomGroup: 77, atomRank: 1)
!2224 = !DILocation(line: 666, column: 13, scope: !2208)
!2225 = !DILocation(line: 667, column: 9, scope: !2208)
!2226 = !DILocation(line: 668, column: 13, scope: !2227)
!2227 = distinct !DILexicalBlock(scope: !2204, file: !106, line: 667, column: 16)
!2228 = !DILocation(line: 672, column: 21, scope: !1781)
!2229 = !DILocation(line: 672, column: 32, scope: !1781)
!2230 = !DILocation(line: 672, column: 32, scope: !1781, atomGroup: 79, atomRank: 2)
!2231 = !DILocation(line: 672, column: 32, scope: !1781, atomGroup: 79, atomRank: 1)
!2232 = !DILocation(line: 673, column: 23, scope: !1791)
!2233 = !DILocation(line: 673, column: 28, scope: !1791, atomGroup: 80, atomRank: 1)
!2234 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1795)
!2235 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1795)
!2236 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1795)
!2237 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1795)
!2238 = !DILocation(line: 0, scope: !1686, inlinedAt: !1795)
!2239 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1795)
!2240 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1795)
!2241 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1795)
!2242 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1795)
!2243 = !DILocation(line: 675, column: 13, scope: !1791)
!2244 = !DILocation(line: 675, column: 23, scope: !1791)
!2245 = !DILocation(line: 675, column: 40, scope: !1791)
!2246 = !DILocation(line: 675, column: 46, scope: !1791)
!2247 = !DILocation(line: 675, column: 46, scope: !1791, atomGroup: 81, atomRank: 2)
!2248 = !DILocation(line: 675, column: 46, scope: !1791, atomGroup: 81, atomRank: 1)
!2249 = !DILocation(line: 676, column: 17, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !1791, file: !106, line: 676, column: 17)
!2251 = !DILocation(line: 676, column: 27, scope: !2250)
!2252 = !DILocation(line: 676, column: 44, scope: !2250)
!2253 = !DILocation(line: 676, column: 51, scope: !2250, atomGroup: 82, atomRank: 2)
!2254 = !DILocation(line: 676, column: 51, scope: !2250, atomGroup: 82, atomRank: 1)
!2255 = !DILocation(line: 677, column: 51, scope: !2256, atomGroup: 83, atomRank: 1)
!2256 = distinct !DILexicalBlock(scope: !2250, file: !106, line: 676, column: 56)
!2257 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1790)
!2258 = !DILocation(line: 678, column: 13, scope: !2256)
!2259 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1790)
!2260 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1790)
!2261 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1790)
!2262 = !DILocation(line: 0, scope: !1686, inlinedAt: !1790)
!2263 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1790)
!2264 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1790)
!2265 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1790)
!2266 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1790)
!2267 = !DILocation(line: 680, column: 35, scope: !1791)
!2268 = !DILocation(line: 680, column: 45, scope: !1791)
!2269 = !DILocation(line: 680, column: 62, scope: !1791)
!2270 = !DILocation(line: 680, column: 69, scope: !1791, atomGroup: 84, atomRank: 2)
!2271 = !DILocation(line: 680, column: 23, scope: !1791)
!2272 = !DILocation(line: 680, column: 33, scope: !1791, atomGroup: 84, atomRank: 1)
!2273 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !2274)
!2274 = distinct !DILocation(line: 681, column: 13, scope: !1791)
!2275 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !2274)
!2276 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !2274, atomGroup: 1, atomRank: 2)
!2277 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !2274, atomGroup: 1, atomRank: 1)
!2278 = !DILocation(line: 0, scope: !279, inlinedAt: !2274)
!2279 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !2274, atomGroup: 11, atomRank: 1)
!2280 = !DILocation(line: 682, column: 13, scope: !1791)
!2281 = !DILocation(line: 683, column: 9, scope: !1791)
!2282 = !DILocation(line: 683, column: 39, scope: !1780)
!2283 = !DILocation(line: 683, column: 39, scope: !1780, atomGroup: 85, atomRank: 2)
!2284 = !DILocation(line: 683, column: 39, scope: !1780, atomGroup: 85, atomRank: 1)
!2285 = !DILocation(line: 684, column: 23, scope: !1779)
!2286 = !DILocation(line: 684, column: 28, scope: !1779, atomGroup: 86, atomRank: 1)
!2287 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1786)
!2288 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1786)
!2289 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1786)
!2290 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1786)
!2291 = !DILocation(line: 0, scope: !1686, inlinedAt: !1786)
!2292 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1786)
!2293 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1786)
!2294 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1786)
!2295 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1786)
!2296 = !DILocation(line: 686, column: 13, scope: !1779)
!2297 = !DILocation(line: 686, column: 23, scope: !1779)
!2298 = !DILocation(line: 686, column: 40, scope: !1779)
!2299 = !DILocation(line: 686, column: 46, scope: !1779)
!2300 = !DILocation(line: 686, column: 46, scope: !1779, atomGroup: 87, atomRank: 2)
!2301 = !DILocation(line: 686, column: 46, scope: !1779, atomGroup: 87, atomRank: 1)
!2302 = !DILocation(line: 687, column: 17, scope: !2303)
!2303 = distinct !DILexicalBlock(scope: !1779, file: !106, line: 687, column: 17)
!2304 = !DILocation(line: 687, column: 27, scope: !2303)
!2305 = !DILocation(line: 687, column: 44, scope: !2303)
!2306 = !DILocation(line: 687, column: 51, scope: !2303, atomGroup: 88, atomRank: 2)
!2307 = !DILocation(line: 687, column: 51, scope: !2303, atomGroup: 88, atomRank: 1)
!2308 = !DILocation(line: 688, column: 51, scope: !2309, atomGroup: 89, atomRank: 1)
!2309 = distinct !DILexicalBlock(scope: !2303, file: !106, line: 687, column: 57)
!2310 = !DILocation(line: 491, column: 38, scope: !1666, inlinedAt: !1778)
!2311 = !DILocation(line: 689, column: 13, scope: !2309)
!2312 = !DILocation(line: 489, column: 5, scope: !1666, inlinedAt: !1778)
!2313 = !DILocation(line: 490, column: 5, scope: !1666, inlinedAt: !1778)
!2314 = !DILocation(line: 491, column: 48, scope: !1666, inlinedAt: !1778)
!2315 = !DILocation(line: 0, scope: !1686, inlinedAt: !1778)
!2316 = !DILocation(line: 503, column: 21, scope: !1666, inlinedAt: !1778)
!2317 = !DILocation(line: 503, column: 5, scope: !1666, inlinedAt: !1778)
!2318 = !DILocation(line: 504, column: 5, scope: !1666, inlinedAt: !1778)
!2319 = !DILocation(line: 505, column: 1, scope: !1666, inlinedAt: !1778)
!2320 = !DILocation(line: 691, column: 35, scope: !1779)
!2321 = !DILocation(line: 691, column: 45, scope: !1779)
!2322 = !DILocation(line: 691, column: 62, scope: !1779)
!2323 = !DILocation(line: 691, column: 69, scope: !1779, atomGroup: 90, atomRank: 2)
!2324 = !DILocation(line: 691, column: 23, scope: !1779)
!2325 = !DILocation(line: 691, column: 33, scope: !1779, atomGroup: 90, atomRank: 1)
!2326 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !2327)
!2327 = distinct !DILocation(line: 692, column: 13, scope: !1779)
!2328 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !2327)
!2329 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !2327, atomGroup: 1, atomRank: 2)
!2330 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !2327, atomGroup: 1, atomRank: 1)
!2331 = !DILocation(line: 0, scope: !279, inlinedAt: !2327)
!2332 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !2327, atomGroup: 11, atomRank: 1)
!2333 = !DILocation(line: 693, column: 13, scope: !1779)
!2334 = !DILocation(line: 694, column: 9, scope: !1779)
!2335 = !DILocation(line: 694, column: 28, scope: !2336)
!2336 = distinct !DILexicalBlock(scope: !1780, file: !106, line: 694, column: 20)
!2337 = !DILocation(line: 694, column: 40, scope: !2336)
!2338 = !DILocation(line: 694, column: 40, scope: !2336, atomGroup: 91, atomRank: 2)
!2339 = !DILocation(line: 694, column: 40, scope: !2336, atomGroup: 91, atomRank: 1)
!2340 = !DILocation(line: 695, column: 23, scope: !2341)
!2341 = distinct !DILexicalBlock(scope: !2336, file: !106, line: 694, column: 49)
!2342 = !DILocation(line: 695, column: 28, scope: !2341, atomGroup: 92, atomRank: 1)
!2343 = !DILocation(line: 696, column: 68, scope: !2341)
!2344 = !DILocation(line: 696, column: 78, scope: !2341)
!2345 = !DILocation(line: 696, column: 95, scope: !2341)
!2346 = !DILocation(line: 696, column: 68, scope: !2341, atomGroup: 93, atomRank: 2)
!2347 = !DILocation(line: 696, column: 41, scope: !2341)
!2348 = !DILocation(line: 696, column: 60, scope: !2341)
!2349 = !DILocation(line: 696, column: 66, scope: !2341, atomGroup: 93, atomRank: 1)
!2350 = !DILocation(line: 697, column: 30, scope: !2341)
!2351 = !DILocation(line: 697, column: 40, scope: !2341)
!2352 = !DILocation(line: 697, column: 29, scope: !2341)
!2353 = !DILocation(line: 697, column: 13, scope: !2341)
!2354 = !DILocation(line: 698, column: 13, scope: !2341)
!2355 = !DILocation(line: 699, column: 13, scope: !2341)
!2356 = !DILocation(line: 700, column: 35, scope: !2341)
!2357 = !DILocation(line: 700, column: 45, scope: !2341)
!2358 = !DILocation(line: 700, column: 55, scope: !2341, atomGroup: 94, atomRank: 2)
!2359 = !DILocation(line: 700, column: 23, scope: !2341)
!2360 = !DILocation(line: 700, column: 33, scope: !2341, atomGroup: 94, atomRank: 1)
!2361 = !DILocation(line: 701, column: 13, scope: !2341)
!2362 = !DILocation(line: 702, column: 13, scope: !2341)
!2363 = !DILocation(line: 702, column: 23, scope: !2341)
!2364 = !DILocation(line: 702, column: 29, scope: !2341, atomGroup: 95, atomRank: 1)
!2365 = !DILocation(line: 703, column: 13, scope: !2341)
!2366 = !DILocation(line: 704, column: 9, scope: !2341)
!2367 = !DILocation(line: 704, column: 40, scope: !2368)
!2368 = distinct !DILexicalBlock(scope: !2336, file: !106, line: 704, column: 20)
!2369 = !DILocation(line: 704, column: 40, scope: !2368, atomGroup: 96, atomRank: 2)
!2370 = !DILocation(line: 704, column: 40, scope: !2368, atomGroup: 96, atomRank: 1)
!2371 = !DILocation(line: 705, column: 23, scope: !2372)
!2372 = distinct !DILexicalBlock(scope: !2368, file: !106, line: 704, column: 49)
!2373 = !DILocation(line: 705, column: 28, scope: !2372, atomGroup: 97, atomRank: 1)
!2374 = !DILocation(line: 706, column: 30, scope: !2372)
!2375 = !DILocation(line: 706, column: 40, scope: !2372)
!2376 = !DILocation(line: 706, column: 29, scope: !2372)
!2377 = !DILocation(line: 706, column: 13, scope: !2372)
!2378 = !DILocation(line: 707, column: 13, scope: !2372)
!2379 = !DILocation(line: 708, column: 13, scope: !2372)
!2380 = !DILocation(line: 709, column: 35, scope: !2372)
!2381 = !DILocation(line: 709, column: 45, scope: !2372)
!2382 = !DILocation(line: 709, column: 55, scope: !2372, atomGroup: 98, atomRank: 2)
!2383 = !DILocation(line: 709, column: 23, scope: !2372)
!2384 = !DILocation(line: 709, column: 33, scope: !2372, atomGroup: 98, atomRank: 1)
!2385 = !DILocation(line: 710, column: 13, scope: !2372)
!2386 = !DILocation(line: 711, column: 13, scope: !2372)
!2387 = !DILocation(line: 711, column: 23, scope: !2372)
!2388 = !DILocation(line: 711, column: 29, scope: !2372, atomGroup: 99, atomRank: 1)
!2389 = !DILocation(line: 712, column: 13, scope: !2372)
!2390 = !DILocation(line: 713, column: 9, scope: !2372)
!2391 = !DILocation(line: 714, column: 13, scope: !2392)
!2392 = distinct !DILexicalBlock(scope: !2368, file: !106, line: 713, column: 16)
!2393 = !DILocation(line: 718, column: 1, scope: !1771, atomGroup: 101, atomRank: 1)
!2394 = !DISubprogram(name: "Flash_GotoLabel", scope: !16, file: !16, line: 104, type: !2395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2395 = !DISubroutineType(types: !2396)
!2396 = !{null, !1297, !1631, !5}
!2397 = distinct !DISubprogram(name: "HistSel_Run", scope: !106, file: !106, line: 722, type: !1765, scopeLine: 722, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2398, keyInstructions: true)
!2398 = !{!2399, !2400}
!2399 = !DILocalVariable(name: "section", arg: 1, scope: !2397, file: !106, line: 722, type: !5)
!2400 = !DILocalVariable(name: "result", scope: !2397, file: !106, line: 723, type: !5)
!2401 = distinct !DIAssignID()
!2402 = !DILocation(line: 0, scope: !2397)
!2403 = !DILocation(line: 723, column: 5, scope: !2397)
!2404 = !DILocation(line: 723, column: 9, scope: !2397, atomGroup: 1, atomRank: 1)
!2405 = distinct !DIAssignID()
!2406 = !DILocation(line: 725, column: 5, scope: !2397)
!2407 = !DILocation(line: 726, column: 5, scope: !2397)
!2408 = !DILocation(line: 727, column: 5, scope: !2397)
!2409 = !DILocation(line: 728, column: 9, scope: !2410)
!2410 = distinct !DILexicalBlock(scope: !2397, file: !106, line: 727, column: 15)
!2411 = !DILocation(line: 729, column: 9, scope: !2410)
!2412 = !DILocation(line: 730, column: 9, scope: !2410)
!2413 = !DILocation(line: 731, column: 9, scope: !2410)
!2414 = !DILocation(line: 732, column: 15, scope: !2415)
!2415 = distinct !DILexicalBlock(scope: !2410, file: !106, line: 732, column: 13)
!2416 = !DILocation(line: 732, column: 26, scope: !2415)
!2417 = !DILocation(line: 732, column: 32, scope: !2415)
!2418 = !DILocation(line: 732, column: 32, scope: !2415, atomGroup: 2, atomRank: 2)
!2419 = !DILocation(line: 732, column: 13, scope: !2415, atomGroup: 2, atomRank: 1)
!2420 = !DILocation(line: 733, column: 13, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2415, file: !106, line: 732, column: 42)
!2422 = !DILocation(line: 734, column: 30, scope: !2421)
!2423 = !DILocation(line: 734, column: 13, scope: !2421)
!2424 = !DILocation(line: 735, column: 9, scope: !2421)
!2425 = !DILocation(line: 736, column: 9, scope: !2410)
!2426 = !DILocation(line: 737, column: 9, scope: !2410)
!2427 = !DILocation(line: 738, column: 9, scope: !2410)
!2428 = !DILocation(line: 739, column: 9, scope: !2410)
!2429 = !DILocation(line: 740, column: 9, scope: !2410)
!2430 = !DILocation(line: 741, column: 13, scope: !2431)
!2431 = distinct !DILexicalBlock(scope: !2410, file: !106, line: 741, column: 13)
!2432 = !DILocation(line: 741, column: 24, scope: !2431)
!2433 = !DILocation(line: 741, column: 30, scope: !2431)
!2434 = !DILocation(line: 741, column: 30, scope: !2431, atomGroup: 3, atomRank: 2)
!2435 = !DILocation(line: 741, column: 30, scope: !2431, atomGroup: 3, atomRank: 1)
!2436 = !DILocation(line: 744, column: 13, scope: !2437)
!2437 = distinct !DILexicalBlock(scope: !2410, file: !106, line: 744, column: 13)
!2438 = !DILocation(line: 744, column: 13, scope: !2437, atomGroup: 5, atomRank: 2)
!2439 = !DILocation(line: 744, column: 13, scope: !2437, atomGroup: 5, atomRank: 1)
!2440 = !DILocation(line: 745, column: 19, scope: !2441)
!2441 = distinct !DILexicalBlock(scope: !2442, file: !106, line: 745, column: 17)
!2442 = distinct !DILexicalBlock(scope: !2437, file: !106, line: 744, column: 35)
!2443 = !DILocation(line: 745, column: 29, scope: !2441)
!2444 = !DILocation(line: 745, column: 35, scope: !2441)
!2445 = !DILocation(line: 745, column: 35, scope: !2441, atomGroup: 6, atomRank: 2)
!2446 = !DILocation(line: 745, column: 40, scope: !2441, atomGroup: 6, atomRank: 1)
!2447 = !DILocation(line: 745, column: 63, scope: !2441)
!2448 = !DILocation(line: 745, column: 69, scope: !2441)
!2449 = !DILocation(line: 745, column: 69, scope: !2441, atomGroup: 7, atomRank: 2)
!2450 = !DILocation(line: 745, column: 40, scope: !2441, atomGroup: 7, atomRank: 1)
!2451 = !DILocation(line: 746, column: 33, scope: !2452, atomGroup: 8, atomRank: 2)
!2452 = distinct !DILexicalBlock(scope: !2441, file: !106, line: 745, column: 75)
!2453 = !DILocation(line: 746, column: 33, scope: !2452, atomGroup: 8, atomRank: 1)
!2454 = !DILocation(line: 747, column: 21, scope: !2455)
!2455 = distinct !DILexicalBlock(scope: !2452, file: !106, line: 747, column: 21)
!2456 = !DILocation(line: 747, column: 31, scope: !2455)
!2457 = !DILocation(line: 747, column: 37, scope: !2455)
!2458 = !DILocation(line: 747, column: 37, scope: !2455, atomGroup: 9, atomRank: 2)
!2459 = !DILocation(line: 747, column: 37, scope: !2455, atomGroup: 9, atomRank: 1)
!2460 = !DILocation(line: 748, column: 31, scope: !2461)
!2461 = distinct !DILexicalBlock(scope: !2455, file: !106, line: 747, column: 45)
!2462 = !DILocation(line: 748, column: 38, scope: !2461, atomGroup: 10, atomRank: 1)
!2463 = !DILocation(line: 749, column: 17, scope: !2461)
!2464 = !DILocation(line: 749, column: 44, scope: !2465)
!2465 = distinct !DILexicalBlock(scope: !2455, file: !106, line: 749, column: 28)
!2466 = !DILocation(line: 749, column: 44, scope: !2465, atomGroup: 11, atomRank: 2)
!2467 = !DILocation(line: 749, column: 44, scope: !2465, atomGroup: 11, atomRank: 1)
!2468 = !DILocation(line: 750, column: 31, scope: !2469)
!2469 = distinct !DILexicalBlock(scope: !2465, file: !106, line: 749, column: 52)
!2470 = !DILocation(line: 750, column: 38, scope: !2469, atomGroup: 12, atomRank: 1)
!2471 = !DILocation(line: 751, column: 17, scope: !2469)
!2472 = !DILocation(line: 751, column: 44, scope: !2473)
!2473 = distinct !DILexicalBlock(scope: !2465, file: !106, line: 751, column: 28)
!2474 = !DILocation(line: 751, column: 44, scope: !2473, atomGroup: 13, atomRank: 2)
!2475 = !DILocation(line: 751, column: 44, scope: !2473, atomGroup: 13, atomRank: 1)
!2476 = !DILocation(line: 752, column: 31, scope: !2477)
!2477 = distinct !DILexicalBlock(scope: !2473, file: !106, line: 751, column: 52)
!2478 = !DILocation(line: 752, column: 38, scope: !2477, atomGroup: 14, atomRank: 1)
!2479 = !DILocation(line: 753, column: 17, scope: !2477)
!2480 = !DILocation(line: 754, column: 48, scope: !2481)
!2481 = distinct !DILexicalBlock(scope: !2473, file: !106, line: 753, column: 24)
!2482 = !DILocation(line: 754, column: 37, scope: !2481)
!2483 = !DILocation(line: 754, column: 21, scope: !2481)
!2484 = !DILocation(line: 755, column: 21, scope: !2481)
!2485 = !DILocation(line: 755, column: 31, scope: !2481)
!2486 = !DILocation(line: 755, column: 37, scope: !2481, atomGroup: 15, atomRank: 1)
!2487 = !DILocation(line: 756, column: 21, scope: !2481)
!2488 = !DILocation(line: 756, column: 31, scope: !2481)
!2489 = !DILocation(line: 756, column: 38, scope: !2481, atomGroup: 16, atomRank: 1)
!2490 = !DILocation(line: 757, column: 43, scope: !2481)
!2491 = !DILocation(line: 757, column: 57, scope: !2481, atomGroup: 17, atomRank: 2)
!2492 = !DILocation(line: 757, column: 21, scope: !2481)
!2493 = !DILocation(line: 757, column: 31, scope: !2481)
!2494 = !DILocation(line: 757, column: 41, scope: !2481, atomGroup: 17, atomRank: 1)
!2495 = !DILocation(line: 18, column: 13, scope: !271, inlinedAt: !2496)
!2496 = distinct !DILocation(line: 758, column: 21, scope: !2481)
!2497 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !2496)
!2498 = !DILocation(line: 18, column: 23, scope: !271, inlinedAt: !2496, atomGroup: 1, atomRank: 2)
!2499 = !DILocation(line: 18, column: 5, scope: !271, inlinedAt: !2496, atomGroup: 1, atomRank: 1)
!2500 = !DILocation(line: 0, scope: !279, inlinedAt: !2496)
!2501 = !DILocation(line: 47, column: 1, scope: !271, inlinedAt: !2496, atomGroup: 11, atomRank: 1)
!2502 = !DILocation(line: 759, column: 21, scope: !2481)
!2503 = !DILocation(line: 763, column: 13, scope: !2504)
!2504 = distinct !DILexicalBlock(scope: !2410, file: !106, line: 763, column: 13)
!2505 = !DILocation(line: 763, column: 13, scope: !2504, atomGroup: 18, atomRank: 2)
!2506 = !DILocation(line: 763, column: 13, scope: !2504, atomGroup: 18, atomRank: 1)
!2507 = !DILocation(line: 764, column: 13, scope: !2508)
!2508 = distinct !DILexicalBlock(scope: !2504, file: !106, line: 763, column: 38)
!2509 = !DILocation(line: 765, column: 13, scope: !2508)
!2510 = !DILocation(line: 766, column: 13, scope: !2508)
!2511 = !DILocation(line: 767, column: 13, scope: !2508, atomGroup: 19, atomRank: 1)
!2512 = !DILocation(line: 769, column: 13, scope: !2513)
!2513 = distinct !DILexicalBlock(scope: !2410, file: !106, line: 769, column: 13)
!2514 = !DILocation(line: 769, column: 13, scope: !2513, atomGroup: 20, atomRank: 2)
!2515 = !DILocation(line: 769, column: 13, scope: !2513, atomGroup: 20, atomRank: 1)
!2516 = !DILocation(line: 772, column: 13, scope: !2517)
!2517 = distinct !DILexicalBlock(scope: !2410, file: !106, line: 772, column: 13)
!2518 = !DILocation(line: 772, column: 23, scope: !2517)
!2519 = !DILocation(line: 772, column: 29, scope: !2517)
!2520 = !DILocation(line: 772, column: 29, scope: !2517, atomGroup: 22, atomRank: 2)
!2521 = !DILocation(line: 772, column: 29, scope: !2517, atomGroup: 22, atomRank: 1)
!2522 = !DILocation(line: 773, column: 29, scope: !2523)
!2523 = distinct !DILexicalBlock(scope: !2524, file: !106, line: 773, column: 17)
!2524 = distinct !DILexicalBlock(scope: !2517, file: !106, line: 772, column: 34)
!2525 = !DILocation(line: 773, column: 17, scope: !2523)
!2526 = !DILocation(line: 773, column: 17, scope: !2523, atomGroup: 23, atomRank: 2)
!2527 = !DILocation(line: 773, column: 17, scope: !2523, atomGroup: 23, atomRank: 1)
!2528 = !DILocation(line: 773, column: 35, scope: !2523, atomGroup: 24, atomRank: 2)
!2529 = !DILocation(line: 773, column: 35, scope: !2523, atomGroup: 24, atomRank: 1)
!2530 = !DILocation(line: 774, column: 21, scope: !2531)
!2531 = distinct !DILexicalBlock(scope: !2532, file: !106, line: 774, column: 21)
!2532 = distinct !DILexicalBlock(scope: !2523, file: !106, line: 773, column: 42)
!2533 = !DILocation(line: 774, column: 28, scope: !2531, atomGroup: 25, atomRank: 2)
!2534 = !DILocation(line: 774, column: 28, scope: !2531, atomGroup: 25, atomRank: 1)
!2535 = !DILocation(line: 775, column: 21, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2531, file: !106, line: 774, column: 34)
!2537 = !DILocation(line: 776, column: 17, scope: !2536)
!2538 = !DILocation(line: 777, column: 21, scope: !2539)
!2539 = distinct !DILexicalBlock(scope: !2531, file: !106, line: 776, column: 24)
!2540 = !DILocation(line: 779, column: 38, scope: !2532)
!2541 = !DILocation(line: 779, column: 48, scope: !2532)
!2542 = !DILocation(line: 779, column: 54, scope: !2532)
!2543 = !DILocation(line: 779, column: 38, scope: !2532, atomGroup: 26, atomRank: 2)
!2544 = !DILocation(line: 779, column: 17, scope: !2532)
!2545 = !DILocation(line: 779, column: 28, scope: !2532)
!2546 = !DILocation(line: 779, column: 36, scope: !2532, atomGroup: 26, atomRank: 1)
!2547 = !DILocation(line: 780, column: 98, scope: !2532)
!2548 = !DILocation(line: 780, column: 117, scope: !2532)
!2549 = !DILocation(line: 780, column: 117, scope: !2532, atomGroup: 27, atomRank: 2)
!2550 = !DILocation(line: 780, column: 50, scope: !2532)
!2551 = !DILocation(line: 780, column: 62, scope: !2532)
!2552 = !DILocation(line: 780, column: 68, scope: !2532, atomGroup: 27, atomRank: 1)
!2553 = !DILocation(line: 781, column: 13, scope: !2532)
!2554 = !DILocation(line: 782, column: 30, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2517, file: !106, line: 782, column: 20)
!2556 = !DILocation(line: 782, column: 37, scope: !2555, atomGroup: 28, atomRank: 2)
!2557 = !DILocation(line: 782, column: 37, scope: !2555, atomGroup: 28, atomRank: 1)
!2558 = !DILocation(line: 783, column: 13, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2555, file: !106, line: 782, column: 43)
!2560 = !DILocation(line: 784, column: 9, scope: !2559)
!2561 = !DILocation(line: 339, column: 5, scope: !1309, inlinedAt: !2562)
!2562 = distinct !DILocation(line: 786, column: 5, scope: !2397)
!2563 = !DILocation(line: 340, column: 5, scope: !1309, inlinedAt: !2562)
!2564 = !DILocation(line: 0, scope: !1309, inlinedAt: !2562)
!2565 = !DILocation(line: 342, column: 24, scope: !1316, inlinedAt: !2562)
!2566 = !DILocation(line: 342, column: 34, scope: !1316, inlinedAt: !2562)
!2567 = !DILocation(line: 342, column: 23, scope: !1316, inlinedAt: !2562)
!2568 = !DILocation(line: 342, column: 9, scope: !1316, inlinedAt: !2562)
!2569 = !DILocation(line: 344, column: 10, scope: !1322, inlinedAt: !2562)
!2570 = !DILocation(line: 344, column: 20, scope: !1322, inlinedAt: !2562)
!2571 = !DILocation(line: 344, column: 25, scope: !1322, inlinedAt: !2562, atomGroup: 6, atomRank: 2)
!2572 = !DILocation(line: 344, column: 25, scope: !1322, inlinedAt: !2562, atomGroup: 6, atomRank: 1)
!2573 = !DILocation(line: 344, column: 43, scope: !1327, inlinedAt: !2562)
!2574 = !DILocation(line: 344, column: 33, scope: !1327, inlinedAt: !2562)
!2575 = !DILocation(line: 344, column: 60, scope: !1327, inlinedAt: !2562)
!2576 = !DILocation(line: 344, column: 70, scope: !1327, inlinedAt: !2562)
!2577 = !DILocation(line: 344, column: 75, scope: !1327, inlinedAt: !2562, atomGroup: 7, atomRank: 1)
!2578 = !DILocation(line: 345, column: 10, scope: !1333, inlinedAt: !2562)
!2579 = !DILocation(line: 344, column: 80, scope: !1327, inlinedAt: !2562)
!2580 = !DILocation(line: 345, column: 20, scope: !1333, inlinedAt: !2562, atomGroup: 8, atomRank: 2)
!2581 = !DILocation(line: 345, column: 20, scope: !1333, inlinedAt: !2562, atomGroup: 8, atomRank: 1)
!2582 = !DILocation(line: 345, column: 38, scope: !1338, inlinedAt: !2562)
!2583 = !DILocation(line: 345, column: 28, scope: !1338, inlinedAt: !2562)
!2584 = !DILocation(line: 345, column: 60, scope: !1338, inlinedAt: !2562, atomGroup: 9, atomRank: 1)
!2585 = !DILocation(line: 345, column: 65, scope: !1338, inlinedAt: !2562)
!2586 = !DILocation(line: 787, column: 5, scope: !2397)
!2587 = !DILocation(line: 788, column: 12, scope: !2397, atomGroup: 30, atomRank: 2)
!2588 = !DILocation(line: 789, column: 1, scope: !2397)
!2589 = !DILocation(line: 788, column: 5, scope: !2397, atomGroup: 30, atomRank: 1)
!2590 = !DISubprogram(name: "ColorFade_StartIn", scope: !16, file: !16, line: 139, type: !2591, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2591 = !DISubroutineType(types: !2592)
!2592 = !{null, !5, !5, !5, !5}
!2593 = !DISubprogram(name: "Gfx_BeginFrame", scope: !16, file: !16, line: 133, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2594 = !DISubprogram(name: "Pad_Update", scope: !2595, file: !2595, line: 145, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2595 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!2596 = !DISubprogram(name: "Snd_Update", scope: !16, file: !16, line: 131, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2597 = !DISubprogram(name: "ColorFade_Update", scope: !16, file: !16, line: 141, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2598 = !DISubprogram(name: "HistGuide_Update", scope: !28, file: !28, line: 218, type: !2599, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2599 = !DISubroutineType(types: !2600)
!2600 = !{null, !2601, !1287}
!2601 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !213, size: 64)
!2602 = !DISubprogram(name: "ColorFade_Draw", scope: !16, file: !16, line: 142, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2603 = !DISubprogram(name: "Gfx_EndFrame", scope: !16, file: !16, line: 134, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2604 = !DISubprogram(name: "Dma_Flush", scope: !16, file: !16, line: 135, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2605 = !DISubprogram(name: "File_Stub264D90", scope: !16, file: !16, line: 137, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2606 = !DISubprogram(name: "ColorFade_IsInDone", scope: !16, file: !16, line: 143, type: !2607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2607 = !DISubroutineType(types: !2608)
!2608 = !{!5}
!2609 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !16, file: !16, line: 145, type: !2607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2610 = !DISubprogram(name: "Voice_FadeOutStep", scope: !16, file: !16, line: 128, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2611 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !16, file: !16, line: 129, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2612 = !DISubprogram(name: "StreamSe_FadeOutStep", scope: !28, file: !28, line: 206, type: !500, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2613 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !16, file: !16, line: 144, type: !2607, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2614 = !DISubprogram(name: "ColorFade_StartOut", scope: !16, file: !16, line: 140, type: !2591, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2615 = !DISubprogram(name: "Dma_ResetBuffers", scope: !16, file: !16, line: 136, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
