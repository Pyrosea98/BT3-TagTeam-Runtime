; ModuleID = '/src/port/src/plat_mem.c'
source_filename = "/src/port/src/plat_mem.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

module asm ".text"
module asm ".globl Port_CallOnStack"
module asm "Port_CallOnStack:"
module asm "    pushq %rbp"
module asm "    movq %rsp, %rbp"
module asm "    movq %rdx, %rsp"
module asm "    subq $32, %rsp"
module asm "    callq *%rcx"
module asm "    movq %rbp, %rsp"
module asm "    popq %rbp"
module asm "    retq"

%struct.anon = type { i64, ptr }
%struct._MEMORY_BASIC_INFORMATION = type { ptr, ptr, i32, i64, i32, i32, i32 }

@.str = private unnamed_addr constant [9 x i8] c"starting\00", align 1, !dbg !0
@gPortStage = dso_local global ptr @.str, align 8, !dbg !7
@sArgc = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !332
@sArgv = internal unnamed_addr global ptr null, section ".porthst", align 8, !dbg !334
@.str.1 = private unnamed_addr constant [14 x i8] c"BT3_SIGN_TEST\00", align 1, !dbg !230
@.str.2 = private unnamed_addr constant [15 x i8] c"BT3_CRASH_TEST\00", align 1, !dbg !235
@.str.3 = private unnamed_addr constant [15 x i8] c"BT3_STACK_TEST\00", align 1, !dbg !238
@sGameStackTop = internal unnamed_addr global ptr null, align 8, !dbg !315
@.str.4 = private unnamed_addr constant [49 x i8] c"the game is running (on the process's own stack)\00", align 1, !dbg !240
@.str.5 = private unnamed_addr constant [29 x i8] c"moving to a stack below 4 GB\00", align 1, !dbg !245
@.str.6 = private unnamed_addr constant [46 x i8] c"bt3: no room for the game's stack below 2 GB\0A\00", align 1, !dbg !250
@.str.7 = private unnamed_addr constant [55 x i8] c"the game is running (on a stack of its own below 4 GB)\00", align 1, !dbg !255
@sResult = internal unnamed_addr global i32 0, section ".porthst", align 4, !dbg !336
@gPortDataStripped = dso_local global i32 2, align 4, !dbg !260
@sLowArena = internal unnamed_addr global ptr null, section ".porthst", align 8, !dbg !338
@sLowNext = internal global ptr null, align 8, !dbg !317
@sLowList = internal global [256 x %struct.anon] zeroinitializer, align 16, !dbg !319
@sLowSizes = internal global i32 0, align 4, !dbg !328
@sHeapEnd = internal unnamed_addr global i32 33554432, align 4, !dbg !340
@Port_MapMemory.msg = internal constant [269 x i8] c"Tenkaichi3Decomp was loaded at a different address than the one it needs (0x20000000) and cannot run.\0AIf \22Force randomization for images (Mandatory ASLR)\22 is switched on in Windows Security > App & browser control > Exploit protection, switch it off for this program.\0A\00", align 16, !dbg !263
@.str.8 = private unnamed_addr constant [17 x i8] c"Tenkaichi3Decomp\00", align 1, !dbg !277
@.str.9 = private unnamed_addr constant [42 x i8] c"reading the game's programs from gamedata\00", align 1, !dbg !282
@.str.10 = private unnamed_addr constant [28 x i8] c"reserving the game's memory\00", align 1, !dbg !287
@.str.11 = private unnamed_addr constant [23 x i8] c"the hardware registers\00", align 1, !dbg !292
@.str.12 = private unnamed_addr constant [17 x i8] c"the GS registers\00", align 1, !dbg !297
@.str.13 = private unnamed_addr constant [15 x i8] c"the scratchpad\00", align 1, !dbg !299
@.str.14 = private unnamed_addr constant [40 x i8] c"memory ready, before the program's main\00", align 1, !dbg !301
@sHeapNext = internal unnamed_addr global i32 3925808, align 4, !dbg !430
@.str.15 = private unnamed_addr constant [49 x i8] c"bt3: malloc(0x%X) does not fit in the game heap\0A\00", align 1, !dbg !306
@sLowLock = internal global i32 0, align 4, !dbg !330
@.str.16 = private unnamed_addr constant [41 x i8] c"bt3: no memory below 4 GB for %zu bytes\0A\00", align 1, !dbg !308
@sLowCommitted = internal unnamed_addr global ptr null, section ".porthst", align 8, !dbg !434
@.str.17 = private unnamed_addr constant [42 x i8] c"bt3: no memory for the port's own blocks\0A\00", align 1, !dbg !313
@.str.18 = private unnamed_addr constant [9 x i8] c"BT3_DATA\00", align 1, !dbg !342
@.str.19 = private unnamed_addr constant [9 x i8] c"gamedata\00", align 1, !dbg !344
@.str.20 = private unnamed_addr constant [26 x i8] c"gamedata/disc/SLUS_216.78\00", align 1, !dbg !346
@.str.21 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !349
@.str.22 = private unnamed_addr constant [3 x i8] c"%s\00", align 1, !dbg !354
@.str.23 = private unnamed_addr constant [29 x i8] c"%s/gamedata/disc/SLUS_216.78\00", align 1, !dbg !356
@.str.24 = private unnamed_addr constant [5 x i8] c".exe\00", align 1, !dbg !358
@.str.25 = private unnamed_addr constant [5 x i8] c".EXE\00", align 1, !dbg !363
@.str.26 = private unnamed_addr constant [7 x i8] c"%s.dat\00", align 1, !dbg !365
@.str.27 = private unnamed_addr constant [46 x i8] c"this program needs the file that came with it\00", align 1, !dbg !370
@.str.28 = private unnamed_addr constant [5 x i8] c"BT3D\00", align 1, !dbg !372
@.str.29 = private unnamed_addr constant [13 x i8] c"damaged file\00", align 1, !dbg !374
@.str.30 = private unnamed_addr constant [20 x i8] c"%s/disc/SLUS_216.78\00", align 1, !dbg !379
@.str.31 = private unnamed_addr constant [5 x i8] c"\7FELF\00", align 1, !dbg !384
@.str.32 = private unnamed_addr constant [33 x i8] c"the game's program was not found\00", align 1, !dbg !386
@.str.33 = private unnamed_addr constant [21 x i8] c"%s/disc/BIN/DBZP.BIN\00", align 1, !dbg !391
@.str.34 = private unnamed_addr constant [38 x i8] c"the game's menu program was not found\00", align 1, !dbg !396
@.str.35 = private unnamed_addr constant [39 x i8] c"damaged file (list of the game's data)\00", align 1, !dbg !401
@.str.36 = private unnamed_addr constant [86 x i8] c"the game's programs in your game data are not the unmodified USA release (SLUS-21678)\00", align 1, !dbg !406
@.str.37 = private unnamed_addr constant [119 x i8] c"bt3: %s%s%s\0A     The game's data comes from your own disc image; run the setup (Tenkaichi3Decomp-setup) to unpack it.\0A\00", align 1, !dbg !411
@.str.38 = private unnamed_addr constant [3 x i8] c": \00", align 1, !dbg !416
@.str.39 = private unnamed_addr constant [1 x i8] zeroinitializer, align 1, !dbg !418
@.str.40 = private unnamed_addr constant [51 x i8] c"bt3: no room for the game heap (%u MB) below 2 GB\0A\00", align 1, !dbg !423
@.str.41 = private unnamed_addr constant [46 x i8] c"bt3: cannot reserve %s at 0x%08X (error %lu)\0A\00", align 1, !dbg !428
@.str.42 = private unnamed_addr constant [51 x i8] c"bt3: no room below 2 GB for the port's own blocks\0A\00", align 1, !dbg !432
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @Port_MapMemory, ptr null }]

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @__wrap_main(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !13 {
  %3 = alloca %struct._MEMORY_BASIC_INFORMATION, align 8, !DIAssignID !446
  %4 = alloca ptr, align 8, !DIAssignID !447
    #dbg_assign(i1 poison, !204, !DIExpression(), !447, ptr %4, !DIExpression(), !448)
    #dbg_value(i32 %0, !20, !DIExpression(), !448)
    #dbg_value(ptr %1, !21, !DIExpression(), !448)
  %5 = load volatile i64, ptr addrspace(256) inttoptr (i32 48 to ptr addrspace(256)), align 16, !dbg !449
  %6 = inttoptr i64 %5 to ptr, !dbg !454
    #dbg_value(ptr %6, !22, !DIExpression(), !448)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 5240, !dbg !455
    #dbg_value(ptr %7, !199, !DIExpression(), !448)
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !456
  %9 = load ptr, ptr %8, align 8, !dbg !457
    #dbg_value(ptr %9, !201, !DIExpression(), !448)
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !458
  %11 = load ptr, ptr %10, align 8, !dbg !459
    #dbg_value(ptr %11, !202, !DIExpression(), !448)
  %12 = load ptr, ptr %7, align 8, !dbg !460
    #dbg_value(ptr %12, !203, !DIExpression(), !448)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !461
  store i32 %0, ptr @sArgc, align 4, !dbg !462
  store ptr %1, ptr @sArgv, align 8, !dbg !463
  %13 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #17, !dbg !464
  %14 = icmp eq ptr %13, null, !dbg !466
  br i1 %14, label %17, label %15, !dbg !467

15:                                               ; preds = %2
  %16 = tail call i32 @Match_SignTest() #17, !dbg !468
  br label %71, !dbg !470

17:                                               ; preds = %2
  %18 = tail call ptr @getenv(ptr noundef nonnull @.str.2) #17, !dbg !471
  %19 = icmp eq ptr %18, null, !dbg !473
  br i1 %19, label %21, label %20, !dbg !474

20:                                               ; preds = %17
  store volatile i32 0, ptr inttoptr (i64 8 to ptr), align 8, !dbg !475
  br label %21, !dbg !477

21:                                               ; preds = %20, %17
  %22 = tail call ptr @getenv(ptr noundef nonnull @.str.3) #17, !dbg !478
  %23 = icmp eq ptr %22, null, !dbg !480
  br i1 %23, label %27, label %24, !dbg !481

24:                                               ; preds = %21
  %25 = load volatile i64, ptr addrspace(256) inttoptr (i32 48 to ptr addrspace(256)), align 16, !dbg !482
  %26 = inttoptr i64 %25 to ptr, !dbg !485
    #dbg_value(ptr %26, !22, !DIExpression(), !448)
  br label %32, !dbg !486

27:                                               ; preds = %21
  %28 = icmp ult ptr %4, inttoptr (i64 4293918720 to ptr), !dbg !487
  br i1 %28, label %29, label %32, !dbg !489

29:                                               ; preds = %27
  %30 = call ptr @llvm.frameaddress.p0(i32 0), !dbg !490
  store ptr %30, ptr @sGameStackTop, align 8, !dbg !492
  store volatile ptr @.str.4, ptr @gPortStage, align 8, !dbg !493
  %31 = call i32 @__real_main(i32 noundef %0, ptr noundef %1) #17, !dbg !494
  br label %71, !dbg !495

32:                                               ; preds = %27, %24
  %33 = phi ptr [ %26, %24 ], [ %6, %27 ], !dbg !448
    #dbg_value(ptr %33, !22, !DIExpression(), !448)
  store volatile ptr @.str.5, ptr @gPortStage, align 8, !dbg !496
    #dbg_assign(i1 poison, !497, !DIExpression(), !446, ptr %3, !DIExpression(), !521)
    #dbg_value(i64 16777216, !502, !DIExpression(), !521)
    #dbg_value(i64 805306368, !503, !DIExpression(), !521)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !523
  %34 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %35 = getelementptr inbounds nuw i8, ptr %3, i64 32
  br label %36, !dbg !524

36:                                               ; preds = %59, %32
  %37 = phi i64 [ 805306368, %32 ], [ %62, %59 ]
    #dbg_value(i64 %37, !503, !DIExpression(), !521)
  %38 = inttoptr i64 %37 to ptr, !dbg !525
  %39 = call i64 @VirtualQuery(ptr noundef %38, ptr noundef nonnull %3, i64 noundef 48) #17, !dbg !526
  %40 = icmp eq i64 %39, 0, !dbg !527
  br i1 %40, label %64, label %41, !dbg !528

41:                                               ; preds = %36
  %42 = load ptr, ptr %3, align 8, !dbg !529
  %43 = ptrtoint ptr %42 to i64, !dbg !530
  %44 = add i64 %43, 65535, !dbg !531
  %45 = and i64 %44, -65536, !dbg !532
    #dbg_value(i64 %45, !504, !DIExpression(), !533)
  %46 = load i64, ptr %34, align 8, !dbg !534
  %47 = add i64 %46, %43, !dbg !535
    #dbg_value(i64 %47, !506, !DIExpression(), !533)
  %48 = load i32, ptr %35, align 8, !dbg !536
  %49 = icmp eq i32 %48, 65536, !dbg !537
  br i1 %49, label %50, label %59, !dbg !538

50:                                               ; preds = %41
  %51 = add i64 %45, 16777216, !dbg !539
  %52 = icmp ule i64 %51, %47, !dbg !540
  %53 = icmp ult i64 %51, 2130706433
  %54 = and i1 %52, %53, !dbg !541
  br i1 %54, label %55, label %59, !dbg !541

55:                                               ; preds = %50
  %56 = inttoptr i64 %45 to ptr, !dbg !542
  %57 = call ptr @VirtualAlloc(ptr noundef %56, i64 noundef 16777216, i32 noundef 2109440, i32 noundef 4) #17, !dbg !543
    #dbg_value(ptr %57, !507, !DIExpression(), !544)
  %58 = icmp eq ptr %57, null, !dbg !545
  br i1 %58, label %59, label %66

59:                                               ; preds = %55, %50, %41
  %60 = icmp ugt i64 %47, %37, !dbg !547
  %61 = add nuw nsw i64 %37, 65536, !dbg !548
  %62 = select i1 %60, i64 %47, i64 %61, !dbg !548
    #dbg_value(i64 %62, !503, !DIExpression(), !521)
  %63 = icmp ult i64 %62, 2130706432, !dbg !549
  br i1 %63, label %36, label %64, !dbg !550

64:                                               ; preds = %36, %59
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !551
    #dbg_assign(ptr null, !204, !DIExpression(), !552, ptr %4, !DIExpression(), !448)
  %65 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !553
  call void (ptr, ptr, ...) @fprintf(ptr noundef %65, ptr noundef @.str.6) #18, !dbg !556
  br label %71, !dbg !557

66:                                               ; preds = %55
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !551
    #dbg_assign(ptr %57, !204, !DIExpression(), !552, ptr %4, !DIExpression(), !448)
  %67 = getelementptr inbounds nuw i8, ptr %57, i64 16777216, !dbg !558
  %68 = getelementptr inbounds nuw i8, ptr %33, i64 8, !dbg !559
  store ptr %67, ptr %68, align 8, !dbg !560
  %69 = getelementptr inbounds nuw i8, ptr %33, i64 16, !dbg !561
  store ptr %57, ptr %69, align 8, !dbg !562
  store ptr %57, ptr %7, align 8, !dbg !563
  store ptr %67, ptr @sGameStackTop, align 8, !dbg !564
  store volatile ptr @.str.7, ptr @gPortStage, align 8, !dbg !565
  call void @Port_CallOnStack(ptr noundef nonnull @game_main, ptr noundef nonnull %67) #17, !dbg !566
  store ptr %9, ptr %68, align 8, !dbg !567
  store ptr %11, ptr %69, align 8, !dbg !568
  store ptr %12, ptr %7, align 8, !dbg !569
  %70 = load i32, ptr @sResult, align 4, !dbg !570
  br label %71, !dbg !571

71:                                               ; preds = %66, %64, %29, %15
  %72 = phi i32 [ %16, %15 ], [ 2, %64 ], [ %70, %66 ], [ %31, %29 ], !dbg !448
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !572
  ret i32 %72, !dbg !573
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !574 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !578 dso_local i32 @Match_SignTest() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare ptr @llvm.frameaddress.p0(i32 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !581 dso_local i32 @__real_main(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @fprintf(ptr noundef %0, ptr noundef nonnull %1, ...) unnamed_addr #4 !dbg !582 {
  %3 = alloca ptr, align 8, !DIAssignID !604
    #dbg_assign(i1 poison, !602, !DIExpression(), !604, ptr %3, !DIExpression(), !605)
    #dbg_value(ptr %0, !599, !DIExpression(), !605)
    #dbg_value(ptr %1, !600, !DIExpression(), !605)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !606
  call void @llvm.va_start.p0(ptr nonnull %3), !dbg !607
  %4 = load ptr, ptr %3, align 8, !dbg !608
  %5 = call i32 @__mingw_vfprintf(ptr noundef %0, ptr noundef nonnull %1, ptr noundef %4) #17, !dbg !609
    #dbg_value(i32 %5, !601, !DIExpression(), !605)
  call void @llvm.va_end.p0(ptr nonnull %3), !dbg !610
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !611
  ret void, !dbg !612
}

; Function Attrs: noimplicitfloat
declare !dbg !613 dllimport ptr @__acrt_iob_func(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !616 dso_local void @Port_CallOnStack(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @game_main() #0 !dbg !620 {
  %1 = load i32, ptr @sArgc, align 4, !dbg !621
  %2 = load ptr, ptr @sArgv, align 8, !dbg !622
  %3 = tail call i32 @__real_main(i32 noundef %1, ptr noundef %2) #17, !dbg !623
  store i32 %3, ptr @sResult, align 4, !dbg !624
  ret void, !dbg !625
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @Port_LowRegionSize() local_unnamed_addr #5 !dbg !626 {
  ret i32 201326592, !dbg !629
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_GameBigAlloc(i32 noundef %0) local_unnamed_addr #0 !dbg !630 {
    #dbg_value(i32 %0, !634, !DIExpression(), !635)
  %2 = sext i32 %0 to i64, !dbg !636
  %3 = tail call ptr @Port_LowAlloc(i64 noundef %2) #18, !dbg !637
  %4 = ptrtoint ptr %3 to i64, !dbg !638
  %5 = trunc i64 %4 to i32, !dbg !639
  ret i32 %5, !dbg !640
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local nonnull ptr @Port_LowAlloc(i64 noundef %0) local_unnamed_addr #0 !dbg !641 {
    #dbg_value(i64 %0, !643, !DIExpression(), !652)
    #dbg_value(ptr null, !645, !DIExpression(), !652)
    #dbg_value(i64 %11, !644, !DIExpression(), !652)
  br label %2, !dbg !653

2:                                                ; preds = %2, %1
  %3 = atomicrmw xchg ptr @sLowLock, i32 1 seq_cst, align 4, !dbg !654
  %4 = icmp eq i32 %3, 0, !dbg !655
  br i1 %4, label %5, label %2, !dbg !656

5:                                                ; preds = %2
  %6 = add i64 %0, 271, !dbg !657
  %7 = and i64 %6, -256, !dbg !658
  %8 = icmp ugt i64 %7, 4096, !dbg !659
  %9 = add i64 %7, 4095, !dbg !661
  %10 = and i64 %9, -4096, !dbg !661
  %11 = select i1 %8, i64 %10, i64 %7, !dbg !661
  %12 = load ptr, ptr @sLowArena, align 8, !dbg !662
  %13 = icmp eq ptr %12, null, !dbg !664
  br i1 %13, label %14, label %15, !dbg !665

14:                                               ; preds = %5
  tail call fastcc void @low_region_take() #18, !dbg !666
  br label %15, !dbg !668

15:                                               ; preds = %14, %5
    #dbg_value(i32 0, !646, !DIExpression(), !652)
  %16 = load i32, ptr @sLowSizes, align 4
  %17 = icmp sgt i32 %16, 0, !dbg !669
  br i1 %17, label %18, label %35, !dbg !672

18:                                               ; preds = %15
  %19 = zext nneg i32 %16 to i64, !dbg !673
  br label %20, !dbg !674

20:                                               ; preds = %18, %29
  %21 = phi i64 [ 0, %18 ], [ %30, %29 ]
    #dbg_value(i64 %21, !646, !DIExpression(), !652)
  %22 = getelementptr inbounds nuw %struct.anon, ptr @sLowList, i64 %21, !dbg !675
  %23 = load i64, ptr %22, align 16, !dbg !678
  %24 = icmp eq i64 %23, %11, !dbg !679
  br i1 %24, label %25, label %29, !dbg !680

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !681
  %27 = load ptr, ptr %26, align 8, !dbg !681
  %28 = icmp eq ptr %27, null, !dbg !682
  br i1 %28, label %29, label %32, !dbg !683

29:                                               ; preds = %20, %25
  %30 = add nuw nsw i64 %21, 1, !dbg !684
    #dbg_value(i64 %30, !646, !DIExpression(), !652)
  %31 = icmp eq i64 %30, %19, !dbg !673
  br i1 %31, label %35, label %20, !dbg !685, !llvm.loop !686

32:                                               ; preds = %25
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 8
    #dbg_value(ptr %27, !645, !DIExpression(), !652)
  %34 = load ptr, ptr %27, align 8, !dbg !688
  store ptr %34, ptr %33, align 8, !dbg !690
  br label %64, !dbg !691

35:                                               ; preds = %29, %15
    #dbg_value(ptr null, !645, !DIExpression(), !652)
  %36 = load ptr, ptr @sLowArena, align 8, !dbg !692
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 201326592, !dbg !694
  %38 = load ptr, ptr @sLowNext, align 8, !dbg !695
  %39 = ptrtoint ptr %37 to i64, !dbg !696
  %40 = ptrtoint ptr %38 to i64, !dbg !696
  %41 = sub i64 %39, %40, !dbg !696
  %42 = icmp ult i64 %41, %11, !dbg !697
  br i1 %42, label %43, label %45, !dbg !698

43:                                               ; preds = %35
  %44 = tail call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !699
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %44, ptr noundef @.str.16, i64 noundef %0) #18, !dbg !701
  tail call void @exit(i32 noundef 2) #19, !dbg !702
  unreachable, !dbg !702

45:                                               ; preds = %35
    #dbg_value(ptr %38, !645, !DIExpression(), !652)
  %46 = getelementptr inbounds nuw i8, ptr %38, i64 %11, !dbg !703
  store ptr %46, ptr @sLowNext, align 8, !dbg !704
  %47 = load ptr, ptr @sLowCommitted, align 8, !dbg !705
  %48 = icmp ugt ptr %46, %47, !dbg !706
  br i1 %48, label %49, label %64, !dbg !707

49:                                               ; preds = %45
  %50 = ptrtoint ptr %46 to i64, !dbg !708
  %51 = ptrtoint ptr %47 to i64, !dbg !708
  %52 = add i64 %50, 1048575, !dbg !708
  %53 = sub i64 %52, %51, !dbg !709
  %54 = and i64 %53, -1048576, !dbg !710
    #dbg_value(i64 %54, !647, !DIExpression(), !711)
  %55 = sub i64 %39, %51, !dbg !712
  %56 = tail call i64 @llvm.umin.i64(i64 %55, i64 %54), !dbg !714
    #dbg_value(i64 %56, !647, !DIExpression(), !711)
  %57 = tail call ptr @VirtualAlloc(ptr noundef %47, i64 noundef %56, i32 noundef 4096, i32 noundef 4) #17, !dbg !715
  %58 = icmp eq ptr %57, null, !dbg !717
  br i1 %58, label %59, label %61, !dbg !718

59:                                               ; preds = %49
  %60 = tail call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !719
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %60, ptr noundef @.str.17) #18, !dbg !721
  tail call void @exit(i32 noundef 2) #19, !dbg !722
  unreachable, !dbg !722

61:                                               ; preds = %49
  %62 = load ptr, ptr @sLowCommitted, align 8, !dbg !723
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 %56, !dbg !724
  store ptr %63, ptr @sLowCommitted, align 8, !dbg !725
  br label %64, !dbg !726

64:                                               ; preds = %45, %61, %32
  %65 = phi ptr [ %27, %32 ], [ %38, %61 ], [ %38, %45 ]
  %66 = tail call ptr @memset(ptr noundef %65, i32 noundef 0, i64 noundef %11) #17, !dbg !652
    #dbg_value(ptr %65, !645, !DIExpression(), !652)
  store i64 %11, ptr %65, align 8, !dbg !727
  store atomic i32 0, ptr @sLowLock release, align 4, !dbg !728
  %67 = getelementptr inbounds nuw i8, ptr %65, i64 16, !dbg !729
  ret ptr %67, !dbg !730
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_GameBigFree(i32 noundef %0) local_unnamed_addr #6 !dbg !731 {
    #dbg_value(i32 %0, !735, !DIExpression(), !736)
  %2 = load ptr, ptr @sLowArena, align 8, !dbg !737
  %3 = icmp eq ptr %2, null, !dbg !739
  br i1 %3, label %55, label %4, !dbg !740

4:                                                ; preds = %1
  %5 = ptrtoint ptr %2 to i64, !dbg !741
  %6 = trunc i64 %5 to i32, !dbg !742
  %7 = icmp uge i32 %0, %6, !dbg !743
  %8 = sub nuw i32 %0, %6
  %9 = icmp ult i32 %8, 201326592
  %10 = select i1 %7, i1 %9, i1 false, !dbg !744
  br i1 %10, label %11, label %55, !dbg !744

11:                                               ; preds = %4
    #dbg_value(i32 %0, !745, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_LLVM_convert, 64, DW_ATE_unsigned, DW_OP_stack_value), !755)
  %12 = icmp eq i32 %0, 0, !dbg !758
  br i1 %12, label %55, label %13, !dbg !759

13:                                               ; preds = %11
  %14 = zext i32 %0 to i64, !dbg !760
    #dbg_value(i64 %14, !745, !DIExpression(), !755)
  %15 = inttoptr i64 %14 to ptr, !dbg !761
    #dbg_value(ptr %15, !745, !DIExpression(), !755)
  %16 = getelementptr inbounds i8, ptr %15, i64 -16, !dbg !762
    #dbg_value(ptr %16, !750, !DIExpression(), !763)
  %17 = load i64, ptr %16, align 8, !dbg !764
    #dbg_value(i64 %17, !753, !DIExpression(), !763)
  br label %18, !dbg !765

18:                                               ; preds = %18, %13
  %19 = atomicrmw xchg ptr @sLowLock, i32 1 seq_cst, align 4, !dbg !766
  %20 = icmp eq i32 %19, 0, !dbg !767
  br i1 %20, label %21, label %18, !dbg !768

21:                                               ; preds = %18
  %22 = load i32, ptr @sLowSizes, align 4
    #dbg_value(i32 0, !754, !DIExpression(), !763)
  %23 = icmp sgt i32 %22, 0, !dbg !769
  br i1 %23, label %24, label %36, !dbg !772

24:                                               ; preds = %21
  %25 = zext nneg i32 %22 to i64, !dbg !773
  br label %26, !dbg !774

26:                                               ; preds = %31, %24
  %27 = phi i64 [ 0, %24 ], [ %32, %31 ]
    #dbg_value(i64 %27, !754, !DIExpression(), !763)
  %28 = getelementptr inbounds nuw %struct.anon, ptr @sLowList, i64 %27, !dbg !775
  %29 = load i64, ptr %28, align 16, !dbg !776
  %30 = icmp eq i64 %29, %17, !dbg !777
  br i1 %30, label %34, label %31, !dbg !778

31:                                               ; preds = %26
  %32 = add nuw nsw i64 %27, 1, !dbg !779
    #dbg_value(i64 %32, !754, !DIExpression(), !763)
  %33 = icmp eq i64 %32, %25, !dbg !773
  br i1 %33, label %36, label %26, !dbg !780, !llvm.loop !781

34:                                               ; preds = %26
  %35 = trunc nuw nsw i64 %27 to i32
  br label %36, !dbg !783

36:                                               ; preds = %31, %34, %21
  %37 = phi i32 [ 0, %21 ], [ %35, %34 ], [ %22, %31 ], !dbg !785
  %38 = icmp eq i32 %37, %22, !dbg !783
  %39 = icmp slt i32 %22, 256
  %40 = and i1 %39, %38, !dbg !786
  br i1 %40, label %41, label %46, !dbg !786

41:                                               ; preds = %36
  %42 = sext i32 %22 to i64, !dbg !787
  %43 = getelementptr inbounds %struct.anon, ptr @sLowList, i64 %42, !dbg !787
  store i64 %17, ptr %43, align 16, !dbg !789
  %44 = getelementptr inbounds nuw i8, ptr %43, i64 8, !dbg !790
  store ptr null, ptr %44, align 8, !dbg !791
  %45 = add nsw i32 %22, 1, !dbg !792
  store i32 %45, ptr @sLowSizes, align 4, !dbg !793
  br label %46, !dbg !794

46:                                               ; preds = %41, %36
  %47 = phi i32 [ %45, %41 ], [ %22, %36 ], !dbg !795
  %48 = icmp slt i32 %37, %47, !dbg !797
  br i1 %48, label %49, label %54, !dbg !798

49:                                               ; preds = %46
  %50 = zext nneg i32 %37 to i64, !dbg !799
  %51 = getelementptr inbounds nuw %struct.anon, ptr @sLowList, i64 %50, !dbg !799
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 8, !dbg !801
  %53 = load ptr, ptr %52, align 8, !dbg !802
  store ptr %53, ptr %16, align 8, !dbg !803
  store ptr %16, ptr %52, align 8, !dbg !804
  br label %54, !dbg !805

54:                                               ; preds = %49, %46
  store atomic i32 0, ptr @sLowLock release, align 4, !dbg !806
  br label %55, !dbg !807

55:                                               ; preds = %54, %11, %1, %4
  %56 = phi i32 [ 0, %1 ], [ 0, %4 ], [ 1, %11 ], [ 1, %54 ], !dbg !736
  ret i32 %56, !dbg !808
}

; Function Attrs: nofree noimplicitfloat norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_LowFree(ptr noundef %0) local_unnamed_addr #6 !dbg !746 {
    #dbg_value(ptr %0, !745, !DIExpression(), !809)
  %2 = icmp eq ptr %0, null, !dbg !810
  br i1 %2, label %43, label %3, !dbg !811

3:                                                ; preds = %1
  %4 = getelementptr inbounds i8, ptr %0, i64 -16, !dbg !812
    #dbg_value(ptr %4, !750, !DIExpression(), !813)
  %5 = load i64, ptr %4, align 8, !dbg !814
    #dbg_value(i64 %5, !753, !DIExpression(), !813)
  br label %6, !dbg !815

6:                                                ; preds = %6, %3
  %7 = atomicrmw xchg ptr @sLowLock, i32 1 seq_cst, align 4, !dbg !816
  %8 = icmp eq i32 %7, 0, !dbg !817
  br i1 %8, label %9, label %6, !dbg !818

9:                                                ; preds = %6
  %10 = load i32, ptr @sLowSizes, align 4
    #dbg_value(i32 0, !754, !DIExpression(), !813)
  %11 = icmp sgt i32 %10, 0, !dbg !819
  br i1 %11, label %12, label %24, !dbg !820

12:                                               ; preds = %9
  %13 = zext nneg i32 %10 to i64, !dbg !821
  br label %14, !dbg !822

14:                                               ; preds = %12, %19
  %15 = phi i64 [ 0, %12 ], [ %20, %19 ]
    #dbg_value(i64 %15, !754, !DIExpression(), !813)
  %16 = getelementptr inbounds nuw %struct.anon, ptr @sLowList, i64 %15, !dbg !823
  %17 = load i64, ptr %16, align 16, !dbg !824
  %18 = icmp eq i64 %17, %5, !dbg !825
  br i1 %18, label %22, label %19, !dbg !826

19:                                               ; preds = %14
  %20 = add nuw nsw i64 %15, 1, !dbg !827
    #dbg_value(i64 %20, !754, !DIExpression(), !813)
  %21 = icmp eq i64 %20, %13, !dbg !821
  br i1 %21, label %24, label %14, !dbg !828, !llvm.loop !829

22:                                               ; preds = %14
  %23 = trunc nuw nsw i64 %15 to i32
  br label %24, !dbg !831

24:                                               ; preds = %19, %22, %9
  %25 = phi i32 [ 0, %9 ], [ %23, %22 ], [ %10, %19 ], !dbg !832
  %26 = icmp eq i32 %25, %10, !dbg !831
  %27 = icmp slt i32 %10, 256
  %28 = and i1 %26, %27, !dbg !833
  br i1 %28, label %29, label %34, !dbg !833

29:                                               ; preds = %24
  %30 = sext i32 %10 to i64, !dbg !834
  %31 = getelementptr inbounds %struct.anon, ptr @sLowList, i64 %30, !dbg !834
  store i64 %5, ptr %31, align 16, !dbg !835
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 8, !dbg !836
  store ptr null, ptr %32, align 8, !dbg !837
  %33 = add nsw i32 %10, 1, !dbg !838
  store i32 %33, ptr @sLowSizes, align 4, !dbg !839
  br label %34, !dbg !840

34:                                               ; preds = %29, %24
  %35 = phi i32 [ %33, %29 ], [ %10, %24 ], !dbg !841
  %36 = icmp slt i32 %25, %35, !dbg !842
  br i1 %36, label %37, label %42, !dbg !843

37:                                               ; preds = %34
  %38 = zext nneg i32 %25 to i64, !dbg !844
  %39 = getelementptr inbounds nuw %struct.anon, ptr @sLowList, i64 %38, !dbg !844
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 8, !dbg !845
  %41 = load ptr, ptr %40, align 8, !dbg !846
  store ptr %41, ptr %4, align 8, !dbg !847
  store ptr %4, ptr %40, align 8, !dbg !848
  br label %42, !dbg !849

42:                                               ; preds = %37, %34
  store atomic i32 0, ptr @sLowLock release, align 4, !dbg !850
  br label %43, !dbg !851

43:                                               ; preds = %42, %1
  ret void, !dbg !852
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 5) i32 @Port_StateExtra(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #7 !dbg !853 {
    #dbg_value(ptr %0, !858, !DIExpression(), !862)
    #dbg_value(ptr %1, !859, !DIExpression(), !862)
    #dbg_value(i32 %2, !860, !DIExpression(), !862)
    #dbg_value(i32 0, !861, !DIExpression(), !862)
  %4 = icmp sgt i32 %2, 3, !dbg !863
  %5 = load ptr, ptr @sLowArena, align 8
  %6 = icmp ne ptr %5, null
  %7 = select i1 %4, i1 %6, i1 false, !dbg !865
  br i1 %7, label %8, label %19, !dbg !865

8:                                                ; preds = %3
  store ptr @sLowNext, ptr %0, align 8, !dbg !866
    #dbg_value(i32 1, !861, !DIExpression(), !862)
  store i64 8, ptr %1, align 8, !dbg !868
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !869
  store ptr @sLowList, ptr %9, align 8, !dbg !870
    #dbg_value(i32 2, !861, !DIExpression(), !862)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !871
  store i64 4096, ptr %10, align 8, !dbg !872
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !873
  store ptr @sLowSizes, ptr %11, align 8, !dbg !874
    #dbg_value(i32 3, !861, !DIExpression(), !862)
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !875
  store i64 4, ptr %12, align 8, !dbg !876
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !877
  store ptr %5, ptr %13, align 8, !dbg !878
  %14 = load ptr, ptr @sLowNext, align 8, !dbg !879
  %15 = ptrtoint ptr %14 to i64, !dbg !880
  %16 = ptrtoint ptr %5 to i64, !dbg !880
  %17 = sub i64 %15, %16, !dbg !881
    #dbg_value(i32 4, !861, !DIExpression(), !862)
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !882
  store i64 %17, ptr %18, align 8, !dbg !883
  br label %19, !dbg !884

19:                                               ; preds = %8, %3
  %20 = phi i32 [ 4, %8 ], [ 0, %3 ], !dbg !862
    #dbg_value(i32 %20, !861, !DIExpression(), !862)
  ret i32 %20, !dbg !885
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @Port_GameStackTop() local_unnamed_addr #8 !dbg !886 {
  %1 = load ptr, ptr @sGameStackTop, align 8, !dbg !889
  ret ptr %1, !dbg !890
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_HeapRegion(ptr noundef writeonly captures(none) initializes((0, 8)) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1) local_unnamed_addr #7 !dbg !891 {
    #dbg_value(ptr %0, !897, !DIExpression(), !899)
    #dbg_value(ptr %1, !898, !DIExpression(), !899)
  %3 = load i32, ptr @sHeapEnd, align 4, !dbg !900
  %4 = add i32 %3, -29630464, !dbg !901
  %5 = zext i32 %4 to i64, !dbg !902
  %6 = inttoptr i64 %5 to ptr, !dbg !903
  store ptr %6, ptr %0, align 8, !dbg !904
  store i32 29630464, ptr %1, align 4, !dbg !905
  ret void, !dbg !906
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @Port_MapMemory() #0 !dbg !265 {
  %1 = alloca %struct._MEMORY_BASIC_INFORMATION, align 8, !DIAssignID !907
  %2 = alloca [1024 x i8], align 16, !DIAssignID !908
    #dbg_assign(i1 poison, !909, !DIExpression(), !908, ptr %2, !DIExpression(), !959)
  %3 = alloca [1200 x i8], align 16, !DIAssignID !961
    #dbg_assign(i1 poison, !912, !DIExpression(), !961, ptr %3, !DIExpression(), !959)
  %4 = alloca [2 x ptr], align 16, !DIAssignID !962
    #dbg_assign(i1 poison, !919, !DIExpression(), !962, ptr %4, !DIExpression(), !959)
  %5 = alloca i64, align 8, !DIAssignID !963
    #dbg_assign(i1 poison, !921, !DIExpression(), !963, ptr %5, !DIExpression(), !959)
  %6 = alloca i64, align 8, !DIAssignID !964
    #dbg_assign(i1 poison, !922, !DIExpression(), !964, ptr %6, !DIExpression(), !959)
  %7 = alloca [2 x i64], align 16, !DIAssignID !965
    #dbg_assign(i1 poison, !923, !DIExpression(), !965, ptr %7, !DIExpression(), !959)
  %8 = alloca i64, align 8, !DIAssignID !966
    #dbg_assign(i1 poison, !926, !DIExpression(), !966, ptr %8, !DIExpression(), !959)
  %9 = alloca i32, align 4, !DIAssignID !967
    #dbg_assign(i1 poison, !927, !DIExpression(), !967, ptr %9, !DIExpression(), !959)
  %10 = alloca [1024 x i8], align 16, !DIAssignID !968
    #dbg_assign(i1 poison, !931, !DIExpression(), !968, ptr %10, !DIExpression(), !969)
  %11 = alloca [1200 x i8], align 16, !DIAssignID !970
    #dbg_assign(i1 poison, !937, !DIExpression(), !970, ptr %11, !DIExpression(), !969)
  %12 = alloca i32, align 4, !DIAssignID !971
    #dbg_assign(i1 poison, !940, !DIExpression(), !971, ptr %12, !DIExpression(), !972)
  %13 = alloca [6 x i32], align 16, !DIAssignID !973
    #dbg_assign(i1 poison, !942, !DIExpression(), !973, ptr %13, !DIExpression(), !972)
  %14 = alloca i16, align 2, !DIAssignID !974
    #dbg_assign(i1 poison, !946, !DIExpression(), !974, ptr %14, !DIExpression(), !972)
  %15 = alloca i16, align 2, !DIAssignID !975
    #dbg_assign(i1 poison, !948, !DIExpression(), !975, ptr %15, !DIExpression(), !972)
  %16 = alloca [4 x i32], align 16, !DIAssignID !976
  %17 = alloca i32, align 4, !DIAssignID !977
    #dbg_assign(i1 poison, !272, !DIExpression(), !977, ptr %17, !DIExpression(), !978)
  %18 = tail call ptr @GetModuleHandleA(ptr noundef null) #17, !dbg !979
  %19 = icmp eq ptr %18, inttoptr (i64 536870912 to ptr), !dbg !980
  br i1 %19, label %30, label %20, !dbg !981

20:                                               ; preds = %0
  %21 = tail call ptr @GetStdHandle(i32 noundef -12) #17, !dbg !982
    #dbg_value(ptr %21, !269, !DIExpression(), !978)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #16, !dbg !983
  %22 = ptrtoint ptr %21 to i64, !dbg !984
  %23 = add i64 %22, -1, !dbg !984
  %24 = icmp ult i64 %23, -2, !dbg !984
  br i1 %24, label %25, label %27, !dbg !984

25:                                               ; preds = %20
  %26 = call i32 @WriteFile(ptr noundef nonnull %21, ptr noundef nonnull @Port_MapMemory.msg, i32 noundef 268, ptr noundef nonnull %17, ptr noundef null) #17, !dbg !986
  br label %29, !dbg !988

27:                                               ; preds = %20
  %28 = tail call i32 @MessageBoxA(ptr noundef null, ptr noundef nonnull @Port_MapMemory.msg, ptr noundef nonnull @.str.8, i32 noundef 16) #17, !dbg !989
  br label %29

29:                                               ; preds = %27, %25
  call void @ExitProcess(i32 noundef 4) #19, !dbg !991
  unreachable, !dbg !991

30:                                               ; preds = %0
  store volatile ptr @.str.9, ptr @gPortStage, align 8, !dbg !992
    #dbg_assign(i1 poison, !949, !DIExpression(), !976, ptr %16, !DIExpression(), !993)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #16, !dbg !994
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #16, !dbg !994
  %31 = tail call ptr @getenv(ptr noundef nonnull @.str.18) #17, !dbg !995
  %32 = icmp eq ptr %31, null, !dbg !996
  br i1 %32, label %35, label %33, !dbg !997

33:                                               ; preds = %30
  %34 = tail call ptr @getenv(ptr noundef nonnull @.str.18) #17, !dbg !998
  br label %35, !dbg !995

35:                                               ; preds = %33, %30
  %36 = phi ptr [ %34, %33 ], [ @.str.19, %30 ], !dbg !999
    #dbg_value(ptr %36, !916, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !1000
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %4, i8 0, i64 16, i1 false), !dbg !1001, !DIAssignID !1002
    #dbg_assign(i8 0, !919, !DIExpression(), !1002, ptr %4, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #16, !dbg !1003
  store i64 0, ptr %5, align 8, !dbg !1004, !DIAssignID !1005
    #dbg_assign(i64 0, !921, !DIExpression(), !1005, ptr %5, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #16, !dbg !1003
  store i64 0, ptr %6, align 8, !dbg !1006, !DIAssignID !1007
    #dbg_assign(i64 0, !922, !DIExpression(), !1007, ptr %6, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #16, !dbg !1003
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %7, i8 0, i64 16, i1 false), !dbg !1008, !DIAssignID !1009
    #dbg_assign(i8 0, !923, !DIExpression(), !1009, ptr %7, !DIExpression(), !959)
    #dbg_value(i64 -3750763034362895579, !925, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #16, !dbg !1010
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #16, !dbg !1011
  %37 = call i32 @GetModuleFileNameA(ptr noundef null, ptr noundef nonnull %2, i32 noundef 1023) #17, !dbg !1012
    #dbg_value(i32 %37, !930, !DIExpression(), !959)
  %38 = add i32 %37, -1023, !dbg !1013
  %39 = icmp ult i32 %38, -1022, !dbg !1013
  br i1 %39, label %291, label %40, !dbg !1013

