; ModuleID = '/src/port/src/plat_modes.c'
source_filename = "/src/port/src/plat_modes.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@Port_ModesName.kNames = internal unnamed_addr constant [4 x ptr] [ptr @.str, ptr @.str.1, ptr @.str.2, ptr @.str.3], align 16, !dbg !0
@.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !28
@.str.1 = private unnamed_addr constant [12 x i8] c"Team Battle\00", align 1, !dbg !33
@.str.2 = private unnamed_addr constant [13 x i8] c"Free-for-All\00", align 1, !dbg !38
@.str.3 = private unnamed_addr constant [9 x i8] c"Training\00", align 1, !dbg !43
@.str.4 = private unnamed_addr constant [12 x i8] c"modes_fight\00", align 1, !dbg !48
@.str.5 = private unnamed_addr constant [13 x i8] c"modes_extras\00", align 1, !dbg !50
@sHint = internal global i32 0, align 4, !dbg !152
@sSet = internal global i32 0, align 4, !dbg !155
@sCursor = internal global i32 0, align 4, !dbg !157
@sPlayers = internal global i32 0, align 4, !dbg !161
@Port_ModesPlayersName.kNames = internal unnamed_addr constant [4 x ptr] [ptr @.str.6, ptr @.str.7, ptr @.str.8, ptr @.str.9], align 16, !dbg !63
@.str.6 = private unnamed_addr constant [9 x i8] c"1 Player\00", align 1, !dbg !52
@.str.7 = private unnamed_addr constant [10 x i8] c"2 Players\00", align 1, !dbg !54
@.str.8 = private unnamed_addr constant [10 x i8] c"3 Players\00", align 1, !dbg !59
@.str.9 = private unnamed_addr constant [10 x i8] c"4 Players\00", align 1, !dbg !61
@sReads = internal unnamed_addr global i32 0, align 4, !dbg !165
@sReady = internal unnamed_addr global i32 0, align 4, !dbg !159
@Port_ModesSheets.said = internal unnamed_addr global i1 false, align 4, !dbg !218
@.str.10 = private unnamed_addr constant [181 x i8] c"bt3: modes: the main menu's entries cannot be given the extra modes' names (its label sheets are not the ones known, or no font of the list can be used): SELECT does nothing there\0A\00", align 1, !dbg !80
@.str.11 = private unnamed_addr constant [63 x i8] c"bt3: modes: the main menu takes input (pad read %u, frame %u)\0A\00", align 1, !dbg !85
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str.12 = private unnamed_addr constant [23 x i8] c"bt3: modes: %s for %s\0A\00", align 1, !dbg !90
@.str.13 = private unnamed_addr constant [60 x i8] c"bt3: modes: the main menu shows %s (pad read %u, frame %u)\0A\00", align 1, !dbg !95
@.str.14 = private unnamed_addr constant [16 x i8] c"the extra modes\00", align 1, !dbg !100
@.str.15 = private unnamed_addr constant [16 x i8] c"its own entries\00", align 1, !dbg !105
@.str.16 = private unnamed_addr constant [41 x i8] c"bt3: modes: %s chosen: to the game's %s\0A\00", align 1, !dbg !107
@.str.17 = private unnamed_addr constant [22 x i8] c"team character select\00", align 1, !dbg !112
@sEntered = internal unnamed_addr global i1 false, align 4, !dbg !219
@.str.18 = private unnamed_addr constant [68 x i8] c"bt3: modes: back at the main menu: fights are the game's own again\0A\00", align 1, !dbg !117
@.str.19 = private unnamed_addr constant [22 x i8] c"bt3: modes: %s fight:\00", align 1, !dbg !122
@.str.20 = private unnamed_addr constant [17 x i8] c"%s side %d (%d):\00", align 1, !dbg !124
@.str.21 = private unnamed_addr constant [2 x i8] c";\00", align 1, !dbg !129
@.str.22 = private unnamed_addr constant [4 x i8] c" %d\00", align 1, !dbg !134
@.str.23 = private unnamed_addr constant [4 x i8] c"%s\0A\00", align 1, !dbg !137
@rp_items = internal global [326 x [3 x [8 x i16]]] zeroinitializer, align 16, !dbg !167
@.str.24 = private unnamed_addr constant [5 x i8] c".dat\00", align 1, !dbg !139
@.str.25 = private unnamed_addr constant [5 x i8] c".tmp\00", align 1, !dbg !145
@.str.26 = private unnamed_addr constant [3 x i8] c"wb\00", align 1, !dbg !147
@rp_level = internal global [326 x [2 x i32]] zeroinitializer, align 16, !dbg !176
@logging.on = internal unnamed_addr global i32 -1, align 4, !dbg !181
@.str.27 = private unnamed_addr constant [14 x i8] c"BT3_MODES_LOG\00", align 1, !dbg !186
@sRowCount = internal unnamed_addr global i32 0, align 4, !dbg !191
@sRows = internal unnamed_addr global [4 x i32] zeroinitializer, align 16, !dbg !193
@rp_loaded = internal unnamed_addr global i1 false, align 4, !dbg !220
@.str.28 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !196
@.str.29 = private unnamed_addr constant [10 x i8] c"BT3_SAVES\00", align 1, !dbg !200
@.str.30 = private unnamed_addr constant [6 x i8] c"saves\00", align 1, !dbg !202
@.str.31 = private unnamed_addr constant [23 x i8] c"%s/roster-presets-v1%s\00", align 1, !dbg !207
@rp_level_loaded = internal unnamed_addr global i1 false, align 4, !dbg !221
@.str.32 = private unnamed_addr constant [24 x i8] c"%s/roster-capacity-v1%s\00", align 1, !dbg !211

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local ptr @Port_ModesName(i32 noundef %0) local_unnamed_addr #0 !dbg !2 {
    #dbg_value(i32 %0, !217, !DIExpression(), !230)
  %2 = add i32 %0, -1, !dbg !231
  %3 = icmp ult i32 %2, 3, !dbg !231
  br i1 %3, label %4, label %8, !dbg !231

4:                                                ; preds = %1
  %5 = zext nneg i32 %0 to i64, !dbg !232
  %6 = getelementptr inbounds nuw ptr, ptr @Port_ModesName.kNames, i64 %5, !dbg !232
  %7 = load ptr, ptr %6, align 8, !dbg !232
  br label %8, !dbg !233

8:                                                ; preds = %1, %4
  %9 = phi ptr [ %7, %4 ], [ @.str, %1 ], !dbg !234
  ret ptr %9, !dbg !235
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 4) i32 @Port_ModesFight() local_unnamed_addr #1 !dbg !236 {
  %1 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 0) #10, !dbg !239
    #dbg_value(i32 %1, !238, !DIExpression(), !240)
  %2 = add i32 %1, -1, !dbg !241
  %3 = icmp ult i32 %2, 3, !dbg !241
  br i1 %3, label %4, label %12, !dbg !241

4:                                                ; preds = %0
  %5 = tail call i32 @Port_NetSession() #10, !dbg !242
  %6 = icmp eq i32 %5, 0, !dbg !245
  br i1 %6, label %7, label %12, !dbg !246

7:                                                ; preds = %4
  %8 = tail call i32 @Port_NetActive() #10, !dbg !247
  %9 = freeze i32 %8, !dbg !248
  %10 = icmp eq i32 %9, 0, !dbg !248
  %11 = select i1 %10, i32 %1, i32 0, !dbg !249
  br label %12, !dbg !249

12:                                               ; preds = %7, %4, %0
  %13 = phi i32 [ 0, %0 ], [ 0, %4 ], [ %11, %7 ], !dbg !250
  ret i32 %13, !dbg !251
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !252 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 15) i32 @Port_ModesCount() local_unnamed_addr #1 !dbg !255 {
  %1 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.5, i32 noundef 0) #10, !dbg !258
    #dbg_value(i32 %1, !257, !DIExpression(), !259)
  %2 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 0) #10, !dbg !260
    #dbg_value(i32 %2, !238, !DIExpression(), !262)
  %3 = add i32 %2, -1, !dbg !263
  %4 = icmp ult i32 %3, 3, !dbg !263
  br i1 %4, label %5, label %15, !dbg !263

5:                                                ; preds = %0
  %6 = tail call i32 @Port_NetSession() #10, !dbg !264
  %7 = icmp eq i32 %6, 0, !dbg !266
  br i1 %7, label %8, label %15, !dbg !267

8:                                                ; preds = %5
  %9 = tail call i32 @Port_NetActive() #10, !dbg !268
  %10 = freeze i32 %9, !dbg !269
  %11 = icmp eq i32 %10, 0, !dbg !269
  br i1 %11, label %12, label %15, !dbg !270

12:                                               ; preds = %8
  %13 = tail call i32 @llvm.smax.i32(i32 %1, i32 0), !dbg !271
  %14 = tail call i32 @llvm.umin.i32(i32 %13, i32 14), !dbg !271
  br label %15, !dbg !272

15:                                               ; preds = %8, %5, %0, %12
  %16 = phi i32 [ %14, %12 ], [ 0, %0 ], [ 0, %5 ], [ 0, %8 ], !dbg !271
  ret i32 %16, !dbg !273
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, argmem: write, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ModesView(ptr noundef writeonly captures(none) initializes((0, 16)) %0) local_unnamed_addr #4 !dbg !274 {
    #dbg_value(ptr %0, !286, !DIExpression(), !287)
  %2 = load volatile i32, ptr @sHint, align 4, !dbg !288
  %3 = icmp sgt i32 %2, 0, !dbg !289
  %4 = zext i1 %3 to i32, !dbg !290
  store i32 %4, ptr %0, align 4, !dbg !291
  %5 = load volatile i32, ptr @sSet, align 4, !dbg !292
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !293
  store i32 %5, ptr %6, align 4, !dbg !294
  %7 = load volatile i32, ptr @sCursor, align 4, !dbg !295
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !296
  store i32 %7, ptr %8, align 4, !dbg !297
  %9 = load volatile i32, ptr @sPlayers, align 4, !dbg !298
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !299
  store i32 %9, ptr %10, align 4, !dbg !300
  ret void, !dbg !301
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local ptr @Port_ModesPlayersName(i32 noundef %0) local_unnamed_addr #0 !dbg !65 {
    #dbg_value(i32 %0, !67, !DIExpression(), !302)
  %2 = add i32 %0, -1, !dbg !303
  %3 = icmp ult i32 %2, 4, !dbg !303
  br i1 %3, label %4, label %9, !dbg !303

4:                                                ; preds = %1
  %5 = zext nneg i32 %0 to i64, !dbg !304
  %6 = getelementptr ptr, ptr @Port_ModesPlayersName.kNames, i64 %5, !dbg !304
  %7 = getelementptr i8, ptr %6, i64 -8, !dbg !304
  %8 = load ptr, ptr %7, align 8, !dbg !304
  br label %9, !dbg !305

9:                                                ; preds = %1, %4
  %10 = phi ptr [ %8, %4 ], [ @.str, %1 ], !dbg !306
  ret ptr %10, !dbg !307
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ModesPad(i32 noundef %0) local_unnamed_addr #5 !dbg !308 {
    #dbg_value(i32 %0, !312, !DIExpression(), !313)
  %2 = icmp eq i32 %0, 0, !dbg !314
  br i1 %2, label %3, label %11, !dbg !316

3:                                                ; preds = %1
  %4 = load i32, ptr @sReads, align 4, !dbg !317
  %5 = add i32 %4, 1, !dbg !319
  store i32 %5, ptr @sReads, align 4, !dbg !320
  %6 = load volatile i32, ptr @sHint, align 4, !dbg !321
  %7 = icmp sgt i32 %6, 0, !dbg !323
  br i1 %7, label %8, label %11, !dbg !324

8:                                                ; preds = %3
  %9 = load volatile i32, ptr @sHint, align 4, !dbg !325
  %10 = add nsw i32 %9, -1, !dbg !327
  store volatile i32 %10, ptr @sHint, align 4, !dbg !328
  br label %11, !dbg !329

11:                                               ; preds = %3, %8, %1
  ret void, !dbg !330
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ModesSheets(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !74 {
    #dbg_value(i32 %0, !78, !DIExpression(), !331)
    #dbg_value(i32 %1, !79, !DIExpression(), !331)
  store volatile i32 0, ptr @sSet, align 4, !dbg !332
  %3 = tail call i32 @MenuText_RelabelSheets(i32 noundef %0, i32 noundef %1) #10, !dbg !333
  store i32 %3, ptr @sReady, align 4, !dbg !334
  %4 = icmp ne i32 %3, 0, !dbg !335
  %5 = load i1, ptr @Port_ModesSheets.said, align 4
  %6 = select i1 %4, i1 true, i1 %5, !dbg !337
  br i1 %6, label %9, label %7, !dbg !337

7:                                                ; preds = %2
  store i1 true, ptr @Port_ModesSheets.said, align 4, !dbg !338
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !342
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef @.str.10) #11, !dbg !343
  br label %9, !dbg !344

9:                                                ; preds = %7, %2
  ret void, !dbg !345
}

; Function Attrs: noimplicitfloat
declare !dbg !346 dso_local i32 @MenuText_RelabelSheets(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #6 !dbg !349 {
  %3 = alloca ptr, align 8, !DIAssignID !372
    #dbg_assign(i1 poison, !370, !DIExpression(), !372, ptr %3, !DIExpression(), !373)
    #dbg_value(ptr %0, !367, !DIExpression(), !373)
    #dbg_value(ptr %1, !368, !DIExpression(), !373)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !374
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !375
  %4 = load ptr, ptr %3, align 8, !dbg !376
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #10, !dbg !377
    #dbg_value(i32 %5, !369, !DIExpression(), !373)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !378
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !379
  ret void, !dbg !380
}

; Function Attrs: noimplicitfloat
declare !dbg !381 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ModesMenu() local_unnamed_addr #1 !dbg !384 {
  %1 = load i32, ptr @sReady, align 4, !dbg !385
  %2 = icmp eq i32 %1, 0, !dbg !387
  br i1 %2, label %27, label %3, !dbg !388

3:                                                ; preds = %0
  %4 = tail call i32 @Port_NetSession() #10, !dbg !389
  %5 = icmp eq i32 %4, 0, !dbg !391
  br i1 %5, label %6, label %27, !dbg !392

6:                                                ; preds = %3
  %7 = tail call i32 @Port_NetActive() #10, !dbg !393
  %8 = icmp eq i32 %7, 0, !dbg !394
  br i1 %8, label %9, label %27, !dbg !395

9:                                                ; preds = %6
  %10 = load volatile i32, ptr @sHint, align 4, !dbg !396
  %11 = icmp eq i32 %10, 0, !dbg !398
  br i1 %11, label %12, label %26, !dbg !399

12:                                               ; preds = %9
  %13 = load i32, ptr @logging.on, align 4, !dbg !400
  %14 = icmp slt i32 %13, 0, !dbg !403
  br i1 %14, label %15, label %19, !dbg !404

15:                                               ; preds = %12
  %16 = tail call ptr @getenv(ptr noundef nonnull @.str.27) #10, !dbg !405
  %17 = icmp ne ptr %16, null, !dbg !407
  %18 = zext i1 %17 to i32, !dbg !408
  store i32 %18, ptr @logging.on, align 4, !dbg !409
  br label %19, !dbg !410

19:                                               ; preds = %12, %15
  %20 = phi i32 [ %18, %15 ], [ %13, %12 ], !dbg !411
  %21 = icmp eq i32 %20, 0, !dbg !412
  br i1 %21, label %26, label %22, !dbg !413

22:                                               ; preds = %19
  %23 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !414
  %24 = load i32, ptr @sReads, align 4, !dbg !416
  %25 = load i32, ptr @gGsFrame, align 4, !dbg !417
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %23, ptr noundef @.str.11, i32 noundef %24, i32 noundef %25) #11, !dbg !418
  br label %26, !dbg !419

26:                                               ; preds = %22, %19, %9
  store volatile i32 3, ptr @sHint, align 4, !dbg !420
  br label %27, !dbg !421

27:                                               ; preds = %3, %0, %6, %26
  %28 = phi i32 [ 1, %26 ], [ 0, %6 ], [ 0, %0 ], [ 0, %3 ], !dbg !422
  ret i32 %28, !dbg !423
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ModesShowPlayers(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #1 !dbg !424 {
    #dbg_value(ptr %0, !430, !DIExpression(), !431)
    #dbg_value(ptr %0, !432, !DIExpression(), !440)
    #dbg_value(i32 4, !437, !DIExpression(), !440)
    #dbg_value(i32 1, !438, !DIExpression(), !440)
    #dbg_value(i32 0, !439, !DIExpression(), !440)
  %2 = load i32, ptr @sRowCount, align 4, !dbg !442
  %3 = icmp sgt i32 %2, 0, !dbg !445
  br i1 %3, label %4, label %12, !dbg !446

4:                                                ; preds = %1, %4
  %5 = phi i64 [ %8, %4 ], [ 0, %1 ]
    #dbg_value(i64 %5, !439, !DIExpression(), !440)
  %6 = getelementptr inbounds nuw i32, ptr @sRows, i64 %5, !dbg !447
  %7 = load i32, ptr %6, align 4, !dbg !447
  tail call void @MenuText_Relabel(i32 noundef %7, ptr noundef null) #10, !dbg !449
  %8 = add nuw nsw i64 %5, 1, !dbg !450
    #dbg_value(i64 %8, !439, !DIExpression(), !440)
  %9 = load i32, ptr @sRowCount, align 4, !dbg !442
  %10 = sext i32 %9 to i64, !dbg !451
  %11 = icmp slt i64 %8, %10, !dbg !451
  br i1 %11, label %4, label %12, !dbg !452, !llvm.loop !453

12:                                               ; preds = %4, %1
  store i32 0, ptr @sRowCount, align 4, !dbg !456
  %13 = icmp ne ptr %0, null, !dbg !457
  %14 = zext i1 %13 to i32, !dbg !458
  store volatile i32 %14, ptr @sSet, align 4, !dbg !459
  store volatile i32 %14, ptr @sPlayers, align 4, !dbg !460
  store volatile i32 0, ptr @sCursor, align 4, !dbg !461
    #dbg_value(i32 0, !439, !DIExpression(), !440)
  br i1 %13, label %15, label %35, !dbg !462

15:                                               ; preds = %12
    #dbg_value(i64 0, !439, !DIExpression(), !440)
  %16 = load i32, ptr %0, align 4, !dbg !465
  store i32 1, ptr @sRowCount, align 4, !dbg !467
  store i32 %16, ptr @sRows, align 16, !dbg !468
  tail call void @MenuText_Relabel(i32 noundef %16, ptr noundef nonnull @.str.6) #10, !dbg !469
    #dbg_value(i64 1, !439, !DIExpression(), !440)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !470
  %18 = load i32, ptr %17, align 4, !dbg !471
  %19 = load i32, ptr @sRowCount, align 4, !dbg !472
  %20 = add nsw i32 %19, 1, !dbg !473
  store i32 %20, ptr @sRowCount, align 4, !dbg !474
  %21 = sext i32 %19 to i64, !dbg !475
  %22 = getelementptr inbounds i32, ptr @sRows, i64 %21, !dbg !475
  store i32 %18, ptr %22, align 4, !dbg !476
  tail call void @MenuText_Relabel(i32 noundef %18, ptr noundef nonnull @.str.7) #10, !dbg !469
    #dbg_value(i64 2, !439, !DIExpression(), !440)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !470
  %24 = load i32, ptr %23, align 4, !dbg !477
  %25 = load i32, ptr @sRowCount, align 4, !dbg !472
  %26 = add nsw i32 %25, 1, !dbg !478
  store i32 %26, ptr @sRowCount, align 4, !dbg !479
  %27 = sext i32 %25 to i64, !dbg !475
  %28 = getelementptr inbounds i32, ptr @sRows, i64 %27, !dbg !475
  store i32 %24, ptr %28, align 4, !dbg !480
  tail call void @MenuText_Relabel(i32 noundef %24, ptr noundef nonnull @.str.8) #10, !dbg !469
    #dbg_value(i64 3, !439, !DIExpression(), !440)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !470
  %30 = load i32, ptr %29, align 4, !dbg !481
  %31 = load i32, ptr @sRowCount, align 4, !dbg !472
  %32 = add nsw i32 %31, 1, !dbg !482
  store i32 %32, ptr @sRowCount, align 4, !dbg !483
  %33 = sext i32 %31 to i64, !dbg !475
  %34 = getelementptr inbounds i32, ptr @sRows, i64 %33, !dbg !475
  store i32 %30, ptr %34, align 4, !dbg !484
  tail call void @MenuText_Relabel(i32 noundef %30, ptr noundef nonnull @.str.9) #10, !dbg !469
    #dbg_value(i64 4, !439, !DIExpression(), !440)
  br label %35, !dbg !485

35:                                               ; preds = %15, %12
  ret void, !dbg !485
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 41) i32 @Port_ModesChoosePlayers(i32 noundef %0, i32 noundef %1) local_unnamed_addr #1 !dbg !486 {
    #dbg_value(i32 %0, !490, !DIExpression(), !492)
    #dbg_value(i32 %1, !491, !DIExpression(), !492)
  tail call void @Port_ModSelectPlayers(i32 noundef %1) #10, !dbg !493
  %3 = tail call i32 @llvm.smax.i32(i32 %1, i32 2), !dbg !494
  tail call void @Port_LocalPlayersMatchSet(i32 noundef %3) #10, !dbg !495
  %4 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !496
    #dbg_value(i32 %0, !217, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !497)
  %5 = icmp ult i32 %0, 3, !dbg !499
  br i1 %5, label %6, label %11, !dbg !499

6:                                                ; preds = %2
    #dbg_value(i32 %0, !217, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !497)
  %7 = zext nneg i32 %0 to i64, !dbg !500
  %8 = getelementptr ptr, ptr @Port_ModesName.kNames, i64 %7, !dbg !500
  %9 = getelementptr i8, ptr %8, i64 8, !dbg !500
  %10 = load ptr, ptr %9, align 8, !dbg !500
  br label %11, !dbg !501

11:                                               ; preds = %2, %6
  %12 = phi ptr [ %10, %6 ], [ @.str, %2 ], !dbg !502
    #dbg_value(i32 %1, !67, !DIExpression(), !503)
  %13 = add i32 %1, -1, !dbg !505
  %14 = icmp ult i32 %13, 4, !dbg !505
  br i1 %14, label %15, label %20, !dbg !505

15:                                               ; preds = %11
  %16 = zext nneg i32 %1 to i64, !dbg !506
  %17 = getelementptr ptr, ptr @Port_ModesPlayersName.kNames, i64 %16, !dbg !506
  %18 = getelementptr i8, ptr %17, i64 -8, !dbg !506
  %19 = load ptr, ptr %18, align 8, !dbg !506
  br label %20, !dbg !507

20:                                               ; preds = %11, %15
  %21 = phi ptr [ %19, %15 ], [ @.str, %11 ], !dbg !508
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %4, ptr noundef @.str.12, ptr noundef %12, ptr noundef %21) #11, !dbg !509
  %22 = tail call i32 @Port_ModesChoose(i32 noundef %0) #11, !dbg !510
  ret i32 %22, !dbg !511
}

