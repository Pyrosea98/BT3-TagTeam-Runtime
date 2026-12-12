; ModuleID = '/src/port/src/plat_crash.c'
source_filename = "/src/port/src/plat_crash.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@.str = private unnamed_addr constant [8 x i8] c"CONOUT$\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [2 x i8] c"w\00", align 1, !dbg !7
@on_crash.once = internal global i32 0, align 4, !dbg !12
@sCrashOut.0 = internal unnamed_addr global ptr null, align 16, !dbg !357
@sCrashOut.1 = internal unnamed_addr global ptr null, align 8, !dbg !358
@.str.2 = private unnamed_addr constant [14 x i8] c"bt3_crash.txt\00", align 1, !dbg !217
@.str.3 = private unnamed_addr constant [25 x i8] c"bt3: crashed: exception \00", align 1, !dbg !222
@.str.4 = private unnamed_addr constant [5 x i8] c" at \00", align 1, !dbg !227
@.str.5 = private unnamed_addr constant [19 x i8] c"\0D\0Awriting address \00", align 1, !dbg !232
@.str.6 = private unnamed_addr constant [21 x i8] c"\0D\0Aexecuting address \00", align 1, !dbg !237
@.str.7 = private unnamed_addr constant [19 x i8] c"\0D\0Areading address \00", align 1, !dbg !242
@.str.8 = private unnamed_addr constant [22 x i8] c"\0D\0Alast step reached: \00", align 1, !dbg !244
@gPortStage = external global ptr, align 8
@.str.9 = private unnamed_addr constant [7 x i8] c"\0D\0Arsp \00", align 1, !dbg !249
@.str.10 = private unnamed_addr constant [6 x i8] c" rbp \00", align 1, !dbg !254
@.str.11 = private unnamed_addr constant [7 x i8] c"\0D\0Arax \00", align 1, !dbg !259
@.str.12 = private unnamed_addr constant [6 x i8] c" rbx \00", align 1, !dbg !261
@.str.13 = private unnamed_addr constant [6 x i8] c" rcx \00", align 1, !dbg !263
@.str.14 = private unnamed_addr constant [6 x i8] c" rdx \00", align 1, !dbg !265
@.str.15 = private unnamed_addr constant [7 x i8] c"\0D\0Arsi \00", align 1, !dbg !267
@.str.16 = private unnamed_addr constant [6 x i8] c" rdi \00", align 1, !dbg !269
@.str.17 = private unnamed_addr constant [5 x i8] c" r8 \00", align 1, !dbg !271
@.str.18 = private unnamed_addr constant [5 x i8] c" r9 \00", align 1, !dbg !273
@.str.19 = private unnamed_addr constant [40 x i8] c"\0D\0Athread stack as the system knows it: \00", align 1, !dbg !275
@.str.20 = private unnamed_addr constant [5 x i8] c" to \00", align 1, !dbg !280
@.str.21 = private unnamed_addr constant [3 x i8] c"\0D\0A\00", align 1, !dbg !282
@.str.22 = private unnamed_addr constant [16 x i8] c"BT3_CRASH_STACK\00", align 1, !dbg !287
@.str.23 = private unnamed_addr constant [65 x i8] c"\0D\0Anative stack candidates (bounded diagnostic, not an unwind):\0D\0A\00", align 1, !dbg !290
@.str.24 = private unnamed_addr constant [2 x i8] c" \00", align 1, !dbg !295
@.str.25 = private unnamed_addr constant [106 x i8] c"\0D\0Abacktrace (innermost first; addresses in Tenkaichi3Decomp.exe are looked up in the build's map file):\0D\0A\00", align 1, !dbg !297
@.str.26 = private unnamed_addr constant [43 x i8] c"bt3: the same report is in bt3_crash.txt\0D\0A\00", align 1, !dbg !302
@.str.27 = private unnamed_addr constant [17 x i8] c"0123456789ABCDEF\00", align 1, !dbg !310
@.str.28 = private unnamed_addr constant [3 x i8] c" (\00", align 1, !dbg !315
@.str.29 = private unnamed_addr constant [4 x i8] c" + \00", align 1, !dbg !317
@.str.30 = private unnamed_addr constant [2 x i8] c")\00", align 1, !dbg !322
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 101, ptr @crash_init, ptr null }]

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @crash_init() #0 !dbg !367 {
  %1 = tail call ptr @GetStdHandle(i32 noundef -11) #4, !dbg !370
  %2 = icmp eq ptr %1, null, !dbg !372
  br i1 %2, label %3, label %11, !dbg !373

3:                                                ; preds = %0
  %4 = tail call i32 @AttachConsole(i32 noundef -1) #4, !dbg !374
  %5 = icmp eq i32 %4, 0, !dbg !375
  br i1 %5, label %11, label %6, !dbg !376

6:                                                ; preds = %3
  %7 = tail call ptr @__acrt_iob_func(i32 noundef 1) #4, !dbg !377
  %8 = tail call ptr @freopen(ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef %7) #4, !dbg !379
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 2) #4, !dbg !380
  %10 = tail call ptr @freopen(ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef %9) #4, !dbg !381
  br label %11, !dbg !382

11:                                               ; preds = %6, %3, %0
  %12 = tail call ptr @__acrt_iob_func(i32 noundef 1) #4, !dbg !383
  %13 = tail call i32 @setvbuf(ptr noundef %12, ptr noundef null, i32 noundef 4, i64 noundef 0) #4, !dbg !384
  %14 = tail call ptr @__acrt_iob_func(i32 noundef 2) #4, !dbg !385
  %15 = tail call i32 @setvbuf(ptr noundef %14, ptr noundef null, i32 noundef 4, i64 noundef 0) #4, !dbg !386
  %16 = tail call ptr @AddVectoredExceptionHandler(i32 noundef 1, ptr noundef nonnull @on_crash) #4, !dbg !387
  ret void, !dbg !388
}