40:                                               ; preds = %35
  %41 = zext nneg i32 %37 to i64, !dbg !1015
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 %41, !dbg !1015
  store i8 0, ptr %42, align 1, !dbg !1016
  %43 = load volatile i32, ptr @gPortDataStripped, align 4, !dbg !1017
  %44 = icmp eq i32 %43, 1, !dbg !1018
  br i1 %44, label %45, label %69, !dbg !1019

45:                                               ; preds = %40
  %46 = call ptr @getenv(ptr noundef nonnull @.str.18) #17, !dbg !1020
  %47 = icmp eq ptr %46, null, !dbg !1021
  br i1 %47, label %48, label %69, !dbg !1022

48:                                               ; preds = %45
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #16, !dbg !1023
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #16, !dbg !1023
  %49 = call ptr @fopen(ptr noundef nonnull @.str.20, ptr noundef nonnull @.str.21) #17, !dbg !1024
    #dbg_value(ptr %49, !939, !DIExpression(), !969)
  %50 = icmp eq ptr %49, null, !dbg !1025
  br i1 %50, label %53, label %51, !dbg !1027

51:                                               ; preds = %48
  %52 = call i32 @fclose(ptr noundef nonnull %49) #17, !dbg !1028
  br label %68, !dbg !1030

53:                                               ; preds = %48
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %10, i64 noundef 1024, ptr noundef @.str.22, ptr noundef nonnull %2) #18, !dbg !1031
  %54 = call ptr @strrchr(ptr noundef nonnull %10, i32 noundef 47) #17, !dbg !1033
    #dbg_value(ptr %54, !938, !DIExpression(), !969)
  %55 = call ptr @strrchr(ptr noundef nonnull %10, i32 noundef 92) #17, !dbg !1034
  %56 = icmp ugt ptr %55, %54, !dbg !1036
  br i1 %56, label %57, label %59, !dbg !1037

57:                                               ; preds = %53
  %58 = call ptr @strrchr(ptr noundef nonnull %10, i32 noundef 92) #17, !dbg !1038
    #dbg_value(ptr %58, !938, !DIExpression(), !969)
  br label %59, !dbg !1040

59:                                               ; preds = %57, %53
  %60 = phi ptr [ %58, %57 ], [ %54, %53 ], !dbg !1041
    #dbg_value(ptr %60, !938, !DIExpression(), !969)
  %61 = icmp eq ptr %60, null, !dbg !1042
  br i1 %61, label %68, label %62, !dbg !1044

62:                                               ; preds = %59
  store i8 0, ptr %60, align 1, !dbg !1045
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %11, i64 noundef 1200, ptr noundef @.str.23, ptr noundef nonnull %10) #18, !dbg !1047
  %63 = call ptr @fopen(ptr noundef nonnull %11, ptr noundef nonnull @.str.21) #17, !dbg !1048
    #dbg_value(ptr %63, !939, !DIExpression(), !969)
  %64 = icmp eq ptr %63, null, !dbg !1049
  br i1 %64, label %68, label %65, !dbg !1051

65:                                               ; preds = %62
  %66 = call i32 @fclose(ptr noundef nonnull %63) #17, !dbg !1052
  %67 = call i32 @chdir(ptr noundef nonnull %10) #17, !dbg !1054
  br label %68, !dbg !1056

68:                                               ; preds = %65, %62, %59, %51
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #16, !dbg !1057
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #16, !dbg !1057
  br label %69, !dbg !1058

69:                                               ; preds = %68, %45, %40
  %70 = icmp samesign ugt i32 %37, 4, !dbg !1059
  br i1 %70, label %71, label %79, !dbg !1061

71:                                               ; preds = %69
  %72 = getelementptr inbounds i8, ptr %42, i64 -4, !dbg !1062
  %73 = call i32 @strcmp(ptr noundef nonnull %72, ptr noundef nonnull @.str.24) #17, !dbg !1063
  %74 = icmp eq i32 %73, 0, !dbg !1064
  br i1 %74, label %78, label %75, !dbg !1065

75:                                               ; preds = %71
  %76 = call i32 @strcmp(ptr noundef nonnull %72, ptr noundef nonnull @.str.25) #17, !dbg !1066
  %77 = icmp eq i32 %76, 0, !dbg !1067
  br i1 %77, label %78, label %79, !dbg !1068

78:                                               ; preds = %75, %71
  store i8 0, ptr %72, align 1, !dbg !1069
  br label %79, !dbg !1071

79:                                               ; preds = %78, %75, %69
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 noundef 1200, ptr noundef @.str.26, ptr noundef nonnull %2) #18, !dbg !1072
  %80 = call fastcc ptr @read_file(ptr noundef %3, ptr noundef %5) #18, !dbg !1073
    #dbg_value(ptr %80, !917, !DIExpression(), !959)
  %81 = icmp eq ptr %80, null, !dbg !1074
  br i1 %81, label %82, label %87, !dbg !1076

82:                                               ; preds = %79
  %83 = load volatile i32, ptr @gPortDataStripped, align 4, !dbg !1077
  %84 = icmp eq i32 %83, 1, !dbg !1080
  br i1 %84, label %85, label %291, !dbg !1081

85:                                               ; preds = %82
    #dbg_value(ptr @.str.27, !1082, !DIExpression(), !1088)
    #dbg_value(ptr %3, !1087, !DIExpression(), !1088)
  %86 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1091
  call void (ptr, ptr, ...) @fprintf(ptr noundef %86, ptr noundef @.str.37, ptr noundef nonnull @.str.27, ptr noundef nonnull @.str.38, ptr noundef nonnull %3) #18, !dbg !1092
  call void @exit(i32 noundef 2) #19, !dbg !1093
  unreachable, !dbg !1093

87:                                               ; preds = %79
  %88 = load i64, ptr %5, align 8, !dbg !1094
  %89 = icmp ult i64 %88, 16, !dbg !1096
  br i1 %89, label %93, label %90, !dbg !1097

90:                                               ; preds = %87
  %91 = call i32 @memcmp(ptr noundef nonnull %80, ptr noundef nonnull @.str.28, i64 noundef 4) #17, !dbg !1098
  %92 = icmp eq i32 %91, 0, !dbg !1099
  br i1 %92, label %95, label %93, !dbg !1100

93:                                               ; preds = %90, %87
    #dbg_value(ptr @.str.29, !1082, !DIExpression(), !1101)
    #dbg_value(ptr %3, !1087, !DIExpression(), !1101)
  %94 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1104
  call void (ptr, ptr, ...) @fprintf(ptr noundef %94, ptr noundef @.str.37, ptr noundef nonnull @.str.29, ptr noundef nonnull @.str.38, ptr noundef nonnull %3) #18, !dbg !1105
  call void @exit(i32 noundef 2) #19, !dbg !1106
  unreachable, !dbg !1106

95:                                               ; preds = %90
  %96 = getelementptr inbounds nuw i8, ptr %80, i64 4, !dbg !1107
  %97 = call ptr @memcpy(ptr noundef nonnull %9, ptr noundef nonnull %96, i64 noundef 4) #17, !dbg !1108
  %98 = getelementptr inbounds nuw i8, ptr %80, i64 8, !dbg !1109
  %99 = call ptr @memcpy(ptr noundef nonnull %8, ptr noundef nonnull %98, i64 noundef 8) #17, !dbg !1110
  %100 = load i32, ptr %9, align 4, !dbg !1111
  %101 = zext i32 %100 to i64, !dbg !1113
  %102 = shl nuw nsw i64 %101, 4, !dbg !1114
  %103 = add nuw nsw i64 %102, 16, !dbg !1115
  %104 = icmp ult i64 %88, %103, !dbg !1116
  br i1 %104, label %105, label %107, !dbg !1117

105:                                              ; preds = %95
    #dbg_value(ptr @.str.29, !1082, !DIExpression(), !1118)
    #dbg_value(ptr %3, !1087, !DIExpression(), !1118)
  %106 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1121
  call void (ptr, ptr, ...) @fprintf(ptr noundef %106, ptr noundef @.str.37, ptr noundef nonnull @.str.29, ptr noundef nonnull @.str.38, ptr noundef nonnull %3) #18, !dbg !1122
  call void @exit(i32 noundef 2) #19, !dbg !1123
  unreachable, !dbg !1123

107:                                              ; preds = %95
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 noundef 1200, ptr noundef @.str.30, ptr noundef %36) #18, !dbg !1124
  %108 = call fastcc ptr @read_file(ptr noundef %3, ptr noundef %6) #18, !dbg !1125
    #dbg_value(ptr %108, !918, !DIExpression(), !959)
  %109 = icmp eq ptr %108, null, !dbg !1126
  %110 = load i64, ptr %6, align 8
  %111 = icmp ult i64 %110, 52
  %112 = select i1 %109, i1 true, i1 %111, !dbg !1128
  br i1 %112, label %116, label %113, !dbg !1128

113:                                              ; preds = %107
  %114 = call i32 @memcmp(ptr noundef nonnull %108, ptr noundef nonnull @.str.31, i64 noundef 4) #17, !dbg !1129
  %115 = icmp eq i32 %114, 0, !dbg !1130
  br i1 %115, label %118, label %116, !dbg !1131

116:                                              ; preds = %113, %107
    #dbg_value(ptr @.str.32, !1082, !DIExpression(), !1132)
    #dbg_value(ptr %3, !1087, !DIExpression(), !1132)
  %117 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1135
  call void (ptr, ptr, ...) @fprintf(ptr noundef %117, ptr noundef @.str.37, ptr noundef nonnull @.str.32, ptr noundef nonnull @.str.38, ptr noundef nonnull %3) #18, !dbg !1136
  call void @exit(i32 noundef 2) #19, !dbg !1137
  unreachable, !dbg !1137

118:                                              ; preds = %113
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #16, !dbg !1138
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #16, !dbg !1138
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #16, !dbg !1139
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #16, !dbg !1139
  %119 = getelementptr inbounds nuw i8, ptr %108, i64 32, !dbg !1140
  %120 = call ptr @memcpy(ptr noundef nonnull %12, ptr noundef nonnull %119, i64 noundef 4) #17, !dbg !1141
  %121 = getelementptr inbounds nuw i8, ptr %108, i64 46, !dbg !1142
  %122 = call ptr @memcpy(ptr noundef nonnull %14, ptr noundef nonnull %121, i64 noundef 2) #17, !dbg !1143
  %123 = getelementptr inbounds nuw i8, ptr %108, i64 48, !dbg !1144
  %124 = call ptr @memcpy(ptr noundef nonnull %15, ptr noundef nonnull %123, i64 noundef 2) #17, !dbg !1145
  store i64 2093440, ptr %7, align 16, !dbg !1146, !DIAssignID !1147
    #dbg_assign(i64 2093440, !923, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1147, ptr %7, !DIExpression(), !959)
  %125 = call ptr @calloc(i64 noundef 1, i64 noundef 2093440) #17, !dbg !1148
  store ptr %125, ptr %4, align 16, !dbg !1149, !DIAssignID !1150
    #dbg_assign(ptr %125, !919, !DIExpression(DW_OP_LLVM_fragment, 0, 64), !1150, ptr %4, !DIExpression(), !959)
    #dbg_value(i32 0, !928, !DIExpression(), !959)
  %126 = load i16, ptr %15, align 2, !dbg !1151
  %127 = icmp eq i16 %126, 0, !dbg !1154
  br i1 %127, label %180, label %128, !dbg !1155

128:                                              ; preds = %118
  %129 = getelementptr inbounds nuw i8, ptr %13, i64 8
  %130 = getelementptr inbounds nuw i8, ptr %13, i64 4
  %131 = getelementptr inbounds nuw i8, ptr %13, i64 20
  %132 = getelementptr inbounds nuw i8, ptr %13, i64 12
  %133 = getelementptr inbounds nuw i8, ptr %13, i64 16
  br label %134, !dbg !1155

134:                                              ; preds = %176, %128
  %135 = phi i64 [ 0, %128 ], [ %138, %176 ]
    #dbg_value(i64 %135, !928, !DIExpression(), !959)
  %136 = load i32, ptr %12, align 4, !dbg !1156
  %137 = zext i32 %136 to i64, !dbg !1157
  %138 = add nuw nsw i64 %135, 1, !dbg !1158
  %139 = load i16, ptr %14, align 2, !dbg !1159
  %140 = zext i16 %139 to i64, !dbg !1159
  %141 = mul nuw nsw i64 %138, %140, !dbg !1160
  %142 = add nuw nsw i64 %141, %137, !dbg !1161
  %143 = icmp ugt i64 %142, %110, !dbg !1162
  br i1 %143, label %180, label %144, !dbg !1163

144:                                              ; preds = %134
  %145 = getelementptr inbounds nuw i8, ptr %108, i64 %137, !dbg !1164
  %146 = mul nuw nsw i64 %135, %140, !dbg !1166
  %147 = getelementptr inbounds nuw i8, ptr %145, i64 %146, !dbg !1167
  %148 = call ptr @memcpy(ptr noundef nonnull %13, ptr noundef nonnull %147, i64 noundef 24) #17, !dbg !1168
  %149 = load i32, ptr %129, align 8, !dbg !1169
  %150 = and i32 %149, 2, !dbg !1171
  %151 = icmp ne i32 %150, 0, !dbg !1172
  %152 = load i32, ptr %130, align 4
  %153 = icmp ne i32 %152, 8
  %154 = select i1 %151, i1 %153, i1 false, !dbg !1173
  %155 = load i32, ptr %131, align 4
  %156 = icmp ne i32 %155, 0
  %157 = select i1 %154, i1 %156, i1 false, !dbg !1173
  %158 = load i32, ptr %132, align 4
  %159 = icmp ugt i32 %158, 1048575
  %160 = select i1 %157, i1 %159, i1 false, !dbg !1173
  %161 = add i32 %158, %155
  %162 = icmp ult i32 %161, 3142017
  %163 = select i1 %160, i1 %162, i1 false, !dbg !1173
  br i1 %163, label %164, label %176, !dbg !1173

164:                                              ; preds = %144
  %165 = load i32, ptr %133, align 16, !dbg !1174
  %166 = zext i32 %165 to i64, !dbg !1175
  %167 = zext i32 %155 to i64, !dbg !1176
  %168 = add nuw nsw i64 %166, %167, !dbg !1177
  %169 = icmp ugt i64 %168, %110, !dbg !1178
  br i1 %169, label %176, label %170, !dbg !1179

170:                                              ; preds = %164
  %171 = add i32 %158, -1048576, !dbg !1180
  %172 = zext i32 %171 to i64, !dbg !1182
  %173 = getelementptr inbounds nuw i8, ptr %125, i64 %172, !dbg !1182
  %174 = getelementptr inbounds nuw i8, ptr %108, i64 %166, !dbg !1183
  %175 = call ptr @memcpy(ptr noundef %173, ptr noundef nonnull %174, i64 noundef %167) #17, !dbg !1184
  br label %176, !dbg !1185

176:                                              ; preds = %170, %164, %144
    #dbg_value(i64 %138, !928, !DIExpression(), !959)
  %177 = load i16, ptr %15, align 2, !dbg !1151
  %178 = zext i16 %177 to i64, !dbg !1186
  %179 = icmp samesign ult i64 %138, %178, !dbg !1186
  br i1 %179, label %134, label %180, !dbg !1187, !llvm.loop !1188