; Function Attrs: noimplicitfloat
declare !dbg !512 dso_local void @Port_ModSelectPlayers(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !514 dso_local void @Port_LocalPlayersMatchSet(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 41) i32 @Port_ModesChoose(i32 noundef %0) local_unnamed_addr #1 !dbg !515 {
    #dbg_value(i32 %0, !519, !DIExpression(), !521)
  %2 = add nsw i32 %0, 1, !dbg !522
    #dbg_value(i32 %2, !520, !DIExpression(), !521)
  %3 = icmp ugt i32 %0, 2, !dbg !523
  br i1 %3, label %17, label %4, !dbg !523

4:                                                ; preds = %1
  %5 = tail call i32 @Port_NetSession() #10, !dbg !525
  %6 = icmp eq i32 %5, 0, !dbg !527
  br i1 %6, label %7, label %17, !dbg !528

7:                                                ; preds = %4
  %8 = tail call i32 @Port_NetActive() #10, !dbg !529
  %9 = icmp eq i32 %8, 0, !dbg !530
  br i1 %9, label %10, label %17, !dbg !531

10:                                               ; preds = %7
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.4, i32 noundef %2) #10, !dbg !532
  %11 = icmp eq i32 %2, 3, !dbg !533
  %12 = zext i1 %11 to i32, !dbg !534
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.5, i32 noundef %12) #10, !dbg !535
  tail call void @Port_SettingsWrite() #10, !dbg !536
  %13 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !537
    #dbg_value(i32 %2, !217, !DIExpression(), !538)
  %14 = zext nneg i32 %2 to i64, !dbg !540
  %15 = getelementptr inbounds nuw ptr, ptr @Port_ModesName.kNames, i64 %14, !dbg !540
  %16 = load ptr, ptr %15, align 8, !dbg !540
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %13, ptr noundef @.str.16, ptr noundef %16, ptr noundef nonnull @.str.17) #11, !dbg !541
  store i1 true, ptr @sEntered, align 4, !dbg !542
  br label %17, !dbg !543

17:                                               ; preds = %4, %1, %7, %10
  %18 = phi i32 [ 40, %10 ], [ 0, %7 ], [ 0, %1 ], [ 0, %4 ], !dbg !521
  ret i32 %18, !dbg !544
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ModesShow(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #1 !dbg !545 {
    #dbg_value(ptr %0, !547, !DIExpression(), !548)
    #dbg_value(ptr %0, !432, !DIExpression(), !549)
    #dbg_value(i32 3, !437, !DIExpression(), !549)
    #dbg_value(i32 0, !438, !DIExpression(), !549)
    #dbg_value(i32 0, !439, !DIExpression(), !549)
  %2 = load i32, ptr @sRowCount, align 4, !dbg !551
  %3 = icmp sgt i32 %2, 0, !dbg !552
  br i1 %3, label %4, label %12, !dbg !553

4:                                                ; preds = %1, %4
  %5 = phi i64 [ %8, %4 ], [ 0, %1 ]
    #dbg_value(i64 %5, !439, !DIExpression(), !549)
  %6 = getelementptr inbounds nuw i32, ptr @sRows, i64 %5, !dbg !554
  %7 = load i32, ptr %6, align 4, !dbg !554
  tail call void @MenuText_Relabel(i32 noundef %7, ptr noundef null) #10, !dbg !555
  %8 = add nuw nsw i64 %5, 1, !dbg !556
    #dbg_value(i64 %8, !439, !DIExpression(), !549)
  %9 = load i32, ptr @sRowCount, align 4, !dbg !551
  %10 = sext i32 %9 to i64, !dbg !557
  %11 = icmp slt i64 %8, %10, !dbg !557
  br i1 %11, label %4, label %12, !dbg !558, !llvm.loop !559

12:                                               ; preds = %4, %1
  store i32 0, ptr @sRowCount, align 4, !dbg !562
  %13 = icmp ne ptr %0, null, !dbg !563
  %14 = zext i1 %13 to i32, !dbg !564
  store volatile i32 %14, ptr @sSet, align 4, !dbg !565
  store volatile i32 0, ptr @sPlayers, align 4, !dbg !566
  store volatile i32 0, ptr @sCursor, align 4, !dbg !567
    #dbg_value(i32 0, !439, !DIExpression(), !549)
  br i1 %13, label %15, label %29, !dbg !568

15:                                               ; preds = %12
    #dbg_value(i64 0, !439, !DIExpression(), !549)
  %16 = load i32, ptr %0, align 4, !dbg !569
  store i32 1, ptr @sRowCount, align 4, !dbg !570
  store i32 %16, ptr @sRows, align 16, !dbg !571
  tail call void @MenuText_Relabel(i32 noundef %16, ptr noundef nonnull @.str.1) #10, !dbg !572
    #dbg_value(i64 1, !439, !DIExpression(), !549)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !573
  %18 = load i32, ptr %17, align 4, !dbg !574
  %19 = load i32, ptr @sRowCount, align 4, !dbg !575
  %20 = add nsw i32 %19, 1, !dbg !576
  store i32 %20, ptr @sRowCount, align 4, !dbg !577
  %21 = sext i32 %19 to i64, !dbg !578
  %22 = getelementptr inbounds i32, ptr @sRows, i64 %21, !dbg !578
  store i32 %18, ptr %22, align 4, !dbg !579
  tail call void @MenuText_Relabel(i32 noundef %18, ptr noundef nonnull @.str.2) #10, !dbg !572
    #dbg_value(i64 2, !439, !DIExpression(), !549)
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !573
  %24 = load i32, ptr %23, align 4, !dbg !580
  %25 = load i32, ptr @sRowCount, align 4, !dbg !575
  %26 = add nsw i32 %25, 1, !dbg !581
  store i32 %26, ptr @sRowCount, align 4, !dbg !582
  %27 = sext i32 %25 to i64, !dbg !578
  %28 = getelementptr inbounds i32, ptr @sRows, i64 %27, !dbg !578
  store i32 %24, ptr %28, align 4, !dbg !583
  tail call void @MenuText_Relabel(i32 noundef %24, ptr noundef nonnull @.str.3) #10, !dbg !572
    #dbg_value(i64 3, !439, !DIExpression(), !549)
  br label %29, !dbg !584

29:                                               ; preds = %15, %12
  %30 = load i32, ptr @logging.on, align 4, !dbg !584
  %31 = icmp slt i32 %30, 0, !dbg !587
  br i1 %31, label %32, label %36, !dbg !588

32:                                               ; preds = %29
  %33 = tail call ptr @getenv(ptr noundef nonnull @.str.27) #10, !dbg !589
  %34 = icmp ne ptr %33, null, !dbg !590
  %35 = zext i1 %34 to i32, !dbg !591
  store i32 %35, ptr @logging.on, align 4, !dbg !592
  br label %36, !dbg !593

36:                                               ; preds = %29, %32
  %37 = phi i32 [ %35, %32 ], [ %30, %29 ], !dbg !594
  %38 = icmp eq i32 %37, 0, !dbg !595
  br i1 %38, label %46, label %39, !dbg !596

39:                                               ; preds = %36
  %40 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !597
  %41 = load volatile i32, ptr @sSet, align 4, !dbg !599
  %42 = icmp eq i32 %41, 0, !dbg !599
  %43 = select i1 %42, ptr @.str.15, ptr @.str.14, !dbg !599
  %44 = load i32, ptr @sReads, align 4, !dbg !600
  %45 = load i32, ptr @gGsFrame, align 4, !dbg !601
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %40, ptr noundef @.str.13, ptr noundef nonnull %43, i32 noundef %44, i32 noundef %45) #11, !dbg !602
  br label %46, !dbg !603

46:                                               ; preds = %39, %36
  ret void, !dbg !604
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ModesCursor(i32 noundef %0) local_unnamed_addr #5 !dbg !605 {
    #dbg_value(i32 %0, !607, !DIExpression(), !608)
  store volatile i32 %0, ptr @sCursor, align 4, !dbg !609
  ret void, !dbg !610
}

; Function Attrs: noimplicitfloat
declare !dbg !611 dso_local void @Port_SettingSave(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !614 dso_local void @Port_SettingsWrite() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 41) i32 @Port_ModesLeave() local_unnamed_addr #1 !dbg !617 {
  %1 = load i1, ptr @sEntered, align 4, !dbg !620
    #dbg_value(i32 poison, !619, !DIExpression(), !621)
  store i1 false, ptr @sEntered, align 4, !dbg !622
  tail call void @Port_ModSelectClear() #10, !dbg !623
  tail call void @Port_ScenarioClear() #10, !dbg !624
  tail call void @Port_CoopReset() #10, !dbg !625
  tail call void @Port_LocalPlayersMatchSet(i32 noundef 0) #10, !dbg !626
  %2 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 0) #10, !dbg !627
  %3 = icmp eq i32 %2, 0, !dbg !629
  br i1 %3, label %4, label %7, !dbg !630

4:                                                ; preds = %0
  %5 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.5, i32 noundef 0) #10, !dbg !631
  %6 = icmp eq i32 %5, 0, !dbg !632
  br i1 %6, label %9, label %7, !dbg !633

7:                                                ; preds = %4, %0
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.4, i32 noundef 0) #10, !dbg !634
  tail call void @Port_SettingSave(ptr noundef nonnull @.str.5, i32 noundef 0) #10, !dbg !636
  tail call void @Port_SettingsWrite() #10, !dbg !637
  %8 = tail call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !638
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %8, ptr noundef @.str.18) #11, !dbg !639
  br label %9, !dbg !640

9:                                                ; preds = %7, %4
  %10 = select i1 %1, i32 40, i32 0, !dbg !620
    #dbg_value(i32 %10, !619, !DIExpression(), !621)
  ret i32 %10, !dbg !641
}

; Function Attrs: noimplicitfloat
declare !dbg !642 dso_local void @Port_ModSelectClear() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !643 dso_local void @Port_ScenarioClear() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local void @Port_CoopReset() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ModesFightLog() local_unnamed_addr #1 !dbg !647 {
  %1 = alloca [256 x i8], align 16, !DIAssignID !658
    #dbg_assign(i1 poison, !649, !DIExpression(), !658, ptr %1, !DIExpression(), !659)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !660
  %2 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 0) #10, !dbg !661
    #dbg_value(i32 %2, !238, !DIExpression(), !663)
  %3 = add i32 %2, -1, !dbg !664
  %4 = icmp ult i32 %3, 3, !dbg !664
  br i1 %4, label %5, label %72, !dbg !664

5:                                                ; preds = %0
  %6 = tail call i32 @Port_NetSession() #10, !dbg !665
  %7 = icmp eq i32 %6, 0, !dbg !667
  br i1 %7, label %8, label %72, !dbg !668

8:                                                ; preds = %5
  %9 = tail call i32 @Port_NetActive() #10, !dbg !669
  %10 = freeze i32 %9, !dbg !670
  %11 = icmp eq i32 %10, 0, !dbg !670
  br i1 %11, label %12, label %72, !dbg !671

12:                                               ; preds = %8
    #dbg_value(i32 %2, !653, !DIExpression(), !659)
  %13 = tail call i32 @Battle_GetMode() #10, !dbg !672
  %14 = icmp eq i32 %2, 3, !dbg !674
  %15 = select i1 %14, i32 6, i32 0, !dbg !675
  %16 = icmp eq i32 %13, %15, !dbg !676
  br i1 %16, label %17, label %72, !dbg !677

17:                                               ; preds = %12
    #dbg_value(i32 %2, !217, !DIExpression(), !678)
  %18 = zext nneg i32 %2 to i64, !dbg !680
  %19 = getelementptr inbounds nuw ptr, ptr @Port_ModesName.kNames, i64 %18, !dbg !680
  %20 = load ptr, ptr %19, align 8, !dbg !680
  %21 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 noundef 256, ptr noundef @.str.19, ptr noundef %20) #11, !dbg !681
    #dbg_value(i32 %21, !657, !DIExpression(), !659)
    #dbg_value(i32 0, !654, !DIExpression(), !659)
  %22 = call i32 @BattleSide_GetMemberCount(i32 noundef 0) #10, !dbg !682
    #dbg_value(i32 %22, !656, !DIExpression(), !659)
  %23 = sext i32 %21 to i64, !dbg !686
  %24 = getelementptr inbounds i8, ptr %1, i64 %23, !dbg !686
  %25 = sub nsw i64 256, %23, !dbg !687
  %26 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %24, i64 noundef %25, ptr noundef @.str.20, ptr noundef nonnull @.str, i32 noundef 1, i32 noundef %22) #11, !dbg !688
  %27 = add nsw i32 %26, %21, !dbg !689
    #dbg_value(i32 %27, !657, !DIExpression(), !659)
    #dbg_value(i32 0, !655, !DIExpression(), !659)
  %28 = call i32 @llvm.smin.i32(i32 %22, i32 8), !dbg !690
  %29 = icmp sgt i32 %22, 0, !dbg !692
  %30 = icmp slt i32 %27, 240
  %31 = select i1 %29, i1 %30, i1 false, !dbg !692
  br i1 %31, label %59, label %32, !dbg !692

32:                                               ; preds = %59, %17
  %33 = phi i32 [ %27, %17 ], [ %67, %59 ], !dbg !694
    #dbg_value(i32 %33, !657, !DIExpression(), !659)
    #dbg_value(i32 1, !654, !DIExpression(), !659)
  %34 = call i32 @BattleSide_GetMemberCount(i32 noundef 1) #10, !dbg !695
    #dbg_value(i32 %34, !656, !DIExpression(), !659)
  %35 = sext i32 %33 to i64, !dbg !686
  %36 = getelementptr inbounds i8, ptr %1, i64 %35, !dbg !686
  %37 = sub nsw i64 256, %35, !dbg !687
  %38 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %36, i64 noundef %37, ptr noundef @.str.20, ptr noundef nonnull @.str.21, i32 noundef 2, i32 noundef %34) #11, !dbg !688
  %39 = add nsw i32 %38, %33, !dbg !696
    #dbg_value(i32 %39, !657, !DIExpression(), !659)
    #dbg_value(i32 0, !655, !DIExpression(), !659)
  %40 = call i32 @llvm.smin.i32(i32 %34, i32 8), !dbg !690
  %41 = icmp sgt i32 %34, 0, !dbg !697
  %42 = icmp slt i32 %39, 240
  %43 = select i1 %41, i1 %42, i1 false, !dbg !697
  br i1 %43, label %44, label %57, !dbg !697

44:                                               ; preds = %32, %44
  %45 = phi i32 [ %52, %44 ], [ %39, %32 ]
  %46 = phi i32 [ %53, %44 ], [ 0, %32 ]
    #dbg_value(i32 %45, !657, !DIExpression(), !659)
    #dbg_value(i32 %46, !655, !DIExpression(), !659)
  %47 = sext i32 %45 to i64, !dbg !698
  %48 = getelementptr inbounds i8, ptr %1, i64 %47, !dbg !698
  %49 = sub nsw i64 256, %47, !dbg !700
  %50 = call i32 @BattleSide_GetMemberChara(i32 noundef 1, i32 noundef %46) #10, !dbg !701
  %51 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %48, i64 noundef %49, ptr noundef @.str.22, i32 noundef %50) #11, !dbg !702
  %52 = add nsw i32 %51, %45, !dbg !703
    #dbg_value(i32 %52, !657, !DIExpression(), !659)
  %53 = add nuw nsw i32 %46, 1, !dbg !704
    #dbg_value(i32 %53, !655, !DIExpression(), !659)
  %54 = icmp slt i32 %53, %40, !dbg !705
  %55 = icmp slt i32 %52, 240
  %56 = select i1 %54, i1 %55, i1 false, !dbg !705
  br i1 %56, label %44, label %57, !dbg !705, !llvm.loop !706

57:                                               ; preds = %44, %32
    #dbg_value(i32 poison, !657, !DIExpression(), !659)
    #dbg_value(i32 2, !654, !DIExpression(), !659)
  %58 = call ptr @__acrt_iob_func(i32 noundef 2) #10, !dbg !709
  call void (ptr, ptr, ...) @fprintf(ptr noundef %58, ptr noundef @.str.23, ptr noundef nonnull %1) #11, !dbg !710
  br label %72, !dbg !711

59:                                               ; preds = %17, %59
  %60 = phi i32 [ %67, %59 ], [ %27, %17 ]
  %61 = phi i32 [ %68, %59 ], [ 0, %17 ]
    #dbg_value(i32 %60, !657, !DIExpression(), !659)
    #dbg_value(i32 %61, !655, !DIExpression(), !659)
  %62 = sext i32 %60 to i64, !dbg !698
  %63 = getelementptr inbounds i8, ptr %1, i64 %62, !dbg !698
  %64 = sub nsw i64 256, %62, !dbg !700
  %65 = call i32 @BattleSide_GetMemberChara(i32 noundef 0, i32 noundef %61) #10, !dbg !701
  %66 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %63, i64 noundef %64, ptr noundef @.str.22, i32 noundef %65) #11, !dbg !702
  %67 = add nsw i32 %66, %60, !dbg !712
    #dbg_value(i32 %67, !657, !DIExpression(), !659)
  %68 = add nuw nsw i32 %61, 1, !dbg !713
    #dbg_value(i32 %68, !655, !DIExpression(), !659)
  %69 = icmp slt i32 %68, %28, !dbg !714
  %70 = icmp slt i32 %67, 240
  %71 = select i1 %69, i1 %70, i1 false, !dbg !714
  br i1 %71, label %59, label %32, !dbg !714, !llvm.loop !706

72:                                               ; preds = %8, %5, %0, %12, %57
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !711
  ret void, !dbg !715
}

; Function Attrs: noimplicitfloat
declare !dbg !716 dso_local i32 @Battle_GetMode() local_unnamed_addr #3

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @snprintf(ptr noundef nonnull %0, i64 noundef range(i64 -2147483391, 2147483905) %1, ptr noundef nonnull %2, ...) unnamed_addr #6 !dbg !717 {
  %4 = alloca ptr, align 8, !DIAssignID !726
    #dbg_assign(i1 poison, !725, !DIExpression(), !726, ptr %4, !DIExpression(), !727)
    #dbg_value(ptr %0, !721, !DIExpression(), !727)
    #dbg_value(i64 %1, !722, !DIExpression(), !727)
    #dbg_value(ptr %2, !723, !DIExpression(), !727)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !728
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !729
  %5 = load ptr, ptr %4, align 8, !dbg !730
  %6 = call i32 @__mingw_vsnprintf(ptr noundef nonnull %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #10, !dbg !731
    #dbg_value(i32 %6, !724, !DIExpression(), !727)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !732
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !733
  ret i32 %6, !dbg !734
}

; Function Attrs: noimplicitfloat
declare !dbg !735 dso_local i32 @BattleSide_GetMemberCount(i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local i32 @BattleSide_GetMemberChara(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_RosterPresetRead(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !737 {
    #dbg_value(i32 %0, !742, !DIExpression(), !745)
    #dbg_value(i32 %1, !743, !DIExpression(), !745)
    #dbg_value(ptr %2, !744, !DIExpression(), !745)
  %4 = icmp eq ptr %2, null, !dbg !746
  %5 = icmp ugt i32 %0, 325, !dbg !748
  %6 = or i1 %5, %4, !dbg !748
  %7 = icmp ugt i32 %1, 2, !dbg !748
  %8 = or i1 %7, %6, !dbg !748
  br i1 %8, label %15, label %9, !dbg !748

9:                                                ; preds = %3
  tail call fastcc void @rp_load() #11, !dbg !749
  %10 = zext nneg i32 %0 to i64, !dbg !750
  %11 = getelementptr inbounds nuw [3 x [8 x i16]], ptr @rp_items, i64 %10, !dbg !750
  %12 = zext nneg i32 %1 to i64, !dbg !750
  %13 = getelementptr inbounds nuw [8 x i16], ptr %11, i64 %12, !dbg !750
  %14 = tail call ptr @memcpy(ptr noundef nonnull %2, ptr noundef nonnull %13, i64 noundef 16) #10, !dbg !751
  br label %15, !dbg !752

15:                                               ; preds = %3, %9
  %16 = phi i32 [ 1, %9 ], [ 0, %3 ], !dbg !753
  ret i32 %16, !dbg !754
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @rp_load() unnamed_addr #1 !dbg !755 {
  %1 = alloca [1100 x i8], align 16, !DIAssignID !764
    #dbg_assign(i1 poison, !757, !DIExpression(), !764, ptr %1, !DIExpression(), !765)
  %2 = alloca [3 x i32], align 4, !DIAssignID !766
    #dbg_assign(i1 poison, !762, !DIExpression(), !766, ptr %2, !DIExpression(), !765)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !767
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !768
  %3 = load i1, ptr @rp_loaded, align 4, !dbg !769
  br i1 %3, label %84, label %4, !dbg !771

4:                                                ; preds = %0
  store i1 true, ptr @rp_loaded, align 4, !dbg !772
    #dbg_value(ptr %1, !773, !DIExpression(), !782)
    #dbg_value(i64 1100, !778, !DIExpression(), !782)
    #dbg_value(ptr @.str.24, !779, !DIExpression(), !782)
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.29) #10, !dbg !785
    #dbg_value(ptr %5, !780, !DIExpression(), !782)
  %6 = icmp eq ptr %5, null, !dbg !786
  br i1 %6, label %10, label %7, !dbg !788

7:                                                ; preds = %4
  %8 = load i8, ptr %5, align 1, !dbg !789
  %9 = icmp eq i8 %8, 0, !dbg !790
  br i1 %9, label %10, label %11, !dbg !791

10:                                               ; preds = %7, %4
    #dbg_value(ptr @.str.30, !780, !DIExpression(), !782)
  br label %11, !dbg !792

11:                                               ; preds = %7, %10
  %12 = phi ptr [ %5, %7 ], [ @.str.30, %10 ], !dbg !793
    #dbg_value(ptr %12, !780, !DIExpression(), !782)
  %13 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %1, i64 noundef 1100, ptr noundef @.str.31, ptr noundef nonnull %12, ptr noundef nonnull @.str.24) #11, !dbg !794
    #dbg_value(i32 %13, !781, !DIExpression(), !782)
  %14 = add i32 %13, -1100, !dbg !795
  %15 = icmp ult i32 %14, -1099, !dbg !795
  br i1 %15, label %84, label %16, !dbg !796

16:                                               ; preds = %11
  %17 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.28) #10, !dbg !797
    #dbg_value(ptr %17, !761, !DIExpression(), !765)
  %18 = icmp eq ptr %17, null, !dbg !798
  br i1 %18, label %84, label %19, !dbg !800

19:                                               ; preds = %16
  %20 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 12, i64 noundef 1, ptr noundef nonnull %17) #10, !dbg !801
  %21 = icmp ne i64 %20, 1, !dbg !803
  %22 = load i32, ptr %2, align 4
  %23 = icmp ne i32 %22, 827347522
  %24 = select i1 %21, i1 true, i1 %23, !dbg !804
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %26 = load i32, ptr %25, align 4
  %27 = icmp ne i32 %26, 15648
  %28 = select i1 %24, i1 true, i1 %27, !dbg !804
  br i1 %28, label %80, label %29, !dbg !804

29:                                               ; preds = %19
  %30 = call i64 @fread(ptr noundef nonnull @rp_items, i64 noundef 1, i64 noundef 15648, ptr noundef nonnull %17) #10, !dbg !805
  %31 = icmp eq i64 %30, 15648, !dbg !806
  br i1 %31, label %32, label %80, !dbg !807

32:                                               ; preds = %29
  %33 = call i32 @fgetc(ptr noundef nonnull %17) #10, !dbg !808
  %34 = icmp eq i32 %33, -1, !dbg !809
  br i1 %34, label %35, label %80, !dbg !810

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !811
  %37 = load i32, ptr %36, align 4, !dbg !811
    #dbg_value(ptr @rp_items, !812, !DIExpression(), !827)
    #dbg_value(i64 15648, !819, !DIExpression(), !827)
    #dbg_value(ptr @rp_items, !820, !DIExpression(), !827)
    #dbg_value(i32 -2128831035, !824, !DIExpression(), !827)
    #dbg_value(i64 0, !825, !DIExpression(), !829)
  br label %38, !dbg !830