; Function Attrs: noimplicitfloat
declare !dbg !389 dllimport ptr @GetStdHandle(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !393 dllimport i32 @AttachConsole(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local ptr @freopen(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !418 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !422 dso_local i32 @setvbuf(ptr noundef, ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !427 dllimport ptr @AddVectoredExceptionHandler(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal noundef i32 @on_crash(ptr noundef readonly captures(none) %0) #0 !dbg !14 {
  %2 = alloca i32, align 4, !DIAssignID !437
  %3 = alloca i32, align 4, !DIAssignID !438
  %4 = alloca i32, align 4, !DIAssignID !439
  %5 = alloca i32, align 4, !DIAssignID !440
  %6 = alloca i32, align 4, !DIAssignID !441
  %7 = alloca i32, align 4, !DIAssignID !442
  %8 = alloca i32, align 4, !DIAssignID !443
  %9 = alloca i32, align 4, !DIAssignID !444
  %10 = alloca i32, align 4, !DIAssignID !445
  %11 = alloca i32, align 4, !DIAssignID !446
  %12 = alloca i32, align 4, !DIAssignID !447
  %13 = alloca i32, align 4, !DIAssignID !448
  %14 = alloca i32, align 4, !DIAssignID !449
  %15 = alloca i32, align 4, !DIAssignID !450
  %16 = alloca i32, align 4, !DIAssignID !451
  %17 = alloca i32, align 4, !DIAssignID !452
  %18 = alloca i32, align 4, !DIAssignID !453
  %19 = alloca i32, align 4, !DIAssignID !454
  %20 = alloca i32, align 4, !DIAssignID !455
  %21 = alloca i32, align 4, !DIAssignID !456
  %22 = alloca i32, align 4, !DIAssignID !457
  %23 = alloca i32, align 4, !DIAssignID !458
  %24 = alloca i32, align 4, !DIAssignID !459
  %25 = alloca i32, align 4, !DIAssignID !460
  %26 = alloca i32, align 4, !DIAssignID !461
  %27 = alloca [32 x ptr], align 16, !DIAssignID !462
    #dbg_assign(i1 poison, !328, !DIExpression(), !462, ptr %27, !DIExpression(), !463)
  %28 = alloca [8 x i8], align 1, !DIAssignID !464
    #dbg_assign(i1 poison, !336, !DIExpression(), !464, ptr %28, !DIExpression(), !465)
  %29 = alloca [128 x i64], align 16, !DIAssignID !466
    #dbg_assign(i1 poison, !338, !DIExpression(), !466, ptr %29, !DIExpression(), !467)
  %30 = alloca i64, align 8, !DIAssignID !468
    #dbg_assign(i1 poison, !346, !DIExpression(), !468, ptr %30, !DIExpression(), !467)
    #dbg_value(ptr %0, !325, !DIExpression(), !463)
  %31 = load ptr, ptr %0, align 8, !dbg !469
  %32 = load i32, ptr %31, align 8, !dbg !470
    #dbg_value(i32 %32, !326, !DIExpression(), !463)
  %33 = load volatile i64, ptr addrspace(256) inttoptr (i32 48 to ptr addrspace(256)), align 16, !dbg !471
  %34 = inttoptr i64 %33 to ptr, !dbg !476
    #dbg_value(ptr %34, !327, !DIExpression(), !463)
  call void @llvm.lifetime.start.p0(ptr nonnull %27) #5, !dbg !477
  switch i32 %32, label %544 [
    i32 -1073741571, label %35
    i32 -1073741674, label %35
    i32 -1073741676, label %35
    i32 -1073741795, label %35
    i32 -1073741818, label %35
    i32 -1073741819, label %35
  ], !dbg !478

35:                                               ; preds = %1, %1, %1, %1, %1, %1
  %36 = atomicrmw xchg ptr @on_crash.once, i32 1 seq_cst, align 4, !dbg !480
  %37 = icmp eq i32 %36, 0, !dbg !482
  br i1 %37, label %38, label %544, !dbg !483

38:                                               ; preds = %35
  %39 = tail call ptr @GetStdHandle(i32 noundef -12) #4, !dbg !484
  store ptr %39, ptr @sCrashOut.0, align 16, !dbg !485
  %40 = tail call ptr @CreateFileA(ptr noundef nonnull @.str.2, i32 noundef 1073741824, i32 noundef 1, ptr noundef null, i32 noundef 2, i32 noundef 128, ptr noundef null) #4, !dbg !486
  store ptr %40, ptr @sCrashOut.1, align 8, !dbg !487
    #dbg_assign(i1 poison, !488, !DIExpression(), !461, ptr %26, !DIExpression(), !496)
    #dbg_value(ptr @.str.3, !493, !DIExpression(), !496)
    #dbg_value(i32 0, !494, !DIExpression(), !496)
  call void @llvm.lifetime.start.p0(ptr nonnull %26) #5, !dbg !498
    #dbg_value(i32 poison, !494, !DIExpression(), !496)
    #dbg_value(i64 0, !495, !DIExpression(), !496)
  %41 = load ptr, ptr @sCrashOut.0, align 16, !dbg !499
  %42 = ptrtoint ptr %41 to i64, !dbg !504
  %43 = add i64 %42, -1, !dbg !504
  %44 = icmp ult i64 %43, -2, !dbg !504
  br i1 %44, label %45, label %48, !dbg !504

45:                                               ; preds = %38
  %46 = call i32 @WriteFile(ptr noundef nonnull %41, ptr noundef nonnull @.str.3, i32 noundef 24, ptr noundef nonnull %26, ptr noundef null) #4, !dbg !505
  %47 = load ptr, ptr @sCrashOut.1, align 8, !dbg !499
  br label %48, !dbg !507

48:                                               ; preds = %45, %38
  %49 = phi ptr [ %47, %45 ], [ %40, %38 ], !dbg !499
    #dbg_value(i64 1, !495, !DIExpression(), !496)
  %50 = ptrtoint ptr %49 to i64, !dbg !508
  %51 = add i64 %50, -1, !dbg !508
  %52 = icmp ult i64 %51, -2, !dbg !508
  br i1 %52, label %53, label %55, !dbg !508

53:                                               ; preds = %48
  %54 = call i32 @WriteFile(ptr noundef nonnull %49, ptr noundef nonnull @.str.3, i32 noundef 24, ptr noundef nonnull %26, ptr noundef null) #4, !dbg !505
  br label %55, !dbg !507

55:                                               ; preds = %48, %53
    #dbg_value(i64 2, !495, !DIExpression(), !496)
  call void @llvm.lifetime.end.p0(ptr nonnull %26) #5, !dbg !509
  %56 = zext i32 %32 to i64, !dbg !510
  call fastcc void @crash_hex(i64 noundef %56) #6, !dbg !511
    #dbg_assign(i1 poison, !488, !DIExpression(), !460, ptr %25, !DIExpression(), !512)
    #dbg_value(ptr @.str.4, !493, !DIExpression(), !512)
    #dbg_value(i32 0, !494, !DIExpression(), !512)
  call void @llvm.lifetime.start.p0(ptr nonnull %25) #5, !dbg !514
    #dbg_value(i32 poison, !494, !DIExpression(), !512)
    #dbg_value(i64 0, !495, !DIExpression(), !512)
  %57 = load ptr, ptr @sCrashOut.0, align 16, !dbg !515
  %58 = ptrtoint ptr %57 to i64, !dbg !516
  %59 = add i64 %58, -1, !dbg !516
  %60 = icmp ult i64 %59, -2, !dbg !516
  br i1 %60, label %61, label %63, !dbg !516

61:                                               ; preds = %55
  %62 = call i32 @WriteFile(ptr noundef nonnull %57, ptr noundef nonnull @.str.4, i32 noundef 4, ptr noundef nonnull %25, ptr noundef null) #4, !dbg !517
  br label %63, !dbg !518

63:                                               ; preds = %61, %55
    #dbg_value(i64 1, !495, !DIExpression(), !512)
  %64 = load ptr, ptr @sCrashOut.1, align 8, !dbg !515
  %65 = ptrtoint ptr %64 to i64, !dbg !519
  %66 = add i64 %65, -1, !dbg !519
  %67 = icmp ult i64 %66, -2, !dbg !519
  br i1 %67, label %68, label %70, !dbg !519

68:                                               ; preds = %63
  %69 = call i32 @WriteFile(ptr noundef nonnull %64, ptr noundef nonnull @.str.4, i32 noundef 4, ptr noundef nonnull %25, ptr noundef null) #4, !dbg !517
  br label %70, !dbg !518

70:                                               ; preds = %63, %68
    #dbg_value(i64 2, !495, !DIExpression(), !512)
  call void @llvm.lifetime.end.p0(ptr nonnull %25) #5, !dbg !520
  %71 = load ptr, ptr %0, align 8, !dbg !521
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 16, !dbg !522
  %73 = load ptr, ptr %72, align 8, !dbg !522
  %74 = ptrtoint ptr %73 to i64, !dbg !523
  call fastcc void @crash_hex(i64 noundef %74) #6, !dbg !524
  %75 = load ptr, ptr %0, align 8, !dbg !525
  %76 = getelementptr inbounds nuw i8, ptr %75, i64 16, !dbg !526
  %77 = load ptr, ptr %76, align 8, !dbg !526
  call fastcc void @crash_where(ptr noundef %77) #6, !dbg !527
  %78 = icmp eq i32 %32, -1073741819, !dbg !528
  br i1 %78, label %79, label %116, !dbg !530

79:                                               ; preds = %70
  %80 = load ptr, ptr %0, align 8, !dbg !531
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 24, !dbg !532
  %82 = load i32, ptr %81, align 8, !dbg !532
  %83 = icmp ugt i32 %82, 1, !dbg !533
  br i1 %83, label %84, label %116, !dbg !534

84:                                               ; preds = %79
  %85 = getelementptr inbounds nuw i8, ptr %80, i64 32, !dbg !535
  %86 = load i64, ptr %85, align 8, !dbg !537
  %87 = icmp eq i64 %86, 1, !dbg !538
  %88 = icmp eq i64 %86, 8, !dbg !539
  %89 = select i1 %88, ptr @.str.6, ptr @.str.7, !dbg !539
  %90 = select i1 %87, ptr @.str.5, ptr %89, !dbg !539
    #dbg_assign(i1 poison, !488, !DIExpression(), !459, ptr %24, !DIExpression(), !540)
    #dbg_value(ptr %90, !493, !DIExpression(), !540)
    #dbg_value(i32 0, !494, !DIExpression(), !540)
  call void @llvm.lifetime.start.p0(ptr nonnull %24) #5, !dbg !542
  br label %91, !dbg !543

91:                                               ; preds = %91, %84
  %92 = phi i32 [ 0, %84 ], [ %97, %91 ], !dbg !540
    #dbg_value(i32 %92, !494, !DIExpression(), !540)
  %93 = zext i32 %92 to i64, !dbg !544
  %94 = getelementptr inbounds nuw i8, ptr %90, i64 %93, !dbg !544
  %95 = load i8, ptr %94, align 1, !dbg !544
  %96 = icmp eq i8 %95, 0, !dbg !545
  %97 = add i32 %92, 1, !dbg !546
    #dbg_value(i32 %97, !494, !DIExpression(), !540)
  br i1 %96, label %98, label %91, !dbg !548, !llvm.loop !549

98:                                               ; preds = %91
    #dbg_value(i64 0, !495, !DIExpression(), !540)
  %99 = load ptr, ptr @sCrashOut.0, align 16, !dbg !551
  %100 = ptrtoint ptr %99 to i64, !dbg !552
  %101 = add i64 %100, -1, !dbg !552
  %102 = icmp ult i64 %101, -2, !dbg !552
  br i1 %102, label %103, label %105, !dbg !552

103:                                              ; preds = %98
  %104 = call i32 @WriteFile(ptr noundef nonnull %99, ptr noundef nonnull %90, i32 noundef %92, ptr noundef nonnull %24, ptr noundef null) #4, !dbg !553
  br label %105, !dbg !554

105:                                              ; preds = %103, %98
    #dbg_value(i64 1, !495, !DIExpression(), !540)
  %106 = load ptr, ptr @sCrashOut.1, align 8, !dbg !551
  %107 = ptrtoint ptr %106 to i64, !dbg !555
  %108 = add i64 %107, -1, !dbg !555
  %109 = icmp ult i64 %108, -2, !dbg !555
  br i1 %109, label %110, label %112, !dbg !555

110:                                              ; preds = %105
  %111 = call i32 @WriteFile(ptr noundef nonnull %106, ptr noundef nonnull %90, i32 noundef %92, ptr noundef nonnull %24, ptr noundef null) #4, !dbg !553
  br label %112, !dbg !554

112:                                              ; preds = %105, %110
    #dbg_value(i64 2, !495, !DIExpression(), !540)
  call void @llvm.lifetime.end.p0(ptr nonnull %24) #5, !dbg !556
  %113 = load ptr, ptr %0, align 8, !dbg !557
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 40, !dbg !558
  %115 = load i64, ptr %114, align 8, !dbg !558
  call fastcc void @crash_hex(i64 noundef %115) #6, !dbg !559
  br label %116, !dbg !560

116:                                              ; preds = %112, %79, %70
    #dbg_assign(i1 poison, !488, !DIExpression(), !458, ptr %23, !DIExpression(), !561)
    #dbg_value(ptr @.str.8, !493, !DIExpression(), !561)
    #dbg_value(i32 0, !494, !DIExpression(), !561)
  call void @llvm.lifetime.start.p0(ptr nonnull %23) #5, !dbg !563
    #dbg_value(i32 poison, !494, !DIExpression(), !561)
    #dbg_value(i64 0, !495, !DIExpression(), !561)
  %117 = load ptr, ptr @sCrashOut.0, align 16, !dbg !564
  %118 = ptrtoint ptr %117 to i64, !dbg !565
  %119 = add i64 %118, -1, !dbg !565
  %120 = icmp ult i64 %119, -2, !dbg !565
  br i1 %120, label %121, label %123, !dbg !565

121:                                              ; preds = %116
  %122 = call i32 @WriteFile(ptr noundef nonnull %117, ptr noundef nonnull @.str.8, i32 noundef 21, ptr noundef nonnull %23, ptr noundef null) #4, !dbg !566
  br label %123, !dbg !567

123:                                              ; preds = %121, %116
    #dbg_value(i64 1, !495, !DIExpression(), !561)
  %124 = load ptr, ptr @sCrashOut.1, align 8, !dbg !564
  %125 = ptrtoint ptr %124 to i64, !dbg !568
  %126 = add i64 %125, -1, !dbg !568
  %127 = icmp ult i64 %126, -2, !dbg !568
  br i1 %127, label %128, label %130, !dbg !568

128:                                              ; preds = %123
  %129 = call i32 @WriteFile(ptr noundef nonnull %124, ptr noundef nonnull @.str.8, i32 noundef 21, ptr noundef nonnull %23, ptr noundef null) #4, !dbg !566
  br label %130, !dbg !567

130:                                              ; preds = %123, %128
    #dbg_value(i64 2, !495, !DIExpression(), !561)
  call void @llvm.lifetime.end.p0(ptr nonnull %23) #5, !dbg !569
  %131 = load volatile ptr, ptr @gPortStage, align 8, !dbg !570
    #dbg_assign(i1 poison, !488, !DIExpression(), !457, ptr %22, !DIExpression(), !571)
    #dbg_value(ptr %131, !493, !DIExpression(), !571)
    #dbg_value(i32 0, !494, !DIExpression(), !571)
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #5, !dbg !573
  br label %132, !dbg !574

132:                                              ; preds = %132, %130
  %133 = phi i32 [ 0, %130 ], [ %138, %132 ], !dbg !571
    #dbg_value(i32 %133, !494, !DIExpression(), !571)
  %134 = zext i32 %133 to i64, !dbg !575
  %135 = getelementptr inbounds nuw i8, ptr %131, i64 %134, !dbg !575
  %136 = load i8, ptr %135, align 1, !dbg !575
  %137 = icmp eq i8 %136, 0, !dbg !576
  %138 = add i32 %133, 1, !dbg !577
    #dbg_value(i32 %138, !494, !DIExpression(), !571)
  br i1 %137, label %139, label %132, !dbg !578, !llvm.loop !579

139:                                              ; preds = %132
    #dbg_value(i64 0, !495, !DIExpression(), !571)
  %140 = load ptr, ptr @sCrashOut.0, align 16, !dbg !581
  %141 = ptrtoint ptr %140 to i64, !dbg !582
  %142 = add i64 %141, -1, !dbg !582
  %143 = icmp ult i64 %142, -2, !dbg !582
  br i1 %143, label %144, label %146, !dbg !582

144:                                              ; preds = %139
  %145 = call i32 @WriteFile(ptr noundef nonnull %140, ptr noundef nonnull %131, i32 noundef %133, ptr noundef nonnull %22, ptr noundef null) #4, !dbg !583
  br label %146, !dbg !584

146:                                              ; preds = %144, %139
    #dbg_value(i64 1, !495, !DIExpression(), !571)
  %147 = load ptr, ptr @sCrashOut.1, align 8, !dbg !581
  %148 = ptrtoint ptr %147 to i64, !dbg !585
  %149 = add i64 %148, -1, !dbg !585
  %150 = icmp ult i64 %149, -2, !dbg !585
  br i1 %150, label %151, label %153, !dbg !585

151:                                              ; preds = %146
  %152 = call i32 @WriteFile(ptr noundef nonnull %147, ptr noundef nonnull %131, i32 noundef %133, ptr noundef nonnull %22, ptr noundef null) #4, !dbg !583
  br label %153, !dbg !584

153:                                              ; preds = %146, %151
    #dbg_value(i64 2, !495, !DIExpression(), !571)
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #5, !dbg !586
    #dbg_assign(i1 poison, !488, !DIExpression(), !456, ptr %21, !DIExpression(), !587)
    #dbg_value(ptr @.str.9, !493, !DIExpression(), !587)
    #dbg_value(i32 0, !494, !DIExpression(), !587)
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #5, !dbg !589
    #dbg_value(i32 poison, !494, !DIExpression(), !587)
    #dbg_value(i64 0, !495, !DIExpression(), !587)
  %154 = load ptr, ptr @sCrashOut.0, align 16, !dbg !590
  %155 = ptrtoint ptr %154 to i64, !dbg !591
  %156 = add i64 %155, -1, !dbg !591
  %157 = icmp ult i64 %156, -2, !dbg !591
  br i1 %157, label %158, label %160, !dbg !591

158:                                              ; preds = %153
  %159 = call i32 @WriteFile(ptr noundef nonnull %154, ptr noundef nonnull @.str.9, i32 noundef 6, ptr noundef nonnull %21, ptr noundef null) #4, !dbg !592
  br label %160, !dbg !593

160:                                              ; preds = %158, %153
    #dbg_value(i64 1, !495, !DIExpression(), !587)
  %161 = load ptr, ptr @sCrashOut.1, align 8, !dbg !590
  %162 = ptrtoint ptr %161 to i64, !dbg !594
  %163 = add i64 %162, -1, !dbg !594
  %164 = icmp ult i64 %163, -2, !dbg !594
  br i1 %164, label %165, label %167, !dbg !594

165:                                              ; preds = %160
  %166 = call i32 @WriteFile(ptr noundef nonnull %161, ptr noundef nonnull @.str.9, i32 noundef 6, ptr noundef nonnull %21, ptr noundef null) #4, !dbg !592
  br label %167, !dbg !593

167:                                              ; preds = %160, %165
    #dbg_value(i64 2, !495, !DIExpression(), !587)
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #5, !dbg !595
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !596
  %169 = load ptr, ptr %168, align 8, !dbg !596
  %170 = getelementptr inbounds nuw i8, ptr %169, i64 152, !dbg !597
  %171 = load i64, ptr %170, align 8, !dbg !597
  call fastcc void @crash_hex(i64 noundef %171) #6, !dbg !598
    #dbg_assign(i1 poison, !488, !DIExpression(), !455, ptr %20, !DIExpression(), !599)
    #dbg_value(ptr @.str.10, !493, !DIExpression(), !599)
    #dbg_value(i32 0, !494, !DIExpression(), !599)
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #5, !dbg !601
    #dbg_value(i32 poison, !494, !DIExpression(), !599)
    #dbg_value(i64 0, !495, !DIExpression(), !599)
  %172 = load ptr, ptr @sCrashOut.0, align 16, !dbg !602
  %173 = ptrtoint ptr %172 to i64, !dbg !603
  %174 = add i64 %173, -1, !dbg !603
  %175 = icmp ult i64 %174, -2, !dbg !603
  br i1 %175, label %176, label %178, !dbg !603

176:                                              ; preds = %167
  %177 = call i32 @WriteFile(ptr noundef nonnull %172, ptr noundef nonnull @.str.10, i32 noundef 5, ptr noundef nonnull %20, ptr noundef null) #4, !dbg !604
  br label %178, !dbg !605

178:                                              ; preds = %176, %167
    #dbg_value(i64 1, !495, !DIExpression(), !599)
  %179 = load ptr, ptr @sCrashOut.1, align 8, !dbg !602
  %180 = ptrtoint ptr %179 to i64, !dbg !606
  %181 = add i64 %180, -1, !dbg !606
  %182 = icmp ult i64 %181, -2, !dbg !606
  br i1 %182, label %183, label %185, !dbg !606

183:                                              ; preds = %178
  %184 = call i32 @WriteFile(ptr noundef nonnull %179, ptr noundef nonnull @.str.10, i32 noundef 5, ptr noundef nonnull %20, ptr noundef null) #4, !dbg !604
  br label %185, !dbg !605

185:                                              ; preds = %178, %183
    #dbg_value(i64 2, !495, !DIExpression(), !599)
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #5, !dbg !607
  %186 = load ptr, ptr %168, align 8, !dbg !608
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 160, !dbg !609
  %188 = load i64, ptr %187, align 16, !dbg !609
  call fastcc void @crash_hex(i64 noundef %188) #6, !dbg !610
    #dbg_assign(i1 poison, !488, !DIExpression(), !454, ptr %19, !DIExpression(), !611)
    #dbg_value(ptr @.str.11, !493, !DIExpression(), !611)
    #dbg_value(i32 0, !494, !DIExpression(), !611)
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #5, !dbg !613
    #dbg_value(i32 poison, !494, !DIExpression(), !611)
    #dbg_value(i64 0, !495, !DIExpression(), !611)
  %189 = load ptr, ptr @sCrashOut.0, align 16, !dbg !614
  %190 = ptrtoint ptr %189 to i64, !dbg !615
  %191 = add i64 %190, -1, !dbg !615
  %192 = icmp ult i64 %191, -2, !dbg !615
  br i1 %192, label %193, label %195, !dbg !615

193:                                              ; preds = %185
  %194 = call i32 @WriteFile(ptr noundef nonnull %189, ptr noundef nonnull @.str.11, i32 noundef 6, ptr noundef nonnull %19, ptr noundef null) #4, !dbg !616
  br label %195, !dbg !617

195:                                              ; preds = %193, %185
    #dbg_value(i64 1, !495, !DIExpression(), !611)
  %196 = load ptr, ptr @sCrashOut.1, align 8, !dbg !614
  %197 = ptrtoint ptr %196 to i64, !dbg !618
  %198 = add i64 %197, -1, !dbg !618
  %199 = icmp ult i64 %198, -2, !dbg !618
  br i1 %199, label %200, label %202, !dbg !618

200:                                              ; preds = %195
  %201 = call i32 @WriteFile(ptr noundef nonnull %196, ptr noundef nonnull @.str.11, i32 noundef 6, ptr noundef nonnull %19, ptr noundef null) #4, !dbg !616
  br label %202, !dbg !617

202:                                              ; preds = %195, %200
    #dbg_value(i64 2, !495, !DIExpression(), !611)
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #5, !dbg !619
  %203 = load ptr, ptr %168, align 8, !dbg !620
  %204 = getelementptr inbounds nuw i8, ptr %203, i64 120, !dbg !621
  %205 = load i64, ptr %204, align 8, !dbg !621
  call fastcc void @crash_hex(i64 noundef %205) #6, !dbg !622
    #dbg_assign(i1 poison, !488, !DIExpression(), !453, ptr %18, !DIExpression(), !623)
    #dbg_value(ptr @.str.12, !493, !DIExpression(), !623)
    #dbg_value(i32 0, !494, !DIExpression(), !623)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #5, !dbg !625
    #dbg_value(i32 poison, !494, !DIExpression(), !623)
    #dbg_value(i64 0, !495, !DIExpression(), !623)
  %206 = load ptr, ptr @sCrashOut.0, align 16, !dbg !626
  %207 = ptrtoint ptr %206 to i64, !dbg !627
  %208 = add i64 %207, -1, !dbg !627
  %209 = icmp ult i64 %208, -2, !dbg !627
  br i1 %209, label %210, label %212, !dbg !627

210:                                              ; preds = %202
  %211 = call i32 @WriteFile(ptr noundef nonnull %206, ptr noundef nonnull @.str.12, i32 noundef 5, ptr noundef nonnull %18, ptr noundef null) #4, !dbg !628
  br label %212, !dbg !629

212:                                              ; preds = %210, %202
    #dbg_value(i64 1, !495, !DIExpression(), !623)
  %213 = load ptr, ptr @sCrashOut.1, align 8, !dbg !626
  %214 = ptrtoint ptr %213 to i64, !dbg !630
  %215 = add i64 %214, -1, !dbg !630
  %216 = icmp ult i64 %215, -2, !dbg !630
  br i1 %216, label %217, label %219, !dbg !630

217:                                              ; preds = %212
  %218 = call i32 @WriteFile(ptr noundef nonnull %213, ptr noundef nonnull @.str.12, i32 noundef 5, ptr noundef nonnull %18, ptr noundef null) #4, !dbg !628
  br label %219, !dbg !629

219:                                              ; preds = %212, %217
    #dbg_value(i64 2, !495, !DIExpression(), !623)
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #5, !dbg !631
  %220 = load ptr, ptr %168, align 8, !dbg !632
  %221 = getelementptr inbounds nuw i8, ptr %220, i64 144, !dbg !633
  %222 = load i64, ptr %221, align 16, !dbg !633
  call fastcc void @crash_hex(i64 noundef %222) #6, !dbg !634
    #dbg_assign(i1 poison, !488, !DIExpression(), !452, ptr %17, !DIExpression(), !635)
    #dbg_value(ptr @.str.13, !493, !DIExpression(), !635)
    #dbg_value(i32 0, !494, !DIExpression(), !635)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #5, !dbg !637
    #dbg_value(i32 poison, !494, !DIExpression(), !635)
    #dbg_value(i64 0, !495, !DIExpression(), !635)
  %223 = load ptr, ptr @sCrashOut.0, align 16, !dbg !638
  %224 = ptrtoint ptr %223 to i64, !dbg !639
  %225 = add i64 %224, -1, !dbg !639
  %226 = icmp ult i64 %225, -2, !dbg !639
  br i1 %226, label %227, label %229, !dbg !639

227:                                              ; preds = %219
  %228 = call i32 @WriteFile(ptr noundef nonnull %223, ptr noundef nonnull @.str.13, i32 noundef 5, ptr noundef nonnull %17, ptr noundef null) #4, !dbg !640
  br label %229, !dbg !641

229:                                              ; preds = %227, %219
    #dbg_value(i64 1, !495, !DIExpression(), !635)
  %230 = load ptr, ptr @sCrashOut.1, align 8, !dbg !638
  %231 = ptrtoint ptr %230 to i64, !dbg !642
  %232 = add i64 %231, -1, !dbg !642
  %233 = icmp ult i64 %232, -2, !dbg !642
  br i1 %233, label %234, label %236, !dbg !642

234:                                              ; preds = %229
  %235 = call i32 @WriteFile(ptr noundef nonnull %230, ptr noundef nonnull @.str.13, i32 noundef 5, ptr noundef nonnull %17, ptr noundef null) #4, !dbg !640
  br label %236, !dbg !641

236:                                              ; preds = %229, %234
    #dbg_value(i64 2, !495, !DIExpression(), !635)
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #5, !dbg !643
  %237 = load ptr, ptr %168, align 8, !dbg !644
  %238 = getelementptr inbounds nuw i8, ptr %237, i64 128, !dbg !645
  %239 = load i64, ptr %238, align 16, !dbg !645
  call fastcc void @crash_hex(i64 noundef %239) #6, !dbg !646
    #dbg_assign(i1 poison, !488, !DIExpression(), !451, ptr %16, !DIExpression(), !647)
    #dbg_value(ptr @.str.14, !493, !DIExpression(), !647)
    #dbg_value(i32 0, !494, !DIExpression(), !647)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #5, !dbg !649
    #dbg_value(i32 poison, !494, !DIExpression(), !647)
    #dbg_value(i64 0, !495, !DIExpression(), !647)
  %240 = load ptr, ptr @sCrashOut.0, align 16, !dbg !650
  %241 = ptrtoint ptr %240 to i64, !dbg !651
  %242 = add i64 %241, -1, !dbg !651
  %243 = icmp ult i64 %242, -2, !dbg !651
  br i1 %243, label %244, label %246, !dbg !651

244:                                              ; preds = %236
  %245 = call i32 @WriteFile(ptr noundef nonnull %240, ptr noundef nonnull @.str.14, i32 noundef 5, ptr noundef nonnull %16, ptr noundef null) #4, !dbg !652
  br label %246, !dbg !653

246:                                              ; preds = %244, %236
    #dbg_value(i64 1, !495, !DIExpression(), !647)
  %247 = load ptr, ptr @sCrashOut.1, align 8, !dbg !650
  %248 = ptrtoint ptr %247 to i64, !dbg !654
  %249 = add i64 %248, -1, !dbg !654
  %250 = icmp ult i64 %249, -2, !dbg !654
  br i1 %250, label %251, label %253, !dbg !654

251:                                              ; preds = %246
  %252 = call i32 @WriteFile(ptr noundef nonnull %247, ptr noundef nonnull @.str.14, i32 noundef 5, ptr noundef nonnull %16, ptr noundef null) #4, !dbg !652
  br label %253, !dbg !653

253:                                              ; preds = %246, %251
    #dbg_value(i64 2, !495, !DIExpression(), !647)
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #5, !dbg !655
  %254 = load ptr, ptr %168, align 8, !dbg !656
  %255 = getelementptr inbounds nuw i8, ptr %254, i64 136, !dbg !657
  %256 = load i64, ptr %255, align 8, !dbg !657
  call fastcc void @crash_hex(i64 noundef %256) #6, !dbg !658
    #dbg_assign(i1 poison, !488, !DIExpression(), !450, ptr %15, !DIExpression(), !659)
    #dbg_value(ptr @.str.15, !493, !DIExpression(), !659)
    #dbg_value(i32 0, !494, !DIExpression(), !659)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #5, !dbg !661
    #dbg_value(i32 poison, !494, !DIExpression(), !659)
    #dbg_value(i64 0, !495, !DIExpression(), !659)
  %257 = load ptr, ptr @sCrashOut.0, align 16, !dbg !662
  %258 = ptrtoint ptr %257 to i64, !dbg !663
  %259 = add i64 %258, -1, !dbg !663
  %260 = icmp ult i64 %259, -2, !dbg !663
  br i1 %260, label %261, label %263, !dbg !663

261:                                              ; preds = %253
  %262 = call i32 @WriteFile(ptr noundef nonnull %257, ptr noundef nonnull @.str.15, i32 noundef 6, ptr noundef nonnull %15, ptr noundef null) #4, !dbg !664
  br label %263, !dbg !665

263:                                              ; preds = %261, %253
    #dbg_value(i64 1, !495, !DIExpression(), !659)
  %264 = load ptr, ptr @sCrashOut.1, align 8, !dbg !662
  %265 = ptrtoint ptr %264 to i64, !dbg !666
  %266 = add i64 %265, -1, !dbg !666
  %267 = icmp ult i64 %266, -2, !dbg !666
  br i1 %267, label %268, label %270, !dbg !666

268:                                              ; preds = %263
  %269 = call i32 @WriteFile(ptr noundef nonnull %264, ptr noundef nonnull @.str.15, i32 noundef 6, ptr noundef nonnull %15, ptr noundef null) #4, !dbg !664
  br label %270, !dbg !665

270:                                              ; preds = %263, %268
    #dbg_value(i64 2, !495, !DIExpression(), !659)
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #5, !dbg !667
  %271 = load ptr, ptr %168, align 8, !dbg !668
  %272 = getelementptr inbounds nuw i8, ptr %271, i64 168, !dbg !669
  %273 = load i64, ptr %272, align 8, !dbg !669
  call fastcc void @crash_hex(i64 noundef %273) #6, !dbg !670
    #dbg_assign(i1 poison, !488, !DIExpression(), !449, ptr %14, !DIExpression(), !671)
    #dbg_value(ptr @.str.16, !493, !DIExpression(), !671)
    #dbg_value(i32 0, !494, !DIExpression(), !671)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #5, !dbg !673
    #dbg_value(i32 poison, !494, !DIExpression(), !671)
    #dbg_value(i64 0, !495, !DIExpression(), !671)
  %274 = load ptr, ptr @sCrashOut.0, align 16, !dbg !674
  %275 = ptrtoint ptr %274 to i64, !dbg !675
  %276 = add i64 %275, -1, !dbg !675
  %277 = icmp ult i64 %276, -2, !dbg !675
  br i1 %277, label %278, label %280, !dbg !675

278:                                              ; preds = %270
  %279 = call i32 @WriteFile(ptr noundef nonnull %274, ptr noundef nonnull @.str.16, i32 noundef 5, ptr noundef nonnull %14, ptr noundef null) #4, !dbg !676
  br label %280, !dbg !677

280:                                              ; preds = %278, %270
    #dbg_value(i64 1, !495, !DIExpression(), !671)
  %281 = load ptr, ptr @sCrashOut.1, align 8, !dbg !674
  %282 = ptrtoint ptr %281 to i64, !dbg !678
  %283 = add i64 %282, -1, !dbg !678
  %284 = icmp ult i64 %283, -2, !dbg !678
  br i1 %284, label %285, label %287, !dbg !678

285:                                              ; preds = %280
  %286 = call i32 @WriteFile(ptr noundef nonnull %281, ptr noundef nonnull @.str.16, i32 noundef 5, ptr noundef nonnull %14, ptr noundef null) #4, !dbg !676
  br label %287, !dbg !677

287:                                              ; preds = %280, %285
    #dbg_value(i64 2, !495, !DIExpression(), !671)
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #5, !dbg !679
  %288 = load ptr, ptr %168, align 8, !dbg !680
  %289 = getelementptr inbounds nuw i8, ptr %288, i64 176, !dbg !681
  %290 = load i64, ptr %289, align 16, !dbg !681
  call fastcc void @crash_hex(i64 noundef %290) #6, !dbg !682
    #dbg_assign(i1 poison, !488, !DIExpression(), !448, ptr %13, !DIExpression(), !683)
    #dbg_value(ptr @.str.17, !493, !DIExpression(), !683)
    #dbg_value(i32 0, !494, !DIExpression(), !683)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #5, !dbg !685
    #dbg_value(i32 poison, !494, !DIExpression(), !683)
    #dbg_value(i64 0, !495, !DIExpression(), !683)
  %291 = load ptr, ptr @sCrashOut.0, align 16, !dbg !686
  %292 = ptrtoint ptr %291 to i64, !dbg !687
  %293 = add i64 %292, -1, !dbg !687
  %294 = icmp ult i64 %293, -2, !dbg !687
  br i1 %294, label %295, label %297, !dbg !687

295:                                              ; preds = %287
  %296 = call i32 @WriteFile(ptr noundef nonnull %291, ptr noundef nonnull @.str.17, i32 noundef 4, ptr noundef nonnull %13, ptr noundef null) #4, !dbg !688
  br label %297, !dbg !689

297:                                              ; preds = %295, %287
    #dbg_value(i64 1, !495, !DIExpression(), !683)
  %298 = load ptr, ptr @sCrashOut.1, align 8, !dbg !686
  %299 = ptrtoint ptr %298 to i64, !dbg !690
  %300 = add i64 %299, -1, !dbg !690
  %301 = icmp ult i64 %300, -2, !dbg !690
  br i1 %301, label %302, label %304, !dbg !690

302:                                              ; preds = %297
  %303 = call i32 @WriteFile(ptr noundef nonnull %298, ptr noundef nonnull @.str.17, i32 noundef 4, ptr noundef nonnull %13, ptr noundef null) #4, !dbg !688
  br label %304, !dbg !689

304:                                              ; preds = %297, %302
    #dbg_value(i64 2, !495, !DIExpression(), !683)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #5, !dbg !691
  %305 = load ptr, ptr %168, align 8, !dbg !692
  %306 = getelementptr inbounds nuw i8, ptr %305, i64 184, !dbg !693
  %307 = load i64, ptr %306, align 8, !dbg !693
  call fastcc void @crash_hex(i64 noundef %307) #6, !dbg !694
    #dbg_assign(i1 poison, !488, !DIExpression(), !447, ptr %12, !DIExpression(), !695)
    #dbg_value(ptr @.str.18, !493, !DIExpression(), !695)
    #dbg_value(i32 0, !494, !DIExpression(), !695)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #5, !dbg !697
    #dbg_value(i32 poison, !494, !DIExpression(), !695)
    #dbg_value(i64 0, !495, !DIExpression(), !695)
  %308 = load ptr, ptr @sCrashOut.0, align 16, !dbg !698
  %309 = ptrtoint ptr %308 to i64, !dbg !699
  %310 = add i64 %309, -1, !dbg !699
  %311 = icmp ult i64 %310, -2, !dbg !699
  br i1 %311, label %312, label %314, !dbg !699

312:                                              ; preds = %304
  %313 = call i32 @WriteFile(ptr noundef nonnull %308, ptr noundef nonnull @.str.18, i32 noundef 4, ptr noundef nonnull %12, ptr noundef null) #4, !dbg !700
  br label %314, !dbg !701

314:                                              ; preds = %312, %304
    #dbg_value(i64 1, !495, !DIExpression(), !695)
  %315 = load ptr, ptr @sCrashOut.1, align 8, !dbg !698
  %316 = ptrtoint ptr %315 to i64, !dbg !702
  %317 = add i64 %316, -1, !dbg !702
  %318 = icmp ult i64 %317, -2, !dbg !702
  br i1 %318, label %319, label %321, !dbg !702

319:                                              ; preds = %314
  %320 = call i32 @WriteFile(ptr noundef nonnull %315, ptr noundef nonnull @.str.18, i32 noundef 4, ptr noundef nonnull %12, ptr noundef null) #4, !dbg !700
  br label %321, !dbg !701

321:                                              ; preds = %314, %319
    #dbg_value(i64 2, !495, !DIExpression(), !695)
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #5, !dbg !703
  %322 = load ptr, ptr %168, align 8, !dbg !704
  %323 = getelementptr inbounds nuw i8, ptr %322, i64 192, !dbg !705
  %324 = load i64, ptr %323, align 16, !dbg !705
  call fastcc void @crash_hex(i64 noundef %324) #6, !dbg !706
    #dbg_assign(i1 poison, !488, !DIExpression(), !446, ptr %11, !DIExpression(), !707)
    #dbg_value(ptr @.str.19, !493, !DIExpression(), !707)
    #dbg_value(i32 0, !494, !DIExpression(), !707)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #5, !dbg !709
    #dbg_value(i32 poison, !494, !DIExpression(), !707)
    #dbg_value(i64 0, !495, !DIExpression(), !707)
  %325 = load ptr, ptr @sCrashOut.0, align 16, !dbg !710
  %326 = ptrtoint ptr %325 to i64, !dbg !711
  %327 = add i64 %326, -1, !dbg !711
  %328 = icmp ult i64 %327, -2, !dbg !711
  br i1 %328, label %329, label %331, !dbg !711

329:                                              ; preds = %321
  %330 = call i32 @WriteFile(ptr noundef nonnull %325, ptr noundef nonnull @.str.19, i32 noundef 39, ptr noundef nonnull %11, ptr noundef null) #4, !dbg !712
  br label %331, !dbg !713

331:                                              ; preds = %329, %321
    #dbg_value(i64 1, !495, !DIExpression(), !707)
  %332 = load ptr, ptr @sCrashOut.1, align 8, !dbg !710
  %333 = ptrtoint ptr %332 to i64, !dbg !714
  %334 = add i64 %333, -1, !dbg !714
  %335 = icmp ult i64 %334, -2, !dbg !714
  br i1 %335, label %336, label %338, !dbg !714

336:                                              ; preds = %331
  %337 = call i32 @WriteFile(ptr noundef nonnull %332, ptr noundef nonnull @.str.19, i32 noundef 39, ptr noundef nonnull %11, ptr noundef null) #4, !dbg !712
  br label %338, !dbg !713

338:                                              ; preds = %331, %336
    #dbg_value(i64 2, !495, !DIExpression(), !707)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #5, !dbg !715
  %339 = getelementptr inbounds nuw i8, ptr %34, i64 16, !dbg !716
  %340 = load ptr, ptr %339, align 8, !dbg !716
  %341 = ptrtoint ptr %340 to i64, !dbg !717
  call fastcc void @crash_hex(i64 noundef %341) #6, !dbg !718
    #dbg_assign(i1 poison, !488, !DIExpression(), !445, ptr %10, !DIExpression(), !719)
    #dbg_value(ptr @.str.20, !493, !DIExpression(), !719)
    #dbg_value(i32 0, !494, !DIExpression(), !719)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #5, !dbg !721
    #dbg_value(i32 poison, !494, !DIExpression(), !719)
    #dbg_value(i64 0, !495, !DIExpression(), !719)
  %342 = load ptr, ptr @sCrashOut.0, align 16, !dbg !722
  %343 = ptrtoint ptr %342 to i64, !dbg !723
  %344 = add i64 %343, -1, !dbg !723
  %345 = icmp ult i64 %344, -2, !dbg !723
  br i1 %345, label %346, label %348, !dbg !723

346:                                              ; preds = %338
  %347 = call i32 @WriteFile(ptr noundef nonnull %342, ptr noundef nonnull @.str.20, i32 noundef 4, ptr noundef nonnull %10, ptr noundef null) #4, !dbg !724
  br label %348, !dbg !725

348:                                              ; preds = %346, %338
    #dbg_value(i64 1, !495, !DIExpression(), !719)
  %349 = load ptr, ptr @sCrashOut.1, align 8, !dbg !722
  %350 = ptrtoint ptr %349 to i64, !dbg !726
  %351 = add i64 %350, -1, !dbg !726
  %352 = icmp ult i64 %351, -2, !dbg !726
  br i1 %352, label %353, label %355, !dbg !726

353:                                              ; preds = %348
  %354 = call i32 @WriteFile(ptr noundef nonnull %349, ptr noundef nonnull @.str.20, i32 noundef 4, ptr noundef nonnull %10, ptr noundef null) #4, !dbg !724
  br label %355, !dbg !725

355:                                              ; preds = %348, %353
    #dbg_value(i64 2, !495, !DIExpression(), !719)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #5, !dbg !727
  %356 = getelementptr inbounds nuw i8, ptr %34, i64 8, !dbg !728
  %357 = load ptr, ptr %356, align 8, !dbg !728
  %358 = ptrtoint ptr %357 to i64, !dbg !729
  call fastcc void @crash_hex(i64 noundef %358) #6, !dbg !730
  %359 = call ptr @Port_DataSummary() #4, !dbg !731
  %360 = load i8, ptr %359, align 1, !dbg !731
  %361 = icmp eq i8 %360, 0, !dbg !733
  br i1 %361, label %400, label %362, !dbg !734

362:                                              ; preds = %355
    #dbg_assign(i1 poison, !488, !DIExpression(), !444, ptr %9, !DIExpression(), !735)
    #dbg_value(ptr @.str.21, !493, !DIExpression(), !735)
    #dbg_value(i32 0, !494, !DIExpression(), !735)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #5, !dbg !738
    #dbg_value(i32 poison, !494, !DIExpression(), !735)
    #dbg_value(i64 0, !495, !DIExpression(), !735)
  %363 = load ptr, ptr @sCrashOut.0, align 16, !dbg !739
  %364 = ptrtoint ptr %363 to i64, !dbg !740
  %365 = add i64 %364, -1, !dbg !740
  %366 = icmp ult i64 %365, -2, !dbg !740
  br i1 %366, label %367, label %369, !dbg !740

367:                                              ; preds = %362
  %368 = call i32 @WriteFile(ptr noundef nonnull %363, ptr noundef nonnull @.str.21, i32 noundef 2, ptr noundef nonnull %9, ptr noundef null) #4, !dbg !741
  br label %369, !dbg !742

369:                                              ; preds = %367, %362
    #dbg_value(i64 1, !495, !DIExpression(), !735)
  %370 = load ptr, ptr @sCrashOut.1, align 8, !dbg !739
  %371 = ptrtoint ptr %370 to i64, !dbg !743
  %372 = add i64 %371, -1, !dbg !743
  %373 = icmp ult i64 %372, -2, !dbg !743
  br i1 %373, label %374, label %376, !dbg !743

374:                                              ; preds = %369
  %375 = call i32 @WriteFile(ptr noundef nonnull %370, ptr noundef nonnull @.str.21, i32 noundef 2, ptr noundef nonnull %9, ptr noundef null) #4, !dbg !741
  br label %376, !dbg !742

376:                                              ; preds = %369, %374
    #dbg_value(i64 2, !495, !DIExpression(), !735)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #5, !dbg !744
  %377 = call ptr @Port_DataSummary() #4, !dbg !745
    #dbg_assign(i1 poison, !488, !DIExpression(), !443, ptr %8, !DIExpression(), !746)
    #dbg_value(ptr %377, !493, !DIExpression(), !746)
    #dbg_value(i32 0, !494, !DIExpression(), !746)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #5, !dbg !748
  br label %378, !dbg !749

378:                                              ; preds = %378, %376
  %379 = phi i32 [ 0, %376 ], [ %384, %378 ], !dbg !746
    #dbg_value(i32 %379, !494, !DIExpression(), !746)
  %380 = zext i32 %379 to i64, !dbg !750
  %381 = getelementptr inbounds nuw i8, ptr %377, i64 %380, !dbg !750
  %382 = load i8, ptr %381, align 1, !dbg !750
  %383 = icmp eq i8 %382, 0, !dbg !751
  %384 = add i32 %379, 1, !dbg !752
    #dbg_value(i32 %384, !494, !DIExpression(), !746)
  br i1 %383, label %385, label %378, !dbg !753, !llvm.loop !754

385:                                              ; preds = %378
    #dbg_value(i64 0, !495, !DIExpression(), !746)
  %386 = load ptr, ptr @sCrashOut.0, align 16, !dbg !756
  %387 = ptrtoint ptr %386 to i64, !dbg !757
  %388 = add i64 %387, -1, !dbg !757
  %389 = icmp ult i64 %388, -2, !dbg !757
  br i1 %389, label %390, label %392, !dbg !757

390:                                              ; preds = %385
  %391 = call i32 @WriteFile(ptr noundef nonnull %386, ptr noundef nonnull %377, i32 noundef %379, ptr noundef nonnull %8, ptr noundef null) #4, !dbg !758
  br label %392, !dbg !759

392:                                              ; preds = %390, %385
    #dbg_value(i64 1, !495, !DIExpression(), !746)
  %393 = load ptr, ptr @sCrashOut.1, align 8, !dbg !756
  %394 = ptrtoint ptr %393 to i64, !dbg !760
  %395 = add i64 %394, -1, !dbg !760
  %396 = icmp ult i64 %395, -2, !dbg !760
  br i1 %396, label %397, label %399, !dbg !760

397:                                              ; preds = %392
  %398 = call i32 @WriteFile(ptr noundef nonnull %393, ptr noundef nonnull %377, i32 noundef %379, ptr noundef nonnull %8, ptr noundef null) #4, !dbg !758
  br label %399, !dbg !759

399:                                              ; preds = %392, %397
    #dbg_value(i64 2, !495, !DIExpression(), !746)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #5, !dbg !761
  br label %400, !dbg !762

400:                                              ; preds = %399, %355
  call void @llvm.lifetime.start.p0(ptr nonnull %28) #5, !dbg !763
  %401 = call i32 @GetEnvironmentVariableA(ptr noundef nonnull @.str.22, ptr noundef nonnull %28, i32 noundef 8) #4, !dbg !764
  %402 = icmp eq i32 %401, 0, !dbg !765
  br i1 %402, label %483, label %403, !dbg !766

403:                                              ; preds = %400
  call void @llvm.lifetime.start.p0(ptr nonnull %29) #5, !dbg !767
  call void @llvm.lifetime.start.p0(ptr nonnull %30) #5, !dbg !768
  store i64 0, ptr %30, align 8, !dbg !769, !DIAssignID !770
    #dbg_assign(i64 0, !346, !DIExpression(), !770, ptr %30, !DIExpression(), !467)
  %404 = load ptr, ptr %168, align 8, !dbg !771
  %405 = getelementptr inbounds nuw i8, ptr %404, i64 152, !dbg !772
  %406 = load i64, ptr %405, align 8, !dbg !773
    #dbg_value(i64 %406, !348, !DIExpression(), !467)
  %407 = load ptr, ptr %356, align 8, !dbg !774
  %408 = ptrtoint ptr %407 to i64, !dbg !775
    #dbg_value(i64 %408, !349, !DIExpression(), !467)
  %409 = load ptr, ptr %339, align 8, !dbg !776
  %410 = ptrtoint ptr %409 to i64, !dbg !777
  %411 = icmp uge i64 %406, %410, !dbg !778
  %412 = icmp ult i64 %406, %408
  %413 = select i1 %411, i1 %412, i1 false, !dbg !779
  br i1 %413, label %414, label %482, !dbg !779

414:                                              ; preds = %403
  %415 = sub nuw i64 %408, %406, !dbg !780
    #dbg_value(i64 %415, !350, !DIExpression(), !781)
  %416 = call i64 @llvm.umin.i64(i64 %415, i64 1024), !dbg !782
    #dbg_value(i64 %416, !350, !DIExpression(), !781)
  %417 = call ptr @GetCurrentProcess() #4, !dbg !784
  %418 = inttoptr i64 %406 to ptr, !dbg !785
  %419 = call i32 @ReadProcessMemory(ptr noundef %417, ptr noundef %418, ptr noundef nonnull %29, i64 noundef %416, ptr noundef nonnull %30) #4, !dbg !786
  %420 = icmp eq i32 %419, 0, !dbg !787
  br i1 %420, label %482, label %421, !dbg !788

421:                                              ; preds = %414
    #dbg_assign(i1 poison, !488, !DIExpression(), !442, ptr %7, !DIExpression(), !789)
    #dbg_value(ptr @.str.23, !493, !DIExpression(), !789)
    #dbg_value(i32 0, !494, !DIExpression(), !789)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !791
    #dbg_value(i32 poison, !494, !DIExpression(), !789)
    #dbg_value(i64 0, !495, !DIExpression(), !789)
  %422 = load ptr, ptr @sCrashOut.0, align 16, !dbg !792
  %423 = ptrtoint ptr %422 to i64, !dbg !793
  %424 = add i64 %423, -1, !dbg !793
  %425 = icmp ult i64 %424, -2, !dbg !793
  br i1 %425, label %426, label %428, !dbg !793

426:                                              ; preds = %421
  %427 = call i32 @WriteFile(ptr noundef nonnull %422, ptr noundef nonnull @.str.23, i32 noundef 64, ptr noundef nonnull %7, ptr noundef null) #4, !dbg !794
  br label %428, !dbg !795

428:                                              ; preds = %426, %421
    #dbg_value(i64 1, !495, !DIExpression(), !789)
  %429 = load ptr, ptr @sCrashOut.1, align 8, !dbg !792
  %430 = ptrtoint ptr %429 to i64, !dbg !796
  %431 = add i64 %430, -1, !dbg !796
  %432 = icmp ult i64 %431, -2, !dbg !796
  br i1 %432, label %433, label %435, !dbg !796

433:                                              ; preds = %428
  %434 = call i32 @WriteFile(ptr noundef nonnull %429, ptr noundef nonnull @.str.23, i32 noundef 64, ptr noundef nonnull %7, ptr noundef null) #4, !dbg !794
  br label %435, !dbg !795

435:                                              ; preds = %428, %433
    #dbg_value(i64 2, !495, !DIExpression(), !789)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !797
    #dbg_value(i64 0, !353, !DIExpression(), !798)
  %436 = load i64, ptr %30, align 8, !dbg !799
  %437 = icmp ult i64 %436, 8, !dbg !801
  br i1 %437, label %482, label %438, !dbg !802

438:                                              ; preds = %435, %477
  %439 = phi i64 [ %478, %477 ], [ %436, %435 ]
  %440 = phi i64 [ %479, %477 ], [ 0, %435 ]
    #dbg_value(i64 %440, !353, !DIExpression(), !798)
  %441 = getelementptr inbounds nuw i64, ptr %29, i64 %440, !dbg !803
  %442 = load i64, ptr %441, align 8, !dbg !803
  %443 = and i64 %442, -16777216, !dbg !805
  %444 = icmp eq i64 %443, 536870912, !dbg !805
  br i1 %444, label %445, label %477, !dbg !805

445:                                              ; preds = %438
  %446 = shl nuw i64 %440, 3, !dbg !806
  call fastcc void @crash_hex(i64 noundef %446) #6, !dbg !808
    #dbg_assign(i1 poison, !488, !DIExpression(), !441, ptr %6, !DIExpression(), !809)
    #dbg_value(ptr @.str.24, !493, !DIExpression(), !809)
    #dbg_value(i32 0, !494, !DIExpression(), !809)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !811
    #dbg_value(i32 poison, !494, !DIExpression(), !809)
    #dbg_value(i64 0, !495, !DIExpression(), !809)
  %447 = load ptr, ptr @sCrashOut.0, align 16, !dbg !812
  %448 = ptrtoint ptr %447 to i64, !dbg !813
  %449 = add i64 %448, -1, !dbg !813
  %450 = icmp ult i64 %449, -2, !dbg !813
  br i1 %450, label %451, label %453, !dbg !813

451:                                              ; preds = %445
  %452 = call i32 @WriteFile(ptr noundef nonnull %447, ptr noundef nonnull @.str.24, i32 noundef 1, ptr noundef nonnull %6, ptr noundef null) #4, !dbg !814
  br label %453, !dbg !815

453:                                              ; preds = %451, %445
    #dbg_value(i64 1, !495, !DIExpression(), !809)
  %454 = load ptr, ptr @sCrashOut.1, align 8, !dbg !812
  %455 = ptrtoint ptr %454 to i64, !dbg !816
  %456 = add i64 %455, -1, !dbg !816
  %457 = icmp ult i64 %456, -2, !dbg !816
  br i1 %457, label %458, label %460, !dbg !816

458:                                              ; preds = %453
  %459 = call i32 @WriteFile(ptr noundef nonnull %454, ptr noundef nonnull @.str.24, i32 noundef 1, ptr noundef nonnull %6, ptr noundef null) #4, !dbg !814
  br label %460, !dbg !815

460:                                              ; preds = %453, %458
    #dbg_value(i64 2, !495, !DIExpression(), !809)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !817
  %461 = load i64, ptr %441, align 8, !dbg !818
  call fastcc void @crash_hex(i64 noundef %461) #6, !dbg !819
    #dbg_assign(i1 poison, !488, !DIExpression(), !440, ptr %5, !DIExpression(), !820)
    #dbg_value(ptr @.str.21, !493, !DIExpression(), !820)
    #dbg_value(i32 0, !494, !DIExpression(), !820)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !822
    #dbg_value(i32 poison, !494, !DIExpression(), !820)
    #dbg_value(i64 0, !495, !DIExpression(), !820)
  %462 = load ptr, ptr @sCrashOut.0, align 16, !dbg !823
  %463 = ptrtoint ptr %462 to i64, !dbg !824
  %464 = add i64 %463, -1, !dbg !824
  %465 = icmp ult i64 %464, -2, !dbg !824
  br i1 %465, label %466, label %468, !dbg !824

466:                                              ; preds = %460
  %467 = call i32 @WriteFile(ptr noundef nonnull %462, ptr noundef nonnull @.str.21, i32 noundef 2, ptr noundef nonnull %5, ptr noundef null) #4, !dbg !825
  br label %468, !dbg !826

468:                                              ; preds = %466, %460
    #dbg_value(i64 1, !495, !DIExpression(), !820)
  %469 = load ptr, ptr @sCrashOut.1, align 8, !dbg !823
  %470 = ptrtoint ptr %469 to i64, !dbg !827
  %471 = add i64 %470, -1, !dbg !827
  %472 = icmp ult i64 %471, -2, !dbg !827
  br i1 %472, label %473, label %475, !dbg !827

473:                                              ; preds = %468
  %474 = call i32 @WriteFile(ptr noundef nonnull %469, ptr noundef nonnull @.str.21, i32 noundef 2, ptr noundef nonnull %5, ptr noundef null) #4, !dbg !825
  br label %475, !dbg !826

475:                                              ; preds = %468, %473
    #dbg_value(i64 2, !495, !DIExpression(), !820)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !828
  %476 = load i64, ptr %30, align 8, !dbg !799
  br label %477, !dbg !829

477:                                              ; preds = %438, %475
  %478 = phi i64 [ %439, %438 ], [ %476, %475 ], !dbg !799
  %479 = add nuw nsw i64 %440, 1, !dbg !830
    #dbg_value(i64 %479, !353, !DIExpression(), !798)
  %480 = lshr i64 %478, 3, !dbg !831
  %481 = icmp samesign ult i64 %479, %480, !dbg !832
  br i1 %481, label %438, label %482, !dbg !833, !llvm.loop !834

482:                                              ; preds = %477, %435, %414, %403
  call void @llvm.lifetime.end.p0(ptr nonnull %30) #5, !dbg !837
  call void @llvm.lifetime.end.p0(ptr nonnull %29) #5, !dbg !837
  br label %483, !dbg !838

483:                                              ; preds = %482, %400
  call void @llvm.lifetime.end.p0(ptr nonnull %28) #5, !dbg !839
    #dbg_assign(i1 poison, !488, !DIExpression(), !439, ptr %4, !DIExpression(), !840)
    #dbg_value(ptr @.str.25, !493, !DIExpression(), !840)
    #dbg_value(i32 0, !494, !DIExpression(), !840)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !842
    #dbg_value(i32 poison, !494, !DIExpression(), !840)
    #dbg_value(i64 0, !495, !DIExpression(), !840)
  %484 = load ptr, ptr @sCrashOut.0, align 16, !dbg !843
  %485 = ptrtoint ptr %484 to i64, !dbg !844
  %486 = add i64 %485, -1, !dbg !844
  %487 = icmp ult i64 %486, -2, !dbg !844
  br i1 %487, label %488, label %490, !dbg !844

488:                                              ; preds = %483
  %489 = call i32 @WriteFile(ptr noundef nonnull %484, ptr noundef nonnull @.str.25, i32 noundef 105, ptr noundef nonnull %4, ptr noundef null) #4, !dbg !845
  br label %490, !dbg !846

490:                                              ; preds = %488, %483
    #dbg_value(i64 1, !495, !DIExpression(), !840)
  %491 = load ptr, ptr @sCrashOut.1, align 8, !dbg !843
  %492 = ptrtoint ptr %491 to i64, !dbg !847
  %493 = add i64 %492, -1, !dbg !847
  %494 = icmp ult i64 %493, -2, !dbg !847
  br i1 %494, label %495, label %497, !dbg !847

495:                                              ; preds = %490
  %496 = call i32 @WriteFile(ptr noundef nonnull %491, ptr noundef nonnull @.str.25, i32 noundef 105, ptr noundef nonnull %4, ptr noundef null) #4, !dbg !845
  br label %497, !dbg !846

497:                                              ; preds = %490, %495
    #dbg_value(i64 2, !495, !DIExpression(), !840)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !848
  %498 = call i16 @RtlCaptureStackBackTrace(i32 noundef 0, i32 noundef 32, ptr noundef nonnull %27, ptr noundef null) #4, !dbg !849
    #dbg_value(i16 %498, !332, !DIExpression(), !463)
    #dbg_value(i16 0, !335, !DIExpression(), !463)
  %499 = icmp eq i16 %498, 0, !dbg !850
  br i1 %499, label %524, label %500, !dbg !853

500:                                              ; preds = %497
  %501 = zext i16 %498 to i64, !dbg !854
  br label %502, !dbg !855

502:                                              ; preds = %500, %521
  %503 = phi i64 [ 0, %500 ], [ %522, %521 ]
    #dbg_value(i64 %503, !335, !DIExpression(), !463)
  %504 = getelementptr inbounds nuw ptr, ptr %27, i64 %503, !dbg !856
  %505 = load ptr, ptr %504, align 8, !dbg !856
  %506 = ptrtoint ptr %505 to i64, !dbg !858
  call fastcc void @crash_hex(i64 noundef %506) #6, !dbg !859
  %507 = load ptr, ptr %504, align 8, !dbg !860
  call fastcc void @crash_where(ptr noundef %507) #6, !dbg !861
    #dbg_assign(i1 poison, !488, !DIExpression(), !438, ptr %3, !DIExpression(), !862)
    #dbg_value(ptr @.str.21, !493, !DIExpression(), !862)
    #dbg_value(i32 0, !494, !DIExpression(), !862)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !864
    #dbg_value(i32 poison, !494, !DIExpression(), !862)
    #dbg_value(i64 0, !495, !DIExpression(), !862)
  %508 = load ptr, ptr @sCrashOut.0, align 16, !dbg !865
  %509 = ptrtoint ptr %508 to i64, !dbg !866
  %510 = add i64 %509, -1, !dbg !866
  %511 = icmp ult i64 %510, -2, !dbg !866
  br i1 %511, label %512, label %514, !dbg !866

512:                                              ; preds = %502
  %513 = call i32 @WriteFile(ptr noundef nonnull %508, ptr noundef nonnull @.str.21, i32 noundef 2, ptr noundef nonnull %3, ptr noundef null) #4, !dbg !867
  br label %514, !dbg !868

514:                                              ; preds = %512, %502
    #dbg_value(i64 1, !495, !DIExpression(), !862)
  %515 = load ptr, ptr @sCrashOut.1, align 8, !dbg !865
  %516 = ptrtoint ptr %515 to i64, !dbg !869
  %517 = add i64 %516, -1, !dbg !869
  %518 = icmp ult i64 %517, -2, !dbg !869
  br i1 %518, label %519, label %521, !dbg !869

519:                                              ; preds = %514
  %520 = call i32 @WriteFile(ptr noundef nonnull %515, ptr noundef nonnull @.str.21, i32 noundef 2, ptr noundef nonnull %3, ptr noundef null) #4, !dbg !867
  br label %521, !dbg !868

521:                                              ; preds = %514, %519
    #dbg_value(i64 2, !495, !DIExpression(), !862)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !870
  %522 = add nuw nsw i64 %503, 1, !dbg !871
    #dbg_value(i64 %522, !335, !DIExpression(), !463)
  %523 = icmp eq i64 %522, %501, !dbg !854
  br i1 %523, label %524, label %502, !dbg !872, !llvm.loop !873

524:                                              ; preds = %521, %497
    #dbg_assign(i1 poison, !488, !DIExpression(), !437, ptr %2, !DIExpression(), !875)
    #dbg_value(ptr @.str.26, !493, !DIExpression(), !875)
    #dbg_value(i32 0, !494, !DIExpression(), !875)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !877
    #dbg_value(i32 poison, !494, !DIExpression(), !875)
    #dbg_value(i64 0, !495, !DIExpression(), !875)
  %525 = load ptr, ptr @sCrashOut.0, align 16, !dbg !878
  %526 = ptrtoint ptr %525 to i64, !dbg !879
  %527 = add i64 %526, -1, !dbg !879
  %528 = icmp ult i64 %527, -2, !dbg !879
  br i1 %528, label %529, label %531, !dbg !879

529:                                              ; preds = %524
  %530 = call i32 @WriteFile(ptr noundef nonnull %525, ptr noundef nonnull @.str.26, i32 noundef 42, ptr noundef nonnull %2, ptr noundef null) #4, !dbg !880
  br label %531, !dbg !881

531:                                              ; preds = %529, %524
    #dbg_value(i64 1, !495, !DIExpression(), !875)
  %532 = load ptr, ptr @sCrashOut.1, align 8, !dbg !878
  %533 = ptrtoint ptr %532 to i64, !dbg !882
  %534 = add i64 %533, -1, !dbg !882
  %535 = icmp ult i64 %534, -2, !dbg !882
  br i1 %535, label %536, label %539, !dbg !882

536:                                              ; preds = %531
  %537 = call i32 @WriteFile(ptr noundef nonnull %532, ptr noundef nonnull @.str.26, i32 noundef 42, ptr noundef nonnull %2, ptr noundef null) #4, !dbg !880
  %538 = load ptr, ptr @sCrashOut.1, align 8, !dbg !883
  br label %539, !dbg !881

539:                                              ; preds = %531, %536
  %540 = phi ptr [ %532, %531 ], [ %538, %536 ], !dbg !883
    #dbg_value(i64 2, !495, !DIExpression(), !875)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !885
  %541 = icmp eq ptr %540, inttoptr (i64 -1 to ptr), !dbg !886
  br i1 %541, label %544, label %542, !dbg !887

542:                                              ; preds = %539
  %543 = call i32 @CloseHandle(ptr noundef %540) #4, !dbg !888
  br label %544, !dbg !890

544:                                              ; preds = %539, %542, %35, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %27) #5, !dbg !891
  ret i32 0, !dbg !892
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !893 dllimport ptr @CreateFileA(ptr noundef, i32 noundef, i32 noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @crash_hex(i64 noundef %0) unnamed_addr #0 !dbg !906 {
  %2 = alloca i32, align 4, !DIAssignID !916
  %3 = alloca [20 x i8], align 16, !DIAssignID !917
    #dbg_assign(i1 poison, !911, !DIExpression(), !917, ptr %3, !DIExpression(), !918)
    #dbg_value(i64 %0, !910, !DIExpression(), !918)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !919
  store i8 48, ptr %3, align 16, !dbg !920, !DIAssignID !921
    #dbg_assign(i8 48, !911, !DIExpression(DW_OP_LLVM_fragment, 0, 8), !921, ptr %3, !DIExpression(), !918)
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !922
  store i8 120, ptr %4, align 1, !dbg !923, !DIAssignID !924
    #dbg_assign(i8 120, !911, !DIExpression(DW_OP_LLVM_fragment, 8, 8), !924, ptr %4, !DIExpression(), !918)
    #dbg_value(i32 0, !915, !DIExpression(), !918)
    #dbg_value(i64 0, !915, !DIExpression(), !918)
  %5 = lshr i64 %0, 60, !dbg !925
  %6 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %5, !dbg !929
  %7 = load i8, ptr %6, align 1, !dbg !930
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !931
  store i8 %7, ptr %8, align 2, !dbg !932
    #dbg_value(i64 1, !915, !DIExpression(), !918)
  %9 = lshr i64 %0, 56, !dbg !925
  %10 = and i64 %9, 15, !dbg !933
  %11 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %10, !dbg !929
  %12 = load i8, ptr %11, align 1, !dbg !934
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 3, !dbg !931
  store i8 %12, ptr %13, align 1, !dbg !935
    #dbg_value(i64 2, !915, !DIExpression(), !918)
  %14 = lshr i64 %0, 52, !dbg !925
  %15 = and i64 %14, 15, !dbg !933
  %16 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %15, !dbg !929
  %17 = load i8, ptr %16, align 1, !dbg !936
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !931
  store i8 %17, ptr %18, align 4, !dbg !937
    #dbg_value(i64 3, !915, !DIExpression(), !918)
  %19 = lshr i64 %0, 48, !dbg !925
  %20 = and i64 %19, 15, !dbg !933
  %21 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %20, !dbg !929
  %22 = load i8, ptr %21, align 1, !dbg !938
  %23 = getelementptr inbounds nuw i8, ptr %3, i64 5, !dbg !931
  store i8 %22, ptr %23, align 1, !dbg !939
    #dbg_value(i64 4, !915, !DIExpression(), !918)
  %24 = lshr i64 %0, 44, !dbg !925
  %25 = and i64 %24, 15, !dbg !933
  %26 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %25, !dbg !929
  %27 = load i8, ptr %26, align 1, !dbg !940
  %28 = getelementptr inbounds nuw i8, ptr %3, i64 6, !dbg !931
  store i8 %27, ptr %28, align 2, !dbg !941
    #dbg_value(i64 5, !915, !DIExpression(), !918)
  %29 = lshr i64 %0, 40, !dbg !925
  %30 = and i64 %29, 15, !dbg !933
  %31 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %30, !dbg !929
  %32 = load i8, ptr %31, align 1, !dbg !942
  %33 = getelementptr inbounds nuw i8, ptr %3, i64 7, !dbg !931
  store i8 %32, ptr %33, align 1, !dbg !943
    #dbg_value(i64 6, !915, !DIExpression(), !918)
  %34 = lshr i64 %0, 36, !dbg !925
  %35 = and i64 %34, 15, !dbg !933
  %36 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %35, !dbg !929
  %37 = load i8, ptr %36, align 1, !dbg !944
  %38 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !931
  store i8 %37, ptr %38, align 8, !dbg !945
    #dbg_value(i64 7, !915, !DIExpression(), !918)
  %39 = lshr i64 %0, 32, !dbg !925
  %40 = and i64 %39, 15, !dbg !933
  %41 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %40, !dbg !929
  %42 = load i8, ptr %41, align 1, !dbg !946
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 9, !dbg !931
  store i8 %42, ptr %43, align 1, !dbg !947
    #dbg_value(i64 8, !915, !DIExpression(), !918)
  %44 = lshr i64 %0, 28, !dbg !925
  %45 = and i64 %44, 15, !dbg !933
  %46 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %45, !dbg !929
  %47 = load i8, ptr %46, align 1, !dbg !948
  %48 = getelementptr inbounds nuw i8, ptr %3, i64 10, !dbg !931
  store i8 %47, ptr %48, align 2, !dbg !949
    #dbg_value(i64 9, !915, !DIExpression(), !918)
  %49 = lshr i64 %0, 24, !dbg !925
  %50 = and i64 %49, 15, !dbg !933
  %51 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %50, !dbg !929
  %52 = load i8, ptr %51, align 1, !dbg !950
  %53 = getelementptr inbounds nuw i8, ptr %3, i64 11, !dbg !931
  store i8 %52, ptr %53, align 1, !dbg !951
    #dbg_value(i64 10, !915, !DIExpression(), !918)
  %54 = lshr i64 %0, 20, !dbg !925
  %55 = and i64 %54, 15, !dbg !933
  %56 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %55, !dbg !929
  %57 = load i8, ptr %56, align 1, !dbg !952
  %58 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !931
  store i8 %57, ptr %58, align 4, !dbg !953
    #dbg_value(i64 11, !915, !DIExpression(), !918)
  %59 = lshr i64 %0, 16, !dbg !925
  %60 = and i64 %59, 15, !dbg !933
  %61 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %60, !dbg !929
  %62 = load i8, ptr %61, align 1, !dbg !954
  %63 = getelementptr inbounds nuw i8, ptr %3, i64 13, !dbg !931
  store i8 %62, ptr %63, align 1, !dbg !955
    #dbg_value(i64 12, !915, !DIExpression(), !918)
  %64 = lshr i64 %0, 12, !dbg !925
  %65 = and i64 %64, 15, !dbg !933
  %66 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %65, !dbg !929
  %67 = load i8, ptr %66, align 1, !dbg !956
  %68 = getelementptr inbounds nuw i8, ptr %3, i64 14, !dbg !931
  store i8 %67, ptr %68, align 2, !dbg !957
    #dbg_value(i64 13, !915, !DIExpression(), !918)
  %69 = lshr i64 %0, 8, !dbg !925
  %70 = and i64 %69, 15, !dbg !933
  %71 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %70, !dbg !929
  %72 = load i8, ptr %71, align 1, !dbg !958
  %73 = getelementptr inbounds nuw i8, ptr %3, i64 15, !dbg !931
  store i8 %72, ptr %73, align 1, !dbg !959
    #dbg_value(i64 14, !915, !DIExpression(), !918)
  %74 = lshr i64 %0, 4, !dbg !925
  %75 = and i64 %74, 15, !dbg !933
  %76 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %75, !dbg !929
  %77 = load i8, ptr %76, align 1, !dbg !960
  %78 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !931
  store i8 %77, ptr %78, align 16, !dbg !961
    #dbg_value(i64 15, !915, !DIExpression(), !918)
  %79 = and i64 %0, 15, !dbg !933
  %80 = getelementptr inbounds nuw i8, ptr @.str.27, i64 %79, !dbg !929
  %81 = load i8, ptr %80, align 1, !dbg !962
  %82 = getelementptr inbounds nuw i8, ptr %3, i64 17, !dbg !931
  store i8 %81, ptr %82, align 1, !dbg !963
    #dbg_value(i64 16, !915, !DIExpression(), !918)
  %83 = getelementptr inbounds nuw i8, ptr %3, i64 18, !dbg !964
  store i8 0, ptr %83, align 2, !dbg !965, !DIAssignID !966
    #dbg_assign(i8 0, !911, !DIExpression(DW_OP_LLVM_fragment, 144, 8), !966, ptr %83, !DIExpression(), !918)
    #dbg_assign(i1 poison, !488, !DIExpression(), !916, ptr %2, !DIExpression(), !967)
    #dbg_value(ptr %3, !493, !DIExpression(), !967)
    #dbg_value(i32 0, !494, !DIExpression(), !967)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !969
  br label %84, !dbg !970

84:                                               ; preds = %84, %1
  %85 = phi i32 [ 0, %1 ], [ %90, %84 ], !dbg !967
    #dbg_value(i32 %85, !494, !DIExpression(), !967)
  %86 = zext i32 %85 to i64, !dbg !971
  %87 = getelementptr inbounds nuw i8, ptr %3, i64 %86, !dbg !971
  %88 = load i8, ptr %87, align 1, !dbg !971
  %89 = icmp eq i8 %88, 0, !dbg !972
  %90 = add i32 %85, 1, !dbg !973
    #dbg_value(i32 %90, !494, !DIExpression(), !967)
  br i1 %89, label %91, label %84, !dbg !974, !llvm.loop !975

91:                                               ; preds = %84
    #dbg_value(i32 0, !495, !DIExpression(), !967)
    #dbg_value(i64 0, !495, !DIExpression(), !967)
  %92 = load ptr, ptr @sCrashOut.0, align 16, !dbg !977
  %93 = ptrtoint ptr %92 to i64, !dbg !978
  %94 = add i64 %93, -1, !dbg !978
  %95 = icmp ult i64 %94, -2, !dbg !978
  br i1 %95, label %96, label %98, !dbg !978

96:                                               ; preds = %91
  %97 = call i32 @WriteFile(ptr noundef nonnull %92, ptr noundef nonnull %3, i32 noundef %85, ptr noundef nonnull %2, ptr noundef null) #4, !dbg !979
  br label %98, !dbg !980

98:                                               ; preds = %96, %91
    #dbg_value(i64 1, !495, !DIExpression(), !967)
  %99 = load ptr, ptr @sCrashOut.1, align 8, !dbg !977
  %100 = ptrtoint ptr %99 to i64, !dbg !981
  %101 = add i64 %100, -1, !dbg !981
  %102 = icmp ult i64 %101, -2, !dbg !981
  br i1 %102, label %103, label %105, !dbg !981

103:                                              ; preds = %98
  %104 = call i32 @WriteFile(ptr noundef nonnull %99, ptr noundef nonnull %3, i32 noundef %85, ptr noundef nonnull %2, ptr noundef null) #4, !dbg !979
  br label %105, !dbg !980

105:                                              ; preds = %98, %103
    #dbg_value(i64 2, !495, !DIExpression(), !967)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !982
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !983
  ret void, !dbg !984
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @crash_where(ptr noundef %0) unnamed_addr #0 !dbg !985 {
  %2 = alloca i32, align 4, !DIAssignID !1001
  %3 = alloca i32, align 4, !DIAssignID !1002
  %4 = alloca i32, align 4, !DIAssignID !1003
  %5 = alloca i32, align 4, !DIAssignID !1004
  %6 = alloca ptr, align 8, !DIAssignID !1005
    #dbg_assign(i1 poison, !990, !DIExpression(), !1005, ptr %6, !DIExpression(), !1006)
  %7 = alloca [260 x i8], align 16, !DIAssignID !1007
    #dbg_assign(i1 poison, !997, !DIExpression(), !1007, ptr %7, !DIExpression(), !1006)
    #dbg_value(ptr %0, !989, !DIExpression(), !1006)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #5, !dbg !1008
  store ptr null, ptr %6, align 8, !dbg !1009, !DIAssignID !1010
    #dbg_assign(ptr null, !990, !DIExpression(), !1010, ptr %6, !DIExpression(), !1006)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #5, !dbg !1011
  %8 = call i32 @GetModuleHandleExA(i32 noundef 6, ptr noundef %0, ptr noundef nonnull %6) #4, !dbg !1012
  %9 = icmp ne i32 %8, 0, !dbg !1014
  %10 = load ptr, ptr %6, align 8
  %11 = icmp ne ptr %10, null
  %12 = select i1 %9, i1 %11, i1 false, !dbg !1015
  br i1 %12, label %13, label %85, !dbg !1015

13:                                               ; preds = %1
  %14 = call i32 @GetModuleFileNameA(ptr noundef nonnull %10, ptr noundef nonnull %7, i32 noundef 260) #4, !dbg !1016
  %15 = icmp eq i32 %14, 0, !dbg !1017
  br i1 %15, label %85, label %16, !dbg !1018

16:                                               ; preds = %13
    #dbg_assign(i1 poison, !488, !DIExpression(), !1004, ptr %5, !DIExpression(), !1019)
    #dbg_value(ptr @.str.28, !493, !DIExpression(), !1019)
    #dbg_value(i32 0, !494, !DIExpression(), !1019)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #5, !dbg !1022
    #dbg_value(i32 poison, !494, !DIExpression(), !1019)
    #dbg_value(i32 0, !495, !DIExpression(), !1019)
    #dbg_value(i64 0, !495, !DIExpression(), !1019)
  %17 = load ptr, ptr @sCrashOut.0, align 16, !dbg !1023
  %18 = ptrtoint ptr %17 to i64, !dbg !1024
  %19 = add i64 %18, -1, !dbg !1024
  %20 = icmp ult i64 %19, -2, !dbg !1024
  br i1 %20, label %21, label %23, !dbg !1024

21:                                               ; preds = %16
  %22 = call i32 @WriteFile(ptr noundef nonnull %17, ptr noundef nonnull @.str.28, i32 noundef 2, ptr noundef nonnull %5, ptr noundef null) #4, !dbg !1025
  br label %23, !dbg !1026

23:                                               ; preds = %21, %16
    #dbg_value(i64 1, !495, !DIExpression(), !1019)
  %24 = load ptr, ptr @sCrashOut.1, align 8, !dbg !1023
  %25 = ptrtoint ptr %24 to i64, !dbg !1027
  %26 = add i64 %25, -1, !dbg !1027
  %27 = icmp ult i64 %26, -2, !dbg !1027
  br i1 %27, label %28, label %30, !dbg !1027

28:                                               ; preds = %23
  %29 = call i32 @WriteFile(ptr noundef nonnull %24, ptr noundef nonnull @.str.28, i32 noundef 2, ptr noundef nonnull %5, ptr noundef null) #4, !dbg !1025
  br label %30, !dbg !1026

30:                                               ; preds = %23, %28
    #dbg_value(i64 2, !495, !DIExpression(), !1019)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #5, !dbg !1028
    #dbg_assign(i1 poison, !488, !DIExpression(), !1003, ptr %4, !DIExpression(), !1029)
    #dbg_value(ptr %7, !493, !DIExpression(), !1029)
    #dbg_value(i32 0, !494, !DIExpression(), !1029)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !1031
  br label %31, !dbg !1032

31:                                               ; preds = %31, %30
  %32 = phi i32 [ 0, %30 ], [ %37, %31 ], !dbg !1029
    #dbg_value(i32 %32, !494, !DIExpression(), !1029)
  %33 = zext i32 %32 to i64, !dbg !1033
  %34 = getelementptr inbounds nuw i8, ptr %7, i64 %33, !dbg !1033
  %35 = load i8, ptr %34, align 1, !dbg !1033
  %36 = icmp eq i8 %35, 0, !dbg !1034
  %37 = add i32 %32, 1, !dbg !1035
    #dbg_value(i32 %37, !494, !DIExpression(), !1029)
  br i1 %36, label %38, label %31, !dbg !1036, !llvm.loop !1037

38:                                               ; preds = %31
    #dbg_value(i32 0, !495, !DIExpression(), !1029)
    #dbg_value(i64 0, !495, !DIExpression(), !1029)
  %39 = load ptr, ptr @sCrashOut.0, align 16, !dbg !1039
  %40 = ptrtoint ptr %39 to i64, !dbg !1040
  %41 = add i64 %40, -1, !dbg !1040
  %42 = icmp ult i64 %41, -2, !dbg !1040
  br i1 %42, label %43, label %45, !dbg !1040

43:                                               ; preds = %38
  %44 = call i32 @WriteFile(ptr noundef nonnull %39, ptr noundef nonnull %7, i32 noundef %32, ptr noundef nonnull %4, ptr noundef null) #4, !dbg !1041
  br label %45, !dbg !1042

45:                                               ; preds = %43, %38
    #dbg_value(i64 1, !495, !DIExpression(), !1029)
  %46 = load ptr, ptr @sCrashOut.1, align 8, !dbg !1039
  %47 = ptrtoint ptr %46 to i64, !dbg !1043
  %48 = add i64 %47, -1, !dbg !1043
  %49 = icmp ult i64 %48, -2, !dbg !1043
  br i1 %49, label %50, label %52, !dbg !1043

50:                                               ; preds = %45
  %51 = call i32 @WriteFile(ptr noundef nonnull %46, ptr noundef nonnull %7, i32 noundef %32, ptr noundef nonnull %4, ptr noundef null) #4, !dbg !1041
  br label %52, !dbg !1042

52:                                               ; preds = %45, %50
    #dbg_value(i64 2, !495, !DIExpression(), !1029)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !1044
    #dbg_assign(i1 poison, !488, !DIExpression(), !1002, ptr %3, !DIExpression(), !1045)
    #dbg_value(ptr @.str.29, !493, !DIExpression(), !1045)
    #dbg_value(i32 0, !494, !DIExpression(), !1045)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #5, !dbg !1047
    #dbg_value(i32 poison, !494, !DIExpression(), !1045)
    #dbg_value(i32 0, !495, !DIExpression(), !1045)
    #dbg_value(i64 0, !495, !DIExpression(), !1045)
  %53 = load ptr, ptr @sCrashOut.0, align 16, !dbg !1048
  %54 = ptrtoint ptr %53 to i64, !dbg !1049
  %55 = add i64 %54, -1, !dbg !1049
  %56 = icmp ult i64 %55, -2, !dbg !1049
  br i1 %56, label %57, label %59, !dbg !1049

57:                                               ; preds = %52
  %58 = call i32 @WriteFile(ptr noundef nonnull %53, ptr noundef nonnull @.str.29, i32 noundef 3, ptr noundef nonnull %3, ptr noundef null) #4, !dbg !1050
  br label %59, !dbg !1051

59:                                               ; preds = %57, %52
    #dbg_value(i64 1, !495, !DIExpression(), !1045)
  %60 = load ptr, ptr @sCrashOut.1, align 8, !dbg !1048
  %61 = ptrtoint ptr %60 to i64, !dbg !1052
  %62 = add i64 %61, -1, !dbg !1052
  %63 = icmp ult i64 %62, -2, !dbg !1052
  br i1 %63, label %64, label %66, !dbg !1052

64:                                               ; preds = %59
  %65 = call i32 @WriteFile(ptr noundef nonnull %60, ptr noundef nonnull @.str.29, i32 noundef 3, ptr noundef nonnull %3, ptr noundef null) #4, !dbg !1050
  br label %66, !dbg !1051

66:                                               ; preds = %59, %64
    #dbg_value(i64 2, !495, !DIExpression(), !1045)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #5, !dbg !1053
  %67 = load ptr, ptr %6, align 8, !dbg !1054
  %68 = ptrtoint ptr %0 to i64, !dbg !1055
  %69 = ptrtoint ptr %67 to i64, !dbg !1055
  %70 = sub i64 %68, %69, !dbg !1055
  call fastcc void @crash_hex(i64 noundef %70) #6, !dbg !1056
    #dbg_assign(i1 poison, !488, !DIExpression(), !1001, ptr %2, !DIExpression(), !1057)
    #dbg_value(ptr @.str.30, !493, !DIExpression(), !1057)
    #dbg_value(i32 0, !494, !DIExpression(), !1057)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !1059
    #dbg_value(i32 poison, !494, !DIExpression(), !1057)
    #dbg_value(i32 0, !495, !DIExpression(), !1057)
    #dbg_value(i64 0, !495, !DIExpression(), !1057)
  %71 = load ptr, ptr @sCrashOut.0, align 16, !dbg !1060
  %72 = ptrtoint ptr %71 to i64, !dbg !1061
  %73 = add i64 %72, -1, !dbg !1061
  %74 = icmp ult i64 %73, -2, !dbg !1061
  br i1 %74, label %75, label %77, !dbg !1061

75:                                               ; preds = %66
  %76 = call i32 @WriteFile(ptr noundef nonnull %71, ptr noundef nonnull @.str.30, i32 noundef 1, ptr noundef nonnull %2, ptr noundef null) #4, !dbg !1062
  br label %77, !dbg !1063

77:                                               ; preds = %75, %66
    #dbg_value(i64 1, !495, !DIExpression(), !1057)
  %78 = load ptr, ptr @sCrashOut.1, align 8, !dbg !1060
  %79 = ptrtoint ptr %78 to i64, !dbg !1064
  %80 = add i64 %79, -1, !dbg !1064
  %81 = icmp ult i64 %80, -2, !dbg !1064
  br i1 %81, label %82, label %84, !dbg !1064

82:                                               ; preds = %77
  %83 = call i32 @WriteFile(ptr noundef nonnull %78, ptr noundef nonnull @.str.30, i32 noundef 1, ptr noundef nonnull %2, ptr noundef null) #4, !dbg !1062
  br label %84, !dbg !1063

84:                                               ; preds = %77, %82
    #dbg_value(i64 2, !495, !DIExpression(), !1057)
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !1065
  br label %85, !dbg !1066

85:                                               ; preds = %84, %13, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #5, !dbg !1067
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #5, !dbg !1067
  ret void, !dbg !1068
}

; Function Attrs: noimplicitfloat
declare !dbg !1069 dso_local ptr @Port_DataSummary() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1072 dllimport i32 @GetEnvironmentVariableA(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1077 dllimport i32 @ReadProcessMemory(ptr noundef, ptr noundef, ptr noundef, i64 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1085 dllimport ptr @GetCurrentProcess() local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !1089 dllimport i16 @RtlCaptureStackBackTrace(i32 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1095 dllimport i32 @CloseHandle(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1099 dllimport i32 @WriteFile(ptr noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1119 dllimport i32 @GetModuleHandleExA(i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1124 dllimport i32 @GetModuleFileNameA(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!167}
!llvm.module.flags = !{!359, !360, !361, !362, !363, !364, !365}
!llvm.ident = !{!366}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 136, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/plat_crash.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 8)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 136, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 16, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 2)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(name: "once", scope: !14, file: !2, line: 60, type: !17, isLocal: true, isDefinition: true)
!14 = distinct !DISubprogram(name: "on_crash", scope: !2, file: !2, line: 59, type: !15, scopeLine: 59, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !167, retainedNodes: !324, keyInstructions: true)
!15 = !DISubroutineType(types: !16)
!16 = !{!17, !20}
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "LONG", file: !18, line: 287, baseType: !19)
!18 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/winnt.h", directory: "")
!19 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "EXCEPTION_POINTERS", file: !18, line: 2810, baseType: !22)
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_EXCEPTION_POINTERS", file: !18, line: 2807, size: 128, elements: !23)
!23 = !{!24, !48}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionRecord", scope: !22, file: !18, line: 2808, baseType: !25, size: 64)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "PEXCEPTION_RECORD", file: !18, line: 2786, baseType: !26)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "EXCEPTION_RECORD", file: !18, line: 2784, baseType: !28)
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_EXCEPTION_RECORD", file: !18, line: 2777, size: 1216, elements: !29)
!29 = !{!30, !34, !35, !37, !40, !41}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionCode", scope: !28, file: !18, line: 2778, baseType: !31, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "DWORD", file: !32, line: 141, baseType: !33)
!32 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/minwindef.h", directory: "")
!33 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionFlags", scope: !28, file: !18, line: 2779, baseType: !31, size: 32, offset: 32)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionRecord", scope: !28, file: !18, line: 2780, baseType: !36, size: 64, offset: 64)
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionAddress", scope: !28, file: !18, line: 2781, baseType: !38, size: 64, offset: 128)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "PVOID", file: !18, line: 257, baseType: !39)
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "NumberParameters", scope: !28, file: !18, line: 2782, baseType: !31, size: 32, offset: 192)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionInformation", scope: !28, file: !18, line: 2783, baseType: !42, size: 960, offset: 256)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 960, elements: !46)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "ULONG_PTR", file: !44, line: 49, baseType: !45)
!44 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/basetsd.h", directory: "")
!45 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!46 = !{!47}
!47 = !DISubrange(count: 15)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "ContextRecord", scope: !22, file: !18, line: 2809, baseType: !49, size: 64, offset: 64)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "PCONTEXT", file: !18, line: 1770, baseType: !50)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!51 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_CONTEXT", file: !18, line: 1700, size: 9856, align: 128, elements: !52)
!52 = !{!53, !55, !56, !57, !58, !59, !60, !61, !62, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !157, !161, !162, !163, !164, !165, !166}
!53 = !DIDerivedType(tag: DW_TAG_member, name: "P1Home", scope: !51, file: !18, line: 1701, baseType: !54, size: 64)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "DWORD64", file: !44, line: 194, baseType: !45)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "P2Home", scope: !51, file: !18, line: 1702, baseType: !54, size: 64, offset: 64)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "P3Home", scope: !51, file: !18, line: 1703, baseType: !54, size: 64, offset: 128)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "P4Home", scope: !51, file: !18, line: 1704, baseType: !54, size: 64, offset: 192)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "P5Home", scope: !51, file: !18, line: 1705, baseType: !54, size: 64, offset: 256)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "P6Home", scope: !51, file: !18, line: 1706, baseType: !54, size: 64, offset: 320)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "ContextFlags", scope: !51, file: !18, line: 1707, baseType: !31, size: 32, offset: 384)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "MxCsr", scope: !51, file: !18, line: 1708, baseType: !31, size: 32, offset: 416)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "SegCs", scope: !51, file: !18, line: 1709, baseType: !63, size: 16, offset: 448)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "WORD", file: !32, line: 140, baseType: !64)
!64 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "SegDs", scope: !51, file: !18, line: 1710, baseType: !63, size: 16, offset: 464)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "SegEs", scope: !51, file: !18, line: 1711, baseType: !63, size: 16, offset: 480)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "SegFs", scope: !51, file: !18, line: 1712, baseType: !63, size: 16, offset: 496)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "SegGs", scope: !51, file: !18, line: 1713, baseType: !63, size: 16, offset: 512)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "SegSs", scope: !51, file: !18, line: 1714, baseType: !63, size: 16, offset: 528)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "EFlags", scope: !51, file: !18, line: 1715, baseType: !31, size: 32, offset: 544)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "Dr0", scope: !51, file: !18, line: 1716, baseType: !54, size: 64, offset: 576)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "Dr1", scope: !51, file: !18, line: 1717, baseType: !54, size: 64, offset: 640)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "Dr2", scope: !51, file: !18, line: 1718, baseType: !54, size: 64, offset: 704)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "Dr3", scope: !51, file: !18, line: 1719, baseType: !54, size: 64, offset: 768)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "Dr6", scope: !51, file: !18, line: 1720, baseType: !54, size: 64, offset: 832)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "Dr7", scope: !51, file: !18, line: 1721, baseType: !54, size: 64, offset: 896)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "Rax", scope: !51, file: !18, line: 1722, baseType: !54, size: 64, offset: 960)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "Rcx", scope: !51, file: !18, line: 1723, baseType: !54, size: 64, offset: 1024)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "Rdx", scope: !51, file: !18, line: 1724, baseType: !54, size: 64, offset: 1088)
!80 = !DIDerivedType(tag: DW_TAG_member, name: "Rbx", scope: !51, file: !18, line: 1725, baseType: !54, size: 64, offset: 1152)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "Rsp", scope: !51, file: !18, line: 1726, baseType: !54, size: 64, offset: 1216)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "Rbp", scope: !51, file: !18, line: 1727, baseType: !54, size: 64, offset: 1280)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "Rsi", scope: !51, file: !18, line: 1728, baseType: !54, size: 64, offset: 1344)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "Rdi", scope: !51, file: !18, line: 1729, baseType: !54, size: 64, offset: 1408)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "R8", scope: !51, file: !18, line: 1730, baseType: !54, size: 64, offset: 1472)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "R9", scope: !51, file: !18, line: 1731, baseType: !54, size: 64, offset: 1536)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "R10", scope: !51, file: !18, line: 1732, baseType: !54, size: 64, offset: 1600)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "R11", scope: !51, file: !18, line: 1733, baseType: !54, size: 64, offset: 1664)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "R12", scope: !51, file: !18, line: 1734, baseType: !54, size: 64, offset: 1728)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "R13", scope: !51, file: !18, line: 1735, baseType: !54, size: 64, offset: 1792)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "R14", scope: !51, file: !18, line: 1736, baseType: !54, size: 64, offset: 1856)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "R15", scope: !51, file: !18, line: 1737, baseType: !54, size: 64, offset: 1920)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "Rip", scope: !51, file: !18, line: 1738, baseType: !54, size: 64, offset: 1984)
!94 = !DIDerivedType(tag: DW_TAG_member, scope: !51, file: !18, line: 1739, baseType: !95, size: 4096, offset: 2048)
!95 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !51, file: !18, line: 1739, size: 4096, elements: !96)
!96 = !{!97, !134, !135}
!97 = !DIDerivedType(tag: DW_TAG_member, name: "FltSave", scope: !95, file: !18, line: 1740, baseType: !98, size: 4096)
!98 = !DIDerivedType(tag: DW_TAG_typedef, name: "XMM_SAVE_AREA32", file: !18, line: 1696, baseType: !99)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_XMM_SAVE_AREA32", file: !18, line: 1679, size: 4096, elements: !100)
!100 = !{!101, !102, !103, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !126, !130}
!101 = !DIDerivedType(tag: DW_TAG_member, name: "ControlWord", scope: !99, file: !18, line: 1680, baseType: !63, size: 16)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "StatusWord", scope: !99, file: !18, line: 1681, baseType: !63, size: 16, offset: 16)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "TagWord", scope: !99, file: !18, line: 1682, baseType: !104, size: 8, offset: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "BYTE", file: !32, line: 139, baseType: !105)
!105 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved1", scope: !99, file: !18, line: 1683, baseType: !104, size: 8, offset: 40)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "ErrorOpcode", scope: !99, file: !18, line: 1684, baseType: !63, size: 16, offset: 48)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "ErrorOffset", scope: !99, file: !18, line: 1685, baseType: !31, size: 32, offset: 64)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "ErrorSelector", scope: !99, file: !18, line: 1686, baseType: !63, size: 16, offset: 96)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved2", scope: !99, file: !18, line: 1687, baseType: !63, size: 16, offset: 112)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "DataOffset", scope: !99, file: !18, line: 1688, baseType: !31, size: 32, offset: 128)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "DataSelector", scope: !99, file: !18, line: 1689, baseType: !63, size: 16, offset: 160)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved3", scope: !99, file: !18, line: 1690, baseType: !63, size: 16, offset: 176)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "MxCsr", scope: !99, file: !18, line: 1691, baseType: !31, size: 32, offset: 192)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "MxCsr_Mask", scope: !99, file: !18, line: 1692, baseType: !31, size: 32, offset: 224)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "FloatRegisters", scope: !99, file: !18, line: 1693, baseType: !117, size: 1024, align: 128, offset: 256)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 1024, align: 128, elements: !5)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "M128A", file: !18, line: 1390, baseType: !119)
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_M128A", file: !18, line: 1387, size: 128, align: 128, elements: !120)
!120 = !{!121, !123}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "Low", scope: !119, file: !18, line: 1388, baseType: !122, size: 64)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "ULONGLONG", file: !18, line: 491, baseType: !45)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "High", scope: !119, file: !18, line: 1389, baseType: !124, size: 64, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_typedef, name: "LONGLONG", file: !18, line: 490, baseType: !125)
!125 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "XmmRegisters", scope: !99, file: !18, line: 1694, baseType: !127, size: 2048, align: 128, offset: 1280)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 2048, align: 128, elements: !128)
!128 = !{!129}
!129 = !DISubrange(count: 16)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved4", scope: !99, file: !18, line: 1695, baseType: !131, size: 768, offset: 3328)
!131 = !DICompositeType(tag: DW_TAG_array_type, baseType: !104, size: 768, elements: !132)
!132 = !{!133}
!133 = !DISubrange(count: 96)
!134 = !DIDerivedType(tag: DW_TAG_member, name: "FloatSave", scope: !95, file: !18, line: 1741, baseType: !98, size: 4096)
!135 = !DIDerivedType(tag: DW_TAG_member, scope: !95, file: !18, line: 1742, baseType: !136, size: 3328)
!136 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !95, file: !18, line: 1742, size: 3328, elements: !137)
!137 = !{!138, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156}
!138 = !DIDerivedType(tag: DW_TAG_member, name: "Header", scope: !136, file: !18, line: 1743, baseType: !139, size: 256, align: 128)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 256, align: 128, elements: !10)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "Legacy", scope: !136, file: !18, line: 1744, baseType: !117, size: 1024, align: 128, offset: 256)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm0", scope: !136, file: !18, line: 1745, baseType: !118, size: 128, align: 128, offset: 1280)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm1", scope: !136, file: !18, line: 1746, baseType: !118, size: 128, align: 128, offset: 1408)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm2", scope: !136, file: !18, line: 1747, baseType: !118, size: 128, align: 128, offset: 1536)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm3", scope: !136, file: !18, line: 1748, baseType: !118, size: 128, align: 128, offset: 1664)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm4", scope: !136, file: !18, line: 1749, baseType: !118, size: 128, align: 128, offset: 1792)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm5", scope: !136, file: !18, line: 1750, baseType: !118, size: 128, align: 128, offset: 1920)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm6", scope: !136, file: !18, line: 1751, baseType: !118, size: 128, align: 128, offset: 2048)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm7", scope: !136, file: !18, line: 1752, baseType: !118, size: 128, align: 128, offset: 2176)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm8", scope: !136, file: !18, line: 1753, baseType: !118, size: 128, align: 128, offset: 2304)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm9", scope: !136, file: !18, line: 1754, baseType: !118, size: 128, align: 128, offset: 2432)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm10", scope: !136, file: !18, line: 1755, baseType: !118, size: 128, align: 128, offset: 2560)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm11", scope: !136, file: !18, line: 1756, baseType: !118, size: 128, align: 128, offset: 2688)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm12", scope: !136, file: !18, line: 1757, baseType: !118, size: 128, align: 128, offset: 2816)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm13", scope: !136, file: !18, line: 1758, baseType: !118, size: 128, align: 128, offset: 2944)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm14", scope: !136, file: !18, line: 1759, baseType: !118, size: 128, align: 128, offset: 3072)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm15", scope: !136, file: !18, line: 1760, baseType: !118, size: 128, align: 128, offset: 3200)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "VectorRegister", scope: !51, file: !18, line: 1763, baseType: !158, size: 3328, align: 128, offset: 6144)
!158 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 3328, align: 128, elements: !159)
!159 = !{!160}
!160 = !DISubrange(count: 26)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "VectorControl", scope: !51, file: !18, line: 1764, baseType: !54, size: 64, offset: 9472)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "DebugControl", scope: !51, file: !18, line: 1765, baseType: !54, size: 64, offset: 9536)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "LastBranchToRip", scope: !51, file: !18, line: 1766, baseType: !54, size: 64, offset: 9600)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "LastBranchFromRip", scope: !51, file: !18, line: 1767, baseType: !54, size: 64, offset: 9664)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "LastExceptionToRip", scope: !51, file: !18, line: 1768, baseType: !54, size: 64, offset: 9728)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "LastExceptionFromRip", scope: !51, file: !18, line: 1769, baseType: !54, size: 64, offset: 9792)
!167 = distinct !DICompileUnit(language: DW_LANG_C99, file: !168, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !169, globals: !216, splitDebugInlining: false, nameTableKind: None)
!168 = !DIFile(filename: "/src/port/src/plat_crash.c", directory: "/src")
!169 = !{!31, !39, !170, !45, !205, !207, !208, !209, !17, !211, !215}
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 64)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "NT_TIB", file: !18, line: 4132, baseType: !172)
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_NT_TIB", file: !18, line: 4121, size: 448, elements: !173)
!173 = !{!174, !194, !195, !196, !197, !202, !203}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionList", scope: !172, file: !18, line: 4122, baseType: !175, size: 64)
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 64)
!176 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_EXCEPTION_REGISTRATION_RECORD", file: !18, line: 4102, size: 128, elements: !177)
!177 = !{!178, !183}
!178 = !DIDerivedType(tag: DW_TAG_member, scope: !176, file: !18, line: 4103, baseType: !179, size: 64)
!179 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !176, file: !18, line: 4103, size: 64, elements: !180)
!180 = !{!181, !182}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "Next", scope: !179, file: !18, line: 4104, baseType: !175, size: 64)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !179, file: !18, line: 4105, baseType: !175, size: 64)
!183 = !DIDerivedType(tag: DW_TAG_member, scope: !176, file: !18, line: 4107, baseType: !184, size: 64, offset: 64)
!184 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !176, file: !18, line: 4107, size: 64, elements: !185)
!185 = !{!186, !193}
!186 = !DIDerivedType(tag: DW_TAG_member, name: "Handler", scope: !184, file: !18, line: 4108, baseType: !187, size: 64)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "PEXCEPTION_ROUTINE", file: !18, line: 709, baseType: !188)
!188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !189, size: 64)
!189 = !DIDerivedType(tag: DW_TAG_typedef, name: "EXCEPTION_ROUTINE", file: !18, line: 706, baseType: !190)
!190 = !DISubroutineType(types: !191)
!191 = !{!192, !36, !38, !50, !38}
!192 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !184, file: !18, line: 4109, baseType: !187, size: 64)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "StackBase", scope: !172, file: !18, line: 4123, baseType: !38, size: 64, offset: 64)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "StackLimit", scope: !172, file: !18, line: 4124, baseType: !38, size: 64, offset: 128)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "SubSystemTib", scope: !172, file: !18, line: 4125, baseType: !38, size: 64, offset: 192)
!197 = !DIDerivedType(tag: DW_TAG_member, scope: !172, file: !18, line: 4126, baseType: !198, size: 64, offset: 256)
!198 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !172, file: !18, line: 4126, size: 64, elements: !199)
!199 = !{!200, !201}
!200 = !DIDerivedType(tag: DW_TAG_member, name: "FiberData", scope: !198, file: !18, line: 4127, baseType: !38, size: 64)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "Version", scope: !198, file: !18, line: 4128, baseType: !31, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "ArbitraryUserPointer", scope: !172, file: !18, line: 4130, baseType: !38, size: 64, offset: 320)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "Self", scope: !172, file: !18, line: 4131, baseType: !204, size: 64, offset: 384)
!204 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 64)
!205 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !206, line: 80, baseType: !45)
!206 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!207 = !DIDerivedType(tag: DW_TAG_typedef, name: "HANDLE", file: !18, line: 405, baseType: !39)
!208 = !DIDerivedType(tag: DW_TAG_typedef, name: "LONG_PTR", file: !44, line: 48, baseType: !125)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 64)
!210 = !DICompositeType(tag: DW_TAG_structure_type, name: "_TEB", file: !18, line: 8906, flags: DIFlagFwdDecl)
!211 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPCSTR", file: !18, line: 339, baseType: !212)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !213, size: 64)
!213 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !214)
!214 = !DIDerivedType(tag: DW_TAG_typedef, name: "CHAR", file: !18, line: 285, baseType: !4)
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!216 = !{!0, !7, !12, !217, !222, !227, !232, !237, !242, !244, !249, !254, !259, !261, !263, !265, !267, !269, !271, !273, !275, !280, !282, !287, !290, !295, !297, !302, !307, !310, !315, !317, !322}
!217 = !DIGlobalVariableExpression(var: !218, expr: !DIExpression())
!218 = distinct !DIGlobalVariable(scope: null, file: !2, line: 74, type: !219, isLocal: true, isDefinition: true)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !220)
!220 = !{!221}
!221 = !DISubrange(count: 14)
!222 = !DIGlobalVariableExpression(var: !223, expr: !DIExpression())
!223 = distinct !DIGlobalVariable(scope: null, file: !2, line: 75, type: !224, isLocal: true, isDefinition: true)
!224 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 200, elements: !225)
!225 = !{!226}
!226 = !DISubrange(count: 25)
!227 = !DIGlobalVariableExpression(var: !228, expr: !DIExpression())
!228 = distinct !DIGlobalVariable(scope: null, file: !2, line: 77, type: !229, isLocal: true, isDefinition: true)
!229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !230)
!230 = !{!231}
!231 = !DISubrange(count: 5)
!232 = !DIGlobalVariableExpression(var: !233, expr: !DIExpression())
!233 = distinct !DIGlobalVariable(scope: null, file: !2, line: 81, type: !234, isLocal: true, isDefinition: true)
!234 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 152, elements: !235)
!235 = !{!236}
!236 = !DISubrange(count: 19)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(scope: null, file: !2, line: 81, type: !239, isLocal: true, isDefinition: true)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 21)
!242 = !DIGlobalVariableExpression(var: !243, expr: !DIExpression())
!243 = distinct !DIGlobalVariable(scope: null, file: !2, line: 81, type: !234, isLocal: true, isDefinition: true)
!244 = !DIGlobalVariableExpression(var: !245, expr: !DIExpression())
!245 = distinct !DIGlobalVariable(scope: null, file: !2, line: 84, type: !246, isLocal: true, isDefinition: true)
!246 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !247)
!247 = !{!248}
!248 = !DISubrange(count: 22)
!249 = !DIGlobalVariableExpression(var: !250, expr: !DIExpression())
!250 = distinct !DIGlobalVariable(scope: null, file: !2, line: 87, type: !251, isLocal: true, isDefinition: true)
!251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !252)
!252 = !{!253}
!253 = !DISubrange(count: 7)
!254 = !DIGlobalVariableExpression(var: !255, expr: !DIExpression())
!255 = distinct !DIGlobalVariable(scope: null, file: !2, line: 88, type: !256, isLocal: true, isDefinition: true)
!256 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !257)
!257 = !{!258}
!258 = !DISubrange(count: 6)
!259 = !DIGlobalVariableExpression(var: !260, expr: !DIExpression())
!260 = distinct !DIGlobalVariable(scope: null, file: !2, line: 89, type: !251, isLocal: true, isDefinition: true)
!261 = !DIGlobalVariableExpression(var: !262, expr: !DIExpression())
!262 = distinct !DIGlobalVariable(scope: null, file: !2, line: 90, type: !256, isLocal: true, isDefinition: true)
!263 = !DIGlobalVariableExpression(var: !264, expr: !DIExpression())
!264 = distinct !DIGlobalVariable(scope: null, file: !2, line: 91, type: !256, isLocal: true, isDefinition: true)
!265 = !DIGlobalVariableExpression(var: !266, expr: !DIExpression())
!266 = distinct !DIGlobalVariable(scope: null, file: !2, line: 92, type: !256, isLocal: true, isDefinition: true)
!267 = !DIGlobalVariableExpression(var: !268, expr: !DIExpression())
!268 = distinct !DIGlobalVariable(scope: null, file: !2, line: 93, type: !251, isLocal: true, isDefinition: true)
!269 = !DIGlobalVariableExpression(var: !270, expr: !DIExpression())
!270 = distinct !DIGlobalVariable(scope: null, file: !2, line: 94, type: !256, isLocal: true, isDefinition: true)
!271 = !DIGlobalVariableExpression(var: !272, expr: !DIExpression())
!272 = distinct !DIGlobalVariable(scope: null, file: !2, line: 95, type: !229, isLocal: true, isDefinition: true)
!273 = !DIGlobalVariableExpression(var: !274, expr: !DIExpression())
!274 = distinct !DIGlobalVariable(scope: null, file: !2, line: 96, type: !229, isLocal: true, isDefinition: true)
!275 = !DIGlobalVariableExpression(var: !276, expr: !DIExpression())
!276 = distinct !DIGlobalVariable(scope: null, file: !2, line: 98, type: !277, isLocal: true, isDefinition: true)
!277 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 320, elements: !278)
!278 = !{!279}
!279 = !DISubrange(count: 40)
!280 = !DIGlobalVariableExpression(var: !281, expr: !DIExpression())
!281 = distinct !DIGlobalVariable(scope: null, file: !2, line: 100, type: !229, isLocal: true, isDefinition: true)
!282 = !DIGlobalVariableExpression(var: !283, expr: !DIExpression())
!283 = distinct !DIGlobalVariable(scope: null, file: !2, line: 103, type: !284, isLocal: true, isDefinition: true)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !285)
!285 = !{!286}
!286 = !DISubrange(count: 3)
!287 = !DIGlobalVariableExpression(var: !288, expr: !DIExpression())
!288 = distinct !DIGlobalVariable(scope: null, file: !2, line: 107, type: !289, isLocal: true, isDefinition: true)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !128)
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(scope: null, file: !2, line: 111, type: !292, isLocal: true, isDefinition: true)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 520, elements: !293)
!293 = !{!294}
!294 = !DISubrange(count: 65)
!295 = !DIGlobalVariableExpression(var: !296, expr: !DIExpression())
!296 = distinct !DIGlobalVariable(scope: null, file: !2, line: 112, type: !9, isLocal: true, isDefinition: true)
!297 = !DIGlobalVariableExpression(var: !298, expr: !DIExpression())
!298 = distinct !DIGlobalVariable(scope: null, file: !2, line: 117, type: !299, isLocal: true, isDefinition: true)
!299 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 848, elements: !300)
!300 = !{!301}
!301 = !DISubrange(count: 106)
!302 = !DIGlobalVariableExpression(var: !303, expr: !DIExpression())
!303 = distinct !DIGlobalVariable(scope: null, file: !2, line: 124, type: !304, isLocal: true, isDefinition: true)
!304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 344, elements: !305)
!305 = !{!306}
!306 = !DISubrange(count: 43)
!307 = !DIGlobalVariableExpression(var: !308, expr: !DIExpression())
!308 = distinct !DIGlobalVariable(name: "sCrashOut", scope: !167, file: !2, line: 20, type: !309, isLocal: true, isDefinition: true)
!309 = !DICompositeType(tag: DW_TAG_array_type, baseType: !207, size: 128, elements: !10)
!310 = !DIGlobalVariableExpression(var: !311, expr: !DIExpression())
!311 = distinct !DIGlobalVariable(scope: null, file: !2, line: 39, type: !312, isLocal: true, isDefinition: true)
!312 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !313)
!313 = !{!314}
!314 = !DISubrange(count: 17)
!315 = !DIGlobalVariableExpression(var: !316, expr: !DIExpression())
!316 = distinct !DIGlobalVariable(scope: null, file: !2, line: 51, type: !284, isLocal: true, isDefinition: true)
!317 = !DIGlobalVariableExpression(var: !318, expr: !DIExpression())
!318 = distinct !DIGlobalVariable(scope: null, file: !2, line: 53, type: !319, isLocal: true, isDefinition: true)
!319 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !320)
!320 = !{!321}
!321 = !DISubrange(count: 4)
!322 = !DIGlobalVariableExpression(var: !323, expr: !DIExpression())
!323 = distinct !DIGlobalVariable(scope: null, file: !2, line: 55, type: !9, isLocal: true, isDefinition: true)
!324 = !{!325, !326, !327, !328, !332, !335, !336, !338, !346, !348, !349, !350, !353}
!325 = !DILocalVariable(name: "e", arg: 1, scope: !14, file: !2, line: 59, type: !20)
!326 = !DILocalVariable(name: "code", scope: !14, file: !2, line: 61, type: !31)
!327 = !DILocalVariable(name: "tib", scope: !14, file: !2, line: 62, type: !170)
!328 = !DILocalVariable(name: "frames", scope: !14, file: !2, line: 63, type: !329)
!329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !39, size: 2048, elements: !330)
!330 = !{!331}
!331 = !DISubrange(count: 32)
!332 = !DILocalVariable(name: "n", scope: !14, file: !2, line: 64, type: !333)
!333 = !DIDerivedType(tag: DW_TAG_typedef, name: "USHORT", file: !334, line: 92, baseType: !64)
!334 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/wtypesbase.h", directory: "")
!335 = !DILocalVariable(name: "i", scope: !14, file: !2, line: 64, type: !333)
!336 = !DILocalVariable(name: "enabled", scope: !337, file: !2, line: 107, type: !3)
!337 = distinct !DILexicalBlock(scope: !14, file: !2, line: 107, column: 5)
!338 = !DILocalVariable(name: "words", scope: !339, file: !2, line: 108, type: !341)
!339 = distinct !DILexicalBlock(scope: !340, file: !2, line: 107, column: 94)
!340 = distinct !DILexicalBlock(scope: !337, file: !2, line: 107, column: 25)
!341 = !DICompositeType(tag: DW_TAG_array_type, baseType: !342, size: 8192, elements: !344)
!342 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !343, line: 42, baseType: !45)
!343 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!344 = !{!345}
!345 = !DISubrange(count: 128)
!346 = !DILocalVariable(name: "got", scope: !339, file: !2, line: 108, type: !347)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "SIZE_T", file: !44, line: 147, baseType: !43)
!348 = !DILocalVariable(name: "sp", scope: !339, file: !2, line: 108, type: !205)
!349 = !DILocalVariable(name: "base", scope: !339, file: !2, line: 108, type: !205)
!350 = !DILocalVariable(name: "n", scope: !351, file: !2, line: 109, type: !347)
!351 = distinct !DILexicalBlock(scope: !352, file: !2, line: 109, column: 52)
!352 = distinct !DILexicalBlock(scope: !339, file: !2, line: 109, column: 12)
!353 = !DILocalVariable(name: "q", scope: !354, file: !2, line: 112, type: !347)
!354 = distinct !DILexicalBlock(scope: !355, file: !2, line: 112, column: 17)
!355 = distinct !DILexicalBlock(scope: !356, file: !2, line: 110, column: 78)
!356 = distinct !DILexicalBlock(scope: !351, file: !2, line: 110, column: 16)
!357 = !DIGlobalVariableExpression(var: !308, expr: !DIExpression(DW_OP_LLVM_fragment, 0, 64))
!358 = !DIGlobalVariableExpression(var: !308, expr: !DIExpression(DW_OP_LLVM_fragment, 64, 64))
!359 = !{i32 7, !"Dwarf Version", i32 4}
!360 = !{i32 2, !"Debug Info Version", i32 3}
!361 = !{i32 1, !"wchar_size", i32 2}
!362 = !{i32 8, !"PIC Level", i32 2}
!363 = !{i32 7, !"uwtable", i32 2}
!364 = !{i32 1, !"MaxTLSAlign", i32 65536}
!365 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!366 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!367 = distinct !DISubprogram(name: "crash_init", scope: !2, file: !2, line: 132, type: !368, scopeLine: 132, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !167, keyInstructions: true)
!368 = !DISubroutineType(types: !369)
!369 = !{null}
!370 = !DILocation(line: 135, column: 9, scope: !371)
!371 = distinct !DILexicalBlock(scope: !367, file: !2, line: 135, column: 9)
!372 = !DILocation(line: 135, column: 36, scope: !371, atomGroup: 1, atomRank: 2)
!373 = !DILocation(line: 135, column: 51, scope: !371, atomGroup: 1, atomRank: 1)
!374 = !DILocation(line: 135, column: 54, scope: !371)
!375 = !DILocation(line: 135, column: 54, scope: !371, atomGroup: 2, atomRank: 2)
!376 = !DILocation(line: 135, column: 51, scope: !371, atomGroup: 2, atomRank: 1)
!377 = !DILocation(line: 136, column: 34, scope: !378)
!378 = distinct !DILexicalBlock(scope: !371, file: !2, line: 135, column: 82)
!379 = !DILocation(line: 136, column: 9, scope: !378)
!380 = !DILocation(line: 137, column: 34, scope: !378)
!381 = !DILocation(line: 137, column: 9, scope: !378)
!382 = !DILocation(line: 138, column: 5, scope: !378)
!383 = !DILocation(line: 140, column: 14, scope: !367)
!384 = !DILocation(line: 140, column: 5, scope: !367)
!385 = !DILocation(line: 141, column: 14, scope: !367)
!386 = !DILocation(line: 141, column: 5, scope: !367)
!387 = !DILocation(line: 142, column: 5, scope: !367)
!388 = !DILocation(line: 143, column: 1, scope: !367, atomGroup: 3, atomRank: 1)
!389 = !DISubprogram(name: "GetStdHandle", scope: !390, file: !390, line: 57, type: !391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/processenv.h", directory: "")
!391 = !DISubroutineType(types: !392)
!392 = !{!207, !31}
!393 = !DISubprogram(name: "AttachConsole", scope: !394, file: !394, line: 257, type: !395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!394 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/wincon.h", directory: "")
!395 = !DISubroutineType(types: !396)
!396 = !{!397, !31}
!397 = !DIDerivedType(tag: DW_TAG_typedef, name: "WINBOOL", file: !32, line: 127, baseType: !192)
!398 = !DISubprogram(name: "freopen", scope: !399, file: !399, line: 660, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!400 = !DISubroutineType(types: !401)
!401 = !{!402, !414, !414, !417}
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !403, size: 64)
!403 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !399, line: 34, baseType: !404)
!404 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !399, line: 24, size: 384, align: 64, elements: !405)
!405 = !{!406, !407, !408, !409, !410, !411, !412, !413}
!406 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !404, file: !399, line: 25, baseType: !215, size: 64)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !404, file: !399, line: 26, baseType: !192, size: 32, offset: 64)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !404, file: !399, line: 27, baseType: !215, size: 64, offset: 128)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !404, file: !399, line: 28, baseType: !192, size: 32, offset: 192)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !404, file: !399, line: 29, baseType: !192, size: 32, offset: 224)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !404, file: !399, line: 30, baseType: !192, size: 32, offset: 256)
!412 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !404, file: !399, line: 31, baseType: !192, size: 32, offset: 288)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !404, file: !399, line: 32, baseType: !215, size: 64, offset: 320)
!414 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !415)
!415 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !416, size: 64)
!416 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!417 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !402)
!418 = !DISubprogram(name: "__acrt_iob_func", scope: !399, file: !399, line: 80, type: !419, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!419 = !DISubroutineType(types: !420)
!420 = !{!402, !421}
!421 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!422 = !DISubprogram(name: "setvbuf", scope: !399, file: !399, line: 742, type: !423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!423 = !DISubroutineType(types: !424)
!424 = !{!192, !417, !425, !192, !426}
!425 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !215)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !206, line: 40, baseType: !45)
!427 = !DISubprogram(name: "AddVectoredExceptionHandler", scope: !428, file: !428, line: 25, type: !429, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!428 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/errhandlingapi.h", directory: "")
!429 = !DISubroutineType(types: !430)
!430 = !{!38, !431, !432}
!431 = !DIDerivedType(tag: DW_TAG_typedef, name: "ULONG", file: !32, line: 24, baseType: !33)
!432 = !DIDerivedType(tag: DW_TAG_typedef, name: "PVECTORED_EXCEPTION_HANDLER", file: !18, line: 8112, baseType: !433)
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !434, size: 64)
!434 = !DISubroutineType(types: !435)
!435 = !{!17, !436}
!436 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!437 = distinct !DIAssignID()
!438 = distinct !DIAssignID()
!439 = distinct !DIAssignID()
!440 = distinct !DIAssignID()
!441 = distinct !DIAssignID()
!442 = distinct !DIAssignID()
!443 = distinct !DIAssignID()
!444 = distinct !DIAssignID()
!445 = distinct !DIAssignID()
!446 = distinct !DIAssignID()
!447 = distinct !DIAssignID()
!448 = distinct !DIAssignID()
!449 = distinct !DIAssignID()
!450 = distinct !DIAssignID()
!451 = distinct !DIAssignID()
!452 = distinct !DIAssignID()
!453 = distinct !DIAssignID()
!454 = distinct !DIAssignID()
!455 = distinct !DIAssignID()
!456 = distinct !DIAssignID()
!457 = distinct !DIAssignID()
!458 = distinct !DIAssignID()
!459 = distinct !DIAssignID()
!460 = distinct !DIAssignID()
!461 = distinct !DIAssignID()
!462 = distinct !DIAssignID()
!463 = !DILocation(line: 0, scope: !14)
!464 = distinct !DIAssignID()
!465 = !DILocation(line: 0, scope: !337)
!466 = distinct !DIAssignID()
!467 = !DILocation(line: 0, scope: !339)
!468 = distinct !DIAssignID()
!469 = !DILocation(line: 61, column: 21, scope: !14)
!470 = !DILocation(line: 61, column: 38, scope: !14, atomGroup: 1, atomRank: 2)
!471 = !DILocation(line: 8909, column: 129, scope: !472, inlinedAt: !475, atomGroup: 1, atomRank: 3)
!472 = distinct !DISubprogram(name: "NtCurrentTeb", scope: !18, file: !18, line: 8909, type: !473, scopeLine: 8909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !167, keyInstructions: true)
!473 = !DISubroutineType(types: !474)
!474 = !{!209}
!475 = distinct !DILocation(line: 62, column: 29, scope: !14)
!476 = !DILocation(line: 8909, column: 114, scope: !472, inlinedAt: !475, atomGroup: 1, atomRank: 2)
!477 = !DILocation(line: 63, column: 5, scope: !14)
!478 = !DILocation(line: 66, column: 37, scope: !479, atomGroup: 3, atomRank: 1)
!479 = distinct !DILexicalBlock(scope: !14, file: !2, line: 66, column: 9)
!480 = !DILocation(line: 70, column: 9, scope: !481)
!481 = distinct !DILexicalBlock(scope: !14, file: !2, line: 70, column: 9)
!482 = !DILocation(line: 70, column: 40, scope: !481, atomGroup: 10, atomRank: 2)
!483 = !DILocation(line: 70, column: 40, scope: !481, atomGroup: 10, atomRank: 1)
!484 = !DILocation(line: 73, column: 20, scope: !14, atomGroup: 12, atomRank: 2)
!485 = !DILocation(line: 73, column: 18, scope: !14, atomGroup: 12, atomRank: 1)
!486 = !DILocation(line: 74, column: 20, scope: !14, atomGroup: 13, atomRank: 2)
!487 = !DILocation(line: 74, column: 18, scope: !14, atomGroup: 13, atomRank: 1)
!488 = !DILocalVariable(name: "done", scope: !489, file: !2, line: 23, type: !31)
!489 = distinct !DISubprogram(name: "crash_put", scope: !2, file: !2, line: 22, type: !490, scopeLine: 22, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !167, retainedNodes: !492, keyInstructions: true)
!490 = !DISubroutineType(types: !491)
!491 = !{null, !415}
!492 = !{!493, !494, !488, !495}
!493 = !DILocalVariable(name: "s", arg: 1, scope: !489, file: !2, line: 22, type: !415)
!494 = !DILocalVariable(name: "n", scope: !489, file: !2, line: 23, type: !31)
!495 = !DILocalVariable(name: "k", scope: !489, file: !2, line: 23, type: !31)
!496 = !DILocation(line: 0, scope: !489, inlinedAt: !497)
!497 = distinct !DILocation(line: 75, column: 5, scope: !14)
!498 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !497)
!499 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !497)
!500 = distinct !DILexicalBlock(scope: !501, file: !2, line: 28, column: 13)
!501 = distinct !DILexicalBlock(scope: !502, file: !2, line: 27, column: 29)
!502 = distinct !DILexicalBlock(scope: !503, file: !2, line: 27, column: 5)
!503 = distinct !DILexicalBlock(scope: !489, file: !2, line: 27, column: 5)
!504 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !497, atomGroup: 8, atomRank: 1)
!505 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !497)
!506 = distinct !DILexicalBlock(scope: !500, file: !2, line: 28, column: 85)
!507 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !497)
!508 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !497, atomGroup: 46, atomRank: 1)
!509 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !497)
!510 = !DILocation(line: 76, column: 15, scope: !14)
!511 = !DILocation(line: 76, column: 5, scope: !14)
!512 = !DILocation(line: 0, scope: !489, inlinedAt: !513)
!513 = distinct !DILocation(line: 77, column: 5, scope: !14)
!514 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !513)
!515 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !513)
!516 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !513, atomGroup: 8, atomRank: 1)
!517 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !513)
!518 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !513)
!519 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !513, atomGroup: 46, atomRank: 1)
!520 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !513)
!521 = !DILocation(line: 78, column: 49, scope: !14)
!522 = !DILocation(line: 78, column: 66, scope: !14)
!523 = !DILocation(line: 78, column: 35, scope: !14)
!524 = !DILocation(line: 78, column: 5, scope: !14)
!525 = !DILocation(line: 79, column: 20, scope: !14)
!526 = !DILocation(line: 79, column: 37, scope: !14)
!527 = !DILocation(line: 79, column: 5, scope: !14)
!528 = !DILocation(line: 80, column: 14, scope: !529, atomGroup: 14, atomRank: 2)
!529 = distinct !DILexicalBlock(scope: !14, file: !2, line: 80, column: 9)
!530 = !DILocation(line: 80, column: 37, scope: !529, atomGroup: 14, atomRank: 1)
!531 = !DILocation(line: 80, column: 43, scope: !529)
!532 = !DILocation(line: 80, column: 60, scope: !529)
!533 = !DILocation(line: 80, column: 77, scope: !529, atomGroup: 15, atomRank: 2)
!534 = !DILocation(line: 80, column: 37, scope: !529, atomGroup: 15, atomRank: 1)
!535 = !DILocation(line: 81, column: 39, scope: !536)
!536 = distinct !DILexicalBlock(scope: !529, file: !2, line: 80, column: 83)
!537 = !DILocation(line: 81, column: 19, scope: !536)
!538 = !DILocation(line: 81, column: 63, scope: !536, atomGroup: 16, atomRank: 2)
!539 = !DILocation(line: 81, column: 19, scope: !536, atomGroup: 16, atomRank: 1)
!540 = !DILocation(line: 0, scope: !489, inlinedAt: !541)
!541 = distinct !DILocation(line: 81, column: 9, scope: !536)
!542 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !541)
!543 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !541)
!544 = !DILocation(line: 24, column: 12, scope: !489, inlinedAt: !541)
!545 = !DILocation(line: 24, column: 17, scope: !489, inlinedAt: !541, atomGroup: 2, atomRank: 1)
!546 = !DILocation(line: 25, column: 10, scope: !547, inlinedAt: !541, atomGroup: 4, atomRank: 2)
!547 = distinct !DILexicalBlock(scope: !489, file: !2, line: 24, column: 26)
!548 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !541, atomGroup: 3, atomRank: 1)
!549 = distinct !{!549, !543, !550}
!550 = !DILocation(line: 26, column: 5, scope: !489, inlinedAt: !541)
!551 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !541)
!552 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !541, atomGroup: 8, atomRank: 1)
!553 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !541)
!554 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !541)
!555 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !541, atomGroup: 46, atomRank: 1)
!556 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !541)
!557 = !DILocation(line: 82, column: 22, scope: !536)
!558 = !DILocation(line: 82, column: 19, scope: !536)
!559 = !DILocation(line: 82, column: 9, scope: !536)
!560 = !DILocation(line: 83, column: 5, scope: !536)
!561 = !DILocation(line: 0, scope: !489, inlinedAt: !562)
!562 = distinct !DILocation(line: 84, column: 5, scope: !14)
!563 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !562)
!564 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !562)
!565 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !562, atomGroup: 8, atomRank: 1)
!566 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !562)
!567 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !562)
!568 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !562, atomGroup: 46, atomRank: 1)
!569 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !562)
!570 = !DILocation(line: 85, column: 15, scope: !14)
!571 = !DILocation(line: 0, scope: !489, inlinedAt: !572)
!572 = distinct !DILocation(line: 85, column: 5, scope: !14)
!573 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !572)
!574 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !572)
!575 = !DILocation(line: 24, column: 12, scope: !489, inlinedAt: !572)
!576 = !DILocation(line: 24, column: 17, scope: !489, inlinedAt: !572, atomGroup: 2, atomRank: 1)
!577 = !DILocation(line: 25, column: 10, scope: !547, inlinedAt: !572, atomGroup: 4, atomRank: 2)
!578 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !572, atomGroup: 3, atomRank: 1)
!579 = distinct !{!579, !574, !580}
!580 = !DILocation(line: 26, column: 5, scope: !489, inlinedAt: !572)
!581 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !572)
!582 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !572, atomGroup: 8, atomRank: 1)
!583 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !572)
!584 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !572)
!585 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !572, atomGroup: 46, atomRank: 1)
!586 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !572)
!587 = !DILocation(line: 0, scope: !489, inlinedAt: !588)
!588 = distinct !DILocation(line: 87, column: 5, scope: !14)
!589 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !588)
!590 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !588)
!591 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !588, atomGroup: 8, atomRank: 1)
!592 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !588)
!593 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !588)
!594 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !588, atomGroup: 46, atomRank: 1)
!595 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !588)
!596 = !DILocation(line: 87, column: 41, scope: !14)
!597 = !DILocation(line: 87, column: 56, scope: !14)
!598 = !DILocation(line: 87, column: 28, scope: !14)
!599 = !DILocation(line: 0, scope: !489, inlinedAt: !600)
!600 = distinct !DILocation(line: 88, column: 5, scope: !14)
!601 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !600)
!602 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !600)
!603 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !600, atomGroup: 8, atomRank: 1)
!604 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !600)
!605 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !600)
!606 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !600, atomGroup: 46, atomRank: 1)
!607 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !600)
!608 = !DILocation(line: 88, column: 38, scope: !14)
!609 = !DILocation(line: 88, column: 53, scope: !14)
!610 = !DILocation(line: 88, column: 25, scope: !14)
!611 = !DILocation(line: 0, scope: !489, inlinedAt: !612)
!612 = distinct !DILocation(line: 89, column: 5, scope: !14)
!613 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !612)
!614 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !612)
!615 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !612, atomGroup: 8, atomRank: 1)
!616 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !612)
!617 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !612)
!618 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !612, atomGroup: 46, atomRank: 1)
!619 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !612)
!620 = !DILocation(line: 89, column: 41, scope: !14)
!621 = !DILocation(line: 89, column: 56, scope: !14)
!622 = !DILocation(line: 89, column: 28, scope: !14)
!623 = !DILocation(line: 0, scope: !489, inlinedAt: !624)
!624 = distinct !DILocation(line: 90, column: 5, scope: !14)
!625 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !624)
!626 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !624)
!627 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !624, atomGroup: 8, atomRank: 1)
!628 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !624)
!629 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !624)
!630 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !624, atomGroup: 46, atomRank: 1)
!631 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !624)
!632 = !DILocation(line: 90, column: 38, scope: !14)
!633 = !DILocation(line: 90, column: 53, scope: !14)
!634 = !DILocation(line: 90, column: 25, scope: !14)
!635 = !DILocation(line: 0, scope: !489, inlinedAt: !636)
!636 = distinct !DILocation(line: 91, column: 5, scope: !14)
!637 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !636)
!638 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !636)
!639 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !636, atomGroup: 8, atomRank: 1)
!640 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !636)
!641 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !636)
!642 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !636, atomGroup: 46, atomRank: 1)
!643 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !636)
!644 = !DILocation(line: 91, column: 38, scope: !14)
!645 = !DILocation(line: 91, column: 53, scope: !14)
!646 = !DILocation(line: 91, column: 25, scope: !14)
!647 = !DILocation(line: 0, scope: !489, inlinedAt: !648)
!648 = distinct !DILocation(line: 92, column: 5, scope: !14)
!649 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !648)
!650 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !648)
!651 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !648, atomGroup: 8, atomRank: 1)
!652 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !648)
!653 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !648)
!654 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !648, atomGroup: 46, atomRank: 1)
!655 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !648)
!656 = !DILocation(line: 92, column: 38, scope: !14)
!657 = !DILocation(line: 92, column: 53, scope: !14)
!658 = !DILocation(line: 92, column: 25, scope: !14)
!659 = !DILocation(line: 0, scope: !489, inlinedAt: !660)
!660 = distinct !DILocation(line: 93, column: 5, scope: !14)
!661 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !660)
!662 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !660)
!663 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !660, atomGroup: 8, atomRank: 1)
!664 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !660)
!665 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !660)
!666 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !660, atomGroup: 46, atomRank: 1)
!667 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !660)
!668 = !DILocation(line: 93, column: 41, scope: !14)
!669 = !DILocation(line: 93, column: 56, scope: !14)
!670 = !DILocation(line: 93, column: 28, scope: !14)
!671 = !DILocation(line: 0, scope: !489, inlinedAt: !672)
!672 = distinct !DILocation(line: 94, column: 5, scope: !14)
!673 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !672)
!674 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !672)
!675 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !672, atomGroup: 8, atomRank: 1)
!676 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !672)
!677 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !672)
!678 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !672, atomGroup: 46, atomRank: 1)
!679 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !672)
!680 = !DILocation(line: 94, column: 38, scope: !14)
!681 = !DILocation(line: 94, column: 53, scope: !14)
!682 = !DILocation(line: 94, column: 25, scope: !14)
!683 = !DILocation(line: 0, scope: !489, inlinedAt: !684)
!684 = distinct !DILocation(line: 95, column: 5, scope: !14)
!685 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !684)
!686 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !684)
!687 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !684, atomGroup: 8, atomRank: 1)
!688 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !684)
!689 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !684)
!690 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !684, atomGroup: 46, atomRank: 1)
!691 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !684)
!692 = !DILocation(line: 95, column: 37, scope: !14)
!693 = !DILocation(line: 95, column: 52, scope: !14)
!694 = !DILocation(line: 95, column: 24, scope: !14)
!695 = !DILocation(line: 0, scope: !489, inlinedAt: !696)
!696 = distinct !DILocation(line: 96, column: 5, scope: !14)
!697 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !696)
!698 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !696)
!699 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !696, atomGroup: 8, atomRank: 1)
!700 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !696)
!701 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !696)
!702 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !696, atomGroup: 46, atomRank: 1)
!703 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !696)
!704 = !DILocation(line: 96, column: 37, scope: !14)
!705 = !DILocation(line: 96, column: 52, scope: !14)
!706 = !DILocation(line: 96, column: 24, scope: !14)
!707 = !DILocation(line: 0, scope: !489, inlinedAt: !708)
!708 = distinct !DILocation(line: 98, column: 5, scope: !14)
!709 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !708)
!710 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !708)
!711 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !708, atomGroup: 8, atomRank: 1)
!712 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !708)
!713 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !708)
!714 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !708, atomGroup: 46, atomRank: 1)
!715 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !708)
!716 = !DILocation(line: 99, column: 51, scope: !14)
!717 = !DILocation(line: 99, column: 35, scope: !14)
!718 = !DILocation(line: 99, column: 5, scope: !14)
!719 = !DILocation(line: 0, scope: !489, inlinedAt: !720)
!720 = distinct !DILocation(line: 100, column: 5, scope: !14)
!721 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !720)
!722 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !720)
!723 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !720, atomGroup: 8, atomRank: 1)
!724 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !720)
!725 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !720)
!726 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !720, atomGroup: 46, atomRank: 1)
!727 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !720)
!728 = !DILocation(line: 101, column: 51, scope: !14)
!729 = !DILocation(line: 101, column: 35, scope: !14)
!730 = !DILocation(line: 101, column: 5, scope: !14)
!731 = !DILocation(line: 102, column: 9, scope: !732)
!732 = distinct !DILexicalBlock(scope: !14, file: !2, line: 102, column: 9)
!733 = !DILocation(line: 102, column: 31, scope: !732, atomGroup: 17, atomRank: 2)
!734 = !DILocation(line: 102, column: 31, scope: !732, atomGroup: 17, atomRank: 1)
!735 = !DILocation(line: 0, scope: !489, inlinedAt: !736)
!736 = distinct !DILocation(line: 103, column: 9, scope: !737)
!737 = distinct !DILexicalBlock(scope: !732, file: !2, line: 102, column: 40)
!738 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !736)
!739 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !736)
!740 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !736, atomGroup: 8, atomRank: 1)
!741 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !736)
!742 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !736)
!743 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !736, atomGroup: 46, atomRank: 1)
!744 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !736)
!745 = !DILocation(line: 104, column: 19, scope: !737)
!746 = !DILocation(line: 0, scope: !489, inlinedAt: !747)
!747 = distinct !DILocation(line: 104, column: 9, scope: !737)
!748 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !747)
!749 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !747)
!750 = !DILocation(line: 24, column: 12, scope: !489, inlinedAt: !747)
!751 = !DILocation(line: 24, column: 17, scope: !489, inlinedAt: !747, atomGroup: 2, atomRank: 1)
!752 = !DILocation(line: 25, column: 10, scope: !547, inlinedAt: !747, atomGroup: 4, atomRank: 2)
!753 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !747, atomGroup: 3, atomRank: 1)
!754 = distinct !{!754, !749, !755}
!755 = !DILocation(line: 26, column: 5, scope: !489, inlinedAt: !747)
!756 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !747)
!757 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !747, atomGroup: 8, atomRank: 1)
!758 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !747)
!759 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !747)
!760 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !747, atomGroup: 46, atomRank: 1)
!761 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !747)
!762 = !DILocation(line: 105, column: 5, scope: !737)
!763 = !DILocation(line: 107, column: 6, scope: !337)
!764 = !DILocation(line: 107, column: 25, scope: !340)
!765 = !DILocation(line: 107, column: 91, scope: !340, atomGroup: 18, atomRank: 2)
!766 = !DILocation(line: 107, column: 91, scope: !340, atomGroup: 18, atomRank: 1)
!767 = !DILocation(line: 108, column: 9, scope: !339)
!768 = !DILocation(line: 108, column: 29, scope: !339)
!769 = !DILocation(line: 108, column: 36, scope: !339, atomGroup: 19, atomRank: 1)
!770 = distinct !DIAssignID()
!771 = !DILocation(line: 108, column: 58, scope: !339)
!772 = !DILocation(line: 108, column: 73, scope: !339)
!773 = !DILocation(line: 108, column: 73, scope: !339, atomGroup: 20, atomRank: 2)
!774 = !DILocation(line: 108, column: 98, scope: !339, atomGroup: 21, atomRank: 3)
!775 = !DILocation(line: 108, column: 82, scope: !339, atomGroup: 21, atomRank: 2)
!776 = !DILocation(line: 109, column: 32, scope: !352)
!777 = !DILocation(line: 109, column: 16, scope: !352)
!778 = !DILocation(line: 109, column: 14, scope: !352, atomGroup: 22, atomRank: 2)
!779 = !DILocation(line: 109, column: 42, scope: !352, atomGroup: 22, atomRank: 1)
!780 = !DILocation(line: 109, column: 66, scope: !351, atomGroup: 24, atomRank: 2)
!781 = !DILocation(line: 0, scope: !351)
!782 = !DILocation(line: 109, column: 74, scope: !783, atomGroup: 25, atomRank: 1)
!783 = distinct !DILexicalBlock(scope: !351, file: !2, line: 109, column: 73)
!784 = !DILocation(line: 110, column: 34, scope: !356)
!785 = !DILocation(line: 110, column: 54, scope: !356)
!786 = !DILocation(line: 110, column: 16, scope: !356)
!787 = !DILocation(line: 110, column: 16, scope: !356, atomGroup: 27, atomRank: 2)
!788 = !DILocation(line: 110, column: 16, scope: !356, atomGroup: 27, atomRank: 1)
!789 = !DILocation(line: 0, scope: !489, inlinedAt: !790)
!790 = distinct !DILocation(line: 111, column: 17, scope: !355)
!791 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !790)
!792 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !790)
!793 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !790, atomGroup: 8, atomRank: 1)
!794 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !790)
!795 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !790)
!796 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !790, atomGroup: 46, atomRank: 1)
!797 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !790)
!798 = !DILocation(line: 0, scope: !354)
!799 = !DILocation(line: 112, column: 34, scope: !800)
!800 = distinct !DILexicalBlock(scope: !354, file: !2, line: 112, column: 17)
!801 = !DILocation(line: 112, column: 33, scope: !800, atomGroup: 112, atomRank: 1)
!802 = !DILocation(line: 112, column: 17, scope: !354, atomGroup: 113, atomRank: 1)
!803 = !DILocation(line: 112, column: 47, scope: !804)
!804 = distinct !DILexicalBlock(scope: !800, file: !2, line: 112, column: 47)
!805 = !DILocation(line: 112, column: 70, scope: !804, atomGroup: 31, atomRank: 1)
!806 = !DILocation(line: 112, column: 107, scope: !807)
!807 = distinct !DILexicalBlock(scope: !804, file: !2, line: 112, column: 95)
!808 = !DILocation(line: 112, column: 96, scope: !807)
!809 = !DILocation(line: 0, scope: !489, inlinedAt: !810)
!810 = distinct !DILocation(line: 112, column: 111, scope: !807)
!811 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !810)
!812 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !810)
!813 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !810, atomGroup: 8, atomRank: 1)
!814 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !810)
!815 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !810)
!816 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !810, atomGroup: 46, atomRank: 1)
!817 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !810)
!818 = !DILocation(line: 112, column: 136, scope: !807)
!819 = !DILocation(line: 112, column: 126, scope: !807)
!820 = !DILocation(line: 0, scope: !489, inlinedAt: !821)
!821 = distinct !DILocation(line: 112, column: 146, scope: !807)
!822 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !821)
!823 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !821)
!824 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !821, atomGroup: 8, atomRank: 1)
!825 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !821)
!826 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !821)
!827 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !821, atomGroup: 46, atomRank: 1)
!828 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !821)
!829 = !DILocation(line: 112, column: 164, scope: !807)
!830 = !DILocation(line: 112, column: 41, scope: !800, atomGroup: 33, atomRank: 2)
!831 = !DILocation(line: 112, column: 37, scope: !800)
!832 = !DILocation(line: 112, column: 33, scope: !800, atomGroup: 29, atomRank: 1)
!833 = !DILocation(line: 112, column: 17, scope: !354, atomGroup: 30, atomRank: 1)
!834 = distinct !{!834, !835, !836}
!835 = !DILocation(line: 112, column: 17, scope: !354)
!836 = !DILocation(line: 112, column: 164, scope: !354)
!837 = !DILocation(line: 115, column: 5, scope: !340)
!838 = !DILocation(line: 115, column: 5, scope: !339)
!839 = !DILocation(line: 115, column: 6, scope: !14)
!840 = !DILocation(line: 0, scope: !489, inlinedAt: !841)
!841 = distinct !DILocation(line: 117, column: 5, scope: !14)
!842 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !841)
!843 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !841)
!844 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !841, atomGroup: 8, atomRank: 1)
!845 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !841)
!846 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !841)
!847 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !841, atomGroup: 46, atomRank: 1)
!848 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !841)
!849 = !DILocation(line: 118, column: 9, scope: !14, atomGroup: 35, atomRank: 2)
!850 = !DILocation(line: 119, column: 19, scope: !851, atomGroup: 114, atomRank: 1)
!851 = distinct !DILexicalBlock(scope: !852, file: !2, line: 119, column: 5)
!852 = distinct !DILexicalBlock(scope: !14, file: !2, line: 119, column: 5)
!853 = !DILocation(line: 119, column: 5, scope: !852, atomGroup: 115, atomRank: 1)
!854 = !DILocation(line: 119, column: 19, scope: !851, atomGroup: 37, atomRank: 1)
!855 = !DILocation(line: 119, column: 5, scope: !852)
!856 = !DILocation(line: 120, column: 50, scope: !857)
!857 = distinct !DILexicalBlock(scope: !851, file: !2, line: 119, column: 29)
!858 = !DILocation(line: 120, column: 39, scope: !857)
!859 = !DILocation(line: 120, column: 9, scope: !857)
!860 = !DILocation(line: 121, column: 21, scope: !857)
!861 = !DILocation(line: 121, column: 9, scope: !857)
!862 = !DILocation(line: 0, scope: !489, inlinedAt: !863)
!863 = distinct !DILocation(line: 122, column: 9, scope: !857)
!864 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !863)
!865 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !863)
!866 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !863, atomGroup: 8, atomRank: 1)
!867 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !863)
!868 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !863)
!869 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !863, atomGroup: 46, atomRank: 1)
!870 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !863)
!871 = !DILocation(line: 119, column: 25, scope: !851, atomGroup: 39, atomRank: 2)
!872 = !DILocation(line: 119, column: 5, scope: !852, atomGroup: 38, atomRank: 1)
!873 = distinct !{!873, !855, !874}
!874 = !DILocation(line: 123, column: 5, scope: !852)
!875 = !DILocation(line: 0, scope: !489, inlinedAt: !876)
!876 = distinct !DILocation(line: 124, column: 5, scope: !14)
!877 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !876)
!878 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !876)
!879 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !876, atomGroup: 8, atomRank: 1)
!880 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !876)
!881 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !876)
!882 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !876, atomGroup: 46, atomRank: 1)
!883 = !DILocation(line: 125, column: 9, scope: !884)
!884 = distinct !DILexicalBlock(scope: !14, file: !2, line: 125, column: 9)
!885 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !876)
!886 = !DILocation(line: 125, column: 22, scope: !884, atomGroup: 41, atomRank: 2)
!887 = !DILocation(line: 125, column: 22, scope: !884, atomGroup: 41, atomRank: 1)
!888 = !DILocation(line: 126, column: 9, scope: !889)
!889 = distinct !DILexicalBlock(scope: !884, file: !2, line: 125, column: 50)
!890 = !DILocation(line: 127, column: 5, scope: !889)
!891 = !DILocation(line: 129, column: 1, scope: !14)
!892 = !DILocation(line: 129, column: 1, scope: !14, atomGroup: 43, atomRank: 1)
!893 = !DISubprogram(name: "CreateFileA", scope: !894, file: !894, line: 53, type: !895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!894 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/fileapi.h", directory: "")
!895 = !DISubroutineType(types: !896)
!896 = !{!207, !211, !31, !31, !897, !31, !31, !207}
!897 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPSECURITY_ATTRIBUTES", file: !898, line: 17, baseType: !899)
!898 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/minwinbase.h", directory: "")
!899 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !900, size: 64)
!900 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_SECURITY_ATTRIBUTES", file: !898, line: 13, size: 192, elements: !901)
!901 = !{!902, !903, !905}
!902 = !DIDerivedType(tag: DW_TAG_member, name: "nLength", scope: !900, file: !898, line: 14, baseType: !31, size: 32)
!903 = !DIDerivedType(tag: DW_TAG_member, name: "lpSecurityDescriptor", scope: !900, file: !898, line: 15, baseType: !904, size: 64, offset: 64)
!904 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPVOID", file: !32, line: 153, baseType: !39)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "bInheritHandle", scope: !900, file: !898, line: 16, baseType: !397, size: 32, offset: 128)
!906 = distinct !DISubprogram(name: "crash_hex", scope: !2, file: !2, line: 34, type: !907, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !167, retainedNodes: !909, keyInstructions: true)
!907 = !DISubroutineType(types: !908)
!908 = !{null, !45}
!909 = !{!910, !911, !915}
!910 = !DILocalVariable(name: "v", arg: 1, scope: !906, file: !2, line: 34, type: !45)
!911 = !DILocalVariable(name: "b", scope: !906, file: !2, line: 35, type: !912)
!912 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !913)
!913 = !{!914}
!914 = !DISubrange(count: 20)
!915 = !DILocalVariable(name: "i", scope: !906, file: !2, line: 36, type: !192)
!916 = distinct !DIAssignID()
!917 = distinct !DIAssignID()
!918 = !DILocation(line: 0, scope: !906)
!919 = !DILocation(line: 35, column: 5, scope: !906)
!920 = !DILocation(line: 37, column: 10, scope: !906, atomGroup: 1, atomRank: 1)
!921 = distinct !DIAssignID()
!922 = !DILocation(line: 37, column: 17, scope: !906)
!923 = !DILocation(line: 37, column: 22, scope: !906, atomGroup: 2, atomRank: 1)
!924 = distinct !DIAssignID()
!925 = !DILocation(line: 39, column: 42, scope: !926)
!926 = distinct !DILexicalBlock(scope: !927, file: !2, line: 38, column: 30)
!927 = distinct !DILexicalBlock(scope: !928, file: !2, line: 38, column: 5)
!928 = distinct !DILexicalBlock(scope: !906, file: !2, line: 38, column: 5)
!929 = !DILocation(line: 39, column: 20, scope: !926)
!930 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 6, atomRank: 2)
!931 = !DILocation(line: 39, column: 9, scope: !926)
!932 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 6, atomRank: 1)
!933 = !DILocation(line: 39, column: 59, scope: !926)
!934 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 52, atomRank: 2)
!935 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 52, atomRank: 1)
!936 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 56, atomRank: 2)
!937 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 56, atomRank: 1)
!938 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 60, atomRank: 2)
!939 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 60, atomRank: 1)
!940 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 64, atomRank: 2)
!941 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 64, atomRank: 1)
!942 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 68, atomRank: 2)
!943 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 68, atomRank: 1)
!944 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 72, atomRank: 2)
!945 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 72, atomRank: 1)
!946 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 76, atomRank: 2)
!947 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 76, atomRank: 1)
!948 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 80, atomRank: 2)
!949 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 80, atomRank: 1)
!950 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 84, atomRank: 2)
!951 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 84, atomRank: 1)
!952 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 88, atomRank: 2)
!953 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 88, atomRank: 1)
!954 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 92, atomRank: 2)
!955 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 92, atomRank: 1)
!956 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 96, atomRank: 2)
!957 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 96, atomRank: 1)
!958 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 100, atomRank: 2)
!959 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 100, atomRank: 1)
!960 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 104, atomRank: 2)
!961 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 104, atomRank: 1)
!962 = !DILocation(line: 39, column: 20, scope: !926, atomGroup: 108, atomRank: 2)
!963 = !DILocation(line: 39, column: 18, scope: !926, atomGroup: 108, atomRank: 1)
!964 = !DILocation(line: 41, column: 5, scope: !906)
!965 = !DILocation(line: 41, column: 11, scope: !906, atomGroup: 9, atomRank: 1)
!966 = distinct !DIAssignID()
!967 = !DILocation(line: 0, scope: !489, inlinedAt: !968)
!968 = distinct !DILocation(line: 42, column: 5, scope: !906)
!969 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !968)
!970 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !968)
!971 = !DILocation(line: 24, column: 12, scope: !489, inlinedAt: !968)
!972 = !DILocation(line: 24, column: 17, scope: !489, inlinedAt: !968, atomGroup: 2, atomRank: 1)
!973 = !DILocation(line: 25, column: 10, scope: !547, inlinedAt: !968, atomGroup: 4, atomRank: 2)
!974 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !968, atomGroup: 3, atomRank: 1)
!975 = distinct !{!975, !970, !976}
!976 = !DILocation(line: 26, column: 5, scope: !489, inlinedAt: !968)
!977 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !968)
!978 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !968, atomGroup: 8, atomRank: 1)
!979 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !968)
!980 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !968)
!981 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !968, atomGroup: 46, atomRank: 1)
!982 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !968)
!983 = !DILocation(line: 43, column: 1, scope: !906)
!984 = !DILocation(line: 43, column: 1, scope: !906, atomGroup: 10, atomRank: 1)
!985 = distinct !DISubprogram(name: "crash_where", scope: !2, file: !2, line: 46, type: !986, scopeLine: 46, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !167, retainedNodes: !988, keyInstructions: true)
!986 = !DISubroutineType(types: !987)
!987 = !{null, !39}
!988 = !{!989, !990, !997}
!989 = !DILocalVariable(name: "addr", arg: 1, scope: !985, file: !2, line: 46, type: !39)
!990 = !DILocalVariable(name: "m", scope: !985, file: !2, line: 47, type: !991)
!991 = !DIDerivedType(tag: DW_TAG_typedef, name: "HMODULE", file: !32, line: 214, baseType: !992)
!992 = !DIDerivedType(tag: DW_TAG_typedef, name: "HINSTANCE", file: !32, line: 208, baseType: !993)
!993 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !994, size: 64)
!994 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HINSTANCE__", file: !32, line: 208, size: 32, elements: !995)
!995 = !{!996}
!996 = !DIDerivedType(tag: DW_TAG_member, name: "unused", scope: !994, file: !32, line: 208, baseType: !192, size: 32)
!997 = !DILocalVariable(name: "name", scope: !985, file: !2, line: 48, type: !998)
!998 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2080, elements: !999)
!999 = !{!1000}
!1000 = !DISubrange(count: 260)
!1001 = distinct !DIAssignID()
!1002 = distinct !DIAssignID()
!1003 = distinct !DIAssignID()
!1004 = distinct !DIAssignID()
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 0, scope: !985)
!1007 = distinct !DIAssignID()
!1008 = !DILocation(line: 47, column: 5, scope: !985)
!1009 = !DILocation(line: 47, column: 13, scope: !985, atomGroup: 1, atomRank: 1)
!1010 = distinct !DIAssignID()
!1011 = !DILocation(line: 48, column: 5, scope: !985)
!1012 = !DILocation(line: 49, column: 9, scope: !1013)
!1013 = distinct !DILexicalBlock(scope: !985, file: !2, line: 49, column: 9)
!1014 = !DILocation(line: 49, column: 9, scope: !1013, atomGroup: 2, atomRank: 2)
!1015 = !DILocation(line: 49, column: 61, scope: !1013, atomGroup: 2, atomRank: 1)
!1016 = !DILocation(line: 50, column: 9, scope: !1013)
!1017 = !DILocation(line: 50, column: 51, scope: !1013, atomGroup: 4, atomRank: 2)
!1018 = !DILocation(line: 49, column: 81, scope: !1013, atomGroup: 4, atomRank: 1)
!1019 = !DILocation(line: 0, scope: !489, inlinedAt: !1020)
!1020 = distinct !DILocation(line: 51, column: 9, scope: !1021)
!1021 = distinct !DILexicalBlock(scope: !1013, file: !2, line: 50, column: 57)
!1022 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !1020)
!1023 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !1020)
!1024 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1020, atomGroup: 8, atomRank: 1)
!1025 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !1020)
!1026 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !1020)
!1027 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1020, atomGroup: 46, atomRank: 1)
!1028 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !1020)
!1029 = !DILocation(line: 0, scope: !489, inlinedAt: !1030)
!1030 = distinct !DILocation(line: 52, column: 9, scope: !1021)
!1031 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !1030)
!1032 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !1030)
!1033 = !DILocation(line: 24, column: 12, scope: !489, inlinedAt: !1030)
!1034 = !DILocation(line: 24, column: 17, scope: !489, inlinedAt: !1030, atomGroup: 2, atomRank: 1)
!1035 = !DILocation(line: 25, column: 10, scope: !547, inlinedAt: !1030, atomGroup: 4, atomRank: 2)
!1036 = !DILocation(line: 24, column: 5, scope: !489, inlinedAt: !1030, atomGroup: 3, atomRank: 1)
!1037 = distinct !{!1037, !1032, !1038}
!1038 = !DILocation(line: 26, column: 5, scope: !489, inlinedAt: !1030)
!1039 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !1030)
!1040 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1030, atomGroup: 8, atomRank: 1)
!1041 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !1030)
!1042 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !1030)
!1043 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1030, atomGroup: 46, atomRank: 1)
!1044 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !1030)
!1045 = !DILocation(line: 0, scope: !489, inlinedAt: !1046)
!1046 = distinct !DILocation(line: 53, column: 9, scope: !1021)
!1047 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !1046)
!1048 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !1046)
!1049 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1046, atomGroup: 8, atomRank: 1)
!1050 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !1046)
!1051 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !1046)
!1052 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1046, atomGroup: 46, atomRank: 1)
!1053 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !1046)
!1054 = !DILocation(line: 54, column: 63, scope: !1021)
!1055 = !DILocation(line: 54, column: 53, scope: !1021)
!1056 = !DILocation(line: 54, column: 9, scope: !1021)
!1057 = !DILocation(line: 0, scope: !489, inlinedAt: !1058)
!1058 = distinct !DILocation(line: 55, column: 9, scope: !1021)
!1059 = !DILocation(line: 23, column: 5, scope: !489, inlinedAt: !1058)
!1060 = !DILocation(line: 28, column: 13, scope: !500, inlinedAt: !1058)
!1061 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1058, atomGroup: 8, atomRank: 1)
!1062 = !DILocation(line: 29, column: 13, scope: !506, inlinedAt: !1058)
!1063 = !DILocation(line: 30, column: 9, scope: !506, inlinedAt: !1058)
!1064 = !DILocation(line: 28, column: 41, scope: !500, inlinedAt: !1058, atomGroup: 46, atomRank: 1)
!1065 = !DILocation(line: 32, column: 1, scope: !489, inlinedAt: !1058)
!1066 = !DILocation(line: 56, column: 5, scope: !1021)
!1067 = !DILocation(line: 57, column: 1, scope: !985)
!1068 = !DILocation(line: 57, column: 1, scope: !985, atomGroup: 5, atomRank: 1)
!1069 = !DISubprogram(name: "Port_DataSummary", scope: !2, file: !2, line: 12, type: !1070, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1070 = !DISubroutineType(types: !1071)
!1071 = !{!415}
!1072 = !DISubprogram(name: "GetEnvironmentVariableA", scope: !390, file: !390, line: 62, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1073 = !DISubroutineType(types: !1074)
!1074 = !{!31, !211, !1075, !31}
!1075 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPSTR", file: !18, line: 336, baseType: !1076)
!1076 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !214, size: 64)
!1077 = !DISubprogram(name: "ReadProcessMemory", scope: !1078, file: !1078, line: 85, type: !1079, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1078 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/memoryapi.h", directory: "")
!1079 = !DISubroutineType(types: !1080)
!1080 = !{!397, !207, !1081, !904, !347, !1084}
!1081 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPCVOID", file: !32, line: 156, baseType: !1082)
!1082 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1083, size: 64)
!1083 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1084 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !347, size: 64)
!1085 = !DISubprogram(name: "GetCurrentProcess", scope: !1086, file: !1086, line: 187, type: !1087, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1086 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/processthreadsapi.h", directory: "")
!1087 = !DISubroutineType(types: !1088)
!1088 = !{!207}
!1089 = !DISubprogram(name: "RtlCaptureStackBackTrace", scope: !18, file: !18, line: 7650, type: !1090, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1090 = !DISubroutineType(types: !1091)
!1091 = !{!63, !31, !31, !1092, !1093}
!1092 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 64)
!1093 = !DIDerivedType(tag: DW_TAG_typedef, name: "PDWORD", file: !32, line: 151, baseType: !1094)
!1094 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!1095 = !DISubprogram(name: "CloseHandle", scope: !1096, file: !1096, line: 19, type: !1097, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1096 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/handleapi.h", directory: "")
!1097 = !DISubroutineType(types: !1098)
!1098 = !{!397, !207}
!1099 = !DISubprogram(name: "WriteFile", scope: !894, file: !894, line: 186, type: !1100, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1100 = !DISubroutineType(types: !1101)
!1101 = !{!397, !207, !1081, !31, !1102, !1103}
!1102 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPDWORD", file: !32, line: 152, baseType: !1094)
!1103 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPOVERLAPPED", file: !898, line: 30, baseType: !1104)
!1104 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1105, size: 64)
!1105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_OVERLAPPED", file: !898, line: 19, size: 256, elements: !1106)
!1106 = !{!1107, !1108, !1109, !1118}
!1107 = !DIDerivedType(tag: DW_TAG_member, name: "Internal", scope: !1105, file: !898, line: 20, baseType: !43, size: 64)
!1108 = !DIDerivedType(tag: DW_TAG_member, name: "InternalHigh", scope: !1105, file: !898, line: 21, baseType: !43, size: 64, offset: 64)
!1109 = !DIDerivedType(tag: DW_TAG_member, scope: !1105, file: !898, line: 22, baseType: !1110, size: 64, offset: 128)
!1110 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1105, file: !898, line: 22, size: 64, elements: !1111)
!1111 = !{!1112, !1117}
!1112 = !DIDerivedType(tag: DW_TAG_member, scope: !1110, file: !898, line: 23, baseType: !1113, size: 64)
!1113 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1110, file: !898, line: 23, size: 64, elements: !1114)
!1114 = !{!1115, !1116}
!1115 = !DIDerivedType(tag: DW_TAG_member, name: "Offset", scope: !1113, file: !898, line: 24, baseType: !31, size: 32)
!1116 = !DIDerivedType(tag: DW_TAG_member, name: "OffsetHigh", scope: !1113, file: !898, line: 25, baseType: !31, size: 32, offset: 32)
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "Pointer", scope: !1110, file: !898, line: 27, baseType: !38, size: 64)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "hEvent", scope: !1105, file: !898, line: 29, baseType: !207, size: 64, offset: 192)
!1119 = !DISubprogram(name: "GetModuleHandleExA", scope: !1120, file: !1120, line: 105, type: !1121, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1120 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/libloaderapi.h", directory: "")
!1121 = !DISubroutineType(types: !1122)
!1122 = !{!397, !31, !211, !1123}
!1123 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !991, size: 64)
!1124 = !DISubprogram(name: "GetModuleFileNameA", scope: !1120, file: !1120, line: 152, type: !1125, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1125 = !DISubroutineType(types: !1126)
!1126 = !{!31, !991, !1075, !31}