180:                                              ; preds = %176, %134, %118
  call void @free(ptr noundef nonnull %108) #17, !dbg !1191
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #16, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #16, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #16, !dbg !1192
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #16, !dbg !1192
  call void (ptr, i64, ptr, ...) @snprintf(ptr noundef %3, i64 noundef 1200, ptr noundef @.str.33, ptr noundef %36) #18, !dbg !1193
  %181 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !1194
  %182 = call fastcc ptr @read_file(ptr noundef %3, ptr noundef %181) #18, !dbg !1195
  %183 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !1196
  store ptr %182, ptr %183, align 8, !dbg !1197, !DIAssignID !1198
    #dbg_assign(ptr %182, !919, !DIExpression(DW_OP_LLVM_fragment, 64, 64), !1198, ptr %183, !DIExpression(), !959)
  %184 = icmp eq ptr %182, null, !dbg !1199
  br i1 %184, label %193, label %185, !dbg !1201

185:                                              ; preds = %180
    #dbg_value(i64 -3750763034362895579, !925, !DIExpression(), !959)
    #dbg_value(i32 0, !928, !DIExpression(), !959)
  %186 = load i32, ptr %9, align 4, !dbg !1202
  %187 = icmp eq i32 %186, 0, !dbg !1203
  br i1 %187, label %285, label %188, !dbg !1204

188:                                              ; preds = %185
  %189 = getelementptr inbounds nuw i8, ptr %80, i64 16
  %190 = getelementptr inbounds nuw i8, ptr %16, i64 4
  %191 = getelementptr inbounds nuw i8, ptr %16, i64 8
  %192 = getelementptr inbounds nuw i8, ptr %16, i64 12
  br label %195, !dbg !1204

193:                                              ; preds = %180
    #dbg_value(ptr @.str.34, !1082, !DIExpression(), !1205)
    #dbg_value(ptr %3, !1087, !DIExpression(), !1205)
  %194 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1208
  call void (ptr, ptr, ...) @fprintf(ptr noundef %194, ptr noundef @.str.37, ptr noundef nonnull @.str.34, ptr noundef nonnull @.str.38, ptr noundef nonnull %3) #18, !dbg !1209
  call void @exit(i32 noundef 2) #19, !dbg !1210
  unreachable, !dbg !1210

195:                                              ; preds = %279, %188
  %196 = phi i64 [ 0, %188 ], [ %281, %279 ]
  %197 = phi i64 [ -3750763034362895579, %188 ], [ %280, %279 ]
    #dbg_value(i64 %197, !925, !DIExpression(), !959)
    #dbg_value(i64 %196, !928, !DIExpression(), !959)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #16, !dbg !1211
  %198 = shl nuw nsw i64 %196, 4, !dbg !1212
  %199 = getelementptr inbounds nuw i8, ptr %189, i64 %198, !dbg !1213
  %200 = call ptr @memcpy(ptr noundef nonnull %16, ptr noundef nonnull %199, i64 noundef 16) #17, !dbg !1214
  %201 = load i32, ptr %190, align 4, !dbg !1215
  %202 = icmp ugt i32 %201, 1, !dbg !1217
  br i1 %202, label %213, label %203, !dbg !1218

203:                                              ; preds = %195
  %204 = load i32, ptr %191, align 8, !dbg !1219
  %205 = zext i32 %204 to i64, !dbg !1220
  %206 = load i32, ptr %192, align 4, !dbg !1221
  %207 = zext i32 %206 to i64, !dbg !1221
  %208 = add nuw nsw i64 %207, %205, !dbg !1222
  %209 = zext nneg i32 %201 to i64, !dbg !1223
  %210 = getelementptr inbounds nuw i64, ptr %7, i64 %209, !dbg !1223
  %211 = load i64, ptr %210, align 8, !dbg !1223
  %212 = icmp ugt i64 %208, %211, !dbg !1224
  br i1 %212, label %213, label %215, !dbg !1225

213:                                              ; preds = %203, %195
    #dbg_value(ptr @.str.35, !1082, !DIExpression(), !1226)
    #dbg_value(ptr null, !1087, !DIExpression(), !1226)
  %214 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1229
  call void (ptr, ptr, ...) @fprintf(ptr noundef %214, ptr noundef @.str.37, ptr noundef nonnull @.str.35, ptr noundef nonnull @.str.39, ptr noundef nonnull @.str.39) #18, !dbg !1230
  call void @exit(i32 noundef 2) #19, !dbg !1231
  unreachable, !dbg !1231

215:                                              ; preds = %203
  %216 = getelementptr inbounds nuw ptr, ptr %4, i64 %209, !dbg !1232
  %217 = load ptr, ptr %216, align 8, !dbg !1232
  %218 = getelementptr inbounds nuw i8, ptr %217, i64 %205, !dbg !1233
    #dbg_value(ptr %218, !956, !DIExpression(), !993)
  %219 = load i32, ptr %16, align 16, !dbg !1234
  %220 = zext i32 %219 to i64, !dbg !1235
  %221 = inttoptr i64 %220 to ptr, !dbg !1236
  %222 = call ptr @memcpy(ptr noundef %221, ptr noundef %218, i64 noundef %207) #17, !dbg !1237
    #dbg_value(i32 0, !929, !DIExpression(), !959)
  %223 = load i32, ptr %192, align 4
    #dbg_value(i64 %197, !925, !DIExpression(), !959)
  %224 = icmp eq i32 %223, 0, !dbg !1238
  br i1 %224, label %279, label %225, !dbg !1241

225:                                              ; preds = %215
  %226 = zext i32 %223 to i64, !dbg !1242
  %227 = and i64 %226, 3, !dbg !1243
  %228 = icmp ult i32 %223, 4, !dbg !1243
  br i1 %228, label %263, label %229, !dbg !1243

229:                                              ; preds = %225
  %230 = and i64 %226, 4294967292, !dbg !1243
  br label %231, !dbg !1243

231:                                              ; preds = %231, %229
  %232 = phi i64 [ 0, %229 ], [ %258, %231 ]
  %233 = phi i64 [ %197, %229 ], [ %257, %231 ]
  %234 = phi i64 [ 0, %229 ], [ %259, %231 ]
    #dbg_value(i64 %233, !925, !DIExpression(), !959)
    #dbg_value(i64 %232, !929, !DIExpression(), !959)
  %235 = getelementptr inbounds nuw i8, ptr %218, i64 %232, !dbg !1244
  %236 = load i8, ptr %235, align 1, !dbg !1244
  %237 = zext i8 %236 to i64, !dbg !1244
  %238 = xor i64 %233, %237, !dbg !1246
  %239 = mul i64 %238, 1099511628211, !dbg !1247
    #dbg_value(i64 %239, !925, !DIExpression(), !959)
    #dbg_value(i64 %232, !929, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !959)
  %240 = getelementptr inbounds nuw i8, ptr %218, i64 %232, !dbg !1244
  %241 = getelementptr inbounds nuw i8, ptr %240, i64 1, !dbg !1244
  %242 = load i8, ptr %241, align 1, !dbg !1244
  %243 = zext i8 %242 to i64, !dbg !1244
  %244 = xor i64 %239, %243, !dbg !1246
  %245 = mul i64 %244, 1099511628211, !dbg !1248
    #dbg_value(i64 %245, !925, !DIExpression(), !959)
    #dbg_value(i64 %232, !929, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !959)
  %246 = getelementptr inbounds nuw i8, ptr %218, i64 %232, !dbg !1244
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 2, !dbg !1244
  %248 = load i8, ptr %247, align 1, !dbg !1244
  %249 = zext i8 %248 to i64, !dbg !1244
  %250 = xor i64 %245, %249, !dbg !1246
  %251 = mul i64 %250, 1099511628211, !dbg !1249
    #dbg_value(i64 %251, !925, !DIExpression(), !959)
    #dbg_value(i64 %232, !929, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !959)
  %252 = getelementptr inbounds nuw i8, ptr %218, i64 %232, !dbg !1244
  %253 = getelementptr inbounds nuw i8, ptr %252, i64 3, !dbg !1244
  %254 = load i8, ptr %253, align 1, !dbg !1244
  %255 = zext i8 %254 to i64, !dbg !1244
  %256 = xor i64 %251, %255, !dbg !1246
  %257 = mul i64 %256, 1099511628211, !dbg !1250
    #dbg_value(i64 %257, !925, !DIExpression(), !959)
  %258 = add nuw nsw i64 %232, 4, !dbg !1251
    #dbg_value(i64 %258, !929, !DIExpression(), !959)
  %259 = add i64 %234, 4, !dbg !1252
  %260 = icmp eq i64 %259, %230, !dbg !1252
  br i1 %260, label %261, label %231, !dbg !1252, !llvm.loop !1253

261:                                              ; preds = %231
  %262 = icmp eq i64 %227, 0, !dbg !1243
  br i1 %262, label %279, label %263, !dbg !1243

263:                                              ; preds = %261, %225
  %264 = phi i64 [ 0, %225 ], [ %258, %261 ]
  %265 = phi i64 [ %197, %225 ], [ %257, %261 ]
  %266 = icmp ne i64 %227, 0, !dbg !1255
  call void @llvm.assume(i1 %266), !dbg !1255
  br label %267, !dbg !1255

267:                                              ; preds = %267, %263
  %268 = phi i64 [ %264, %263 ], [ %276, %267 ]
  %269 = phi i64 [ %265, %263 ], [ %275, %267 ]
  %270 = phi i64 [ 0, %263 ], [ %277, %267 ]
    #dbg_value(i64 %269, !925, !DIExpression(), !959)
    #dbg_value(i64 %268, !929, !DIExpression(), !959)
  %271 = getelementptr inbounds nuw i8, ptr %218, i64 %268, !dbg !1244
  %272 = load i8, ptr %271, align 1, !dbg !1244
  %273 = zext i8 %272 to i64, !dbg !1244
  %274 = xor i64 %269, %273, !dbg !1246
  %275 = mul i64 %274, 1099511628211, !dbg !1256
    #dbg_value(i64 %275, !925, !DIExpression(), !959)
  %276 = add nuw nsw i64 %268, 1, !dbg !1257
    #dbg_value(i64 %276, !929, !DIExpression(), !959)
  %277 = add i64 %270, 1, !dbg !1258
  %278 = icmp eq i64 %277, %227, !dbg !1258
  br i1 %278, label %279, label %267, !dbg !1258, !llvm.loop !1259

279:                                              ; preds = %261, %267, %215
  %280 = phi i64 [ %197, %215 ], [ %257, %261 ], [ %275, %267 ], !dbg !959
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #16, !dbg !1261
  %281 = add nuw nsw i64 %196, 1, !dbg !1262
    #dbg_value(i64 %280, !925, !DIExpression(), !959)
    #dbg_value(i64 %281, !928, !DIExpression(), !959)
  %282 = load i32, ptr %9, align 4, !dbg !1202
  %283 = zext i32 %282 to i64, !dbg !1263
  %284 = icmp samesign ult i64 %281, %283, !dbg !1263
  br i1 %284, label %195, label %285, !dbg !1264, !llvm.loop !1265

285:                                              ; preds = %279, %185
  %286 = phi i64 [ -3750763034362895579, %185 ], [ %280, %279 ], !dbg !1268
  call void @free(ptr noundef %125) #17, !dbg !1269
  call void @free(ptr noundef nonnull %182) #17, !dbg !1270
  call void @free(ptr noundef nonnull %80) #17, !dbg !1271
  %287 = load i64, ptr %8, align 8, !dbg !1272
  %288 = icmp eq i64 %286, %287, !dbg !1274
  br i1 %288, label %291, label %289, !dbg !1275

289:                                              ; preds = %285
    #dbg_value(ptr @.str.36, !1082, !DIExpression(), !1276)
    #dbg_value(ptr null, !1087, !DIExpression(), !1276)
  %290 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1279
  call void (ptr, ptr, ...) @fprintf(ptr noundef %290, ptr noundef @.str.37, ptr noundef nonnull @.str.36, ptr noundef nonnull @.str.39, ptr noundef nonnull @.str.39) #18, !dbg !1280
  call void @exit(i32 noundef 2) #19, !dbg !1281
  unreachable, !dbg !1281

291:                                              ; preds = %35, %82, %285
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #16, !dbg !1282
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #16, !dbg !1282
  store volatile ptr @.str.10, ptr @gPortStage, align 8, !dbg !1283
  call fastcc void @low_region_take() #18, !dbg !1284
    #dbg_value(i32 3866624, !1285, !DIExpression(), !1289)
  %292 = call ptr @VirtualAlloc(ptr noundef nonnull inttoptr (i64 3866624 to ptr), i64 noundef 29687808, i32 noundef 2109440, i32 noundef 4) #17, !dbg !1291
    #dbg_value(ptr %292, !1288, !DIExpression(), !1289)
  %293 = icmp eq ptr %292, null, !dbg !1292
  br i1 %293, label %294, label %332, !dbg !1294

294:                                              ; preds = %291
    #dbg_assign(i1 poison, !497, !DIExpression(), !907, ptr %1, !DIExpression(), !1295)
    #dbg_value(i64 29630464, !502, !DIExpression(), !1295)
    #dbg_value(i64 805306368, !503, !DIExpression(), !1295)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !1297
    #dbg_value(i64 29687808, !502, !DIExpression(), !1295)
  %295 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %296 = getelementptr inbounds nuw i8, ptr %1, i64 32
  br label %297, !dbg !1298

297:                                              ; preds = %320, %294
  %298 = phi i64 [ 805306368, %294 ], [ %323, %320 ]
    #dbg_value(i64 %298, !503, !DIExpression(), !1295)
  %299 = inttoptr i64 %298 to ptr, !dbg !1299
  %300 = call i64 @VirtualQuery(ptr noundef %299, ptr noundef nonnull %1, i64 noundef 48) #17, !dbg !1300
  %301 = icmp eq i64 %300, 0, !dbg !1301
  br i1 %301, label %325, label %302, !dbg !1302

302:                                              ; preds = %297
  %303 = load ptr, ptr %1, align 8, !dbg !1303
  %304 = ptrtoint ptr %303 to i64, !dbg !1304
  %305 = add i64 %304, 65535, !dbg !1305
  %306 = and i64 %305, -65536, !dbg !1306
    #dbg_value(i64 %306, !504, !DIExpression(), !1307)
  %307 = load i64, ptr %295, align 8, !dbg !1308
  %308 = add i64 %307, %304, !dbg !1309
    #dbg_value(i64 %308, !506, !DIExpression(), !1307)
  %309 = load i32, ptr %296, align 8, !dbg !1310
  %310 = icmp eq i32 %309, 65536, !dbg !1311
  br i1 %310, label %311, label %320, !dbg !1312

311:                                              ; preds = %302
  %312 = add i64 %306, 29687808, !dbg !1313
  %313 = icmp ule i64 %312, %308, !dbg !1314
  %314 = icmp ult i64 %312, 2130706433
  %315 = and i1 %313, %314, !dbg !1315
  br i1 %315, label %316, label %320, !dbg !1315

316:                                              ; preds = %311
  %317 = inttoptr i64 %306 to ptr, !dbg !1316
  %318 = call ptr @VirtualAlloc(ptr noundef %317, i64 noundef 29687808, i32 noundef 2109440, i32 noundef 4) #17, !dbg !1317
    #dbg_value(ptr %318, !507, !DIExpression(), !1318)
  %319 = icmp eq ptr %318, null, !dbg !1319
  br i1 %319, label %320, label %327

320:                                              ; preds = %316, %311, %302
  %321 = icmp ugt i64 %308, %298, !dbg !1320
  %322 = add nuw nsw i64 %298, 65536, !dbg !1321
  %323 = select i1 %321, i64 %308, i64 %322, !dbg !1321
    #dbg_value(i64 %323, !503, !DIExpression(), !1295)
  %324 = icmp ult i64 %323, 2130706432, !dbg !1322
  br i1 %324, label %297, label %325, !dbg !1323

325:                                              ; preds = %320, %297
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !1324
    #dbg_value(ptr null, !1288, !DIExpression(), !1289)
  %326 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1325
  call void (ptr, ptr, ...) @fprintf(ptr noundef %326, ptr noundef @.str.40, i32 noundef 28) #18, !dbg !1328
  call void @exit(i32 noundef 2) #19, !dbg !1329
  unreachable, !dbg !1329

327:                                              ; preds = %316
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !1324
    #dbg_value(ptr %318, !1288, !DIExpression(), !1289)
  %328 = ptrtoint ptr %318 to i64, !dbg !1330
  %329 = trunc i64 %328 to i32, !dbg !1331
  %330 = add i32 %329, 1840, !dbg !1332
  store i32 %330, ptr @sHeapNext, align 4, !dbg !1333
  %331 = add i32 %329, 29630464, !dbg !1334
  store i32 %331, ptr @sHeapEnd, align 4, !dbg !1335
  br label %332, !dbg !1336

332:                                              ; preds = %291, %327
    #dbg_value(i32 268435456, !1337, !DIExpression(), !1345)
    #dbg_value(i32 65536, !1342, !DIExpression(), !1345)
    #dbg_value(ptr @.str.11, !1343, !DIExpression(), !1345)
    #dbg_value(i32 268435456, !1344, !DIExpression(), !1345)
  %333 = call ptr @VirtualAlloc(ptr noundef nonnull inttoptr (i64 268435456 to ptr), i64 noundef 65536, i32 noundef 12288, i32 noundef 4) #17, !dbg !1347
  %334 = icmp eq ptr %333, inttoptr (i64 268435456 to ptr), !dbg !1349
  br i1 %334, label %338, label %335, !dbg !1350

335:                                              ; preds = %332
  %336 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1351
  %337 = call i32 @GetLastError() #17, !dbg !1353
  call void (ptr, ptr, ...) @fprintf(ptr noundef %336, ptr noundef @.str.41, ptr noundef nonnull @.str.11, i32 noundef 268435456, i32 noundef %337) #18, !dbg !1354
  call void @exit(i32 noundef 2) #19, !dbg !1355
  unreachable, !dbg !1355

338:                                              ; preds = %332
    #dbg_value(i32 301989888, !1337, !DIExpression(), !1356)
    #dbg_value(i32 8192, !1342, !DIExpression(), !1356)
    #dbg_value(ptr @.str.12, !1343, !DIExpression(), !1356)
    #dbg_value(i32 301989888, !1344, !DIExpression(), !1356)
  %339 = call ptr @VirtualAlloc(ptr noundef nonnull inttoptr (i64 301989888 to ptr), i64 noundef 8192, i32 noundef 12288, i32 noundef 4) #17, !dbg !1358
  %340 = icmp eq ptr %339, inttoptr (i64 301989888 to ptr), !dbg !1359
  br i1 %340, label %344, label %341, !dbg !1360

341:                                              ; preds = %338
  %342 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1361
  %343 = call i32 @GetLastError() #17, !dbg !1362
  call void (ptr, ptr, ...) @fprintf(ptr noundef %342, ptr noundef @.str.41, ptr noundef nonnull @.str.12, i32 noundef 301989888, i32 noundef %343) #18, !dbg !1363
  call void @exit(i32 noundef 2) #19, !dbg !1364
  unreachable, !dbg !1364

344:                                              ; preds = %338
    #dbg_value(i32 1879048192, !1337, !DIExpression(), !1365)
    #dbg_value(i32 16384, !1342, !DIExpression(), !1365)
    #dbg_value(ptr @.str.13, !1343, !DIExpression(), !1365)
    #dbg_value(i32 1879048192, !1344, !DIExpression(), !1365)
  %345 = call ptr @VirtualAlloc(ptr noundef nonnull inttoptr (i64 1879048192 to ptr), i64 noundef 16384, i32 noundef 12288, i32 noundef 4) #17, !dbg !1367
  %346 = icmp eq ptr %345, inttoptr (i64 1879048192 to ptr), !dbg !1368
  br i1 %346, label %350, label %347, !dbg !1369

347:                                              ; preds = %344
  %348 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1370
  %349 = call i32 @GetLastError() #17, !dbg !1371
  call void (ptr, ptr, ...) @fprintf(ptr noundef %348, ptr noundef @.str.41, ptr noundef nonnull @.str.13, i32 noundef 1879048192, i32 noundef %349) #18, !dbg !1372
  call void @exit(i32 noundef 2) #19, !dbg !1373
  unreachable, !dbg !1373

350:                                              ; preds = %344
  store volatile ptr @.str.14, ptr @gPortStage, align 8, !dbg !1374
  ret void, !dbg !1375
}