38:                                               ; preds = %38, %35
  %39 = phi i64 [ 0, %35 ], [ %76, %38 ]
  %40 = phi i32 [ -2128831035, %35 ], [ %75, %38 ]
    #dbg_value(i64 %39, !825, !DIExpression(), !829)
    #dbg_value(i32 %40, !824, !DIExpression(), !827)
  %41 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %39, !dbg !831
  %42 = load i8, ptr %41, align 2, !dbg !831
  %43 = zext i8 %42 to i32, !dbg !831
  %44 = xor i32 %40, %43, !dbg !833
  %45 = mul i32 %44, 16777619, !dbg !834
    #dbg_value(i32 %45, !824, !DIExpression(), !827)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !829)
  %46 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %39, !dbg !831
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 1, !dbg !831
  %48 = load i8, ptr %47, align 1, !dbg !831
  %49 = zext i8 %48 to i32, !dbg !831
  %50 = xor i32 %45, %49, !dbg !833
  %51 = mul i32 %50, 16777619, !dbg !835
    #dbg_value(i32 %51, !824, !DIExpression(), !827)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !829)
  %52 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %39, !dbg !831
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 2, !dbg !831
  %54 = load i8, ptr %53, align 2, !dbg !831
  %55 = zext i8 %54 to i32, !dbg !831
  %56 = xor i32 %51, %55, !dbg !833
  %57 = mul i32 %56, 16777619, !dbg !836
    #dbg_value(i32 %57, !824, !DIExpression(), !827)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !829)
  %58 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %39, !dbg !831
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 3, !dbg !831
  %60 = load i8, ptr %59, align 1, !dbg !831
  %61 = zext i8 %60 to i32, !dbg !831
  %62 = xor i32 %57, %61, !dbg !833
  %63 = mul i32 %62, 16777619, !dbg !837
    #dbg_value(i32 %63, !824, !DIExpression(), !827)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !829)
  %64 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %39, !dbg !831
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 4, !dbg !831
  %66 = load i8, ptr %65, align 2, !dbg !831
  %67 = zext i8 %66 to i32, !dbg !831
  %68 = xor i32 %63, %67, !dbg !833
  %69 = mul i32 %68, 16777619, !dbg !838
    #dbg_value(i32 %69, !824, !DIExpression(), !827)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !829)
  %70 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %39, !dbg !831
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 5, !dbg !831
  %72 = load i8, ptr %71, align 1, !dbg !831
  %73 = zext i8 %72 to i32, !dbg !831
  %74 = xor i32 %69, %73, !dbg !833
  %75 = mul i32 %74, 16777619, !dbg !839
    #dbg_value(i32 %75, !824, !DIExpression(), !827)
  %76 = add nuw nsw i64 %39, 6, !dbg !840
    #dbg_value(i64 %76, !825, !DIExpression(), !829)
  %77 = icmp eq i64 %76, 15648, !dbg !841
  br i1 %77, label %78, label %38, !dbg !842, !llvm.loop !843

78:                                               ; preds = %38
  %79 = icmp eq i32 %37, %75, !dbg !846
  br i1 %79, label %82, label %80, !dbg !847

80:                                               ; preds = %78, %32, %29, %19
  %81 = call ptr @memset(ptr noundef nonnull @rp_items, i32 noundef 0, i64 noundef 15648) #10, !dbg !848
  br label %82, !dbg !848

82:                                               ; preds = %80, %78
  %83 = call i32 @fclose(ptr noundef nonnull %17) #10, !dbg !849
  br label %84, !dbg !850

84:                                               ; preds = %16, %11, %0, %82
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !850
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !850
  ret void, !dbg !851
}

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_RosterPresetWrite(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #1 !dbg !858 {
  %4 = alloca [1100 x i8], align 16, !DIAssignID !878
    #dbg_assign(i1 poison, !867, !DIExpression(), !878, ptr %4, !DIExpression(), !879)
  %5 = alloca [1100 x i8], align 16, !DIAssignID !880
    #dbg_assign(i1 poison, !868, !DIExpression(), !880, ptr %5, !DIExpression(), !879)
  %6 = alloca [8 x i16], align 16, !DIAssignID !881
    #dbg_assign(i1 poison, !870, !DIExpression(), !881, ptr %6, !DIExpression(), !879)
  %7 = alloca [3 x i32], align 4, !DIAssignID !882
    #dbg_assign(i1 poison, !873, !DIExpression(), !882, ptr %7, !DIExpression(), !879)
    #dbg_value(i32 %0, !864, !DIExpression(), !879)
    #dbg_value(i32 %1, !865, !DIExpression(), !879)
    #dbg_value(ptr %2, !866, !DIExpression(), !879)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !883
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !883
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !884
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !885
  %8 = icmp eq ptr %2, null, !dbg !886
  %9 = icmp ugt i32 %0, 325, !dbg !888
  %10 = or i1 %9, %8, !dbg !888
  %11 = icmp ugt i32 %1, 2, !dbg !888
  %12 = or i1 %11, %10, !dbg !888
  br i1 %12, label %136, label %13, !dbg !888

13:                                               ; preds = %3
    #dbg_value(i64 0, !874, !DIExpression(), !889)
  %14 = load i16, ptr %2, align 2, !dbg !890
  %15 = icmp ugt i16 %14, 350, !dbg !893
    #dbg_value(i64 0, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %15, label %136, label %16, !dbg !894

16:                                               ; preds = %13
    #dbg_value(i64 1, !874, !DIExpression(), !889)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 2, !dbg !890
  %18 = load i16, ptr %17, align 2, !dbg !890
  %19 = icmp ugt i16 %18, 350, !dbg !895
    #dbg_value(i64 1, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %19, label %136, label %20, !dbg !896

20:                                               ; preds = %16
    #dbg_value(i64 2, !874, !DIExpression(), !889)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !890
  %22 = load i16, ptr %21, align 2, !dbg !890
  %23 = icmp ugt i16 %22, 350, !dbg !897
    #dbg_value(i64 2, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %23, label %136, label %24, !dbg !898

24:                                               ; preds = %20
    #dbg_value(i64 3, !874, !DIExpression(), !889)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 6, !dbg !890
  %26 = load i16, ptr %25, align 2, !dbg !890
  %27 = icmp ugt i16 %26, 350, !dbg !899
    #dbg_value(i64 3, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %27, label %136, label %28, !dbg !900

28:                                               ; preds = %24
    #dbg_value(i64 4, !874, !DIExpression(), !889)
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !890
  %30 = load i16, ptr %29, align 2, !dbg !890
  %31 = icmp ugt i16 %30, 350, !dbg !901
    #dbg_value(i64 4, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %31, label %136, label %32, !dbg !902

32:                                               ; preds = %28
    #dbg_value(i64 5, !874, !DIExpression(), !889)
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 10, !dbg !890
  %34 = load i16, ptr %33, align 2, !dbg !890
  %35 = icmp ugt i16 %34, 350, !dbg !903
    #dbg_value(i64 5, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %35, label %136, label %36, !dbg !904

36:                                               ; preds = %32
    #dbg_value(i64 6, !874, !DIExpression(), !889)
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !890
  %38 = load i16, ptr %37, align 2, !dbg !890
  %39 = icmp ugt i16 %38, 350, !dbg !905
    #dbg_value(i64 6, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %39, label %136, label %40, !dbg !906

40:                                               ; preds = %36
    #dbg_value(i64 7, !874, !DIExpression(), !889)
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 14, !dbg !890
  %42 = load i16, ptr %41, align 2, !dbg !890
  %43 = icmp ugt i16 %42, 350, !dbg !907
    #dbg_value(i64 7, !874, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !889)
  br i1 %43, label %136, label %44, !dbg !908

44:                                               ; preds = %40
    #dbg_value(i64 8, !874, !DIExpression(), !889)
  tail call fastcc void @rp_load() #11, !dbg !909
  %45 = zext nneg i32 %0 to i64, !dbg !910
  %46 = getelementptr inbounds nuw [3 x [8 x i16]], ptr @rp_items, i64 %45, !dbg !910
  %47 = zext nneg i32 %1 to i64, !dbg !910
  %48 = getelementptr inbounds nuw [8 x i16], ptr %46, i64 %47, !dbg !910
  %49 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef nonnull %48, i64 noundef 16) #10, !dbg !911
  %50 = call ptr @memcpy(ptr noundef nonnull %48, ptr noundef nonnull %2, i64 noundef 16) #10, !dbg !912
    #dbg_value(ptr %4, !773, !DIExpression(), !913)
    #dbg_value(i64 1100, !778, !DIExpression(), !913)
    #dbg_value(ptr @.str.24, !779, !DIExpression(), !913)
  %51 = call ptr @getenv(ptr noundef nonnull @.str.29) #10, !dbg !916
    #dbg_value(ptr %51, !780, !DIExpression(), !913)
  %52 = icmp eq ptr %51, null, !dbg !917
  br i1 %52, label %56, label %53, !dbg !918

53:                                               ; preds = %44
  %54 = load i8, ptr %51, align 1, !dbg !919
  %55 = icmp eq i8 %54, 0, !dbg !920
  br i1 %55, label %56, label %57, !dbg !921

56:                                               ; preds = %53, %44
    #dbg_value(ptr @.str.30, !780, !DIExpression(), !913)
  br label %57, !dbg !922

57:                                               ; preds = %53, %56
  %58 = phi ptr [ %51, %53 ], [ @.str.30, %56 ], !dbg !923
    #dbg_value(ptr %58, !780, !DIExpression(), !913)
  %59 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 1100, ptr noundef @.str.31, ptr noundef nonnull %58, ptr noundef nonnull @.str.24) #11, !dbg !924
    #dbg_value(i32 %59, !781, !DIExpression(), !913)
  %60 = add i32 %59, -1100, !dbg !925
  %61 = icmp ult i32 %60, -1099, !dbg !925
  br i1 %61, label %134, label %62, !dbg !926

62:                                               ; preds = %57
    #dbg_value(ptr %5, !773, !DIExpression(), !927)
    #dbg_value(i64 1100, !778, !DIExpression(), !927)
    #dbg_value(ptr @.str.25, !779, !DIExpression(), !927)
  %63 = call ptr @getenv(ptr noundef nonnull @.str.29) #10, !dbg !929
    #dbg_value(ptr %63, !780, !DIExpression(), !927)
  %64 = icmp eq ptr %63, null, !dbg !930
  br i1 %64, label %68, label %65, !dbg !931

65:                                               ; preds = %62
  %66 = load i8, ptr %63, align 1, !dbg !932
  %67 = icmp eq i8 %66, 0, !dbg !933
  br i1 %67, label %68, label %69, !dbg !934

68:                                               ; preds = %65, %62
    #dbg_value(ptr @.str.30, !780, !DIExpression(), !927)
  br label %69, !dbg !935

69:                                               ; preds = %65, %68
  %70 = phi ptr [ %63, %65 ], [ @.str.30, %68 ], !dbg !936
    #dbg_value(ptr %70, !780, !DIExpression(), !927)
  %71 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %5, i64 noundef 1100, ptr noundef @.str.31, ptr noundef nonnull %70, ptr noundef nonnull @.str.25) #11, !dbg !937
    #dbg_value(i32 %71, !781, !DIExpression(), !927)
  %72 = add i32 %71, -1100, !dbg !938
  %73 = icmp ult i32 %72, -1099, !dbg !938
  br i1 %73, label %134, label %74, !dbg !939

74:                                               ; preds = %69
  %75 = call ptr @fopen(ptr noundef nonnull %5, ptr noundef nonnull @.str.26) #10, !dbg !940
    #dbg_value(ptr %75, !869, !DIExpression(), !879)
  %76 = icmp eq ptr %75, null, !dbg !941
  br i1 %76, label %134, label %77, !dbg !943

77:                                               ; preds = %74
  store i32 827347522, ptr %7, align 4, !dbg !944, !DIAssignID !945
    #dbg_assign(i32 827347522, !873, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !945, ptr %7, !DIExpression(), !879)
  %78 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !946
  store i32 15648, ptr %78, align 4, !dbg !947, !DIAssignID !948
    #dbg_assign(i32 15648, !873, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !948, ptr %78, !DIExpression(), !879)
    #dbg_value(ptr @rp_items, !812, !DIExpression(), !949)
    #dbg_value(i64 15648, !819, !DIExpression(), !949)
    #dbg_value(ptr @rp_items, !820, !DIExpression(), !949)
    #dbg_value(i32 -2128831035, !824, !DIExpression(), !949)
    #dbg_value(i64 0, !825, !DIExpression(), !951)
  br label %79, !dbg !952

79:                                               ; preds = %79, %77
  %80 = phi i64 [ 0, %77 ], [ %117, %79 ]
  %81 = phi i32 [ -2128831035, %77 ], [ %116, %79 ]
    #dbg_value(i64 %80, !825, !DIExpression(), !951)
    #dbg_value(i32 %81, !824, !DIExpression(), !949)
  %82 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %80, !dbg !953
  %83 = load i8, ptr %82, align 2, !dbg !953
  %84 = zext i8 %83 to i32, !dbg !953
  %85 = xor i32 %81, %84, !dbg !954
  %86 = mul i32 %85, 16777619, !dbg !955
    #dbg_value(i32 %86, !824, !DIExpression(), !949)
    #dbg_value(i64 %80, !825, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !951)
  %87 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %80, !dbg !953
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 1, !dbg !953
  %89 = load i8, ptr %88, align 1, !dbg !953
  %90 = zext i8 %89 to i32, !dbg !953
  %91 = xor i32 %86, %90, !dbg !954
  %92 = mul i32 %91, 16777619, !dbg !956
    #dbg_value(i32 %92, !824, !DIExpression(), !949)
    #dbg_value(i64 %80, !825, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !951)
  %93 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %80, !dbg !953
  %94 = getelementptr inbounds nuw i8, ptr %93, i64 2, !dbg !953
  %95 = load i8, ptr %94, align 2, !dbg !953
  %96 = zext i8 %95 to i32, !dbg !953
  %97 = xor i32 %92, %96, !dbg !954
  %98 = mul i32 %97, 16777619, !dbg !957
    #dbg_value(i32 %98, !824, !DIExpression(), !949)
    #dbg_value(i64 %80, !825, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !951)
  %99 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %80, !dbg !953
  %100 = getelementptr inbounds nuw i8, ptr %99, i64 3, !dbg !953
  %101 = load i8, ptr %100, align 1, !dbg !953
  %102 = zext i8 %101 to i32, !dbg !953
  %103 = xor i32 %98, %102, !dbg !954
  %104 = mul i32 %103, 16777619, !dbg !958
    #dbg_value(i32 %104, !824, !DIExpression(), !949)
    #dbg_value(i64 %80, !825, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !951)
  %105 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %80, !dbg !953
  %106 = getelementptr inbounds nuw i8, ptr %105, i64 4, !dbg !953
  %107 = load i8, ptr %106, align 2, !dbg !953
  %108 = zext i8 %107 to i32, !dbg !953
  %109 = xor i32 %104, %108, !dbg !954
  %110 = mul i32 %109, 16777619, !dbg !959
    #dbg_value(i32 %110, !824, !DIExpression(), !949)
    #dbg_value(i64 %80, !825, !DIExpression(DW_OP_plus_uconst, 5, DW_OP_stack_value), !951)
  %111 = getelementptr inbounds nuw i8, ptr @rp_items, i64 %80, !dbg !953
  %112 = getelementptr inbounds nuw i8, ptr %111, i64 5, !dbg !953
  %113 = load i8, ptr %112, align 1, !dbg !953
  %114 = zext i8 %113 to i32, !dbg !953
  %115 = xor i32 %110, %114, !dbg !954
  %116 = mul i32 %115, 16777619, !dbg !960
    #dbg_value(i32 %116, !824, !DIExpression(), !949)
  %117 = add nuw nsw i64 %80, 6, !dbg !961
    #dbg_value(i64 %117, !825, !DIExpression(), !951)
  %118 = icmp eq i64 %117, 15648, !dbg !962
  br i1 %118, label %119, label %79, !dbg !963, !llvm.loop !964

119:                                              ; preds = %79
  %120 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !967
  store i32 %116, ptr %120, align 4, !dbg !968, !DIAssignID !969
    #dbg_assign(i32 %116, !873, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !969, ptr %120, !DIExpression(), !879)
  %121 = call i64 @fwrite(ptr noundef nonnull %7, i64 noundef 12, i64 noundef 1, ptr noundef nonnull %75) #10, !dbg !970
  %122 = icmp eq i64 %121, 1, !dbg !971
  br i1 %122, label %125, label %123, !dbg !972

123:                                              ; preds = %119
    #dbg_value(i1 true, !876, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !879)
  %124 = call i32 @fclose(ptr noundef nonnull %75) #10, !dbg !973
    #dbg_value(i32 poison, !876, !DIExpression(), !879)
  br label %134, !dbg !975

125:                                              ; preds = %119
  %126 = call i64 @fwrite(ptr noundef nonnull @rp_items, i64 noundef 1, i64 noundef 15648, ptr noundef nonnull %75) #10, !dbg !977
  %127 = icmp ne i64 %126, 15648, !dbg !978
    #dbg_value(i1 %127, !876, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !879)
  %128 = call i32 @fclose(ptr noundef nonnull %75) #10, !dbg !973
  %129 = icmp ne i32 %128, 0, !dbg !979
    #dbg_value(i32 poison, !876, !DIExpression(), !879)
  %130 = select i1 %129, i1 true, i1 %127, !dbg !980
  br i1 %130, label %134, label %131, !dbg !981

131:                                              ; preds = %125
  %132 = call i32 @MoveFileExA(ptr noundef nonnull %5, ptr noundef nonnull %4, i32 noundef 9) #10, !dbg !982
  %133 = icmp eq i32 %132, 0, !dbg !984
  br i1 %133, label %134, label %136, !dbg !985

134:                                              ; preds = %123, %131, %125, %74, %57, %69
    #dbg_label(!877, !986)
  %135 = call ptr @memcpy(ptr noundef nonnull %48, ptr noundef nonnull %6, i64 noundef 16) #10, !dbg !987
  br label %136, !dbg !988

136:                                              ; preds = %13, %16, %20, %24, %28, %32, %36, %40, %131, %3, %134
  %137 = phi i32 [ 1, %131 ], [ 0, %3 ], [ 0, %134 ], [ 0, %40 ], [ 0, %36 ], [ 0, %32 ], [ 0, %28 ], [ 0, %24 ], [ 0, %20 ], [ 0, %16 ], [ 0, %13 ], !dbg !879
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !989
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !989
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !989
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !989
  ret i32 %137, !dbg !990
}

; Function Attrs: noimplicitfloat
declare !dbg !991 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !995 dso_local i64 @fwrite(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !999 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1002 dllimport i32 @MoveFileExA(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_RosterLevelRead(i32 noundef %0, ptr noundef writeonly captures(address_is_null) %1) local_unnamed_addr #1 !dbg !1015 {
    #dbg_value(i32 %0, !1020, !DIExpression(), !1022)
    #dbg_value(ptr %1, !1021, !DIExpression(), !1022)
  %3 = icmp ult i32 %0, 326, !dbg !1023
  %4 = icmp ne ptr %1, null
  %5 = and i1 %3, %4, !dbg !1023
  br i1 %5, label %6, label %13, !dbg !1023

6:                                                ; preds = %2
  tail call fastcc void @rp_level_load() #11, !dbg !1025
  %7 = zext nneg i32 %0 to i64, !dbg !1026
  %8 = getelementptr inbounds nuw [2 x i32], ptr @rp_level, i64 %7, !dbg !1026
  %9 = load i32, ptr %8, align 8, !dbg !1027
  store i32 %9, ptr %1, align 4, !dbg !1028
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1029
  %11 = load i32, ptr %10, align 4, !dbg !1030
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1031
  store i32 %11, ptr %12, align 4, !dbg !1032
  br label %13, !dbg !1033

13:                                               ; preds = %2, %6
  %14 = phi i32 [ 1, %6 ], [ 0, %2 ], !dbg !1034
  ret i32 %14, !dbg !1035
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @rp_level_load() unnamed_addr #1 !dbg !1036 {
  %1 = alloca [1100 x i8], align 16, !DIAssignID !1044
    #dbg_assign(i1 poison, !1038, !DIExpression(), !1044, ptr %1, !DIExpression(), !1045)
  %2 = alloca [3 x i32], align 4, !DIAssignID !1046
    #dbg_assign(i1 poison, !1039, !DIExpression(), !1046, ptr %2, !DIExpression(), !1045)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #12, !dbg !1047
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !1048
  %3 = load i1, ptr @rp_level_loaded, align 4, !dbg !1049
  br i1 %3, label %94, label %4, !dbg !1051

4:                                                ; preds = %0
  store i1 true, ptr @rp_level_loaded, align 4, !dbg !1052
    #dbg_value(ptr %1, !1053, !DIExpression(), !1060)
    #dbg_value(i64 1100, !1056, !DIExpression(), !1060)
    #dbg_value(ptr @.str.24, !1057, !DIExpression(), !1060)
  %5 = tail call ptr @getenv(ptr noundef nonnull @.str.29) #10, !dbg !1063
    #dbg_value(ptr %5, !1058, !DIExpression(), !1060)
  %6 = icmp eq ptr %5, null, !dbg !1064
  br i1 %6, label %10, label %7, !dbg !1066

7:                                                ; preds = %4
  %8 = load i8, ptr %5, align 1, !dbg !1067
  %9 = icmp eq i8 %8, 0, !dbg !1068
  br i1 %9, label %10, label %11, !dbg !1069

10:                                               ; preds = %7, %4
    #dbg_value(ptr @.str.30, !1058, !DIExpression(), !1060)
  br label %11, !dbg !1070

11:                                               ; preds = %7, %10
  %12 = phi ptr [ %5, %7 ], [ @.str.30, %10 ], !dbg !1071
    #dbg_value(ptr %12, !1058, !DIExpression(), !1060)
  %13 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %1, i64 noundef 1100, ptr noundef @.str.32, ptr noundef nonnull %12, ptr noundef nonnull @.str.24) #11, !dbg !1072
    #dbg_value(i32 %13, !1059, !DIExpression(), !1060)
  %14 = add i32 %13, -1100, !dbg !1073
  %15 = icmp ult i32 %14, -1099, !dbg !1073
  br i1 %15, label %94, label %16, !dbg !1074

16:                                               ; preds = %11
  %17 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.28) #10, !dbg !1075
    #dbg_value(ptr %17, !1040, !DIExpression(), !1045)
  %18 = icmp eq ptr %17, null, !dbg !1076
  br i1 %18, label %94, label %19, !dbg !1077

19:                                               ; preds = %16
  %20 = call i64 @fread(ptr noundef nonnull %2, i64 noundef 12, i64 noundef 1, ptr noundef nonnull %17) #10, !dbg !1078
  %21 = icmp eq i64 %20, 1, !dbg !1079
  %22 = load i32, ptr %2, align 4
  %23 = icmp eq i32 %22, 827085378
  %24 = select i1 %21, i1 %23, i1 false, !dbg !1080
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %26 = load i32, ptr %25, align 4
  %27 = icmp eq i32 %26, 2608
  %28 = select i1 %24, i1 %27, i1 false, !dbg !1080
  br i1 %28, label %29, label %66, !dbg !1080

29:                                               ; preds = %19
  %30 = call i64 @fread(ptr noundef nonnull @rp_level, i64 noundef 1, i64 noundef 2608, ptr noundef nonnull %17) #10, !dbg !1081
  %31 = icmp eq i64 %30, 2608, !dbg !1082
  br i1 %31, label %32, label %66, !dbg !1083