; Function Attrs: noimplicitfloat
declare !dbg !1376 dllimport ptr @GetModuleHandleA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1390 dllimport ptr @GetStdHandle(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1394 dllimport i32 @WriteFile(ptr noundef, ptr noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1421 dllimport i32 @MessageBoxA(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat noreturn
declare dllimport void @ExitProcess(i32 noundef) local_unnamed_addr #9

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @low_region_take() unnamed_addr #0 !dbg !1432 {
  %1 = alloca %struct._MEMORY_BASIC_INFORMATION, align 8, !DIAssignID !1433
  %2 = tail call ptr @VirtualAlloc(ptr noundef nonnull inttoptr (i64 318767104 to ptr), i64 noundef 201326592, i32 noundef 2105344, i32 noundef 4) #17, !dbg !1434
  store ptr %2, ptr @sLowArena, align 8, !dbg !1435
  %3 = icmp eq ptr %2, null, !dbg !1436
  br i1 %3, label %4, label %38, !dbg !1438

4:                                                ; preds = %0
    #dbg_assign(i1 poison, !1439, !DIExpression(), !1433, ptr %1, !DIExpression(), !1450)
    #dbg_value(i64 201326592, !1442, !DIExpression(), !1450)
    #dbg_value(i64 805306368, !1443, !DIExpression(), !1450)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #16, !dbg !1453
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 32
  br label %7, !dbg !1454

7:                                                ; preds = %30, %4
  %8 = phi i64 [ 805306368, %4 ], [ %33, %30 ]
    #dbg_value(i64 %8, !1443, !DIExpression(), !1450)
  %9 = inttoptr i64 %8 to ptr, !dbg !1455
  %10 = call i64 @VirtualQuery(ptr noundef %9, ptr noundef nonnull %1, i64 noundef 48) #17, !dbg !1456
  %11 = icmp eq i64 %10, 0, !dbg !1457
  br i1 %11, label %36, label %12, !dbg !1458

12:                                               ; preds = %7
  %13 = load ptr, ptr %1, align 8, !dbg !1459
  %14 = ptrtoint ptr %13 to i64, !dbg !1460
  %15 = add i64 %14, 65535, !dbg !1461
  %16 = and i64 %15, -65536, !dbg !1462
    #dbg_value(i64 %16, !1444, !DIExpression(), !1463)
  %17 = load i64, ptr %5, align 8, !dbg !1464
  %18 = add i64 %17, %14, !dbg !1465
    #dbg_value(i64 %18, !1446, !DIExpression(), !1463)
  %19 = load i32, ptr %6, align 8, !dbg !1466
  %20 = icmp eq i32 %19, 65536, !dbg !1467
  br i1 %20, label %21, label %30, !dbg !1468

21:                                               ; preds = %12
  %22 = add i64 %16, 201326592, !dbg !1469
  %23 = icmp ule i64 %22, %18, !dbg !1470
  %24 = icmp ult i64 %22, 2130706433
  %25 = and i1 %23, %24, !dbg !1471
  br i1 %25, label %26, label %30, !dbg !1471

26:                                               ; preds = %21
  %27 = inttoptr i64 %16 to ptr, !dbg !1472
  %28 = call ptr @VirtualAlloc(ptr noundef %27, i64 noundef 201326592, i32 noundef 2105344, i32 noundef 4) #17, !dbg !1473
    #dbg_value(ptr %28, !1447, !DIExpression(), !1474)
  %29 = icmp eq ptr %28, null, !dbg !1475
  br i1 %29, label %30, label %35

30:                                               ; preds = %26, %21, %12
  %31 = icmp ugt i64 %18, %8, !dbg !1477
  %32 = add nuw nsw i64 %8, 65536, !dbg !1478
  %33 = select i1 %31, i64 %18, i64 %32, !dbg !1478
    #dbg_value(i64 %33, !1443, !DIExpression(), !1450)
  %34 = icmp ult i64 %33, 2130706432, !dbg !1479
  br i1 %34, label %7, label %36, !dbg !1480

35:                                               ; preds = %26
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !1481
  store ptr %28, ptr @sLowArena, align 8, !dbg !1482
  br label %38, !dbg !1483

36:                                               ; preds = %7, %30
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #16, !dbg !1481
  store ptr null, ptr @sLowArena, align 8, !dbg !1485
  %37 = call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1486
  call void (ptr, ptr, ...) @fprintf(ptr noundef %37, ptr noundef @.str.42) #18, !dbg !1488
  call void @exit(i32 noundef 2) #19, !dbg !1489
  unreachable, !dbg !1489

38:                                               ; preds = %0, %35
  %39 = phi ptr [ %28, %35 ], [ %2, %0 ]
  store ptr %39, ptr @sLowCommitted, align 8, !dbg !1490
  store ptr %39, ptr @sLowNext, align 8, !dbg !1491
  ret void, !dbg !1492
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_Malloc(i32 noundef %0) local_unnamed_addr #0 !dbg !1493 {
    #dbg_value(i32 %0, !1497, !DIExpression(), !1499)
  %2 = load i32, ptr @sHeapNext, align 4, !dbg !1500
  %3 = add i32 %2, 15, !dbg !1501
  %4 = and i32 %3, -16, !dbg !1502
    #dbg_value(i32 %4, !1498, !DIExpression(), !1499)
  %5 = load i32, ptr @sHeapEnd, align 4, !dbg !1503
  %6 = sub i32 %5, %4, !dbg !1505
  %7 = icmp ugt i32 %0, %6, !dbg !1506
  br i1 %7, label %8, label %10, !dbg !1507

8:                                                ; preds = %1
  %9 = tail call ptr @__acrt_iob_func(i32 noundef 2) #17, !dbg !1508
  tail call void (ptr, ptr, ...) @fprintf(ptr noundef %9, ptr noundef @.str.15, i32 noundef %0) #18, !dbg !1510
  tail call void @exit(i32 noundef 2) #19, !dbg !1511
  unreachable, !dbg !1511

10:                                               ; preds = %1
  %11 = add i32 %4, %0, !dbg !1512
  store i32 %11, ptr @sHeapNext, align 4, !dbg !1513
  %12 = zext i32 %4 to i64, !dbg !1514
  %13 = inttoptr i64 %12 to ptr, !dbg !1515
  ret ptr %13, !dbg !1516
}

; Function Attrs: noimplicitfloat noreturn nounwind
declare dso_local void @exit(i32 noundef) local_unnamed_addr #10

; Function Attrs: noimplicitfloat
declare !dbg !1517 dso_local ptr @memset(ptr noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1521 dllimport ptr @VirtualAlloc(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1526 dllimport i64 @VirtualQuery(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #11

; Function Attrs: noimplicitfloat nounwind
declare !dbg !1531 dso_local i32 @__mingw_vfprintf(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #12

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #11

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #13

; Function Attrs: noimplicitfloat
declare !dbg !1539 dllimport i32 @GetModuleFileNameA(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1544 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1547 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal void @snprintf(ptr noundef nonnull %0, i64 noundef range(i64 1024, 1201) %1, ptr noundef nonnull %2, ...) unnamed_addr #4 !dbg !1550 {
  %4 = alloca ptr, align 8, !DIAssignID !1559
    #dbg_assign(i1 poison, !1558, !DIExpression(), !1559, ptr %4, !DIExpression(), !1560)
    #dbg_value(ptr %0, !1554, !DIExpression(), !1560)
    #dbg_value(i64 %1, !1555, !DIExpression(), !1560)
    #dbg_value(ptr %2, !1556, !DIExpression(), !1560)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #16, !dbg !1561
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !1562
  %5 = load ptr, ptr %4, align 8, !dbg !1563
  %6 = call i32 @__mingw_vsnprintf(ptr noundef nonnull %0, i64 noundef %1, ptr noundef nonnull %2, ptr noundef %5) #17, !dbg !1564
    #dbg_value(i32 %6, !1557, !DIExpression(), !1560)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !1565
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #16, !dbg !1566
  ret void, !dbg !1567
}

; Function Attrs: noimplicitfloat
declare !dbg !1568 dso_local ptr @strrchr(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1571 dso_local i32 @chdir(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1575 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc ptr @read_file(ptr noundef nonnull %0, ptr noundef nonnull writeonly captures(none) %1) unnamed_addr #0 !dbg !1578 {
    #dbg_value(ptr %0, !1582, !DIExpression(), !1587)
    #dbg_value(ptr %1, !1583, !DIExpression(), !1587)
  %3 = tail call ptr @fopen(ptr noundef nonnull %0, ptr noundef nonnull @.str.21) #17, !dbg !1588
    #dbg_value(ptr %3, !1584, !DIExpression(), !1587)
  %4 = icmp eq ptr %3, null, !dbg !1589
  br i1 %4, label %20, label %5, !dbg !1591

5:                                                ; preds = %2
  %6 = tail call i32 @fseek(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 2) #17, !dbg !1592
  %7 = tail call i32 @ftell(ptr noundef nonnull %3) #17, !dbg !1593
    #dbg_value(i32 %7, !1586, !DIExpression(), !1587)
  %8 = tail call i32 @fseek(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 0) #17, !dbg !1594
  %9 = sext i32 %7 to i64, !dbg !1595
  %10 = add nsw i64 %9, 1, !dbg !1596
  %11 = tail call ptr @malloc(i64 noundef %10) #17, !dbg !1597
    #dbg_value(ptr %11, !1585, !DIExpression(), !1587)
  %12 = icmp eq ptr %11, null, !dbg !1598
  br i1 %12, label %16, label %13, !dbg !1600

13:                                               ; preds = %5
  %14 = tail call i64 @fread(ptr noundef nonnull %11, i64 noundef 1, i64 noundef %9, ptr noundef nonnull %3) #17, !dbg !1601
  %15 = icmp eq i64 %14, %9, !dbg !1602
  br i1 %15, label %18, label %16, !dbg !1603

16:                                               ; preds = %13, %5
  %17 = tail call i32 @fclose(ptr noundef nonnull %3) #17, !dbg !1604
  tail call void @free(ptr noundef %11) #17, !dbg !1606
  br label %20, !dbg !1607

18:                                               ; preds = %13
  %19 = tail call i32 @fclose(ptr noundef nonnull %3) #17, !dbg !1608
  store i64 %9, ptr %1, align 8, !dbg !1609
  br label %20, !dbg !1610

20:                                               ; preds = %2, %18, %16
  %21 = phi ptr [ %11, %18 ], [ null, %16 ], [ null, %2 ], !dbg !1587
  ret ptr %21, !dbg !1611
}

; Function Attrs: noimplicitfloat
declare !dbg !1612 dso_local i32 @memcmp(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1615 dso_local ptr @memcpy(ptr noundef, ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1620 dso_local ptr @calloc(i64 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1623 dso_local void @free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1624 dso_local i32 @__mingw_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1628 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1631 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1634 dso_local ptr @malloc(i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1635 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1638 dllimport i32 @GetLastError() local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #14

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #15

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #4 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { noimplicitfloat noreturn "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { noimplicitfloat noreturn nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #12 = { noimplicitfloat nounwind "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #13 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #14 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #16 = { nounwind }
attributes #17 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #18 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #19 = { nobuiltin noimplicitfloat noreturn nounwind "no-builtins" }

!llvm.dbg.cu = !{!9}
!llvm.module.flags = !{!438, !439, !440, !441, !442, !443, !444}
!llvm.ident = !{!445}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 36, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/src/plat_mem.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 9)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(name: "gPortStage", scope: !9, file: !2, line: 36, type: !436, isLocal: false, isDefinition: true)
!9 = distinct !DICompileUnit(language: DW_LANG_C99, file: !10, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !11, retainedTypes: !214, globals: !229, splitDebugInlining: false, nameTableKind: None)
!10 = !DIFile(filename: "/src/port/src/plat_mem.c", directory: "/src")
!11 = !{!12, !211}
!12 = !DICompositeType(tag: DW_TAG_enumeration_type, scope: !13, file: !2, line: 138, baseType: !208, size: 32, elements: !209)
!13 = distinct !DISubprogram(name: "__wrap_main", scope: !2, file: !2, line: 137, type: !14, scopeLine: 137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !19, keyInstructions: true)
!14 = !DISubroutineType(types: !15)
!15 = !{!16, !16, !17}
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!19 = !{!20, !21, !22, !199, !201, !202, !203, !204}
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !13, file: !2, line: 137, type: !16)
!21 = !DILocalVariable(name: "argv", arg: 2, scope: !13, file: !2, line: 137, type: !17)
!22 = !DILocalVariable(name: "tib", scope: !13, file: !2, line: 139, type: !23)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "NT_TIB", file: !25, line: 4132, baseType: !26)
!25 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/winnt.h", directory: "")
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_NT_TIB", file: !25, line: 4121, size: 448, elements: !27)
!27 = !{!28, !188, !189, !190, !191, !196, !197}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionList", scope: !26, file: !25, line: 4122, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 64)
!30 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_EXCEPTION_REGISTRATION_RECORD", file: !25, line: 4102, size: 128, elements: !31)
!31 = !{!32, !37}
!32 = !DIDerivedType(tag: DW_TAG_member, scope: !30, file: !25, line: 4103, baseType: !33, size: 64)
!33 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !30, file: !25, line: 4103, size: 64, elements: !34)
!34 = !{!35, !36}
!35 = !DIDerivedType(tag: DW_TAG_member, name: "Next", scope: !33, file: !25, line: 4104, baseType: !29, size: 64)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !33, file: !25, line: 4105, baseType: !29, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_member, scope: !30, file: !25, line: 4107, baseType: !38, size: 64, offset: 64)
!38 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !30, file: !25, line: 4107, size: 64, elements: !39)
!39 = !{!40, !187}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "Handler", scope: !38, file: !25, line: 4108, baseType: !41, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "PEXCEPTION_ROUTINE", file: !25, line: 709, baseType: !42)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "EXCEPTION_ROUTINE", file: !25, line: 706, baseType: !44)
!44 = !DISubroutineType(types: !45)
!45 = !{!16, !46, !56, !66, !56}
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_EXCEPTION_RECORD", file: !25, line: 2777, size: 1216, elements: !48)
!48 = !{!49, !53, !54, !55, !58, !59}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionCode", scope: !47, file: !25, line: 2778, baseType: !50, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_typedef, name: "DWORD", file: !51, line: 141, baseType: !52)
!51 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/minwindef.h", directory: "")
!52 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionFlags", scope: !47, file: !25, line: 2779, baseType: !50, size: 32, offset: 32)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionRecord", scope: !47, file: !25, line: 2780, baseType: !46, size: 64, offset: 64)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionAddress", scope: !47, file: !25, line: 2781, baseType: !56, size: 64, offset: 128)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "PVOID", file: !25, line: 257, baseType: !57)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "NumberParameters", scope: !47, file: !25, line: 2782, baseType: !50, size: 32, offset: 192)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "ExceptionInformation", scope: !47, file: !25, line: 2783, baseType: !60, size: 960, offset: 256)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !61, size: 960, elements: !64)
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "ULONG_PTR", file: !62, line: 49, baseType: !63)
!62 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/basetsd.h", directory: "")
!63 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!64 = !{!65}
!65 = !DISubrange(count: 15)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_CONTEXT", file: !25, line: 1700, size: 9856, align: 128, elements: !68)
!68 = !{!69, !71, !72, !73, !74, !75, !76, !77, !78, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !177, !181, !182, !183, !184, !185, !186}
!69 = !DIDerivedType(tag: DW_TAG_member, name: "P1Home", scope: !67, file: !25, line: 1701, baseType: !70, size: 64)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "DWORD64", file: !62, line: 194, baseType: !63)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "P2Home", scope: !67, file: !25, line: 1702, baseType: !70, size: 64, offset: 64)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "P3Home", scope: !67, file: !25, line: 1703, baseType: !70, size: 64, offset: 128)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "P4Home", scope: !67, file: !25, line: 1704, baseType: !70, size: 64, offset: 192)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "P5Home", scope: !67, file: !25, line: 1705, baseType: !70, size: 64, offset: 256)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "P6Home", scope: !67, file: !25, line: 1706, baseType: !70, size: 64, offset: 320)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "ContextFlags", scope: !67, file: !25, line: 1707, baseType: !50, size: 32, offset: 384)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "MxCsr", scope: !67, file: !25, line: 1708, baseType: !50, size: 32, offset: 416)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "SegCs", scope: !67, file: !25, line: 1709, baseType: !79, size: 16, offset: 448)
!79 = !DIDerivedType(tag: DW_TAG_typedef, name: "WORD", file: !51, line: 140, baseType: !80)
!80 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "SegDs", scope: !67, file: !25, line: 1710, baseType: !79, size: 16, offset: 464)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "SegEs", scope: !67, file: !25, line: 1711, baseType: !79, size: 16, offset: 480)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "SegFs", scope: !67, file: !25, line: 1712, baseType: !79, size: 16, offset: 496)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "SegGs", scope: !67, file: !25, line: 1713, baseType: !79, size: 16, offset: 512)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "SegSs", scope: !67, file: !25, line: 1714, baseType: !79, size: 16, offset: 528)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "EFlags", scope: !67, file: !25, line: 1715, baseType: !50, size: 32, offset: 544)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "Dr0", scope: !67, file: !25, line: 1716, baseType: !70, size: 64, offset: 576)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "Dr1", scope: !67, file: !25, line: 1717, baseType: !70, size: 64, offset: 640)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "Dr2", scope: !67, file: !25, line: 1718, baseType: !70, size: 64, offset: 704)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "Dr3", scope: !67, file: !25, line: 1719, baseType: !70, size: 64, offset: 768)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "Dr6", scope: !67, file: !25, line: 1720, baseType: !70, size: 64, offset: 832)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "Dr7", scope: !67, file: !25, line: 1721, baseType: !70, size: 64, offset: 896)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "Rax", scope: !67, file: !25, line: 1722, baseType: !70, size: 64, offset: 960)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "Rcx", scope: !67, file: !25, line: 1723, baseType: !70, size: 64, offset: 1024)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "Rdx", scope: !67, file: !25, line: 1724, baseType: !70, size: 64, offset: 1088)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "Rbx", scope: !67, file: !25, line: 1725, baseType: !70, size: 64, offset: 1152)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "Rsp", scope: !67, file: !25, line: 1726, baseType: !70, size: 64, offset: 1216)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "Rbp", scope: !67, file: !25, line: 1727, baseType: !70, size: 64, offset: 1280)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "Rsi", scope: !67, file: !25, line: 1728, baseType: !70, size: 64, offset: 1344)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "Rdi", scope: !67, file: !25, line: 1729, baseType: !70, size: 64, offset: 1408)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "R8", scope: !67, file: !25, line: 1730, baseType: !70, size: 64, offset: 1472)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "R9", scope: !67, file: !25, line: 1731, baseType: !70, size: 64, offset: 1536)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "R10", scope: !67, file: !25, line: 1732, baseType: !70, size: 64, offset: 1600)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "R11", scope: !67, file: !25, line: 1733, baseType: !70, size: 64, offset: 1664)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "R12", scope: !67, file: !25, line: 1734, baseType: !70, size: 64, offset: 1728)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "R13", scope: !67, file: !25, line: 1735, baseType: !70, size: 64, offset: 1792)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "R14", scope: !67, file: !25, line: 1736, baseType: !70, size: 64, offset: 1856)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "R15", scope: !67, file: !25, line: 1737, baseType: !70, size: 64, offset: 1920)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "Rip", scope: !67, file: !25, line: 1738, baseType: !70, size: 64, offset: 1984)
!110 = !DIDerivedType(tag: DW_TAG_member, scope: !67, file: !25, line: 1739, baseType: !111, size: 4096, offset: 2048)
!111 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !67, file: !25, line: 1739, size: 4096, elements: !112)
!112 = !{!113, !152, !153}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "FltSave", scope: !111, file: !25, line: 1740, baseType: !114, size: 4096)
!114 = !DIDerivedType(tag: DW_TAG_typedef, name: "XMM_SAVE_AREA32", file: !25, line: 1696, baseType: !115)
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_XMM_SAVE_AREA32", file: !25, line: 1679, size: 4096, elements: !116)
!116 = !{!117, !118, !119, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !144, !148}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "ControlWord", scope: !115, file: !25, line: 1680, baseType: !79, size: 16)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "StatusWord", scope: !115, file: !25, line: 1681, baseType: !79, size: 16, offset: 16)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "TagWord", scope: !115, file: !25, line: 1682, baseType: !120, size: 8, offset: 32)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "BYTE", file: !51, line: 139, baseType: !121)
!121 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved1", scope: !115, file: !25, line: 1683, baseType: !120, size: 8, offset: 40)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "ErrorOpcode", scope: !115, file: !25, line: 1684, baseType: !79, size: 16, offset: 48)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "ErrorOffset", scope: !115, file: !25, line: 1685, baseType: !50, size: 32, offset: 64)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "ErrorSelector", scope: !115, file: !25, line: 1686, baseType: !79, size: 16, offset: 96)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved2", scope: !115, file: !25, line: 1687, baseType: !79, size: 16, offset: 112)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "DataOffset", scope: !115, file: !25, line: 1688, baseType: !50, size: 32, offset: 128)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "DataSelector", scope: !115, file: !25, line: 1689, baseType: !79, size: 16, offset: 160)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved3", scope: !115, file: !25, line: 1690, baseType: !79, size: 16, offset: 176)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "MxCsr", scope: !115, file: !25, line: 1691, baseType: !50, size: 32, offset: 192)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "MxCsr_Mask", scope: !115, file: !25, line: 1692, baseType: !50, size: 32, offset: 224)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "FloatRegisters", scope: !115, file: !25, line: 1693, baseType: !133, size: 1024, align: 128, offset: 256)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !134, size: 1024, align: 128, elements: !142)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "M128A", file: !25, line: 1390, baseType: !135)
!135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_M128A", file: !25, line: 1387, size: 128, align: 128, elements: !136)
!136 = !{!137, !139}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "Low", scope: !135, file: !25, line: 1388, baseType: !138, size: 64)
!138 = !DIDerivedType(tag: DW_TAG_typedef, name: "ULONGLONG", file: !25, line: 491, baseType: !63)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "High", scope: !135, file: !25, line: 1389, baseType: !140, size: 64, offset: 64)
!140 = !DIDerivedType(tag: DW_TAG_typedef, name: "LONGLONG", file: !25, line: 490, baseType: !141)
!141 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!142 = !{!143}
!143 = !DISubrange(count: 8)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "XmmRegisters", scope: !115, file: !25, line: 1694, baseType: !145, size: 2048, align: 128, offset: 1280)
!145 = !DICompositeType(tag: DW_TAG_array_type, baseType: !134, size: 2048, align: 128, elements: !146)
!146 = !{!147}
!147 = !DISubrange(count: 16)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "Reserved4", scope: !115, file: !25, line: 1695, baseType: !149, size: 768, offset: 3328)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !120, size: 768, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 96)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "FloatSave", scope: !111, file: !25, line: 1741, baseType: !114, size: 4096)
!153 = !DIDerivedType(tag: DW_TAG_member, scope: !111, file: !25, line: 1742, baseType: !154, size: 3328)
!154 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !111, file: !25, line: 1742, size: 3328, elements: !155)
!155 = !{!156, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176}
!156 = !DIDerivedType(tag: DW_TAG_member, name: "Header", scope: !154, file: !25, line: 1743, baseType: !157, size: 256, align: 128)
!157 = !DICompositeType(tag: DW_TAG_array_type, baseType: !134, size: 256, align: 128, elements: !158)
!158 = !{!159}
!159 = !DISubrange(count: 2)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "Legacy", scope: !154, file: !25, line: 1744, baseType: !133, size: 1024, align: 128, offset: 256)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm0", scope: !154, file: !25, line: 1745, baseType: !134, size: 128, align: 128, offset: 1280)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm1", scope: !154, file: !25, line: 1746, baseType: !134, size: 128, align: 128, offset: 1408)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm2", scope: !154, file: !25, line: 1747, baseType: !134, size: 128, align: 128, offset: 1536)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm3", scope: !154, file: !25, line: 1748, baseType: !134, size: 128, align: 128, offset: 1664)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm4", scope: !154, file: !25, line: 1749, baseType: !134, size: 128, align: 128, offset: 1792)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm5", scope: !154, file: !25, line: 1750, baseType: !134, size: 128, align: 128, offset: 1920)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm6", scope: !154, file: !25, line: 1751, baseType: !134, size: 128, align: 128, offset: 2048)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm7", scope: !154, file: !25, line: 1752, baseType: !134, size: 128, align: 128, offset: 2176)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm8", scope: !154, file: !25, line: 1753, baseType: !134, size: 128, align: 128, offset: 2304)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm9", scope: !154, file: !25, line: 1754, baseType: !134, size: 128, align: 128, offset: 2432)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm10", scope: !154, file: !25, line: 1755, baseType: !134, size: 128, align: 128, offset: 2560)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm11", scope: !154, file: !25, line: 1756, baseType: !134, size: 128, align: 128, offset: 2688)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm12", scope: !154, file: !25, line: 1757, baseType: !134, size: 128, align: 128, offset: 2816)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm13", scope: !154, file: !25, line: 1758, baseType: !134, size: 128, align: 128, offset: 2944)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm14", scope: !154, file: !25, line: 1759, baseType: !134, size: 128, align: 128, offset: 3072)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "Xmm15", scope: !154, file: !25, line: 1760, baseType: !134, size: 128, align: 128, offset: 3200)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "VectorRegister", scope: !67, file: !25, line: 1763, baseType: !178, size: 3328, align: 128, offset: 6144)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !134, size: 3328, align: 128, elements: !179)
!179 = !{!180}
!180 = !DISubrange(count: 26)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "VectorControl", scope: !67, file: !25, line: 1764, baseType: !70, size: 64, offset: 9472)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "DebugControl", scope: !67, file: !25, line: 1765, baseType: !70, size: 64, offset: 9536)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "LastBranchToRip", scope: !67, file: !25, line: 1766, baseType: !70, size: 64, offset: 9600)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "LastBranchFromRip", scope: !67, file: !25, line: 1767, baseType: !70, size: 64, offset: 9664)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "LastExceptionToRip", scope: !67, file: !25, line: 1768, baseType: !70, size: 64, offset: 9728)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "LastExceptionFromRip", scope: !67, file: !25, line: 1769, baseType: !70, size: 64, offset: 9792)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "handler", scope: !38, file: !25, line: 4109, baseType: !41, size: 64)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "StackBase", scope: !26, file: !25, line: 4123, baseType: !56, size: 64, offset: 64)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "StackLimit", scope: !26, file: !25, line: 4124, baseType: !56, size: 64, offset: 128)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "SubSystemTib", scope: !26, file: !25, line: 4125, baseType: !56, size: 64, offset: 192)
!191 = !DIDerivedType(tag: DW_TAG_member, scope: !26, file: !25, line: 4126, baseType: !192, size: 64, offset: 256)
!192 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !26, file: !25, line: 4126, size: 64, elements: !193)
!193 = !{!194, !195}
!194 = !DIDerivedType(tag: DW_TAG_member, name: "FiberData", scope: !192, file: !25, line: 4127, baseType: !56, size: 64)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "Version", scope: !192, file: !25, line: 4128, baseType: !50, size: 32)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "ArbitraryUserPointer", scope: !26, file: !25, line: 4130, baseType: !56, size: 64, offset: 320)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "Self", scope: !26, file: !25, line: 4131, baseType: !198, size: 64, offset: 384)
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!199 = !DILocalVariable(name: "dealloc", scope: !13, file: !2, line: 140, type: !200)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!201 = !DILocalVariable(name: "base", scope: !13, file: !2, line: 141, type: !57)
!202 = !DILocalVariable(name: "limit", scope: !13, file: !2, line: 141, type: !57)
!203 = !DILocalVariable(name: "old", scope: !13, file: !2, line: 141, type: !57)
!204 = !DILocalVariable(name: "stack", scope: !13, file: !2, line: 142, type: !205)
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !206, size: 64)
!206 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint8_t", file: !207, line: 36, baseType: !121)
!207 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdint.h", directory: "")
!208 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!209 = !{!210}
!210 = !DIEnumerator(name: "STACK_SIZE", value: 16777216)
!211 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !2, line: 505, baseType: !208, size: 32, elements: !212)
!212 = !{!213}
!213 = !DIEnumerator(name: "LOW_SIZES", value: 256)
!214 = !{!23, !200, !205, !57, !215, !217, !219, !220, !50, !221, !222, !223, !225, !227, !228, !52}
!215 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !216, size: 64)
!216 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !16)
!217 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !218, line: 80, baseType: !63)
!218 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!219 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !207, line: 40, baseType: !208)
!220 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !218, line: 40, baseType: !63)
!221 = !DIDerivedType(tag: DW_TAG_typedef, name: "HANDLE", file: !25, line: 405, baseType: !57)
!222 = !DIDerivedType(tag: DW_TAG_typedef, name: "LONG_PTR", file: !62, line: 48, baseType: !141)
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !224, size: 64)
!224 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint64_t", file: !207, line: 42, baseType: !63)
!225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !226, size: 64)
!226 = !DICompositeType(tag: DW_TAG_structure_type, name: "_TEB", file: !25, line: 8906, flags: DIFlagFwdDecl)
!227 = !DIDerivedType(tag: DW_TAG_typedef, name: "LONG", file: !25, line: 287, baseType: !228)
!228 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!229 = !{!0, !7, !230, !235, !238, !240, !245, !250, !255, !260, !263, !277, !282, !287, !292, !297, !299, !301, !306, !308, !313, !315, !317, !319, !328, !330, !332, !334, !336, !338, !340, !342, !344, !346, !349, !354, !356, !358, !363, !365, !370, !372, !374, !379, !384, !386, !391, !396, !401, !406, !411, !416, !418, !423, !428, !430, !432, !434}
!230 = !DIGlobalVariableExpression(var: !231, expr: !DIExpression())
!231 = distinct !DIGlobalVariable(scope: null, file: !2, line: 146, type: !232, isLocal: true, isDefinition: true)
!232 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !233)
!233 = !{!234}
!234 = !DISubrange(count: 14)
!235 = !DIGlobalVariableExpression(var: !236, expr: !DIExpression())
!236 = distinct !DIGlobalVariable(scope: null, file: !2, line: 150, type: !237, isLocal: true, isDefinition: true)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 120, elements: !64)
!238 = !DIGlobalVariableExpression(var: !239, expr: !DIExpression())
!239 = distinct !DIGlobalVariable(scope: null, file: !2, line: 153, type: !237, isLocal: true, isDefinition: true)
!240 = !DIGlobalVariableExpression(var: !241, expr: !DIExpression())
!241 = distinct !DIGlobalVariable(scope: null, file: !2, line: 158, type: !242, isLocal: true, isDefinition: true)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 392, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 49)
!245 = !DIGlobalVariableExpression(var: !246, expr: !DIExpression())
!246 = distinct !DIGlobalVariable(scope: null, file: !2, line: 161, type: !247, isLocal: true, isDefinition: true)
!247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 232, elements: !248)
!248 = !{!249}
!249 = !DISubrange(count: 29)
!250 = !DIGlobalVariableExpression(var: !251, expr: !DIExpression())
!251 = distinct !DIGlobalVariable(scope: null, file: !2, line: 164, type: !252, isLocal: true, isDefinition: true)
!252 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 368, elements: !253)
!253 = !{!254}
!254 = !DISubrange(count: 46)
!255 = !DIGlobalVariableExpression(var: !256, expr: !DIExpression())
!256 = distinct !DIGlobalVariable(scope: null, file: !2, line: 171, type: !257, isLocal: true, isDefinition: true)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 440, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 55)
!260 = !DIGlobalVariableExpression(var: !261, expr: !DIExpression())
!261 = distinct !DIGlobalVariable(name: "gPortDataStripped", scope: !9, file: !2, line: 356, type: !262, isLocal: false, isDefinition: true)
!262 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !219)
!263 = !DIGlobalVariableExpression(var: !264, expr: !DIExpression())
!264 = distinct !DIGlobalVariable(name: "msg", scope: !265, file: !2, line: 595, type: !273, isLocal: true, isDefinition: true)
!265 = distinct !DISubprogram(name: "Port_MapMemory", scope: !2, file: !2, line: 588, type: !266, scopeLine: 588, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !268, keyInstructions: true)
!266 = !DISubroutineType(types: !267)
!267 = !{null}
!268 = !{!269, !272}
!269 = !DILocalVariable(name: "err", scope: !270, file: !2, line: 598, type: !221)
!270 = distinct !DILexicalBlock(scope: !271, file: !2, line: 594, column: 66)
!271 = distinct !DILexicalBlock(scope: !265, file: !2, line: 594, column: 9)
!272 = !DILocalVariable(name: "done", scope: !270, file: !2, line: 599, type: !50)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !274, size: 2152, elements: !275)
!274 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!275 = !{!276}
!276 = !DISubrange(count: 269)
!277 = !DIGlobalVariableExpression(var: !278, expr: !DIExpression())
!278 = distinct !DIGlobalVariable(scope: null, file: !2, line: 603, type: !279, isLocal: true, isDefinition: true)
!279 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 136, elements: !280)
!280 = !{!281}
!281 = !DISubrange(count: 17)
!282 = !DIGlobalVariableExpression(var: !283, expr: !DIExpression())
!283 = distinct !DIGlobalVariable(scope: null, file: !2, line: 611, type: !284, isLocal: true, isDefinition: true)
!284 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 336, elements: !285)
!285 = !{!286}
!286 = !DISubrange(count: 42)
!287 = !DIGlobalVariableExpression(var: !288, expr: !DIExpression())
!288 = distinct !DIGlobalVariable(scope: null, file: !2, line: 613, type: !289, isLocal: true, isDefinition: true)
!289 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 224, elements: !290)
!290 = !{!291}
!291 = !DISubrange(count: 28)
!292 = !DIGlobalVariableExpression(var: !293, expr: !DIExpression())
!293 = distinct !DIGlobalVariable(scope: null, file: !2, line: 627, type: !294, isLocal: true, isDefinition: true)
!294 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 184, elements: !295)
!295 = !{!296}
!296 = !DISubrange(count: 23)
!297 = !DIGlobalVariableExpression(var: !298, expr: !DIExpression())
!298 = distinct !DIGlobalVariable(scope: null, file: !2, line: 628, type: !279, isLocal: true, isDefinition: true)
!299 = !DIGlobalVariableExpression(var: !300, expr: !DIExpression())
!300 = distinct !DIGlobalVariable(scope: null, file: !2, line: 629, type: !237, isLocal: true, isDefinition: true)
!301 = !DIGlobalVariableExpression(var: !302, expr: !DIExpression())
!302 = distinct !DIGlobalVariable(scope: null, file: !2, line: 630, type: !303, isLocal: true, isDefinition: true)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 320, elements: !304)
!304 = !{!305}
!305 = !DISubrange(count: 40)
!306 = !DIGlobalVariableExpression(var: !307, expr: !DIExpression())
!307 = distinct !DIGlobalVariable(scope: null, file: !2, line: 638, type: !242, isLocal: true, isDefinition: true)
!308 = !DIGlobalVariableExpression(var: !309, expr: !DIExpression())
!309 = distinct !DIGlobalVariable(scope: null, file: !2, line: 714, type: !310, isLocal: true, isDefinition: true)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 328, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 41)
!313 = !DIGlobalVariableExpression(var: !314, expr: !DIExpression())
!314 = distinct !DIGlobalVariable(scope: null, file: !2, line: 726, type: !284, isLocal: true, isDefinition: true)
!315 = !DIGlobalVariableExpression(var: !316, expr: !DIExpression())
!316 = distinct !DIGlobalVariable(name: "sGameStackTop", scope: !9, file: !2, line: 42, type: !205, isLocal: true, isDefinition: true)
!317 = !DIGlobalVariableExpression(var: !318, expr: !DIExpression())
!318 = distinct !DIGlobalVariable(name: "sLowNext", scope: !9, file: !2, line: 507, type: !205, isLocal: true, isDefinition: true)
!319 = !DIGlobalVariableExpression(var: !320, expr: !DIExpression())
!320 = distinct !DIGlobalVariable(name: "sLowList", scope: !9, file: !2, line: 511, type: !321, isLocal: true, isDefinition: true)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !322, size: 32768, elements: !326)
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !2, line: 511, size: 128, elements: !323)
!323 = !{!324, !325}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !322, file: !2, line: 511, baseType: !224, size: 64)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !322, file: !2, line: 511, baseType: !57, size: 64, offset: 64)
!326 = !{!327}
!327 = !DISubrange(count: 256)
!328 = !DIGlobalVariableExpression(var: !329, expr: !DIExpression())
!329 = distinct !DIGlobalVariable(name: "sLowSizes", scope: !9, file: !2, line: 512, type: !16, isLocal: true, isDefinition: true)
!330 = !DIGlobalVariableExpression(var: !331, expr: !DIExpression())
!331 = distinct !DIGlobalVariable(name: "sLowLock", scope: !9, file: !2, line: 513, type: !216, isLocal: true, isDefinition: true)
!332 = !DIGlobalVariableExpression(var: !333, expr: !DIExpression())
!333 = distinct !DIGlobalVariable(name: "sArgc", scope: !9, file: !2, line: 125, type: !16, isLocal: true, isDefinition: true)
!334 = !DIGlobalVariableExpression(var: !335, expr: !DIExpression())
!335 = distinct !DIGlobalVariable(name: "sArgv", scope: !9, file: !2, line: 126, type: !17, isLocal: true, isDefinition: true)
!336 = !DIGlobalVariableExpression(var: !337, expr: !DIExpression())
!337 = distinct !DIGlobalVariable(name: "sResult", scope: !9, file: !2, line: 125, type: !16, isLocal: true, isDefinition: true)
!338 = !DIGlobalVariableExpression(var: !339, expr: !DIExpression())
!339 = distinct !DIGlobalVariable(name: "sLowArena", scope: !9, file: !2, line: 506, type: !205, isLocal: true, isDefinition: true)
!340 = !DIGlobalVariableExpression(var: !341, expr: !DIExpression())
!341 = distinct !DIGlobalVariable(name: "sHeapEnd", scope: !9, file: !2, line: 25, type: !219, isLocal: true, isDefinition: true)
!342 = !DIGlobalVariableExpression(var: !343, expr: !DIExpression())
!343 = distinct !DIGlobalVariable(scope: null, file: !2, line: 388, type: !3, isLocal: true, isDefinition: true)
!344 = !DIGlobalVariableExpression(var: !345, expr: !DIExpression())
!345 = distinct !DIGlobalVariable(scope: null, file: !2, line: 388, type: !3, isLocal: true, isDefinition: true)
!346 = !DIGlobalVariableExpression(var: !347, expr: !DIExpression())
!347 = distinct !DIGlobalVariable(scope: null, file: !2, line: 411, type: !348, isLocal: true, isDefinition: true)
!348 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 208, elements: !179)
!349 = !DIGlobalVariableExpression(var: !350, expr: !DIExpression())
!350 = distinct !DIGlobalVariable(scope: null, file: !2, line: 411, type: !351, isLocal: true, isDefinition: true)
!351 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !352)
!352 = !{!353}
!353 = !DISubrange(count: 3)
!354 = !DIGlobalVariableExpression(var: !355, expr: !DIExpression())
!355 = distinct !DIGlobalVariable(scope: null, file: !2, line: 415, type: !351, isLocal: true, isDefinition: true)
!356 = !DIGlobalVariableExpression(var: !357, expr: !DIExpression())
!357 = distinct !DIGlobalVariable(scope: null, file: !2, line: 424, type: !247, isLocal: true, isDefinition: true)
!358 = !DIGlobalVariableExpression(var: !359, expr: !DIExpression())
!359 = distinct !DIGlobalVariable(scope: null, file: !2, line: 434, type: !360, isLocal: true, isDefinition: true)
!360 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !361)
!361 = !{!362}
!362 = !DISubrange(count: 5)
!363 = !DIGlobalVariableExpression(var: !364, expr: !DIExpression())
!364 = distinct !DIGlobalVariable(scope: null, file: !2, line: 434, type: !360, isLocal: true, isDefinition: true)
!365 = !DIGlobalVariableExpression(var: !366, expr: !DIExpression())
!366 = distinct !DIGlobalVariable(scope: null, file: !2, line: 437, type: !367, isLocal: true, isDefinition: true)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !368)
!368 = !{!369}
!369 = !DISubrange(count: 7)
!370 = !DIGlobalVariableExpression(var: !371, expr: !DIExpression())
!371 = distinct !DIGlobalVariable(scope: null, file: !2, line: 441, type: !252, isLocal: true, isDefinition: true)
!372 = !DIGlobalVariableExpression(var: !373, expr: !DIExpression())
!373 = distinct !DIGlobalVariable(scope: null, file: !2, line: 445, type: !360, isLocal: true, isDefinition: true)
!374 = !DIGlobalVariableExpression(var: !375, expr: !DIExpression())
!375 = distinct !DIGlobalVariable(scope: null, file: !2, line: 446, type: !376, isLocal: true, isDefinition: true)
!376 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !377)
!377 = !{!378}
!378 = !DISubrange(count: 13)
!379 = !DIGlobalVariableExpression(var: !380, expr: !DIExpression())
!380 = distinct !DIGlobalVariable(scope: null, file: !2, line: 453, type: !381, isLocal: true, isDefinition: true)
!381 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !382)
!382 = !{!383}
!383 = !DISubrange(count: 20)
!384 = !DIGlobalVariableExpression(var: !385, expr: !DIExpression())
!385 = distinct !DIGlobalVariable(scope: null, file: !2, line: 455, type: !360, isLocal: true, isDefinition: true)
!386 = !DIGlobalVariableExpression(var: !387, expr: !DIExpression())
!387 = distinct !DIGlobalVariable(scope: null, file: !2, line: 456, type: !388, isLocal: true, isDefinition: true)
!388 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 264, elements: !389)
!389 = !{!390}
!390 = !DISubrange(count: 33)
!391 = !DIGlobalVariableExpression(var: !392, expr: !DIExpression())
!392 = distinct !DIGlobalVariable(scope: null, file: !2, line: 475, type: !393, isLocal: true, isDefinition: true)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !394)
!394 = !{!395}
!395 = !DISubrange(count: 21)
!396 = !DIGlobalVariableExpression(var: !397, expr: !DIExpression())
!397 = distinct !DIGlobalVariable(scope: null, file: !2, line: 478, type: !398, isLocal: true, isDefinition: true)
!398 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 304, elements: !399)
!399 = !{!400}
!400 = !DISubrange(count: 38)
!401 = !DIGlobalVariableExpression(var: !402, expr: !DIExpression())
!402 = distinct !DIGlobalVariable(scope: null, file: !2, line: 485, type: !403, isLocal: true, isDefinition: true)
!403 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 312, elements: !404)
!404 = !{!405}
!405 = !DISubrange(count: 39)
!406 = !DIGlobalVariableExpression(var: !407, expr: !DIExpression())
!407 = distinct !DIGlobalVariable(scope: null, file: !2, line: 497, type: !408, isLocal: true, isDefinition: true)
!408 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 688, elements: !409)
!409 = !{!410}
!410 = !DISubrange(count: 86)
!411 = !DIGlobalVariableExpression(var: !412, expr: !DIExpression())
!412 = distinct !DIGlobalVariable(scope: null, file: !2, line: 381, type: !413, isLocal: true, isDefinition: true)
!413 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 952, elements: !414)
!414 = !{!415}
!415 = !DISubrange(count: 119)
!416 = !DIGlobalVariableExpression(var: !417, expr: !DIExpression())
!417 = distinct !DIGlobalVariable(scope: null, file: !2, line: 382, type: !351, isLocal: true, isDefinition: true)
!418 = !DIGlobalVariableExpression(var: !419, expr: !DIExpression())
!419 = distinct !DIGlobalVariable(scope: null, file: !2, line: 382, type: !420, isLocal: true, isDefinition: true)
!420 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8, elements: !421)
!421 = !{!422}
!422 = !DISubrange(count: 1)
!423 = !DIGlobalVariableExpression(var: !424, expr: !DIExpression())
!424 = distinct !DIGlobalVariable(scope: null, file: !2, line: 96, type: !425, isLocal: true, isDefinition: true)
!425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 408, elements: !426)
!426 = !{!427}
!427 = !DISubrange(count: 51)
!428 = !DIGlobalVariableExpression(var: !429, expr: !DIExpression())
!429 = distinct !DIGlobalVariable(scope: null, file: !2, line: 81, type: !252, isLocal: true, isDefinition: true)
!430 = !DIGlobalVariableExpression(var: !431, expr: !DIExpression())
!431 = distinct !DIGlobalVariable(name: "sHeapNext", scope: !9, file: !2, line: 25, type: !219, isLocal: true, isDefinition: true)
!432 = !DIGlobalVariableExpression(var: !433, expr: !DIExpression())
!433 = distinct !DIGlobalVariable(scope: null, file: !2, line: 660, type: !425, isLocal: true, isDefinition: true)
!434 = !DIGlobalVariableExpression(var: !435, expr: !DIExpression())
!435 = distinct !DIGlobalVariable(name: "sLowCommitted", scope: !9, file: !2, line: 509, type: !205, isLocal: true, isDefinition: true)
!436 = !DIDerivedType(tag: DW_TAG_volatile_type, baseType: !437)
!437 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !274, size: 64)
!438 = !{i32 7, !"Dwarf Version", i32 4}
!439 = !{i32 2, !"Debug Info Version", i32 3}
!440 = !{i32 1, !"wchar_size", i32 2}
!441 = !{i32 8, !"PIC Level", i32 2}
!442 = !{i32 7, !"uwtable", i32 2}
!443 = !{i32 1, !"MaxTLSAlign", i32 65536}
!444 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!445 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!446 = distinct !DIAssignID()
!447 = distinct !DIAssignID()
!448 = !DILocation(line: 0, scope: !13)
!449 = !DILocation(line: 8909, column: 129, scope: !450, inlinedAt: !453, atomGroup: 1, atomRank: 3)
!450 = distinct !DISubprogram(name: "NtCurrentTeb", scope: !25, file: !25, line: 8909, type: !451, scopeLine: 8909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!451 = !DISubroutineType(types: !452)
!452 = !{!225}
!453 = distinct !DILocation(line: 139, column: 29, scope: !13)
!454 = !DILocation(line: 8909, column: 114, scope: !450, inlinedAt: !453, atomGroup: 1, atomRank: 2)
!455 = !DILocation(line: 140, column: 47, scope: !13, atomGroup: 2, atomRank: 2)
!456 = !DILocation(line: 141, column: 23, scope: !13)
!457 = !DILocation(line: 141, column: 23, scope: !13, atomGroup: 3, atomRank: 2)
!458 = !DILocation(line: 141, column: 48, scope: !13)
!459 = !DILocation(line: 141, column: 48, scope: !13, atomGroup: 4, atomRank: 2)
!460 = !DILocation(line: 141, column: 67, scope: !13, atomGroup: 5, atomRank: 2)
!461 = !DILocation(line: 142, column: 5, scope: !13)
!462 = !DILocation(line: 144, column: 11, scope: !13, atomGroup: 6, atomRank: 1)
!463 = !DILocation(line: 145, column: 11, scope: !13, atomGroup: 7, atomRank: 1)
!464 = !DILocation(line: 146, column: 9, scope: !465)
!465 = distinct !DILexicalBlock(scope: !13, file: !2, line: 146, column: 9)
!466 = !DILocation(line: 146, column: 33, scope: !465, atomGroup: 8, atomRank: 2)
!467 = !DILocation(line: 146, column: 33, scope: !465, atomGroup: 8, atomRank: 1)
!468 = !DILocation(line: 148, column: 16, scope: !469, atomGroup: 9, atomRank: 2)
!469 = distinct !DILexicalBlock(scope: !465, file: !2, line: 146, column: 49)
!470 = !DILocation(line: 148, column: 9, scope: !469, atomGroup: 9, atomRank: 1)
!471 = !DILocation(line: 150, column: 9, scope: !472)
!472 = distinct !DILexicalBlock(scope: !13, file: !2, line: 150, column: 9)
!473 = !DILocation(line: 150, column: 34, scope: !472, atomGroup: 10, atomRank: 2)
!474 = !DILocation(line: 150, column: 34, scope: !472, atomGroup: 10, atomRank: 1)
!475 = !DILocation(line: 151, column: 39, scope: !476, atomGroup: 11, atomRank: 1)
!476 = distinct !DILexicalBlock(scope: !472, file: !2, line: 150, column: 50)
!477 = !DILocation(line: 152, column: 5, scope: !476)
!478 = !DILocation(line: 153, column: 9, scope: !479)
!479 = distinct !DILexicalBlock(scope: !13, file: !2, line: 153, column: 9)
!480 = !DILocation(line: 153, column: 34, scope: !479, atomGroup: 12, atomRank: 2)
!481 = !DILocation(line: 153, column: 34, scope: !479, atomGroup: 12, atomRank: 1)
!482 = !DILocation(line: 8909, column: 129, scope: !450, inlinedAt: !483, atomGroup: 1, atomRank: 3)
!483 = distinct !DILocation(line: 154, column: 25, scope: !484)
!484 = distinct !DILexicalBlock(scope: !479, file: !2, line: 153, column: 50)
!485 = !DILocation(line: 8909, column: 114, scope: !450, inlinedAt: !483, atomGroup: 1, atomRank: 2)
!486 = !DILocation(line: 155, column: 5, scope: !484)
!487 = !DILocation(line: 156, column: 27, scope: !488, atomGroup: 14, atomRank: 2)
!488 = distinct !DILexicalBlock(scope: !479, file: !2, line: 156, column: 9)
!489 = !DILocation(line: 156, column: 27, scope: !488, atomGroup: 14, atomRank: 1)
!490 = !DILocation(line: 157, column: 36, scope: !491, atomGroup: 15, atomRank: 2)
!491 = distinct !DILexicalBlock(scope: !488, file: !2, line: 156, column: 42)
!492 = !DILocation(line: 157, column: 23, scope: !491, atomGroup: 15, atomRank: 1)
!493 = !DILocation(line: 158, column: 20, scope: !491, atomGroup: 16, atomRank: 1)
!494 = !DILocation(line: 159, column: 16, scope: !491, atomGroup: 17, atomRank: 2)
!495 = !DILocation(line: 159, column: 9, scope: !491, atomGroup: 17, atomRank: 1)
!496 = !DILocation(line: 161, column: 16, scope: !13, atomGroup: 18, atomRank: 1)
!497 = !DILocalVariable(name: "mbi", scope: !498, file: !2, line: 60, type: !510)
!498 = distinct !DISubprogram(name: "low_alloc", scope: !2, file: !2, line: 58, type: !499, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !501, keyInstructions: true)
!499 = !DISubroutineType(types: !500)
!500 = !{!57, !220}
!501 = !{!502, !503, !497, !504, !506, !507}
!502 = !DILocalVariable(name: "size", arg: 1, scope: !498, file: !2, line: 58, type: !220)
!503 = !DILocalVariable(name: "addr", scope: !498, file: !2, line: 59, type: !217)
!504 = !DILocalVariable(name: "base", scope: !505, file: !2, line: 64, type: !217)
!505 = distinct !DILexicalBlock(scope: !498, file: !2, line: 63, column: 86)
!506 = !DILocalVariable(name: "end", scope: !505, file: !2, line: 65, type: !217)
!507 = !DILocalVariable(name: "p", scope: !508, file: !2, line: 67, type: !57)
!508 = distinct !DILexicalBlock(scope: !509, file: !2, line: 66, column: 87)
!509 = distinct !DILexicalBlock(scope: !505, file: !2, line: 66, column: 13)
!510 = !DIDerivedType(tag: DW_TAG_typedef, name: "MEMORY_BASIC_INFORMATION", file: !25, line: 4806, baseType: !511)
!511 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_MEMORY_BASIC_INFORMATION", file: !25, line: 4798, size: 384, elements: !512)
!512 = !{!513, !514, !515, !516, !518, !519, !520}
!513 = !DIDerivedType(tag: DW_TAG_member, name: "BaseAddress", scope: !511, file: !25, line: 4799, baseType: !56, size: 64)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "AllocationBase", scope: !511, file: !25, line: 4800, baseType: !56, size: 64, offset: 64)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "AllocationProtect", scope: !511, file: !25, line: 4801, baseType: !50, size: 32, offset: 128)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "RegionSize", scope: !511, file: !25, line: 4802, baseType: !517, size: 64, offset: 192)
!517 = !DIDerivedType(tag: DW_TAG_typedef, name: "SIZE_T", file: !62, line: 147, baseType: !61)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "State", scope: !511, file: !25, line: 4803, baseType: !50, size: 32, offset: 256)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "Protect", scope: !511, file: !25, line: 4804, baseType: !50, size: 32, offset: 288)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "Type", scope: !511, file: !25, line: 4805, baseType: !50, size: 32, offset: 320)
!521 = !DILocation(line: 0, scope: !498, inlinedAt: !522)
!522 = distinct !DILocation(line: 162, column: 13, scope: !13)
!523 = !DILocation(line: 60, column: 5, scope: !498, inlinedAt: !522)
!524 = !DILocation(line: 63, column: 31, scope: !498, inlinedAt: !522, atomGroup: 72, atomRank: 1)
!525 = !DILocation(line: 63, column: 47, scope: !498, inlinedAt: !522)
!526 = !DILocation(line: 63, column: 34, scope: !498, inlinedAt: !522)
!527 = !DILocation(line: 63, column: 80, scope: !498, inlinedAt: !522)
!528 = !DILocation(line: 63, column: 5, scope: !498, inlinedAt: !522, atomGroup: 4, atomRank: 1)
!529 = !DILocation(line: 64, column: 42, scope: !505, inlinedAt: !522)
!530 = !DILocation(line: 64, column: 27, scope: !505, inlinedAt: !522)
!531 = !DILocation(line: 64, column: 54, scope: !505, inlinedAt: !522)
!532 = !DILocation(line: 64, column: 64, scope: !505, inlinedAt: !522, atomGroup: 5, atomRank: 2)
!533 = !DILocation(line: 0, scope: !505, inlinedAt: !522)
!534 = !DILocation(line: 65, column: 58, scope: !505, inlinedAt: !522)
!535 = !DILocation(line: 65, column: 52, scope: !505, inlinedAt: !522, atomGroup: 6, atomRank: 2)
!536 = !DILocation(line: 66, column: 17, scope: !509, inlinedAt: !522)
!537 = !DILocation(line: 66, column: 23, scope: !509, inlinedAt: !522, atomGroup: 7, atomRank: 2)
!538 = !DILocation(line: 66, column: 34, scope: !509, inlinedAt: !522, atomGroup: 7, atomRank: 1)
!539 = !DILocation(line: 66, column: 42, scope: !509, inlinedAt: !522)
!540 = !DILocation(line: 66, column: 49, scope: !509, inlinedAt: !522, atomGroup: 8, atomRank: 2)
!541 = !DILocation(line: 66, column: 56, scope: !509, inlinedAt: !522, atomGroup: 8, atomRank: 1)
!542 = !DILocation(line: 67, column: 36, scope: !508, inlinedAt: !522)
!543 = !DILocation(line: 67, column: 23, scope: !508, inlinedAt: !522, atomGroup: 10, atomRank: 2)
!544 = !DILocation(line: 0, scope: !508, inlinedAt: !522)
!545 = !DILocation(line: 68, column: 19, scope: !546, inlinedAt: !522, atomGroup: 11, atomRank: 2)
!546 = distinct !DILexicalBlock(scope: !508, file: !2, line: 68, column: 17)
!547 = !DILocation(line: 72, column: 20, scope: !505, inlinedAt: !522, atomGroup: 14, atomRank: 2)
!548 = !DILocation(line: 72, column: 16, scope: !505, inlinedAt: !522, atomGroup: 14, atomRank: 1)
!549 = !DILocation(line: 63, column: 17, scope: !498, inlinedAt: !522, atomGroup: 3, atomRank: 2)
!550 = !DILocation(line: 63, column: 31, scope: !498, inlinedAt: !522, atomGroup: 3, atomRank: 1)
!551 = !DILocation(line: 75, column: 1, scope: !498, inlinedAt: !522)
!552 = distinct !DIAssignID()
!553 = !DILocation(line: 164, column: 18, scope: !554)
!554 = distinct !DILexicalBlock(scope: !555, file: !2, line: 163, column: 31)
!555 = distinct !DILexicalBlock(scope: !13, file: !2, line: 163, column: 9)
!556 = !DILocation(line: 164, column: 9, scope: !554)
!557 = !DILocation(line: 165, column: 9, scope: !554, atomGroup: 21, atomRank: 1)
!558 = !DILocation(line: 167, column: 28, scope: !13, atomGroup: 22, atomRank: 2)
!559 = !DILocation(line: 167, column: 10, scope: !13)
!560 = !DILocation(line: 167, column: 20, scope: !13, atomGroup: 22, atomRank: 1)
!561 = !DILocation(line: 168, column: 10, scope: !13)
!562 = !DILocation(line: 168, column: 21, scope: !13, atomGroup: 23, atomRank: 1)
!563 = !DILocation(line: 169, column: 14, scope: !13, atomGroup: 24, atomRank: 1)
!564 = !DILocation(line: 170, column: 19, scope: !13, atomGroup: 25, atomRank: 1)
!565 = !DILocation(line: 171, column: 16, scope: !13, atomGroup: 26, atomRank: 1)
!566 = !DILocation(line: 172, column: 5, scope: !13)
!567 = !DILocation(line: 173, column: 20, scope: !13, atomGroup: 27, atomRank: 1)
!568 = !DILocation(line: 174, column: 21, scope: !13, atomGroup: 28, atomRank: 1)
!569 = !DILocation(line: 175, column: 14, scope: !13, atomGroup: 29, atomRank: 1)
!570 = !DILocation(line: 176, column: 12, scope: !13, atomGroup: 30, atomRank: 2)
!571 = !DILocation(line: 176, column: 5, scope: !13, atomGroup: 30, atomRank: 1)
!572 = !DILocation(line: 177, column: 1, scope: !13)
!573 = !DILocation(line: 177, column: 1, scope: !13, atomGroup: 31, atomRank: 1)
!574 = !DISubprogram(name: "getenv", scope: !575, file: !575, line: 441, type: !576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!575 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!576 = !DISubroutineType(types: !577)
!577 = !{!18, !437}
!578 = !DISubprogram(name: "Match_SignTest", scope: !2, file: !2, line: 147, type: !579, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!579 = !DISubroutineType(types: !580)
!580 = !{!16}
!581 = !DISubprogram(name: "__real_main", scope: !2, file: !2, line: 123, type: !14, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!582 = distinct !DISubprogram(name: "fprintf", scope: !583, file: !583, line: 343, type: !584, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !598, keyInstructions: true)
!583 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!584 = !DISubroutineType(cc: DW_CC_nocall, types: !585)
!585 = !{!16, !586, !437, null}
!586 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !587, size: 64)
!587 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !583, line: 34, baseType: !588)
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !583, line: 24, size: 384, align: 64, elements: !589)
!589 = !{!590, !591, !592, !593, !594, !595, !596, !597}
!590 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !588, file: !583, line: 25, baseType: !18, size: 64)
!591 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !588, file: !583, line: 26, baseType: !16, size: 32, offset: 64)
!592 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !588, file: !583, line: 27, baseType: !18, size: 64, offset: 128)
!593 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !588, file: !583, line: 28, baseType: !16, size: 32, offset: 192)
!594 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !588, file: !583, line: 29, baseType: !16, size: 32, offset: 224)
!595 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !588, file: !583, line: 30, baseType: !16, size: 32, offset: 256)
!596 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !588, file: !583, line: 31, baseType: !16, size: 32, offset: 288)
!597 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !588, file: !583, line: 32, baseType: !18, size: 64, offset: 320)
!598 = !{!599, !600, !601, !602}
!599 = !DILocalVariable(name: "__stream", arg: 1, scope: !582, file: !583, line: 343, type: !586)
!600 = !DILocalVariable(name: "__format", arg: 2, scope: !582, file: !583, line: 343, type: !437)
!601 = !DILocalVariable(name: "__retval", scope: !582, file: !583, line: 345, type: !16)
!602 = !DILocalVariable(name: "__local_argv", scope: !582, file: !583, line: 346, type: !603)
!603 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !2, baseType: !18)
!604 = distinct !DIAssignID()
!605 = !DILocation(line: 0, scope: !582)
!606 = !DILocation(line: 346, column: 3, scope: !582)
!607 = !DILocation(line: 346, column: 35, scope: !582)
!608 = !DILocation(line: 347, column: 52, scope: !582)
!609 = !DILocation(line: 347, column: 14, scope: !582, atomGroup: 1, atomRank: 2)
!610 = !DILocation(line: 348, column: 3, scope: !582)
!611 = !DILocation(line: 350, column: 1, scope: !582)
!612 = !DILocation(line: 349, column: 3, scope: !582, atomGroup: 3, atomRank: 1)
!613 = !DISubprogram(name: "__acrt_iob_func", scope: !583, file: !583, line: 80, type: !614, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!614 = !DISubroutineType(types: !615)
!615 = !{!586, !208}
!616 = !DISubprogram(name: "Port_CallOnStack", scope: !2, file: !2, line: 124, type: !617, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!617 = !DISubroutineType(types: !618)
!618 = !{null, !619, !57}
!619 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !266, size: 64)
!620 = distinct !DISubprogram(name: "game_main", scope: !2, file: !2, line: 133, type: !266, scopeLine: 133, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!621 = !DILocation(line: 134, column: 27, scope: !620)
!622 = !DILocation(line: 134, column: 34, scope: !620)
!623 = !DILocation(line: 134, column: 15, scope: !620, atomGroup: 1, atomRank: 2)
!624 = !DILocation(line: 134, column: 13, scope: !620, atomGroup: 1, atomRank: 1)
!625 = !DILocation(line: 135, column: 1, scope: !620, atomGroup: 2, atomRank: 1)
!626 = distinct !DISubprogram(name: "Port_LowRegionSize", scope: !2, file: !2, line: 519, type: !627, scopeLine: 519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!627 = !DISubroutineType(types: !628)
!628 = !{!219}
!629 = !DILocation(line: 521, column: 5, scope: !626, atomGroup: 1, atomRank: 1)
!630 = distinct !DISubprogram(name: "Port_GameBigAlloc", scope: !2, file: !2, line: 535, type: !631, scopeLine: 535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !633, keyInstructions: true)
!631 = !DISubroutineType(types: !632)
!632 = !{!208, !16}
!633 = !{!634}
!634 = !DILocalVariable(name: "size", arg: 1, scope: !630, file: !2, line: 535, type: !16)
!635 = !DILocation(line: 0, scope: !630)
!636 = !DILocation(line: 537, column: 49, scope: !630)
!637 = !DILocation(line: 537, column: 35, scope: !630, atomGroup: 1, atomRank: 4)
!638 = !DILocation(line: 537, column: 23, scope: !630, atomGroup: 1, atomRank: 3)
!639 = !DILocation(line: 537, column: 13, scope: !630, atomGroup: 1, atomRank: 2)
!640 = !DILocation(line: 537, column: 5, scope: !630, atomGroup: 1, atomRank: 1)
!641 = distinct !DISubprogram(name: "Port_LowAlloc", scope: !2, file: !2, line: 686, type: !499, scopeLine: 686, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !642, keyInstructions: true)
!642 = !{!643, !644, !645, !646, !647}
!643 = !DILocalVariable(name: "size", arg: 1, scope: !641, file: !2, line: 686, type: !220)
!644 = !DILocalVariable(name: "total", scope: !641, file: !2, line: 692, type: !220)
!645 = !DILocalVariable(name: "p", scope: !641, file: !2, line: 693, type: !223)
!646 = !DILocalVariable(name: "i", scope: !641, file: !2, line: 694, type: !16)
!647 = !DILocalVariable(name: "grow", scope: !648, file: !2, line: 721, type: !220)
!648 = distinct !DILexicalBlock(scope: !649, file: !2, line: 720, column: 39)
!649 = distinct !DILexicalBlock(scope: !650, file: !2, line: 720, column: 13)
!650 = distinct !DILexicalBlock(scope: !651, file: !2, line: 712, column: 27)
!651 = distinct !DILexicalBlock(scope: !641, file: !2, line: 712, column: 9)
!652 = !DILocation(line: 0, scope: !641)
!653 = !DILocation(line: 699, column: 5, scope: !641)
!654 = !DILocation(line: 699, column: 12, scope: !641)
!655 = !DILocation(line: 699, column: 5, scope: !641, atomGroup: 5, atomRank: 1)
!656 = !DILocation(line: 699, column: 5, scope: !641, atomGroup: 6, atomRank: 1)
!657 = !DILocation(line: 692, column: 31, scope: !641)
!658 = !DILocation(line: 692, column: 38, scope: !641, atomGroup: 1, atomRank: 2)
!659 = !DILocation(line: 696, column: 15, scope: !660, atomGroup: 3, atomRank: 2)
!660 = distinct !DILexicalBlock(scope: !641, file: !2, line: 696, column: 9)
!661 = !DILocation(line: 696, column: 15, scope: !660, atomGroup: 3, atomRank: 1)
!662 = !DILocation(line: 701, column: 9, scope: !663)
!663 = distinct !DILexicalBlock(scope: !641, file: !2, line: 701, column: 9)
!664 = !DILocation(line: 701, column: 19, scope: !663, atomGroup: 7, atomRank: 2)
!665 = !DILocation(line: 701, column: 19, scope: !663, atomGroup: 7, atomRank: 1)
!666 = !DILocation(line: 702, column: 9, scope: !667)
!667 = distinct !DILexicalBlock(scope: !663, file: !2, line: 701, column: 35)
!668 = !DILocation(line: 703, column: 5, scope: !667)
!669 = !DILocation(line: 704, column: 19, scope: !670, atomGroup: 81, atomRank: 1)
!670 = distinct !DILexicalBlock(scope: !671, file: !2, line: 704, column: 5)
!671 = distinct !DILexicalBlock(scope: !641, file: !2, line: 704, column: 5)
!672 = !DILocation(line: 704, column: 5, scope: !671, atomGroup: 82, atomRank: 1)
!673 = !DILocation(line: 704, column: 19, scope: !670, atomGroup: 9, atomRank: 1)
!674 = !DILocation(line: 704, column: 5, scope: !671)
!675 = !DILocation(line: 705, column: 13, scope: !676)
!676 = distinct !DILexicalBlock(scope: !677, file: !2, line: 705, column: 13)
!677 = distinct !DILexicalBlock(scope: !670, file: !2, line: 704, column: 37)
!678 = !DILocation(line: 705, column: 25, scope: !676)
!679 = !DILocation(line: 705, column: 30, scope: !676, atomGroup: 11, atomRank: 2)
!680 = !DILocation(line: 705, column: 39, scope: !676, atomGroup: 11, atomRank: 1)
!681 = !DILocation(line: 705, column: 54, scope: !676)
!682 = !DILocation(line: 705, column: 59, scope: !676, atomGroup: 12, atomRank: 2)
!683 = !DILocation(line: 705, column: 39, scope: !676, atomGroup: 12, atomRank: 1)
!684 = !DILocation(line: 704, column: 33, scope: !670, atomGroup: 16, atomRank: 2)
!685 = !DILocation(line: 704, column: 5, scope: !671, atomGroup: 10, atomRank: 1)
!686 = distinct !{!686, !674, !687}
!687 = !DILocation(line: 711, column: 5, scope: !671)
!688 = !DILocation(line: 707, column: 32, scope: !689, atomGroup: 14, atomRank: 2)
!689 = distinct !DILexicalBlock(scope: !676, file: !2, line: 705, column: 75)
!690 = !DILocation(line: 707, column: 30, scope: !689, atomGroup: 14, atomRank: 1)
!691 = !DILocation(line: 712, column: 11, scope: !651, atomGroup: 18, atomRank: 1)
!692 = !DILocation(line: 713, column: 22, scope: !693)
!693 = distinct !DILexicalBlock(scope: !650, file: !2, line: 713, column: 13)
!694 = !DILocation(line: 713, column: 32, scope: !693)
!695 = !DILocation(line: 713, column: 48, scope: !693)
!696 = !DILocation(line: 713, column: 46, scope: !693)
!697 = !DILocation(line: 713, column: 58, scope: !693, atomGroup: 19, atomRank: 2)
!698 = !DILocation(line: 713, column: 58, scope: !693, atomGroup: 19, atomRank: 1)
!699 = !DILocation(line: 714, column: 22, scope: !700)
!700 = distinct !DILexicalBlock(scope: !693, file: !2, line: 713, column: 67)
!701 = !DILocation(line: 714, column: 13, scope: !700)
!702 = !DILocation(line: 715, column: 13, scope: !700)
!703 = !DILocation(line: 718, column: 18, scope: !650, atomGroup: 21, atomRank: 2)
!704 = !DILocation(line: 718, column: 18, scope: !650, atomGroup: 21, atomRank: 1)
!705 = !DILocation(line: 720, column: 24, scope: !649)
!706 = !DILocation(line: 720, column: 22, scope: !649, atomGroup: 22, atomRank: 2)
!707 = !DILocation(line: 720, column: 22, scope: !649, atomGroup: 22, atomRank: 1)
!708 = !DILocation(line: 721, column: 46, scope: !648)
!709 = !DILocation(line: 721, column: 63, scope: !648)
!710 = !DILocation(line: 721, column: 74, scope: !648, atomGroup: 23, atomRank: 2)
!711 = !DILocation(line: 0, scope: !648)
!712 = !DILocation(line: 722, column: 50, scope: !713)
!713 = distinct !DILexicalBlock(scope: !648, file: !2, line: 722, column: 17)
!714 = !DILocation(line: 722, column: 67, scope: !713, atomGroup: 24, atomRank: 1)
!715 = !DILocation(line: 725, column: 17, scope: !716)
!716 = distinct !DILexicalBlock(scope: !648, file: !2, line: 725, column: 17)
!717 = !DILocation(line: 725, column: 65, scope: !716, atomGroup: 26, atomRank: 2)
!718 = !DILocation(line: 725, column: 65, scope: !716, atomGroup: 26, atomRank: 1)
!719 = !DILocation(line: 726, column: 26, scope: !720)
!720 = distinct !DILexicalBlock(scope: !716, file: !2, line: 725, column: 81)
!721 = !DILocation(line: 726, column: 17, scope: !720)
!722 = !DILocation(line: 727, column: 17, scope: !720)
!723 = !DILocation(line: 729, column: 27, scope: !648)
!724 = !DILocation(line: 729, column: 27, scope: !648, atomGroup: 27, atomRank: 2)
!725 = !DILocation(line: 729, column: 27, scope: !648, atomGroup: 27, atomRank: 1)
!726 = !DILocation(line: 730, column: 9, scope: !648)
!727 = !DILocation(line: 737, column: 10, scope: !641, atomGroup: 28, atomRank: 1)
!728 = !DILocation(line: 738, column: 5, scope: !641)
!729 = !DILocation(line: 739, column: 14, scope: !641, atomGroup: 30, atomRank: 2)
!730 = !DILocation(line: 739, column: 5, scope: !641, atomGroup: 30, atomRank: 1)
!731 = distinct !DISubprogram(name: "Port_GameBigFree", scope: !2, file: !2, line: 545, type: !732, scopeLine: 545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !734, keyInstructions: true)
!732 = !DISubroutineType(types: !733)
!733 = !{!16, !208}
!734 = !{!735}
!735 = !DILocalVariable(name: "addr", arg: 1, scope: !731, file: !2, line: 545, type: !208)
!736 = !DILocation(line: 0, scope: !731)
!737 = !DILocation(line: 547, column: 9, scope: !738)
!738 = distinct !DILexicalBlock(scope: !731, file: !2, line: 547, column: 9)
!739 = !DILocation(line: 547, column: 19, scope: !738, atomGroup: 1, atomRank: 2)
!740 = !DILocation(line: 547, column: 34, scope: !738, atomGroup: 1, atomRank: 1)
!741 = !DILocation(line: 547, column: 56, scope: !738)
!742 = !DILocation(line: 547, column: 46, scope: !738)
!743 = !DILocation(line: 547, column: 42, scope: !738, atomGroup: 2, atomRank: 2)
!744 = !DILocation(line: 547, column: 80, scope: !738, atomGroup: 2, atomRank: 1)
!745 = !DILocalVariable(name: "addr", arg: 1, scope: !746, file: !2, line: 745, type: !57)
!746 = distinct !DISubprogram(name: "Port_LowFree", scope: !2, file: !2, line: 745, type: !747, scopeLine: 745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !749, keyInstructions: true)
!747 = !DISubroutineType(types: !748)
!748 = !{null, !57}
!749 = !{!745, !750, !753, !754}
!750 = !DILocalVariable(name: "p", scope: !751, file: !2, line: 748, type: !223)
!751 = distinct !DILexicalBlock(scope: !752, file: !2, line: 747, column: 30)
!752 = distinct !DILexicalBlock(scope: !746, file: !2, line: 747, column: 9)
!753 = !DILocalVariable(name: "total", scope: !751, file: !2, line: 748, type: !224)
!754 = !DILocalVariable(name: "i", scope: !751, file: !2, line: 749, type: !16)
!755 = !DILocation(line: 0, scope: !746, inlinedAt: !756)
!756 = distinct !DILocation(line: 548, column: 9, scope: !757)
!757 = distinct !DILexicalBlock(scope: !738, file: !2, line: 547, column: 140)
!758 = !DILocation(line: 747, column: 14, scope: !752, inlinedAt: !756, atomGroup: 1, atomRank: 2)
!759 = !DILocation(line: 747, column: 14, scope: !752, inlinedAt: !756, atomGroup: 1, atomRank: 1)
!760 = !DILocation(line: 548, column: 31, scope: !757)
!761 = !DILocation(line: 548, column: 23, scope: !757)
!762 = !DILocation(line: 748, column: 40, scope: !751, inlinedAt: !756, atomGroup: 2, atomRank: 2)
!763 = !DILocation(line: 0, scope: !751, inlinedAt: !756)
!764 = !DILocation(line: 748, column: 53, scope: !751, inlinedAt: !756, atomGroup: 3, atomRank: 2)
!765 = !DILocation(line: 750, column: 9, scope: !751, inlinedAt: !756)
!766 = !DILocation(line: 750, column: 16, scope: !751, inlinedAt: !756)
!767 = !DILocation(line: 750, column: 9, scope: !751, inlinedAt: !756, atomGroup: 4, atomRank: 1)
!768 = !DILocation(line: 750, column: 9, scope: !751, inlinedAt: !756, atomGroup: 5, atomRank: 1)
!769 = !DILocation(line: 752, column: 23, scope: !770, inlinedAt: !756, atomGroup: 83, atomRank: 2)
!770 = distinct !DILexicalBlock(scope: !771, file: !2, line: 752, column: 9)
!771 = distinct !DILexicalBlock(scope: !751, file: !2, line: 752, column: 9)
!772 = !DILocation(line: 752, column: 35, scope: !770, inlinedAt: !756, atomGroup: 83, atomRank: 1)
!773 = !DILocation(line: 752, column: 23, scope: !770, inlinedAt: !756, atomGroup: 7, atomRank: 2)
!774 = !DILocation(line: 752, column: 9, scope: !771, inlinedAt: !756)
!775 = !DILocation(line: 752, column: 38, scope: !770, inlinedAt: !756)
!776 = !DILocation(line: 752, column: 50, scope: !770, inlinedAt: !756)
!777 = !DILocation(line: 752, column: 55, scope: !770, inlinedAt: !756)
!778 = !DILocation(line: 752, column: 9, scope: !771, inlinedAt: !756, atomGroup: 8, atomRank: 1)
!779 = !DILocation(line: 752, column: 66, scope: !770, inlinedAt: !756, atomGroup: 9, atomRank: 2)
!780 = !DILocation(line: 752, column: 35, scope: !770, inlinedAt: !756, atomGroup: 7, atomRank: 1)
!781 = distinct !{!781, !774, !782}
!782 = !DILocation(line: 753, column: 9, scope: !771, inlinedAt: !756)
!783 = !DILocation(line: 754, column: 15, scope: !784, inlinedAt: !756, atomGroup: 11, atomRank: 2)
!784 = distinct !DILexicalBlock(scope: !751, file: !2, line: 754, column: 13)
!785 = !DILocation(line: 752, scope: !771, inlinedAt: !756, atomGroup: 6, atomRank: 1)
!786 = !DILocation(line: 754, column: 28, scope: !784, inlinedAt: !756, atomGroup: 11, atomRank: 1)
!787 = !DILocation(line: 755, column: 13, scope: !788, inlinedAt: !756)
!788 = distinct !DILexicalBlock(scope: !784, file: !2, line: 754, column: 54)
!789 = !DILocation(line: 755, column: 38, scope: !788, inlinedAt: !756, atomGroup: 13, atomRank: 1)
!790 = !DILocation(line: 756, column: 33, scope: !788, inlinedAt: !756)
!791 = !DILocation(line: 756, column: 38, scope: !788, inlinedAt: !756, atomGroup: 14, atomRank: 1)
!792 = !DILocation(line: 757, column: 22, scope: !788, inlinedAt: !756, atomGroup: 15, atomRank: 2)
!793 = !DILocation(line: 757, column: 22, scope: !788, inlinedAt: !756, atomGroup: 15, atomRank: 1)
!794 = !DILocation(line: 758, column: 9, scope: !788, inlinedAt: !756)
!795 = !DILocation(line: 759, column: 17, scope: !796, inlinedAt: !756)
!796 = distinct !DILexicalBlock(scope: !751, file: !2, line: 759, column: 13)
!797 = !DILocation(line: 759, column: 15, scope: !796, inlinedAt: !756, atomGroup: 16, atomRank: 2)
!798 = !DILocation(line: 759, column: 15, scope: !796, inlinedAt: !756, atomGroup: 16, atomRank: 1)
!799 = !DILocation(line: 760, column: 27, scope: !800, inlinedAt: !756)
!800 = distinct !DILexicalBlock(scope: !796, file: !2, line: 759, column: 28)
!801 = !DILocation(line: 760, column: 39, scope: !800, inlinedAt: !756)
!802 = !DILocation(line: 760, column: 39, scope: !800, inlinedAt: !756, atomGroup: 17, atomRank: 2)
!803 = !DILocation(line: 760, column: 25, scope: !800, inlinedAt: !756, atomGroup: 17, atomRank: 1)
!804 = !DILocation(line: 761, column: 30, scope: !800, inlinedAt: !756, atomGroup: 18, atomRank: 1)
!805 = !DILocation(line: 762, column: 9, scope: !800, inlinedAt: !756)
!806 = !DILocation(line: 763, column: 9, scope: !751, inlinedAt: !756)
!807 = !DILocation(line: 764, column: 5, scope: !751, inlinedAt: !756)
!808 = !DILocation(line: 555, column: 1, scope: !731, atomGroup: 6, atomRank: 1)
!809 = !DILocation(line: 0, scope: !746)
!810 = !DILocation(line: 747, column: 14, scope: !752, atomGroup: 1, atomRank: 2)
!811 = !DILocation(line: 747, column: 14, scope: !752, atomGroup: 1, atomRank: 1)
!812 = !DILocation(line: 748, column: 40, scope: !751, atomGroup: 2, atomRank: 2)
!813 = !DILocation(line: 0, scope: !751)
!814 = !DILocation(line: 748, column: 53, scope: !751, atomGroup: 3, atomRank: 2)
!815 = !DILocation(line: 750, column: 9, scope: !751)
!816 = !DILocation(line: 750, column: 16, scope: !751)
!817 = !DILocation(line: 750, column: 9, scope: !751, atomGroup: 4, atomRank: 1)
!818 = !DILocation(line: 750, column: 9, scope: !751, atomGroup: 5, atomRank: 1)
!819 = !DILocation(line: 752, column: 23, scope: !770, atomGroup: 83, atomRank: 2)
!820 = !DILocation(line: 752, column: 35, scope: !770, atomGroup: 83, atomRank: 1)
!821 = !DILocation(line: 752, column: 23, scope: !770, atomGroup: 7, atomRank: 2)
!822 = !DILocation(line: 752, column: 9, scope: !771)
!823 = !DILocation(line: 752, column: 38, scope: !770)
!824 = !DILocation(line: 752, column: 50, scope: !770)
!825 = !DILocation(line: 752, column: 55, scope: !770)
!826 = !DILocation(line: 752, column: 9, scope: !771, atomGroup: 8, atomRank: 1)
!827 = !DILocation(line: 752, column: 66, scope: !770, atomGroup: 9, atomRank: 2)
!828 = !DILocation(line: 752, column: 35, scope: !770, atomGroup: 7, atomRank: 1)
!829 = distinct !{!829, !822, !830}
!830 = !DILocation(line: 753, column: 9, scope: !771)
!831 = !DILocation(line: 754, column: 15, scope: !784, atomGroup: 11, atomRank: 2)
!832 = !DILocation(line: 752, scope: !771, atomGroup: 6, atomRank: 1)
!833 = !DILocation(line: 754, column: 28, scope: !784, atomGroup: 11, atomRank: 1)
!834 = !DILocation(line: 755, column: 13, scope: !788)
!835 = !DILocation(line: 755, column: 38, scope: !788, atomGroup: 13, atomRank: 1)
!836 = !DILocation(line: 756, column: 33, scope: !788)
!837 = !DILocation(line: 756, column: 38, scope: !788, atomGroup: 14, atomRank: 1)
!838 = !DILocation(line: 757, column: 22, scope: !788, atomGroup: 15, atomRank: 2)
!839 = !DILocation(line: 757, column: 22, scope: !788, atomGroup: 15, atomRank: 1)
!840 = !DILocation(line: 758, column: 9, scope: !788)
!841 = !DILocation(line: 759, column: 17, scope: !796)
!842 = !DILocation(line: 759, column: 15, scope: !796, atomGroup: 16, atomRank: 2)
!843 = !DILocation(line: 759, column: 15, scope: !796, atomGroup: 16, atomRank: 1)
!844 = !DILocation(line: 760, column: 27, scope: !800)
!845 = !DILocation(line: 760, column: 39, scope: !800)
!846 = !DILocation(line: 760, column: 39, scope: !800, atomGroup: 17, atomRank: 2)
!847 = !DILocation(line: 760, column: 25, scope: !800, atomGroup: 17, atomRank: 1)
!848 = !DILocation(line: 761, column: 30, scope: !800, atomGroup: 18, atomRank: 1)
!849 = !DILocation(line: 762, column: 9, scope: !800)
!850 = !DILocation(line: 763, column: 9, scope: !751)
!851 = !DILocation(line: 764, column: 5, scope: !751)
!852 = !DILocation(line: 768, column: 1, scope: !746, atomGroup: 19, atomRank: 1)
!853 = distinct !DISubprogram(name: "Port_StateExtra", scope: !2, file: !2, line: 557, type: !854, scopeLine: 557, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !857, keyInstructions: true)
!854 = !DISubroutineType(types: !855)
!855 = !{!16, !200, !856, !16}
!856 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 64)
!857 = !{!858, !859, !860, !861}
!858 = !DILocalVariable(name: "p", arg: 1, scope: !853, file: !2, line: 557, type: !200)
!859 = !DILocalVariable(name: "n", arg: 2, scope: !853, file: !2, line: 557, type: !856)
!860 = !DILocalVariable(name: "max", arg: 3, scope: !853, file: !2, line: 557, type: !16)
!861 = !DILocalVariable(name: "k", scope: !853, file: !2, line: 558, type: !16)
!862 = !DILocation(line: 0, scope: !853)
!863 = !DILocation(line: 560, column: 13, scope: !864, atomGroup: 2, atomRank: 2)
!864 = distinct !DILexicalBlock(scope: !853, file: !2, line: 560, column: 9)
!865 = !DILocation(line: 560, column: 18, scope: !864, atomGroup: 2, atomRank: 1)
!866 = !DILocation(line: 561, column: 14, scope: !867, atomGroup: 4, atomRank: 1)
!867 = distinct !DILexicalBlock(scope: !864, file: !2, line: 560, column: 47)
!868 = !DILocation(line: 561, column: 34, scope: !867, atomGroup: 5, atomRank: 1)
!869 = !DILocation(line: 562, column: 9, scope: !867)
!870 = !DILocation(line: 562, column: 14, scope: !867, atomGroup: 7, atomRank: 1)
!871 = !DILocation(line: 562, column: 26, scope: !867)
!872 = !DILocation(line: 562, column: 33, scope: !867, atomGroup: 8, atomRank: 1)
!873 = !DILocation(line: 563, column: 9, scope: !867)
!874 = !DILocation(line: 563, column: 14, scope: !867, atomGroup: 10, atomRank: 1)
!875 = !DILocation(line: 563, column: 28, scope: !867)
!876 = !DILocation(line: 563, column: 35, scope: !867, atomGroup: 11, atomRank: 1)
!877 = !DILocation(line: 564, column: 9, scope: !867)
!878 = !DILocation(line: 564, column: 14, scope: !867, atomGroup: 13, atomRank: 1)
!879 = !DILocation(line: 564, column: 45, scope: !867)
!880 = !DILocation(line: 564, column: 54, scope: !867)
!881 = !DILocation(line: 564, column: 54, scope: !867, atomGroup: 14, atomRank: 2)
!882 = !DILocation(line: 564, column: 27, scope: !867)
!883 = !DILocation(line: 564, column: 34, scope: !867, atomGroup: 14, atomRank: 1)
!884 = !DILocation(line: 565, column: 5, scope: !867)
!885 = !DILocation(line: 569, column: 5, scope: !853, atomGroup: 17, atomRank: 1)
!886 = distinct !DISubprogram(name: "Port_GameStackTop", scope: !2, file: !2, line: 571, type: !887, scopeLine: 571, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!887 = !DISubroutineType(types: !888)
!888 = !{!205}
!889 = !DILocation(line: 573, column: 12, scope: !886, atomGroup: 1, atomRank: 2)
!890 = !DILocation(line: 573, column: 5, scope: !886, atomGroup: 1, atomRank: 1)
!891 = distinct !DISubprogram(name: "Port_HeapRegion", scope: !2, file: !2, line: 580, type: !892, scopeLine: 580, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !896, keyInstructions: true)
!892 = !DISubroutineType(types: !893)
!893 = !{null, !894, !895}
!894 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !205, size: 64)
!895 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !219, size: 64)
!896 = !{!897, !898}
!897 = !DILocalVariable(name: "base", arg: 1, scope: !891, file: !2, line: 580, type: !894)
!898 = !DILocalVariable(name: "size", arg: 2, scope: !891, file: !2, line: 580, type: !895)
!899 = !DILocation(line: 0, scope: !891)
!900 = !DILocation(line: 581, column: 55, scope: !891)
!901 = !DILocation(line: 581, column: 64, scope: !891, atomGroup: 1, atomRank: 4)
!902 = !DILocation(line: 581, column: 33, scope: !891, atomGroup: 1, atomRank: 3)
!903 = !DILocation(line: 581, column: 25, scope: !891, atomGroup: 1, atomRank: 2)
!904 = !DILocation(line: 581, column: 11, scope: !891, atomGroup: 1, atomRank: 1)
!905 = !DILocation(line: 582, column: 11, scope: !891, atomGroup: 2, atomRank: 1)
!906 = !DILocation(line: 583, column: 1, scope: !891, atomGroup: 3, atomRank: 1)
!907 = distinct !DIAssignID()
!908 = distinct !DIAssignID()
!909 = !DILocalVariable(name: "exe", scope: !910, file: !2, line: 387, type: !934)
!910 = distinct !DISubprogram(name: "Port_LoadGameData", scope: !2, file: !2, line: 386, type: !266, scopeLine: 386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !911, keyInstructions: true)
!911 = !{!909, !912, !916, !917, !918, !919, !921, !922, !923, !925, !926, !927, !928, !929, !930, !931, !937, !938, !939, !940, !942, !946, !948, !949, !956}
!912 = !DILocalVariable(name: "path", scope: !910, file: !2, line: 387, type: !913)
!913 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 9600, elements: !914)
!914 = !{!915}
!915 = !DISubrange(count: 1200)
!916 = !DILocalVariable(name: "root", scope: !910, file: !2, line: 388, type: !437)
!917 = !DILocalVariable(name: "list", scope: !910, file: !2, line: 389, type: !205)
!918 = !DILocalVariable(name: "elf", scope: !910, file: !2, line: 389, type: !205)
!919 = !DILocalVariable(name: "src", scope: !910, file: !2, line: 389, type: !920)
!920 = !DICompositeType(tag: DW_TAG_array_type, baseType: !205, size: 128, elements: !158)
!921 = !DILocalVariable(name: "listSize", scope: !910, file: !2, line: 390, type: !220)
!922 = !DILocalVariable(name: "elfSize", scope: !910, file: !2, line: 390, type: !220)
!923 = !DILocalVariable(name: "srcSize", scope: !910, file: !2, line: 390, type: !924)
!924 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 128, elements: !158)
!925 = !DILocalVariable(name: "hash", scope: !910, file: !2, line: 391, type: !224)
!926 = !DILocalVariable(name: "want", scope: !910, file: !2, line: 391, type: !224)
!927 = !DILocalVariable(name: "count", scope: !910, file: !2, line: 392, type: !219)
!928 = !DILocalVariable(name: "i", scope: !910, file: !2, line: 392, type: !219)
!929 = !DILocalVariable(name: "k", scope: !910, file: !2, line: 392, type: !219)
!930 = !DILocalVariable(name: "n", scope: !910, file: !2, line: 394, type: !228)
!931 = !DILocalVariable(name: "dir", scope: !932, file: !2, line: 409, type: !934)
!932 = distinct !DILexicalBlock(scope: !933, file: !2, line: 406, column: 70)
!933 = distinct !DILexicalBlock(scope: !910, file: !2, line: 406, column: 9)
!934 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 8192, elements: !935)
!935 = !{!936}
!936 = !DISubrange(count: 1024)
!937 = !DILocalVariable(name: "probe", scope: !932, file: !2, line: 409, type: !913)
!938 = !DILocalVariable(name: "slash", scope: !932, file: !2, line: 410, type: !18)
!939 = !DILocalVariable(name: "here", scope: !932, file: !2, line: 411, type: !586)
!940 = !DILocalVariable(name: "shoff", scope: !941, file: !2, line: 459, type: !219)
!941 = distinct !DILexicalBlock(scope: !910, file: !2, line: 458, column: 5)
!942 = !DILocalVariable(name: "sh", scope: !941, file: !2, line: 459, type: !943)
!943 = !DICompositeType(tag: DW_TAG_array_type, baseType: !219, size: 192, elements: !944)
!944 = !{!945}
!945 = !DISubrange(count: 6)
!946 = !DILocalVariable(name: "shentsize", scope: !941, file: !2, line: 460, type: !947)
!947 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint16_t", file: !207, line: 38, baseType: !80)
!948 = !DILocalVariable(name: "shnum", scope: !941, file: !2, line: 460, type: !947)
!949 = !DILocalVariable(name: "r", scope: !950, file: !2, line: 481, type: !953)
!950 = distinct !DILexicalBlock(scope: !951, file: !2, line: 480, column: 33)
!951 = distinct !DILexicalBlock(scope: !952, file: !2, line: 480, column: 5)
!952 = distinct !DILexicalBlock(scope: !910, file: !2, line: 480, column: 5)
!953 = !DICompositeType(tag: DW_TAG_array_type, baseType: !219, size: 128, elements: !954)
!954 = !{!955}
!955 = !DISubrange(count: 4)
!956 = !DILocalVariable(name: "from", scope: !950, file: !2, line: 482, type: !957)
!957 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !958, size: 64)
!958 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !206)
!959 = !DILocation(line: 0, scope: !910, inlinedAt: !960)
!960 = distinct !DILocation(line: 612, column: 5, scope: !265)
!961 = distinct !DIAssignID()
!962 = distinct !DIAssignID()
!963 = distinct !DIAssignID()
!964 = distinct !DIAssignID()
!965 = distinct !DIAssignID()
!966 = distinct !DIAssignID()
!967 = distinct !DIAssignID()
!968 = distinct !DIAssignID()
!969 = !DILocation(line: 0, scope: !932, inlinedAt: !960)
!970 = distinct !DIAssignID()
!971 = distinct !DIAssignID()
!972 = !DILocation(line: 0, scope: !941, inlinedAt: !960)
!973 = distinct !DIAssignID()
!974 = distinct !DIAssignID()
!975 = distinct !DIAssignID()
!976 = distinct !DIAssignID()
!977 = distinct !DIAssignID()
!978 = !DILocation(line: 0, scope: !270)
!979 = !DILocation(line: 594, column: 20, scope: !271)
!980 = !DILocation(line: 594, column: 50, scope: !271, atomGroup: 1, atomRank: 2)
!981 = !DILocation(line: 594, column: 50, scope: !271, atomGroup: 1, atomRank: 1)
!982 = !DILocation(line: 598, column: 22, scope: !270, atomGroup: 2, atomRank: 2)
!983 = !DILocation(line: 599, column: 9, scope: !270)
!984 = !DILocation(line: 600, column: 32, scope: !985, atomGroup: 3, atomRank: 1)
!985 = distinct !DILexicalBlock(scope: !270, file: !2, line: 600, column: 13)
!986 = !DILocation(line: 601, column: 13, scope: !987)
!987 = distinct !DILexicalBlock(scope: !985, file: !2, line: 600, column: 67)
!988 = !DILocation(line: 602, column: 9, scope: !987)
!989 = !DILocation(line: 603, column: 13, scope: !990)
!990 = distinct !DILexicalBlock(scope: !985, file: !2, line: 602, column: 16)
!991 = !DILocation(line: 605, column: 9, scope: !270)
!992 = !DILocation(line: 611, column: 16, scope: !265, atomGroup: 5, atomRank: 1)
!993 = !DILocation(line: 0, scope: !950, inlinedAt: !960)
!994 = !DILocation(line: 387, column: 5, scope: !910, inlinedAt: !960)
!995 = !DILocation(line: 388, column: 24, scope: !910, inlinedAt: !960)
!996 = !DILocation(line: 388, column: 43, scope: !910, inlinedAt: !960, atomGroup: 2, atomRank: 2)
!997 = !DILocation(line: 388, column: 24, scope: !910, inlinedAt: !960, atomGroup: 2, atomRank: 1)
!998 = !DILocation(line: 388, column: 60, scope: !910, inlinedAt: !960)
!999 = !DILocation(line: 388, column: 24, scope: !910, inlinedAt: !960, atomGroup: 1, atomRank: 2)
!1000 = !DILocation(line: 389, column: 5, scope: !910, inlinedAt: !960)
!1001 = !DILocation(line: 389, column: 27, scope: !910, inlinedAt: !960, atomGroup: 3, atomRank: 1)
!1002 = distinct !DIAssignID()
!1003 = !DILocation(line: 390, column: 5, scope: !910, inlinedAt: !960)
!1004 = !DILocation(line: 390, column: 12, scope: !910, inlinedAt: !960, atomGroup: 4, atomRank: 1)
!1005 = distinct !DIAssignID()
!1006 = !DILocation(line: 390, column: 26, scope: !910, inlinedAt: !960, atomGroup: 5, atomRank: 1)
!1007 = distinct !DIAssignID()
!1008 = !DILocation(line: 390, column: 39, scope: !910, inlinedAt: !960, atomGroup: 6, atomRank: 1)
!1009 = distinct !DIAssignID()
!1010 = !DILocation(line: 391, column: 5, scope: !910, inlinedAt: !960)
!1011 = !DILocation(line: 392, column: 5, scope: !910, inlinedAt: !960)
!1012 = !DILocation(line: 394, column: 20, scope: !910, inlinedAt: !960, atomGroup: 8, atomRank: 2)
!1013 = !DILocation(line: 402, column: 16, scope: !1014, inlinedAt: !960, atomGroup: 9, atomRank: 1)
!1014 = distinct !DILexicalBlock(scope: !910, file: !2, line: 402, column: 9)
!1015 = !DILocation(line: 405, column: 5, scope: !910, inlinedAt: !960)
!1016 = !DILocation(line: 405, column: 12, scope: !910, inlinedAt: !960, atomGroup: 12, atomRank: 1)
!1017 = !DILocation(line: 406, column: 9, scope: !933, inlinedAt: !960)
!1018 = !DILocation(line: 406, column: 27, scope: !933, inlinedAt: !960, atomGroup: 13, atomRank: 2)
!1019 = !DILocation(line: 406, column: 32, scope: !933, inlinedAt: !960, atomGroup: 13, atomRank: 1)
!1020 = !DILocation(line: 406, column: 35, scope: !933, inlinedAt: !960)
!1021 = !DILocation(line: 406, column: 54, scope: !933, inlinedAt: !960, atomGroup: 14, atomRank: 2)
!1022 = !DILocation(line: 406, column: 32, scope: !933, inlinedAt: !960, atomGroup: 14, atomRank: 1)
!1023 = !DILocation(line: 409, column: 9, scope: !932, inlinedAt: !960)
!1024 = !DILocation(line: 411, column: 22, scope: !932, inlinedAt: !960, atomGroup: 15, atomRank: 2)
!1025 = !DILocation(line: 412, column: 18, scope: !1026, inlinedAt: !960, atomGroup: 16, atomRank: 2)
!1026 = distinct !DILexicalBlock(scope: !932, file: !2, line: 412, column: 13)
!1027 = !DILocation(line: 412, column: 18, scope: !1026, inlinedAt: !960, atomGroup: 16, atomRank: 1)
!1028 = !DILocation(line: 413, column: 13, scope: !1029, inlinedAt: !960)
!1029 = distinct !DILexicalBlock(scope: !1026, file: !2, line: 412, column: 34)
!1030 = !DILocation(line: 414, column: 9, scope: !1029, inlinedAt: !960)
!1031 = !DILocation(line: 415, column: 13, scope: !1032, inlinedAt: !960)
!1032 = distinct !DILexicalBlock(scope: !1026, file: !2, line: 414, column: 16)
!1033 = !DILocation(line: 416, column: 21, scope: !1032, inlinedAt: !960, atomGroup: 17, atomRank: 2)
!1034 = !DILocation(line: 418, column: 17, scope: !1035, inlinedAt: !960)
!1035 = distinct !DILexicalBlock(scope: !1032, file: !2, line: 418, column: 17)
!1036 = !DILocation(line: 418, column: 36, scope: !1035, inlinedAt: !960, atomGroup: 18, atomRank: 2)
!1037 = !DILocation(line: 418, column: 36, scope: !1035, inlinedAt: !960, atomGroup: 18, atomRank: 1)
!1038 = !DILocation(line: 419, column: 25, scope: !1039, inlinedAt: !960, atomGroup: 19, atomRank: 2)
!1039 = distinct !DILexicalBlock(scope: !1035, file: !2, line: 418, column: 45)
!1040 = !DILocation(line: 420, column: 13, scope: !1039, inlinedAt: !960)
!1041 = !DILocation(line: 0, scope: !1032, inlinedAt: !960)
!1042 = !DILocation(line: 422, column: 23, scope: !1043, inlinedAt: !960, atomGroup: 20, atomRank: 2)
!1043 = distinct !DILexicalBlock(scope: !1032, file: !2, line: 422, column: 17)
!1044 = !DILocation(line: 422, column: 23, scope: !1043, inlinedAt: !960, atomGroup: 20, atomRank: 1)
!1045 = !DILocation(line: 423, column: 24, scope: !1046, inlinedAt: !960, atomGroup: 21, atomRank: 1)
!1046 = distinct !DILexicalBlock(scope: !1043, file: !2, line: 422, column: 39)
!1047 = !DILocation(line: 424, column: 17, scope: !1046, inlinedAt: !960)
!1048 = !DILocation(line: 425, column: 24, scope: !1046, inlinedAt: !960, atomGroup: 22, atomRank: 2)
!1049 = !DILocation(line: 426, column: 26, scope: !1050, inlinedAt: !960, atomGroup: 23, atomRank: 2)
!1050 = distinct !DILexicalBlock(scope: !1046, file: !2, line: 426, column: 21)
!1051 = !DILocation(line: 426, column: 26, scope: !1050, inlinedAt: !960, atomGroup: 23, atomRank: 1)
!1052 = !DILocation(line: 427, column: 21, scope: !1053, inlinedAt: !960)
!1053 = distinct !DILexicalBlock(scope: !1050, file: !2, line: 426, column: 42)
!1054 = !DILocation(line: 428, column: 25, scope: !1055, inlinedAt: !960)
!1055 = distinct !DILexicalBlock(scope: !1053, file: !2, line: 428, column: 25)
!1056 = !DILocation(line: 430, column: 17, scope: !1053, inlinedAt: !960)
!1057 = !DILocation(line: 433, column: 5, scope: !933, inlinedAt: !960)
!1058 = !DILocation(line: 433, column: 5, scope: !932, inlinedAt: !960)
!1059 = !DILocation(line: 434, column: 11, scope: !1060, inlinedAt: !960, atomGroup: 25, atomRank: 2)
!1060 = distinct !DILexicalBlock(scope: !910, file: !2, line: 434, column: 9)
!1061 = !DILocation(line: 434, column: 15, scope: !1060, inlinedAt: !960, atomGroup: 25, atomRank: 1)
!1062 = !DILocation(line: 434, column: 34, scope: !1060, inlinedAt: !960)
!1063 = !DILocation(line: 434, column: 19, scope: !1060, inlinedAt: !960)
!1064 = !DILocation(line: 434, column: 47, scope: !1060, inlinedAt: !960, atomGroup: 26, atomRank: 2)
!1065 = !DILocation(line: 434, column: 52, scope: !1060, inlinedAt: !960, atomGroup: 26, atomRank: 1)
!1066 = !DILocation(line: 434, column: 55, scope: !1060, inlinedAt: !960)
!1067 = !DILocation(line: 434, column: 83, scope: !1060, inlinedAt: !960, atomGroup: 27, atomRank: 2)
!1068 = !DILocation(line: 434, column: 15, scope: !1060, inlinedAt: !960, atomGroup: 27, atomRank: 1)
!1069 = !DILocation(line: 435, column: 20, scope: !1070, inlinedAt: !960, atomGroup: 28, atomRank: 1)
!1070 = distinct !DILexicalBlock(scope: !1060, file: !2, line: 434, column: 90)
!1071 = !DILocation(line: 436, column: 5, scope: !1070, inlinedAt: !960)
!1072 = !DILocation(line: 437, column: 5, scope: !910, inlinedAt: !960)
!1073 = !DILocation(line: 438, column: 12, scope: !910, inlinedAt: !960, atomGroup: 29, atomRank: 2)
!1074 = !DILocation(line: 439, column: 14, scope: !1075, inlinedAt: !960, atomGroup: 30, atomRank: 2)
!1075 = distinct !DILexicalBlock(scope: !910, file: !2, line: 439, column: 9)
!1076 = !DILocation(line: 439, column: 14, scope: !1075, inlinedAt: !960, atomGroup: 30, atomRank: 1)
!1077 = !DILocation(line: 440, column: 13, scope: !1078, inlinedAt: !960)
!1078 = distinct !DILexicalBlock(scope: !1079, file: !2, line: 440, column: 13)
!1079 = distinct !DILexicalBlock(scope: !1075, file: !2, line: 439, column: 30)
!1080 = !DILocation(line: 440, column: 31, scope: !1078, inlinedAt: !960, atomGroup: 31, atomRank: 2)
!1081 = !DILocation(line: 440, column: 31, scope: !1078, inlinedAt: !960, atomGroup: 31, atomRank: 1)
!1082 = !DILocalVariable(name: "what", arg: 1, scope: !1083, file: !2, line: 380, type: !437)
!1083 = distinct !DISubprogram(name: "data_fail", scope: !2, file: !2, line: 380, type: !1084, scopeLine: 380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1086, keyInstructions: true)
!1084 = !DISubroutineType(types: !1085)
!1085 = !{null, !437, !437}
!1086 = !{!1082, !1087}
!1087 = !DILocalVariable(name: "path", arg: 2, scope: !1083, file: !2, line: 380, type: !437)
!1088 = !DILocation(line: 0, scope: !1083, inlinedAt: !1089)
!1089 = distinct !DILocation(line: 441, column: 13, scope: !1090, inlinedAt: !960)
!1090 = distinct !DILexicalBlock(scope: !1078, file: !2, line: 440, column: 37)
!1091 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1089)
!1092 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1089)
!1093 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1089)
!1094 = !DILocation(line: 445, column: 9, scope: !1095, inlinedAt: !960)
!1095 = distinct !DILexicalBlock(scope: !910, file: !2, line: 445, column: 9)
!1096 = !DILocation(line: 445, column: 18, scope: !1095, inlinedAt: !960, atomGroup: 33, atomRank: 2)
!1097 = !DILocation(line: 445, column: 23, scope: !1095, inlinedAt: !960, atomGroup: 33, atomRank: 1)
!1098 = !DILocation(line: 445, column: 26, scope: !1095, inlinedAt: !960)
!1099 = !DILocation(line: 445, column: 50, scope: !1095, inlinedAt: !960, atomGroup: 34, atomRank: 2)
!1100 = !DILocation(line: 445, column: 23, scope: !1095, inlinedAt: !960, atomGroup: 34, atomRank: 1)
!1101 = !DILocation(line: 0, scope: !1083, inlinedAt: !1102)
!1102 = distinct !DILocation(line: 446, column: 9, scope: !1103, inlinedAt: !960)
!1103 = distinct !DILexicalBlock(scope: !1095, file: !2, line: 445, column: 56)
!1104 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1102)
!1105 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1102)
!1106 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1102)
!1107 = !DILocation(line: 448, column: 25, scope: !910, inlinedAt: !960)
!1108 = !DILocation(line: 448, column: 5, scope: !910, inlinedAt: !960)
!1109 = !DILocation(line: 449, column: 24, scope: !910, inlinedAt: !960)
!1110 = !DILocation(line: 449, column: 5, scope: !910, inlinedAt: !960)
!1111 = !DILocation(line: 450, column: 33, scope: !1112, inlinedAt: !960)
!1112 = distinct !DILexicalBlock(scope: !910, file: !2, line: 450, column: 9)
!1113 = !DILocation(line: 450, column: 25, scope: !1112, inlinedAt: !960)
!1114 = !DILocation(line: 450, column: 39, scope: !1112, inlinedAt: !960)
!1115 = !DILocation(line: 450, column: 23, scope: !1112, inlinedAt: !960)
!1116 = !DILocation(line: 450, column: 18, scope: !1112, inlinedAt: !960, atomGroup: 35, atomRank: 2)
!1117 = !DILocation(line: 450, column: 18, scope: !1112, inlinedAt: !960, atomGroup: 35, atomRank: 1)
!1118 = !DILocation(line: 0, scope: !1083, inlinedAt: !1119)
!1119 = distinct !DILocation(line: 451, column: 9, scope: !1120, inlinedAt: !960)
!1120 = distinct !DILexicalBlock(scope: !1112, file: !2, line: 450, column: 45)
!1121 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1119)
!1122 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1119)
!1123 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1119)
!1124 = !DILocation(line: 453, column: 5, scope: !910, inlinedAt: !960)
!1125 = !DILocation(line: 454, column: 11, scope: !910, inlinedAt: !960, atomGroup: 36, atomRank: 2)
!1126 = !DILocation(line: 455, column: 13, scope: !1127, inlinedAt: !960, atomGroup: 37, atomRank: 2)
!1127 = distinct !DILexicalBlock(scope: !910, file: !2, line: 455, column: 9)
!1128 = !DILocation(line: 455, column: 28, scope: !1127, inlinedAt: !960, atomGroup: 37, atomRank: 1)
!1129 = !DILocation(line: 455, column: 49, scope: !1127, inlinedAt: !960)
!1130 = !DILocation(line: 455, column: 75, scope: !1127, inlinedAt: !960, atomGroup: 39, atomRank: 2)
!1131 = !DILocation(line: 455, column: 46, scope: !1127, inlinedAt: !960, atomGroup: 39, atomRank: 1)
!1132 = !DILocation(line: 0, scope: !1083, inlinedAt: !1133)
!1133 = distinct !DILocation(line: 456, column: 9, scope: !1134, inlinedAt: !960)
!1134 = distinct !DILexicalBlock(scope: !1127, file: !2, line: 455, column: 81)
!1135 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1133)
!1136 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1133)
!1137 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1133)
!1138 = !DILocation(line: 459, column: 9, scope: !941, inlinedAt: !960)
!1139 = !DILocation(line: 460, column: 9, scope: !941, inlinedAt: !960)
!1140 = !DILocation(line: 461, column: 28, scope: !941, inlinedAt: !960)
!1141 = !DILocation(line: 461, column: 9, scope: !941, inlinedAt: !960)
!1142 = !DILocation(line: 462, column: 32, scope: !941, inlinedAt: !960)
!1143 = !DILocation(line: 462, column: 9, scope: !941, inlinedAt: !960)
!1144 = !DILocation(line: 463, column: 28, scope: !941, inlinedAt: !960)
!1145 = !DILocation(line: 463, column: 9, scope: !941, inlinedAt: !960)
!1146 = !DILocation(line: 464, column: 20, scope: !941, inlinedAt: !960, atomGroup: 40, atomRank: 1)
!1147 = distinct !DIAssignID()
!1148 = !DILocation(line: 465, column: 18, scope: !941, inlinedAt: !960, atomGroup: 41, atomRank: 2)
!1149 = !DILocation(line: 465, column: 16, scope: !941, inlinedAt: !960, atomGroup: 41, atomRank: 1)
!1150 = distinct !DIAssignID()
!1151 = !DILocation(line: 466, column: 25, scope: !1152, inlinedAt: !960)
!1152 = distinct !DILexicalBlock(scope: !1153, file: !2, line: 466, column: 9)
!1153 = distinct !DILexicalBlock(scope: !941, file: !2, line: 466, column: 9)
!1154 = !DILocation(line: 466, column: 23, scope: !1152, inlinedAt: !960, atomGroup: 84, atomRank: 2)
!1155 = !DILocation(line: 466, column: 31, scope: !1152, inlinedAt: !960, atomGroup: 84, atomRank: 1)
!1156 = !DILocation(line: 466, column: 42, scope: !1152, inlinedAt: !960)
!1157 = !DILocation(line: 466, column: 34, scope: !1152, inlinedAt: !960)
!1158 = !DILocation(line: 466, column: 61, scope: !1152, inlinedAt: !960)
!1159 = !DILocation(line: 466, column: 68, scope: !1152, inlinedAt: !960)
!1160 = !DILocation(line: 466, column: 66, scope: !1152, inlinedAt: !960)
!1161 = !DILocation(line: 466, column: 48, scope: !1152, inlinedAt: !960)
!1162 = !DILocation(line: 466, column: 78, scope: !1152, inlinedAt: !960)
!1163 = !DILocation(line: 466, column: 9, scope: !1153, inlinedAt: !960, atomGroup: 44, atomRank: 1)
!1164 = !DILocation(line: 467, column: 28, scope: !1165, inlinedAt: !960)
!1165 = distinct !DILexicalBlock(scope: !1152, file: !2, line: 466, column: 95)
!1166 = !DILocation(line: 467, column: 48, scope: !1165, inlinedAt: !960)
!1167 = !DILocation(line: 467, column: 36, scope: !1165, inlinedAt: !960)
!1168 = !DILocation(line: 467, column: 13, scope: !1165, inlinedAt: !960)
!1169 = !DILocation(line: 468, column: 18, scope: !1170, inlinedAt: !960)
!1170 = distinct !DILexicalBlock(scope: !1165, file: !2, line: 468, column: 17)
!1171 = !DILocation(line: 468, column: 24, scope: !1170, inlinedAt: !960)
!1172 = !DILocation(line: 468, column: 24, scope: !1170, inlinedAt: !960, atomGroup: 45, atomRank: 2)
!1173 = !DILocation(line: 468, column: 29, scope: !1170, inlinedAt: !960, atomGroup: 45, atomRank: 1)
!1174 = !DILocation(line: 469, column: 25, scope: !1170, inlinedAt: !960)
!1175 = !DILocation(line: 469, column: 17, scope: !1170, inlinedAt: !960)
!1176 = !DILocation(line: 469, column: 33, scope: !1170, inlinedAt: !960)
!1177 = !DILocation(line: 469, column: 31, scope: !1170, inlinedAt: !960)
!1178 = !DILocation(line: 469, column: 39, scope: !1170, inlinedAt: !960, atomGroup: 50, atomRank: 2)
!1179 = !DILocation(line: 468, column: 109, scope: !1170, inlinedAt: !960, atomGroup: 50, atomRank: 1)
!1180 = !DILocation(line: 470, column: 40, scope: !1181, inlinedAt: !960)
!1181 = distinct !DILexicalBlock(scope: !1170, file: !2, line: 469, column: 51)
!1182 = !DILocation(line: 470, column: 31, scope: !1181, inlinedAt: !960)
!1183 = !DILocation(line: 470, column: 58, scope: !1181, inlinedAt: !960)
!1184 = !DILocation(line: 470, column: 17, scope: !1181, inlinedAt: !960)
!1185 = !DILocation(line: 471, column: 13, scope: !1181, inlinedAt: !960)
!1186 = !DILocation(line: 466, column: 23, scope: !1152, inlinedAt: !960, atomGroup: 43, atomRank: 2)
!1187 = !DILocation(line: 466, column: 31, scope: !1152, inlinedAt: !960, atomGroup: 43, atomRank: 1)
!1188 = distinct !{!1188, !1189, !1190}
!1189 = !DILocation(line: 466, column: 9, scope: !1153, inlinedAt: !960)
!1190 = !DILocation(line: 472, column: 9, scope: !1153, inlinedAt: !960)
!1191 = !DILocation(line: 473, column: 9, scope: !941, inlinedAt: !960)
!1192 = !DILocation(line: 474, column: 5, scope: !910, inlinedAt: !960)
!1193 = !DILocation(line: 475, column: 5, scope: !910, inlinedAt: !960)
!1194 = !DILocation(line: 476, column: 31, scope: !910, inlinedAt: !960)
!1195 = !DILocation(line: 476, column: 14, scope: !910, inlinedAt: !960, atomGroup: 53, atomRank: 2)
!1196 = !DILocation(line: 476, column: 5, scope: !910, inlinedAt: !960)
!1197 = !DILocation(line: 476, column: 12, scope: !910, inlinedAt: !960, atomGroup: 53, atomRank: 1)
!1198 = distinct !DIAssignID()
!1199 = !DILocation(line: 477, column: 16, scope: !1200, inlinedAt: !960, atomGroup: 54, atomRank: 2)
!1200 = distinct !DILexicalBlock(scope: !910, file: !2, line: 477, column: 9)
!1201 = !DILocation(line: 477, column: 16, scope: !1200, inlinedAt: !960, atomGroup: 54, atomRank: 1)
!1202 = !DILocation(line: 480, column: 21, scope: !951, inlinedAt: !960)
!1203 = !DILocation(line: 480, column: 19, scope: !951, inlinedAt: !960, atomGroup: 87, atomRank: 1)
!1204 = !DILocation(line: 480, column: 5, scope: !952, inlinedAt: !960, atomGroup: 88, atomRank: 1)
!1205 = !DILocation(line: 0, scope: !1083, inlinedAt: !1206)
!1206 = distinct !DILocation(line: 478, column: 9, scope: !1207, inlinedAt: !960)
!1207 = distinct !DILexicalBlock(scope: !1200, file: !2, line: 477, column: 32)
!1208 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1206)
!1209 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1206)
!1210 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1206)
!1211 = !DILocation(line: 481, column: 9, scope: !950, inlinedAt: !960)
!1212 = !DILocation(line: 483, column: 41, scope: !950, inlinedAt: !960)
!1213 = !DILocation(line: 483, column: 29, scope: !950, inlinedAt: !960)
!1214 = !DILocation(line: 483, column: 9, scope: !950, inlinedAt: !960)
!1215 = !DILocation(line: 484, column: 13, scope: !1216, inlinedAt: !960)
!1216 = distinct !DILexicalBlock(scope: !950, file: !2, line: 484, column: 13)
!1217 = !DILocation(line: 484, column: 18, scope: !1216, inlinedAt: !960, atomGroup: 58, atomRank: 2)
!1218 = !DILocation(line: 484, column: 22, scope: !1216, inlinedAt: !960, atomGroup: 58, atomRank: 1)
!1219 = !DILocation(line: 484, column: 33, scope: !1216, inlinedAt: !960)
!1220 = !DILocation(line: 484, column: 25, scope: !1216, inlinedAt: !960)
!1221 = !DILocation(line: 484, column: 40, scope: !1216, inlinedAt: !960)
!1222 = !DILocation(line: 484, column: 38, scope: !1216, inlinedAt: !960)
!1223 = !DILocation(line: 484, column: 47, scope: !1216, inlinedAt: !960)
!1224 = !DILocation(line: 484, column: 45, scope: !1216, inlinedAt: !960, atomGroup: 59, atomRank: 2)
!1225 = !DILocation(line: 484, column: 22, scope: !1216, inlinedAt: !960, atomGroup: 59, atomRank: 1)
!1226 = !DILocation(line: 0, scope: !1083, inlinedAt: !1227)
!1227 = distinct !DILocation(line: 485, column: 13, scope: !1228, inlinedAt: !960)
!1228 = distinct !DILexicalBlock(scope: !1216, file: !2, line: 484, column: 62)
!1229 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1227)
!1230 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1227)
!1231 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1227)
!1232 = !DILocation(line: 487, column: 16, scope: !950, inlinedAt: !960)
!1233 = !DILocation(line: 487, column: 26, scope: !950, inlinedAt: !960, atomGroup: 60, atomRank: 2)
!1234 = !DILocation(line: 488, column: 47, scope: !950, inlinedAt: !960)
!1235 = !DILocation(line: 488, column: 25, scope: !950, inlinedAt: !960)
!1236 = !DILocation(line: 488, column: 17, scope: !950, inlinedAt: !960)
!1237 = !DILocation(line: 488, column: 9, scope: !950, inlinedAt: !960)
!1238 = !DILocation(line: 489, column: 23, scope: !1239, inlinedAt: !960, atomGroup: 85, atomRank: 1)
!1239 = distinct !DILexicalBlock(scope: !1240, file: !2, line: 489, column: 9)
!1240 = distinct !DILexicalBlock(scope: !950, file: !2, line: 489, column: 9)
!1241 = !DILocation(line: 489, column: 9, scope: !1240, inlinedAt: !960, atomGroup: 86, atomRank: 1)
!1242 = !DILocation(line: 489, column: 23, scope: !1239, inlinedAt: !960, atomGroup: 62, atomRank: 1)
!1243 = !DILocation(line: 489, column: 9, scope: !1240, inlinedAt: !960)
!1244 = !DILocation(line: 490, column: 28, scope: !1245, inlinedAt: !960)
!1245 = distinct !DILexicalBlock(scope: !1239, file: !2, line: 489, column: 36)
!1246 = !DILocation(line: 490, column: 26, scope: !1245, inlinedAt: !960)
!1247 = !DILocation(line: 490, column: 37, scope: !1245, inlinedAt: !960, atomGroup: 64, atomRank: 2)
!1248 = !DILocation(line: 490, column: 37, scope: !1245, inlinedAt: !960, atomGroup: 94, atomRank: 2)
!1249 = !DILocation(line: 490, column: 37, scope: !1245, inlinedAt: !960, atomGroup: 98, atomRank: 2)
!1250 = !DILocation(line: 490, column: 37, scope: !1245, inlinedAt: !960, atomGroup: 102, atomRank: 2)
!1251 = !DILocation(line: 489, column: 32, scope: !1239, inlinedAt: !960, atomGroup: 103, atomRank: 2)
!1252 = !DILocation(line: 489, column: 9, scope: !1240, inlinedAt: !960, atomGroup: 105, atomRank: 1)
!1253 = distinct !{!1253, !1243, !1254}
!1254 = !DILocation(line: 491, column: 9, scope: !1240, inlinedAt: !960)
!1255 = !DILocation(line: 489, column: 9, scope: !1240, inlinedAt: !960, atomGroup: 63, atomRank: 1)
!1256 = !DILocation(line: 490, column: 37, scope: !1245, inlinedAt: !960, atomGroup: 90, atomRank: 2)
!1257 = !DILocation(line: 489, column: 32, scope: !1239, inlinedAt: !960, atomGroup: 91, atomRank: 2)
!1258 = !DILocation(line: 489, column: 9, scope: !1240, inlinedAt: !960, atomGroup: 93, atomRank: 1)
!1259 = distinct !{!1259, !1260}
!1260 = !{!"llvm.loop.unroll.disable"}
!1261 = !DILocation(line: 492, column: 5, scope: !951, inlinedAt: !960)
!1262 = !DILocation(line: 480, column: 29, scope: !951, inlinedAt: !960, atomGroup: 67, atomRank: 2)
!1263 = !DILocation(line: 480, column: 19, scope: !951, inlinedAt: !960, atomGroup: 56, atomRank: 1)
!1264 = !DILocation(line: 480, column: 5, scope: !952, inlinedAt: !960, atomGroup: 57, atomRank: 1)
!1265 = distinct !{!1265, !1266, !1267}
!1266 = !DILocation(line: 480, column: 5, scope: !952, inlinedAt: !960)
!1267 = !DILocation(line: 492, column: 5, scope: !952, inlinedAt: !960)
!1268 = !DILocation(line: 391, column: 14, scope: !910, inlinedAt: !960, atomGroup: 7, atomRank: 1)
!1269 = !DILocation(line: 493, column: 5, scope: !910, inlinedAt: !960)
!1270 = !DILocation(line: 494, column: 5, scope: !910, inlinedAt: !960)
!1271 = !DILocation(line: 495, column: 5, scope: !910, inlinedAt: !960)
!1272 = !DILocation(line: 496, column: 17, scope: !1273, inlinedAt: !960)
!1273 = distinct !DILexicalBlock(scope: !910, file: !2, line: 496, column: 9)
!1274 = !DILocation(line: 496, column: 14, scope: !1273, inlinedAt: !960, atomGroup: 69, atomRank: 2)
!1275 = !DILocation(line: 496, column: 14, scope: !1273, inlinedAt: !960, atomGroup: 69, atomRank: 1)
!1276 = !DILocation(line: 0, scope: !1083, inlinedAt: !1277)
!1277 = distinct !DILocation(line: 497, column: 9, scope: !1278, inlinedAt: !960)
!1278 = distinct !DILexicalBlock(scope: !1273, file: !2, line: 496, column: 23)
!1279 = !DILocation(line: 381, column: 14, scope: !1083, inlinedAt: !1277)
!1280 = !DILocation(line: 381, column: 5, scope: !1083, inlinedAt: !1277)
!1281 = !DILocation(line: 383, column: 5, scope: !1083, inlinedAt: !1277)
!1282 = !DILocation(line: 499, column: 1, scope: !910, inlinedAt: !960)
!1283 = !DILocation(line: 613, column: 16, scope: !265, atomGroup: 6, atomRank: 1)
!1284 = !DILocation(line: 624, column: 5, scope: !265)
!1285 = !DILocalVariable(name: "base", scope: !1286, file: !2, line: 87, type: !219)
!1286 = distinct !DISubprogram(name: "map_heap", scope: !2, file: !2, line: 86, type: !266, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1287, keyInstructions: true)
!1287 = !{!1285, !1288}
!1288 = !DILocalVariable(name: "p", scope: !1286, file: !2, line: 89, type: !205)
!1289 = !DILocation(line: 0, scope: !1286, inlinedAt: !1290)
!1290 = distinct !DILocation(line: 626, column: 5, scope: !265)
!1291 = !DILocation(line: 89, column: 18, scope: !1286, inlinedAt: !1290, atomGroup: 2, atomRank: 2)
!1292 = !DILocation(line: 91, column: 11, scope: !1293, inlinedAt: !1290, atomGroup: 3, atomRank: 2)
!1293 = distinct !DILexicalBlock(scope: !1286, file: !2, line: 91, column: 9)
!1294 = !DILocation(line: 91, column: 11, scope: !1293, inlinedAt: !1290, atomGroup: 3, atomRank: 1)
!1295 = !DILocation(line: 0, scope: !498, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 94, column: 9, scope: !1286, inlinedAt: !1290)
!1297 = !DILocation(line: 60, column: 5, scope: !498, inlinedAt: !1296)
!1298 = !DILocation(line: 63, column: 31, scope: !498, inlinedAt: !1296, atomGroup: 72, atomRank: 1)
!1299 = !DILocation(line: 63, column: 47, scope: !498, inlinedAt: !1296)
!1300 = !DILocation(line: 63, column: 34, scope: !498, inlinedAt: !1296)
!1301 = !DILocation(line: 63, column: 80, scope: !498, inlinedAt: !1296)
!1302 = !DILocation(line: 63, column: 5, scope: !498, inlinedAt: !1296, atomGroup: 4, atomRank: 1)
!1303 = !DILocation(line: 64, column: 42, scope: !505, inlinedAt: !1296)
!1304 = !DILocation(line: 64, column: 27, scope: !505, inlinedAt: !1296)
!1305 = !DILocation(line: 64, column: 54, scope: !505, inlinedAt: !1296)
!1306 = !DILocation(line: 64, column: 64, scope: !505, inlinedAt: !1296, atomGroup: 5, atomRank: 2)
!1307 = !DILocation(line: 0, scope: !505, inlinedAt: !1296)
!1308 = !DILocation(line: 65, column: 58, scope: !505, inlinedAt: !1296)
!1309 = !DILocation(line: 65, column: 52, scope: !505, inlinedAt: !1296, atomGroup: 6, atomRank: 2)
!1310 = !DILocation(line: 66, column: 17, scope: !509, inlinedAt: !1296)
!1311 = !DILocation(line: 66, column: 23, scope: !509, inlinedAt: !1296, atomGroup: 7, atomRank: 2)
!1312 = !DILocation(line: 66, column: 34, scope: !509, inlinedAt: !1296, atomGroup: 7, atomRank: 1)
!1313 = !DILocation(line: 66, column: 42, scope: !509, inlinedAt: !1296)
!1314 = !DILocation(line: 66, column: 49, scope: !509, inlinedAt: !1296, atomGroup: 8, atomRank: 2)
!1315 = !DILocation(line: 66, column: 56, scope: !509, inlinedAt: !1296, atomGroup: 8, atomRank: 1)
!1316 = !DILocation(line: 67, column: 36, scope: !508, inlinedAt: !1296)
!1317 = !DILocation(line: 67, column: 23, scope: !508, inlinedAt: !1296, atomGroup: 10, atomRank: 2)
!1318 = !DILocation(line: 0, scope: !508, inlinedAt: !1296)
!1319 = !DILocation(line: 68, column: 19, scope: !546, inlinedAt: !1296, atomGroup: 11, atomRank: 2)
!1320 = !DILocation(line: 72, column: 20, scope: !505, inlinedAt: !1296, atomGroup: 14, atomRank: 2)
!1321 = !DILocation(line: 72, column: 16, scope: !505, inlinedAt: !1296, atomGroup: 14, atomRank: 1)
!1322 = !DILocation(line: 63, column: 17, scope: !498, inlinedAt: !1296, atomGroup: 3, atomRank: 2)
!1323 = !DILocation(line: 63, column: 31, scope: !498, inlinedAt: !1296, atomGroup: 3, atomRank: 1)
!1324 = !DILocation(line: 75, column: 1, scope: !498, inlinedAt: !1296)
!1325 = !DILocation(line: 96, column: 18, scope: !1326, inlinedAt: !1290)
!1326 = distinct !DILexicalBlock(scope: !1327, file: !2, line: 95, column: 27)
!1327 = distinct !DILexicalBlock(scope: !1286, file: !2, line: 95, column: 9)
!1328 = !DILocation(line: 96, column: 9, scope: !1326, inlinedAt: !1290)
!1329 = !DILocation(line: 97, column: 9, scope: !1326, inlinedAt: !1290)
!1330 = !DILocation(line: 99, column: 27, scope: !1286, inlinedAt: !1290)
!1331 = !DILocation(line: 99, column: 17, scope: !1286, inlinedAt: !1290)
!1332 = !DILocation(line: 99, column: 40, scope: !1286, inlinedAt: !1290, atomGroup: 7, atomRank: 2)
!1333 = !DILocation(line: 99, column: 15, scope: !1286, inlinedAt: !1290, atomGroup: 7, atomRank: 1)
!1334 = !DILocation(line: 100, column: 39, scope: !1286, inlinedAt: !1290, atomGroup: 8, atomRank: 2)
!1335 = !DILocation(line: 100, column: 14, scope: !1286, inlinedAt: !1290, atomGroup: 8, atomRank: 1)
!1336 = !DILocation(line: 101, column: 1, scope: !1286, inlinedAt: !1290)
!1337 = !DILocalVariable(name: "addr", arg: 1, scope: !1338, file: !2, line: 77, type: !219)
!1338 = distinct !DISubprogram(name: "map", scope: !2, file: !2, line: 77, type: !1339, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1341, keyInstructions: true)
!1339 = !DISubroutineType(types: !1340)
!1340 = !{null, !219, !219, !437}
!1341 = !{!1337, !1342, !1343, !1344}
!1342 = !DILocalVariable(name: "size", arg: 2, scope: !1338, file: !2, line: 77, type: !219)
!1343 = !DILocalVariable(name: "what", arg: 3, scope: !1338, file: !2, line: 77, type: !437)
!1344 = !DILocalVariable(name: "base", scope: !1338, file: !2, line: 78, type: !219)
!1345 = !DILocation(line: 0, scope: !1338, inlinedAt: !1346)
!1346 = distinct !DILocation(line: 627, column: 5, scope: !265)
!1347 = !DILocation(line: 80, column: 9, scope: !1348, inlinedAt: !1346)
!1348 = distinct !DILexicalBlock(scope: !1338, file: !2, line: 80, column: 9)
!1349 = !DILocation(line: 80, column: 92, scope: !1348, inlinedAt: !1346, atomGroup: 2, atomRank: 2)
!1350 = !DILocation(line: 80, column: 92, scope: !1348, inlinedAt: !1346, atomGroup: 2, atomRank: 1)
!1351 = !DILocation(line: 81, column: 18, scope: !1352, inlinedAt: !1346)
!1352 = distinct !DILexicalBlock(scope: !1348, file: !2, line: 80, column: 120)
!1353 = !DILocation(line: 81, column: 116, scope: !1352, inlinedAt: !1346)
!1354 = !DILocation(line: 81, column: 9, scope: !1352, inlinedAt: !1346)
!1355 = !DILocation(line: 82, column: 9, scope: !1352, inlinedAt: !1346)
!1356 = !DILocation(line: 0, scope: !1338, inlinedAt: !1357)
!1357 = distinct !DILocation(line: 628, column: 5, scope: !265)
!1358 = !DILocation(line: 80, column: 9, scope: !1348, inlinedAt: !1357)
!1359 = !DILocation(line: 80, column: 92, scope: !1348, inlinedAt: !1357, atomGroup: 2, atomRank: 2)
!1360 = !DILocation(line: 80, column: 92, scope: !1348, inlinedAt: !1357, atomGroup: 2, atomRank: 1)
!1361 = !DILocation(line: 81, column: 18, scope: !1352, inlinedAt: !1357)
!1362 = !DILocation(line: 81, column: 116, scope: !1352, inlinedAt: !1357)
!1363 = !DILocation(line: 81, column: 9, scope: !1352, inlinedAt: !1357)
!1364 = !DILocation(line: 82, column: 9, scope: !1352, inlinedAt: !1357)
!1365 = !DILocation(line: 0, scope: !1338, inlinedAt: !1366)
!1366 = distinct !DILocation(line: 629, column: 5, scope: !265)
!1367 = !DILocation(line: 80, column: 9, scope: !1348, inlinedAt: !1366)
!1368 = !DILocation(line: 80, column: 92, scope: !1348, inlinedAt: !1366, atomGroup: 2, atomRank: 2)
!1369 = !DILocation(line: 80, column: 92, scope: !1348, inlinedAt: !1366, atomGroup: 2, atomRank: 1)
!1370 = !DILocation(line: 81, column: 18, scope: !1352, inlinedAt: !1366)
!1371 = !DILocation(line: 81, column: 116, scope: !1352, inlinedAt: !1366)
!1372 = !DILocation(line: 81, column: 9, scope: !1352, inlinedAt: !1366)
!1373 = !DILocation(line: 82, column: 9, scope: !1352, inlinedAt: !1366)
!1374 = !DILocation(line: 630, column: 16, scope: !265, atomGroup: 7, atomRank: 1)
!1375 = !DILocation(line: 631, column: 1, scope: !265, atomGroup: 8, atomRank: 1)
!1376 = !DISubprogram(name: "GetModuleHandleA", scope: !1377, file: !1377, line: 139, type: !1378, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1377 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/libloaderapi.h", directory: "")
!1378 = !DISubroutineType(types: !1379)
!1379 = !{!1380, !1386}
!1380 = !DIDerivedType(tag: DW_TAG_typedef, name: "HMODULE", file: !51, line: 214, baseType: !1381)
!1381 = !DIDerivedType(tag: DW_TAG_typedef, name: "HINSTANCE", file: !51, line: 208, baseType: !1382)
!1382 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1383, size: 64)
!1383 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HINSTANCE__", file: !51, line: 208, size: 32, elements: !1384)
!1384 = !{!1385}
!1385 = !DIDerivedType(tag: DW_TAG_member, name: "unused", scope: !1383, file: !51, line: 208, baseType: !16, size: 32)
!1386 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPCSTR", file: !25, line: 339, baseType: !1387)
!1387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1388, size: 64)
!1388 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1389)
!1389 = !DIDerivedType(tag: DW_TAG_typedef, name: "CHAR", file: !25, line: 285, baseType: !4)
!1390 = !DISubprogram(name: "GetStdHandle", scope: !1391, file: !1391, line: 57, type: !1392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1391 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/processenv.h", directory: "")
!1392 = !DISubroutineType(types: !1393)
!1393 = !{!221, !50}
!1394 = !DISubprogram(name: "WriteFile", scope: !1395, file: !1395, line: 186, type: !1396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1395 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/fileapi.h", directory: "")
!1396 = !DISubroutineType(types: !1397)
!1397 = !{!1398, !221, !1399, !50, !1402, !1404}
!1398 = !DIDerivedType(tag: DW_TAG_typedef, name: "WINBOOL", file: !51, line: 127, baseType: !16)
!1399 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPCVOID", file: !51, line: 156, baseType: !1400)
!1400 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1401, size: 64)
!1401 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!1402 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPDWORD", file: !51, line: 152, baseType: !1403)
!1403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 64)
!1404 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPOVERLAPPED", file: !1405, line: 30, baseType: !1406)
!1405 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/minwinbase.h", directory: "")
!1406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1407, size: 64)
!1407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_OVERLAPPED", file: !1405, line: 19, size: 256, elements: !1408)
!1408 = !{!1409, !1410, !1411, !1420}
!1409 = !DIDerivedType(tag: DW_TAG_member, name: "Internal", scope: !1407, file: !1405, line: 20, baseType: !61, size: 64)
!1410 = !DIDerivedType(tag: DW_TAG_member, name: "InternalHigh", scope: !1407, file: !1405, line: 21, baseType: !61, size: 64, offset: 64)
!1411 = !DIDerivedType(tag: DW_TAG_member, scope: !1407, file: !1405, line: 22, baseType: !1412, size: 64, offset: 128)
!1412 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1407, file: !1405, line: 22, size: 64, elements: !1413)
!1413 = !{!1414, !1419}
!1414 = !DIDerivedType(tag: DW_TAG_member, scope: !1412, file: !1405, line: 23, baseType: !1415, size: 64)
!1415 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !1412, file: !1405, line: 23, size: 64, elements: !1416)
!1416 = !{!1417, !1418}
!1417 = !DIDerivedType(tag: DW_TAG_member, name: "Offset", scope: !1415, file: !1405, line: 24, baseType: !50, size: 32)
!1418 = !DIDerivedType(tag: DW_TAG_member, name: "OffsetHigh", scope: !1415, file: !1405, line: 25, baseType: !50, size: 32, offset: 32)
!1419 = !DIDerivedType(tag: DW_TAG_member, name: "Pointer", scope: !1412, file: !1405, line: 27, baseType: !56, size: 64)
!1420 = !DIDerivedType(tag: DW_TAG_member, name: "hEvent", scope: !1407, file: !1405, line: 29, baseType: !221, size: 64, offset: 192)
!1421 = !DISubprogram(name: "MessageBoxA", scope: !1422, file: !1422, line: 3711, type: !1423, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1422 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/winuser.h", directory: "")
!1423 = !DISubroutineType(types: !1424)
!1424 = !{!16, !1425, !1386, !1386, !1431}
!1425 = !DIDerivedType(tag: DW_TAG_typedef, name: "HWND", file: !1426, line: 26, baseType: !1427)
!1426 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/windef.h", directory: "")
!1427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1428, size: 64)
!1428 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HWND__", file: !1426, line: 26, size: 32, elements: !1429)
!1429 = !{!1430}
!1430 = !DIDerivedType(tag: DW_TAG_member, name: "unused", scope: !1428, file: !1426, line: 26, baseType: !16, size: 32)
!1431 = !DIDerivedType(tag: DW_TAG_typedef, name: "UINT", file: !51, line: 159, baseType: !208)
!1432 = distinct !DISubprogram(name: "low_region_take", scope: !2, file: !2, line: 652, type: !266, scopeLine: 652, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, keyInstructions: true)
!1433 = distinct !DIAssignID()
!1434 = !DILocation(line: 655, column: 21, scope: !1432, atomGroup: 1, atomRank: 2)
!1435 = !DILocation(line: 655, column: 19, scope: !1432, atomGroup: 1, atomRank: 1)
!1436 = !DILocation(line: 656, column: 23, scope: !1437, atomGroup: 2, atomRank: 2)
!1437 = distinct !DILexicalBlock(scope: !1432, file: !2, line: 656, column: 13)
!1438 = !DILocation(line: 656, column: 23, scope: !1437, atomGroup: 2, atomRank: 1)
!1439 = !DILocalVariable(name: "mbi", scope: !1440, file: !2, line: 106, type: !510)
!1440 = distinct !DISubprogram(name: "low_reserve", scope: !2, file: !2, line: 104, type: !499, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1441, keyInstructions: true)
!1441 = !{!1442, !1443, !1439, !1444, !1446, !1447}
!1442 = !DILocalVariable(name: "size", arg: 1, scope: !1440, file: !2, line: 104, type: !220)
!1443 = !DILocalVariable(name: "addr", scope: !1440, file: !2, line: 105, type: !217)
!1444 = !DILocalVariable(name: "base", scope: !1445, file: !2, line: 110, type: !217)
!1445 = distinct !DILexicalBlock(scope: !1440, file: !2, line: 109, column: 86)
!1446 = !DILocalVariable(name: "end", scope: !1445, file: !2, line: 111, type: !217)
!1447 = !DILocalVariable(name: "p", scope: !1448, file: !2, line: 113, type: !57)
!1448 = distinct !DILexicalBlock(scope: !1449, file: !2, line: 112, column: 87)
!1449 = distinct !DILexicalBlock(scope: !1445, file: !2, line: 112, column: 13)
!1450 = !DILocation(line: 0, scope: !1440, inlinedAt: !1451)
!1451 = distinct !DILocation(line: 657, column: 25, scope: !1452)
!1452 = distinct !DILexicalBlock(scope: !1437, file: !2, line: 656, column: 39)
!1453 = !DILocation(line: 106, column: 5, scope: !1440, inlinedAt: !1451)
!1454 = !DILocation(line: 109, column: 31, scope: !1440, inlinedAt: !1451, atomGroup: 76, atomRank: 1)
!1455 = !DILocation(line: 109, column: 47, scope: !1440, inlinedAt: !1451)
!1456 = !DILocation(line: 109, column: 34, scope: !1440, inlinedAt: !1451)
!1457 = !DILocation(line: 109, column: 80, scope: !1440, inlinedAt: !1451)
!1458 = !DILocation(line: 109, column: 5, scope: !1440, inlinedAt: !1451, atomGroup: 4, atomRank: 1)
!1459 = !DILocation(line: 110, column: 42, scope: !1445, inlinedAt: !1451)
!1460 = !DILocation(line: 110, column: 27, scope: !1445, inlinedAt: !1451)
!1461 = !DILocation(line: 110, column: 54, scope: !1445, inlinedAt: !1451)
!1462 = !DILocation(line: 110, column: 64, scope: !1445, inlinedAt: !1451, atomGroup: 5, atomRank: 2)
!1463 = !DILocation(line: 0, scope: !1445, inlinedAt: !1451)
!1464 = !DILocation(line: 111, column: 58, scope: !1445, inlinedAt: !1451)
!1465 = !DILocation(line: 111, column: 52, scope: !1445, inlinedAt: !1451, atomGroup: 6, atomRank: 2)
!1466 = !DILocation(line: 112, column: 17, scope: !1449, inlinedAt: !1451)
!1467 = !DILocation(line: 112, column: 23, scope: !1449, inlinedAt: !1451, atomGroup: 7, atomRank: 2)
!1468 = !DILocation(line: 112, column: 34, scope: !1449, inlinedAt: !1451, atomGroup: 7, atomRank: 1)
!1469 = !DILocation(line: 112, column: 42, scope: !1449, inlinedAt: !1451)
!1470 = !DILocation(line: 112, column: 49, scope: !1449, inlinedAt: !1451, atomGroup: 8, atomRank: 2)
!1471 = !DILocation(line: 112, column: 56, scope: !1449, inlinedAt: !1451, atomGroup: 8, atomRank: 1)
!1472 = !DILocation(line: 113, column: 36, scope: !1448, inlinedAt: !1451)
!1473 = !DILocation(line: 113, column: 23, scope: !1448, inlinedAt: !1451, atomGroup: 10, atomRank: 2)
!1474 = !DILocation(line: 0, scope: !1448, inlinedAt: !1451)
!1475 = !DILocation(line: 114, column: 19, scope: !1476, inlinedAt: !1451, atomGroup: 11, atomRank: 2)
!1476 = distinct !DILexicalBlock(scope: !1448, file: !2, line: 114, column: 17)
!1477 = !DILocation(line: 118, column: 20, scope: !1445, inlinedAt: !1451, atomGroup: 14, atomRank: 2)
!1478 = !DILocation(line: 118, column: 16, scope: !1445, inlinedAt: !1451, atomGroup: 14, atomRank: 1)
!1479 = !DILocation(line: 109, column: 17, scope: !1440, inlinedAt: !1451, atomGroup: 3, atomRank: 2)
!1480 = !DILocation(line: 109, column: 31, scope: !1440, inlinedAt: !1451, atomGroup: 3, atomRank: 1)
!1481 = !DILocation(line: 121, column: 1, scope: !1440, inlinedAt: !1451)
!1482 = !DILocation(line: 657, column: 23, scope: !1452, atomGroup: 3, atomRank: 1)
!1483 = !DILocation(line: 659, column: 23, scope: !1484, atomGroup: 4, atomRank: 1)
!1484 = distinct !DILexicalBlock(scope: !1432, file: !2, line: 659, column: 13)
!1485 = !DILocation(line: 657, column: 23, scope: !1452, atomGroup: 78, atomRank: 1)
!1486 = !DILocation(line: 660, column: 22, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1484, file: !2, line: 659, column: 39)
!1488 = !DILocation(line: 660, column: 13, scope: !1487)
!1489 = !DILocation(line: 661, column: 13, scope: !1487)
!1490 = !DILocation(line: 663, column: 23, scope: !1432, atomGroup: 5, atomRank: 1)
!1491 = !DILocation(line: 681, column: 18, scope: !1432, atomGroup: 6, atomRank: 1)
!1492 = !DILocation(line: 682, column: 1, scope: !1432, atomGroup: 7, atomRank: 1)
!1493 = distinct !DISubprogram(name: "Port_Malloc", scope: !2, file: !2, line: 634, type: !1494, scopeLine: 634, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1496, keyInstructions: true)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{!57, !219}
!1496 = !{!1497, !1498}
!1497 = !DILocalVariable(name: "size", arg: 1, scope: !1493, file: !2, line: 634, type: !219)
!1498 = !DILocalVariable(name: "p", scope: !1493, file: !2, line: 635, type: !219)
!1499 = !DILocation(line: 0, scope: !1493)
!1500 = !DILocation(line: 635, column: 19, scope: !1493)
!1501 = !DILocation(line: 635, column: 29, scope: !1493)
!1502 = !DILocation(line: 635, column: 35, scope: !1493, atomGroup: 1, atomRank: 2)
!1503 = !DILocation(line: 637, column: 16, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1493, file: !2, line: 637, column: 9)
!1505 = !DILocation(line: 637, column: 25, scope: !1504)
!1506 = !DILocation(line: 637, column: 14, scope: !1504, atomGroup: 2, atomRank: 2)
!1507 = !DILocation(line: 637, column: 14, scope: !1504, atomGroup: 2, atomRank: 1)
!1508 = !DILocation(line: 638, column: 18, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1504, file: !2, line: 637, column: 30)
!1510 = !DILocation(line: 638, column: 9, scope: !1509)
!1511 = !DILocation(line: 639, column: 9, scope: !1509)
!1512 = !DILocation(line: 641, column: 19, scope: !1493, atomGroup: 3, atomRank: 2)
!1513 = !DILocation(line: 641, column: 15, scope: !1493, atomGroup: 3, atomRank: 1)
!1514 = !DILocation(line: 642, column: 21, scope: !1493, atomGroup: 5, atomRank: 3)
!1515 = !DILocation(line: 642, column: 13, scope: !1493, atomGroup: 5, atomRank: 2)
!1516 = !DILocation(line: 642, column: 5, scope: !1493, atomGroup: 5, atomRank: 1)
!1517 = !DISubprogram(name: "memset", scope: !1518, file: !1518, line: 53, type: !1519, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1518 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/string.h", directory: "")
!1519 = !DISubroutineType(types: !1520)
!1520 = !{!57, !57, !16, !220}
!1521 = !DISubprogram(name: "VirtualAlloc", scope: !1522, file: !1522, line: 81, type: !1523, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1522 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/memoryapi.h", directory: "")
!1523 = !DISubroutineType(types: !1524)
!1524 = !{!1525, !1525, !517, !50, !50}
!1525 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPVOID", file: !51, line: 153, baseType: !57)
!1526 = !DISubprogram(name: "VirtualQuery", scope: !1522, file: !1522, line: 45, type: !1527, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1527 = !DISubroutineType(types: !1528)
!1528 = !{!517, !1399, !1529, !517}
!1529 = !DIDerivedType(tag: DW_TAG_typedef, name: "PMEMORY_BASIC_INFORMATION", file: !25, line: 4806, baseType: !1530)
!1530 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !511, size: 64)
!1531 = !DISubprogram(name: "__mingw_vfprintf", scope: !583, file: !583, line: 179, type: !1532, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1532 = !DISubroutineType(types: !1533)
!1533 = !{!16, !1534, !1535, !1536}
!1534 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !586)
!1535 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !437)
!1536 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !1537, line: 31, baseType: !1538)
!1537 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!1538 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !1537, line: 24, baseType: !603)
!1539 = !DISubprogram(name: "GetModuleFileNameA", scope: !1377, file: !1377, line: 152, type: !1540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1540 = !DISubroutineType(types: !1541)
!1541 = !{!50, !1380, !1542, !50}
!1542 = !DIDerivedType(tag: DW_TAG_typedef, name: "LPSTR", file: !25, line: 336, baseType: !1543)
!1543 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1389, size: 64)
!1544 = !DISubprogram(name: "fopen", scope: !583, file: !583, line: 654, type: !1545, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1545 = !DISubroutineType(types: !1546)
!1546 = !{!586, !1535, !1535}
!1547 = !DISubprogram(name: "fclose", scope: !583, file: !583, line: 633, type: !1548, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1548 = !DISubroutineType(types: !1549)
!1549 = !{!16, !586}
!1550 = distinct !DISubprogram(name: "snprintf", scope: !583, file: !583, line: 437, type: !1551, scopeLine: 438, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1553, keyInstructions: true)
!1551 = !DISubroutineType(cc: DW_CC_nocall, types: !1552)
!1552 = !{!16, !18, !220, !437, null}
!1553 = !{!1554, !1555, !1556, !1557, !1558}
!1554 = !DILocalVariable(name: "__stream", arg: 1, scope: !1550, file: !583, line: 437, type: !18)
!1555 = !DILocalVariable(name: "__n", arg: 2, scope: !1550, file: !583, line: 437, type: !220)
!1556 = !DILocalVariable(name: "__format", arg: 3, scope: !1550, file: !583, line: 437, type: !437)
!1557 = !DILocalVariable(name: "__retval", scope: !1550, file: !583, line: 439, type: !16)
!1558 = !DILocalVariable(name: "__local_argv", scope: !1550, file: !583, line: 440, type: !603)
!1559 = distinct !DIAssignID()
!1560 = !DILocation(line: 0, scope: !1550)
!1561 = !DILocation(line: 440, column: 3, scope: !1550)
!1562 = !DILocation(line: 440, column: 35, scope: !1550)
!1563 = !DILocation(line: 441, column: 58, scope: !1550)
!1564 = !DILocation(line: 441, column: 14, scope: !1550, atomGroup: 1, atomRank: 2)
!1565 = !DILocation(line: 442, column: 3, scope: !1550)
!1566 = !DILocation(line: 444, column: 1, scope: !1550)
!1567 = !DILocation(line: 443, column: 3, scope: !1550, atomGroup: 3, atomRank: 1)
!1568 = !DISubprogram(name: "strrchr", scope: !1518, file: !1518, line: 93, type: !1569, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1569 = !DISubroutineType(types: !1570)
!1570 = !{!18, !437, !16}
!1571 = !DISubprogram(name: "chdir", scope: !1572, file: !1572, line: 60, type: !1573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1572 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/direct.h", directory: "")
!1573 = !DISubroutineType(types: !1574)
!1574 = !{!16, !437}
!1575 = !DISubprogram(name: "strcmp", scope: !1518, file: !1518, line: 63, type: !1576, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1576 = !DISubroutineType(types: !1577)
!1577 = !{!16, !437, !437}
!1578 = distinct !DISubprogram(name: "read_file", scope: !2, file: !2, line: 358, type: !1579, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !9, retainedNodes: !1581, keyInstructions: true)
!1579 = !DISubroutineType(types: !1580)
!1580 = !{!205, !437, !856}
!1581 = !{!1582, !1583, !1584, !1585, !1586}
!1582 = !DILocalVariable(name: "path", arg: 1, scope: !1578, file: !2, line: 358, type: !437)
!1583 = !DILocalVariable(name: "size", arg: 2, scope: !1578, file: !2, line: 358, type: !856)
!1584 = !DILocalVariable(name: "fp", scope: !1578, file: !2, line: 359, type: !586)
!1585 = !DILocalVariable(name: "buf", scope: !1578, file: !2, line: 360, type: !205)
!1586 = !DILocalVariable(name: "n", scope: !1578, file: !2, line: 361, type: !228)
!1587 = !DILocation(line: 0, scope: !1578)
!1588 = !DILocation(line: 359, column: 16, scope: !1578, atomGroup: 1, atomRank: 2)
!1589 = !DILocation(line: 363, column: 12, scope: !1590, atomGroup: 2, atomRank: 2)
!1590 = distinct !DILexicalBlock(scope: !1578, file: !2, line: 363, column: 9)
!1591 = !DILocation(line: 363, column: 12, scope: !1590, atomGroup: 2, atomRank: 1)
!1592 = !DILocation(line: 366, column: 5, scope: !1578)
!1593 = !DILocation(line: 367, column: 9, scope: !1578, atomGroup: 4, atomRank: 2)
!1594 = !DILocation(line: 368, column: 5, scope: !1578)
!1595 = !DILocation(line: 369, column: 18, scope: !1578)
!1596 = !DILocation(line: 369, column: 28, scope: !1578)
!1597 = !DILocation(line: 369, column: 11, scope: !1578, atomGroup: 5, atomRank: 2)
!1598 = !DILocation(line: 370, column: 13, scope: !1599, atomGroup: 6, atomRank: 2)
!1599 = distinct !DILexicalBlock(scope: !1578, file: !2, line: 370, column: 9)
!1600 = !DILocation(line: 370, column: 28, scope: !1599, atomGroup: 6, atomRank: 1)
!1601 = !DILocation(line: 370, column: 31, scope: !1599)
!1602 = !DILocation(line: 370, column: 60, scope: !1599, atomGroup: 7, atomRank: 2)
!1603 = !DILocation(line: 370, column: 28, scope: !1599, atomGroup: 7, atomRank: 1)
!1604 = !DILocation(line: 371, column: 9, scope: !1605)
!1605 = distinct !DILexicalBlock(scope: !1599, file: !2, line: 370, column: 74)
!1606 = !DILocation(line: 372, column: 9, scope: !1605)
!1607 = !DILocation(line: 373, column: 9, scope: !1605, atomGroup: 8, atomRank: 1)
!1608 = !DILocation(line: 375, column: 5, scope: !1578)
!1609 = !DILocation(line: 376, column: 11, scope: !1578, atomGroup: 9, atomRank: 1)
!1610 = !DILocation(line: 377, column: 5, scope: !1578, atomGroup: 10, atomRank: 1)
!1611 = !DILocation(line: 378, column: 1, scope: !1578, atomGroup: 11, atomRank: 1)
!1612 = !DISubprogram(name: "memcmp", scope: !1518, file: !1518, line: 49, type: !1613, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1613 = !DISubroutineType(types: !1614)
!1614 = !{!16, !1400, !1400, !220}
!1615 = !DISubprogram(name: "memcpy", scope: !1518, file: !1518, line: 50, type: !1616, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1616 = !DISubroutineType(types: !1617)
!1617 = !{!57, !1618, !1619, !220}
!1618 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !57)
!1619 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1400)
!1620 = !DISubprogram(name: "calloc", scope: !575, file: !575, line: 529, type: !1621, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1621 = !DISubroutineType(types: !1622)
!1622 = !{!57, !220, !220}
!1623 = !DISubprogram(name: "free", scope: !575, file: !575, line: 530, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1624 = !DISubprogram(name: "__mingw_vsnprintf", scope: !583, file: !583, line: 163, type: !1625, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1625 = !DISubroutineType(types: !1626)
!1626 = !{!16, !1627, !220, !1535, !1536}
!1627 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !18)
!1628 = !DISubprogram(name: "fseek", scope: !583, file: !583, line: 663, type: !1629, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1629 = !DISubroutineType(types: !1630)
!1630 = !{!16, !586, !228, !16}
!1631 = !DISubprogram(name: "ftell", scope: !583, file: !583, line: 664, type: !1632, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1632 = !DISubroutineType(types: !1633)
!1633 = !{!228, !586}
!1634 = !DISubprogram(name: "malloc", scope: !575, file: !575, line: 531, type: !499, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1635 = !DISubprogram(name: "fread", scope: !583, file: !583, line: 659, type: !1636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1636 = !DISubroutineType(types: !1637)
!1637 = !{!220, !1618, !220, !220, !1534}
!1638 = !DISubprogram(name: "GetLastError", scope: !1639, file: !1639, line: 48, type: !1640, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1639 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/errhandlingapi.h", directory: "")
!1640 = !DISubroutineType(types: !1641)
!1641 = !{!50}