32:                                               ; preds = %29
  %33 = call i32 @fgetc(ptr noundef nonnull %17) #10, !dbg !1084
  %34 = icmp eq i32 %33, -1, !dbg !1085
  br i1 %34, label %35, label %66, !dbg !1086

35:                                               ; preds = %32
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1087
  %37 = load i32, ptr %36, align 4, !dbg !1087
    #dbg_value(ptr @rp_level, !812, !DIExpression(), !1088)
    #dbg_value(i64 2608, !819, !DIExpression(), !1088)
    #dbg_value(ptr @rp_level, !820, !DIExpression(), !1088)
    #dbg_value(i32 -2128831035, !824, !DIExpression(), !1088)
    #dbg_value(i64 0, !825, !DIExpression(), !1090)
  br label %38, !dbg !1091

38:                                               ; preds = %38, %35
  %39 = phi i64 [ 0, %35 ], [ %64, %38 ]
  %40 = phi i32 [ -2128831035, %35 ], [ %63, %38 ]
    #dbg_value(i64 %39, !825, !DIExpression(), !1090)
    #dbg_value(i32 %40, !824, !DIExpression(), !1088)
  %41 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %39, !dbg !1092
  %42 = load i8, ptr %41, align 4, !dbg !1092
  %43 = zext i8 %42 to i32, !dbg !1092
  %44 = xor i32 %40, %43, !dbg !1093
  %45 = mul i32 %44, 16777619, !dbg !1094
    #dbg_value(i32 %45, !824, !DIExpression(), !1088)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1090)
  %46 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %39, !dbg !1092
  %47 = getelementptr inbounds nuw i8, ptr %46, i64 1, !dbg !1092
  %48 = load i8, ptr %47, align 1, !dbg !1092
  %49 = zext i8 %48 to i32, !dbg !1092
  %50 = xor i32 %45, %49, !dbg !1093
  %51 = mul i32 %50, 16777619, !dbg !1095
    #dbg_value(i32 %51, !824, !DIExpression(), !1088)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1090)
  %52 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %39, !dbg !1092
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 2, !dbg !1092
  %54 = load i8, ptr %53, align 2, !dbg !1092
  %55 = zext i8 %54 to i32, !dbg !1092
  %56 = xor i32 %51, %55, !dbg !1093
  %57 = mul i32 %56, 16777619, !dbg !1096
    #dbg_value(i32 %57, !824, !DIExpression(), !1088)
    #dbg_value(i64 %39, !825, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1090)
  %58 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %39, !dbg !1092
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 3, !dbg !1092
  %60 = load i8, ptr %59, align 1, !dbg !1092
  %61 = zext i8 %60 to i32, !dbg !1092
  %62 = xor i32 %57, %61, !dbg !1093
  %63 = mul i32 %62, 16777619, !dbg !1097
    #dbg_value(i32 %63, !824, !DIExpression(), !1088)
  %64 = add nuw nsw i64 %39, 4, !dbg !1098
    #dbg_value(i64 %64, !825, !DIExpression(), !1090)
  %65 = icmp eq i64 %64, 2608, !dbg !1099
  br i1 %65, label %68, label %38, !dbg !1100, !llvm.loop !1101

66:                                               ; preds = %32, %29, %19
    #dbg_value(i1 poison, !1041, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1045)
  %67 = call i32 @fclose(ptr noundef nonnull %17) #10, !dbg !1104
    #dbg_value(i32 0, !1042, !DIExpression(), !1105)
  br label %92, !dbg !1106

68:                                               ; preds = %38
  %69 = icmp eq i32 %37, %63, !dbg !1107
    #dbg_value(i1 %69, !1041, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1045)
  %70 = call i32 @fclose(ptr noundef nonnull %17) #10, !dbg !1104
    #dbg_value(i32 0, !1042, !DIExpression(), !1105)
  br i1 %69, label %71, label %92, !dbg !1106

71:                                               ; preds = %68, %89
  %72 = phi i64 [ %90, %89 ], [ 0, %68 ]
    #dbg_value(i64 %72, !1042, !DIExpression(), !1105)
  %73 = getelementptr inbounds nuw [2 x i32], ptr @rp_level, i64 %72, !dbg !1108
  %74 = load i32, ptr %73, align 16, !dbg !1108
  %75 = icmp ugt i32 %74, 6, !dbg !1111
  br i1 %75, label %92, label %76, !dbg !1112

76:                                               ; preds = %71
  %77 = getelementptr inbounds nuw i8, ptr %73, i64 4, !dbg !1113
  %78 = load i32, ptr %77, align 4, !dbg !1113
  %79 = icmp slt i32 %78, 0, !dbg !1114
  br i1 %79, label %92, label %80, !dbg !1115

80:                                               ; preds = %76
    #dbg_value(i32 poison, !1041, !DIExpression(), !1045)
  %81 = or disjoint i64 %72, 1, !dbg !1116
    #dbg_value(i64 %81, !1042, !DIExpression(), !1105)
  %82 = getelementptr inbounds nuw [2 x i32], ptr @rp_level, i64 %81, !dbg !1108
  %83 = load i32, ptr %82, align 8, !dbg !1108
  %84 = icmp ugt i32 %83, 6, !dbg !1117
  br i1 %84, label %92, label %85, !dbg !1118

85:                                               ; preds = %80
  %86 = getelementptr inbounds nuw i8, ptr %82, i64 4, !dbg !1113
  %87 = load i32, ptr %86, align 4, !dbg !1113
  %88 = icmp slt i32 %87, 0, !dbg !1119
  br i1 %88, label %92, label %89, !dbg !1120

89:                                               ; preds = %85
    #dbg_value(i32 poison, !1041, !DIExpression(), !1045)
  %90 = add nuw nsw i64 %72, 2, !dbg !1121
    #dbg_value(i64 %90, !1042, !DIExpression(), !1105)
  %91 = icmp samesign ult i64 %81, 325, !dbg !1122
  br i1 %91, label %71, label %94, !dbg !1123, !llvm.loop !1124

92:                                               ; preds = %76, %71, %80, %85, %66, %68
  %93 = call ptr @memset(ptr noundef nonnull @rp_level, i32 noundef 0, i64 noundef 2608) #10, !dbg !1127
  br label %94, !dbg !1127

94:                                               ; preds = %89, %92, %11, %16, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !1129
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #12, !dbg !1129
  ret void, !dbg !1130
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_RosterLevelWrite(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !1131 {
  %4 = alloca [1100 x i8], align 16, !DIAssignID !1146
    #dbg_assign(i1 poison, !1138, !DIExpression(), !1146, ptr %4, !DIExpression(), !1147)
  %5 = alloca [1100 x i8], align 16, !DIAssignID !1148
    #dbg_assign(i1 poison, !1139, !DIExpression(), !1148, ptr %5, !DIExpression(), !1147)
  %6 = alloca [2 x i32], align 4, !DIAssignID !1149
    #dbg_assign(i1 poison, !1140, !DIExpression(), !1149, ptr %6, !DIExpression(), !1147)
  %7 = alloca [3 x i32], align 4, !DIAssignID !1150
    #dbg_assign(i1 poison, !1142, !DIExpression(), !1150, ptr %7, !DIExpression(), !1147)
    #dbg_value(i32 %0, !1135, !DIExpression(), !1147)
    #dbg_value(i32 %1, !1136, !DIExpression(), !1147)
    #dbg_value(i32 %2, !1137, !DIExpression(), !1147)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1151
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1151
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1152
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1152
  %8 = icmp ugt i32 %0, 325, !dbg !1153
  %9 = icmp ugt i32 %1, 6, !dbg !1153
  %10 = or i1 %8, %9, !dbg !1153
  %11 = icmp slt i32 %2, 0
  %12 = or i1 %10, %11, !dbg !1153
  br i1 %12, label %91, label %13, !dbg !1153

13:                                               ; preds = %3
  tail call fastcc void @rp_level_load() #11, !dbg !1155
  %14 = zext nneg i32 %0 to i64, !dbg !1156
  %15 = getelementptr inbounds nuw [2 x i32], ptr @rp_level, i64 %14, !dbg !1156
  %16 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef nonnull %15, i64 noundef 8) #10, !dbg !1157
  store i32 %1, ptr %15, align 8, !dbg !1158
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !1159
  store i32 %2, ptr %17, align 4, !dbg !1160
    #dbg_value(ptr %4, !1053, !DIExpression(), !1161)
    #dbg_value(i64 1100, !1056, !DIExpression(), !1161)
    #dbg_value(ptr @.str.24, !1057, !DIExpression(), !1161)
  %18 = call ptr @getenv(ptr noundef nonnull @.str.29) #10, !dbg !1164
    #dbg_value(ptr %18, !1058, !DIExpression(), !1161)
  %19 = icmp eq ptr %18, null, !dbg !1165
  br i1 %19, label %23, label %20, !dbg !1166

20:                                               ; preds = %13
  %21 = load i8, ptr %18, align 1, !dbg !1167
  %22 = icmp eq i8 %21, 0, !dbg !1168
  br i1 %22, label %23, label %24, !dbg !1169

23:                                               ; preds = %20, %13
    #dbg_value(ptr @.str.30, !1058, !DIExpression(), !1161)
  br label %24, !dbg !1170

24:                                               ; preds = %20, %23
  %25 = phi ptr [ %18, %20 ], [ @.str.30, %23 ], !dbg !1171
    #dbg_value(ptr %25, !1058, !DIExpression(), !1161)
  %26 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %4, i64 noundef 1100, ptr noundef @.str.32, ptr noundef nonnull %25, ptr noundef nonnull @.str.24) #11, !dbg !1172
    #dbg_value(i32 %26, !1059, !DIExpression(), !1161)
  %27 = add i32 %26, -1100, !dbg !1173
  %28 = icmp ult i32 %27, -1099, !dbg !1173
  br i1 %28, label %89, label %29, !dbg !1174

29:                                               ; preds = %24
    #dbg_value(ptr %5, !1053, !DIExpression(), !1175)
    #dbg_value(i64 1100, !1056, !DIExpression(), !1175)
    #dbg_value(ptr @.str.25, !1057, !DIExpression(), !1175)
  %30 = call ptr @getenv(ptr noundef nonnull @.str.29) #10, !dbg !1177
    #dbg_value(ptr %30, !1058, !DIExpression(), !1175)
  %31 = icmp eq ptr %30, null, !dbg !1178
  br i1 %31, label %35, label %32, !dbg !1179

32:                                               ; preds = %29
  %33 = load i8, ptr %30, align 1, !dbg !1180
  %34 = icmp eq i8 %33, 0, !dbg !1181
  br i1 %34, label %35, label %36, !dbg !1182

35:                                               ; preds = %32, %29
    #dbg_value(ptr @.str.30, !1058, !DIExpression(), !1175)
  br label %36, !dbg !1183

36:                                               ; preds = %32, %35
  %37 = phi ptr [ %30, %32 ], [ @.str.30, %35 ], !dbg !1184
    #dbg_value(ptr %37, !1058, !DIExpression(), !1175)
  %38 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef nonnull %5, i64 noundef 1100, ptr noundef @.str.32, ptr noundef nonnull %37, ptr noundef nonnull @.str.25) #11, !dbg !1185
    #dbg_value(i32 %38, !1059, !DIExpression(), !1175)
  %39 = add i32 %38, -1100, !dbg !1186
  %40 = icmp ult i32 %39, -1099, !dbg !1186
  br i1 %40, label %89, label %41, !dbg !1187

41:                                               ; preds = %36
  %42 = call ptr @fopen(ptr noundef nonnull %5, ptr noundef nonnull @.str.26) #10, !dbg !1188
    #dbg_value(ptr %42, !1143, !DIExpression(), !1147)
  %43 = icmp eq ptr %42, null, !dbg !1189
  br i1 %43, label %89, label %44, !dbg !1190

44:                                               ; preds = %41
  store i32 827085378, ptr %7, align 4, !dbg !1191, !DIAssignID !1192
    #dbg_assign(i32 827085378, !1142, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1192, ptr %7, !DIExpression(), !1147)
  %45 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1193
  store i32 2608, ptr %45, align 4, !dbg !1194, !DIAssignID !1195
    #dbg_assign(i32 2608, !1142, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1195, ptr %45, !DIExpression(), !1147)
    #dbg_value(ptr @rp_level, !812, !DIExpression(), !1196)
    #dbg_value(i64 2608, !819, !DIExpression(), !1196)
    #dbg_value(ptr @rp_level, !820, !DIExpression(), !1196)
    #dbg_value(i32 -2128831035, !824, !DIExpression(), !1196)
    #dbg_value(i64 0, !825, !DIExpression(), !1198)
  br label %46, !dbg !1199

46:                                               ; preds = %46, %44
  %47 = phi i64 [ 0, %44 ], [ %72, %46 ]
  %48 = phi i32 [ -2128831035, %44 ], [ %71, %46 ]
    #dbg_value(i64 %47, !825, !DIExpression(), !1198)
    #dbg_value(i32 %48, !824, !DIExpression(), !1196)
  %49 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %47, !dbg !1200
  %50 = load i8, ptr %49, align 4, !dbg !1200
  %51 = zext i8 %50 to i32, !dbg !1200
  %52 = xor i32 %48, %51, !dbg !1201
  %53 = mul i32 %52, 16777619, !dbg !1202
    #dbg_value(i32 %53, !824, !DIExpression(), !1196)
    #dbg_value(i64 %47, !825, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1198)
  %54 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %47, !dbg !1200
  %55 = getelementptr inbounds nuw i8, ptr %54, i64 1, !dbg !1200
  %56 = load i8, ptr %55, align 1, !dbg !1200
  %57 = zext i8 %56 to i32, !dbg !1200
  %58 = xor i32 %53, %57, !dbg !1201
  %59 = mul i32 %58, 16777619, !dbg !1203
    #dbg_value(i32 %59, !824, !DIExpression(), !1196)
    #dbg_value(i64 %47, !825, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1198)
  %60 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %47, !dbg !1200
  %61 = getelementptr inbounds nuw i8, ptr %60, i64 2, !dbg !1200
  %62 = load i8, ptr %61, align 2, !dbg !1200
  %63 = zext i8 %62 to i32, !dbg !1200
  %64 = xor i32 %59, %63, !dbg !1201
  %65 = mul i32 %64, 16777619, !dbg !1204
    #dbg_value(i32 %65, !824, !DIExpression(), !1196)
    #dbg_value(i64 %47, !825, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1198)
  %66 = getelementptr inbounds nuw i8, ptr @rp_level, i64 %47, !dbg !1200
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 3, !dbg !1200
  %68 = load i8, ptr %67, align 1, !dbg !1200
  %69 = zext i8 %68 to i32, !dbg !1200
  %70 = xor i32 %65, %69, !dbg !1201
  %71 = mul i32 %70, 16777619, !dbg !1205
    #dbg_value(i32 %71, !824, !DIExpression(), !1196)
  %72 = add nuw nsw i64 %47, 4, !dbg !1206
    #dbg_value(i64 %72, !825, !DIExpression(), !1198)
  %73 = icmp eq i64 %72, 2608, !dbg !1207
  br i1 %73, label %74, label %46, !dbg !1208, !llvm.loop !1209

74:                                               ; preds = %46
  %75 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1212
  store i32 %71, ptr %75, align 4, !dbg !1213, !DIAssignID !1214
    #dbg_assign(i32 %71, !1142, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1214, ptr %75, !DIExpression(), !1147)
  %76 = call i64 @fwrite(ptr noundef nonnull %7, i64 noundef 12, i64 noundef 1, ptr noundef nonnull %42) #10, !dbg !1215
  %77 = icmp eq i64 %76, 1, !dbg !1216
  br i1 %77, label %80, label %78, !dbg !1217

78:                                               ; preds = %74
    #dbg_value(i1 true, !1144, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1147)
  %79 = call i32 @fclose(ptr noundef nonnull %42) #10, !dbg !1218
    #dbg_value(i32 poison, !1144, !DIExpression(), !1147)
  br label %89, !dbg !1220

80:                                               ; preds = %74
  %81 = call i64 @fwrite(ptr noundef nonnull @rp_level, i64 noundef 1, i64 noundef 2608, ptr noundef nonnull %42) #10, !dbg !1222
  %82 = icmp ne i64 %81, 2608, !dbg !1223
    #dbg_value(i1 %82, !1144, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1147)
  %83 = call i32 @fclose(ptr noundef nonnull %42) #10, !dbg !1218
  %84 = icmp ne i32 %83, 0, !dbg !1224
    #dbg_value(i32 poison, !1144, !DIExpression(), !1147)
  %85 = select i1 %84, i1 true, i1 %82, !dbg !1225
  br i1 %85, label %89, label %86, !dbg !1226

86:                                               ; preds = %80
  %87 = call i32 @MoveFileExA(ptr noundef nonnull %5, ptr noundef nonnull %4, i32 noundef 9) #10, !dbg !1227
  %88 = icmp eq i32 %87, 0, !dbg !1229
  br i1 %88, label %89, label %91, !dbg !1230

89:                                               ; preds = %78, %86, %80, %24, %36, %41
    #dbg_label(!1145, !1231)
  %90 = call ptr @memcpy(ptr noundef nonnull %15, ptr noundef nonnull %6, i64 noundef 8) #10, !dbg !1232
  br label %91, !dbg !1233

91:                                               ; preds = %86, %3, %89
  %92 = phi i32 [ 0, %89 ], [ 0, %3 ], [ 1, %86 ], !dbg !1147
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1234
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1234
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1234
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1234
  ret i32 %92, !dbg !1235
}

; Function Attrs: noimplicitfloat
declare !dbg !1236 dso_local i32 @Port_NetSession() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1237 dso_local i32 @Port_NetActive() local_unnamed_addr #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #7

; Function Attrs: noimplicitfloat nounwind
declare !dbg !1238 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #7

; Function Attrs: noimplicitfloat
declare !dbg !1244 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1248 dso_local void @MenuText_Relabel(i32 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1251 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1255 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1258 dso_local i32 @fgetc(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #9

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nounwind willreturn memory(readwrite, argmem: write, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nofree noimplicitfloat norecurse nounwind memory(readwrite, argmem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #8 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #11 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #12 = { nounwind }

!llvm.dbg.cu = !{!10}
!llvm.module.flags = !{!222, !223, !224, !225, !226, !227, !228}
!llvm.ident = !{!229}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "kNames", scope: !2, file: !3, line: 72, type: !68, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "Port_ModesName", scope: !3, file: !3, line: 71, type: !4, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !216, keyInstructions: true)
!3 = !DIFile(filename: "port/src/plat_modes.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !9}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!8 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = distinct !DICompileUnit(language: DW_LANG_C99, file: !11, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !12, retainedTypes: !22, globals: !27, splitDebugInlining: false, nameTableKind: None)
!11 = !DIFile(filename: "/src/port/src/plat_modes.c", directory: "/src")
!12 = !{!13}
!13 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !14, line: 33, baseType: !15, size: 32, elements: !16)
!14 = !DIFile(filename: "port/src/plat_fighters.h", directory: "/src")
!15 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!16 = !{!17, !18, !19, !20, !21}
!17 = !DIEnumerator(name: "PORT_MODE_NONE", value: 0)
!18 = !DIEnumerator(name: "PORT_MODE_TEAM", value: 1)
!19 = !DIEnumerator(name: "PORT_MODE_FFA", value: 2)
!20 = !DIEnumerator(name: "PORT_MODE_TRAINING", value: 3)
!21 = !DIEnumerator(name: "PORT_MODE_COUNT", value: 4)
!22 = !{!15, !23, !9, !26}
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !24, line: 40, baseType: !25)
!24 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!25 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!27 = !{!28, !33, !38, !43, !0, !48, !50, !52, !54, !59, !61, !63, !72, !80, !85, !90, !95, !100, !105, !107, !112, !117, !122, !124, !129, !134, !137, !139, !145, !147, !152, !155, !157, !159, !161, !163, !165, !167, !176, !181, !186, !191, !193, !196, !198, !200, !202, !207, !209, !211}
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !3, line: 72, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 8, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 1)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !3, line: 72, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 12)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !3, line: 72, type: !40, isLocal: true, isDefinition: true)
!40 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 104, elements: !41)
!41 = !{!42}
!42 = !DISubrange(count: 13)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(scope: null, file: !3, line: 72, type: !45, isLocal: true, isDefinition: true)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 72, elements: !46)
!46 = !{!47}
!47 = !DISubrange(count: 9)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !3, line: 78, type: !35, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !3, line: 84, type: !40, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !3, line: 96, type: !45, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !3, line: 96, type: !56, isLocal: true, isDefinition: true)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 80, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 10)
!59 = !DIGlobalVariableExpression(var: !60, expr: !DIExpression())
!60 = distinct !DIGlobalVariable(scope: null, file: !3, line: 96, type: !56, isLocal: true, isDefinition: true)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !3, line: 96, type: !56, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(name: "kNames", scope: !65, file: !3, line: 96, type: !68, isLocal: true, isDefinition: true)
!65 = distinct !DISubprogram(name: "Port_ModesPlayersName", scope: !3, file: !3, line: 95, type: !4, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !66, keyInstructions: true)
!66 = !{!67}
!67 = !DILocalVariable(name: "n", arg: 1, scope: !65, file: !3, line: 95, type: !9)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !69, size: 256, elements: !70)
!69 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !6)
!70 = !{!71}
!71 = !DISubrange(count: 4)
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "said", scope: !74, file: !3, line: 116, type: !9, isLocal: true, isDefinition: true)
!74 = distinct !DISubprogram(name: "Port_ModesSheets", scope: !3, file: !3, line: 112, type: !75, scopeLine: 112, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !77, keyInstructions: true)
!75 = !DISubroutineType(types: !76)
!76 = !{null, !9, !9}
!77 = !{!78, !79}
!78 = !DILocalVariable(name: "off", arg: 1, scope: !74, file: !3, line: 112, type: !9)
!79 = !DILocalVariable(name: "on", arg: 2, scope: !74, file: !3, line: 112, type: !9)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !3, line: 119, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 1448, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 181)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !3, line: 131, type: !87, isLocal: true, isDefinition: true)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 504, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 63)
!90 = !DIGlobalVariableExpression(var: !91, expr: !DIExpression())
!91 = distinct !DIGlobalVariable(scope: null, file: !3, line: 169, type: !92, isLocal: true, isDefinition: true)
!92 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 184, elements: !93)
!93 = !{!94}
!94 = !DISubrange(count: 23)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !3, line: 176, type: !97, isLocal: true, isDefinition: true)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 480, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 60)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !3, line: 176, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 16)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !3, line: 176, type: !102, isLocal: true, isDefinition: true)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !3, line: 196, type: !109, isLocal: true, isDefinition: true)
!109 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 328, elements: !110)
!110 = !{!111}
!111 = !DISubrange(count: 41)
!112 = !DIGlobalVariableExpression(var: !113, expr: !DIExpression())
!113 = distinct !DIGlobalVariable(scope: null, file: !3, line: 197, type: !114, isLocal: true, isDefinition: true)
!114 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 176, elements: !115)
!115 = !{!116}
!116 = !DISubrange(count: 22)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !3, line: 217, type: !119, isLocal: true, isDefinition: true)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 544, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 68)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !3, line: 231, type: !114, isLocal: true, isDefinition: true)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !3, line: 234, type: !126, isLocal: true, isDefinition: true)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 136, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 17)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !3, line: 234, type: !131, isLocal: true, isDefinition: true)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 16, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 2)
!134 = !DIGlobalVariableExpression(var: !135, expr: !DIExpression())
!135 = distinct !DIGlobalVariable(scope: null, file: !3, line: 236, type: !136, isLocal: true, isDefinition: true)
!136 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 32, elements: !70)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !3, line: 239, type: !136, isLocal: true, isDefinition: true)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !141, line: 14, type: !142, isLocal: true, isDefinition: true)
!141 = !DIFile(filename: "port/include/mod_roster_presets.inc", directory: "/src")
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 40, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 5)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !141, line: 14, type: !142, isLocal: true, isDefinition: true)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !141, line: 14, type: !149, isLocal: true, isDefinition: true)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 24, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 3)
!152 = !DIGlobalVariableExpression(var: !153, expr: !DIExpression())
!153 = distinct !DIGlobalVariable(name: "sHint", scope: !10, file: !3, line: 49, type: !154, isLocal: true, isDefinition: true)
!154 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !9)
!155 = !DIGlobalVariableExpression(var: !156, expr: !DIExpression())
!156 = distinct !DIGlobalVariable(name: "sSet", scope: !10, file: !3, line: 50, type: !154, isLocal: true, isDefinition: true)
!157 = !DIGlobalVariableExpression(var: !158, expr: !DIExpression())
!158 = distinct !DIGlobalVariable(name: "sCursor", scope: !10, file: !3, line: 51, type: !154, isLocal: true, isDefinition: true)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(name: "sReady", scope: !10, file: !3, line: 52, type: !9, isLocal: true, isDefinition: true)
!161 = !DIGlobalVariableExpression(var: !162, expr: !DIExpression())
!162 = distinct !DIGlobalVariable(name: "sPlayers", scope: !10, file: !3, line: 55, type: !154, isLocal: true, isDefinition: true)
!163 = !DIGlobalVariableExpression(var: !164, expr: !DIExpression())
!164 = distinct !DIGlobalVariable(name: "sEntered", scope: !10, file: !3, line: 56, type: !9, isLocal: true, isDefinition: true)
!165 = !DIGlobalVariableExpression(var: !166, expr: !DIExpression())
!166 = distinct !DIGlobalVariable(name: "sReads", scope: !10, file: !3, line: 57, type: !15, isLocal: true, isDefinition: true)
!167 = !DIGlobalVariableExpression(var: !168, expr: !DIExpression())
!168 = distinct !DIGlobalVariable(name: "rp_items", scope: !10, file: !141, line: 9, type: !169, isLocal: true, isDefinition: true)
!169 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 125184, elements: !173)
!170 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !171, line: 38, baseType: !172)
!171 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!172 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!173 = !{!174, !151, !175}
!174 = !DISubrange(count: 326)
!175 = !DISubrange(count: 8)
!176 = !DIGlobalVariableExpression(var: !177, expr: !DIExpression())
!177 = distinct !DIGlobalVariable(name: "rp_level", scope: !10, file: !141, line: 23, type: !178, isLocal: true, isDefinition: true)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !179, size: 20864, elements: !180)
!179 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !171, line: 40, baseType: !15)
!180 = !{!174, !133}
!181 = !DIGlobalVariableExpression(var: !182, expr: !DIExpression())
!182 = distinct !DIGlobalVariable(name: "on", scope: !183, file: !3, line: 60, type: !9, isLocal: true, isDefinition: true)
!183 = distinct !DISubprogram(name: "logging", scope: !3, file: !3, line: 59, type: !184, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, keyInstructions: true)
!184 = !DISubroutineType(types: !185)
!185 = !{!9}
!186 = !DIGlobalVariableExpression(var: !187, expr: !DIExpression())
!187 = distinct !DIGlobalVariable(scope: null, file: !3, line: 62, type: !188, isLocal: true, isDefinition: true)
!188 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 112, elements: !189)
!189 = !{!190}
!190 = !DISubrange(count: 14)
!191 = !DIGlobalVariableExpression(var: !192, expr: !DIExpression())
!192 = distinct !DIGlobalVariable(name: "sRowCount", scope: !10, file: !3, line: 54, type: !9, isLocal: true, isDefinition: true)
!193 = !DIGlobalVariableExpression(var: !194, expr: !DIExpression())
!194 = distinct !DIGlobalVariable(name: "sRows", scope: !10, file: !3, line: 53, type: !195, isLocal: true, isDefinition: true)
!195 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !70)
!196 = !DIGlobalVariableExpression(var: !197, expr: !DIExpression())
!197 = distinct !DIGlobalVariable(scope: null, file: !141, line: 12, type: !149, isLocal: true, isDefinition: true)
!198 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression())
!199 = distinct !DIGlobalVariable(name: "rp_loaded", scope: !10, file: !141, line: 9, type: !9, isLocal: true, isDefinition: true)
!200 = !DIGlobalVariableExpression(var: !201, expr: !DIExpression())
!201 = distinct !DIGlobalVariable(scope: null, file: !141, line: 11, type: !56, isLocal: true, isDefinition: true)
!202 = !DIGlobalVariableExpression(var: !203, expr: !DIExpression())
!203 = distinct !DIGlobalVariable(scope: null, file: !141, line: 11, type: !204, isLocal: true, isDefinition: true)
!204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 48, elements: !205)
!205 = !{!206}
!206 = !DISubrange(count: 6)
!207 = !DIGlobalVariableExpression(var: !208, expr: !DIExpression())
!208 = distinct !DIGlobalVariable(scope: null, file: !141, line: 11, type: !92, isLocal: true, isDefinition: true)
!209 = !DIGlobalVariableExpression(var: !210, expr: !DIExpression())
!210 = distinct !DIGlobalVariable(name: "rp_level_loaded", scope: !10, file: !141, line: 23, type: !9, isLocal: true, isDefinition: true)
!211 = !DIGlobalVariableExpression(var: !212, expr: !DIExpression())
!212 = distinct !DIGlobalVariable(scope: null, file: !141, line: 24, type: !213, isLocal: true, isDefinition: true)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 192, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 24)
!216 = !{!217}
!217 = !DILocalVariable(name: "mode", arg: 1, scope: !2, file: !3, line: 71, type: !9)
!218 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!219 = !DIGlobalVariableExpression(var: !164, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 40, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!220 = !DIGlobalVariableExpression(var: !199, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!221 = !DIGlobalVariableExpression(var: !210, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!222 = !{i32 7, !"Dwarf Version", i32 4}
!223 = !{i32 2, !"Debug Info Version", i32 3}
!224 = !{i32 1, !"wchar_size", i32 2}
!225 = !{i32 8, !"PIC Level", i32 2}
!226 = !{i32 7, !"uwtable", i32 2}
!227 = !{i32 1, !"MaxTLSAlign", i32 65536}
!228 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!229 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!230 = !DILocation(line: 0, scope: !2)
!231 = !DILocation(line: 73, column: 34, scope: !2, atomGroup: 2, atomRank: 1)
!232 = !DILocation(line: 73, column: 62, scope: !2)
!233 = !DILocation(line: 73, column: 12, scope: !2)
!234 = !DILocation(line: 73, column: 12, scope: !2, atomGroup: 1, atomRank: 2)
!235 = !DILocation(line: 73, column: 5, scope: !2, atomGroup: 1, atomRank: 1)
!236 = distinct !DISubprogram(name: "Port_ModesFight", scope: !3, file: !3, line: 77, type: !184, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !237, keyInstructions: true)
!237 = !{!238}
!238 = !DILocalVariable(name: "m", scope: !236, file: !3, line: 78, type: !9)
!239 = !DILocation(line: 78, column: 13, scope: !236, atomGroup: 1, atomRank: 2)
!240 = !DILocation(line: 0, scope: !236)
!241 = !DILocation(line: 79, column: 31, scope: !236, atomGroup: 3, atomRank: 1)
!242 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !244)
!243 = distinct !DISubprogram(name: "online", scope: !3, file: !3, line: 67, type: !184, scopeLine: 67, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, keyInstructions: true)
!244 = distinct !DILocation(line: 79, column: 58, scope: !236)
!245 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !244, atomGroup: 2, atomRank: 2)
!246 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !244, atomGroup: 2, atomRank: 1)
!247 = !DILocation(line: 68, column: 33, scope: !243, inlinedAt: !244)
!248 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !244)
!249 = !DILocation(line: 79, column: 12, scope: !236)
!250 = !DILocation(line: 79, column: 12, scope: !236, atomGroup: 6, atomRank: 2)
!251 = !DILocation(line: 79, column: 5, scope: !236, atomGroup: 6, atomRank: 1)
!252 = !DISubprogram(name: "Port_Setting", scope: !3, file: !3, line: 38, type: !253, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!253 = !DISubroutineType(types: !254)
!254 = !{!9, !6, !9}
!255 = distinct !DISubprogram(name: "Port_ModesCount", scope: !3, file: !3, line: 83, type: !184, scopeLine: 83, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !256, keyInstructions: true)
!256 = !{!257}
!257 = !DILocalVariable(name: "n", scope: !255, file: !3, line: 84, type: !9)
!258 = !DILocation(line: 84, column: 13, scope: !255, atomGroup: 1, atomRank: 2)
!259 = !DILocation(line: 0, scope: !255)
!260 = !DILocation(line: 78, column: 13, scope: !236, inlinedAt: !261, atomGroup: 1, atomRank: 2)
!261 = distinct !DILocation(line: 85, column: 12, scope: !255)
!262 = !DILocation(line: 0, scope: !236, inlinedAt: !261)
!263 = !DILocation(line: 79, column: 31, scope: !236, inlinedAt: !261, atomGroup: 3, atomRank: 1)
!264 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !265)
!265 = distinct !DILocation(line: 79, column: 58, scope: !236, inlinedAt: !261)
!266 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !265, atomGroup: 2, atomRank: 2)
!267 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !265, atomGroup: 2, atomRank: 1)
!268 = !DILocation(line: 68, column: 33, scope: !243, inlinedAt: !265)
!269 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !265)
!270 = !DILocation(line: 79, column: 12, scope: !236, inlinedAt: !261)
!271 = !DILocation(line: 85, column: 48, scope: !255, atomGroup: 3, atomRank: 1)
!272 = !DILocation(line: 85, column: 48, scope: !255)
!273 = !DILocation(line: 85, column: 5, scope: !255, atomGroup: 6, atomRank: 1)
!274 = distinct !DISubprogram(name: "Port_ModesView", scope: !3, file: !3, line: 88, type: !275, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !285, keyInstructions: true)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !277}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !278, size: 64)
!278 = !DIDerivedType(tag: DW_TAG_typedef, name: "PortModesView", file: !14, line: 40, baseType: !279)
!279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PortModesView", file: !14, line: 35, size: 128, elements: !280)
!280 = !{!281, !282, !283, !284}
!281 = !DIDerivedType(tag: DW_TAG_member, name: "hint", scope: !279, file: !14, line: 36, baseType: !9, size: 32)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !279, file: !14, line: 37, baseType: !9, size: 32, offset: 32)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !279, file: !14, line: 38, baseType: !9, size: 32, offset: 64)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "players", scope: !279, file: !14, line: 39, baseType: !9, size: 32, offset: 96)
!285 = !{!286}
!286 = !DILocalVariable(name: "out", arg: 1, scope: !274, file: !3, line: 88, type: !277)
!287 = !DILocation(line: 0, scope: !274)
!288 = !DILocation(line: 89, column: 17, scope: !274)
!289 = !DILocation(line: 89, column: 23, scope: !274, atomGroup: 1, atomRank: 3)
!290 = !DILocation(line: 89, column: 23, scope: !274, atomGroup: 1, atomRank: 2)
!291 = !DILocation(line: 89, column: 15, scope: !274, atomGroup: 1, atomRank: 1)
!292 = !DILocation(line: 90, column: 16, scope: !274, atomGroup: 2, atomRank: 2)
!293 = !DILocation(line: 90, column: 10, scope: !274)
!294 = !DILocation(line: 90, column: 14, scope: !274, atomGroup: 2, atomRank: 1)
!295 = !DILocation(line: 91, column: 19, scope: !274, atomGroup: 3, atomRank: 2)
!296 = !DILocation(line: 91, column: 10, scope: !274)
!297 = !DILocation(line: 91, column: 17, scope: !274, atomGroup: 3, atomRank: 1)
!298 = !DILocation(line: 92, column: 20, scope: !274, atomGroup: 4, atomRank: 2)
!299 = !DILocation(line: 92, column: 10, scope: !274)
!300 = !DILocation(line: 92, column: 18, scope: !274, atomGroup: 4, atomRank: 1)
!301 = !DILocation(line: 93, column: 1, scope: !274, atomGroup: 5, atomRank: 1)
!302 = !DILocation(line: 0, scope: !65)
!303 = !DILocation(line: 97, column: 19, scope: !65, atomGroup: 2, atomRank: 1)
!304 = !DILocation(line: 97, column: 31, scope: !65)
!305 = !DILocation(line: 97, column: 12, scope: !65)
!306 = !DILocation(line: 97, column: 12, scope: !65, atomGroup: 1, atomRank: 2)
!307 = !DILocation(line: 97, column: 5, scope: !65, atomGroup: 1, atomRank: 1)
!308 = distinct !DISubprogram(name: "Port_ModesPad", scope: !3, file: !3, line: 101, type: !309, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !311, keyInstructions: true)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !9}
!311 = !{!312}
!312 = !DILocalVariable(name: "socket", arg: 1, scope: !308, file: !3, line: 101, type: !9)
!313 = !DILocation(line: 0, scope: !308)
!314 = !DILocation(line: 102, column: 16, scope: !315, atomGroup: 1, atomRank: 2)
!315 = distinct !DILexicalBlock(scope: !308, file: !3, line: 102, column: 9)
!316 = !DILocation(line: 102, column: 16, scope: !315, atomGroup: 1, atomRank: 1)
!317 = !DILocation(line: 103, column: 15, scope: !318)
!318 = distinct !DILexicalBlock(scope: !315, file: !3, line: 102, column: 22)
!319 = !DILocation(line: 103, column: 15, scope: !318, atomGroup: 2, atomRank: 2)
!320 = !DILocation(line: 103, column: 15, scope: !318, atomGroup: 2, atomRank: 1)
!321 = !DILocation(line: 104, column: 13, scope: !322)
!322 = distinct !DILexicalBlock(scope: !318, file: !3, line: 104, column: 13)
!323 = !DILocation(line: 104, column: 19, scope: !322, atomGroup: 3, atomRank: 2)
!324 = !DILocation(line: 104, column: 19, scope: !322, atomGroup: 3, atomRank: 1)
!325 = !DILocation(line: 105, column: 18, scope: !326)
!326 = distinct !DILexicalBlock(scope: !322, file: !3, line: 104, column: 24)
!327 = !DILocation(line: 105, column: 18, scope: !326, atomGroup: 4, atomRank: 2)
!328 = !DILocation(line: 105, column: 18, scope: !326, atomGroup: 4, atomRank: 1)
!329 = !DILocation(line: 106, column: 9, scope: !326)
!330 = !DILocation(line: 108, column: 1, scope: !308, atomGroup: 5, atomRank: 1)
!331 = !DILocation(line: 0, scope: !74)
!332 = !DILocation(line: 113, column: 10, scope: !74, atomGroup: 1, atomRank: 1)
!333 = !DILocation(line: 114, column: 14, scope: !74, atomGroup: 2, atomRank: 2)
!334 = !DILocation(line: 114, column: 12, scope: !74, atomGroup: 2, atomRank: 1)
!335 = !DILocation(line: 115, column: 10, scope: !336, atomGroup: 3, atomRank: 2)
!336 = distinct !DILexicalBlock(scope: !74, file: !3, line: 115, column: 9)
!337 = !DILocation(line: 115, column: 9, scope: !336, atomGroup: 3, atomRank: 1)
!338 = !DILocation(line: 118, column: 18, scope: !339, atomGroup: 5, atomRank: 1)
!339 = distinct !DILexicalBlock(scope: !340, file: !3, line: 117, column: 20)
!340 = distinct !DILexicalBlock(scope: !341, file: !3, line: 117, column: 13)
!341 = distinct !DILexicalBlock(scope: !336, file: !3, line: 115, column: 18)
!342 = !DILocation(line: 119, column: 22, scope: !339)
!343 = !DILocation(line: 119, column: 13, scope: !339)
!344 = !DILocation(line: 121, column: 9, scope: !339)
!345 = !DILocation(line: 123, column: 1, scope: !74, atomGroup: 6, atomRank: 1)
!346 = !DISubprogram(name: "MenuText_RelabelSheets", scope: !3, file: !3, line: 42, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!347 = !DISubroutineType(types: !348)
!348 = !{!9, !15, !15}
!349 = distinct !DISubprogram(name: "fprintf", scope: !350, file: !350, line: 343, type: !351, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !366, keyInstructions: true)
!350 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!351 = !DISubroutineType(cc: DW_CC_nocall, types: !352)
!352 = !{!9, !353, !6, null}
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !354, size: 64)
!354 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !350, line: 34, baseType: !355)
!355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !350, line: 24, size: 384, align: 64, elements: !356)
!356 = !{!357, !359, !360, !361, !362, !363, !364, !365}
!357 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !355, file: !350, line: 25, baseType: !358, size: 64)
!358 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 64)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !355, file: !350, line: 26, baseType: !9, size: 32, offset: 64)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !355, file: !350, line: 27, baseType: !358, size: 64, offset: 128)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !355, file: !350, line: 28, baseType: !9, size: 32, offset: 192)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !355, file: !350, line: 29, baseType: !9, size: 32, offset: 224)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !355, file: !350, line: 30, baseType: !9, size: 32, offset: 256)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !355, file: !350, line: 31, baseType: !9, size: 32, offset: 288)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !355, file: !350, line: 32, baseType: !358, size: 64, offset: 320)
!366 = !{!367, !368, !369, !370}
!367 = !DILocalVariable(name: "__stream", arg: 1, scope: !349, file: !350, line: 343, type: !353)
!368 = !DILocalVariable(name: "__format", arg: 2, scope: !349, file: !350, line: 343, type: !6)
!369 = !DILocalVariable(name: "__retval", scope: !349, file: !350, line: 345, type: !9)
!370 = !DILocalVariable(name: "__local_argv", scope: !349, file: !350, line: 346, type: !371)
!371 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !3, baseType: !358)
!372 = distinct !DIAssignID()
!373 = !DILocation(line: 0, scope: !349)
!374 = !DILocation(line: 346, column: 3, scope: !349)
!375 = !DILocation(line: 346, column: 35, scope: !349)
!376 = !DILocation(line: 347, column: 52, scope: !349)
!377 = !DILocation(line: 347, column: 14, scope: !349, atomGroup: 1, atomRank: 2)
!378 = !DILocation(line: 348, column: 3, scope: !349)
!379 = !DILocation(line: 350, column: 1, scope: !349)
!380 = !DILocation(line: 349, column: 3, scope: !349, atomGroup: 3, atomRank: 1)
!381 = !DISubprogram(name: "__acrt_iob_func", scope: !350, file: !350, line: 80, type: !382, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = !DISubroutineType(types: !383)
!383 = !{!353, !15}
!384 = distinct !DISubprogram(name: "Port_ModesMenu", scope: !3, file: !3, line: 126, type: !184, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, keyInstructions: true)
!385 = !DILocation(line: 127, column: 10, scope: !386)
!386 = distinct !DILexicalBlock(scope: !384, file: !3, line: 127, column: 9)
!387 = !DILocation(line: 127, column: 10, scope: !386, atomGroup: 1, atomRank: 2)
!388 = !DILocation(line: 127, column: 17, scope: !386, atomGroup: 1, atomRank: 1)
!389 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !390)
!390 = distinct !DILocation(line: 127, column: 20, scope: !386)
!391 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !390, atomGroup: 2, atomRank: 2)
!392 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !390, atomGroup: 2, atomRank: 1)
!393 = !DILocation(line: 68, column: 33, scope: !243, inlinedAt: !390)
!394 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !390)
!395 = !DILocation(line: 127, column: 17, scope: !386, atomGroup: 2, atomRank: 1)
!396 = !DILocation(line: 130, column: 9, scope: !397)
!397 = distinct !DILexicalBlock(scope: !384, file: !3, line: 130, column: 9)
!398 = !DILocation(line: 130, column: 15, scope: !397, atomGroup: 4, atomRank: 2)
!399 = !DILocation(line: 130, column: 20, scope: !397, atomGroup: 4, atomRank: 1)
!400 = !DILocation(line: 61, column: 9, scope: !401, inlinedAt: !402)
!401 = distinct !DILexicalBlock(scope: !183, file: !3, line: 61, column: 9)
!402 = distinct !DILocation(line: 130, column: 23, scope: !397)
!403 = !DILocation(line: 61, column: 12, scope: !401, inlinedAt: !402, atomGroup: 1, atomRank: 2)
!404 = !DILocation(line: 61, column: 12, scope: !401, inlinedAt: !402, atomGroup: 1, atomRank: 1)
!405 = !DILocation(line: 62, column: 14, scope: !406, inlinedAt: !402)
!406 = distinct !DILexicalBlock(scope: !401, file: !3, line: 61, column: 17)
!407 = !DILocation(line: 62, column: 38, scope: !406, inlinedAt: !402, atomGroup: 2, atomRank: 3)
!408 = !DILocation(line: 62, column: 38, scope: !406, inlinedAt: !402, atomGroup: 2, atomRank: 2)
!409 = !DILocation(line: 62, column: 12, scope: !406, inlinedAt: !402, atomGroup: 2, atomRank: 1)
!410 = !DILocation(line: 63, column: 5, scope: !406, inlinedAt: !402)
!411 = !DILocation(line: 64, column: 12, scope: !183, inlinedAt: !402, atomGroup: 3, atomRank: 2)
!412 = !DILocation(line: 130, column: 23, scope: !397, atomGroup: 5, atomRank: 2)
!413 = !DILocation(line: 130, column: 20, scope: !397, atomGroup: 5, atomRank: 1)
!414 = !DILocation(line: 131, column: 18, scope: !415)
!415 = distinct !DILexicalBlock(scope: !397, file: !3, line: 130, column: 34)
!416 = !DILocation(line: 131, column: 106, scope: !415)
!417 = !DILocation(line: 131, column: 114, scope: !415)
!418 = !DILocation(line: 131, column: 9, scope: !415)
!419 = !DILocation(line: 132, column: 5, scope: !415)
!420 = !DILocation(line: 133, column: 11, scope: !384, atomGroup: 6, atomRank: 1)
!421 = !DILocation(line: 134, column: 5, scope: !384, atomGroup: 7, atomRank: 1)
!422 = !DILocation(line: 0, scope: !384)
!423 = !DILocation(line: 135, column: 1, scope: !384, atomGroup: 8, atomRank: 1)
!424 = distinct !DISubprogram(name: "Port_ModesShowPlayers", scope: !3, file: !3, line: 159, type: !425, scopeLine: 159, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !429, keyInstructions: true)
!425 = !DISubroutineType(types: !426)
!426 = !{null, !427}
!427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !428, size: 64)
!428 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!429 = !{!430}
!430 = !DILocalVariable(name: "rows", arg: 1, scope: !424, file: !3, line: 159, type: !427)
!431 = !DILocation(line: 0, scope: !424)
!432 = !DILocalVariable(name: "rows", arg: 1, scope: !433, file: !3, line: 141, type: !427)
!433 = distinct !DISubprogram(name: "show_names", scope: !3, file: !3, line: 141, type: !434, scopeLine: 141, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !436, keyInstructions: true)
!434 = !DISubroutineType(types: !435)
!435 = !{null, !427, !9, !9}
!436 = !{!432, !437, !438, !439}
!437 = !DILocalVariable(name: "n", arg: 2, scope: !433, file: !3, line: 141, type: !9)
!438 = !DILocalVariable(name: "players", arg: 3, scope: !433, file: !3, line: 141, type: !9)
!439 = !DILocalVariable(name: "i", scope: !433, file: !3, line: 142, type: !9)
!440 = !DILocation(line: 0, scope: !433, inlinedAt: !441)
!441 = distinct !DILocation(line: 160, column: 5, scope: !424)
!442 = !DILocation(line: 144, column: 21, scope: !443, inlinedAt: !441)
!443 = distinct !DILexicalBlock(scope: !444, file: !3, line: 144, column: 5)
!444 = distinct !DILexicalBlock(scope: !433, file: !3, line: 144, column: 5)
!445 = !DILocation(line: 144, column: 19, scope: !443, inlinedAt: !441, atomGroup: 38, atomRank: 1)
!446 = !DILocation(line: 144, column: 5, scope: !444, inlinedAt: !441, atomGroup: 39, atomRank: 1)
!447 = !DILocation(line: 145, column: 26, scope: !448, inlinedAt: !441)
!448 = distinct !DILexicalBlock(scope: !443, file: !3, line: 144, column: 37)
!449 = !DILocation(line: 145, column: 9, scope: !448, inlinedAt: !441)
!450 = !DILocation(line: 144, column: 33, scope: !443, inlinedAt: !441, atomGroup: 4, atomRank: 2)
!451 = !DILocation(line: 144, column: 19, scope: !443, inlinedAt: !441, atomGroup: 2, atomRank: 1)
!452 = !DILocation(line: 144, column: 5, scope: !444, inlinedAt: !441, atomGroup: 3, atomRank: 1)
!453 = distinct !{!453, !454, !455}
!454 = !DILocation(line: 144, column: 5, scope: !444, inlinedAt: !441)
!455 = !DILocation(line: 146, column: 5, scope: !444, inlinedAt: !441)
!456 = !DILocation(line: 147, column: 15, scope: !433, inlinedAt: !441, atomGroup: 6, atomRank: 1)
!457 = !DILocation(line: 148, column: 17, scope: !433, inlinedAt: !441, atomGroup: 7, atomRank: 3)
!458 = !DILocation(line: 148, column: 17, scope: !433, inlinedAt: !441, atomGroup: 7, atomRank: 2)
!459 = !DILocation(line: 148, column: 10, scope: !433, inlinedAt: !441, atomGroup: 7, atomRank: 1)
!460 = !DILocation(line: 149, column: 14, scope: !433, inlinedAt: !441, atomGroup: 8, atomRank: 1)
!461 = !DILocation(line: 150, column: 13, scope: !433, inlinedAt: !441, atomGroup: 10, atomRank: 1)
!462 = !DILocation(line: 151, column: 23, scope: !463, inlinedAt: !441, atomGroup: 40, atomRank: 1)
!463 = distinct !DILexicalBlock(scope: !464, file: !3, line: 151, column: 5)
!464 = distinct !DILexicalBlock(scope: !433, file: !3, line: 151, column: 5)
!465 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !441, atomGroup: 15, atomRank: 2)
!466 = distinct !DILexicalBlock(scope: !463, file: !3, line: 151, column: 61)
!467 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 16, atomRank: 1)
!468 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !441, atomGroup: 15, atomRank: 1)
!469 = !DILocation(line: 153, column: 9, scope: !466, inlinedAt: !441)
!470 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !441)
!471 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !441, atomGroup: 41, atomRank: 2)
!472 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441)
!473 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 42, atomRank: 2)
!474 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 42, atomRank: 1)
!475 = !DILocation(line: 152, column: 9, scope: !466, inlinedAt: !441)
!476 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !441, atomGroup: 41, atomRank: 1)
!477 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !441, atomGroup: 45, atomRank: 2)
!478 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 46, atomRank: 2)
!479 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 46, atomRank: 1)
!480 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !441, atomGroup: 45, atomRank: 1)
!481 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !441, atomGroup: 49, atomRank: 2)
!482 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 50, atomRank: 2)
!483 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !441, atomGroup: 50, atomRank: 1)
!484 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !441, atomGroup: 49, atomRank: 1)
!485 = !DILocation(line: 161, column: 1, scope: !424, atomGroup: 1, atomRank: 1)
!486 = distinct !DISubprogram(name: "Port_ModesChoosePlayers", scope: !3, file: !3, line: 166, type: !487, scopeLine: 166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !489, keyInstructions: true)
!487 = !DISubroutineType(types: !488)
!488 = !{!9, !9, !9}
!489 = !{!490, !491}
!490 = !DILocalVariable(name: "entry", arg: 1, scope: !486, file: !3, line: 166, type: !9)
!491 = !DILocalVariable(name: "n", arg: 2, scope: !486, file: !3, line: 166, type: !9)
!492 = !DILocation(line: 0, scope: !486)
!493 = !DILocation(line: 167, column: 5, scope: !486)
!494 = !DILocation(line: 168, column: 31, scope: !486, atomGroup: 1, atomRank: 1)
!495 = !DILocation(line: 168, column: 5, scope: !486)
!496 = !DILocation(line: 169, column: 14, scope: !486)
!497 = !DILocation(line: 0, scope: !2, inlinedAt: !498)
!498 = distinct !DILocation(line: 169, column: 62, scope: !486)
!499 = !DILocation(line: 73, column: 34, scope: !2, inlinedAt: !498, atomGroup: 2, atomRank: 1)
!500 = !DILocation(line: 73, column: 62, scope: !2, inlinedAt: !498)
!501 = !DILocation(line: 73, column: 12, scope: !2, inlinedAt: !498)
!502 = !DILocation(line: 73, column: 12, scope: !2, inlinedAt: !498, atomGroup: 1, atomRank: 2)
!503 = !DILocation(line: 0, scope: !65, inlinedAt: !504)
!504 = distinct !DILocation(line: 169, column: 89, scope: !486)
!505 = !DILocation(line: 97, column: 19, scope: !65, inlinedAt: !504, atomGroup: 2, atomRank: 1)
!506 = !DILocation(line: 97, column: 31, scope: !65, inlinedAt: !504)
!507 = !DILocation(line: 97, column: 12, scope: !65, inlinedAt: !504)
!508 = !DILocation(line: 97, column: 12, scope: !65, inlinedAt: !504, atomGroup: 1, atomRank: 2)
!509 = !DILocation(line: 169, column: 5, scope: !486)
!510 = !DILocation(line: 170, column: 12, scope: !486, atomGroup: 2, atomRank: 2)
!511 = !DILocation(line: 170, column: 5, scope: !486, atomGroup: 2, atomRank: 1)
!512 = !DISubprogram(name: "Port_ModSelectPlayers", scope: !513, file: !513, line: 33, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!513 = !DIFile(filename: "port/include/mod_select.h", directory: "/src")
!514 = !DISubprogram(name: "Port_LocalPlayersMatchSet", scope: !14, file: !14, line: 18, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!515 = distinct !DISubprogram(name: "Port_ModesChoose", scope: !3, file: !3, line: 187, type: !516, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !518, keyInstructions: true)
!516 = !DISubroutineType(types: !517)
!517 = !{!9, !9}
!518 = !{!519, !520}
!519 = !DILocalVariable(name: "entry", arg: 1, scope: !515, file: !3, line: 187, type: !9)
!520 = !DILocalVariable(name: "mode", scope: !515, file: !3, line: 188, type: !9)
!521 = !DILocation(line: 0, scope: !515)
!522 = !DILocation(line: 188, column: 22, scope: !515, atomGroup: 1, atomRank: 2)
!523 = !DILocation(line: 190, column: 32, scope: !524, atomGroup: 2, atomRank: 1)
!524 = distinct !DILexicalBlock(scope: !515, file: !3, line: 190, column: 9)
!525 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !526)
!526 = distinct !DILocation(line: 190, column: 62, scope: !524)
!527 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !526, atomGroup: 2, atomRank: 2)
!528 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !526, atomGroup: 2, atomRank: 1)
!529 = !DILocation(line: 68, column: 33, scope: !243, inlinedAt: !526)
!530 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !526)
!531 = !DILocation(line: 190, column: 59, scope: !524, atomGroup: 4, atomRank: 1)
!532 = !DILocation(line: 193, column: 5, scope: !515)
!533 = !DILocation(line: 194, column: 43, scope: !515)
!534 = !DILocation(line: 194, column: 38, scope: !515)
!535 = !DILocation(line: 194, column: 5, scope: !515)
!536 = !DILocation(line: 195, column: 5, scope: !515)
!537 = !DILocation(line: 196, column: 14, scope: !515)
!538 = !DILocation(line: 0, scope: !2, inlinedAt: !539)
!539 = distinct !DILocation(line: 196, column: 80, scope: !515)
!540 = !DILocation(line: 73, column: 62, scope: !2, inlinedAt: !539)
!541 = !DILocation(line: 196, column: 5, scope: !515)
!542 = !DILocation(line: 198, column: 14, scope: !515, atomGroup: 6, atomRank: 1)
!543 = !DILocation(line: 199, column: 5, scope: !515, atomGroup: 7, atomRank: 1)
!544 = !DILocation(line: 200, column: 1, scope: !515, atomGroup: 8, atomRank: 1)
!545 = distinct !DISubprogram(name: "Port_ModesShow", scope: !3, file: !3, line: 173, type: !425, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !546, keyInstructions: true)
!546 = !{!547}
!547 = !DILocalVariable(name: "rows", arg: 1, scope: !545, file: !3, line: 173, type: !427)
!548 = !DILocation(line: 0, scope: !545)
!549 = !DILocation(line: 0, scope: !433, inlinedAt: !550)
!550 = distinct !DILocation(line: 174, column: 5, scope: !545)
!551 = !DILocation(line: 144, column: 21, scope: !443, inlinedAt: !550)
!552 = !DILocation(line: 144, column: 19, scope: !443, inlinedAt: !550, atomGroup: 38, atomRank: 1)
!553 = !DILocation(line: 144, column: 5, scope: !444, inlinedAt: !550, atomGroup: 39, atomRank: 1)
!554 = !DILocation(line: 145, column: 26, scope: !448, inlinedAt: !550)
!555 = !DILocation(line: 145, column: 9, scope: !448, inlinedAt: !550)
!556 = !DILocation(line: 144, column: 33, scope: !443, inlinedAt: !550, atomGroup: 4, atomRank: 2)
!557 = !DILocation(line: 144, column: 19, scope: !443, inlinedAt: !550, atomGroup: 2, atomRank: 1)
!558 = !DILocation(line: 144, column: 5, scope: !444, inlinedAt: !550, atomGroup: 3, atomRank: 1)
!559 = distinct !{!559, !560, !561}
!560 = !DILocation(line: 144, column: 5, scope: !444, inlinedAt: !550)
!561 = !DILocation(line: 146, column: 5, scope: !444, inlinedAt: !550)
!562 = !DILocation(line: 147, column: 15, scope: !433, inlinedAt: !550, atomGroup: 6, atomRank: 1)
!563 = !DILocation(line: 148, column: 17, scope: !433, inlinedAt: !550, atomGroup: 7, atomRank: 3)
!564 = !DILocation(line: 148, column: 17, scope: !433, inlinedAt: !550, atomGroup: 7, atomRank: 2)
!565 = !DILocation(line: 148, column: 10, scope: !433, inlinedAt: !550, atomGroup: 7, atomRank: 1)
!566 = !DILocation(line: 149, column: 14, scope: !433, inlinedAt: !550, atomGroup: 8, atomRank: 1)
!567 = !DILocation(line: 150, column: 13, scope: !433, inlinedAt: !550, atomGroup: 10, atomRank: 1)
!568 = !DILocation(line: 151, column: 23, scope: !463, inlinedAt: !550, atomGroup: 40, atomRank: 1)
!569 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !550, atomGroup: 15, atomRank: 2)
!570 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !550, atomGroup: 16, atomRank: 1)
!571 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !550, atomGroup: 15, atomRank: 1)
!572 = !DILocation(line: 153, column: 9, scope: !466, inlinedAt: !550)
!573 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !550)
!574 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !550, atomGroup: 54, atomRank: 2)
!575 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !550)
!576 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !550, atomGroup: 55, atomRank: 2)
!577 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !550, atomGroup: 55, atomRank: 1)
!578 = !DILocation(line: 152, column: 9, scope: !466, inlinedAt: !550)
!579 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !550, atomGroup: 54, atomRank: 1)
!580 = !DILocation(line: 152, column: 30, scope: !466, inlinedAt: !550, atomGroup: 59, atomRank: 2)
!581 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !550, atomGroup: 60, atomRank: 2)
!582 = !DILocation(line: 152, column: 24, scope: !466, inlinedAt: !550, atomGroup: 60, atomRank: 1)
!583 = !DILocation(line: 152, column: 28, scope: !466, inlinedAt: !550, atomGroup: 59, atomRank: 1)
!584 = !DILocation(line: 61, column: 9, scope: !401, inlinedAt: !585)
!585 = distinct !DILocation(line: 175, column: 9, scope: !586)
!586 = distinct !DILexicalBlock(scope: !545, file: !3, line: 175, column: 9)
!587 = !DILocation(line: 61, column: 12, scope: !401, inlinedAt: !585, atomGroup: 1, atomRank: 2)
!588 = !DILocation(line: 61, column: 12, scope: !401, inlinedAt: !585, atomGroup: 1, atomRank: 1)
!589 = !DILocation(line: 62, column: 14, scope: !406, inlinedAt: !585)
!590 = !DILocation(line: 62, column: 38, scope: !406, inlinedAt: !585, atomGroup: 2, atomRank: 3)
!591 = !DILocation(line: 62, column: 38, scope: !406, inlinedAt: !585, atomGroup: 2, atomRank: 2)
!592 = !DILocation(line: 62, column: 12, scope: !406, inlinedAt: !585, atomGroup: 2, atomRank: 1)
!593 = !DILocation(line: 63, column: 5, scope: !406, inlinedAt: !585)
!594 = !DILocation(line: 64, column: 12, scope: !183, inlinedAt: !585, atomGroup: 3, atomRank: 2)
!595 = !DILocation(line: 175, column: 9, scope: !586, atomGroup: 1, atomRank: 2)
!596 = !DILocation(line: 175, column: 9, scope: !586, atomGroup: 1, atomRank: 1)
!597 = !DILocation(line: 176, column: 18, scope: !598)
!598 = distinct !DILexicalBlock(scope: !586, file: !3, line: 175, column: 20)
!599 = !DILocation(line: 176, column: 103, scope: !598)
!600 = !DILocation(line: 177, column: 17, scope: !598)
!601 = !DILocation(line: 177, column: 25, scope: !598)
!602 = !DILocation(line: 176, column: 9, scope: !598)
!603 = !DILocation(line: 178, column: 5, scope: !598)
!604 = !DILocation(line: 179, column: 1, scope: !545, atomGroup: 2, atomRank: 1)
!605 = distinct !DISubprogram(name: "Port_ModesCursor", scope: !3, file: !3, line: 181, type: !309, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !606, keyInstructions: true)
!606 = !{!607}
!607 = !DILocalVariable(name: "entry", arg: 1, scope: !605, file: !3, line: 181, type: !9)
!608 = !DILocation(line: 0, scope: !605)
!609 = !DILocation(line: 182, column: 13, scope: !605, atomGroup: 1, atomRank: 1)
!610 = !DILocation(line: 183, column: 1, scope: !605, atomGroup: 2, atomRank: 1)
!611 = !DISubprogram(name: "Port_SettingSave", scope: !3, file: !3, line: 39, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!612 = !DISubroutineType(types: !613)
!613 = !{null, !6, !9}
!614 = !DISubprogram(name: "Port_SettingsWrite", scope: !3, file: !3, line: 40, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!615 = !DISubroutineType(types: !616)
!616 = !{null}
!617 = distinct !DISubprogram(name: "Port_ModesLeave", scope: !3, file: !3, line: 205, type: !184, scopeLine: 205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !618, keyInstructions: true)
!618 = !{!619}
!619 = !DILocalVariable(name: "entered", scope: !617, file: !3, line: 206, type: !9)
!620 = !DILocation(line: 206, column: 19, scope: !617, atomGroup: 1, atomRank: 2)
!621 = !DILocation(line: 0, scope: !617)
!622 = !DILocation(line: 208, column: 14, scope: !617, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 209, column: 5, scope: !617)
!624 = !DILocation(line: 210, column: 5, scope: !617)
!625 = !DILocation(line: 211, column: 5, scope: !617)
!626 = !DILocation(line: 212, column: 5, scope: !617)
!627 = !DILocation(line: 213, column: 9, scope: !628)
!628 = distinct !DILexicalBlock(scope: !617, file: !3, line: 213, column: 9)
!629 = !DILocation(line: 213, column: 40, scope: !628, atomGroup: 3, atomRank: 2)
!630 = !DILocation(line: 213, column: 45, scope: !628, atomGroup: 3, atomRank: 1)
!631 = !DILocation(line: 213, column: 48, scope: !628)
!632 = !DILocation(line: 213, column: 80, scope: !628, atomGroup: 4, atomRank: 2)
!633 = !DILocation(line: 213, column: 45, scope: !628, atomGroup: 4, atomRank: 1)
!634 = !DILocation(line: 214, column: 9, scope: !635)
!635 = distinct !DILexicalBlock(scope: !628, file: !3, line: 213, column: 86)
!636 = !DILocation(line: 215, column: 9, scope: !635)
!637 = !DILocation(line: 216, column: 9, scope: !635)
!638 = !DILocation(line: 217, column: 18, scope: !635)
!639 = !DILocation(line: 217, column: 9, scope: !635)
!640 = !DILocation(line: 218, column: 5, scope: !635)
!641 = !DILocation(line: 219, column: 5, scope: !617, atomGroup: 6, atomRank: 1)
!642 = !DISubprogram(name: "Port_ModSelectClear", scope: !513, file: !513, line: 32, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!643 = !DISubprogram(name: "Port_ScenarioClear", scope: !644, file: !644, line: 68, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!644 = !DIFile(filename: "port/include/mod_scenarios.h", directory: "/src")
!645 = !DISubprogram(name: "Port_CoopReset", scope: !646, file: !646, line: 20, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DIFile(filename: "port/include/coop_selection.h", directory: "/src")
!647 = distinct !DISubprogram(name: "Port_ModesFightLog", scope: !3, file: !3, line: 224, type: !615, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !648, keyInstructions: true)
!648 = !{!649, !653, !654, !655, !656, !657}
!649 = !DILocalVariable(name: "line", scope: !647, file: !3, line: 225, type: !650)
!650 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 2048, elements: !651)
!651 = !{!652}
!652 = !DISubrange(count: 256)
!653 = !DILocalVariable(name: "mode", scope: !647, file: !3, line: 226, type: !9)
!654 = !DILocalVariable(name: "side", scope: !647, file: !3, line: 226, type: !9)
!655 = !DILocalVariable(name: "i", scope: !647, file: !3, line: 226, type: !9)
!656 = !DILocalVariable(name: "n", scope: !647, file: !3, line: 226, type: !9)
!657 = !DILocalVariable(name: "at", scope: !647, file: !3, line: 226, type: !9)
!658 = distinct !DIAssignID()
!659 = !DILocation(line: 0, scope: !647)
!660 = !DILocation(line: 225, column: 5, scope: !647)
!661 = !DILocation(line: 78, column: 13, scope: !236, inlinedAt: !662, atomGroup: 1, atomRank: 2)
!662 = distinct !DILocation(line: 226, column: 16, scope: !647)
!663 = !DILocation(line: 0, scope: !236, inlinedAt: !662)
!664 = !DILocation(line: 79, column: 31, scope: !236, inlinedAt: !662, atomGroup: 3, atomRank: 1)
!665 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !666)
!666 = distinct !DILocation(line: 79, column: 58, scope: !236, inlinedAt: !662)
!667 = !DILocation(line: 68, column: 12, scope: !243, inlinedAt: !666, atomGroup: 2, atomRank: 2)
!668 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !666, atomGroup: 2, atomRank: 1)
!669 = !DILocation(line: 68, column: 33, scope: !243, inlinedAt: !666)
!670 = !DILocation(line: 68, column: 30, scope: !243, inlinedAt: !666)
!671 = !DILocation(line: 79, column: 12, scope: !236, inlinedAt: !662)
!672 = !DILocation(line: 228, column: 35, scope: !673)
!673 = distinct !DILexicalBlock(scope: !647, file: !3, line: 228, column: 9)
!674 = !DILocation(line: 228, column: 61, scope: !673)
!675 = !DILocation(line: 228, column: 56, scope: !673)
!676 = !DILocation(line: 228, column: 52, scope: !673, atomGroup: 3, atomRank: 2)
!677 = !DILocation(line: 228, column: 32, scope: !673, atomGroup: 3, atomRank: 1)
!678 = !DILocation(line: 0, scope: !2, inlinedAt: !679)
!679 = distinct !DILocation(line: 231, column: 64, scope: !647)
!680 = !DILocation(line: 73, column: 62, scope: !2, inlinedAt: !679)
!681 = !DILocation(line: 231, column: 10, scope: !647, atomGroup: 5, atomRank: 2)
!682 = !DILocation(line: 233, column: 13, scope: !683, atomGroup: 9, atomRank: 2)
!683 = distinct !DILexicalBlock(scope: !684, file: !3, line: 232, column: 38)
!684 = distinct !DILexicalBlock(scope: !685, file: !3, line: 232, column: 5)
!685 = distinct !DILexicalBlock(scope: !647, file: !3, line: 232, column: 5)
!686 = !DILocation(line: 234, column: 29, scope: !683)
!687 = !DILocation(line: 234, column: 48, scope: !683)
!688 = !DILocation(line: 234, column: 15, scope: !683)
!689 = !DILocation(line: 234, column: 12, scope: !683, atomGroup: 10, atomRank: 2)
!690 = !DILocation(line: 235, column: 14, scope: !691)
!691 = distinct !DILexicalBlock(scope: !683, file: !3, line: 235, column: 9)
!692 = !DILocation(line: 235, column: 27, scope: !693, atomGroup: 66, atomRank: 1)
!693 = distinct !DILexicalBlock(scope: !691, file: !3, line: 235, column: 9)
!694 = !DILocation(line: 0, scope: !683)
!695 = !DILocation(line: 233, column: 13, scope: !683, atomGroup: 69, atomRank: 2)
!696 = !DILocation(line: 234, column: 12, scope: !683, atomGroup: 70, atomRank: 2)
!697 = !DILocation(line: 235, column: 27, scope: !693, atomGroup: 71, atomRank: 1)
!698 = !DILocation(line: 236, column: 33, scope: !699)
!699 = distinct !DILexicalBlock(scope: !693, file: !3, line: 235, column: 73)
!700 = !DILocation(line: 236, column: 52, scope: !699)
!701 = !DILocation(line: 236, column: 73, scope: !699)
!702 = !DILocation(line: 236, column: 19, scope: !699)
!703 = !DILocation(line: 236, column: 16, scope: !699, atomGroup: 72, atomRank: 2)
!704 = !DILocation(line: 235, column: 69, scope: !693, atomGroup: 73, atomRank: 2)
!705 = !DILocation(line: 235, column: 27, scope: !693, atomGroup: 74, atomRank: 1)
!706 = distinct !{!706, !707, !708}
!707 = !DILocation(line: 235, column: 9, scope: !691)
!708 = !DILocation(line: 237, column: 9, scope: !691)
!709 = !DILocation(line: 239, column: 14, scope: !647)
!710 = !DILocation(line: 239, column: 5, scope: !647)
!711 = !DILocation(line: 240, column: 1, scope: !647)
!712 = !DILocation(line: 236, column: 16, scope: !699, atomGroup: 15, atomRank: 2)
!713 = !DILocation(line: 235, column: 69, scope: !693, atomGroup: 16, atomRank: 2)
!714 = !DILocation(line: 235, column: 27, scope: !693, atomGroup: 12, atomRank: 1)
!715 = !DILocation(line: 240, column: 1, scope: !647, atomGroup: 20, atomRank: 1)
!716 = !DISubprogram(name: "Battle_GetMode", scope: !3, file: !3, line: 44, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = distinct !DISubprogram(name: "snprintf", scope: !350, file: !350, line: 437, type: !718, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !720, keyInstructions: true)
!718 = !DISubroutineType(types: !719)
!719 = !{!9, !358, !23, !6, null}
!720 = !{!721, !722, !723, !724, !725}
!721 = !DILocalVariable(name: "__stream", arg: 1, scope: !717, file: !350, line: 437, type: !358)
!722 = !DILocalVariable(name: "__n", arg: 2, scope: !717, file: !350, line: 437, type: !23)
!723 = !DILocalVariable(name: "__format", arg: 3, scope: !717, file: !350, line: 437, type: !6)
!724 = !DILocalVariable(name: "__retval", scope: !717, file: !350, line: 439, type: !9)
!725 = !DILocalVariable(name: "__local_argv", scope: !717, file: !350, line: 440, type: !371)
!726 = distinct !DIAssignID()
!727 = !DILocation(line: 0, scope: !717)
!728 = !DILocation(line: 440, column: 3, scope: !717)
!729 = !DILocation(line: 440, column: 35, scope: !717)
!730 = !DILocation(line: 441, column: 58, scope: !717)
!731 = !DILocation(line: 441, column: 14, scope: !717, atomGroup: 1, atomRank: 2)
!732 = !DILocation(line: 442, column: 3, scope: !717)
!733 = !DILocation(line: 444, column: 1, scope: !717)
!734 = !DILocation(line: 443, column: 3, scope: !717, atomGroup: 3, atomRank: 1)
!735 = !DISubprogram(name: "BattleSide_GetMemberCount", scope: !3, file: !3, line: 45, type: !516, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!736 = !DISubprogram(name: "BattleSide_GetMemberChara", scope: !3, file: !3, line: 46, type: !487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = distinct !DISubprogram(name: "Port_RosterPresetRead", scope: !141, file: !141, line: 13, type: !738, scopeLine: 13, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !741, keyInstructions: true)
!738 = !DISubroutineType(types: !739)
!739 = !{!9, !9, !9, !740}
!740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !170, size: 64)
!741 = !{!742, !743, !744}
!742 = !DILocalVariable(name: "cid", arg: 1, scope: !737, file: !141, line: 13, type: !9)
!743 = !DILocalVariable(name: "set", arg: 2, scope: !737, file: !141, line: 13, type: !9)
!744 = !DILocalVariable(name: "out", arg: 3, scope: !737, file: !141, line: 13, type: !740)
!745 = !DILocation(line: 0, scope: !737)
!746 = !DILocation(line: 13, column: 61, scope: !747, atomGroup: 1, atomRank: 2)
!747 = distinct !DILexicalBlock(scope: !737, file: !141, line: 13, column: 60)
!748 = !DILocation(line: 13, column: 64, scope: !747, atomGroup: 1, atomRank: 1)
!749 = !DILocation(line: 13, column: 106, scope: !737)
!750 = !DILocation(line: 13, column: 127, scope: !737)
!751 = !DILocation(line: 13, column: 116, scope: !737)
!752 = !DILocation(line: 13, column: 150, scope: !737, atomGroup: 7, atomRank: 1)
!753 = !DILocation(line: 13, scope: !737, atomGroup: 6, atomRank: 1)
!754 = !DILocation(line: 13, column: 159, scope: !737, atomGroup: 8, atomRank: 1)
!755 = distinct !DISubprogram(name: "rp_load", scope: !141, file: !141, line: 12, type: !615, scopeLine: 12, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !756, keyInstructions: true)
!756 = !{!757, !761, !762}
!757 = !DILocalVariable(name: "path", scope: !755, file: !141, line: 12, type: !758)
!758 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 8800, elements: !759)
!759 = !{!760}
!760 = !DISubrange(count: 1100)
!761 = !DILocalVariable(name: "f", scope: !755, file: !141, line: 12, type: !353)
!762 = !DILocalVariable(name: "h", scope: !755, file: !141, line: 12, type: !763)
!763 = !DICompositeType(tag: DW_TAG_array_type, baseType: !179, size: 96, elements: !150)
!764 = distinct !DIAssignID()
!765 = !DILocation(line: 0, scope: !755)
!766 = distinct !DIAssignID()
!767 = !DILocation(line: 12, column: 27, scope: !755)
!768 = !DILocation(line: 12, column: 50, scope: !755)
!769 = !DILocation(line: 12, column: 67, scope: !770)
!770 = distinct !DILexicalBlock(scope: !755, file: !141, line: 12, column: 67)
!771 = !DILocation(line: 12, column: 67, scope: !770, atomGroup: 1, atomRank: 1)
!772 = !DILocation(line: 12, column: 93, scope: !755, atomGroup: 3, atomRank: 1)
!773 = !DILocalVariable(name: "p", arg: 1, scope: !774, file: !141, line: 11, type: !358)
!774 = distinct !DISubprogram(name: "rp_path", scope: !141, file: !141, line: 11, type: !775, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !777, keyInstructions: true)
!775 = !DISubroutineType(types: !776)
!776 = !{!9, !358, !23, !6}
!777 = !{!773, !778, !779, !780, !781}
!778 = !DILocalVariable(name: "n", arg: 2, scope: !774, file: !141, line: 11, type: !23)
!779 = !DILocalVariable(name: "s", arg: 3, scope: !774, file: !141, line: 11, type: !6)
!780 = !DILocalVariable(name: "root", scope: !774, file: !141, line: 11, type: !6)
!781 = !DILocalVariable(name: "k", scope: !774, file: !141, line: 11, type: !9)
!782 = !DILocation(line: 0, scope: !774, inlinedAt: !783)
!783 = distinct !DILocation(line: 12, column: 100, scope: !784)
!784 = distinct !DILexicalBlock(scope: !755, file: !141, line: 12, column: 99)
!785 = !DILocation(line: 11, column: 66, scope: !774, inlinedAt: !783, atomGroup: 1, atomRank: 2)
!786 = !DILocation(line: 11, column: 90, scope: !787, inlinedAt: !783, atomGroup: 2, atomRank: 2)
!787 = distinct !DILexicalBlock(scope: !774, file: !141, line: 11, column: 89)
!788 = !DILocation(line: 11, column: 94, scope: !787, inlinedAt: !783, atomGroup: 2, atomRank: 1)
!789 = !DILocation(line: 11, column: 97, scope: !787, inlinedAt: !783)
!790 = !DILocation(line: 11, column: 97, scope: !787, inlinedAt: !783, atomGroup: 3, atomRank: 2)
!791 = !DILocation(line: 11, column: 94, scope: !787, inlinedAt: !783, atomGroup: 3, atomRank: 1)
!792 = !DILocation(line: 11, column: 103, scope: !787, inlinedAt: !783)
!793 = !DILocation(line: 11, scope: !774, inlinedAt: !783, atomGroup: 1, atomRank: 1)
!794 = !DILocation(line: 11, column: 122, scope: !774, inlinedAt: !783, atomGroup: 5, atomRank: 2)
!795 = !DILocation(line: 11, column: 178, scope: !774, inlinedAt: !783, atomGroup: 7, atomRank: 1)
!796 = !DILocation(line: 12, column: 99, scope: !784, atomGroup: 4, atomRank: 1)
!797 = !DILocation(line: 12, column: 143, scope: !755, atomGroup: 6, atomRank: 2)
!798 = !DILocation(line: 12, column: 164, scope: !799, atomGroup: 7, atomRank: 2)
!799 = distinct !DILexicalBlock(scope: !755, file: !141, line: 12, column: 163)
!800 = !DILocation(line: 12, column: 163, scope: !799, atomGroup: 7, atomRank: 1)
!801 = !DILocation(line: 12, column: 176, scope: !802)
!802 = distinct !DILexicalBlock(scope: !755, file: !141, line: 12, column: 176)
!803 = !DILocation(line: 12, column: 198, scope: !802, atomGroup: 9, atomRank: 2)
!804 = !DILocation(line: 12, column: 201, scope: !802, atomGroup: 9, atomRank: 1)
!805 = !DILocation(line: 12, column: 245, scope: !802)
!806 = !DILocation(line: 12, column: 281, scope: !802, atomGroup: 12, atomRank: 2)
!807 = !DILocation(line: 12, column: 299, scope: !802, atomGroup: 12, atomRank: 1)
!808 = !DILocation(line: 12, column: 301, scope: !802)
!809 = !DILocation(line: 12, column: 309, scope: !802, atomGroup: 13, atomRank: 2)
!810 = !DILocation(line: 12, column: 315, scope: !802, atomGroup: 13, atomRank: 1)
!811 = !DILocation(line: 12, column: 317, scope: !802)
!812 = !DILocalVariable(name: "p", arg: 1, scope: !813, file: !141, line: 10, type: !816)
!813 = distinct !DISubprogram(name: "rp_hash", scope: !141, file: !141, line: 10, type: !814, scopeLine: 10, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !818, keyInstructions: true)
!814 = !DISubroutineType(types: !815)
!815 = !{!179, !816, !23}
!816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !817, size: 64)
!817 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!818 = !{!812, !819, !820, !824, !825}
!819 = !DILocalVariable(name: "n", arg: 2, scope: !813, file: !141, line: 10, type: !23)
!820 = !DILocalVariable(name: "b", scope: !813, file: !141, line: 10, type: !821)
!821 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !822, size: 64)
!822 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !823)
!823 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!824 = !DILocalVariable(name: "h", scope: !813, file: !141, line: 10, type: !179)
!825 = !DILocalVariable(name: "i", scope: !826, file: !141, line: 10, type: !23)
!826 = distinct !DILexicalBlock(scope: !813, file: !141, line: 10, column: 95)
!827 = !DILocation(line: 0, scope: !813, inlinedAt: !828)
!828 = distinct !DILocation(line: 12, column: 323, scope: !802)
!829 = !DILocation(line: 0, scope: !826, inlinedAt: !828)
!830 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !828, atomGroup: 80, atomRank: 1)
!831 = !DILocation(line: 10, column: 123, scope: !832, inlinedAt: !828)
!832 = distinct !DILexicalBlock(scope: !826, file: !141, line: 10, column: 95)
!833 = !DILocation(line: 10, column: 122, scope: !832, inlinedAt: !828)
!834 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !828, atomGroup: 6, atomRank: 2)
!835 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !828, atomGroup: 122, atomRank: 2)
!836 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !828, atomGroup: 126, atomRank: 2)
!837 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !828, atomGroup: 130, atomRank: 2)
!838 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !828, atomGroup: 134, atomRank: 2)
!839 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !828, atomGroup: 138, atomRank: 2)
!840 = !DILocation(line: 10, column: 115, scope: !832, inlinedAt: !828, atomGroup: 139, atomRank: 2)
!841 = !DILocation(line: 10, column: 111, scope: !832, inlinedAt: !828, atomGroup: 140, atomRank: 1)
!842 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !828, atomGroup: 141, atomRank: 1)
!843 = distinct !{!843, !844, !845}
!844 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !828)
!845 = !DILocation(line: 10, column: 129, scope: !826, inlinedAt: !828)
!846 = !DILocation(line: 12, column: 321, scope: !802, atomGroup: 14, atomRank: 2)
!847 = !DILocation(line: 12, column: 315, scope: !802, atomGroup: 14, atomRank: 1)
!848 = !DILocation(line: 12, column: 358, scope: !802)
!849 = !DILocation(line: 12, column: 394, scope: !755)
!850 = !DILocation(line: 12, column: 404, scope: !755)
!851 = !DILocation(line: 12, column: 404, scope: !755, atomGroup: 15, atomRank: 1)
!852 = !DISubprogram(name: "memcpy", scope: !853, file: !853, line: 50, type: !854, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!854 = !DISubroutineType(types: !855)
!855 = !{!26, !856, !857, !23}
!856 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !26)
!857 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !816)
!858 = distinct !DISubprogram(name: "Port_RosterPresetWrite", scope: !141, file: !141, line: 14, type: !859, scopeLine: 14, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !863, keyInstructions: true)
!859 = !DISubroutineType(types: !860)
!860 = !{!9, !9, !9, !861}
!861 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !862, size: 64)
!862 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !170)
!863 = !{!864, !865, !866, !867, !868, !869, !870, !873, !874, !876, !877}
!864 = !DILocalVariable(name: "cid", arg: 1, scope: !858, file: !141, line: 14, type: !9)
!865 = !DILocalVariable(name: "set", arg: 2, scope: !858, file: !141, line: 14, type: !9)
!866 = !DILocalVariable(name: "in", arg: 3, scope: !858, file: !141, line: 14, type: !861)
!867 = !DILocalVariable(name: "path", scope: !858, file: !141, line: 14, type: !758)
!868 = !DILocalVariable(name: "tmp", scope: !858, file: !141, line: 14, type: !758)
!869 = !DILocalVariable(name: "f", scope: !858, file: !141, line: 14, type: !353)
!870 = !DILocalVariable(name: "old", scope: !858, file: !141, line: 14, type: !871)
!871 = !DICompositeType(tag: DW_TAG_array_type, baseType: !170, size: 128, elements: !872)
!872 = !{!175}
!873 = !DILocalVariable(name: "h", scope: !858, file: !141, line: 14, type: !763)
!874 = !DILocalVariable(name: "i", scope: !875, file: !141, line: 14, type: !9)
!875 = distinct !DILexicalBlock(scope: !858, file: !141, line: 14, column: 174)
!876 = !DILocalVariable(name: "ok", scope: !858, file: !141, line: 14, type: !9)
!877 = !DILabel(scope: !858, name: "fail", file: !141, line: 20, column: 11)
!878 = distinct !DIAssignID()
!879 = !DILocation(line: 0, scope: !858)
!880 = distinct !DIAssignID()
!881 = distinct !DIAssignID()
!882 = distinct !DIAssignID()
!883 = !DILocation(line: 14, column: 63, scope: !858)
!884 = !DILocation(line: 14, column: 96, scope: !858)
!885 = !DILocation(line: 14, column: 112, scope: !858)
!886 = !DILocation(line: 14, column: 130, scope: !887, atomGroup: 1, atomRank: 2)
!887 = distinct !DILexicalBlock(scope: !858, file: !141, line: 14, column: 129)
!888 = !DILocation(line: 14, column: 132, scope: !887, atomGroup: 1, atomRank: 1)
!889 = !DILocation(line: 0, scope: !875)
!890 = !DILocation(line: 14, column: 197, scope: !891)
!891 = distinct !DILexicalBlock(scope: !892, file: !141, line: 14, column: 197)
!892 = distinct !DILexicalBlock(scope: !875, file: !141, line: 14, column: 174)
!893 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 10, atomRank: 2)
!894 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 10, atomRank: 1)
!895 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 83, atomRank: 2)
!896 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 83, atomRank: 1)
!897 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 87, atomRank: 2)
!898 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 87, atomRank: 1)
!899 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 91, atomRank: 2)
!900 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 91, atomRank: 1)
!901 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 95, atomRank: 2)
!902 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 95, atomRank: 1)
!903 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 99, atomRank: 2)
!904 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 99, atomRank: 1)
!905 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 103, atomRank: 2)
!906 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 103, atomRank: 1)
!907 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 107, atomRank: 2)
!908 = !DILocation(line: 14, column: 202, scope: !891, atomGroup: 107, atomRank: 1)
!909 = !DILocation(line: 14, column: 216, scope: !858)
!910 = !DILocation(line: 14, column: 237, scope: !858)
!911 = !DILocation(line: 14, column: 226, scope: !858)
!912 = !DILocation(line: 14, column: 260, scope: !858)
!913 = !DILocation(line: 0, scope: !774, inlinedAt: !914)
!914 = distinct !DILocation(line: 14, column: 297, scope: !915)
!915 = distinct !DILexicalBlock(scope: !858, file: !141, line: 14, column: 296)
!916 = !DILocation(line: 11, column: 66, scope: !774, inlinedAt: !914, atomGroup: 1, atomRank: 2)
!917 = !DILocation(line: 11, column: 90, scope: !787, inlinedAt: !914, atomGroup: 2, atomRank: 2)
!918 = !DILocation(line: 11, column: 94, scope: !787, inlinedAt: !914, atomGroup: 2, atomRank: 1)
!919 = !DILocation(line: 11, column: 97, scope: !787, inlinedAt: !914)
!920 = !DILocation(line: 11, column: 97, scope: !787, inlinedAt: !914, atomGroup: 3, atomRank: 2)
!921 = !DILocation(line: 11, column: 94, scope: !787, inlinedAt: !914, atomGroup: 3, atomRank: 1)
!922 = !DILocation(line: 11, column: 103, scope: !787, inlinedAt: !914)
!923 = !DILocation(line: 11, scope: !774, inlinedAt: !914, atomGroup: 1, atomRank: 1)
!924 = !DILocation(line: 11, column: 122, scope: !774, inlinedAt: !914, atomGroup: 5, atomRank: 2)
!925 = !DILocation(line: 11, column: 178, scope: !774, inlinedAt: !914, atomGroup: 7, atomRank: 1)
!926 = !DILocation(line: 14, column: 330, scope: !915, atomGroup: 14, atomRank: 1)
!927 = !DILocation(line: 0, scope: !774, inlinedAt: !928)
!928 = distinct !DILocation(line: 14, column: 333, scope: !915)
!929 = !DILocation(line: 11, column: 66, scope: !774, inlinedAt: !928, atomGroup: 1, atomRank: 2)
!930 = !DILocation(line: 11, column: 90, scope: !787, inlinedAt: !928, atomGroup: 2, atomRank: 2)
!931 = !DILocation(line: 11, column: 94, scope: !787, inlinedAt: !928, atomGroup: 2, atomRank: 1)
!932 = !DILocation(line: 11, column: 97, scope: !787, inlinedAt: !928)
!933 = !DILocation(line: 11, column: 97, scope: !787, inlinedAt: !928, atomGroup: 3, atomRank: 2)
!934 = !DILocation(line: 11, column: 94, scope: !787, inlinedAt: !928, atomGroup: 3, atomRank: 1)
!935 = !DILocation(line: 11, column: 103, scope: !787, inlinedAt: !928)
!936 = !DILocation(line: 11, scope: !774, inlinedAt: !928, atomGroup: 1, atomRank: 1)
!937 = !DILocation(line: 11, column: 122, scope: !774, inlinedAt: !928, atomGroup: 5, atomRank: 2)
!938 = !DILocation(line: 11, column: 178, scope: !774, inlinedAt: !928, atomGroup: 7, atomRank: 1)
!939 = !DILocation(line: 14, column: 330, scope: !915, atomGroup: 15, atomRank: 1)
!940 = !DILocation(line: 14, column: 377, scope: !858, atomGroup: 17, atomRank: 2)
!941 = !DILocation(line: 14, column: 397, scope: !942, atomGroup: 18, atomRank: 2)
!942 = distinct !DILexicalBlock(scope: !858, file: !141, line: 14, column: 396)
!943 = !DILocation(line: 14, column: 396, scope: !942, atomGroup: 18, atomRank: 1)
!944 = !DILocation(line: 14, column: 413, scope: !858, atomGroup: 20, atomRank: 1)
!945 = distinct !DIAssignID()
!946 = !DILocation(line: 14, column: 425, scope: !858)
!947 = !DILocation(line: 14, column: 429, scope: !858, atomGroup: 21, atomRank: 1)
!948 = distinct !DIAssignID()
!949 = !DILocation(line: 0, scope: !813, inlinedAt: !950)
!950 = distinct !DILocation(line: 14, column: 452, scope: !858)
!951 = !DILocation(line: 0, scope: !826, inlinedAt: !950)
!952 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !950, atomGroup: 80, atomRank: 1)
!953 = !DILocation(line: 10, column: 123, scope: !832, inlinedAt: !950)
!954 = !DILocation(line: 10, column: 122, scope: !832, inlinedAt: !950)
!955 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !950, atomGroup: 6, atomRank: 2)
!956 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !950, atomGroup: 142, atomRank: 2)
!957 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !950, atomGroup: 146, atomRank: 2)
!958 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !950, atomGroup: 150, atomRank: 2)
!959 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !950, atomGroup: 154, atomRank: 2)
!960 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !950, atomGroup: 158, atomRank: 2)
!961 = !DILocation(line: 10, column: 115, scope: !832, inlinedAt: !950, atomGroup: 159, atomRank: 2)
!962 = !DILocation(line: 10, column: 111, scope: !832, inlinedAt: !950, atomGroup: 160, atomRank: 1)
!963 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !950, atomGroup: 161, atomRank: 1)
!964 = distinct !{!964, !965, !966}
!965 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !950)
!966 = !DILocation(line: 10, column: 129, scope: !826, inlinedAt: !950)
!967 = !DILocation(line: 14, column: 447, scope: !858)
!968 = !DILocation(line: 14, column: 451, scope: !858, atomGroup: 22, atomRank: 1)
!969 = distinct !DIAssignID()
!970 = !DILocation(line: 14, column: 494, scope: !858)
!971 = !DILocation(line: 14, column: 517, scope: !858, atomGroup: 24, atomRank: 2)
!972 = !DILocation(line: 14, column: 520, scope: !858, atomGroup: 24, atomRank: 1)
!973 = !DILocation(line: 14, column: 581, scope: !974)
!974 = distinct !DILexicalBlock(scope: !858, file: !141, line: 14, column: 581)
!975 = !DILocation(line: 14, column: 599, scope: !976, atomGroup: 112, atomRank: 1)
!976 = distinct !DILexicalBlock(scope: !858, file: !141, line: 14, column: 599)
!977 = !DILocation(line: 14, column: 522, scope: !858)
!978 = !DILocation(line: 14, column: 559, scope: !858)
!979 = !DILocation(line: 14, column: 581, scope: !974, atomGroup: 25, atomRank: 2)
!980 = !DILocation(line: 14, column: 600, scope: !976, atomGroup: 27, atomRank: 2)
!981 = !DILocation(line: 14, column: 599, scope: !976, atomGroup: 27, atomRank: 1)
!982 = !DILocation(line: 16, column: 6, scope: !983)
!983 = distinct !DILexicalBlock(scope: !858, file: !141, line: 16, column: 5)
!984 = !DILocation(line: 16, column: 6, scope: !983, atomGroup: 29, atomRank: 2)
!985 = !DILocation(line: 16, column: 5, scope: !983, atomGroup: 29, atomRank: 1)
!986 = !DILocation(line: 20, column: 11, scope: !858)
!987 = !DILocation(line: 20, column: 16, scope: !858)
!988 = !DILocation(line: 20, column: 50, scope: !858, atomGroup: 32, atomRank: 1)
!989 = !DILocation(line: 20, column: 59, scope: !858)
!990 = !DILocation(line: 20, column: 59, scope: !858, atomGroup: 33, atomRank: 1)
!991 = !DISubprogram(name: "fopen", scope: !350, file: !350, line: 654, type: !992, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!992 = !DISubroutineType(types: !993)
!993 = !{!353, !994, !994}
!994 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !6)
!995 = !DISubprogram(name: "fwrite", scope: !350, file: !350, line: 705, type: !996, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!996 = !DISubroutineType(types: !997)
!997 = !{!23, !857, !23, !23, !998}
!998 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !353)
!999 = !DISubprogram(name: "fclose", scope: !350, file: !350, line: 633, type: !1000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{!9, !353}
!1002 = !DISubprogram(name: "MoveFileExA", scope: !1003, file: !1003, line: 2151, type: !1004, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1003 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/winbase.h", directory: "")
!1004 = !DISubroutineType(types: !1005)
!1005 = !{!1006, !1008, !1008, !1013}
!1006 = !DIDerivedType(tag: DW_TAG_typedef, name: "WINBOOL", file: !1007, line: 127, baseType: !9)
!1007 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/minwindef.h", directory: "")
!1008 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPCSTR", file: !1009, line: 339, baseType: !1010)
!1009 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/winnt.h", directory: "")
!1010 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1011, size: 64)
!1011 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1012)
!1012 = !DIDerivedType(tag: DW_TAG_typedef, name: "CHAR", file: !1009, line: 285, baseType: !8)
!1013 = !DIDerivedType(tag: DW_TAG_typedef, name: "DWORD", file: !1007, line: 141, baseType: !1014)
!1014 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!1015 = distinct !DISubprogram(name: "Port_RosterLevelRead", scope: !141, file: !141, line: 26, type: !1016, scopeLine: 26, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !1019, keyInstructions: true)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{!9, !9, !1018}
!1018 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!1019 = !{!1020, !1021}
!1020 = !DILocalVariable(name: "cid", arg: 1, scope: !1015, file: !141, line: 26, type: !9)
!1021 = !DILocalVariable(name: "out", arg: 2, scope: !1015, file: !141, line: 26, type: !1018)
!1022 = !DILocation(line: 0, scope: !1015)
!1023 = !DILocation(line: 26, column: 51, scope: !1024, atomGroup: 1, atomRank: 1)
!1024 = distinct !DILexicalBlock(scope: !1015, file: !141, line: 26, column: 46)
!1025 = !DILocation(line: 26, column: 77, scope: !1015)
!1026 = !DILocation(line: 26, column: 100, scope: !1015)
!1027 = !DILocation(line: 26, column: 100, scope: !1015, atomGroup: 5, atomRank: 2)
!1028 = !DILocation(line: 26, column: 99, scope: !1015, atomGroup: 5, atomRank: 1)
!1029 = !DILocation(line: 26, column: 124, scope: !1015)
!1030 = !DILocation(line: 26, column: 124, scope: !1015, atomGroup: 6, atomRank: 2)
!1031 = !DILocation(line: 26, column: 117, scope: !1015)
!1032 = !DILocation(line: 26, column: 123, scope: !1015, atomGroup: 6, atomRank: 1)
!1033 = !DILocation(line: 26, column: 141, scope: !1015, atomGroup: 7, atomRank: 1)
!1034 = !DILocation(line: 26, scope: !1015, atomGroup: 4, atomRank: 1)
!1035 = !DILocation(line: 26, column: 150, scope: !1015, atomGroup: 8, atomRank: 1)
!1036 = distinct !DISubprogram(name: "rp_level_load", scope: !141, file: !141, line: 25, type: !615, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !1037, keyInstructions: true)
!1037 = !{!1038, !1039, !1040, !1041, !1042}
!1038 = !DILocalVariable(name: "path", scope: !1036, file: !141, line: 25, type: !758)
!1039 = !DILocalVariable(name: "h", scope: !1036, file: !141, line: 25, type: !763)
!1040 = !DILocalVariable(name: "f", scope: !1036, file: !141, line: 25, type: !353)
!1041 = !DILocalVariable(name: "ok", scope: !1036, file: !141, line: 25, type: !9)
!1042 = !DILocalVariable(name: "i", scope: !1043, file: !141, line: 25, type: !9)
!1043 = distinct !DILexicalBlock(scope: !1036, file: !141, line: 25, column: 387)
!1044 = distinct !DIAssignID()
!1045 = !DILocation(line: 0, scope: !1036)
!1046 = distinct !DIAssignID()
!1047 = !DILocation(line: 25, column: 33, scope: !1036)
!1048 = !DILocation(line: 25, column: 49, scope: !1036)
!1049 = !DILocation(line: 25, column: 73, scope: !1050)
!1050 = distinct !DILexicalBlock(scope: !1036, file: !141, line: 25, column: 73)
!1051 = !DILocation(line: 25, column: 73, scope: !1050, atomGroup: 1, atomRank: 1)
!1052 = !DILocation(line: 25, column: 111, scope: !1036, atomGroup: 3, atomRank: 1)
!1053 = !DILocalVariable(name: "p", arg: 1, scope: !1054, file: !141, line: 24, type: !358)
!1054 = distinct !DISubprogram(name: "rp_level_path", scope: !141, file: !141, line: 24, type: !775, scopeLine: 24, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !1055, keyInstructions: true)
!1055 = !{!1053, !1056, !1057, !1058, !1059}
!1056 = !DILocalVariable(name: "n", arg: 2, scope: !1054, file: !141, line: 24, type: !23)
!1057 = !DILocalVariable(name: "s", arg: 3, scope: !1054, file: !141, line: 24, type: !6)
!1058 = !DILocalVariable(name: "root", scope: !1054, file: !141, line: 24, type: !6)
!1059 = !DILocalVariable(name: "k", scope: !1054, file: !141, line: 24, type: !9)
!1060 = !DILocation(line: 0, scope: !1054, inlinedAt: !1061)
!1061 = distinct !DILocation(line: 25, column: 118, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1036, file: !141, line: 25, column: 117)
!1063 = !DILocation(line: 24, column: 72, scope: !1054, inlinedAt: !1061, atomGroup: 1, atomRank: 2)
!1064 = !DILocation(line: 24, column: 96, scope: !1065, inlinedAt: !1061, atomGroup: 2, atomRank: 2)
!1065 = distinct !DILexicalBlock(scope: !1054, file: !141, line: 24, column: 95)
!1066 = !DILocation(line: 24, column: 100, scope: !1065, inlinedAt: !1061, atomGroup: 2, atomRank: 1)
!1067 = !DILocation(line: 24, column: 103, scope: !1065, inlinedAt: !1061)
!1068 = !DILocation(line: 24, column: 103, scope: !1065, inlinedAt: !1061, atomGroup: 3, atomRank: 2)
!1069 = !DILocation(line: 24, column: 100, scope: !1065, inlinedAt: !1061, atomGroup: 3, atomRank: 1)
!1070 = !DILocation(line: 24, column: 109, scope: !1065, inlinedAt: !1061)
!1071 = !DILocation(line: 24, scope: !1054, inlinedAt: !1061, atomGroup: 1, atomRank: 1)
!1072 = !DILocation(line: 24, column: 128, scope: !1054, inlinedAt: !1061, atomGroup: 5, atomRank: 2)
!1073 = !DILocation(line: 24, column: 185, scope: !1054, inlinedAt: !1061, atomGroup: 7, atomRank: 1)
!1074 = !DILocation(line: 25, column: 157, scope: !1062, atomGroup: 4, atomRank: 1)
!1075 = !DILocation(line: 25, column: 163, scope: !1062, atomGroup: 5, atomRank: 2)
!1076 = !DILocation(line: 25, column: 162, scope: !1062, atomGroup: 6, atomRank: 2)
!1077 = !DILocation(line: 25, column: 157, scope: !1062, atomGroup: 6, atomRank: 1)
!1078 = !DILocation(line: 25, column: 195, scope: !1036)
!1079 = !DILocation(line: 25, column: 217, scope: !1036, atomGroup: 9, atomRank: 2)
!1080 = !DILocation(line: 25, column: 220, scope: !1036, atomGroup: 9, atomRank: 1)
!1081 = !DILocation(line: 25, column: 264, scope: !1036)
!1082 = !DILocation(line: 25, column: 300, scope: !1036, atomGroup: 12, atomRank: 2)
!1083 = !DILocation(line: 25, column: 318, scope: !1036, atomGroup: 12, atomRank: 1)
!1084 = !DILocation(line: 25, column: 320, scope: !1036)
!1085 = !DILocation(line: 25, column: 328, scope: !1036, atomGroup: 13, atomRank: 2)
!1086 = !DILocation(line: 25, column: 334, scope: !1036, atomGroup: 13, atomRank: 1)
!1087 = !DILocation(line: 25, column: 336, scope: !1036)
!1088 = !DILocation(line: 0, scope: !813, inlinedAt: !1089)
!1089 = distinct !DILocation(line: 25, column: 342, scope: !1036)
!1090 = !DILocation(line: 0, scope: !826, inlinedAt: !1089)
!1091 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !1089, atomGroup: 80, atomRank: 1)
!1092 = !DILocation(line: 10, column: 123, scope: !832, inlinedAt: !1089)
!1093 = !DILocation(line: 10, column: 122, scope: !832, inlinedAt: !1089)
!1094 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1089, atomGroup: 6, atomRank: 2)
!1095 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1089, atomGroup: 162, atomRank: 2)
!1096 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1089, atomGroup: 166, atomRank: 2)
!1097 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1089, atomGroup: 170, atomRank: 2)
!1098 = !DILocation(line: 10, column: 115, scope: !832, inlinedAt: !1089, atomGroup: 171, atomRank: 2)
!1099 = !DILocation(line: 10, column: 111, scope: !832, inlinedAt: !1089, atomGroup: 172, atomRank: 1)
!1100 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !1089, atomGroup: 173, atomRank: 1)
!1101 = distinct !{!1101, !1102, !1103}
!1102 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !1089)
!1103 = !DILocation(line: 10, column: 129, scope: !826, inlinedAt: !1089)
!1104 = !DILocation(line: 25, column: 377, scope: !1036)
!1105 = !DILocation(line: 0, scope: !1043)
!1106 = !DILocation(line: 25, column: 387, scope: !1043, atomGroup: 114, atomRank: 1)
!1107 = !DILocation(line: 25, column: 340, scope: !1036)
!1108 = !DILocation(line: 25, column: 416, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1110, file: !141, line: 25, column: 416)
!1110 = distinct !DILexicalBlock(scope: !1043, file: !141, line: 25, column: 387)
!1111 = !DILocation(line: 25, column: 430, scope: !1109, atomGroup: 17, atomRank: 2)
!1112 = !DILocation(line: 25, column: 432, scope: !1109, atomGroup: 17, atomRank: 1)
!1113 = !DILocation(line: 25, column: 434, scope: !1109)
!1114 = !DILocation(line: 25, column: 448, scope: !1109, atomGroup: 18, atomRank: 2)
!1115 = !DILocation(line: 25, column: 432, scope: !1109, atomGroup: 18, atomRank: 1)
!1116 = !DILocation(line: 25, column: 410, scope: !1110, atomGroup: 20, atomRank: 2)
!1117 = !DILocation(line: 25, column: 430, scope: !1109, atomGroup: 174, atomRank: 2)
!1118 = !DILocation(line: 25, column: 432, scope: !1109, atomGroup: 174, atomRank: 1)
!1119 = !DILocation(line: 25, column: 448, scope: !1109, atomGroup: 175, atomRank: 2)
!1120 = !DILocation(line: 25, column: 432, scope: !1109, atomGroup: 175, atomRank: 1)
!1121 = !DILocation(line: 25, column: 410, scope: !1110, atomGroup: 176, atomRank: 2)
!1122 = !DILocation(line: 25, column: 400, scope: !1110, atomGroup: 177, atomRank: 2)
!1123 = !DILocation(line: 25, column: 387, scope: !1043, atomGroup: 178, atomRank: 1)
!1124 = distinct !{!1124, !1125, !1126}
!1125 = !DILocation(line: 25, column: 387, scope: !1043)
!1126 = !DILocation(line: 25, column: 463, scope: !1043)
!1127 = !DILocation(line: 25, column: 472, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1036, file: !141, line: 25, column: 468)
!1129 = !DILocation(line: 25, column: 508, scope: !1036)
!1130 = !DILocation(line: 25, column: 508, scope: !1036, atomGroup: 23, atomRank: 1)
!1131 = distinct !DISubprogram(name: "Port_RosterLevelWrite", scope: !141, file: !141, line: 27, type: !1132, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !10, retainedNodes: !1134, keyInstructions: true)
!1132 = !DISubroutineType(types: !1133)
!1133 = !{!9, !9, !9, !9}
!1134 = !{!1135, !1136, !1137, !1138, !1139, !1140, !1142, !1143, !1144, !1145}
!1135 = !DILocalVariable(name: "cid", arg: 1, scope: !1131, file: !141, line: 27, type: !9)
!1136 = !DILocalVariable(name: "level", arg: 2, scope: !1131, file: !141, line: 27, type: !9)
!1137 = !DILocalVariable(name: "exp", arg: 3, scope: !1131, file: !141, line: 27, type: !9)
!1138 = !DILocalVariable(name: "path", scope: !1131, file: !141, line: 27, type: !758)
!1139 = !DILocalVariable(name: "tmp", scope: !1131, file: !141, line: 27, type: !758)
!1140 = !DILocalVariable(name: "old", scope: !1131, file: !141, line: 27, type: !1141)
!1141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !179, size: 64, elements: !132)
!1142 = !DILocalVariable(name: "h", scope: !1131, file: !141, line: 27, type: !763)
!1143 = !DILocalVariable(name: "f", scope: !1131, file: !141, line: 27, type: !353)
!1144 = !DILocalVariable(name: "ok", scope: !1131, file: !141, line: 27, type: !9)
!1145 = !DILabel(scope: !1131, name: "fail", file: !141, line: 33, column: 11)
!1146 = distinct !DIAssignID()
!1147 = !DILocation(line: 0, scope: !1131)
!1148 = distinct !DIAssignID()
!1149 = distinct !DIAssignID()
!1150 = distinct !DIAssignID()
!1151 = !DILocation(line: 27, column: 54, scope: !1131)
!1152 = !DILocation(line: 27, column: 80, scope: !1131)
!1153 = !DILocation(line: 27, column: 116, scope: !1154, atomGroup: 1, atomRank: 1)
!1154 = distinct !DILexicalBlock(scope: !1131, file: !141, line: 27, column: 111)
!1155 = !DILocation(line: 27, column: 161, scope: !1131)
!1156 = !DILocation(line: 27, column: 188, scope: !1131)
!1157 = !DILocation(line: 27, column: 177, scope: !1131)
!1158 = !DILocation(line: 27, column: 231, scope: !1131, atomGroup: 7, atomRank: 1)
!1159 = !DILocation(line: 27, column: 238, scope: !1131)
!1160 = !DILocation(line: 27, column: 254, scope: !1131, atomGroup: 8, atomRank: 1)
!1161 = !DILocation(line: 0, scope: !1054, inlinedAt: !1162)
!1162 = distinct !DILocation(line: 27, column: 263, scope: !1163)
!1163 = distinct !DILexicalBlock(scope: !1131, file: !141, line: 27, column: 262)
!1164 = !DILocation(line: 24, column: 72, scope: !1054, inlinedAt: !1162, atomGroup: 1, atomRank: 2)
!1165 = !DILocation(line: 24, column: 96, scope: !1065, inlinedAt: !1162, atomGroup: 2, atomRank: 2)
!1166 = !DILocation(line: 24, column: 100, scope: !1065, inlinedAt: !1162, atomGroup: 2, atomRank: 1)
!1167 = !DILocation(line: 24, column: 103, scope: !1065, inlinedAt: !1162)
!1168 = !DILocation(line: 24, column: 103, scope: !1065, inlinedAt: !1162, atomGroup: 3, atomRank: 2)
!1169 = !DILocation(line: 24, column: 100, scope: !1065, inlinedAt: !1162, atomGroup: 3, atomRank: 1)
!1170 = !DILocation(line: 24, column: 109, scope: !1065, inlinedAt: !1162)
!1171 = !DILocation(line: 24, scope: !1054, inlinedAt: !1162, atomGroup: 1, atomRank: 1)
!1172 = !DILocation(line: 24, column: 128, scope: !1054, inlinedAt: !1162, atomGroup: 5, atomRank: 2)
!1173 = !DILocation(line: 24, column: 185, scope: !1054, inlinedAt: !1162, atomGroup: 7, atomRank: 1)
!1174 = !DILocation(line: 27, column: 302, scope: !1163, atomGroup: 9, atomRank: 1)
!1175 = !DILocation(line: 0, scope: !1054, inlinedAt: !1176)
!1176 = distinct !DILocation(line: 27, column: 305, scope: !1163)
!1177 = !DILocation(line: 24, column: 72, scope: !1054, inlinedAt: !1176, atomGroup: 1, atomRank: 2)
!1178 = !DILocation(line: 24, column: 96, scope: !1065, inlinedAt: !1176, atomGroup: 2, atomRank: 2)
!1179 = !DILocation(line: 24, column: 100, scope: !1065, inlinedAt: !1176, atomGroup: 2, atomRank: 1)
!1180 = !DILocation(line: 24, column: 103, scope: !1065, inlinedAt: !1176)
!1181 = !DILocation(line: 24, column: 103, scope: !1065, inlinedAt: !1176, atomGroup: 3, atomRank: 2)
!1182 = !DILocation(line: 24, column: 100, scope: !1065, inlinedAt: !1176, atomGroup: 3, atomRank: 1)
!1183 = !DILocation(line: 24, column: 109, scope: !1065, inlinedAt: !1176)
!1184 = !DILocation(line: 24, scope: !1054, inlinedAt: !1176, atomGroup: 1, atomRank: 1)
!1185 = !DILocation(line: 24, column: 128, scope: !1054, inlinedAt: !1176, atomGroup: 5, atomRank: 2)
!1186 = !DILocation(line: 24, column: 185, scope: !1054, inlinedAt: !1176, atomGroup: 7, atomRank: 1)
!1187 = !DILocation(line: 27, column: 342, scope: !1163, atomGroup: 10, atomRank: 1)
!1188 = !DILocation(line: 27, column: 348, scope: !1163, atomGroup: 11, atomRank: 2)
!1189 = !DILocation(line: 27, column: 347, scope: !1163, atomGroup: 12, atomRank: 2)
!1190 = !DILocation(line: 27, column: 342, scope: !1163, atomGroup: 12, atomRank: 1)
!1191 = !DILocation(line: 27, column: 379, scope: !1131, atomGroup: 14, atomRank: 1)
!1192 = distinct !DIAssignID()
!1193 = !DILocation(line: 27, column: 391, scope: !1131)
!1194 = !DILocation(line: 27, column: 395, scope: !1131, atomGroup: 15, atomRank: 1)
!1195 = distinct !DIAssignID()
!1196 = !DILocation(line: 0, scope: !813, inlinedAt: !1197)
!1197 = distinct !DILocation(line: 27, column: 418, scope: !1131)
!1198 = !DILocation(line: 0, scope: !826, inlinedAt: !1197)
!1199 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !1197, atomGroup: 80, atomRank: 1)
!1200 = !DILocation(line: 10, column: 123, scope: !832, inlinedAt: !1197)
!1201 = !DILocation(line: 10, column: 122, scope: !832, inlinedAt: !1197)
!1202 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1197, atomGroup: 6, atomRank: 2)
!1203 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1197, atomGroup: 179, atomRank: 2)
!1204 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1197, atomGroup: 183, atomRank: 2)
!1205 = !DILocation(line: 10, column: 128, scope: !832, inlinedAt: !1197, atomGroup: 187, atomRank: 2)
!1206 = !DILocation(line: 10, column: 115, scope: !832, inlinedAt: !1197, atomGroup: 188, atomRank: 2)
!1207 = !DILocation(line: 10, column: 111, scope: !832, inlinedAt: !1197, atomGroup: 189, atomRank: 1)
!1208 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !1197, atomGroup: 190, atomRank: 1)
!1209 = distinct !{!1209, !1210, !1211}
!1210 = !DILocation(line: 10, column: 95, scope: !826, inlinedAt: !1197)
!1211 = !DILocation(line: 10, column: 129, scope: !826, inlinedAt: !1197)
!1212 = !DILocation(line: 27, column: 413, scope: !1131)
!1213 = !DILocation(line: 27, column: 417, scope: !1131, atomGroup: 16, atomRank: 1)
!1214 = distinct !DIAssignID()
!1215 = !DILocation(line: 27, column: 460, scope: !1131)
!1216 = !DILocation(line: 27, column: 483, scope: !1131, atomGroup: 18, atomRank: 2)
!1217 = !DILocation(line: 27, column: 486, scope: !1131, atomGroup: 18, atomRank: 1)
!1218 = !DILocation(line: 27, column: 547, scope: !1219)
!1219 = distinct !DILexicalBlock(scope: !1131, file: !141, line: 27, column: 547)
!1220 = !DILocation(line: 27, column: 565, scope: !1221, atomGroup: 121, atomRank: 1)
!1221 = distinct !DILexicalBlock(scope: !1131, file: !141, line: 27, column: 565)
!1222 = !DILocation(line: 27, column: 488, scope: !1131)
!1223 = !DILocation(line: 27, column: 525, scope: !1131)
!1224 = !DILocation(line: 27, column: 547, scope: !1219, atomGroup: 19, atomRank: 2)
!1225 = !DILocation(line: 27, column: 566, scope: !1221, atomGroup: 21, atomRank: 2)
!1226 = !DILocation(line: 27, column: 565, scope: !1221, atomGroup: 21, atomRank: 1)
!1227 = !DILocation(line: 29, column: 6, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1131, file: !141, line: 29, column: 5)
!1229 = !DILocation(line: 29, column: 6, scope: !1228, atomGroup: 23, atomRank: 2)
!1230 = !DILocation(line: 29, column: 5, scope: !1228, atomGroup: 23, atomRank: 1)
!1231 = !DILocation(line: 33, column: 11, scope: !1131)
!1232 = !DILocation(line: 33, column: 16, scope: !1131)
!1233 = !DILocation(line: 33, column: 54, scope: !1131, atomGroup: 26, atomRank: 1)
!1234 = !DILocation(line: 33, column: 63, scope: !1131)
!1235 = !DILocation(line: 33, column: 63, scope: !1131, atomGroup: 27, atomRank: 1)
!1236 = !DISubprogram(name: "Port_NetSession", scope: !3, file: !3, line: 41, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1237 = !DISubprogram(name: "Port_NetActive", scope: !3, file: !3, line: 41, type: !184, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1238 = !DISubprogram(name: "__mingw_vfprintf", scope: !350, file: !350, line: 179, type: !1239, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1239 = !DISubroutineType(types: !1240)
!1240 = !{!9, !998, !994, !1241}
!1241 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !1242, line: 31, baseType: !1243)
!1242 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!1243 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !1242, line: 24, baseType: !371)
!1244 = !DISubprogram(name: "getenv", scope: !1245, file: !1245, line: 441, type: !1246, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1245 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!1246 = !DISubroutineType(types: !1247)
!1247 = !{!358, !6}
!1248 = !DISubprogram(name: "MenuText_Relabel", scope: !3, file: !3, line: 43, type: !1249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1249 = !DISubroutineType(types: !1250)
!1250 = !{null, !9, !6}
!1251 = !DISubprogram(name: "__mingw_vsnprintf", scope: !350, file: !350, line: 163, type: !1252, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1252 = !DISubroutineType(types: !1253)
!1253 = !{!9, !1254, !23, !994, !1241}
!1254 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !358)
!1255 = !DISubprogram(name: "fread", scope: !350, file: !350, line: 659, type: !1256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1256 = !DISubroutineType(types: !1257)
!1257 = !{!23, !856, !23, !23, !998}
!1258 = !DISubprogram(name: "fgetc", scope: !350, file: !350, line: 643, type: !1000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1259 = !DISubprogram(name: "memset", scope: !853, file: !853, line: 53, type: !1260, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = !DISubroutineType(types: !1261)
!1261 = !{!26, !26, !9, !23}
